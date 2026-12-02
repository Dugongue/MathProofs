"""Exact controls for the annotated nuclear-coordinate tree evaluator."""

from itertools import permutations, product
from random import Random


def compose(x, y):
    return tuple(x[value] for value in y)


def perm_inverse(x):
    return tuple(x.index(value) for value in range(3))


PERMS = tuple(permutations(range(3)))
UNIT = ((0, 1, 2), 0)
STEP = (1, 2, 0)


def multiply(a, b):
    return compose(a[0], b[0]), a[1] ^ b[1]


def invert(a):
    return perm_inverse(a[0]), a[1]


def automorphism(q, a):
    multiplier = UNIT[0]
    for _ in range(q % 3):
        multiplier = compose(multiplier, STEP)
    return compose(compose(multiplier, a[0]), perm_inverse(multiplier)), a[1]


def defect(q, r):
    return UNIT[0], int((q, r) in {(1, 2), (2, 2)})


def loop_multiply(x, y):
    a, q = x
    b, r = y
    return multiply(multiply(a, automorphism(q, b)), defect(q, r)), (q+r) % 3


ELEMENTS = tuple((a, q) for a in product(PERMS, range(2)) for q in range(3))
RIGHT = {(loop_multiply(x, y), y): x for x, y in product(ELEMENTS, repeat=2)}
LEFT = {(x, loop_multiply(x, y)): y for x, y in product(ELEMENTS, repeat=2)}
assert len(RIGHT) == len(LEFT) == len(ELEMENTS)**2


def make_tree(rng, remaining):
    if remaining == 0 or rng.randrange(5) == 0:
        value = rng.choice(ELEMENTS)
        return value, ('atom', value[0])
    x, a = make_tree(rng, remaining-1)
    y, b = make_tree(rng, remaining-1)
    q, r = x[1], y[1]
    op = rng.randrange(3)
    if op == 0:
        value = loop_multiply(x, y)
        expression = ('product', a, ('product', ('phi', q, b), ('atom', defect(q, r))))
    elif op == 1:
        value = RIGHT[x, y]
        w = value[1]
        expression = ('product', ('product', a, ('inverse', ('atom', defect(w, r)))),
                      ('phi', w, ('inverse', b)))
    else:
        value = LEFT[x, y]
        w = value[1]
        expression = ('phi', -q, ('product', ('product', ('inverse', a), b),
                                  ('inverse', ('atom', defect(q, w)))))
    return value, expression


def table(expression):
    records = []

    def index(term, parent):
        i = len(records)
        records.append(None)
        if term[0] == 'product':
            parts = [index(child, i) for child in term[1:]]
        elif term[0] == 'phi':
            parts = [term[1], index(term[2], i)]
        elif term[0] == 'inverse':
            parts = [index(term[1], i)]
        else:
            parts = [term[1]]
        records[i] = (parent, term[0], parts)
        return i

    index(expression, -1)
    return records


def evaluate(records):
    total = UNIT
    current, previous = 0, -1
    parity = 0
    while current != -1:
        parent, kind, parts = records[current]
        if kind == 'atom':
            value = parts[0]
            ancestor = parent
            while ancestor != -1:
                former, operation, arguments = records[ancestor]
                if operation == 'phi':
                    value = automorphism(arguments[0], value)
                if operation == 'inverse':
                    value = invert(value)
                ancestor = former
            total = multiply(total, value)
            nxt = parent
        elif kind == 'product':
            if previous == parent:
                nxt = parts[parity]
            elif previous == parts[parity]:
                nxt = parts[1-parity]
            else:
                nxt = parent
        else:
            nxt = parts[-1] if previous == parent else parent
            if kind == 'inverse':
                parity ^= 1
        previous, current = current, nxt
    return total


def central_extension_obstructions():
    # Test the symbolic pair-coordinate identities without constructing the
    # 2^49 possible central coordinates of the first extension.
    def mask(x, y):
        return (1 << (7*(x-1) + y-1)) if x and y else 0

    def times(x, y):
        return x[0] ^ y[0] ^ mask(x[1], y[1]), (x[1]+y[1]) % 8

    for x in range(1, 8):
        y = next(i for i in range(1, 8) if i != x)
        a, b, c = (0, x), (0, y), (0, 1)
        lhs, rhs = times(times(a, b), c), times(a, times(b, c))
        assert (lhs[0] ^ rhs[0]) & mask(x, y)
    cases = 0
    for x, z in permutations(range(1, 8), 2):
        for y in range(1, 8):
            if y in {x, z, (-x) % 8, (z-(x+z)) % 8}:
                continue
            a, b, c = (0, x), (0, y), (0, z)
            lhs, rhs = times(a, times(b, times(a, c))), times(times(times(a, b), a), c)
            assert (lhs[0] ^ rhs[0]) & mask(x, z)
            cases += 1
    return cases


if __name__ == '__main__':
    rng = Random(821179)
    for i in range(1000):
        expected, expression = make_tree(rng, 1+i % 8)
        assert evaluate(table(expression)) == expected[0]
    controls = central_extension_obstructions()
    print(f"1000 exact annotated tree evaluations over a nonabelian nuclear kernel.")
    print(f"All seven left-nucleus obstructions and {controls} left Moufang witnesses passed.")
