# Three isogenous curves improve the fixed-face descent sieve

**Theorem.** The seven binary matrices below exclude every rational third edge for **969 of the 1,593** reduced Pythagorean faces of hypotenuse at most 10,000. Combined with [the diagonal-class and slope calculations](DiagonalClasses.md), the union excludes **1,204**, including all 72 reduced faces of hypotenuse below 457. These are scale-independent exclusions. There are 389 undecided faces in this range and the unrestricted perfect cuboid problem remains open.

The gain comes from testing rank on isogenous curves. An upper bound from two-descent can change under an isogeny even though the ranks agree.

## The maps

Use $E_{i,j}\colon y^2=x(x+i^2)(x+j^2)$ with $0<i<j$ coprime. For $a^2+b^2=d^2$ with $a<b$ and $\gcd(a,b)=1$, check that $ab,ad,bd$ are nonsquares. By [the four-curve argument](FourCurveSieve.md), a completion would give a point of infinite order on each of the curves for

$$
(a,b),\quad(a,d),\quad(b,d),\quad(a^2,b^2).
$$

Write $f=m^2-n^2$ for the odd leg and $g=2mn$ for the even leg, with $d=m^2+n^2$. We claim the same conclusion for

$$
(n^2,m^2),\qquad ((m-n)^2,(m+n)^2),\qquad (2ab,d^2).
$$

All three pairs have strictly increasing coprime entries by the primitive parametrization. In the last case use $d$ odd and $d^2-2ab=(b-a)^2$.

For nonzero distinct $\alpha,\beta$ take

$$
Y^2=X(X+\alpha)(X+\beta),\qquad L=\alpha+\beta,\quad K=\alpha\beta.
$$

The map
$$
U=Y^2/X^2,\qquad V=Y(1-K/X^2)
$$
lands on
$$
V^2=U(U^2-2LU+(\alpha-\beta)^2),
$$
since $U-L=X+K/X$. It is nonconstant, and $U$ has poles precisely at infinity and $(0,0)$. The map extends between smooth projective curves and sends infinity to infinity. It is therefore a group homomorphism with finite kernel, by the standard isogeny theorem ([Sutherland, lecture 4](https://ocw.mit.edu/courses/18-783-elliptic-curves-fall-2025/mit18_783_f25_lec04.pdf#page=5)). It sends a point of infinite order to another such point.

For either leg $i$ with complementary leg $j$, start with $E_{i,d}$ and put $X=x+d^2$, giving $\alpha=-d^2,\ \beta=-j^2$. The target factors are
$$
U,\qquad U+(d-j)^2,\qquad U+(d+j)^2.
$$
Taking $j=f$ gives $d\pm f=2m^2,2n^2$ in decreasing order. Scaling $(U,V)$ to $(U/4,V/8)$ gives the first pair. Taking $j=g$ gives the second pair directly.

For the last pair start with $E_{a^2,b^2}$, so $\alpha=a^4,\ \beta=b^4$. The target factors are
$$
U,\qquad U-(a^2-b^2)^2,\qquad U-d^4.
$$
With $x'=U-d^4$ this becomes $E_{2ab,d^2}$. This proves the claim.

## Exclusions

Apply the same binary matrix of [FourCurveSieve.md](FourCurveSieve.md) to all seven pairs. Any nullity of two proves rank zero and suffices to exclude the face. In order, after the first four have already excluded 813 faces, the three new pairs give 140, 15 and 1 additional exclusions. In particular

| Face | Original rank bounds | Further rank bounds |
|---|---|---|
| $(28,195,197)$ | $(1,1,2,1)$ | $(1,0,3)$ |
| $(657,2624,2705)$ | $(2,1,2,2)$ | $(2,1,0)$ |

The three extra tests cover 98 faces outside the entire previous union of 1,106. The least remaining hypotenuse is 457, with $(168,425,457)$ still undecided.

This is a paper proof with reproducible finite calculations. No novelty or numerical search record is claimed. Save the Python appendices of [FourCurveSieve.md](FourCurveSieve.md) and [DiagonalClasses.md](DiagonalClasses.md) as `face_sieve.py` and `diagonals.py` alongside this appendix as `isogenous.py`. Run `python isogenous.py` with Python 3.11 or newer. The references in the code to previous exclusions serve only to compute the union.

```python
"""Three additional descent matrices after degree-two maps."""
from collections import Counter
from face_sieve import bounds, faces, isqrt, upper
from diagonals import PRIOR, remaining


def additional(a, b, d):
    f = a if a % 2 else b
    m, n = isqrt((d+f)//2), isqrt((d-f)//2)
    if sorted((m*m-n*n, 2*m*n, m*m+n*n)) != [a, b, d]:
        raise ArithmeticError((a, b, d))
    pairs = [(n*n, m*m), ((m-n)**2, (m+n)**2), (2*a*b, d*d)]
    return tuple(upper(*pair) for pair in pairs)


def run():
    counts = Counter()
    gaps = []
    for face in sorted(faces(10000), key=lambda t: t[-1]):
        if 0 in bounds(*face):
            counts['first four'] += 1
            continue
        rs = additional(*face)
        if 0 in rs:
            counts[rs.index(0)+1] += 1
        if face in PRIOR or remaining(*face) == set():
            counts['previous'] += 1
        elif 0 in rs:
            counts['new in union'] += 1
        else:
            gaps.append(face)
    print(counts)
    print(len(gaps), gaps[:3])
    print('below first gap', sum(1 for _ in faces(gaps[0][2]-1)))
    for face in [(28, 195, 197), (657, 2624, 2705)]:
        print(face, bounds(*face), additional(*face))


if __name__ == '__main__':
    run()
```
