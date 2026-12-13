"""Exact finite transition calculation for the six-regular graph family."""
from itertools import product

def across(x):
    side, i = divmod(x, 5)
    return [5*(1-side) + (-i-j) % 5 for j in (0, 3)]

def forward(x):
    side, i = divmod(x, 5)
    return [5*side + (3*i) % 5, 5*(1-side) + (-3*(i+2)) % 5]

def valid(w):
    return all(w[i] != w[j] for i in range(5) for j in across(i))

def link(v, w):
    return all(v[i] != w[j] for i in range(10) for j in forward(i))

def swap(w):
    return w[5:] + w[:5]

def union(words):
    bits = 0
    for word in words:
        bits |= word
    return bits

colors = range(3)
states = [v for v in product(colors, repeat=10) if valid(v)]
holes = [(-1,0)+a for a in product(colors, repeat=8) if valid((-1,0)+a)]
successors = [[j for j,w in enumerate(states) if link(v,w)] for v in states]
assert (len(states), len(holes), sum(map(len,successors))) == (1026,256,300)

# Cases retain only first and last complete layers and balance status.
cases = set()
for w in holes:
    starts = [i for i,v in enumerate(states) if link(w,v)]
    ends = [j for j,v in enumerate(states) if link(v,swap(w))]
    for i,j in product(starts,ends):
        colors0 = [w[x] for x in across(0)]
        colors0.extend(states[i][x] for x in forward(0))
        colors0.extend(states[j][x] for x in range(10) if 5 in forward(x))
        cases.add((i,j, sorted(colors0)==[0,0,1,1,2,2]))
assert len(cases)==612
R = [1 << i for i in range(len(states))]
for t in range(18):
    if t==15:
        earlier = R.copy()
    if t in (4,8,12,15,16,17):
        counts = [0,0]
        for i,j,balanced in cases:
            counts[int(balanced)] += (R[i] >> j) & 1
        print("t =", t, "unbalanced, balanced =", counts)
        if t in (4,8,12,16):
            assert counts[0]==0 and counts[1]>0
    if t==17:
        assert R==earlier
        break
    R = [union(R[j] for j in row) for row in successors]
print("Verified the full Boolean matrix identity R^17 = R^15.")

