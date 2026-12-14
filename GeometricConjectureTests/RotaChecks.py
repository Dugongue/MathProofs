"""Finite arithmetic and incidence checks. Run Python 3 with assertions enabled."""
from itertools import product
from math import isqrt


def size(rows):
    # bit masks of resources occupied by a partial matching
    masks = {0}
    for row in rows:
        masks |= {bits | (1 << j) for bits in masks for j in range(4)
                  if row & (1 << j) and not bits & (1 << j)}
    return max(x.bit_count() for x in masks)


def check_cuts():
    hits = 0
    for u in range(1,5):
        for rows in product(range(1,16),repeat=u):
            r = size(rows)
            d = min(x.bit_count() for x in rows)
            max_degree = max(sum(bool(x & (1 << j)) for x in rows) for j in range(4))
            assert r == u or r*max_degree >= u*d
            hits += 1
    print("Resource systems checked",hits)


def check_counts():
    for m in range(2,100001):
        c = m//100
        T = (m+1)//2 + isqrt(16*(m-1)*c) + c
        assert 2*T <= 2*m-c-1
    for m in range(2,70):
        for t in range(1,m):
            for x in range(1,2*m+1):
                lower = sum((x>t-i)+(x>t+i) for i in range(1,t+1))
                lower += (m-t)*min(2,max(0,x-2*t))
                if t < x <= 2*t:
                    assert lower == x-1 and 1 <= x-t <= t
                    # equality ruled out geometrically by centre and leaf x-t
                else:
                    assert lower >= x
    print("Prefix budgets and pair rank counts passed")


if __name__ == '__main__':
    check_cuts()
    check_counts()
