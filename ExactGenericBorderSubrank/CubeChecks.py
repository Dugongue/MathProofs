"""Binary full-rank witnesses for the equal three-factor thresholds.
Python 3.10+ with assertions enabled. No numerical linear algebra is used.
"""
from itertools import product
from random import Random


def witness(r, n, special, seed):
    """Return number of prescribed zero entries and the binary rank."""
    w = [[(-2 if s == i else 1) * 5**j for j, s in enumerate(special)]
         for i in range(3)]
    assert len(special) == r and set(special) <= {0, 1, 2}
    rng = Random(seed)
    values = {}
    negatives = []
    for q in product(range(r), repeat=3):
        weight = sum(w[i][e] for i, e in enumerate(q))
        assert (weight == 0) == (len(set(q)) == 1)
        if weight < 0:
            negatives.append(q)
        else:
            values[q] = 1 if weight == 0 else rng.getrandbits(1)

    # Bit (i*r+j)*n+e adds slice e to slice j in mode i.
    pivots = {}
    for q in negatives:
        row = 0
        for i, j in enumerate(q):
            for e in range(n):
                if e < r and w[i][e] <= w[i][j]:
                    continue
                a = q[:i] + (e,) + q[i+1:]
                if e >= r and a not in values:
                    values[a] = rng.getrandbits(1)
                if values.get(a, 0):
                    row |= 1 << ((i*r+j)*n+e)
        while row:
            top = row.bit_length()
            if top not in pivots:
                pivots[top] = row
                break
            row ^= pivots[top]
    return len(negatives), len(pivots)


def run():
    for r in range(2, 21):
        n = (r*r+6*r+10)//9 + {11: 1, 17: 1, 18: 1, 19: 2, 20: 2}.get(r, 0)
        special = [j % 3 for j in range(r)]
        if r == 10:
            special = [0, 0, 0, 2, 2, 1, 1, 2, 0, 1]
        seed = {3: 0, 4: 3, 10: 111}.get(r, 1)
        size, rank = witness(r, n, special, seed)
        assert size == (2*r**3+3*r**2-5*r)//6
        assert size == rank
        last = ((r+1)**2+6*(r+1)+1)//9
        print("Generic border subrank", r, "for", n, "<= n <=", last,
              "with differential rank", rank)


if __name__ == "__main__":
    run()
