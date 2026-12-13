# Three correlated logarithmic slopes exclude a perfect cuboid face

**Theorem.** No perfect cuboid has two edges in the ratio $105:208$. In fact no nonzero rational $c$ makes $c^2+105^2,c^2+208^2,c^2+233^2$ all squares.

The three curves from the three pairs of these constants all have rank **one**. A rank-zero test on those curves cannot give this exclusion. We use one digit of a corrected logarithm at each of three primes and an argument at arbitrary depth in two residue disks. All numerical work is exact. This is a proof on paper with a Python certificate, without formal verification.

The method is related to [Bianchi and Padurariu's bielliptic quadratic Chabauty](https://arxiv.org/abs/2212.11635) and especially [Cipollini's correlated height sieve, section 3](https://arxiv.org/abs/2609.14526). No claim of priority for this face is intended. The argument below derives its slope congruence directly from the multiplication maps.

## 1. A finite-precision rank-one lemma

Use $E\colon y^2=x(x+A^2)(x+B^2)$ with coprime positive $A<B$, and write $L=A^2+B^2,\ K=A^2B^2$. For a nontorsion $P$ let $x(P)=U/V$ in lowest terms with $V>0$. Define

$$
D(U,V)=((U^2-KV^2)^2,\ 4UV(U+A^2V)(U+B^2V)).
$$

This represents doubling. Write $g_q(P)$ for the valuation at $q$ of the gcd of the two outputs and put

$$
C_q(P)=\sum_{j\ge0}4^{-j-1}g_q(2^jP).
$$

The terms $g_q$ are bounded for a fixed curve because $D$ has no common projective zero and the primitive pairs over $\mathbb Z_q$ form a compact set. The corrections vanish outside $q\mid 2AB(B^2-A^2)$. Section 2 computes the sum as a rational number.

Fix a good prime $p\ge5$ away from those factors, not dividing any denominator of the corrections. For points with $r=v_p(V/U)/2\ge1$ define

$$
H(P)=\log_p U-\sum_q C_q(P)\log_p q,\qquad
s(P)=\frac{H(P)}{p^{2r-1}}\left(\frac{V/U}{p^{2r}}\right)^{-1}.
$$

Here $\log_p$ is the usual additive $p$-adic logarithm, zero on $p$ and roots of unity. Negative valuation of $x$ is even by the cubic equation.

**Lemma.** Suppose $E(\mathbb Q)$ has rank one and $G$ is a rational point of depth $r=1$. For all rational nontorsion points $P$ of positive depth, $s(P)$ is integral at $p$ and

$$
s(P)\equiv s(G)\pmod p.
$$

**Proof.** Write $(F_m,G_m)$ for the coprime homogeneous lift of the action of multiplication by $m>0$ on the $x$-line, normalized by $(F_m,G_m)(1,0)=(1,0)$. It has degree $m^2$ by the degree of multiplication on an elliptic curve. We give the details of two polynomial properties used below.

The polynomials have integer coefficients and $F_m(1,z)=1+O(z^2)$. For $m=1,2$ this follows from the identity and $D$. For the induction put $F=F_m,G=G_m$. The product of the abscissas of $mP+P$ and $mP-P$, their sum, and $1$ have projective coordinates

$$
\big((FU-KGV)^2,\ 
2((FU+KGV)(FV+GU)+2LFGUV),\ (FV-GU)^2\big).
$$

These formulas follow by adding and subtracting on the cubic. They have no common projective zero over characteristic zero. Indeed vanishing of the last coordinate makes the abscissas of $mP$ and $P$ equal. At infinity the first is nonzero, and at a finite common value $z$ its vanishing requires $z^2=K$, when the middle coordinate is proportional to $4K(2z+L)\ne0$. The same triple is represented by

$$
(F_{m+1}F_{m-1},\ F_{m+1}G_{m-1}+G_{m+1}F_{m-1},\ G_{m+1}G_{m-1}).
$$

These are also base-point free, so the triples agree exactly by normalization. The first component, dividing by the monic $F_{m-1}$ in $U$, proves integrality of $F_{m+1}$ and absence of the linear term in $F_{m+1}(1,z)$ since $G_m(1,0)=0$. The middle component then proves integrality of $G_{m+1}$ by the same monic division.

For $z=V/U$ put $f_m(z)=G_m(1,z)/F_m(1,z)$. At infinity the elliptic parameter $-x/y$ has square with leading term $z$, hence $f_m(z)=m^2z+O(z^2)$ by the differential of multiplication. Comparing degree two in $f_m f_2=f_2 f_m$ under composition, with $f_2=4z+4Lz^2+O(z^3)$, gives

$$
f_m(z)=m^2z+\frac{L m^2(m^2-1)}{3}z^2+O(z^3).
$$

All power series coefficients are integral, by the polynomial properties. For $p\nmid m$ the depth is unchanged and the normalized unit $z/p^{2r}$ is multiplied by $m^2$ modulo $p$. For $m=p$ the depth increases by one and the normalized unit stays the same modulo $p$.

Let $g_{m,q}$ denote the gcd valuation for this lift. Composing the lifts for $m$ and $2$ in either order gives equal polynomials by normalization. Taking valuations yields

$$
m^2g_q(P)+g_{m,q}(2P)=4g_{m,q}(P)+g_q(mP).
$$

Iteration, using the same compactness bound for fixed $m$, gives $g_{m,q}(P)=m^2 C_q(P)-C_q(mP)$. Removing the gcd therefore gives the exact identity

$$
H(mP)=m^2H(P)+\log_p F_m(1,z)=m^2 H(P)+O(p^{4r}).
$$

For a unit multiplier, division by $p^{2r-1}$ leaves an error divisible by $p$. For multiplier $p$, division by $p^{2r+1}$ also leaves such an error since $4r\ge2r+2$. Thus the normalized scalar $s$ propagates modulo $p$ upwards, and its integrality propagates in either direction. At depth one $H$ is in $p\mathbb Z_p$. Rank one gives nonzero multiples of $P$ and $G$ equal up to sign, after killing torsion, and the abscissa ignores sign. Factoring the multipliers into $p$ and units proves the lemma.

## 2. Exact corrections

For $q\mid AB$ take $e=0,n=2v_q(AB)$. For $q\mid B^2-A^2$ take $e=-A^2,n=v_q(B^2-A^2)$. These cases include $2$. Set

$$
w=\min(n,v_q(U-eV)).
$$

In the translated abscissa $x-e$ the cubic has roots $0$, a root of valuation $n$ and a unit. Translation conjugates the duplication pair by integral unimodular coordinate changes (the normalized lifts agree), preserving the gcd. The following table gives the current $g_q$ and the next capped valuation $w'$.

| Case | $g_q$ | $w'$ |
|---|---:|---:|
| $w=0$ | $0$ | $0$ |
| $w=n$ | $2n$ | $0$ |
| $0<w<n$, $q$ odd | $2w$ | $2\min(w,n-w)$ |
| $0<w<n$, $q=2$, $2w\ne n$ | $2+2w$ | $2\min(w,n-w)-2$ |
| $0<w<n$, $q=2$, $2w=n$ | $2+2w$ | $n$ |

Indeed for $0<w<n$ the denominator valuation before cancellation is $2w+v_q(4)$. The numerator valuation is $2\min(2w,n)$ except at $2w=n$, when it is at least $2n$ and at least $2n+2$ for $q=2$. The boundary rows follow by direct substitution. For odd $q$, the solution of $4C(w)=g_q+C(w')$ is $w(2n-w)/(2n)$. For $q=2$ the finite orbit gives a geometric series. This also verifies that none of the denominators in this application has a factor $11,19$ or $23$.

There is a useful identity for the translation $P'=P+(0,0)$. Its abscissa has homogeneous coordinates $(KV,U)$ before reduction. Substitution gives $D(KV,U)=K^2D(U,V)$. If $g=\gcd(KV,U)$, then

$$
C_q(P')=C_q(P)+v_q(AB)-v_q(g).
$$

This follows from the first term of the series and $2P'=2P$. Therefore when $P'$ has positive depth,

$$
H(P')=\log_p V+\log_p(AB)-\sum_q C_q(P)\log_p q .
$$

## 3. Application to the face

Put $(a,b,d)=(105,208,233)$ and take $(A_i,B_i)=(a,b),(a,d),(b,d)$ in that order. The binary matrices in [the four-curve sieve](FourCurveSieve.md) give rank upper bounds $1,1,1$. Take rational points of abscissas $26325/4,6720,3944224$, respectively. The script verifies their ordinates and, at each $p=11,19,23$, multiplies each by the order of its curve modulo $p$ to obtain a reference point of depth one. Such a point is nontorsion, since the depth and unit calculation in the lemma shows that no multiplier can take a nonzero point of positive depth to infinity. Thus each rank is exactly one.

Suppose a completion exists. Use the three points $P_i$ with common $x=U/V=c^2$. They are nontorsion by the argument in the four-curve sieve. For a triple $z$ write $\Delta z=(z_1-z_2,z_1-z_3)$. Put $M_i=A_iB_i$ and $W_q=\Delta(C_q(P_i))$. Here is a covering list for all $W_q$.

| $q$ | possible $W_q$ |
|---|---|
| $2$ | $(0,0),(7/2,0),(4,0)$ |
| $3,7$ | $(0,0),(0,1)$ |
| $5$ | $(0,0),(0,1),(0,-1)$ |
| $13$ | $(0,0),(1,0),(-1,0)$ |
| $233$ | $(0,0),(-1,-1)$ |
| others | $(0,0)$ |

To check the odd rows, use $a=3\cdot 5\cdot 7$, $b=2^4\cdot13$, $d=233$ and $b^2-a^2=103\cdot313$. Each odd prime dividing $a,b,d$ gives $n=2$ in the two curves involving that constant. Their simultaneous correction is one if $v_q(x)>0$ and zero otherwise. For $q\mid a$ or $q\mid b$ the remaining curve also has $n=2$ with a translated root. Its correction one requires $x$ to equal the negative of a nonzero square modulo $q$, possible only for $q\equiv1\bmod4$, and then the other two corrections vanish. The primes $103,313$ have $n=1$ and cannot contribute, since $x+a^2,x+b^2$ are squares whose difference has valuation one there.

At two, $v_2(x)=0$ is impossible since $x+a^2$ would have valuation one. Negative valuation gives zero corrections. For positive valuation the middle curve has $w=0$ and the other two have $n=8$ and common even $w$. The value $w=2$ is impossible since $x+a^2$ would be $5\bmod8$. The table gives $C(4)=7/2$, $C(6)=C(8)=4$.

## 4. Three one-digit tests and two exact endpoints

At all three good primes an exhaustive square test modulo $p$ gives $v_p(c)\ne0$. Write $\ell_p(u)=(1-u^{p-1})/p\bmod p$ for a unit. This is $\log_p(u)/p\bmod p$. Let $\alpha_i$ be the reference slope of section 1 modulo $p$. Two alternatives follow.

- For $v_p(c)<0$ use $P_i$. Then $z=V/U=c^{-2}$ is common. By the lemma,

$$
\sum_q W_q\ell_p(q)=-t\,\Delta\alpha\quad\text{in }\mathbb F_p^2,\qquad t=(1/(pc))^2\bmod p.
$$

- For $v_p(c)>0$ use $P'_i$. Now $z_i=c^2/M_i^2$ and

$$
\sum_q W_q\ell_p(q)=\Delta(\ell_p(M_i))-t\,\Delta(\alpha_i/M_i^2),\qquad t=(c/p)^2\bmod p .
$$

Both tests allow zero as a square. These formulas hold even for depth greater than one since then $H/p$ and $t$ both vanish modulo $p$.

| Prime | $\alpha_i$ | $\alpha_i/M_i^2$ | Patterns remaining out of 216 |
|---|---|---|---:|
| 11 | $6,8,1$ | $2,8,3$ | 32 |
| 19 | $11,7,2$ | $6,11,13$ | 5 |
| 23 | $17,20,12$ | $5,22,9$ | 2 |

The remaining patterns are precisely $W_q=0$ for all $q$ and $W_q=\Delta(v_q(M_i))$ for all $q$. At $p=11$ the first forces the negative-valuation branch and the second forces the positive-valuation branch, by testing the six square residues. In the first branch the $H(P_i)$ are **exactly equal**, since all correction differences vanish. Hence the slopes must agree at their common depth, contradicting $(6,8,1)$. In the second branch the $H(P'_i)$ are **exactly equal** by cancellation against $\log_p M_i$. Since $z_i=c^2/M_i^2$, equality forces the scaled slopes $\alpha_i/M_i^2$ to agree, contradicting $(2,8,3)$. This covers unbounded depth and proves the theorem.

The accompanying certificate uses Python 3.10 or later. Save the Python appendix of [FourCurveSieve.md](FourCurveSieve.md) as `face_sieve.py` alongside the certificate. No external libraries are needed.

## Python appendix for three_slopes.py

```python
from face_sieve import bounds, primes, unit
from math import isqrt
from fractions import Fraction as F
from itertools import combinations, product


def valuation(n, q):
    return unit(n, q)[0]


def correction(q, n, w):
    if q != 2:
        return F(w*(2*n-w), 2*n)
    terms, seen = [], {}
    while w not in seen:
        seen[w] = len(terms)
        if w == 0:
            terms.append(0)
        elif w == n:
            terms.append(2*n)
            w = 0
        else:
            terms.append(2+2*w)
            w = n if 2*w == n else 2*min(w, n-w)-2
    k = seen[w]
    t = sum(F(z, 4**(i+1)) for i, z in enumerate(terms[k:]))
    t /= 1-F(1, 4**(len(terms)-k))
    for z in reversed(terms[:k]):
        t = (z+t)/4
    return t


def local_terms(a, b, u, v):
    for q in primes(a*b*(b*b-a*a)):
        n, root = ((2*valuation(a*b, q), 0) if a*b % q == 0
                   else (valuation(b*b-a*a, q), -a*a))
        w = min(n, valuation(u-root*v, q))
        yield q, correction(q, n, w)


def multiple(a, b, u, v, n):
    x0 = F(u, v)
    y2 = x0*(x0+a*a)*(x0+b*b)
    y0 = F(isqrt(y2.numerator), isqrt(y2.denominator))
    if y0**2 != y2:
        raise ValueError("invalid rational point")
    x, y = x0, y0
    for bit in bin(n)[3:]:
        slope = (3*x*x+2*(a*a+b*b)*x+a*a*b*b)/(2*y)
        xx = slope*slope-a*a-b*b-2*x
        x, y = xx, slope*(x-xx)-y
        if bit == '1':
            slope = (y-y0)/(x-x0)
            xx = slope*slope-a*a-b*b-x-x0
            x, y = xx, slope*(x-xx)-y
    return x.numerator, x.denominator


def log_one(v, p):
    if v % p == 0:
        raise ValueError("expected a unit")
    return (1-pow(v, p-1, p*p))//p % p


def residue(x, p):
    return x.numerator*pow(x.denominator, -1, p) % p


def slope(a, b, u, v, p):
    n = 1 + sum(1 if (c := x*(x+a*a)*(x+b*b) % p) == 0
                else 2 if pow(c, (p-1)//2, p) == 1 else 0 for x in range(p))
    U, V = multiple(a, b, u, v, n)
    if valuation(V, p) != 2:
        raise ValueError("reference point is not of depth one")
    lam = log_one(U, p)-sum(w*log_one(q, p) for q, w in local_terms(a, b, U, V))
    return residue(F(lam)*U/(V//p**2), p)


def differences(t, p):
    return tuple((t[0]-x) % p for x in t[1:])


def main():
    face = (105, 208, 233)
    pairs = list(combinations(face, 2))
    points = [(26325, 4), (6720, 1), (3944224, 1)]
    if bounds(*face)[:3] != (1, 1, 1):
        raise ValueError("rank test")
    qs = [2, 3, 5, 7, 13, 233]
    opts = [[(0, 0), (F(7, 2), 0), (4, 0)], [(0, 0), (0, 1)],
            [(0, -1), (0, 0), (0, 1)], [(0, 0), (0, 1)],
            [(-1, 0), (0, 0), (1, 0)], [(0, 0), (-1, -1)]]
    patterns = list(product(*opts))
    print('initial', len(patterns))
    zero = tuple((0, 0) for q in qs)
    shift = tuple(tuple(valuation(face[0]*face[1], q)-valuation(a*b, q)
                        for a, b in pairs[1:]) for q in qs)
    for p in [11, 19, 23]:
        if any((a*b*(b*b-a*a)) % p == 0 for a, b in pairs):
            raise ValueError("bad reduction")
        squares = {t*t % p for t in range(p)}
        if any(all((s+a*a) % p in squares for a in face) for s in squares-{0}):
            raise ValueError("extra residue disk")
        raw = [slope(a, b, u, v, p) for (a, b), (u, v) in zip(pairs, points)]
        scaled = [r*pow(a*b, -2, p) % p for (a, b), r in zip(pairs, raw)]
        shifts = [log_one(a*b, p) for a, b in pairs]
        valid = set()
        for sl, offset in [(raw, [0]*3), (scaled, shifts)]:
            for t in squares:
                valid.add(differences([s-t*r for s, r in zip(offset, sl)], p))

        def evaluate(pat):
            return tuple(residue(sum(w*log_one(q, p) for q, w in zip(qs, col)), p)
                         for col in zip(*pat))

        patterns = [pat for pat in patterns if evaluate(pat) in valid]
        print(p, 'slopes', raw, 'shifted', scaled, 'remaining', len(patterns))
        if p == 11:
            for pat, own, other, offset in [(zero, raw, scaled, shifts),
                                           (shift, scaled, raw, [0]*3)]:
                if len(set(own)) == 1 or any(evaluate(pat) ==
                    differences([s-t*r for s, r in zip(offset, other)], p)
                    for t in squares):
                    raise ValueError("boundary check failed")
    if set(patterns) != {zero, shift}:
        raise ValueError("extra patterns")
    print('both boundary patterns excluded')


if __name__ == '__main__':
    main()
```
