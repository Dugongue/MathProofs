# Finite checks

Save these four blocks under the given names in the same directory. Run each with Python 3.10 or later and assertions enabled. The last imports the third. These programs use the standard library. They test finite identities and examples. The analytic estimates and general rank conclusions require the proofs.

## Congruences and the two-center calculation

check_recovery.py

~~~python
"""Exact tests for the arithmetic correction and the two-center argument."""
from math import comb
from fractions import Fraction as F
from itertools import product



def mul(a, b, length):
    return [sum(a[i]*b[j-i] for i in range(j+1)) for j in range(length)]


def reconstruct(jet, D, B, M, s):
    K = len(jet)
    a = 3*D
    assert 2*M < 3**s*a**(K-1)*(a-1)
    assert all(2*M*comb(B,j) < 3**j*(a+1)**K for j in range(s))
    # Truncated series for t(u)-1/D at zero
    delta = [F(0)] + [F(3*(a*a-1)*(-1)**(i-1),a**(i+1)) for i in range(1,K)]
    series = [F(0)]*K
    for c in reversed(jet):
        series = mul(series,delta,K)
        series[0] += c
    estimate = sum(c*F(-1,a)**j for j,c in enumerate(series))
    if s == 0:
        return round(estimate)
    # All entries below are at t=-3+u, reduced modulo u**s.
    b = 0
    while any((c*D**b).denominator != 1 for c in jet):
        b += 1
    T = [0]*s
    for c in reversed(jet):
        T = [(-3-F(1,D))*T[j]+(T[j-1] if j else 0) for j in range(s)]
        T[0] += c*D**b
    V = [(int(j==0)-comb(K,j)*(a+1)**(K-j)*(-D)**j)//D
         if j <= K else 0 for j in range(s)]
    assert all(t.denominator == 1 for t in T)
    U = list(map(int,T))
    for _ in range(b):
        U = mul(U,V,s)
    C = [comb(K,j)*(-a-1)**(K-j)*D**j if j<=K else 0 for j in range(s)]
    mod = abs(C[0])
    Q, residue = [], 0
    for j in range(s):
        v = U[j]+sum(C[i]*Q[j-i] for i in range(1,j+1))
        f = (v+mod//2)%mod-mod//2
        assert abs(f)*3**j <= M*comb(B,j)
        Q.append((f-v)//C[0])
        residue += f*3**j
    return residue+3**s*round((estimate-residue)/3**s)


def test_jets():
    count = 0
    for D,K,B,s in [(32,4,15,1),(48,6,20,2),(64,8,30,3),(96,10,40,4)]:
        a = 3*D
        M = min((3**s*a**(K-1)*(a-1)-1)//2,
                min((3**j*(a+1)**K-1)//(2*comb(B,j)) for j in range(s)))
        for seed in range(40):
            A = [((j+seed)**3+7*seed) % 11 for j in range(B+1)]
            while sum(v*3**j for j,v in enumerate(A))>M:
                A.pop()
            jet = [sum((F(comb(j,i)*A[j],D**(j-i)) for j in range(i,len(A))),F(0))
                   for i in range(K)]
            assert reconstruct(jet,D,B,M,s)==A[0]
            count += 1
    # A case where plain rounding of the radius-three estimate fails.
    D, K = 32, 2

    jet = [F(519,D**2),F(1038,D)]
    assert reconstruct(jet,D,2,4671,1)==0
    assert round(jet[0]-jet[1]*F(3*(96**2-1),96**3)) != 0
    return count+1


def rank(rows,p):
    basis = {}
    for v in rows:
        w = list(v)
        for i in range(3):
            if w[i]%p:
                if i not in basis:
                    basis[i] = [x*pow(w[i],-1,p)%p for x in w]
                    break
                w = [(x-w[i]*y)%p for x,y in zip(w,basis[i])]
    return len(basis)


def test_local():
    # X,Y1,c1,Y2,c2 each one row. Rows with total rank 3 span all coordinates.
    count = 0
    p = 2
    for x,y,c,z,d in product(list(product(range(p),repeat=3)),repeat=5):
        if rank([x,y,c,z,d],p)!=3:
            continue
        assert any(rank([x,[u+a*v for u,v in zip(c,y)],
                          [u+b*v for u,v in zip(d,z)]],p)>=2
                   for a,b in product(range(p),repeat=2))
        count += 1
    return count


if __name__ == "__main__":
    print("Taylor recovery examples",test_jets())
    print("Binary local choices",test_local())
~~~

## High-order Taylor rules

check_orders.py

~~~python
"""Exact finite checks for the original and changed-variable stopping rules."""
from fractions import Fraction as F
from functools import cache
from math import ceil, comb


def cutoff(base, target, step=1):
    k = step
    while base**k < target:
        k += step
    return k


@cache
def score(q, D, K, j):
    # Taylor value for a single power at u=-1/a. Equate coefficients
    # after multiplying the j-th power by a+u.
    a = q*D
    row = [F(1)] + [F(0)]*(K-1)
    for _ in range(j):
        old = row
        row = [q*old[0]/a]
        for r in range(1, K):
            row.append((q*old[r]+q*a*old[r-1]-row[-1])/a)
    return sum(c*F(-1, a)**i for i,c in enumerate(row))


@cache
def euler_bound(q):
    return 3**ceil((q-1)*sum(F(1,i) for i in range(1,q+1)))


def check(X):
    omega = [0]*(X+1)
    primes = []
    for p in range(2,X+1):
        if omega[p]:
            continue
        primes.append(p)
        r = p
        while r <= X:
            for v in range(r,X+1,r):
                omega[v] += 1
            r *= p
    largest = [0,0,0]
    groups = {}
    for n in range(4,X+1,2):
        q = next(p for p in primes if n%p)
        groups[q] = groups.get(q,0)+1
        B = 1+n.bit_length()
        D = 16*(n.bit_length()-1).bit_length()
        A = [0]*n.bit_length()
        odd, other = A.copy(), A.copy()
        for p in primes:
            if p>n-2:
                break
            j = omega[n-p]-1
            A[j] += 1
            odd[j] += p != 2
            other[j] += n%p != 0
        R = A[0]
        k = cutoff(3*D-1,6*n*B**3,2)
        T = sum(F(comb(j-1,k-1)*A[j],D**j) for j in range(k,len(A)))
        reg = sum(F(c,4*n*D**j) for j,c in enumerate(A))
        assert T <= F(3*n*B**3,(3*D-1)**k)+F(1,(D-1)**k)
        assert (T+reg-R<0) == (R>0)
        largest[0] = max(largest[0],k)
        for i,(r,C,target,restore) in enumerate([
            (3,odd,7*n*B**3,n==4),
            (q,other,F(3*euler_bound(q)*n*B**q,q),omega[n//2]==1)
        ],1):
            K = cutoff(r*D,target)
            largest[i] = max(largest[i],K)
            estimate = restore+sum(c*score(r,D,K,j) for j,c in enumerate(C) if c)
            a = r*D
            bound = F(sum(c*r**j for j,c in enumerate(C)),a**(K-1)*(a-1))
            assert abs(estimate-R) <= bound < F(1,2)
            assert (estimate>F(1,2)) == (R>0)
    print(groups,largest)


if __name__ == "__main__":
    check(8192)
~~~

## Local factors

filter_law.py

~~~python
"""Exact local checks for the progression factor in FilterLaw.md. Python 3.9+."""
from fractions import Fraction
from math import gcd, prod


def characters(limit):
    # Primitive real characters at 2, including the trivial modulus.
    choices = [(1,[1]), (4,[0,1,0,-1]),
               (8,[0,1,0,-1,0,-1,0,1]), (8,[0,1,0,1,0,-1,0,-1])]
    for t, even in choices:
        for odd in range(1,limit//t+1,2):
            ps = [p for p in range(3, odd+1, 2)
                  if odd % p == 0 and all(p % j for j in range(2, p))]
            if odd != prod(ps) or odd*t == 1:
                continue
            values = []
            for x in range(t*odd):
                c = even[x % t]
                for p in ps:
                    a = pow(x, (p-1)//2, p)
                    c *= -1 if a == p-1 else a
                values.append(c)
            yield values, t, ps


def check(limit=120):
    count = conductors = adverse = 0
    for chi, t, primes in characters(limit):
        conductors += 1
        r = len(chi)
        for n in range(0,2*r,2):
            formula = Fraction(chi[-1])
            for p in primes:
                if n % p:
                    formula *= Fraction(-1,p-2)
            if n % t:
                formula *= -1 if n % (t//2) == 0 else 0
            assert formula == -1 or formula >= Fraction(-1,3)
            if formula == -1:
                assert n % (r//gcd(r,6)) == 0
            if n % r == (0 if chi[-1] == -1 else r//3 if 3 in primes else r//2 if t>1 else -1):
                assert formula == -1
                adverse += 1
            for d in [1,3,5,7,9,11,15,17,35]:
                if gcd(d,n*r)>1:
                    continue
                terms = [chi[v]*chi[(n-d*v) % r] for v in range(r)]
                actual = Fraction(sum(terms),sum(map(abs,terms)))
                assert actual == chi[d % r]*formula
                count += 1
    print("characters",conductors,"unit averages",count,"adverse residues",adverse)


def local_primes():
    count = 0
    for p in range(3,100,2):
        if any(p % i == 0 for i in range(2,p)):
            continue
        for d in (p,p*p,p**3):
            n = p-1
            with_factor = sum((n-d*q)%p != 0 for q in range(1,p))
            base = sum((n-q)%p != 0 for q in range(1,p))
            assert Fraction(with_factor,base) == Fraction(p-1,p-2)
            count += 1
    print("prime density ratios",count)


if __name__ == "__main__":
    check()
    local_primes()
~~~

## Nonresidue classes

nonresidues.py

~~~python
"""Verify the residue-class choices in Nonresidues.md using filter_law.py."""
from filter_law import characters
from math import gcd


def check(limit=300):
    count = tests = 0
    for chi,t,ps in characters(limit):
        r = len(chi)
        if r <= 3:
            continue
        if chi[-1] == -1:
            a = 0
        elif 3 in ps:
            a = r//3
        elif t > 1:
            a = r//2
        else:
            continue
        count += 1
        if r%2 == 0:
            assert a%2 == 0
        negative = [v for v in range(r) if chi[v] < 0]
        for d in negative:
            partners = [(a-d*v)%r for v in negative if gcd(a-d*v,r)==1]
            assert 2*len(partners) >= len(negative)
            assert all(chi[u] == -1 for u in partners)
            tests += 1
    print("Admissible characters", count, "nonresidue multiplier checks", tests)


if __name__ == "__main__":
    check()
~~~
