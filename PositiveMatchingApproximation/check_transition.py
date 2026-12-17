"""Finite checks for the transition formulas. Run with Python 3.10 or later."""
from itertools import combinations, permutations, product
from math import exp, log, sqrt, tanh, cosh, isclose
from random import Random
from statistics import fmean, NormalDist


def check(x, y):
    if not isclose(x, y, rel_tol=1e-9, abs_tol=1e-9):
        raise AssertionError((x, y))


def root(f, a, b):
    assert f(a) < 0 < f(b)
    for _ in range(64):
        t = (a+b)/2
        if f(t) < 0:
            a = t
        else:
            b = t
    return (a+b)/2


def optimizer(x):
    return root(lambda q: x*(q*q+q-1)-log(2*q), .5, 1.)


def objective(x, q):
    return (exp(x*q)+exp(x*(1-q*q)))/2


def moments(values):
    v = list(values)
    a = fmean(v)
    return a, fmean((x-a)**2 for x in v), fmean((x-a)**3 for x in v)


def check_cumulants(n, rng):
    ids = range(n)
    z = [[rng.uniform(-1, 1) for _ in ids] for _ in ids]
    rows = list(map(fmean, z))
    cols = list(map(fmean, zip(*z)))
    w = [z[i][j]-rows[i]-cols[j]+fmean(rows) for i in ids for j in ids]
    a, v, d = moments(sum(z[i][j] for i,j in enumerate(pi)) for pi in permutations(ids))
    check(a, sum(rows))
    check(v, sum(x*x for x in w)/(n-1))
    check(d, n*sum(x**3 for x in w)/((n-1)*(n-2)))
    for m in range(1, min(4, n+1)):
        p = m/n
        for Y in combinations(ids, m):
            u, var, third = zip(*(moments(z[i][j] for i in Y) for j in ids))
            a, v, d = moments(sum(z[i][j] for i,j in zip(I,J))
                              for J in combinations(ids, m) for I in product(Y, repeat=m))
            mean, var_u, third_u = moments(u)
            cov = fmean((x-mean)*y for x,y in zip(u,var))
            check(a, m*mean)
            check(v/n, p*fmean(var)+p*(1-p)*n/(n-1)*var_u)
            check(d/n, p*fmean(third)+3*p*(1-p)*n/(n-1)*cov
                  +p*(1-p)*(1-2*p)*n*n/((n-1)*(n-2))*third_u)
    for size in range(2, min(n,4)+1):
        _, v, _ = moments(sum(z[i][j] for i,j in enumerate(pi))
                          for pi in permutations(ids, size))
        cov = sum(fmean((x-rows[i])*(y-rows[j]) for x,y in zip(z[i], z[j]))
                  for i,j in permutations(range(size),2))
        check(v, sum(moments(z[i])[1] for i in range(size))-cov/(n-1))


def check_signs(n):
    for h in (.1, .5, 1.):
        second = 0
        for s in product((-1, 1), repeat=n):
            for t in product((-1, 1), repeat=n):
                values = [exp(h*sum(s[i]*t[j] for i,j in enumerate(pi)))
                          for pi in permutations(range(n))]
                avg = fmean(values)
                second += (avg/cosh(h)**n)**2
                assert max(values)/avg <= (1+tanh(h))**n + 1e-9
        check(second/4**n, sum(tanh(h)**(2*k) for k in range(n+1)))


if __name__ == '__main__':
    x = root(lambda x: objective(x, optimizer(x))-4, 2., 3.)
    print("X, q, A", x, optimizer(x), sqrt(2*x))
    print("One-permutation threshold", log(2)/NormalDist().inv_cdf(5/6))
    rng = Random(217)
    for n in range(3, 8):
        for _ in range(3):
            check_cumulants(n, rng)
    for n in range(1, 6):
        check_signs(n)
    print("Permutation, subset, group covariance and sign checks passed.")
