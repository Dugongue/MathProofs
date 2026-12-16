# Exact finite checks

Run each block separately with assertions enabled in Python 3.10 or later. The first uses NumPy and the second uses SymPy. The other two use the standard library.

## A simultaneous upper bound for the phase

With the notation of the [prime sum criterion](PrimePhase.md), every weight $w_j$ for $j\ge1$ is at most $1/D$. Indeed $w_1=1/D$, $w_2=(3D^2+1)/D^4$, and for $j\ge3$ the absolute value is at most $3D(2/D)^3\le1/D$ since $D\ge32$. Therefore

$$
D C_N\le\pi(N-2)-(D+1)R .
$$

For all $2,097,151$ even integers from four through $4,194,304$, the computation below gives a minimum of **31** for $(D+1)R-\pi(N-2)$. In particular the phase is negative throughout that interval.

To reproduce the integer counts, square the polynomial with coefficient $[2i+1\text{ prime}]$ at degree $i$. The coefficient of degree $N/2-1$ is the ordered count for even $N>4$. Handle $2+2$ separately. The polynomial square has degree at most $2^{22}-2$ and each coefficient is at most $2^{21}$. Thus a transform of length $2^{22}$ modulo the verified prime $998244353$ recovers exact counts without wraparound. The root has that exact order by Fermat's theorem and the half-power test. All modular products fit signed 64-bit arithmetic. The code uses the sum of the coefficients and the first 500 counts as cross-checks.

~~~python
"""Exact simultaneous sign certificates. Python 3.10+ and NumPy."""
import numpy as np
from math import isqrt

P = 998244353
K = 22
limit = 1 << K
assert all(P % i for i in range(2, isqrt(P)+1))
assert (P-1) % limit == 0
root = pow(3, (P-1)//limit, P)
assert pow(root, limit//2, P) == P-1
assert 2*P*P < 2**63


def powers(r):
    a = np.array([1], dtype=np.int64)
    for _ in range(K-1):
        a = np.concatenate((a, a*r % P))
        r = r*r % P
    return a


def square_convolution(a):
    # Forward decimation in frequency, then inverse decimation in time.
    x = np.zeros(limit, dtype=np.int64)
    x[:len(a)] = a
    for inverse in (False, True):
        w = powers(pow(root, -1, P) if inverse else root)
        for k in (range(1, K+1) if inverse else range(K, 0, -1)):
            half = 1 << (k-1)
            l, r = np.hsplit(x.reshape(-1, 2*half), 2)
            tw = w[::limit//(2*half)]
            if inverse:
                r[:] = r*tw % P
            add, sub = (l+r) % P, (l-r) % P
            l[:] = add
            r[:] = sub if inverse else sub*tw % P
        if not inverse:
            x[:] = x*x % P
    return x*pow(limit, -1, P) % P


def check():
    prime = np.ones(limit+1, dtype=bool)
    prime[:2] = False
    for i in range(2, isqrt(limit)+1):
        if prime[i]:
            prime[i*i::i] = False
    odd = prime[1:limit:2]
    conv = square_convolution(odd)
    assert int(conv.sum()) == int(odd.sum())**2
    R = conv[1:limit//2].copy()
    R[0] = 1  # 4 = 2 + 2
    N = np.arange(4, limit+1, 2)
    pi = np.cumsum(prime)[N-2]
    D = np.array([16*(int(n).bit_length()-1).bit_length() for n in N])
    for n, r in zip(N[:500], R[:500]):
        assert r == np.count_nonzero(prime[:n+1] & prime[n::-1])
    margin = (D+1)*R - pi
    print("last", limit, "even targets", len(N), "min margin", int(margin.min()))
    print("unresolved", N[margin <= 0][:20])
    assert np.all(margin > 0)


if __name__ == "__main__":
    check()
~~~

## Mixed matrices

These 120 rational examples check the two inequalities in (1) of the [direct sum proof](Amplification.md). Each list contains deliberately coupled products.

~~~python
"""Exact small checks of both dimension bounds in Amplification.md."""
import random
from sympy import Matrix

def test(pairs, sizes):
    n = sum(sizes)
    indices = []
    pos = 0
    for size in sizes:
        indices.append(list(range(pos,pos+size)))
        pos += size
    mixed = [x*y.T for x,y in pairs]
    off = [i*n+j for a,I in enumerate(indices) for b,J in enumerate(indices)
           if a!=b for i in I for j in J]
    F = Matrix.hstack(*(A.reshape(n*n,1) for A in mixed))
    B = F.extract(off,range(len(mixed)))
    assert all(any(c) for c in B.columnspace()) and all(any(B[:,i]) for i in range(B.cols))
    k = B.rank()
    C = [(F*v).reshape(n,n) for v in B.nullspace()]
    a = t = w = 0
    for I in indices:
        local = [D.extract(I,I) for D in C]
        u = Matrix.hstack(*local).rank() if C else 0
        v = Matrix.vstack(*local).rank() if C else 0
        a += min(u,v)>0
        t += min(u,v)>1
        w += max(u,v)
    assert 2*a+t <= 4*k and w <= len(pairs)
    return a,t,k,w

rng = random.Random(134)
for z in range(120):
    size = [rng.choice([1,2,3]) for _ in range(rng.randrange(2,5))]
    def vec(i):
        return Matrix([rng.choice([-1,1]) if j==i else 0
                       for j,s in enumerate(size) for _ in range(s)])
    pairs = []
    for _ in range(rng.randint(1,6)):
        i,j = rng.sample(range(len(size)),2)
        a,b,c,d = vec(i),vec(j),vec(i),vec(j)
        pairs.extend([(a+b,c+d),(a-b,c-d)])
        if rng.randrange(2):
            pairs.extend([(a,c+d),(a,d)])
    test(pairs,size)
print("Passed 120 mixed lists over the rationals.")
~~~

## Direct phase evaluation

All 4,999 even targets through 10,000 passed both inequalities and the strict negative tail test.

~~~python
"""Exact projected correlation checks for PrimePhase.md. Python 3."""
from fractions import Fraction
from math import isqrt


def omega_table(limit):
    omega = [0] * (limit + 1)
    for p in range(2, limit+1):
        if omega[p]:
            continue
        q = p
        while q <= limit:
            for m in range(q, limit+1, q):
                omega[m] += 1
            q *= p
    return omega


def weights(D, kmax):
    """Return a common denominator and integer numerators indexed by Omega."""
    den = (D*D)**(kmax-1)
    x, y = 2*D*den, -den
    out = [0, y]
    for _ in range(1, kmax):
        x, y = (D*x-y)//(D*D), (x+D*y)//(D*D)
        out.append(y)
    return den, out


def check(limit=10000):
    omega = omega_table(limit)
    primes = [n for n in range(2,limit+1) if omega[n] == 1]
    assert all(all(n % d for d in range(2,isqrt(n)+1)) for n in primes)
    passed = signs = 0
    failed = []
    for n in range(4,limit+1,2):
        b = n.bit_length()
        L = (b-1).bit_length()
        D = 16*L
        den, w = weights(D,b)
        assert 16*L*w[2] == den
        C = R = S = 0
        for p in primes:
            if p > n-2:
                break
            k = omega[n-p]
            C += w[k]
            R += (k == 1)
            S += (k == 2)
        projected = Fraction(C,den)
        tail = Fraction(3*D*n,(D//2)**(3*D+1))
        assert R >= Fraction(S,D) - projected - tail
        assert R * (1 + Fraction(1,D**D)) >= Fraction(n,16*2**L*D**D) - projected
        if projected <= 0:
            signs += 1
        if projected < -tail:
            passed += 1
        else:
            failed.append(n)
    print("targets", limit//2-1, "nonpositive", signs, "negative beyond tail", passed)
    print("uncertified targets", failed[:30])


if __name__ == "__main__":
    check()
~~~

## Joint prime deletions

These 10,902 target sets check the packing and matching inequalities in the [deletion proof](Goldbach.md). For 18, 24, 30 and 38 the separate costs sum to ten while the joint deletion and packing numbers are both three.

~~~python
from itertools import combinations
from functools import cache
from math import isqrt


@cache
def representations(n):
    def prime(p):
        return p >= 2 and all(p % i for i in range(2, isqrt(p)+1))
    return tuple((1 << i) | (1 << (n-i)) for i in range(2,n//2+1)
                 if prime(i) and prime(n-i))


@cache
def packing(edges):
    if not edges:
        return 0
    a,*rest = edges
    return max(packing(tuple(rest)),1+packing(tuple(x for x in rest if not x & a)))


@cache
def deletion(edges):
    if not edges:
        return 0
    a,*rest = edges
    return 1+min(deletion(tuple(x for x in rest if not x & p))
                 for p in (a & -a, 1 << (a.bit_length()-1)))


def check(E):
    edges = tuple(x for n in E for x in representations(n))
    s,j,d = len(edges), packing(edges), deletion(edges)
    degrees = sum(bool(x & y) for x in edges for y in edges)
    k = sum(x.bit_count() for x in edges)
    bits = 0
    for x in edges:
        bits |= x
    k -= bits.bit_count()
    assert s >= d >= j and j*degrees >= s*s and 4*(s-d) >= k
    return (s-d)/s,(s,d,j,k),E


for h in range(1,5):
    results = [check(E) for E in combinations(range(4,50,2),h)]
    print(h, len(results), max(results))
~~~
