"""Exact small controls for the rational spans and determinant-profile assembly."""
from itertools import product

def matrix(a, b, c, d):
    return tuple(x % 3 for x in (a, b, c, d))

def det(g):
    a, b, c, d = g
    return (a*d-b*c) % 3

def compose(g, h):
    a, b, c, d = g
    e, f, i, j = h
    return matrix(a*e+b*i, a*f+b*j, c*e+d*i, c*f+d*j)

def inverse(g):
    a, b, c, d = g
    return matrix(d*det(g), -b*det(g), -c*det(g), a*det(g))

def lin(a, u, b, v):
    return tuple((a*x+b*y) % 3 for x,y in zip(u,v))

def move(T, f, g, h):
    a,b,c,d = inverse(f)
    U,V = (compose(compose(h, M), inverse(g)) for M in T)
    return lin(a,U,c,V), lin(b,U,d,V)

def times(x, y):
    return tuple(a*b % 3 for a,b in zip(x,y))

I = (1,0,0,1)
GL = [g for g in product(range(3), repeat=4) if det(g)]
one = (1,1,1)
reflection = (2,0,0,1)
swap = (0,1,1,0)
change = (1,2,1,1)
# det(x I + y N) = x^2. The stabilizer preserves the line of x in the dual.
T = I, (0,1,0,0)
twists = [(f,g,h) for f in (I,swap,change) for g in (I,reflection)
          for h in (I,reflection)]
targets = {move(T,*t): set() for t in twists}
targets[((0,0,0,0), (0,0,0,0))] = set()
kernel = set()
identity_grades = set()
lifts = {}
for f in GL:
    for g in GL:
        for h in GL:
            output = move(T,f,g,h)
            if output not in targets:
                continue
            label = tuple(map(det,(f,g,h)))
            targets[output].add(label)
            if output != T:
                continue
            assert f[1] == 0
            grades = f[0], f[3]
            lifts.setdefault(grades, label)
            if grades == (1,1):
                identity_grades.add(label)
            if f == I:
                kernel.add(label)
assert kernel == identity_grades
generators = kernel | set(lifts.values())
subgroup = {one}
while True:
    enlarged = subgroup | {times(x,g) for x in subgroup for g in generators}
    if enlarged == subgroup:
        break
    subgroup = enlarged
assert subgroup == targets[T]
for t in twists:
    prediction = {times(tuple(map(det,t)), x) for x in subgroup}
    assert prediction == targets[move(T,*t)]
assert not targets[((0,0,0,0), (0,0,0,0))]
assert any(one not in targets[move(T,*t)] for t in twists)

# F_27 = F_3[a]/(a^3-a-1). The cubic has no base-field root.
def cube(x):
    # (u + v a + w a^2)^3 = u + v(a+1) + w(a+1)^2.
    u,v,w=x
    return ((u+v+w)%3,(v+2*w)%3,w)
zero=(0,0,0)
basis=((1,0,0),(0,1,0),(0,0,1))
for j in (2,3):
    row=[basis[1],basis[2],zero,zero]
    row[j]=basis[0]
    orbit=set()
    row=tuple(row)
    while row not in orbit:
        orbit.add(row)
        rational_rows = {tuple(v[i] for v in row) for i in range(3)}
        span={tuple(sum(c[k]*u for k,u in enumerate(column))%3
                    for column in zip(*sorted(rational_rows)))
              for c in product(range(3),repeat=3)}
        expected={x for x in product(range(3),repeat=4) if x[5-j]==0}
        assert span == expected
        row=tuple(map(cube,row))
    assert len(orbit)==3
print("PASS",len(GL)**3,"ambient triples,",len(set(move(T,*t) for t in twists)),
      "positive ordinary comparisons and one negative,",
      len(lifts),"graded actions,",len(subgroup),"attainable source labels, two cubic orbits")
