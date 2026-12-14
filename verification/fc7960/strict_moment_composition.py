#!/usr/bin/env python3
"""Check a rational loop for the aggregate moments with composition cuts.

Replay from the repository root with
    python3 -B verification/fc7960/strict_moment_composition.py

The mark and the following 24 dates satisfy exact Bellman comparisons.
Every residual at these cuts obeys the participation and composition bounds.
The literal independent-product realization checked here has a profitable
deviation. More generally, chronological persistence of the strict adjacent
configuration rules out a credible timing of these moments, even in a
vanishing-regret limit. The example concerns the relaxed relation.
"""

from fractions import Fraction as F
from itertools import combinations

from strict_moment_pairwise import (
    B as FIFTH_ONLY_RECEIPT,
    CORE, DA, M, PLAYERS, SOLOS, action_value, check_one_stage,
    check_participant_bounds, expected, hazards, prize, split,
)


def check_tail(masses, survival, before, ending):
    assert all(mass >= 0 for mass in masses.values())
    assert sum(masses.values()) + survival == 1
    assert all(before[i] == expected(masses, i) + survival * ending[i] for i in PLAYERS)
    assert all(mass == 0 or len(coalition) == 1 or coalition == DA
               for coalition, mass in masses.items())
    for i, j in combinations(CORE, 2):
        pair_mass = masses.get(frozenset((i, j)), 0)
        assert survival * pair_mass <= masses[SOLOS[i]] * masses[SOLOS[j]]
    check_participant_bounds(masses, survival, before)
    for position, i in enumerate(CORE):
        incoming = masses.get(frozenset((CORE[(position - 1) % 4], i)), 0)
        outgoing = masses.get(frozenset((i, CORE[(position + 1) % 4])), 0)
        assert masses[SOLOS[i]] >= 2 * incoming + 30 * outgoing
        negative = sum(mass * max(0, -prize(q)[i]) for q, mass in masses.items())
        own_collision = sum(mass for q, mass in masses.items() if len(q) >= 2 and i in q)
        assert max(0, -before[i] - negative) * masses[SOLOS[i]] <= 31 * own_collision
    # Fifth always Waits, so core-only and honest moments coincide.
    collision = sum(mass for q, mass in masses.items() if len(q) >= 2)
    k_before = (1 - before["5"]) / (M + 1)
    k_ending = (1 - ending["5"]) / (M + 1)
    assert k_before == collision + survival * k_ending
    assert F(1, 500000) < k_before < F(1, M + 1)


def main():
    mark = hazards(F(33, 2000000), F(1, 500), F(1, 200000))
    mark_masses, mark_survival = split(mark)
    start = {i: action_value(mark, i, True, {}) for i in CORE[:3]}
    after_mark = {i: (start[i] - expected(mark_masses, i)) / mark_survival for i in CORE[:3]}

    tail_survival = F(1, 10)
    tail_collision = {DA: F(1, 500000)}
    solo_mass = 1 - tail_survival - tail_collision[DA]
    spectator_raw = expected(mark_masses, "C")
    aggregate_receipt = 2 * solo_mass + sum(prize(DA)[i] for i in CORE) * tail_collision[DA]
    after_mark["C"] = (
        aggregate_receipt + tail_survival * (sum(start.values()) + spectator_raw)
        - sum(after_mark.values())
    ) / (1 - tail_survival * mark_survival)
    start["C"] = spectator_raw + mark_survival * after_mark["C"]
    solo_receipts = {
        i: after_mark[i] - tail_survival * start[i] - expected(tail_collision, i)
        for i in CORE
    }
    tail_masses = {
        SOLOS[i]: (5 * (solo_receipts[CORE[(j + 2) % 4]] + solo_mass)
                   - (solo_receipts[i] + solo_mass)) / 24
        for j, i in enumerate(CORE)
    }
    tail_masses.update(tail_collision)
    fifth_raw = expected(mark_masses, "5")
    after_mark["5"] = (tail_survival * fifth_raw + expected(tail_masses, "5")) / (
        1 - tail_survival * mark_survival
    )
    start["5"] = fifth_raw + mark_survival * after_mark["5"]

    margin = F(1, 1000000)
    assert after_mark["D"] < -margin
    assert after_mark["A"] > FIFTH_ONLY_RECEIPT + margin
    assert start["A"] < after_mark["A"] - margin
    assert start["A"] < FIFTH_ONLY_RECEIPT
    check_one_stage(mark, start, after_mark)
    check_tail(tail_masses, tail_survival, after_mark, start)
    quotes = [start, after_mark]
    before = after_mark
    rest_masses = tail_masses
    rest_survival = tail_survival
    prefix_pairs = 24
    for _ in range(prefix_pairs):
        # The pair's two active quotes determine its product uniquely.
        pair = hazards(before["A"] / 9, -before["D"] / 31)
        pair_masses, pair_survival = split(pair)
        rest_masses = {q: (mass - pair_masses.get(q, 0)) / pair_survival
                       for q, mass in rest_masses.items()}
        rest_survival /= pair_survival
        after_pair = {i: expected(rest_masses, i) + rest_survival * start[i] for i in PLAYERS}
        check_one_stage(pair, before, after_pair)
        check_tail(rest_masses, rest_survival, after_pair, start)
        quotes.append(after_pair)
        before = after_pair
    opening_k = (1 - start["5"]) / (M + 1)
    assert F(1, 500000) < opening_k < F(1, M + 1)
    for quote in quotes:
        assert all(-1 <= quote[i] <= 5 for i in CORE)
        assert sum(quote[i] for i in CORE) > 0
        assert not (quote["D"] < 0 and quote["B"] < 0)
        assert not (quote["A"] < 0 and quote["C"] < 0)

    # Realize the residual moments by another DA date and four solo dates.
    residual_pair = hazards(F(1, 100), 100 * rest_masses[DA])
    actual, reach = split(residual_pair)
    for i in CORE:
        group = SOLOS[i]
        needed = rest_masses[group] - actual.get(group, 0)
        assert 0 <= needed < reach
        probabilities = {j: needed / reach if i == j else 0 for j in PLAYERS}
        date_masses, date_survival = split(probabilities)
        for q, mass in date_masses.items():
            actual[q] = actual.get(q, 0) + reach * mass
        reach *= date_survival
    assert actual == rest_masses
    assert reach == rest_survival
    assert 9 * residual_pair["D"] - after_pair["A"] > F(2, 25)

    print("Composition cuts and 25 exact opening dates verified.")
    print("Opening collision quote", opening_k)
    print("Immediate Quit gains more than 2/25 at date 26 of the realization.")


if __name__ == "__main__":
    main()
