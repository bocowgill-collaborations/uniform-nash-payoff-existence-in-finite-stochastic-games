#!/usr/bin/env python3
"""Check a rational diagonal in the aggregate marked-edge relaxation."""

from fractions import Fraction as F
from pathlib import Path
from runpy import run_path


game = run_path(str(Path(__file__).with_name("strict_triple_witness.py")))
action_value = game["action_value"]
terminal = game["terminal"]
players = game["PLAYERS"]
core = game["CORE"]
partner = game["partner"]

d, a, c = F(31, 200000), F(1, 500), F(1, 20000)
hazards = dict(zip(players, (d, a, c, F(0), F(0))))
core_survival = (1 - d) * (1 - a) * (1 - c)
mark_collision = a * c + d * (a + c - 2 * a * c)

tail_exit_mass = F(1, 20)
tail_survival = 1 - tail_exit_mass
assert 1 - core_survival + tail_exit_mass < 1

zero_timeout = dict.fromkeys(players, F(0))
active_start = {
    i: action_value(i, 1, hazards, zero_timeout) for i in ("D", "A", "B")
}
active_after = {
    "D": -30 * (a + c) / ((1 - a) * (1 - c)),
    "A": (10 * d - 30 * c) / ((1 - d) * (1 - c)),
    "B": (10 * a - 30 * d) / ((1 - d) * (1 - a)),
}
raw_spectator_receipt = action_value("C", 0, hazards, zero_timeout)


def check_tail(collision_mass):
    coalition = frozenset(("D", "A"))
    start = active_start.copy()
    after = active_after.copy()
    total_solo_mass = tail_exit_mass - collision_mass
    start_collision = (mark_collision + core_survival * collision_mass) / (
        1 - core_survival * tail_survival
    )
    after_collision = collision_mass + tail_survival * start_collision
    assert F(1, 140000) < after_collision < start_collision < F(1, 3601)

    aggregate_receipt = 2 * total_solo_mass + collision_mass * sum(
        terminal(i, coalition) for i in core
    )
    after["C"] = (
        aggregate_receipt
        + tail_survival * (sum(start.values()) + raw_spectator_receipt)
        - sum(after.values())
    ) / (1 - tail_survival * core_survival)
    start["C"] = raw_spectator_receipt + core_survival * after["C"]
    after["5"] = 1 - 3601 * after_collision
    start["5"] = 1 - 3601 * start_collision

    residual = {
        i: after[i] - tail_survival * start[i] - collision_mass * terminal(i, coalition)
        for i in core
    }
    singleton_mass = {
        i: (5 * (residual[partner(i)] + total_solo_mass)
            - (residual[i] + total_solo_mass)) / 24
        for i in core
    }
    assert all(weight > 0 for weight in singleton_mass.values())
    assert sum(singleton_mass.values()) == total_solo_mass
    masses = {frozenset((i,)): weight for i, weight in singleton_mass.items()}
    masses[coalition] = collision_mass
    for i in players:
        tail_value = sum(weight * terminal(i, group) for group, weight in masses.items())
        assert after[i] == tail_survival * start[i] + tail_value
        wait = action_value(i, 0, hazards, after)
        quit_now = action_value(i, 1, hazards, after)
        assert wait == start[i] and wait >= quit_now
        if hazards[i] > 0:
            assert wait == quit_now
    assert start_collision == mark_collision + core_survival * after_collision

    negative_slack = {}
    for i in core:
        negative_receipt = sum(
            weight * max(0, -terminal(i, group)) for group, weight in masses.items()
        )
        own_collision_mass = collision_mass if i in coalition else 0
        negative_slack[i] = 31 * own_collision_mass - (
            max(0, -after[i] - negative_receipt) * singleton_mass[i]
        )
    if collision_mass == 0:
        assert after["D"] + tail_exit_mass < -F(1, 100)
        assert negative_slack["D"] < 0
    else:
        assert all(slack >= 0 for slack in negative_slack.values())
        positive_receipt = sum(
            weight * max(0, terminal("C", group)) for group, weight in masses.items()
        )
        assert after["C"] - positive_receipt > 1
        assert sum(weight * terminal("C", group) for group, weight in masses.items()
                   if "C" in group) == 0

    print("Exact aggregate diagonal verified with tail collision mass", collision_mass)
    print("Tail singleton masses", singleton_mass)
    print("Opening and post-mark collision quotes", start_collision, after_collision)


check_tail(F(0))
check_tail(F(1, 200000))
