"""Exact finite checks for the ten-actor observer example. Run without flags."""
from fractions import Fraction


def clock_entry(gain, row, column):
    return (0, gain, -1)[(row - column) % 3]


def singleton_table():
    joint = [(i, j) for i in range(3) for j in range(3)]
    rows = [
        [clock_entry(2, k, i) + clock_entry(3, l, j) for i, j in joint] + [-1]
        for k, l in joint
    ]
    rows.append([1 + int(cell == (0, 0)) for cell in joint] + [0])
    return rows


def slope_jump_at(w):
    """Right density minus left density of the first zero-phase set at w."""
    upper = Fraction(1)
    while upper >= w:
        lower = upper / 2
        if w == upper:
            return -1
        if w == lower:
            return 1
        upper /= 8
    return 0


def finite_premium_jump(z, periods):
    """Derivative jump of the first partial interval and 'periods' full intervals."""
    jump = -Fraction(slope_jump_at(z / 3), 3)
    for n in range(1, periods + 1):
        scale = 3 ** (3 * n)
        jump += Fraction(slope_jump_at(z / scale), scale)
        jump -= Fraction(slope_jump_at(z / (3 * scale)), 3 * scale)
    return jump


def main():
    matrix = singleton_table()
    assert len(matrix) == 10 and all(len(row) == 10 for row in matrix)
    assert all(matrix[i][i] == 0 for i in range(10))
    assert min(map(min, matrix)) == -2 and max(map(max, matrix)) == 5
    assert all(min(column) < 0 for column in zip(*matrix))
    retained = []
    for m in range(1, 33):
        n = 1
        while 3**n < 2**m:
            n += 1
        z = Fraction(3 ** (3 * n), 2 ** (3 * m))
        if 1 < z < 3:
            jump = finite_premium_jump(z, 32)
            assert jump == -Fraction(1, 3 ** (3 * n))
            assert z * jump == -Fraction(1, 2 ** (3 * m))
            retained.append((m, n, z, jump))
    assert retained[0] == (3, 2, Fraction(729, 512), -Fraction(1, 729))
    assert len(set(row[2] for row in retained)) == len(retained)
    print("Verified the matrix diagonal and payoff bounds, and the finite section at",
          len(retained), "distinct rational corners.")
    print("First stock-coordinate corner and derivative jump:", *retained[0][2:])


if __name__ == "__main__":
    main()
