# The six-row permanent has Segre border rank 32

Let $V=K^6$, and identify the row permanent with the tensor

$$
P_6=\sum_{\sigma\in S_6}e_{\sigma(1)}\otimes\cdots\otimes e_{\sigma(6)}\in V^{\otimes 6}.
$$

**Theorem.** The geometric Segre border rank of $P_6$ is 32 in characteristic zero and in characteristic two. The same equality holds outside a finite set of odd positive characteristics. Geometric border rank means the least $r$ such that the tensor belongs, over an algebraic closure, to the Zariski closure of the sums of $r$ products of six vectors. The six factors in each product are independent choices.

Han, Ju and Kim developed recursive Koszul flattenings for the row tensors. Han computed the border Waring rank of the corresponding squarefree monomial. Liu proved the geometric Segre result for five rows using a proper incidence construction and a characteristic-two fixed point. Here three marked summands play different roles. An endomorphism kills two of them. The third gives two matrix rank tests, depending on whether its normalized coefficient has a pole. [Han, Ju and Kim](https://arxiv.org/abs/2503.12032) · [Han](https://arxiv.org/abs/2609.09141) · [Liu](https://hexagonmath.org/2611.01116v1)

## The exterior map

For an endomorphism $D$ of $V$, group the first two slots by $a\otimes b\mapsto a\wedge Db$, leaving four single slots. Apply exterior multiplication in the five resulting groups to obtain a matrix $M_D(T)$. Its source exterior degrees are $(2,0,1,4,5)$ and its target degrees are $(4,1,2,5,6)$. The source and target both have dimension 8100. Write $M(q)$ for exterior multiplication by an already grouped tensor $q$.

For a product of a nonzero decomposable two-vector and four nonzero vectors, the matrix has rank

$$
c=\binom{4}{2}\binom{5}{0}\binom{5}{1}\binom{5}{4}\binom{5}{5}=150.
$$

Indeed, in a basis beginning with the vectors being wedged, the disjoint source basis subsets map to distinct basis subsets in the target. All the other source basis subsets map to zero. This calculation is valid over every field.

Work for the following finite calculation over $k=\overline{\mathbb F}_2$. Write $z^3+z+1=0$ in its eight-element subfield, and choose

$$
D_0e_1=0,\quad D_0e_2=e_1,\quad
(D_0e_3,D_0e_4,D_0e_5,D_0e_6)
=(e_3,z e_4,(z+1)e_5,z^2e_6).
$$

Put $F=M_{D_0}(P_6)$ and $q_j=(e_1\wedge e_j)\otimes e_1^{\otimes4}$. The ranks needed below are

| Matrix over the eight-element field | Rank |
|---|---:|
| $F$ | 4278 |
| $\ker M(q_j)\xrightarrow{F}\operatorname{coker}M(q_j)$, for each $j=2,3,4,5,6$ | 4078 |

The second matrix restricts the source and quotients the target simultaneously. The exact elimination in the appendix gives each of the five values. Matrix ranks persist on extending the field.

## Three marked summands and a valuation ring

Construct an integral projective incidence space as follows. The ordered space of 31 Segre points parametrizes 31 tautological tensor lines. Projectivize their direct sum to record a tuple of vectors on those lines up to common scale. On the dense open where the sum is nonzero and the second-slot lines $b_1,b_2$ of the first two summands are independent, record the projective sum and the plane $U=\langle b_1,b_2\rangle$. Take the reduced closure of this graph over $\mathbb Z$, including the original projective parameters, in the product with projective tensor space and the Grassmannian. Call it $X$. This is an integral scheme, projective over tensor space. The common $\mathrm{GL}_6$ action preserves the graph and its closure. The generic point carries an actual ordered decomposition.

The closed image of $X$ contains the geometric length-31 secant in every fibre. To see this, the incidence map on the dense open is defined over $\mathbb Z$, and that open stays dense in the irreducible space of decomposition parameters over each field. Its graph there maps into $X$. Closedness gives the claimed inclusion. Consequently a characteristic-zero decomposition or border decomposition would put the generic point of the integral section $[P_6]$ in the image. Specializing this section would put its characteristic-two point in the image as well.

Suppose the geometric fibre of $X$ over $[P_6]\bmod 2$ is nonempty. In characteristic two the permanent tensor equals the alternating determinant tensor, so the common upper triangular Borel subgroup fixes its projective class. By the Borel fixed-point theorem there is a fixed point in the projective fibre. Every marked row line there equals $k e_1$, the unique fixed line in $V$, and $U$ specializes to $\langle e_1,e_2\rangle$, the unique fixed two-plane.

There is a valuation ring $R$ with fraction field $L$ whose generic point carries the actual decomposition on the graph and whose closed point gives this fixed configuration, allowing field extensions. For instance, take a valuation ring of the function field of $X$ dominating the local ring at the image of the chosen geometric point. One may extend the valuation to an algebraic closure of the function field, so the residue field contains the required finite-field constants. All fixed row and flag coordinates above are defined over $\mathbb F_2$. Choosing a projective unit coordinate gives an integral representative $T_R$ of the sum reducing to $P_6$. No same-characteristic smoothing of the special point is required. [Stacks Project, Lemma 26.20.4](https://stacks.math.columbia.edu/tag/01J8)

Over $R$, choose a source basis adapted to $b_1\subset U$ and a target basis adapted to the first-slot line $a_2$ of the second summand, both reducing to the displayed standard basis. These lifts exist because the flagged spaces are direct summands and a basis lifting a residue basis has unit determinant. In the two bases lift the displayed columns of $D_0$, keeping the first column zero and the second equal to the first target basis vector. This gives an $R$-linear $D$ with

$$
Db_1=0,\qquad D(U)\subseteq a_2,\qquad \overline D=D_0 .
$$

The first two generic summands vanish after grouping, the first because $Db_1=0$ and the second because $a_2\wedge Db_2=0$. Write $F_R=M_D(T_R)$, so $\overline{F_R}=F$. If the third grouped summand also vanishes generically, only 28 remain, giving $\operatorname{rank}F\le 28c=4200$, contrary to 4278.

Otherwise normalize its grouped two-vector and four single vectors to primitive integral representatives. Their product $q_R$ has a nonzero reduction. The grouped plane over $L$ contains the first-slot line of the third summand. Closed flag incidence preserves this containment on reduction, and all four remaining row lines reduce to $ke_1$. Consequently its reduced grouped tensor has the form $q=(e_1\wedge u)\otimes e_1^{\otimes4}$ up to a nonzero scalar, with $u\notin ke_1$. For some $\lambda\in L$, the remaining 28 terms give

$$
\operatorname{rank}_L\bigl(F_R-\lambda M(q_R)\bigr)\le 28c=4200. \tag{1}
$$

## The two possible coefficients

If $\lambda\in R$, reduction gives $\operatorname{rank}(F-\bar\lambda M(q))\le4200$. The determinant-one torus element $g(s)=\operatorname{diag}(s^2,s^2,s^{-1},s^{-1},s^{-1},s^{-1})$ commutes with $D_0$ and fixes $P_6$. Under the induced source and target changes of basis, $F$ is fixed. The components of $g(s)q$ have weights 12 and 9, so they all tend to zero. Closedness of the rank bound would give $\operatorname{rank}F\le4200$, contradicting 4278.

If $\lambda\notin R$, then $\lambda^{-1}$ lies in the maximal ideal. The matrix $M(q_R)$ has rank $c$ both generically and on reduction. A unit $c\times c$ minor therefore puts it into the block form $\operatorname{diag}(I_c,0)$ by invertible integral source and target operations. In these bases write $F_R=\left(\begin{smallmatrix}A&B\\ C&H\end{smallmatrix}\right)$. The inverse of $A-\lambda I_c$ has entries in the maximal ideal, since $I_c-\lambda^{-1}A$ reduces to the identity. Block elimination in (1) gives

$$
\operatorname{rank}_L\bigl(H-C(A-\lambda I_c)^{-1}B\bigr)\le 4200-c=4050.
$$

The displayed matrix is integral and reduces to $\bar H$. Intrinsically $\bar H$ is the map from $\ker M(q)$ into $\operatorname{coker}M(q)$ induced by $F$.

It remains to check the compression for a general plane $\langle e_1,u\rangle$. The diagonal torus with the first two entries equal commutes with $D_0$, and preserves $P_6$ up to scalar. Its action on $V/ke_1$ has five distinct characters. Choose a one-parameter subgroup separating them. The limit of the line of $u\bmod e_1$ is one of the five coordinate lines. Over this orbit and its limit the simple map has constant rank $c$, so its kernels and cokernels form vector bundles. Rank at most 4050 is a closed determinantal condition on the induced map of these bundles. It would therefore hold at some $q_j$, contrary to the value 4078 for every $j$.

Both cases contradict the existence of the fixed point. The geometric characteristic-two fibre over the section is empty. Its inverse image in $\operatorname{Spec}\mathbb Z$ under the closed-image condition thus omits the generic point and is a finite set of odd primes. In particular the six-slot border rank is at least 32 in characteristics zero and two.

## Upper bound

In row coordinates $x_{ij}$, take the following 32 products over the rational function field:

$$
t^{-5}\sum_{S\subseteq\{1,2,3,4,5\}}(-1)^{5-|S|}
\prod_{i=1}^{6}\Bigl(x_{i6}+t\sum_{j\in S}x_{ij}\Bigr).
$$

Inclusion–exclusion cancels every monomial missing any of the first five labels, in every characteristic. Every surviving monomial has degree at least five in $t$ before division. At degree five each of the first five labels occurs exactly once and the remaining row uses label six. The specialization is exactly $P_6$, proving the upper bound.

## Exact rank computation

The following standalone Python 3 code sums the 720 permutations directly. The eight-element field uses the polynomial basis $1,z,z^2$. For a marked product, source basis subsets disjoint in every factor map bijectively to its image basis. Removing those columns restricts $F$ to the marked kernel. Removing the rows spanning the marked image gives the cokernel quotient. The same elimination computes the uncompressed rank when both sets of removals are empty.

~~~python
"""Exact two-sided exterior ranks for the six-slot permanent in characteristic two.

Run with Python 3. No dependencies. Binary masks represent exterior basis
subsets; field elements use the polynomial basis for F_2[z]/(z^3 + z + 1).
"""
from collections import defaultdict
from itertools import permutations, product


def multiply(a, b):
    result = 0
    while b:
        if b & 1:
            result ^= a
        b >>= 1
        a <<= 1
        if a & 8:
            a ^= 11
    return result


MUL = tuple(tuple(multiply(a, b) for b in range(8)) for a in range(8))
INV = (0,) + tuple(row.index(1) for row in MUL[1:])
DIM = 6
SOURCE = (2, 0, 1, 4, 5)
TARGET = (4, 1, 2, 5, 6)
SUBSETS = [[m for m in range(1 << DIM) if m.bit_count() == d]
           for d in range(DIM + 1)]


def matrix():
    # D e_i = scalar * e_dest, in zero-based coordinates.
    destinations = (0, 0, 2, 3, 4, 5)
    scalars = (0, 1, 1, 2, 3, 4)
    rows = list(product(*(SUBSETS[d] for d in TARGET)))
    columns = list(product(*(SUBSETS[d] for d in SOURCE)))
    ri = {m: i for i, m in enumerate(rows)}
    ci = {m: i for i, m in enumerate(columns)}
    mat = [defaultdict(int) for _ in columns]
    for a, b, c, d, e, f in permutations(range(DIM)):
        scalar = scalars[b]
        if not scalar or a == destinations[b]:
            continue
        added = ((1 << a) | (1 << destinations[b]), 1 << c, 1 << d, 1 << e, 1 << f)
        domains = [[s for s in SUBSETS[h] if not (s & w)] for h, w in zip(SOURCE, added)]
        for source in product(*domains):
            target = tuple(s | w for s, w in zip(source, added))
            mat[ci[source]][ri[target]] ^= scalar
    return columns, rows, mat


def rank(columns, rows, mat, mask=None):
    # Source vectors disjoint from every mask map bijectively to the
    # coordinate image of the marked product. Remove these to restrict
    # the domain to its kernel. Remove image rows to quotient the range.
    deleted_rows = ({i for i, y in enumerate(rows)
                     if all((s & w) == w for s, w in zip(y, mask))}
                    if mask else set())
    deleted_columns = ({i for i, x in enumerate(columns)
                        if all((s & w) == 0 for s, w in zip(x, mask))}
                       if mask else set())
    if mask:
        assert len(deleted_rows) == len(deleted_columns) == 150
    pivots = {}
    for i, col in enumerate(mat):
        if i in deleted_columns:
            continue
        v = {j: a for j, a in col.items() if a and j not in deleted_rows}
        while v:
            j = min(v)
            a = v[j]
            if j not in pivots:
                mul = MUL[INV[a]]
                pivots[j] = tuple((h, mul[b]) for h, b in v.items())
                break
            mul = MUL[a]
            for h, b in pivots[j]:
                new = v.get(h, 0) ^ mul[b]
                if new:
                    v[h] = new
                else:
                    del v[h]
    return len(pivots)


def main():
    cols, rows, mat = matrix()
    assert len(cols) == len(rows) == 8100
    raw = rank(cols, rows, mat)
    compressed = [rank(cols, rows, mat, ((1 << j) | 1, 1, 1, 1, 1))
                  for j in range(1, DIM)]
    print("raw matrix rank", raw)
    print("five simultaneous kernel-to-cokernel ranks", compressed)
    assert raw == 4278 and compressed == [4078] * 5


if __name__ == "__main__":
    main()
~~~
