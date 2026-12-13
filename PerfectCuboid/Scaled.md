# Scaled abscissas after the diagonal-class test

**Theorem.** The 17 primitive Pythagorean faces in the certificate below have no positive rational third edge completing a perfect cuboid. These bring the [previous union](Isogenous.md) to **1,221 of 1,593** faces of hypotenuse at most 10,000, including all 117 of hypotenuse below 745. The third edge has no height restriction. This is a mathematical proof with an exact finite calculation. It leaves the general problem open.

The new step is to apply the rank-one slope test after a change of variable. The four curves now have abscissas differing by square factors. Their reduced denominators can differ, so the local corrections must include denominator cancellations. The method builds on the [three-slope lemma](ThreeSlopes.md), [unit disks](UnitDisks.md) and [diagonal classes](DiagonalClasses.md). For related correlated height methods see [Cipollini, section 3](https://arxiv.org/abs/2609.14526). No priority is claimed.

## 1. Four more squares

Let the face have legs $a<b$, hypotenuse $d$, and primitive Euclidean parameters $m>n$. A completion would give a positive rational edge $c$ with $c^2+a^2,c^2+b^2,c^2+d^2$ squares. Apply the matrix, parity, simultaneous residue and congruent-number tests of [DiagonalClasses.md](DiagonalClasses.md) to the classes $X,H$. For every case here these tests exclude all pairs with $H\ne2$.

Put $t=c/(\sqrt{c^2+d^2}+d)$, so $0<t<1$. Write $T=t^2=U/V$ in lowest positive terms. Define the four ratios

$$
r_i=u_i/v_i\quad (1\le i\le4),\qquad
(r_1,r_2,r_3,r_4)=
\left(\frac mn,\frac nm,\frac{m+n}{m-n},\frac{m-n}{m+n}\right).
$$

The four $T+r_i^2$ have a common square class. Indeed, multiplying by $v_i^2$ gives the four quadratics of the diagonal-class argument. The first, third and fourth are in the same class by its section 3 with $H=2$. The first times the second is
$$
m^2n^2(1-T)^2+d^2T=\frac{(1-T)^2}4\big(c^2+(2mn)^2\big),
$$
a square.

In order take the index pairs $(1,3),(1,4),(1,2),(3,4)$. For a pair $(i,j)$ put $S=v_iv_j$ and let $A<B$ be the sorted values $u_iv_j,u_jv_i$. On $E_{A,B}\colon y^2=x(x+A^2)(x+B^2)$ we get a rational point $P$ at $x=S^2T$. Its first descent class is trivial and its second is the common class. For at least one of the four curves the [binary matrix](FourCurveSieve.md) admits only the trivial second class when the first is trivial, as checked in the certificate. Thus all four $T+r_i^2$ are squares.

On every curve $P$ is now in $2E(\mathbb Q)$, and its ordinate is nonzero. The torsion argument of [FourCurveSieve.md](FourCurveSieve.md) would force $x=AB$ if $P$ were torsion. In the first two cases $AB$ is checked nonsquare, and in the other two $AB=S^2>x$. Hence all these points are nontorsion.

## 2. Denominator corrections

Select the curves having a reference point in the certificate. The binary rank bounds are one, and the slope routine checks an actual point and a depth-one multiple for each prime used. Use $C_q(P)$, the corrected logarithm and the multiplication formulas from [ThreeSlopes.md](ThreeSlopes.md). Denote differences from the first selected coordinate by $\Delta(w)=(w_1-w_j)_{j>1}$. For each selected curve set

$$
D_q=\min(2v_q(S),v_q(V)),\qquad W_q=\Delta\big(D_q+C_q(P)\big).
$$

Indeed, $x=S^2U/V$ reduces by the factor $\gcd(S^2,V)$, of valuation $D_q$. Thus the numerator and denominator logarithms both receive this same subtraction.

Here is the finite enumeration of the $W_q$. Take the union of primes dividing $2SAB(B^2-A^2)$ over selected curves. For each such $q$, use the rational roots
$$
\mathcal R=\{0,-r_1^2,-r_2^2,-r_3^2,-r_4^2\}.
$$
Choose $r$ maximizing $k=v_q(T-r)$. Then $w_e=v_q(T-e)=\min(k,v_q(r-e))$ for each root $e$, taking $v_q(0)=+\infty$. All $w_e$ must be even. When $k-w_e$ is at least one for odd $q$, or at least three for $q=2$, $r-e$ must be a local square.

For each selected curve write $s=2v_q(S)$. We have $D_q=\min(s,\max(0,-w_0))$. To evaluate $C_q$ use
$$
(N,e)=\begin{cases}
(2v_q(AB),0)&q\mid AB,\\
(v_q(B^2-A^2),-A^2/S^2)&q\mid B^2-A^2,\\
(0,0)&\text{otherwise}.
\end{cases}
$$
For $N>0$ use the correction table in [ThreeSlopes.md](ThreeSlopes.md) with capped valuation $\max(0,\min(N,s+w_e))$. This follows by taking the valuation of $x-S^2e$ and observing that a nonintegral abscissa gives zero capped valuation. For $N=0$ the correction is zero.

Let $l,h$ be the minimum and maximum valuations of differences of distinct roots. Enumerate all $r$ and integers $k$ from $\min(l,-\max s)-3$ through $\max(h,\max N)+4$. Below this range all $w_e=k$, the cancellations are maximal, and all corrections vanish. The first two tested values cover both parities there. Above the range only $w_r$ can vary and every capped quantity is constant. The last two tested values cover both parities with the same local class tests. This proves coverage for unbounded $T$. Form the product of the resulting finite sets over the primes and retain each pattern across all subsequent tests.

## 3. Testing a pattern at a good prime

Write $\alpha$ for each reference slope modulo $p$, $M=AB$ and $\ell_p(w)=\log_p(w)/p\bmod p$ for units. The vector to test is $\sum_q W_q\ell_p(q)$. The script skips primes of bad reduction, primes dividing the ratio numerators or denominators, and primes where any reference multiple fails the depth-one test. It checks the correction denominators at every prime used.

For $v_p(t)<0$ the reciprocal abscissas are $1/(S^2T)$. The corrected numerator logarithms equal
$$
\log_p U+\log_p S^2-\sum_q(D_q+C_q(P))\log_p q.
$$
For $v_p(t)>0$ translate by $(0,0)$ as in the slope lemma. Now the reciprocals are $S^2T/M^2$ and the corrected logarithms equal
$$
\log_p V+\log_p M-\sum_q(D_q+C_q(P))\log_p q.
$$
Consequently the two tests for the vector are

$$
\Delta\left(\ell_p(S^2)-\lambda\alpha/S^2\right),\qquad
\Delta\left(\ell_p(M)-\lambda\alpha S^2/M^2\right),
$$

respectively, with $\lambda$ any square modulo $p$, including zero. It is the reduction of $(1/(pt))^2$ or $(t/p)^2$. In the first test, if every $W_q=\Delta(2v_q(S))$, the corrected logarithms are equal exactly. The common depth then forces $\alpha/S^2$ constant across the curves, by the slope lemma at that depth. Likewise in the second test $W_q=\Delta(v_q(M))$ for all $q$ forces $\alpha S^2/M^2$ constant. These exceptions are applied separately to each test.

For $v_p(t)=0$ apply the [unit-disk formula](UnitDisks.md) to $x=S^2T$ separately on each curve. With $m_p=\#E(\mathbb F_p)$ and $(F,G)$ the multiplication polynomials at $(x,1)$, the vector must equal
$$
\Delta\left(m_p^{-2}\left(\ell_p(F)-\alpha\frac{G}{p^2F}\right)\right)\pmod p .
$$
The common term $\log_p V$ cancels and the denominator corrections are already included in $W_q$. The code checks $p^2\mid G$, $p\nmid F$, and uses modular inversion of $m_p$. It tests each nonzero square $T\bmod p$ making every $v_i^2T+u_i^2$ a square. If one vanishes modulo $p$, its value modulo $p^3$ must be $p^2$ times a square, so this gives a covering list of $T\bmod p^3$. Otherwise $T\bmod p^2$ suffices as in the unit-disk argument, since the squared division polynomial has derivative zero modulo $p$ at these points.

For $(168,425,457)$ the four reference abscissas certify all four curves. There are 648 initial correction patterns, 22 after the prime 11 and none after 13. In every listed case the patterns run out.

## 4. Reproduction

Save the Python appendices from [FourCurveSieve.md](FourCurveSieve.md), [ThreeSlopes.md](ThreeSlopes.md), [DiagonalClasses.md](DiagonalClasses.md) and [Isogenous.md](Isogenous.md) as `face_sieve.py`, `three_slopes.py`, `diagonals.py` and `isogenous.py`. Save this appendix alongside them as `scaled.py` and run `python scaled.py` with Python 3.11 or newer. Each entry gives the face and reference abscissas as numerator and denominator in the order of the four index pairs. `None` omits a curve from the slope calculation. The final checks verify disjointness from the earlier union and the stated initial interval.

```python
from three_slopes import valuation, correction, slope, differences, log_one, residue
from face_sieve import cls, primes, upper, isqrt
from diagonals import positives, negatives, obstruction, tunnell, sf, kernel, matrix
from functools import cache
from fractions import Fraction as F
from itertools import combinations, product


def powers(a,b,x,m,N):
    l=a*a+b*b; k=a*a*b*b
    t=(4*x*(x+a*a)*(x+b*b))%N
    @cache
    def f(n):
        if n<=0:return 0
        if n<=2:return 1
        if n==3:return (3*x**4+4*l*x**3+6*k*x*x-k*k)%N
        if n==4:return 2*(x**6+2*l*x**5+5*k*x**4-5*k*k*x*x-2*l*k*k*x-k**3)%N
        j=n//2
        if n%2:
            A=f(j+2)*f(j)**3
            B=f(j-1)*f(j+1)**3
            return ((A-B*t*t) if j%2 else (A*t*t-B))%N
        return f(j)*(f(j+2)*f(j-1)**2-f(j-2)*f(j+1)**2)%N
    G=f(m)**2*(1 if m%2 else t)%N
    F=(x*G-f(m-1)*f(m+1)*(t if m%2 else 1))%N
    return F,G


def pair_data(a, b, d):
    m = isqrt((d+(a if a % 2 else b))//2)
    n = isqrt(d-m*m)
    if sorted((m*m-n*n, 2*m*n, m*m+n*n)) != [a, b, d]:
        raise ArithmeticError((a, b, d))
    ratios = [(m,n), (n,m), (m+n,m-n), (m-n,m+n)]
    pairs = []
    for i, j in [(0,2), (0,3), (0,1), (2,3)]:
        u, v = ratios[i]
        w, z = ratios[j]
        pairs.append((*sorted((u*z, w*v)), v*z))
    return ratios, pairs


def val(x, q):
    return valuation(x.numerator, q)-valuation(x.denominator, q)


def branch(a, b, s, q):
    if a*b % q == 0:
        return 2*valuation(a*b, q), F(0)
    if (b*b-a*a) % q == 0:
        return valuation(b*b-a*a, q), -F(a*a, s*s)
    return 0, F(0)


def delta(vals):
    return tuple(vals[0]-v for v in vals[1:])


def localsets(ratios, pairs):
    qs = {2}
    for a, b, s in pairs:
        qs.update(primes(a*b*(b*b-a*a)*s))
    roots = [F(0)] + [-F(i*i, j*j) for i, j in ratios]
    for q in sorted(qs):
        eps = 3 if q == 2 else 1
        distances = [val(x-y, q) for x, y in combinations(roots, 2)]
        info = [(2*valuation(s, q), *branch(a, b, s, q)) for a,b,s in pairs]
        lo = min(min(distances), -max(s for s, n, e in info))-3
        hi = max(max(distances), max(n for s, n, e in info))+3
        choices = set()
        for r in roots:
            for k in range(lo, hi+2):
                w = {e: k if e == r else min(k, val(r-e, q)) for e in roots}
                if any(v%2 for v in w.values()):
                    continue
                fixed = {e: cls((r-e).numerator*(r-e).denominator, q)
                         for e in roots if k-w[e] >= eps}
                if any(fixed.values()):
                    continue
                vals = []
                for s, n, e in info:
                    D = min(s, max(0, -w[0]))
                    C = correction(q, n, max(0,min(n, s+w[e]))) if n else F(0)
                    vals.append(D+C)
                choices.add(delta(vals))
        yield q, sorted(choices)


def test(face, points, tests):
    a,b,d = face
    ratios, data = pair_data(a, b, d)
    H = positives(a,b)
    if any(h != 2 and (h%2 == 0 or x%2 == 1)
           and not obstruction(a,b,x,h) and tunnell(sf(x*h))
           for h in H for x in negatives(a,b,d)):
        raise ValueError('other classes left')
    trivial = any({v for u,v in kernel(*matrix(i,j)) if u == 1} == {1}
                  for i,j,s in data)
    if not trivial or any(isqrt(i*j)**2 == i*j for i,j,s in data[:2]):
        raise ValueError('square class check')
    pairs = [t for t, pt in zip(data, points) if pt]
    refs = [pt for pt in points if pt]
    if any(upper(i, j) != 1 for i,j,s in pairs):
        raise ValueError('rank bound')
    qs, opts = zip(*localsets(ratios, pairs))
    patterns = list(product(*opts))
    print(face, 'trivial', trivial, 'initial',len(patterns))
    infinity = tuple(delta([2*valuation(s,q) for i,j,s in pairs]) for q in qs)
    origin = tuple(delta([valuation(i*j,q) for i,j,s in pairs]) for q in qs)
    for p in tests:
        if p in qs or any(i*j%p==0 for i,j in ratios):
            continue
        for i,j,s in pairs:
            for q in qs:
                n,e = branch(i,j,s,q)
                for w in range(n+1):
                    if n and correction(q,n,w).denominator % p == 0:
                        raise ValueError('correction denominator')
        try:
            raw = [slope(i,j,u,v,p) for (i,j,s),(u,v) in zip(pairs,refs)]
        except ValueError:
            continue
        at_inf = [r*pow(s,-2,p)%p for (i,j,s),r in zip(pairs,raw)]
        at_zero = [r*s*s*pow(i*j,-2,p)%p for (i,j,s),r in zip(pairs,raw)]
        sq = {x*x%p for x in range(p)}
        orders = [1+sum(1 if (c:=x*(x+i*i)*(x+j*j)%p)==0
                        else 2 if c in sq else 0 for x in range(p))
                  for i,j,s in pairs]
        valid = set()
        for z in sq-{0}:
            if any((z*j*j+i*i)%p not in sq for i,j in ratios):
                continue
            hit = next(((i,j) for i,j in ratios if (z*j*j+i*i)%p == 0), None)
            if hit:
                i,j = hit
                lifts = [((p*p*r-i*i)*pow(j,-2,p**3))%p**3 for r in sq]
            else:
                lifts = range(z,p*p,p)
            for x in lifts:
                values=[]
                for (i,j,s),m,al in zip(pairs,orders,raw):
                    U,V = powers(i,j,s*s*x,m,p**3)
                    if V % p**2 or U % p == 0:
                        raise ValueError('bad lift')
                    values.append(pow(m,-2,p)*(log_one(U,p)-al*(V//(p*p))*pow(U,-1,p)))
                valid.add(differences(values,p))
        markers = []
        for sl, offset, base in [(at_inf,[log_one(s*s,p) for i,j,s in pairs],infinity),
                                 (at_zero,[log_one(i*j,p) for i,j,s in pairs],origin)]:
            for t in sq:
                v = differences([s-t*r for s,r in zip(offset,sl)],p)
                if t == 0 and len(set(sl)) > 1:
                    markers.append((v,base))
                else:
                    valid.add(v)
        def keep(pat):
            t = tuple(residue(sum(w*log_one(q,p) for q,w in zip(qs,col)),p)
                      for col in zip(*pat))
            return t in valid or any(t == e and pat != base for e,base in markers)
        patterns = [pat for pat in patterns if keep(pat)]
        print((p,len(patterns)), end=' ')
        if len(patterns)==0:
            break
    print()
    return not patterns


CASES = [
    ((168,425,457), [(3530100,6889),(606900,1),(621264,1),(29845625,676)]),
    ((48,575,577), [(441600,1),(21119176725,195364),(554496,1),None]),
    ((105,608,617), [(495831885,676),(48165,4),(468331,9),None]),
    ((200,609,641), [None,(3553225,20736),(120125,4),(1321364961,1444)]),
    ((108,725,733), [(4662782670,10201),(2412945,256),(653722624,335241),None]),
    ((68,1155,1157), [(43998465,16),(5775,1),None,(143807895,1)]),
    ((280,1209,1241), [(1388800,9),(98553,16),(224000,1),None]),
    ((55,1512,1513), [(388080,1),(218295,1),(85349376,1),None]),
    ((715,1428,1597), [(10102092,1),(34228480,9),(249900,2209),(30199455,1)]),
    ((1148,1485,1877), [(221760,1),(397850880,121),(85253924,625),None]),
    ((1092,1595,1933), [(29870841,16),(291477550,9),(11211291,85849),None]),
    ((715,2052,2173), [(162734715,1),(819280,9),None,(10814375,38809)]),
    ((1235,1932,2293), [(5426850,1),(11553360,1),(44381076,289),None]),
    ((1425,2632,2993), [None,(9983505,16),(1347584,1),(129106425,1)]),
    ((2204,3003,3725), [(1132131,1),(191330139,1),None,(20651631,1)]),
    ((2772,5605,6253), [(681450,1),(695147145,16),(6365436,1),None]),
    ((3729,5840,6929), [(1507265529,16),(52389794952,104329),(146000,1),None])
]


if __name__ == '__main__':
    for face, pts in CASES:
        if not test(face, pts, [11,13,17,19,23,29,31,37,41,43,47,53,59]):
            raise ArithmeticError(face)

    from face_sieve import faces, bounds
    from isogenous import PRIOR, remaining, additional
    covered = {f for f, pts in CASES}
    if len(covered) != 17:
        raise ArithmeticError('duplicates')

    def previous(f):
        return (f in PRIOR or 0 in bounds(*f) or 0 in additional(*f)
                or remaining(*f) == set())

    if any(previous(f) or f[2] > 10000 for f in covered):
        raise ArithmeticError('overlap or outside range')
    initial = list(faces(744))
    if len(initial) != 117 or any(f not in covered and not previous(f)
                                 for f in initial):
        raise ArithmeticError('initial interval')
```
