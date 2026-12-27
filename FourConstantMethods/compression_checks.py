"""Exact finite checks for compression and the column construction."""
from itertools import product
from collections import defaultdict


def add(a, b):
    return tuple(x+y for x, y in zip(a, b))


def walks(d, n):
    steps = [tuple(s*int(i == j) for i in range(d))
             for j in range(d) for s in (-1, 1)]
    def extend(path):
        if len(path) == n+1:
            yield path
            return
        for step in steps:
            v = add(path[-1], step)
            if v not in path:
                yield from extend(path+[v])
    yield from extend([(0,)*d])


def check_projection(path):
    a = len({v[1:] for v in path})
    b = len({v[:1]+v[2:] for v in path})
    assert a*b >= len(path)
    return a+b


def check_columns(d, m, k):
    groups = defaultdict(list)
    for path in walks(d, m):
        if all(0 < v[0] <= path[-1][0] for v in path[1:]):
            groups[path[-1]].append(path)
    choices = max(groups.values(), key=len)[:2]
    assert len(choices) == 2
    distance = 4*m+2
    seen = set()
    for code in product(range(2), repeat=k*k):
        path = [(0,)*d]
        for col in range(k):
            sign = (-1)**col
            for row in range(k):
                start = path[-1]
                for v in choices[code[col*k+row]][1:]:
                    path.append(add(start, (sign*v[0],)+tuple(
                        (-1)**row*t for t in v[1:])))
            if col+1 < k:
                for a,b in [(sign,0)]+[(0,1)]*distance+[(-sign,0)]:
                    path.append(add(path[-1], (a,b)+(0,)*(d-2)))
        assert len(path) == len(set(path)) == 1+m*k*k+(k-1)*(distance+2)
        assert check_projection(path) <= (m*k+1+distance*k)*(4*m+1)**(d-2)
        seen.add(tuple(path))
    assert len(seen) == 2**(k*k)
    return len(seen)


for dimension, counts in [(2,[1,4,12,36,100,284,780,2172,5916]),
                          (3,[1,6,30,150,726,3534,16926,81390])]:
    for length, expected in enumerate(counts):
        assert sum(check_projection(p)>0 for p in walks(dimension,length)) == expected
    print(dimension, sum(counts), "walks and", check_columns(dimension,4,2),
          "independent column choices passed")
