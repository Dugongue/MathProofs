"""Mixed (211) square test for two adjacent Borel apolar pair spaces."""

from collections import defaultdict
from itertools import product

from pair_screen import rank_columns, wedge


def columns_left(L):
    # AB factors are local A,B. The extra factors are B,C for wedge over B.
    for ab, (x, z) in product(L, product(range(9), repeat=2)):
        col = {}
        for a, b, coeff in ab:
            if x != b:
                m, sign = wedge(b, x)
                loc = (a, m, z)
                col[loc] = coeff * sign
        if col:
            yield col


def columns_right(L):
    # BC factors are local A,B. The extra factors are A,B for wedge over B.
    for bc, (a, x) in product(L, product(range(9), repeat=2)):
        col = {}
        for b, z, coeff in bc:
            if x != b:
                m, sign = wedge(x, b)
                loc = (a, m, z)
                col[loc] = coeff * sign
        if col:
            yield col


def target_weight(loc):
    a, (b, c), d = loc
    u, v = divmod(a, 3)
    i, j = divmod(b, 3)
    k, l = divmod(c, 3)
    w, x = divmod(d, 3)
    # Encode additive weight as an integer using balanced base 10.
    return 10**x - 10**u + 10**(3 + v) - 10**(3 + i) - 10**(3 + k) + 10**(6 + j) + 10**(6 + l) - 10**(6 + w)


WEIGHT = {(a, (b, c), d): target_weight((a, (b, c), d))
          for a, b, c, d in product(range(9), repeat=4) if b < c}


def group_columns(columns):
    blocks = defaultdict(list)
    for col in columns:
        w = WEIGHT[next(iter(col))]
        assert all(WEIGHT[loc] == w for loc in col)
        blocks[w].append(col)
    return blocks


def screen(left, right, limit):
    total = 0
    for w in left.keys() | right.keys():
        total += rank_columns([*left.get(w, ()), *right.get(w, ())])
        if total > limit:
            return False
    return True
