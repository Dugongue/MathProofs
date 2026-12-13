# Two square classes from the sum of two face diagonals

**Theorem.** Among the 1,593 primitive Pythagorean faces of hypotenuse at most 10,000, the [four-curve sieve](FourCurveSieve.md) excludes 813 and the method here excludes **285 further faces**, including $(104,153,185)$. In each exclusion the rational third edge may have arbitrary height. Adding the earlier slope calculations brings the union to **1,106**, with 487 undecided. The union covers all 31 faces of hypotenuse below 197.

The key is to treat the possible square classes of two differences and two sums together. One branch is tested by rank-zero curves built from the Euclidean parameters of the face. Other branches give a congruent number and a simultaneous residue test. This is a mathematical proof with an exact finite calculation, without formal verification. The unrestricted perfect cuboid problem remains open.

## 1. Two classes and a congruent number

Let $0<a<b<d$ be a primitive face, so $a^2+b^2=d^2$. Suppose a rational completion exists. Write $y_i=\sqrt{c^2+i^2}>0$ for $i=a,b,d$, with $c>0$ rational. Put

$$
z=y_a+y_b,\qquad u=a+b,\qquad v=b-a.
$$

Then $z>u>v>0$ and

$$
(z^2-u^2)(z^2-v^2)=4z^2c^2,\qquad
(z^2+u^2)(z^2+v^2)=4z^2 y_d^2.
$$

Write $[r]$ for the positive squarefree representative of a positive rational square class. Set

$$
X=[z^2-u^2]=[z^2-v^2],\qquad H=[z^2+u^2]=[z^2+v^2].
$$

Their product class $J=[XH]$ is a congruent number. Indeed $R=z/u>1$ satisfies $R^4-1=Jw^2$ for some rational $w>0$. Set
$$
s=JR^2,\qquad t=J^2 Rw.
$$
Then $t^2=s(s^2-J^2)$. The positive legs $(s^2-J^2)/t,2Js/t$ have hypotenuse $(s^2+J^2)/t$ and area $J$.

Use only the unconditional necessary direction of [Tunnell's theorem](https://swc-math.github.io/aws/2006/06CohenExtract.pdf#page=108). Among integer triples satisfying

$$
i^2+kj^2+8l^2=M,\qquad
(M,k)=\begin{cases}(J,2)&J\text{ odd},\\(J/2,4)&J\text{ even},\end{cases}
$$

the counts for even and odd $l$ must be equal. In particular $J=1$ is impossible. The code skips this test when $J>10000$ to limit the cost, retaining all such candidates.

For context see [perfect cuboids and congruent-number equations](https://arxiv.org/abs/1211.6548) and [Peschmann's quartic and elliptic reductions](https://arxiv.org/abs/2604.09328). Here the particular congruent number is constrained by both a fixed face and the square classes below. No priority is claimed.

## 2. Computing finite candidate sets

The two classes also have the descriptions

$$
X=[(c+y_a)(c+y_b)],\qquad H=[(y_d+y_a)(y_d+y_b)].
$$

Indeed for the two products $L,N$ inside these brackets, multiplying by their conjugate products with both signs changed gives $a^2b^2$ in each case. Expansion gives
$$
z^2-u^2=(L-ab)^2/L,\qquad z^2+u^2=(N+ab)^2/N.
$$

For each pair $i<j$ from $a,b,d$, put $L_{ij}=(c+y_i)(c+y_j)$. Its translates by $i^2$ and $j^2$ are $(c+y_i)(y_i+y_j)$ and $(c+y_j)(y_i+y_j)$. Their product with $L_{ij}$ is a square. Thus $L_{ij}$ is a rational abscissa on $E_{i,j}$ of [the four-curve sieve](FourCurveSieve.md). Let $S_{ij}$ consist of all positive first classes in the kernel of that note's binary matrix. Then

$$
X\in S_{ab}\cap\{[rs]:r\in S_{ad},\ s\in S_{bd}\},
$$

because $L_{ad}L_{bd}/L_{ab}=(c+y_d)^2$.

For $H$ use $A=b^2-a^2,\ B=b^2$ and $T=(y_a+y_b)(y_a+y_d)$. Then $T+A=(y_b+y_a)(y_b+y_d)$ and $T+B=N$. The three factors again multiply to a square. Hence $H$ is among the third classes in the matrix kernel for $Y^2=T(T+A)(T+B)$ of [the shifted quotient](ShiftedQuotient.md), section 1. The code takes the product of the first two classes of each kernel vector. It constructs the local tests exactly as in that section. For both matrices, elimination by highest set bit allows the kernel vectors to be generated in increasing order of bit position, choosing each free bit both ways.

## 3. The branch $H=2$

Let the odd and even legs in that order be $f=m^2-n^2,\ g=2mn$ with $d=m^2+n^2$. Set $t=c/(y_d+d)$, so $0<t<1$. Define

$$
G=m^2+n^2t^2,\quad F_+=(m+n)^2+(m-n)^2t^2,\quad
F_-=(m-n)^2+(m+n)^2t^2.
$$

Using $t^2=(y_d-d)/(y_d+d)$ gives

$$
G=d(y_d+f)/(y_d+d),\qquad F_\pm=2d(y_d\pm g)/(y_d+d).
$$

The two products $GF_\pm$ have the same square class because $y_d^2-g^2=y_f^2$. Also

$$
(y_d+f+y_g)^2=2(y_d+f)(y_d+y_g),
$$

and likewise with $f,g$ exchanged. Thus $[(y_d+f)(y_d+g)]=H$, and both $GF_\pm$ are squares when $H=2$.

For each $(C,D)=(m+n,m-n),(m-n,m+n)$, this supplies a point on $E_{mD,nC}$ with positive square abscissa $x=(nDt)^2$. Indeed $x+(mD)^2=D^2G$ and $x+(nC)^2=n^2(C^2+D^2t^2)$, so the product of the three factors is square.

The code checks distinct coprime curve parameters $i,j$ with $ij$ nonsquare. A positive square abscissa cannot be torsion on $E_{i,j}$. From the torsion argument in [FourCurveSieve.md](FourCurveSieve.md), the only possible torsion types are $(2,4)$ and $(2,8)$. The latter would make the doubled generator of order eight a point of order four with square abscissa by duplication. A point of order four must double to $(0,0)$, hence its abscissa would be $\pm ij$, impossible for a square. This also rules out our point having order four. Points of order two have nonpositive abscissa. Therefore a rank upper bound of zero for either curve excludes this entire branch.

## 4. Joint local test

Since $u$ is odd, $v_2(z)=0$ implies $v_2(z^2+u^2)=1$. When $v_2(z)\ne0$, $z^2-u^2$ has even valuation. Consequently odd $H$ forces odd $X$.

At each tested odd prime $p$, a negative valuation of $z$ makes both classes trivial locally, since each expression is $z^2$ times a unit congruent to one. Otherwise put $Z=z^2\bmod p$. Test all squares $Z$ including zero. For each $s=u,v$, the residues $Z-s^2$ and $Z+s^2$ must respectively be compatible with $X,H$. For a residue $e$ and squarefree class $r$ this means

- if $p\mid r$, require $e=0$, since an integral representative then has positive odd valuation,
- otherwise require $er$ to be a square, allowing zero.

A prime where both classes are trivial is skipped. Failure at any prime eliminates the pair.

For example, $(104,153,185)$ gives $(m,n)=(13,4)$ and the pair $(68,117)$ has rank upper bound zero. The matrix sets are
$$
X\in\{1,2,13,17,26,34,221,442\},\qquad H\in\{1,2,221,442\}.
$$
After the $H=2$ and parity tests there are 16 pairs. The primes $5,13,23$ eliminate every pair except $(1,1)$, which would imply that 1 is congruent.

## 5. Reproduction

Save the Python appendix of [FourCurveSieve.md](FourCurveSieve.md) as `face_sieve.py` and this appendix as `diagonals.py` alongside it. Run `python diagonals.py` with Python 3.11 or newer. The 25 entries in `PRIOR` are the in-range exclusions of [ThreeSlopes.md](ThreeSlopes.md), [UnitDisks.md](UnitDisks.md) and [ShiftedQuotient.md](ShiftedQuotient.md). Eight of these lie outside both the initial 813 and the additional 285. The least hypotenuse still undecided by this union is 197 for $(28,195,197)$. A discarded branch never restricts the denominator or size of $c$.

```python
"""Square classes from the sum of two diagonals."""
from face_sieve import (faces, bounds, upper, matrix, cls, unit, primes,
                        dual, isqrt, gcd, lru_cache)
from math import prod
from collections import Counter


def sf(n):
    return prod(q for q in primes(n) if unit(n, q)[0] % 2)


def kernel(cols, rows):
    basis = {}
    for r in rows:
        while r:
            i = r.bit_length()-1
            if i not in basis:
                basis[i] = r
                break
            r ^= basis[i]
    vectors = [0]
    for i in range(len(cols)):
        if i in basis:
            vectors = [k | (((k & basis[i]).bit_count() % 2) << i)
                       for k in vectors]
        else:
            vectors += [k | (1 << i) for k in vectors]
    for k in vectors:
        yield tuple(prod(c[j] for i, c in enumerate(cols) if k >> i & 1)
                    for j in (0, 1))


def ordinary(i, j):
    return {x for x, y in kernel(*matrix(i, j)) if x > 0}


def negatives(a, b, d):
    return ordinary(a, b) & {sf(x*y) for x in ordinary(a, d)
                            for y in ordinary(b, d)}


def image(A, B):
    roots = (0, -A, -B)
    h = max(unit(i-j, 2)[0] for i in roots for j in roots if i != j)
    yield 0
    for k in (-2, -1):
        for u in (1, 3, 5, 7):
            v, w, z = (cls(u-(e << -k), 2) ^ (-k % 2) for e in roots)
            if v ^ w ^ z == 0:
                yield v + 8*w
    for r in roots:
        for k in range(h+5):
            for u in (1, 3, 5, 7):
                dif = [r+(u << k)-e for e in roots]
                if any(t % (2 << k) == 0 for t in dif):
                    continue
                v, w, z = (cls(t, 2) for t in dif)
                if v ^ w ^ z == 0:
                    yield v + 8*w


def positives(a, b):
    A, B = b*b-a*a, b*b
    left = [-1] + list(primes(A*B))
    right = [-1] + list(primes(A*(B-A)))
    cols = [(x, 1) for x in left] + [(1, y) for y in right]
    rows = [1 | (1 << len(left))]
    for p in sorted((set(left) | set(right) | {2}) - {-1}):
        bits = 3 if p == 2 else 2
        values = [cls(x, p) + (cls(y, p) << bits) for x, y in cols]
        if p == 2:
            tests = dual(image(A, B), 6)
        elif A % p == 0:
            tests = (5, 10)
        elif B % p == 0:
            tests = (4, 8 if p % 4 == 1 else 1)
        else:
            tests = (1, 2 if p % 4 == 1 else 4)
        for test in tests:
            rows.append(sum(((v & test).bit_count() % 2) << i
                            for i, v in enumerate(values)))
    return {sf(x*y) for x, y in kernel(cols, rows)}


def cross(a, b, d):
    m = isqrt((d+(a if a % 2 else b))//2)
    n = isqrt(d-m*m)
    if m*m+n*n != d or sorted((m*m-n*n, 2*m*n)) != [a, b]:
        raise ArithmeticError((a, b, d))
    pairs = [(m*(m-n), n*(m+n)), (m*(m+n), n*(m-n))]
    for i, j in pairs:
        if gcd(i, j) != 1 or i == j or isqrt(i*j)**2 == i*j:
            raise ArithmeticError((i, j))
    return any(upper(*sorted(t)) == 0 for t in pairs)


def obstruction(a, b, x, h):
    u, v = a+b, b-a
    for p in (3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47,
              53, 59, 61, 67, 71, 73, 79, 83, 89, 97):
        if cls(x, p) == cls(h, p) == 0:
            continue
        squares = {i*i % p for i in range(p)}
        def check(t, r):
            return t % p == 0 if r % p == 0 else (t*r) % p in squares
        if not any(all(check(z-s*s, x) and check(z+s*s, h)
                       for s in (u, v)) for z in squares):
            return p
    return None


@lru_cache(None)
def tunnell(n):
    if n > 10000:
        return True
    m, k = (n, 2) if n % 2 else (n//2, 4)
    squares = Counter(i*i for i in range(-isqrt(m), isqrt(m)+1))
    total = 0
    for z in range(-isqrt(m//8), isqrt(m//8)+1):
        for y2, weight in squares.items():
            total += (-1)**(z % 2)*weight*squares[m-k*y2-8*z*z]
    return total == 0


def remaining(a, b, d):
    if not cross(a, b, d):
        return None
    H = positives(a, b)
    return {(x, h) for x in negatives(a, b, d) for h in H
            if h != 2 and (h % 2 == 0 or x % 2 == 1)
            and not obstruction(a, b, x, h) and tunnell(sf(x*h))}


PRIOR = {
    (105, 208, 233), (48, 55, 73), (92, 525, 533), (33, 544, 545),
    (448, 975, 1073), (264, 1073, 1105), (1463, 2784, 3145),
    (1925, 2652, 3277), (1716, 4187, 4525), (3515, 3828, 5197),
    (2992, 7455, 8033), (11, 60, 61), (39, 80, 89), (95, 168, 193),
    (25, 312, 313), (204, 253, 325), (225, 272, 353), (407, 624, 745),
    (57, 1624, 1625), (671, 1800, 1921), (395, 3108, 3133),
    (3663, 4216, 5585), (1628, 5355, 5597), (111, 6160, 6161),
    (4921, 8160, 9529)
}


def run():
    counts = Counter()
    gaps = []
    for face in sorted(faces(10000), key=lambda t: t[-1]):
        if 0 in bounds(*face):
            counts['ordinary'] += 1
        elif remaining(*face) == set():
            counts['additional'] += 1
        elif face in PRIOR:
            counts['slopes only'] += 1
        else:
            gaps.append(face)
    print(counts, len(gaps), gaps[:5])
    print('below first gap', sum(1 for _ in faces(gaps[0][2]-1)))
    a, b, d = 104, 153, 185
    print((a, b, d), cross(a, b, d))
    for x in sorted(negatives(a, b, d)):
        for h in sorted(positives(a, b)):
            if h != 2 and (h % 2 == 0 or x % 2 == 1):
                print(x, h, obstruction(a, b, x, h), tunnell(sf(x*h)))


if __name__ == '__main__':
    run()
```
