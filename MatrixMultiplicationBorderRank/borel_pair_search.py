"""Enumerate low-dimensional Borel pair-space patterns and test exterior maps."""

from argparse import ArgumentParser
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product

N = 3
ROOTS = tuple((j, k) for j in range(N) for k in range(N) if j != k)
ROOT = {pair: 1 << t for t, pair in enumerate(ROOTS)}
FROZEN = (Fraction(1), Fraction(-1, 2), Fraction(-1), None)
FREE = "free"
PATTERN_DIMENSION = 1


def fiber_patterns():
    """B-stable subspaces in sl_3, with the Cartan line left symbolic."""
    for mask in range(1 << len(ROOTS)):
        forced = set()
        compatible = True
        for j, k in ROOTS:
            if not mask & ROOT[j, k]:
                continue
            for s in range(N - 1):
                if j == s + 1 and k == s:
                    forced.add(FROZEN[2 + s])
                    continue
                if j == s + 1 and not mask & ROOT[s, k]:
                    compatible = False
                if k == s and not mask & ROOT[j, s + 1]:
                    compatible = False
        if not compatible:
            continue
        allowed = {FROZEN[s] for s in range(N - 1) if not mask & ROOT[s, s + 1]}
        if not forced:
            yield mask, 0, None
        if len(allowed) <= 1 and len(forced | allowed) <= 1:
            pinned = forced | allowed
            yield mask, 1, next(iter(pinned)) if pinned else FREE
        if not allowed:
            yield mask, 2, None


def dimensions(fiber):
    return fiber[0].bit_count() + fiber[PATTERN_DIMENSION]


def containment(small, big):
    if small[0] & ~big[0] or small[1] > big[1]:
        return False
    if small[1] == big[1] == 1:
        return small[2] == big[2] or FREE in (small[2], big[2])
    return True


def unify(grid):
    """Adjacent one-dimensional Cartans have identical lines."""
    grid = list(grid)
    pending = {index for index, fiber in enumerate(grid) if fiber[1] == 1}
    component_count = 0
    while pending:
        queue = [pending.pop()]
        component = []
        for index in queue:
            component.append(index)
            a, b = divmod(index, N)
            for i, j in ((a - 1, b), (a + 1, b), (a, b - 1), (a, b + 1)):
                neighbor = i * N + j
                if 0 <= i < N and 0 <= j < N and neighbor in pending:
                    queue.append(neighbor)
                    pending.remove(neighbor)
        pinned = {grid[index][2] for index in component if grid[index][2] != FREE}
        if len(pinned) > 1:
            return None
        line = next(iter(pinned)) if pinned else FREE
        component_count += line == FREE
        for index in component:
            mask, dim, _ = grid[index]
            grid[index] = mask, dim, line
    assert component_count <= 1
    return tuple(grid)


def all_patterns(total):
    fibers = tuple(fiber_patterns())

    def recurse(grid, budget):
        if len(grid) == N * N:
            if budget == 0:
                result = unify(grid)
                if result is not None:
                    yield result
            return
        row, column = divmod(len(grid), N)
        for fiber in fibers:
            size = dimensions(fiber)
            if size > budget:
                continue
            if row and not containment(fiber, grid[-N]):
                continue
            if column and not containment(fiber, grid[-1]):
                continue
            yield from recurse((*grid, fiber), budget - size)

    return sorted(set(recurse((), total)), key=repr)


def pair_space(grid, parameter):
    """Represent vectors by terms (A index, B index, integral coefficient)."""
    vectors = []
    for corner in range(N * N):
        outer_a, outer_b = divmod(corner, N)
        i, k = N - 1 - outer_a, outer_b

        def monomial(j, l, coeff=1):
            return i * N + j, l * N + k, coeff

        vectors.append(tuple(monomial(j, j) for j in range(N)))
        mask, dimension, line = grid[corner]
        vectors.extend((monomial(j, l),) for j, l in ROOTS if mask & ROOT[j, l])
        if dimension == 2:
            lines = (Fraction(0), None)
        elif dimension == 1:
            lines = (parameter if line == FREE else line,)
        else:
            lines = ()
        for z in lines:
            x, y = (0, 1) if z is None else (z.denominator, z.numerator)
            vectors.append(tuple(monomial(j, j, c) for j, c in enumerate((x, y, -x - y)) if c))
    return vectors


def exterior_columns(e_basis, side):
    if side == "A":
        for vector in e_basis:
            for a in range(N * N):
                yield {(*sorted((i, a)), j): (c if i < a else -c) for i, j, c in vector if i != a}
    elif side == "B":
        for vector in e_basis:
            for b in range(N * N):
                yield {(i, *sorted((j, b))): (c if j < b else -c) for i, j, c in vector if j != b}
    else:
        for vector in e_basis:
            for a, b in product(range(N * N), repeat=2):
                yield {(*sorted((i, a)), *sorted((j, b))): (c if (i < a) == (j < b) else -c)
                       for i, j, c in vector if i != a and j != b}


def sparse_rank(columns, prime, cutoff=None):
    pivots = {}
    for raw in columns:
        vector = {key: c % prime for key, c in raw.items() if c % prime}
        while vector:
            first = min(vector)
            factor = vector[first]
            if first not in pivots:
                scale = pow(factor, -1, prime)
                pivots[first] = {key: (c * scale) % prime for key, c in vector.items()}
                if cutoff is not None and len(pivots) >= cutoff:
                    return len(pivots)
                break
            for key, c in pivots[first].items():
                value = (vector.get(key, 0) - factor * c) % prime
                if value:
                    vector[key] = value
                elif key in vector:
                    del vector[key]
    return len(pivots)


def rational_rank(columns):
    pivots = {}
    for raw in columns:
        vector = {key: Fraction(c) for key, c in raw.items() if c}
        while vector:
            first = min(vector)
            factor = vector[first]
            if first not in pivots:
                pivots[first] = {key: c / factor for key, c in vector.items()}
                break
            for key, c in pivots[first].items():
                value = vector.get(key, 0) - factor * c
                if value:
                    vector[key] = value
                else:
                    vector.pop(key, None)
    return len(pivots)


def bounds(r):
    return 8 * r, 8 * r, 81 * r - 17 * r - r * (r - 1) // 2


def test(grid, parameter, r, prime):
    vectors = pair_space(grid, parameter)
    actual = []
    for side, cutoff in zip(("A", "B", "AB"), bounds(r)):
        rank = sparse_rank(exterior_columns(vectors, side), prime, cutoff + 1)
        actual.append(rank)
        if rank > cutoff:
            return side, actual
    return "pass", actual


def exact_point_test(grid, parameter, r, prime):
    status, ranks = test(grid, parameter, r, prime)
    if status != "pass":
        return None
    E = pair_space(grid, parameter)
    exact_ranks = tuple(rational_rank(exterior_columns(E, side)) for side in ("A", "B", "AB"))
    if any(rank > bound for rank, bound in zip(exact_ranks, bounds(r))):
        return None
    return exact_ranks


def output_weight(key, side):
    weight = [0] * 9
    split = 1 if side == "B" else 2
    for i, j in (divmod(a, 3) for a in key[:split]):
        weight[i] -= 1
        weight[3 + j] += 1
    for j, k in (divmod(b, 3) for b in key[split:]):
        weight[3 + j] -= 1
        weight[6 + k] += 1
    return tuple(weight)


def parametric_blocks(grid, side):
    """Represent columns by their two integral evaluations at 0 and 1."""
    blocks = defaultdict(list)
    at_zero = exterior_columns(pair_space(grid, Fraction(0)), side)
    at_one = exterior_columns(pair_space(grid, Fraction(1)), side)
    for zero, one in zip(at_zero, at_one, strict=True):
        if zero or one:
            key = next(iter(zero or one))
            blocks[output_weight(key, side)].append((zero, one))
    return [blocks[w] for w in sorted(blocks)]


def generic_block_rank(block):
    varying = sum(left != right for left, right in block)

    def columns(t):
        for zero, one in block:
            keys = zero.keys() | one.keys()
            yield {row: (1 - t) * zero.get(row, 0) + t * one.get(row, 0) for row in keys}

    # Every minor has degree at most varying, irrespective of its size.
    return max(rational_rank(columns(t)) for t in range(varying + 1))


def generic_ranks(grid):
    return tuple(sum(map(generic_block_rank, parametric_blocks(grid, side))) for side in ("A", "B", "AB"))


def ranked_submatrix(columns, value, prime, cutoff, reverse=False):
    """Find row and column indices of an exact minor via a modular witness."""
    pivots = {}
    chosen = []
    for index in (range(len(columns) - 1, -1, -1) if reverse else range(len(columns))):
        zero, one = columns[index]
        vector = {}
        for row in zero.keys() | one.keys():
            initial = zero.get(row, 0)
            entry = (initial + value * (one.get(row, 0) - initial)) % prime
            if entry:
                vector[row] = entry
        while vector:
            first = min(vector)
            factor = vector[first]
            if first not in pivots:
                scale = pow(factor, -1, prime)
                pivots[first] = {key: (c * scale) % prime for key, c in vector.items()}
                chosen.append(index)
                if len(chosen) >= cutoff:
                    return tuple(pivots), tuple(chosen)
                break
            for key, c in pivots[first].items():
                entry = (vector.get(key, 0) - factor * c) % prime
                if entry:
                    vector[key] = entry
                elif key in vector:
                    del vector[key]
    return tuple(pivots), tuple(chosen)


def determinant(matrix):
    """Bareiss fraction-free elimination over the integers."""
    n = len(matrix)
    if n == 0:
        return 1
    prev = sign = 1
    for k in range(n - 1):
        if matrix[k][k] == 0:
            swap = next((j for j in range(k + 1, n) if matrix[j][k]), None)
            if swap is None:
                return 0
            matrix[k], matrix[swap] = matrix[swap], matrix[k]
            sign = -sign
        pivot = matrix[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                value, residual = divmod(matrix[i][j] * pivot - matrix[i][k] * matrix[k][j], prev)
                assert residual == 0
                matrix[i][j] = value
            matrix[i][k] = 0
        prev = pivot
    return sign * matrix[-1][-1]


def trim(poly):
    while poly and not poly[-1]:
        poly.pop()
    return poly


def multiply(a, b):
    ans = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            ans[i + j] += x * y
    return trim(ans)


def monic(poly):
    return [Fraction(x, poly[-1]) for x in poly] if poly else []


def remainder(a, b):
    a = list(a)
    while len(a) >= len(b):
        k = len(a) - len(b)
        scale = a[-1] / b[-1]
        for j, x in enumerate(b):
            a[k + j] -= scale * x
        trim(a)
    return a


def gcd(a, b):
    a, b = monic(a), monic(b)
    while b:
        a, b = b, monic(remainder(a, b))
    return a


def quotient(a, b):
    a = list(a)
    answer = [0] * (len(a) - len(b) + 1)
    while len(a) >= len(b):
        k = len(a) - len(b)
        scale = a[-1] / b[-1]
        answer[k] = scale
        for j, x in enumerate(b):
            a[k + j] -= scale * x
        trim(a)
    assert not a
    return monic(answer)


def squarefree(poly):
    if len(poly) < 2:
        return poly
    return quotient(poly, gcd(poly, [i * x for i, x in enumerate(poly) if i]))


def evaluate(poly, x):
    answer = 0
    for y in reversed(poly):
        answer = answer * x + y
    return answer


def interpolate(values):
    """Interpolate at consecutive nonnegative integers using forward differences."""
    product_poly = [Fraction(1)]
    result = [Fraction(0)] * len(values)
    for i in range(len(values)):
        for j, c in enumerate(product_poly):
            result[j] += c * values[0]
        values = [b - a for a, b in zip(values, values[1:])]
        product_poly = [x / (i + 1) for x in multiply(product_poly, [-i, 1])]
    return trim(result)


def minor_poly(block, rows, chosen):
    if not chosen:
        return [1]
    columns = [block[j] for j in chosen]
    degree = sum(left != right for left, right in columns)
    if degree == 0:
        # The modular pivot selection already proves that this constant is nonzero.
        return [1]
    initial = [[zero.get(row, 0) for zero, _ in columns] for row in rows]
    change = [[one.get(row, 0) - zero.get(row, 0) for zero, one in columns] for row in rows]
    values = [determinant([[a + t * b for a, b in zip(x, y)] for x, y in zip(initial, change)])
              for t in range(degree + 1)]
    return monic(interpolate(values))


def rank_minor_polynomial(blocks, cutoff, sample, prime, reverse):
    minors = []
    total = 0
    for block in reversed(blocks) if reverse else blocks:
        rows, chosen = ranked_submatrix(block, sample, prime, cutoff - total, reverse)
        total += len(chosen)
        minors.append((block, rows, chosen))
        if total >= cutoff:
            ans = [Fraction(1)]
            for raw, rows, chosen in minors:
                ans = multiply(ans, minor_poly(raw, rows, chosen))
            assert ans
            return monic(ans)
    return None


def exact_parameter_candidates(grid, r, prime):
    """Return a proved affine superset in polynomial form and an infinity flag."""
    block_data = [(parametric_blocks(grid, side), bound + 1)
                  for side, bound in zip(("A", "B", "AB"), bounds(r))]
    finite = []
    for sample in (0, 1, 2, 3, -1, 4, -2, 5, -3, 6):
        for reverse in (False, True):
            for blocks, cutoff in block_data:
                witness = rank_minor_polynomial(blocks, cutoff, sample, prime, reverse)
                if witness is not None:
                    finite = gcd(finite, witness)
            if finite == [1]:
                break
        if finite == [1]:
            break
    infinity = test(grid, None, r, prime)[0] == "pass"
    return squarefree(finite), infinity


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("r", type=int, choices=(16, 17, 18, 19))
    parser.add_argument("--prime", type=int, default=1009)
    parser.add_argument("--prove-parameters", action="store_true")
    parser.add_argument("--certify-r17", action="store_true", help="verify exact coverage and exact ranks at survivor points")
    parser.add_argument("--certify-generic", action="store_true", help="verify all complex parameters passing the rank tests")
    args = parser.parse_args()
    patterns = all_patterns(args.r - 9)
    print("patterns", len(patterns), "free", sum(any(fiber[2] == FREE for fiber in grid) for grid in patterns), flush=True)
    if args.certify_generic:
        fixed = []
        entire = []
        isolated = []
        counts = Counter()
        for index, grid in enumerate(patterns):
            if all(fiber[2] != FREE for fiber in grid):
                exact_ranks = exact_point_test(grid, Fraction(0), args.r, args.prime)
                if exact_ranks is not None:
                    fixed.append((index, exact_ranks))
                continue
            generic = generic_ranks(grid)
            if all(a <= b for a, b in zip(generic, bounds(args.r))):
                entire.append((index, generic))
                continue
            polynomial, infinity = exact_parameter_candidates(grid, args.r, args.prime)
            assert polynomial, (index, polynomial)
            counts[len(polynomial) - 1] += 1
            if infinity and exact_point_test(grid, None, args.r, args.prime) is not None:
                isolated.append((index, None))
            for root in (Fraction(-1, 2), Fraction(1)):
                if len(polynomial) > 1 and evaluate(polynomial, root) == 0:
                    polynomial = quotient(polynomial, [-root, 1])
                    if exact_point_test(grid, root, args.r, args.prime) is not None:
                        isolated.append((index, root))
            assert polynomial == [1], (index, polynomial)
        print("fixed", len(fixed), "entire families", len(entire), "isolated", len(isolated), "gcd degrees", counts, flush=True)
        print("isolated", isolated, flush=True)
        return
    if args.certify_r17:
        assert args.r == 17 and len(patterns) == 227
        survivors = []
        isolated = []
        template_degrees = Counter()
        for index, grid in enumerate(patterns):
            if all(fiber[2] != FREE for fiber in grid):
                exact_ranks = exact_point_test(grid, Fraction(0), 17, args.prime)
                if exact_ranks is not None:
                    survivors.append((index, exact_ranks))
                continue
            polynomial, infinity = exact_parameter_candidates(grid, 17, args.prime)
            assert polynomial and not infinity, (index, polynomial, infinity)
            template_degrees[len(polynomial) - 1] += 1
            # Exact divisions certify factorization, independently of the root search.
            for root in (Fraction(-1, 2), Fraction(1)):
                if len(polynomial) > 1 and evaluate(polynomial, root) == 0:
                    polynomial = quotient(polynomial, [-root, 1])
                    exact_ranks = exact_point_test(grid, root, 17, args.prime)
                    if exact_ranks is not None:
                        isolated.append((index, root, exact_ranks))
            assert polynomial == [1], (index, polynomial)
        assert template_degrees == {1: 26, 2: 3}, template_degrees
        assert len(survivors) == 49
        assert [(i, t) for i, t, _ in isolated] == [(89, 1), (99, Fraction(-1, 2)), (106, Fraction(-1, 2)),
                                                     (110, Fraction(-1, 2)), (110, 1), (111, 1)]
        print("verified fixed survivor ranks", survivors, flush=True)
        print("verified isolated survivor ranks", isolated, flush=True)
        print("complete classification", len(survivors) + len(isolated), flush=True)
        return
    counts = Counter()
    for index, grid in enumerate(patterns):
        if args.prove_parameters and any(fiber[2] == FREE for fiber in grid):
            polynomial, infinity = exact_parameter_candidates(grid, args.r, args.prime)
            counts["proved affine degrees", len(polynomial)-1, infinity] += 1
            if polynomial:
                accepted = []
                trial_roots = sorted({Fraction(a, b) for a in range(-20, 21) for b in range(1, 11)})
                for root in trial_roots:
                    if len(polynomial) > 1 and evaluate(polynomial, root) == 0:
                        polynomial = quotient(polynomial, [-root, 1])
                        if test(grid, root, args.r, args.prime)[0] == "pass":
                            accepted.append(root)
                print("parameters", index, "possible", accepted, "remaining", polynomial, "infinity", infinity, flush=True)
            else:
                print("unresolved family", index, "infinity", infinity, flush=True)
            continue
        parameters = (*FROZEN, Fraction(0), Fraction(2), Fraction(3)) if any(fiber[2] == FREE for fiber in grid) else (Fraction(0),)
        for parameter in parameters:
            status, ranks = test(grid, parameter, args.r, args.prime)
            counts[status] += 1
            if status == "pass":
                print(index, parameter, ranks, grid, flush=True)
    print(counts, flush=True)


if __name__ == "__main__":
    main()
