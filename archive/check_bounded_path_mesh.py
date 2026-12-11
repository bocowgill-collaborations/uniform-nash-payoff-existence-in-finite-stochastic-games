#!/usr/bin/env python3
"""Check exact examples and print the rational mesh obligations for the four-cycle."""

import argparse
from fractions import Fraction
from itertools import combinations


def arm_rate(pair):
    return [Fraction(1, 3) if i >= 6 else Fraction(1, 6) if i // 2 == pair else 0
            for i in range(8)]


def lifted_entry(reduced, i, j):
    limit = 2 * len(reduced)
    if i == j:
        return Fraction(0)
    if i >= limit and j >= limit:
        return Fraction(-1)
    if i >= limit:
        return Fraction(1)
    if j >= limit:
        return Fraction(1, 2)
    if i // 2 == j // 2:
        return Fraction(-2)
    return reduced[i // 2][j // 2] - 1


def lifted_matrix(reduced):
    n = 2 * len(reduced) + 2
    return [[lifted_entry(reduced, i, j) for j in range(n)] for i in range(n)]


def receipt(matrix, rate):
    return [sum(a * r for a, r in zip(row, rate)) for row in matrix]


def cumulative_rates(s):
    if s == 0:
        return [Fraction(0)] * 8
    # Phases in increasing s have breakpoints at powers of two.
    high, level = Fraction(1), 0
    while s <= high / 2:
        high /= 2
        level += 1
    half = high / 2
    current = arm_rate((level + 1) % 3)
    total = [value * (s - half) for value in current]
    # Three smaller phases give one lap. Later laps shrink by 1/8.
    for offset in range(1, 4):
        phase = arm_rate((level + offset + 1) % 3)
        length = high / 2 ** (offset + 1)
        total = [value + rate * length * Fraction(8, 7) for value, rate in zip(total, phase)]
    return total



def is_singular(matrix):
    for column in range(len(matrix)):
        pivot = next((row for row in range(column, len(matrix)) if matrix[row][column]), None)
        if pivot is None:
            return True
        matrix[column], matrix[pivot] = matrix[pivot], matrix[column]
        for row in range(column + 1, len(matrix)):
            factor = matrix[row][column] / matrix[column][column]
            for entry in range(column + 1, len(matrix)):
                matrix[row][entry] -= factor * matrix[column][entry]
            matrix[row][column] = 0
    return False


def singular_principal_sets(matrix):
    return {subset for size in range(2, len(matrix) + 1)
            for subset in combinations(range(len(matrix)), size)
            if is_singular([[matrix[i][j] for j in subset] for i in subset])}


def check_splitting_singularities(matrix):
    expected = {(2*p, 2*p+1, 6, 7) for p in range(3)}
    assert singular_principal_sets(matrix) == expected
    amount = Fraction(1, 256)
    reference = [[0 if i == j else -1 if (i < 6) == (j < 6) else 1
                  for j in range(8)] for i in range(8)]
    perturbed = [[(1-amount)*matrix[i][j] + amount*reference[i][j]
                  for j in range(8)] for i in range(8)]
    assert not singular_principal_sets(perturbed)
    b_rate = (2-amount) / (1+amount)
    for pair in range(3):
        trial = [b_rate if i >= 6 else int(i // 2 == pair) for i in range(8)]
        expected_trial = [0 if i // 2 == pair else 1-2*amount if (i//2-pair) % 3 == 1
                          else -Fraction(1, 2)-amount/2 for i in range(6)]
        assert receipt(perturbed, trial)[:6] == expected_trial
    strict_trial = [Fraction(1, 6)] * 6 + [Fraction(23, 24)] * 2
    assert min(receipt(matrix, strict_trial)) > 0
    assert min(receipt(reference, strict_trial)) > 0
    print('Principal supports verified at the original table and its 1/256 perturbation.')


def check_examples():
    original = [[(0, Fraction(1, 2), Fraction(-1, 4))[(i-j) % 3] for j in range(3)]
                for i in range(3)]
    matrix = lifted_matrix(original)
    for cells in (1, 2, 4, 8, 16, 32, 64):
        h = Fraction(1, cells)
        last = cumulative_rates(Fraction(0))
        last_stock = receipt(matrix, last)
        bound = max(abs(x) for row in matrix for x in row) * h
        for j in range(1, cells + 1):
            current = cumulative_rates(j * h)
            stock = receipt(matrix, current)
            step = [x-y for x, y in zip(current, last)]
            assert min(step) >= 0 and sum(step) == h and min(stock) >= 0
            for i, increment in enumerate(step):
                assert increment == 0 or max(last_stock[i], stock[i]) <= bound
            last, last_stock = current, stock
    negative = [[0, -2, Fraction(-1, 2)], [-2, 0, Fraction(-1, 2)],
                [Fraction(-1, 2), Fraction(-1, 2), 0]]
    matrix = lifted_matrix(negative)
    rate = [Fraction(1, 2)] * 4 + [0, 0, 4, 4]
    assert receipt(matrix, rate) == [0, 0, 0, 0, 1, 1, -2, -2]
    weight = [1] * 6 + [Fraction(7, 2)] * 2
    assert all(sum(c * row[j] for c, row in zip(weight, matrix)) < 0 for j in range(8))
    print('Eight-player exact mesh witnesses and endpoint separation verified.')
    check_splitting_singularities(lifted_matrix(original))


def print_ring_mesh(cells):
    # Use units of one mesh interval, so increments sum to one.
    print('(set-logic QF_LRA)')
    print('(set-option :timeout 4000)')
    print('(set-option :memory_max_size 200)')
    for k in range(cells + 1):
        for i in range(4):
            print(f'(declare-const f{k}_{i} Real)')
    for k in range(cells + 1):
        for i in range(4):
            opposite, left, right = [(i + offset) % 4 for offset in (2, 1, 3)]
            # Scale all stocks by 4, so the exact mesh tolerance is 3.
            print(f'(define-fun w{k}_{i} () Real (- (* 3 f{k}_{opposite}) (+ f{k}_{left} f{k}_{right})))')
            print(f'(assert (>= w{k}_{i} 0))')
            if k == 0:
                print(f'(assert (= f0_{i} 0))')
            else:
                j = k - 1
                print(f'(assert (>= f{k}_{i} f{j}_{i}))')
                print(f'(assert (or (= f{k}_{i} f{j}_{i}) (and (<= w{k}_{i} 3) (<= w{j}_{i} 3))))')
        if k > 0:
            terms = ' '.join(f'(- f{k}_{i} f{k-1}_{i})' for i in range(4))
            print(f'(assert (= (+ {terms}) 1))')
    print('(check-sat)')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--ring-mesh', type=int, choices=(1, 2, 4, 8, 16, 32, 64))
    mode = parser.parse_args()
    if mode.ring_mesh:
        print_ring_mesh(mode.ring_mesh)
    else:
        check_examples()


if __name__ == '__main__':
    main()
