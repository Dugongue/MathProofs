"""Finite exact checks for the sampler and energy estimates. Python 3.10+."""
from fractions import Fraction as F
from itertools import product
from math import ceil

if not __debug__:
    raise RuntimeError("Assertions are required.")


def eye(n):
    return [[F(i == j) for i in range(n)] for j in range(n)]


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def mm(a, b):
    return [[dot(row, col) for col in zip(*b)] for row in a]


def plus(a, b, weight=1):
    return [[x+weight*y for x, y in zip(u, v)] for u, v in zip(a,b)]


def scale(a, c):
    return [[x*c for x in row] for row in a]


def tr(a):
    return sum(a[i][i] for i in range(len(a)))


def inv(a):
    n = len(a)
    u = [x+y for x, y in zip(a, eye(n))]
    for i in range(n):
        v = next(j for j in range(i,n) if u[j][i])
        u[i],u[v] = u[v],u[i]
        u[i] = [x/u[i][i] for x in u[i]]
        for j in range(n):
            if j != i:
                u[j] = [x-u[j][i]*y for x,y in zip(u[j],u[i])]
    return [row[n:] for row in u]


def kron(a,b):
    return [[x*y for x in u for y in v] for u in a for v in b]


def outer(x):
    return [[i*j for j in x] for i in x]


def quad(a,x):
    return dot(x,[dot(r,x) for r in a])


def psd(a):
    assert a == [list(r) for r in zip(*a)]
    while a:
        assert a[0][0] >= 0
        if not a[0][0]:
            assert not any(a[0])
            a = [r[1:] for r in a[1:]]
        else:
            a = [[v-u[0]*w/a[0][0] for v,w in zip(u[1:],a[0][1:])] for u in a[1:]]


def sampler():
    # Enumerate four words for the score test instead of conditional expectation.
    words = list(product(range(2), repeat=2))
    x = [[F(i == 0), F(i == 1), F(j == 0)] for i,j in words]
    d = scale(eye(3), 0)
    for v in x:
        d = plus(d,outer(v),F(1,4))
    a = scale(eye(3), 0)
    mass = [F(0)]*4
    upper,lower = F(48), F(-48)
    for _ in range(192):
        p0 = inv(plus(scale(d,upper),a,-1))
        r0 = inv(plus(a,d,-lower))
        upper += F(4,3)
        lower += 1
        p = inv(plus(scale(d,upper),a,-1))
        r = inv(plus(a,d,-lower))
        du = tr(mm(plus(p0,p,-1),d))
        dl = tr(mm(plus(r,r0,-1),d))
        U = plus(p,mm(mm(p,d),p),1/du)
        L = plus(scale(r,-1),mm(mm(r,d),r),1/dl)
        score = [quad(plus(L,U,-1),v) for v in x]
        assert sum(score) > F(4,10)
        i = score.index(max(score))
        v = x[i]
        z = F(ceil(64*quad(U,v)),64)
        assert 0 < z <= quad(L,v)
        a = plus(a,outer(v),1/z)
        mass[i] += 1/z
    m = scale(a,1/sum(mass))
    psd(plus(m,d,-F(1,3)))
    psd(plus(scale(d,3),m,-1))
    print("192 exact barrier insertions and both covariance comparisons passed.")
    return list(zip(words,[z/sum(mass) for z in mass]))


def energies(dist):
    # P and Q are noncommuting projections with mean least eigenvalue 1/5.
    h = [outer([F(1),F(0)]),outer([F(3,5),F(4,5)])]
    assert mm(*h) != mm(*h[::-1])
    mean = scale(plus(*h),F(1,2))
    i = eye(2)
    s = plus(kron(i,mean),kron(mean,i))
    b = scale(eye(4),0)
    w = scale(eye(4),0)
    g = scale(eye(4),0)
    for (a,c),p in dist:
        z = plus(kron(h[a],i),kron(i,h[c]))
        b = plus(b,z,p)
        w = plus(w,mm(z,z),p)
        g = plus(g,plus(z,kron(h[a],h[c]),-1),p)
    variance = plus(w,mm(b,b),-1)
    psd(variance)
    psd(plus(scale(plus(s,mm(s,s),-F(1,2)),3),variance,-1))
    psd(plus(g,mm(b,inv(plus(b,eye(4),9))),-1))
    psd(plus(g,eye(4),-F(2,137)))
    v = [F(1),F(-2)]
    assert quad(mean,v) == dot(v,v)/5
    assert quad(g,[x*y for x in v for y in v]) <= 25*F(6,5)
    print("Noncommuting four-dimensional covariance and Schur estimates passed.")


def locality():
    for n in range(1,20):
        for q in range(1,n+1):
            supports = [{(a+k)%n for k in range(q)} for a in range(n)]
            assert all(sum(j in s for s in supports)==q for j in range(n))
    print("190 sharp one-bit incidence examples passed.")


if __name__ == "__main__":
    energies(sampler())
    locality()


def joint_errors():
    # A lazy refresh walk with norm 1/16 off the uniform vector.
    # Two noncommuting projectors and 30 zero effects.
    projections = [[[F(1), F(0)], [F(0), F(0)]],
                   [[F(1, 2), F(1, 2)], [F(1, 2), F(1, 2)]]]
    for gaps in [(), (1,), (2,), (1, 1), (1, 3), (2, 1)]:
        j = len(gaps)+1
        words = list(product(range(2), repeat=j))
        size = len(words)
        bound = F(1, 16)*F(1, 8)**(j-1)
        diff = scale(eye(size), bound)
        for labels in words:
            prob = F(1, 32)
            for v, w, d in zip(labels, labels[1:], gaps):
                r = F(1, 16)**d
                prob *= r*int(v == w)+(1-r)/32
            for i, row in enumerate(words):
                for k, col in enumerate(words):
                    value = prob
                    for v, x, y in zip(labels, row, col):
                        value *= projections[v][x][y]
                    diff[i][k] -= value
        psd(diff)
    print("Six exact joint error estimates passed.")


if __name__ == "__main__":
    joint_errors()
