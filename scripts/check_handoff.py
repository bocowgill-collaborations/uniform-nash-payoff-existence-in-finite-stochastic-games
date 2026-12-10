"""Check repository-relative file links and the archived Lean replay digests."""
import hashlib
import json
import re
from pathlib import Path
from urllib.parse import unquote, urlsplit


ROOT = Path(__file__).resolve().parents[1]
ARCHIVE = ROOT / "archive"
MARKDOWN_LINK = re.compile(r"(?<!\\)\]\((?:<([^>\n]+)>|([^\s()<>]+))\)")
FENCE = re.compile(r"^\s*(`{3,}|~{3,})")
INLINE_CODE = re.compile(r"`[^`\n]*`")
FILE_SUFFIXES = {".md", ".lean", ".py", ".json", ".jsonl", ".js", ".txt", ".svg", ".pdf"}


def check_links():
    errors = []
    for note in sorted(ROOT.rglob("*.md")):
        if ".git" in note.parts or ".lake" in note.parts:
            continue
        fence_marker = None
        for number, line in enumerate(note.read_text().splitlines(), 1):
            fence = FENCE.match(line)
            if fence:
                mark = fence.group(1)[0]
                if fence_marker is None:
                    fence_marker = mark
                elif mark == fence_marker:
                    fence_marker = None
                continue
            if fence_marker:
                continue
            prose = INLINE_CODE.sub("", line)
            for match in MARKDOWN_LINK.finditer(prose):
                target = match.group(1) or match.group(2)
                address = urlsplit(target)
                if address.scheme or address.netloc or not address.path:
                    continue
                target_path = unquote(address.path)
                if "/" not in target_path and Path(target_path).suffix not in FILE_SUFFIXES:
                    continue
                destination = (note.parent / target_path).resolve()
                if not destination.is_relative_to(ROOT) or not destination.exists():
                    errors.append(f"{note.relative_to(ROOT)}:{number}: {target}")
    return errors


def check_replays():
    errors = []
    for record_file in sorted(ARCHIVE.glob("*.jsonl")):
        record = json.loads(record_file.read_text())
        source = (ARCHIVE / record["source_file"]).resolve()
        if not source.is_relative_to(ARCHIVE) or not source.is_file():
            errors.append(f"{record_file.name}: no archived source")
            continue
        actual = hashlib.sha256(source.read_bytes()).hexdigest()
        if actual != record["source_sha256"] or record["exit_code"] != 0:
            errors.append(f"{record_file.name}: source hash or success status differs")
    return errors


def main():
    errors = check_links() + check_replays()
    if errors:
        print("\n".join(errors))
        return 1
    print("Local Markdown file links and archived Lean replay hashes verified.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
