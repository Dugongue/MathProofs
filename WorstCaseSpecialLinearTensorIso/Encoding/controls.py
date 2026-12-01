"""Finite checks for modular determinant assembly."""

from itertools import permutations, product
from random import Random


def prime_powers(modulus):
    for prime in range(2, modulus + 1):
        power = 1
        while modulus % prime == 0:
            power *= prime
            modulus //= prime
        if power > 1:
            yield prime, power


def congruence_divisors(columns, row_count, prime, modulus):
    """Return row transforms and divisibility tests after local diagonalization."""
    rows = [[col[i] % modulus for col in columns] for i in range(row_count)]
    transforms = [[int(i == j) for j in range(row_count)] for i in range(row_count)]
    divisors = [modulus] * row_count

    for pivot in range(min(row_count, len(columns))):
        # Choose an entry of minimum valuation in the remaining rectangle.
        for divisor in (prime**v for v in range(modulus.bit_length())):
            if divisor >= modulus:
                return transforms, divisors
            positions = (
                (i, j)
                for i in range(pivot, row_count)
                for j in range(pivot, len(columns))
                if rows[i][j] % (prime * divisor) != 0
            )
            position = next(positions, None)
            if position is not None:
                break

        i, j = position
        rows[pivot], rows[i] = rows[i], rows[pivot]
        transforms[pivot], transforms[i] = transforms[i], transforms[pivot]
        for row in rows:
            row[pivot], row[j] = row[j], row[pivot]
        unit = pow(rows[pivot][pivot] // divisor, -1, modulus)
        rows[pivot] = [unit * entry % modulus for entry in rows[pivot]]
        transforms[pivot] = [unit * entry % modulus for entry in transforms[pivot]]
        for i in range(pivot + 1, row_count):
            factor = rows[i][pivot] // divisor
            rows[i] = [(a - factor * b) % modulus for a, b in zip(rows[i], rows[pivot])]
            transforms[i] = [
                (a - factor * b) % modulus for a, b in zip(transforms[i], transforms[pivot])
            ]

        # Column operations clear the rest of the pivot row, affecting no
        # entries strictly below it because the pivot column is already clear.
        rows[pivot][pivot + 1 :] = [0] * (len(columns) - pivot - 1)
        divisors[pivot] = divisor
    return transforms, divisors


def allowed(columns, rhs_prefix, modulus):
    row_count = len(rhs_prefix) + 3
    tests = []
    for prime, power in prime_powers(modulus):
        rows, divisors = congruence_divisors(columns, row_count, prime, power)
        for row, divisor in zip(rows, divisors):
            fixed = sum(a * b for a, b in zip(row, rhs_prefix))
            tests.append((row[-3:], divisor, fixed))

    return {
        target
        for target in product(range(modulus), repeat=3)
        if all(
            (fixed + sum(a * b for a, b in zip(row, target))) % divisor == 0
            for row, divisor, fixed in tests
        )
    }


def add(lhs, rhs, modulus):
    return tuple((a + b) % modulus for a, b in zip(lhs, rhs))


def compare_case(modulus, left, right, parities, offsets, groups, calibration, free):
    count = len(left)
    sign = modulus // 2 if modulus % 2 == 0 else 0
    left_offsets, right_offsets = offsets
    row_type = [
        (i, ip)
        for i in range(count)
        for ip in range(i + 1, count)
        if sign and parities[left[i]] == parities[left[ip]]
    ]
    rhs = [1] * (2 * count + len(row_type))
    edges = {}
    columns = []
    for i, a in enumerate(left):
        for j, b in enumerate(right):
            if a != b:
                continue
            profile = {
                tuple((x - y + z) % modulus for x, y, z in zip(left_offsets[i], right_offsets[j], h))
                for h in groups[a]
            }
            edges[i, j] = profile
            for charge in profile:
                col = [0] * len(rhs) + list(charge)
                col[i] = col[count + j] = 1
                columns.append(col)
    for row, (i, ip) in enumerate(row_type, 2 * count):
        for j, jp in product(range(count), repeat=2):
            if j != jp and (i, j) in edges and (ip, jp) in edges:
                charge = [sign * p * (j > jp) for p in parities[left[i]]]
                col = [0] * len(rhs) + charge
                col[row] = 1
                columns.append(col)
    for index in free:
        col = [0] * (len(rhs) + 3)
        col[len(rhs) + index] = 1
        columns.append(col)

    modular = {add(calibration, z, modulus) for z in allowed(columns, rhs, modulus)}
    matching = set()
    for perm in permutations(range(count)):
        if not all((i, j) in edges for i, j in enumerate(perm)):
            continue
        possible = {calibration}
        for i, j in enumerate(perm):
            possible = {add(z, a, modulus) for z in possible for a in edges[i, j]}
        for i, ip in row_type:
            if perm[i] > perm[ip]:
                charge = tuple(sign * p for p in parities[left[i]])
                possible = {add(z, charge, modulus) for z in possible}
        for index in free:
            possible = {
                z[:index] + ((z[index] + v) % modulus,) + z[index + 1 :]
                for z in possible
                for v in range(modulus)
            }
        matching |= possible
    assert matching == modular, (modulus, left, right, matching ^ modular)
    return len(matching)


def random_controls():
    rng = Random(392622)
    total = 0
    cases = 0
    for modulus in (2, 3, 4, 6, 7, 8):
        for _ in range(12):
            count = rng.randrange(1, 6)
            types = rng.randrange(1, 4)
            left = [rng.randrange(types) for _ in range(count)]
            parities = [tuple(rng.randrange(2) for _ in range(3)) for _ in range(types)]
            left.sort(key=parities.__getitem__)
            right = left[:]
            rng.shuffle(right)
            right.sort(key=parities.__getitem__)
            offsets = [
                [tuple(rng.randrange(modulus) for _ in range(3)) for _ in range(count)]
                for _ in range(2)
            ]
            groups = []
            for _ in range(types):
                generators = [
                    [rng.randrange(modulus) for _ in range(3)] for _ in range(rng.randrange(3))
                ]
                groups.append(
                    {
                        tuple(sum(a * v[i] for a, v in zip(powers, generators)) % modulus for i in range(3))
                        for powers in product(range(modulus), repeat=len(generators))
                    }
                )
            calibration = tuple(rng.randrange(modulus) for _ in range(3))
            free = [i for i in range(3) if rng.randrange(8) == 0]
            total += compare_case(modulus, left, right, parities, offsets, groups, calibration, free)
            cases += 1
    print(f"{cases} matching vs. modular profiles agree, with {total} accepted determinant tuples")


def shift_controls():
    checked = 0
    for modulus in range(2, 8):
        indices = tuple(range(modulus))
        shifts = {
            perm
            for perm in permutations(indices)
            if all(perm[(a + 1) % modulus] == (perm[a] + 1) % modulus for a in indices)
        }
        assert len(shifts) == modulus
        assert sum(perm[0] == 0 for perm in shifts) == 1
        inputs = list(product(indices, repeat=3))
        for coeff in ((2, 0, 0), (2, 2, 2), (2, 4, 1), (3, 1, 0)):
            def value(vector):
                return sum(a * b for a, b in zip(coeff, vector)) % modulus

            kernel = [vector for vector in inputs if value(vector) == 0]
            for translation in inputs:
                image = {add(vector, translation, modulus) for vector in kernel}
                fiber = {vector for vector in inputs if value(vector) == value(translation)}
                assert image == fiber
                checked += 1
    print(f"{checked} equation-fiber translations and cyclic slot centralizers agree")


if __name__ == "__main__":
    random_controls()
    shift_controls()
