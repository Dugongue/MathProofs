# A rank-one sieve that includes unit residue disks

**Theorem.** For each of the twelve reduced Pythagorean faces in the table, no positive rational third edge completes a perfect cuboid. These are exclusions up to scaling, with no height cutoff on the missing edge. Each of the three two-constant curves used here has rank exactly one. This is an informal proof with a finite exact computation.

In the table a step $p\mapsto h$ means that the test at $p$ leaves $h$ possible correction patterns after the preceding steps.

| Reduced face | Initial patterns | Steps |
|---|---:|---|
| $(48,55,73)$ | 120 | $13\mapsto17,\ 17\mapsto4,\ 19\mapsto1,\ 23\mapsto1,\ 29\mapsto0$ |
| $(92,525,533)$ | 480 | $17\mapsto44,\ 19\mapsto1,\ 29\mapsto0$ |
| $(33,544,545)$ | 288 | $19\mapsto15,\ 23\mapsto0$ |
| $(448,975,1073)$ | 1,680 | $11\mapsto150,\ 19\mapsto6,\ 23\mapsto1,\ 41\mapsto0$ |
| $(264,1073,1105)$ | 1,152 | $19\mapsto66,\ 23\mapsto3,\ 31\mapsto0$ |
| $(1463,2784,3145)$ | 2,304 | $13\mapsto274,\ 23\mapsto26,\ 41\mapsto1,\ 43\mapsto0$ |
| $(1925,2652,3277)$ | 4,320 | $19\mapsto218,\ 37\mapsto9,\ 41\mapsto2,\ 43\mapsto0$ |
| $(1716,4187,4525)$ | 1,296 | $17\mapsto110,\ 23\mapsto17,\ 29\mapsto0$ |
| $(3515,3828,5197)$ | 1,296 | $13\mapsto158,\ 17\mapsto26,\ 23\mapsto5,\ 31\mapsto0$ |
| $(2992,7455,8033)$ | 2,880 | $19\mapsto118,\ 23\mapsto4,\ 37\mapsto1,\ 41\mapsto0$ |
| $(10659,15860,19109)$ | 7,776 | $29\mapsto419,\ 31\mapsto28,\ 37\mapsto1,\ 41\mapsto0$ |
| $(4531,19140,19669)$ | 5,184 | $19\mapsto333,\ 31\mapsto23,\ 37\mapsto1,\ 41\mapsto0$ |

The point of the unit test is to keep useful primes even when there are solutions away from the two boundary disks modulo $p$. Related work includes [Cipollini, section 3](https://arxiv.org/abs/2609.14526). We make no priority claim for the excluded faces.

## Reduction and correction patterns

Use the notation and proved identities of [ThreeSlopes.md](ThreeSlopes.md), in particular the rank-one lemma, the correction table and the translation by $(0,0)$. Take $x=c^2=U/V$ in lowest terms for the putative rational third edge $c$. The four rational squares have the form $x-e$ for

$$
e\in S=\{0,-a^2,-b^2,-d^2\}.
$$

On each curve $E_i\colon y^2=x(x+A_i^2)(x+B_i^2)$ for $(A_i,B_i)=(a,b),(a,d),(b,d)$ this gives a nontorsion point $P_i$ by [the four-curve argument](FourCurveSieve.md). The script checks the nonsquare products and rank upper bounds. It gives one rational abscissa on each curve, checks the ordinate, then uses a depth-one multiple of the point to certify positive rank and compute the slope at each prime used. A prime is skipped if it is bad or a reference multiple lacks depth one. All correction denominators are checked to be units at each used prime.

Write $W_q=\Delta(C_q(P_i))$, where $\Delta(z)=(z_1-z_2,z_1-z_3)$. We enumerate covering sets for $W_q$ at each prime divisor $q$ of $abd(b^2-a^2)$, including two. The other corrections are zero. If $x$ is nonintegral at $q$, all corrections vanish. Otherwise choose $e_0$ maximizing $k=v_q(x-e_0)$, and set $h=\max_{e\ne f}v_q(e-f)$. Then

$$
v_q(x-e)=\min(k,v_q(e-e_0)),
$$

using $v_q(0)=+\infty$. This follows from the ultrametric inequality and the maximality of $k$. All these valuations must be even. The all-zero case is included. Test each positive even $k\le h+2$. If $k-v_q(e-e_0)$ is at least one for odd $q$ or at least three for $q=2$, then $x-e$ has the class of $e_0-e$, which must therefore be a local square. The correction table uses only the valuations capped at the corresponding root separation. Any larger $k$ can be replaced by the smallest even integer above $h$, preserving all capped valuations and weakening square tests. Thus these tests give a finite superset. Take the product over the primes, retaining the same pattern for each successive slope test.

## The unit test

Let $p$ be a good test prime and $m_i=\#E_i(\mathbb F_p)$, with each $m_i$ prime to $p$ as checked by modular inversion. For a unit $x$, consider the normalized multiplication polynomials $F_i=F_{m_i}(x,1)$ and $G_i=G_{m_i}(x,1)$ of the corresponding curve. The script uses the standard division polynomial recursion (Silverman, *The Arithmetic of Elliptic Curves*, exercise III.3.7), writing $f_j=\psi_j$ for odd $j$ and $f_j=\psi_j/(2y)$ for even $j$. Then $G_i=\psi_{m_i}^2$, $F_i=xG_i-\psi_{m_i-1}\psi_{m_i+1}$. This normalization has monic numerator.

Multiplication sends each $P_i$ to positive depth by reduction modulo $p$. On the tested residues we check $p\nmid F_i$ and $p^2\mid G_i$. By the gcd identity in the rank-one lemma,

$$
H(m_i P_i)=\log_p F_i + m_i^2\left(\log_p V-\sum_q C_q(P_i)\log_p q\right).
$$

In particular, with $\ell_p(s)=(1-s^{p-1})/p\bmod p$ and the rank-one slopes $\alpha_i$,

$$
\sum_q W_q\ell_p(q)=
\Delta\left(m_i^{-2}\left(\ell_p(F_i)-\alpha_i \frac{G_i}{p^2 F_i}\right)\right)\pmod p.
$$

Indeed $H(m_iP_i)/p\equiv\alpha_i G_i/(p^2 F_i)$ by the lemma at depth one, and both sides are zero at greater depth.

For a unit square residue $s=x\bmod p$ require all four $s-e$ to be squares including zero. If $s$ is a root modulo $p$, there is just one such root $e$, and $x=e+p^2 t\bmod p^3$ with $t$ a square residue including zero. Enumerate these possibilities. Otherwise take all $x=s+pt\bmod p^2$. In the latter case all ordinates are units. The identity $G_i=\psi_{m_i}^2$ shows $G_i$ is a square times a unit factor, explicitly $f_{m_i}^2$ or $4y^2f_{m_i}^2$. Since $p\mid f_{m_i}$ on this disk, varying $x$ by a multiple of $p^2$ preserves $G_i\bmod p^3$. The numerator needs only precision $p^2$. Thus no further lifts can change this test.

## The two nonunit disks

Use the two alternatives in section 4 of [ThreeSlopes.md](ThreeSlopes.md). Allow every nonzero square for $t$. For $t=0$ retain the corresponding vector as well, subject to the following exact exception within that branch.

- In the negative-valuation branch, if every $W_q=0$, then all original corrected logarithms agree at their common depth, requiring all $\alpha_i$ equal.
- In the positive-valuation branch, if every $W_q=\Delta(v_q(A_i B_i))$, the translated corrected logarithms agree at their common depth, requiring all $\alpha_i/(A_i B_i)^2$ equal.

The code takes the union of the three disk tests before eliminating any pattern. The table reaches zero in each row and proves the assertion.

## Reproduction

Save the Python appendices of [FourCurveSieve.md](FourCurveSieve.md) and [ThreeSlopes.md](ThreeSlopes.md) as `face_sieve.py` and `three_slopes.py` in the same directory as this script. Run with Python 3.10 or later.

```python
from three_slopes import valuation, correction, slope, differences, log_one, residue
from face_sieve import cls, primes, bounds
from fractions import Fraction as F
from itertools import combinations, product
from functools import cache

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

def localsets(face,pairs):
    def branch(a,b,q):
        if a*b%q==0:return (2*valuation(a*b,q),0)
        elif (b*b-a*a)%q==0:return (valuation(b*b-a*a,q),-a*a)
        else:return (0,0)
    qs=sorted(set(primes(face[0]*face[1]*face[2]*(face[1]**2-face[0]**2))))
    roots=[0]+[-a*a for a in face]
    for q in qs:
        h=max(valuation(x-y,q) for x,y in combinations(roots,2))
        choices={(F(0),)*(len(pairs)-1)}
        for r in roots:
            for k in range(2,h+3,2):
                w={x:k if x==r else min(k,valuation(x-r,q)) for x in roots}
                if any(t%2 for t in w.values()): continue
                if any(k-t>=(3 if q==2 else 1) and cls(r-x,q)!=0 for x,t in w.items()):continue
                vals=[correction(q,n,min(n,w[e])) if n else F(0)
                      for n,e in (branch(a,b,q) for a,b in pairs)]
                choices.add(tuple(vals[0]-x for x in vals[1:]))
        yield q,sorted(choices)

def test(face,points,primes_):
    pairs = list(combinations(face,2))
    if bounds(*face)[:3] != (1, 1, 1):
        raise ValueError("rank test")
    qs, opts=zip(*localsets(face,pairs))
    patterns=list(product(*opts))
    print(face, 'initial',len(patterns))
    zero=tuple((0,0) for _ in qs)
    shift=tuple(tuple(valuation(face[0]*face[1],q)-valuation(a*b,q) for a,b in pairs[1:]) for q in qs)
    for p in primes_:
        if p in qs:continue
        for a,b in pairs:
            for q in primes(a*b*(b*b-a*a)):
                n=2*valuation(a*b,q) if a*b%q==0 else valuation(b*b-a*a,q)
                for w in range(n+1):
                    if correction(q,n,w).denominator % p == 0:
                        raise ValueError("nonintegral correction")
        try:
            raw=[slope(a,b,u,v,p) for (a,b),(u,v) in zip(pairs,points)]
        except ValueError: continue
        scaled=[r*pow(a*b,-2,p)%p for (a,b),r in zip(pairs,raw)]
        shifts=[log_one(a*b,p) for a,b in pairs]
        sq={x*x%p for x in range(p)}
        orders=[1 + sum(1 if (c := x*(x+a*a)*(x+b*b) % p) == 0
                else 2 if pow(c, (p-1)//2, p) == 1 else 0 for x in range(p)) for a,b in pairs]
        valid=set()
        for s in sq-{0}:
            if not all((s+y*y)%p in sq for y in face): continue
            if (branch:=next((y for y in face if (s+y*y)%p==0),None)):
                lifts=[(-branch*branch+p*p*t)%p**3 for t in sq]
            else:
                lifts=[s+p*t for t in range(p)]
            for x in lifts:
                values=[]
                for (a,b),m,al in zip(pairs,orders,raw):
                    U,V=powers(a,b,x,m,p**3)
                    if V % p**2 or U % p == 0:
                        raise ValueError("bad lift")
                    values.append(pow(m,-2,p)*(log_one(U,p)-al*(V//(p*p))*pow(U,-1,p)))
                valid.add(differences(values,p))
        markers=[]
        for sl,offset,base in [(raw,[0]*3,zero),(scaled,shifts,shift)]:
            for t in sq:
                v=differences([s-t*r for s,r in zip(offset,sl)],p)
                if t==0 and len(set(sl))>1:
                    markers.append((v,base))
                else:
                    valid.add(v)
        def keep(pat):
            t=tuple(residue(sum(w*log_one(q,p) for q,w in zip(qs,col)),p) for col in zip(*pat))
            return t in valid or any(t==e and pat!=base for e,base in markers)
        patterns=[pat for pat in patterns if keep(pat)]
        print((p,len(patterns)), end=' ')
        if len(patterns)==0:break
    print()
    if patterns:
        raise ValueError("case unresolved")


for face,ps in [
((48,55,73),[(440,1),(584,1),(4672657,1)]),
((92,525,533),[(94563105,183184),(1005836,1),(91209625,729)]),
((264,1073,1105),[(687483976,131769),(2196480,1),(16497178641,7921)]),
((1716,4187,4525),[(76845032628,5329),(2661214764,25),(23675917313,134689)]),
((3515,3828,5197),[(1509846133620,9409),(42109446065,961),(7892395508076,109561)]),
((2992,7455,8033),[(244113336,1),(80759540576,73441),(701590451655,344569)]),
((33,544,545),[(627264,1),(11449,9),(92510480,1369)]),
((448,975,1073),[(95528160,361),(215296,1),(38644095,289)]),
((4531,19140,19669),[(402782066940,47089),(156212711,49),(71102052111948,3481)]),
((10659,15860,19109),[(26474527040,1),(727211032911,1),(628280148404,4225)]),
((1463,2784,3145),[(243536832,3721),(128831780,1),(48357520,9)]),
((1925,2652,3277),[(2878193500,9),(41404895,1),(1063491364,9)])]:
    test(face,ps,[11,13,17,19,23,29,31,37,41,43,47,53])
```
