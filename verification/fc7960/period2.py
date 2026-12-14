"""Generate and check the overlapping-support cases of the period-two test."""

import argparse
from concurrent.futures import ThreadPoolExecutor
from itertools import combinations
from pathlib import Path
import subprocess


PLAYERS = range(4)
MASKS = range(1, 16)
COLLISION_REWARD = 3600


def rotate(mask):
    return ((mask << 1) | (mask >> 3)) & 15


def representative(first, second):
    members = []
    for _ in PLAYERS:
        members.extend(((first, second), (second, first)))
        first, second = rotate(first), rotate(second)
    return min(members)


def support_pairs():
    supports = [mask for mask in MASKS if mask.bit_count() >= 2]
    pairs = [
        (first, second)
        for first in supports
        for second in supports
        if first & second and (first, second) == representative(first, second)
    ]
    return sorted(pairs, key=lambda pair: sum(mask.bit_count() for mask in pair))


def expression(operator, terms):
    if len(terms) == 1:
        return terms[0]
    return f"({operator} {' '.join(terms)})"


def integer(value):
    return f"(- {-value})" if value < 0 else str(value)


def odds(phase, player):
    return f"x{phase}{player}"


def quote(phase, player):
    return f"v{phase}{player}"


def instance(masks):
    supports = [
        {player for player in PLAYERS if mask & (1 << player)}
        for mask in masks
    ]
    lines = ["(set-logic QF_NRA)"]
    for phase in range(2):
        for player in PLAYERS:
            x = odds(phase, player)
            v = quote(phase, player)
            if player in supports[phase]:
                lines.extend([f"(declare-const {x} Real)", f"(assert (> {x} 0))"])
            else:
                lines.append(f"(define-fun {x} () Real 0)")
            lines.extend([
                f"(declare-const {v} Real)",
                f"(assert (>= {v} (- 1)))",
                f"(assert (<= {v} {COLLISION_REWARD}))",
            ])

    for phase in range(2):
        for player in PLAYERS:
            rivals = [j for j in PLAYERS if j != player and j in supports[phase]]
            now = quote(phase, player)
            later = quote(1 - phase, player)
            comparison = "=" if player in supports[phase] else ">="
            if not rivals:
                lines.extend([
                    f"(assert (= {now} {later}))",
                    f"(assert ({comparison} {later} 0))",
                ])
                continue
            factors = {j: f"(+ 1 {odds(phase, j)})" for j in rivals}
            denominator = expression("*", list(factors.values()))
            receipts = []
            joining = []
            for j in rivals:
                distance = (player - j) % 4
                solo_reward = 4 if distance == 2 else -1
                join_gain = 10 if distance == 1 else -30
                receipts.append(expression("*", [integer(solo_reward), odds(phase, j)]))
                joining.append(expression("*", [
                    integer(join_gain),
                    odds(phase, j),
                    *(factors[k] for k in rivals if k != j),
                ]))
            for count in range(2, len(rivals) + 1):
                for group in combinations(rivals, count):
                    receipts.append(expression("*", [
                        str(COLLISION_REWARD),
                        *(odds(phase, j) for j in group),
                    ]))
            lines.extend([
                f"(assert (= (* {denominator} {now}) (+ {expression('+', receipts)} {later})))",
                f"(assert ({comparison} {later} {expression('+', joining)}))",
            ])
    return "\n".join(lines + ["(check-sat-using qfnra-nlsat)", ""])


def solve(path, executable, timeout):
    try:
        result = subprocess.run(
            [executable, str(path)], capture_output=True, text=True, timeout=timeout
        )
    except subprocess.TimeoutExpired:
        return "timeout"
    if result.returncode:
        return f"error {result.returncode}: {result.stdout.strip()} {result.stderr.strip()}"
    return result.stdout.strip()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output_dir", type=Path)
    parser.add_argument("--timeout", type=float, default=12, help="Seconds per instance")
    parser.add_argument("--jobs", type=int, default=6)
    parser.add_argument("--z3", default="z3")
    parser.add_argument("--generate-only", action="store_true")
    args = parser.parse_args()
    args.output_dir.mkdir(parents=True, exist_ok=True)

    pairs = support_pairs()
    paths = []
    for first, second in pairs:
        path = args.output_dir / f"support-{first:02x}-{second:02x}.smt2"
        path.write_text(instance((first, second)), encoding="utf-8")
        paths.append(path)
    print(len(paths), flush=True)
    if args.generate_only:
        return

    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        results = pool.map(lambda path: solve(path, args.z3, args.timeout), paths)
        for pair, result in zip(pairs, results, strict=True):
            print(pair, result, flush=True)


if __name__ == "__main__":
    main()
