#!/usr/bin/env python3
"""Exact counterexample to a moment relaxation, not to FC #7960.

Replay with python3 verification/fc7960/strict_moment_pairwise.py.
The first two dates satisfy the one-stage Nash comparisons. The tail's
first-exit moments have an independent-product realization and satisfy the
participant payoff bounds below. The realized tail has a profitable deviation.
"""

from fractions import Fraction
from itertools import product
from math import prod


CORE = ("D", "A", "B", "C")
PLAYERS = CORE + ("5",)
B = Fraction(1, 100000)
M = 3600

DA = frozenset(("D", "A"))
DB = frozenset(("D", "B"))
SOLOS = {i: frozenset((i,)) for i in CORE}
EMPTY = frozenset()


def prize(quitting):
    core = quitting.intersection(CORE)
    receipts = {"5": {0: 0, 1: 1}.get(len(core), -M)}
    for i in CORE:
        if not core:
            receipts[i] = B
            continue
        rivals = core - {i}
        if not rivals:
            receipts[i] = 0
            continue
        pos = CORE.index(i)
        partner, predecessor = CORE[(pos + 2) % 4], CORE[(pos - 1) % 4]
        waiting = M if len(rivals) >= 2 else (4 if partner in rivals else -1)
        joining = sum(10 if j == predecessor else -30 for j in rivals)
        receipts[i] = waiting + (joining if i in core else 0)
    return receipts


def hazards(d=0, a=0, b=0):
    return dict(zip(PLAYERS, (d, a, b, 0, 0)))


def distribution(probabilities):
    result = {}
    for bits in product((False, True), repeat=len(PLAYERS)):
        mass = Fraction(1)
        quitting = frozenset(i for i, quit_now in zip(PLAYERS, bits) if quit_now)
        for i in PLAYERS:
            mass *= probabilities[i] if i in quitting else 1 - probabilities[i]
        if mass:
            result[quitting] = mass
    return result


def expected(first_exits, i):
    return sum(mass * prize(coalition)[i] for coalition, mass in first_exits.items())


def split(probabilities):
    masses = distribution(probabilities)
    survival = masses.pop(EMPTY, Fraction(0))
    return masses, survival


def action_value(probabilities, i, quit_now, continuation):
    forced = {**probabilities, i: int(quit_now)}
    masses, survival = split(forced)
    return expected(masses, i) + (survival * continuation[i] if survival else 0)


def check_one_stage(probabilities, before, after):
    masses, survival = split(probabilities)
    for i in PLAYERS:
        assert before[i] == expected(masses, i) + survival * after[i]
        for quit_now in (False, True):
            value = action_value(probabilities, i, quit_now, after)
            supported = probabilities[i] > 0 if quit_now else probabilities[i] < 1
            if supported:
                assert before[i] == value
            else:
                assert before[i] >= value


def check_participant_bounds(first_exits, survival, before):
    """Bound the payoff-weighted participating mass by the quote envelope."""
    for i in CORE:
        own = [(q, mass) for q, mass in first_exits.items() if i in q]
        quit_mass = sum(mass for _, mass in own)
        quit_value = sum(mass * prize(q)[i] for q, mass in own)
        positive = sum(mass * max(0, prize(q)[i]) for q, mass in first_exits.items())
        negative = sum(mass * max(0, -prize(q)[i]) for q, mass in first_exits.items())
        lower, upper = before[i] - positive, before[i] + negative
        if lower < 0:
            lower /= survival
        if upper >= 0:
            upper /= survival
        assert lower * quit_mass <= quit_value <= upper * quit_mass


def check_clock_rule():
    """A level-one test can beat a tail that passes all five Wait equalities."""
    chance = Fraction(1, 20)
    calendar = [
        hazards(a=Fraction(333, 10333), b=Fraction(1, 601)),
        hazards(d=chance),
        hazards(a=chance),
        hazards(d=chance),
    ]
    boundary = dict(zip(PLAYERS, (Fraction(20, 741), Fraction(1, 19), 0, 1, Fraction(4, 5))))
    clocks = {i: {} for i in PLAYERS}
    never = len(calendar)
    for i in PLAYERS:
        reach = Fraction(1)
        for date, stage in enumerate(calendar):
            if stage[i]:
                clocks[i][date] = reach * stage[i]
                reach *= 1 - stage[i]
        clocks[i][never] = reach

    clock_profiles = []
    for choices in product(*(clocks[i].items() for i in PLAYERS)):
        dates = dict(zip(PLAYERS, (date for date, _ in choices)))
        clock_profiles.append((dates, prod(probability for _, probability in choices)))

    def payoff(i, dates):
        first = min(dates.values())
        if first == never:
            return boundary[i]
        return prize(frozenset(j for j, date in dates.items() if date == first))[i]

    honest = {i: sum(mass * payoff(i, dates) for dates, mass in clock_profiles) for i in PLAYERS}
    for i in PLAYERS:
        always_wait = sum(
            mass * payoff(i, {**dates, i: never}) for dates, mass in clock_profiles
        )
        assert honest[i] == always_wait

    next_quote = boundary
    for stage in reversed(calendar[1:]):
        exits, survival = split(stage)
        next_quote = {i: expected(exits, i) + survival * next_quote[i] for i in PLAYERS}
    check_one_stage(calendar[0], honest, next_quote)

    first_exits = {}
    for dates, mass in clock_profiles:
        first = min(dates.values())
        if first < never:
            quitting = frozenset(j for j, date in dates.items() if date == first)
            first_exits[quitting] = first_exits.get(quitting, 0) + mass
    assert first_exits[frozenset(("A", "B"))] == Fraction(333, 6210133)
    check_participant_bounds(first_exits, 1 - sum(first_exits.values()), honest)

    rule_payoff = Fraction(0)
    for mock, mock_mass in clock_profiles:
        chosen = never if mock["B"] < mock["A"] < mock["D"] < never else mock["D"]
        for real, real_mass in clock_profiles:
            rule_payoff += mock_mass * real_mass * payoff("D", {**real, "D": chosen})
    gain = rule_payoff - honest["D"]
    assert gain == Fraction(47500000, 501354774409957)
    print(f"Exact level-one clock deviation verified with gain {gain}.")


def main():
    opening = hazards(Fraction(33, 2000000), Fraction(1, 500), Fraction(1, 200000))
    opening_masses, opening_survival = split(opening)
    start = {
        i: action_value(opening, i, True, {}) for i in CORE[:3]
    }
    postmark = {
        i: (start[i] - expected(opening_masses, i)) / opening_survival
        for i in CORE[:3]
    }
    pair = hazards(postmark["A"] / 9, -postmark["D"] / 31)
    pair_masses, pair_survival = split(pair)

    survival = Fraction(1, 2)
    conditional = {
        i: (postmark[i] - survival * start[i]) / (1 - survival)
        for i in CORE[:3]
    }
    da = pair_masses[DA] / (1 - survival)
    db = (
        6 * conditional["A"] + conditional["D"] + conditional["B"] + 2 - 3625 * da
    ) / 21550
    partner_mass = (conditional["D"] + conditional["B"] + 2 - 3571 * da + 50 * db) / 6
    a = 1 - da - db - partner_mass
    d = (conditional["B"] - M * da + 26 * db + a) / 4
    b = (conditional["D"] + 31 * da + 26 * db + a) / 4
    conditional_masses = {
        DA: da,
        DB: db,
        SOLOS["D"]: d,
        SOLOS["A"]: a,
        SOLOS["B"]: b,
    }
    assert all(mass > 0 for mass in conditional_masses.values())
    assert sum(conditional_masses.values()) == 1
    for i in CORE[:3]:
        assert conditional[i] == expected(conditional_masses, i)
    tail_masses = {q: (1 - survival) * mass for q, mass in conditional_masses.items()}

    for i in ("C", "5"):
        opening_raw = expected(opening_masses, i)
        postmark[i] = (survival * opening_raw + expected(tail_masses, i)) / (
            1 - survival * opening_survival
        )
        start[i] = opening_raw + opening_survival * postmark[i]

    assert all(postmark[i] == expected(tail_masses, i) + survival * start[i] for i in PLAYERS)
    assert all(tail_masses.get(q, 0) >= mass for q, mass in pair_masses.items())
    residual = {
        q: (mass - pair_masses.get(q, 0)) / pair_survival
        for q, mass in tail_masses.items()
    }
    residual_survival = survival / pair_survival
    afterpair = {
        i: expected(residual, i) + residual_survival * start[i] for i in PLAYERS
    }
    assert sum(residual.values()) + residual_survival == 1
    check_one_stage(opening, start, postmark)
    check_one_stage(pair, postmark, afterpair)
    check_participant_bounds(tail_masses, survival, postmark)
    check_participant_bounds(residual, residual_survival, afterpair)

    k_start, k_postmark, k_afterpair = (
        (1 - quote["5"]) / (M + 1) for quote in (start, postmark, afterpair)
    )
    for k in (k_start, k_postmark, k_afterpair):
        assert 0 < k <= Fraction(1, M + 1)
    assert k_start == sum(
        mass for q, mass in opening_masses.items() if len(q) >= 2
    ) + opening_survival * k_postmark
    assert k_postmark == sum(
        mass for q, mass in tail_masses.items() if len(q) >= 2
    ) + survival * k_start
    assert k_postmark == pair_masses[DA] + pair_survival * k_afterpair
    for quote in (start, postmark, afterpair):
        assert all(-1 <= quote[i] <= 5 for i in CORE)
        assert sum(quote[i] for i in CORE) > 0
        assert not (quote["D"] < 0 and quote["B"] < 0)
        assert not (quote["A"] < 0 and quote["C"] < 0)

    # Realize the residual law by a DB product followed by sole-actor dates.
    db_stage = hazards(d=Fraction(1, 100), b=100 * residual[DB])
    db_masses, reach = split(db_stage)
    remaining = {q: mass - db_masses.get(q, 0) for q, mass in residual.items()}
    assert remaining[DA] == remaining[DB] == 0
    assert all(mass >= 0 for mass in remaining.values())
    solos = []
    for i in CORE[:3]:
        mass = remaining[SOLOS[i]]
        solos.append({j: mass / reach if i == j else 0 for j in PLAYERS})
        reach -= mass
    assert reach == residual_survival

    actual_first_exits, reach = {}, Fraction(1)
    for stage in [db_stage] + solos:
        masses, survive = split(stage)
        for q, mass in masses.items():
            actual_first_exits[q] = actual_first_exits.get(q, 0) + reach * mass
        reach *= survive
    assert reach == residual_survival
    assert all(actual_first_exits.get(q, 0) == mass for q, mass in residual.items())
    assert not set(actual_first_exits).difference(residual)
    assert tail_masses[DB] > 0
    assert sum(mass for q, mass in tail_masses.items() if DB < q) == 0

    # At the literal DB date, B strictly gains by waiting once and then resuming.
    next_quote = start.copy()
    for stage in reversed(solos):
        masses, survive = split(stage)
        next_quote = {i: expected(masses, i) + survive * next_quote[i] for i in PLAYERS}
    quit_b = action_value(db_stage, "B", True, next_quote)
    wait_b = action_value(db_stage, "B", False, next_quote)
    assert quit_b == -26 * Fraction(1, 100)
    assert afterpair["B"] == db_stage["B"] * quit_b + (1 - db_stage["B"]) * wait_b
    assert wait_b - afterpair["B"] > Fraction(1, 1000)

    print("Exact moment loop, two opening comparisons, and profitable residual deviation verified.")


if __name__ == "__main__":
    main()
    check_clock_rule()
