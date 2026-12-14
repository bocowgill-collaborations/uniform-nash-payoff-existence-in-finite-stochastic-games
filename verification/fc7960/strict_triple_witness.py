#!/usr/bin/env python3
"""Check two exact one-stage Nash transitions for the strict-receipt game."""

from fractions import Fraction as F
from itertools import product

CORE = ("D", "A", "B", "C")
PLAYERS = CORE + ("5",)
K = M = 3600
B = F(1, 100000)


def partner(player):
    return CORE[(CORE.index(player) + 2) % 4]


def predecessor(player):
    return CORE[(CORE.index(player) - 1) % 4]


def terminal(player, quitters):
    core_quitters = quitters.intersection(CORE)
    if player == "5":
        return F({0: 0, 1: 1}.get(len(core_quitters), -M))
    if not core_quitters:
        return B
    rivals = core_quitters - {player}
    if not rivals:
        return F(0)
    if len(rivals) == 1:
        waiting = 4 if partner(player) in rivals else -1
    else:
        waiting = K
    joining = sum(10 if j == predecessor(player) else -30 for j in rivals)
    return F(waiting + (joining if player in core_quitters else 0))


def action_value(player, forced_action, hazards, timeout):
    value = F(0)
    others = [j for j in PLAYERS if j != player]
    for actions in product((0, 1), repeat=len(others)):
        probability = F(1)
        quitters = {player} if forced_action else set()
        for rival, action in zip(others, actions):
            probability *= hazards[rival] if action else 1 - hazards[rival]
            if action:
                quitters.add(rival)
        value += probability * (
            terminal(player, quitters) if quitters else timeout[player]
        )
    return value


def check_transition(d, a, c):
    hazards = dict(zip(PLAYERS, (d, a, c, F(0), F(0))))
    timeout = {
        "D": -30 * (a + c) / ((1 - a) * (1 - c)),
        "A": (10 * d - 30 * c) / ((1 - d) * (1 - c)),
        "B": (10 * a - 30 * d) / ((1 - d) * (1 - a)),
        "5": F(1),
    }
    timeout["C"] = 2 - sum(timeout[i] for i in ("D", "A", "B"))
    partner_mass = (timeout["D"] + timeout["B"] + 2) / 6
    other_mass = 1 - partner_mass
    weights = {
        "D": (timeout["B"] + other_mass) / 4,
        "B": (timeout["D"] + other_mass) / 4,
        "C": (timeout["A"] + partner_mass) / 4,
    }
    weights["A"] = other_mass - weights["C"]
    assert all(weight > 0 for weight in weights.values())
    assert sum(weights.values()) == 1
    for player in PLAYERS:
        assert timeout[player] == sum(
            weight * terminal(player, {actor}) for actor, weight in weights.items()
        )

    current = {}
    for player in PLAYERS:
        wait = action_value(player, 0, hazards, timeout)
        quit_now = action_value(player, 1, hazards, timeout)
        if hazards[player] > 0:
            assert wait == quit_now
        else:
            assert wait >= quit_now
        current[player] = wait

    collision = a * c + d * (a + c - 2 * a * c)
    core_hazard = 1 - (1 - d) * (1 - a) * (1 - c)
    assert 0 < collision < F(1, 3601)
    assert current["5"] == 1 - (M + 1) * collision > 0
    assert all(not (values[i] < 0 and values[partner(i)] < 0)
               for i in CORE for values in (current, timeout))
    return current, timeout, collision, core_hazard


def check_negative_head_bounds():
    """Check the rational margins in the first-actor exclusion."""
    k = K - 3
    ell = K + 2
    cap = F(1, M + 1)
    q = F(42, 10**6)
    c_bound = F(26, 1000)
    d_bound = F(1, 1000)
    assert (F(85, 100) * k) ** 2 < 4 * F(89, 3) * 25 * 3224
    assert F(15, 100) * cap < q
    assert 26 * c_bound**2 - k * cap * c_bound + 31 * cap > 0
    assert 52 * c_bound - k * cap > 0
    left = cap - F(3224, k**2) + 2 * d_bound * cap
    assert 0 < left and left**2 < 3224 * (2 * d_bound / k) ** 2
    assert (F(94, 100) * k) ** 2 < 3600 * 3224
    assert F(24, 100) < F(30 * 31, k) - 10 * d_bound
    assert 30 * c_bound / ((1 - d_bound) * (1 - c_bound)) < F(81, 100)

    lead_debt = F(94, 100)
    low_middle_debt = F(24, 100)
    high_middle_debt = F(81, 100)
    assert F(30, 26) * lead_debt > 1
    small_head = F(543, 10**5)
    assert q / (low_middle_debt / 31) < small_head
    assert 31 * small_head + 26 * (high_middle_debt / 31) < F(85, 100)
    assert (lead_debt - 31 * small_head) / 26 > F(31, k)
    large_tail = lead_debt / 26
    assert 9 * q / large_tail - 31 * large_tail + ell * q < -high_middle_debt
    small_rival = F(255, 10**5)
    assert q / (lead_debt / 57) < small_rival
    assert 57 * small_rival < low_middle_debt
    assert 31 * (lead_debt - 31 * small_rival) / 26 - k * q > high_middle_debt


backward, backward_next, bx, bh = check_transition(
    F(31, 200000), F(1, 500), F(1, 20000)
)
assert backward["A"] < 0 and backward["B"] > B
assert backward_next["D"] < 0 and backward_next["A"] > B
assert bx / bh < F(1, 3601)

forward, forward_next, fx, fh = check_transition(
    F(149, 100000), F(1, 200), F(1, 2000)
)
assert forward["D"] < 0 and forward["A"] > B
assert forward_next["A"] < 0 and forward_next["B"] > B
assert fx / fh > F(1, 3601)
assert (M + 1) * fx - fh > F(1, 200)

assert 10**125 > 500000 * 9**125
assert 75 * 30**124 > 31**124
check_negative_head_bounds()
print("Both exact triple transitions, both power bounds, and the lead-quote margins verified.")
