# A connected-component bound for tensor rank over domains

**Theorem.** Let $D$ be a commutative integral domain. For each of finitely many three-tensors $T_i$ assume that its $r_i$ third slices are independent over the fraction field. Write $R$ for tensor rank over $D$, $N=\sum_i r_i$, and $b=\#\{i:R(T_i)>r_i\}$. Then
$$
R\left(\bigoplus_i T_i\right)\ \ge\ N+
\begin{cases}
\lceil 2b/3\rceil & D\text{ a unique factorization domain},\\
\lceil b/2\rceil & D\text{ arbitrary}.
\end{cases}
$$
In particular, over a unique factorization domain, two summands each one above their flattening bound have additive rank, even with any number of further summands attaining their bounds. Independent slices suffice throughout, including when all the obstructions vanish over the fraction field.

The proof gives a stronger structural statement. In an optimal list with as few mixed terms as possible, the only components which can save one unit relative to their number of involved diagonal labels have size at least three over a unique factorization domain. A component with $t$ labels saves at most one, however large $t$ is.

## Mixed terms and scalar compression

A decomposition of length $L$ is equivalent to a list of $L$ simple matrices whose $D$-span contains all slices. The third factors record the coefficients. In a shortest such list minimize the number of **mixed** matrices, meaning those with a nonzero off-diagonal block. Every other term is **pure**, supported in one diagonal block, since the support of a nonzero outer product is rectangular. Use the same block labels on both sides.

Set $K=\operatorname{Frac}(D)$. Compress each row block to one coordinate by an independent generic linear functional, and likewise each column block. Work over the rational function field $F$ in all these indeterminates over $K$. Write $\bar M$ for the compressed matrix. An original block is nonzero exactly when its compressed entry is nonzero, by independence of the bilinear monomials. Compression preserves outer products. Denote off-diagonal projection by $\pi$ in either format.

Consider the list consisting of all compressed mixed matrices and **all** scalar diagonal units $E_{ii}$. Split this list into connected components, so their spans sum directly and no component admits a further such partition. Existence follows by repeated splitting. For a component $C$ let $t_C$ count its diagonal units and let $s_C$ be the dimension of the span of its off-diagonal projections. Two facts follow from the direct sum.

1. The diagonal part of the span of $C$ is exactly the span of its own diagonal units, since every diagonal matrix already has an expansion in the full list of units. Thus $\dim\langle C\rangle=s_C+t_C$.
2. The projected component spans also sum directly. If a sum of component vectors is diagonal, expand it in diagonal units and use uniqueness of its component parts.

Call a component active if it contains a mixed term. An inactive component is just a single diagonal unit. The projected dimension $s_C$ of an active component is at least one. By [Lovitz and Petrov, *A generalization of Kruskal’s theorem on tensor decomposition*, Theorem 4](https://doi.org/10.1017/fms.2023.20), a connected list of nonzero simple matrices with left and right factor dimensions $p,q$ has span dimension at least $p+q-1$. This also holds for a singleton. Here both factor spans contain the $t_C$ indicated coordinate directions. Consequently
$$
s_C\ge t_C-1.
$$
If equality holds, both factor spans are precisely those coordinate spaces. In particular **every original mixed term of this component is supported entirely on those labels**, by the generic compression test.

Put $t=\sum_{C\text{ active}}t_C$. Let $s$ be the dimension over $K$ of the original mixed off-diagonal span. We have $s\ge\sum_C s_C$, by extension of scalars followed by compression. Already this gives $s\ge t/2$.

## Why a two-label saving disappears over a unique factorization domain

Suppose an active component has $t_C=2$ and $s_C=1$. Denote the labels by $i,j$. Its original terms lie in those two blocks on both sides. We claim their **original** off-diagonal span has dimension at least two when $D$ is a unique factorization domain.

Otherwise the original projections are nonzero multiples of one common vector over $K$. In every slice expression the contributions of this component alone have zero off-diagonal projection after compression, by fact 2. They then have zero off-diagonal projection before compression as well, since the coefficients of the expression lie in $D$ and the functionals are generic.

If just one of the two off-diagonal blocks occurs, each outer product has at most one nonzero diagonal block. Replace it by that block alone, discarding zeros. This preserves all slice expressions because the off-diagonal contributions of the component cancel. It contradicts the choice of the list.

If both off-diagonal blocks occur, write each term in the component as $(x_i,x_j)(y_i,y_j)^t$. Proportionality of the nonzero $x_i y_j^t$ fixes the lines of $x_i,y_j$ over $K$, and likewise for $x_j,y_i$. Hence all diagonal contributions are contained in two fixed simple lines, one per block. Each line has an integral simple generator spanning every integral point on it over $D$. Indeed divide each of its two integral vector factors by the gcd of its entries. No irreducible divides all products of the resulting entries. A scalar in lowest terms taking this product to an integral matrix therefore has unit denominator. At least two mixed terms occur in the component, since one nonzero projection alone cannot participate in a relation connecting it to a diagonal unit. Replace the whole component by at most two pure generators. This again contradicts minimality, proving the claim.

For different such components the two-label supports are disjoint. Their original off-diagonal spans thus sum directly. In each span compression loses at least one dimension, and the losses add by taking the direct sum of the corresponding kernels over $F$. If there are $u$ such components,
$$
s\ge \sum_C s_C+u.
$$
For active components of size $t_C\ge3$ the estimate $t_C-1\ge2t_C/3$ suffices. For $t_C=2$ the added dimension or an existing second dimension pays in full. For $t_C\le1$ use $s_C\ge1$. Thus $s\ge 2t/3$ over a unique factorization domain. More precisely $s\ge t-v$, where $v$ counts active components with $t_C\ge3$ and $s_C=t_C-1$.

## Returning to the coefficient ring

Let $J$ consist of the $t$ labels whose diagonal units lie in active components. In any slice expression the mixed terms sum to a block diagonal matrix. After compression this diagonal belongs to the sum of active spans. Fact 1 makes it zero outside $J$. Since the expression has coefficients in $D$, the original mixed sum vanishes there too. Thus on each block outside $J$ the pure terms alone span that tensor's slices over $D$. There must be at least
$$
\sum_{i\notin J}r_i+\max(0,b-t)
$$
such terms. The remaining terms project onto a space of dimension $s$ off the diagonal, and their span over $K$ contains the independent slices on $J$ after restricting to those diagonal blocks and all off-diagonal blocks. Hence at least $s+\sum_{i\in J}r_i$ remain. This yields
$$
L-N\ge s+\max(0,b-t),
$$
which proves both bounds and the component refinement. $\square$

## Consequences for tensor pencils

Use [*Undecidable integral tensor rank with one variable entry*, Theorem 1.1 and §8](https://hexagonmath.org/pdf/2612.02756v1), [Hexagon 2612.02756v1](https://hexagonmath.org/2612.02756v1), contributed by David Ganz. Its pencil $G(e)$ with $r$ split slices has grouped product rank $r^h$ on $h$ successful factors and $r^h+1$ if any factor fails. The success set is c.e.-complete. Pad it by $t\ge1$ scalar units as in [*Exponential integral rank gaps from an isolated unit*](../GraphProfilesAndArithmeticGaps/Power.md). If $f$ of $a$ inputs fail and $B=(t+1)^a-t^f(t+1)^{a-f}$, the sharpened estimate is
$$
\lceil 2B/3\rceil\le
R_{\mathbb Z}\left(\bigotimes_{j=1}^{a}(G(e_j)\oplus I_t)\right)-(r+t)^a
\le B.
$$
Indeed $B$ counts the direct summands selecting an original factor at some failing slot. Each costs exactly one extra term separately. This also gives an exact answer when $B\le2$. For instance the product of two singly padded inputs with exactly one failure has rank $(r+1)^2+2$.

In the programmable two-test pencil of [*Tensor optimality under arbitrary products over subrings of the rationals*](../UniversalRank/Tensors.md), the isolated unit already occurs. On a failed rank test, the first-pivot argument detailed in [the preceding paper](../GraphProfilesAndArithmeticGaps/Power.md) gives $2^a-1$ failing blocks. All the coefficient rings there are localizations of the integers and hence unique factorization domains. Thus the excess is at least $\lceil2(2^a-1)/3\rceil$, with the independent subrank test unchanged.

The structural theorem uses the cited splitting theorem alone. The pencil applications additionally use the indicated written constructions. The general additivity conjecture fails by [Shitov’s counterexamples](https://archive.intlpress.com/site/pub/files/_fulltext/journals/acta/2019/0222/0002/ACTA-2019-0222-0002-a003.pdf). No claim of optimal constants or priority is made here.
