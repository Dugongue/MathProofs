# Finite checks

## Exact phase sign through 134,217,728

The notation is as in the [pointwise estimate](Pointwise.md). The first weight is $w_0=-1$. For all $j\ge1$, $w_j\le 1/D$. In fact $w_1=1/D$, $w_2=(3D^2+1)/D^4$, and for $j\ge3$ we have $|w_j|\le3D(2/D)^3\le1/D$ since $D\ge32$. Thus

$$
D C_n\le\pi(n-2)-(D+1)R_n .
$$

For all even targets through $2^{27}$ the minimum of $(D+1)R_n-\pi(n-2)$ was **31 at 6**. On $2^{22}<n\le2^{27}$ the minimum was **1,899,239 at 4,197,904**. Both certify strict negativity in their respective ranges.

Let $N=2^{27}$. Square the polynomial with coefficient $[2j+1\text{ prime}]$ at $0\le j<N/2$. The coefficient at degree $n/2-1$ is $R_n$ for even $n>4$. Handle $2+2$ separately. The square has degree at most $N-2$, and each coefficient is at most $N/2$. Thus a transform of length $N$ modulo $2,013,265,921$ gives exact integer counts without cyclic or modular wraparound. The program checks primality of the modulus and the order of the root. Each butterfly sum and shifted difference fits in 32 unsigned bits, and modular products fit in 64. The forward and inverse stages process lengths in opposite order, with reciprocal roots and inverse normalization. As checks, the code verifies the sum of coefficients and compares counts against direct searches at both ends.

Compile with a C++17 compiler with optimization and assertions enabled. The main array occupies 512 MiB.

~~~cpp
// C++17. Compile with optimization and assertions enabled.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U = std::uint32_t;
using W = std::uint64_t;
constexpr U P = 2013265921, K = 27, N = U(1) << K;
U mul(U a, U b) { return W(a)*b % P; }
U power(U a, U n) {
    U t = 1;
    while (n) {
        if (n & 1) t = mul(t,a);
        n >>= 1;
        a = mul(a,a);
    }
    return t;
}
void transform(std::vector<U>& a, U root, bool inverse) {
    for (U s = 0; s < K; ++s) {
        U len = inverse ? (2u << s) : (N >> s);
        U step = power(root,N/len);
        for (U i = 0; i < N; i += len) {
            U w = 1;
            for (U j = i; j < i+len/2; ++j) {
                U x = a[j], y = a[j+len/2];
                if (inverse) y = mul(w,y);
                U add = x+y, sub = x+P-y;
                if (add >= P) add -= P;
                if (sub >= P) sub -= P;
                a[j] = add;
                a[j+len/2] = inverse ? sub : mul(w,sub);
                w = mul(w,step);
            }
        }
    }
}
int main() {
    for (U i=2; W(i)*i<=P; ++i) assert(P%i != 0);
    U root = power(31,(P-1)/N);
    assert(power(root,N/2)==P-1 && power(root,N)==1);
    std::vector<bool> prime(N+1,true);
    prime[0] = prime[1] = false;
    for (U i=2; i*i<=N; ++i)
        if (prime[i]) for (U j=i*i; j<=N; j+=i) prime[j]=false;
    std::vector<U> a(N);
    W number = 0;
    for (U i=0; i<N/2; ++i) number += (a[i] = prime[2*i+1]);
    transform(a,root,false);
    for (auto &x:a) x=mul(x,x);
    transform(a,power(root,P-2),true);
    U inv = power(N,P-2);
    W total=0;
    for (auto &x:a) { x=mul(x,inv); total+=x; }
    assert(total==number*number);
    U pi=1, arg=0, argTail=0;
    W low=~W(0), lowTail=low;
    for (U n=4; n<=N; n+=2) {
        if (n>4) pi+=prime[n-3];
        U r=(n==4 ? 1 : a[n/2-1]);
        if (n<=2048 || n==N || n==N-2) {
            U check=0;
            for (U i=2;i<=n-2;++i) check+=prime[i] && prime[n-i];
            assert(r==check);
        }
        U l=1;
        while ((W(1)<<(1u<<l))<=n) ++l;
        W bound = W(16*l+1)*r;
        assert(bound>pi);
        W gap=bound-pi;
        if (gap<low) { low=gap; arg=n; }
        if (n>(1u<<22) && gap<lowTail) { lowTail=gap; argTail=n; }
    }
    std::cout << N << " targets " << N/2-1 << " minimum " << low
              << " at " << arg << " upper range " << lowTail
              << " at " << argTail << " odd primes " << number << "\n";
}
~~~

## Tensor checks

This SymPy script checks 200 mixed lists and two equality examples for the weighted bound. It checks substitution for every subset of each list’s blocks. Use Python 3.10 or later with assertions enabled throughout.

~~~python
"""Small exact checks of the weighted lemma and the substitution inequality."""
import random
from itertools import combinations
from sympy import Matrix

rng = random.Random(4187)
def check(size, pairs):
    n = sum(size)
    I = [list(range(sum(size[:i]),sum(size[:i+1]))) for i in range(len(size))]
    off = [a*n+b for i in I for j in I if i!=j for a in i for b in j]
    F = Matrix.hstack(*[(x*y.T).reshape(n*n,1) for x,y in pairs])
    M = F.extract(off,range(len(pairs)))
    assert all(any(M[:,i]) for i in range(M.cols))
    k = M.rank()
    C = [(F*v).reshape(n,n) for v in M.nullspace()]
    w, a, t, blocks = [], 0, 0, []
    for i in I:
        local = [D.extract(i,i) for D in C]
        u = Matrix.hstack(*local).rank() if C else 0
        v = Matrix.vstack(*local).rank() if C else 0
        w.append(max(u,v))
        a += max(u,v)>0
        t += min(u,v)>1
        blocks.append(Matrix.hstack(*(D.reshape(len(i)**2,1) for D in local)))
    assert a+t<=2*k
    for s in range(len(I)+1):
        for S in combinations(range(len(I)),s):
            r = Matrix.vstack(*(blocks[i] for i in S)).rank() if S and C else 0
            assert r+sum(w[i] for i in range(len(I)) if i not in S)<=len(pairs)
    return a,t,k

def trial(size):
    def vec(i):
        return Matrix([rng.choice([-1,1]) if j==i else 0
                       for j,s in enumerate(size) for _ in range(s)])
    pairs=[]
    for _ in range(rng.randint(1,5)):
        i,j = rng.sample(range(len(size)),2)
        a,b,c,d = vec(i),vec(j),vec(i),vec(j)
        pairs.extend([(a+b,c+d),(a-b,c-d)])
        if rng.randrange(2):
            pairs.extend([(a,c+d),(a,d)])
        if rng.randrange(2):
            pairs.extend([(a+b,d),(a,d)])
    return check(size,pairs)

for s in (1,2):
    e = Matrix.eye(2*s)
    P = [(e[:,i]+sign*e[:,i+s],e[:,i]+sign*e[:,i+s])
         for i in range(s) for sign in (-1,1)]
    assert check([s,s],P)==(2,2*(s-1),s)
for _ in range(200):
    trial([rng.randint(1,3) for i in range(rng.randint(2,4))])
print("Passed 200 mixed lists and two sharp examples.")
~~~

## Logarithmic and local identities

The following standard-library program checks 9,999 convolution identities and 49,463 averaged local weights.

~~~python
"""Exact finite identities in TypicalSign.md. Python 3.9+. Run with assertions."""
from collections import Counter, defaultdict
from fractions import Fraction
from math import gcd, prod


def factors(n):
    fs = Counter()
    p = 2
    while p*p <= n:
        while not n % p:
            fs[p] += 1
            n //= p
        p += 1
    if n > 1:
        fs[n] += 1
    return fs


def check_derivative(limit):
    # Keys (power of u, prime inside the logarithm) give formal coefficients.
    for m in range(2, limit+1):
        fs = factors(m)
        target = {(sum(fs.values())-1, p): k for p, k in fs.items()}
        actual = Counter()
        for p in fs:
            power, k = p, 1
            while not m % power:
                d = m // power
                actual[sum(factors(d).values())+k-1, p] += 1
                power *= p
                k += 1
        assert target == actual


def check_averages(limit):
    checks = 0
    for q in range(1, limit+1):
        fs = factors(q)
        if any(k != 1 for k in fs.values()):
            continue
        phi = prod(p-1 for p in fs)
        mu = (-1)**len(fs)
        c = [prod(p-1 if t % p == 0 else -1 for p in fs) for t in range(q)]
        for n in range(q):
            groups = defaultdict(list)
            for m in range(q):
                groups[gcd(m, q)].append(c[(m-n) % q])
            for d, terms in groups.items():
                avg = Fraction(mu*sum(terms), phi*len(terms))
                formula = Fraction(c[n]*prod(1-p for p in fs if not d % p), phi*phi)
                assert avg == formula
                checks += 1
    return checks


if __name__ == "__main__":
    check_derivative(10000)
    print("Formal logarithmic identities", 9999)
    print("Averaged local weights", check_averages(200))
~~~

## Prime deletions

The following standard-library program checks the exact accounting for all 8,192 deletion subsets in the small example and prints rounded values for a larger interval. These checks do not verify limiting statements.

~~~python
"""Finite checks for the exact deletion rules. No asymptotic inference."""
from fractions import Fraction
from functools import cache
from math import log, exp, lcm


@cache
def weight(D, j):
    a, b = 2*D, -1
    for _ in range(j):
        a, b = D*a-b, a+D*b
    return Fraction(b, D**(2*j))


def window(x, h):
    n = x+h
    factors = [[] for _ in range(n+1)]
    primes = []
    for p in range(2, n+1):
        if factors[p]:
            continue
        primes.append(p)
        e = p
        while e <= n:
            for i in range(e, n+1, e):
                factors[i].append(p)
            e *= p
    index = {p:i for i, p in enumerate(primes)}
    records = []
    for target in range(x+1, n+1):
        if target % 2:
            continue
        D = 16*(target.bit_length()-1).bit_length()
        for p in primes:
            m = target-p
            if m < 2:
                break
            j = len(factors[m])-1
            support = (index[p],) + tuple(index[q] for q in set(factors[m]))
            w = weight(D, j)
            assert (w == -1 if j == 0 else w > 0)
            records.append((support, w, j))
    den = lcm(*(w.denominator for _, w, _ in records))
    terms = [(support, int(w*den), j) for support, w, j in records]
    return primes, terms, den


def check(terms, B, den):
    phase = sum(w for support, w, _ in terms if all(i not in B for i in support))
    prime = first = joint = composite = lost = 0
    for support, w, j in terms:
        p, *other = support
        if j == 0:
            prime += 1
            first += int(p in B)
            joint += int(p in B and other[0] in B)
        elif p not in B:
            composite += w
            if any(q in B for q in other):
                lost += w
    assert phase == den*(-prime + 2*first - joint) + composite - lost
    return (phase/den, prime - 2*first + joint)


def exhaustive():
    primes, terms, den = window(32, 10)
    best = [-float("inf")] * (len(primes)+1)
    for mask in range(1 << len(primes)):
        B = {i for i in range(len(primes)) if mask >> i & 1}
        c, r = check(terms, B, den)
        best[len(B)] = max(best[len(B)], c)
    print("exact identity on", 1 << len(primes), "deletions, min budget for positive sign",
          next(j for j, v in enumerate(best) if v > 0))


def samples():
    x, h = 65530, 64
    primes, terms, den = window(x, h)
    for a in (0, .25, .4, .5):
        B = {i for i, p in enumerate(primes) if 0.01*x <= p <= a*x}
        c, r = check(terms, B, den)
        print("deleted", len(B), "phase", round(c, 5), "ordered prime pairs", r)
    t = log(2)/16
    kappa = (1-2*t)*exp(t)
    assert 0.48817540 < kappa/(1+kappa) < 0.48817541


if __name__ == "__main__":
    exhaustive()
    samples()
~~~
