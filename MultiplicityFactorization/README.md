# High multiplicity forces separated factors

Let $P$ be a nonzero polynomial in $n$ variables over an algebraically closed field, of degree at most $b\ge1$ in each variable separately. Let $Z$ be an irreducible closed set of codimension $c\ge1$. Write $m$ for the generic order of vanishing of $P$ along $Z$, measured by the least total degree in the expansion about a general point. All statements work in arbitrary characteristic.

**Theorem.** One has $m\le bc$. More precisely, choose **any** $n-c$ coordinate functions algebraically independent on $Z$, denoted $y$, and write the other coordinates $z_1,\ldots,z_c$. If $m>b(c-1)$, then
$$
 \prod_{i=1}^c Q_i(y,z_i)^{\,m-b(c-1)}\ \mid\ P ,
$$
where $Q_i$ is the primitive irreducible relation of $z_i$ over the free coordinates. In particular:

- If $P$ is irreducible and $c\ge2$, then $m\le b(c-1)$, sharply.
- At $m=bc$ one has $P=H(y)\prod_i Q_i^b$, where the $Q_i$ are multiaffine and all factors shown, including $H$, use pairwise disjoint variable sets. The variety $Z$ is precisely the product cut out by the $Q_i$, with the unused coordinates free.
- Already when $m>bc-b/2$ the relations $Q_i$ are multiaffine and use pairwise disjoint variable sets, giving the same product description of $Z$.

This supplies an algebraic complement to [kernel covering for affine rank loci](../PencilKernelCover/README.md). It applies also to nonsymmetric determinants and yields a sharp extra codimension for connected diagonal completions.

## 1. Proof

Let $K$ denote the ground field and take the generic point $(y,\alpha)$ in the function field of $Z$. The polynomial $P(y,z)$ over $K(y)$ is nonzero. Translating $z_i$ by $\alpha_i$ does not increase any individual degree. Every monomial in $P(y,\alpha+w)$ has total degree at least $m$ since only some of the variables were varied. Hence $m\le bc$. If the individual degree caps in the dependent variables are $b_j$, the exponent of $w_i$ in every monomial is at least
$$ m-\sum_{j\ne i} b_j. $$
In particular when $h=m-b(c-1)>0$, the translated polynomial is divisible by every $w_i^h$.

To descend the **full exponent** even for inseparable coordinate projections, use the following stronger observation. For any subset $J$ of coordinates, expand
$$ P=\sum_\beta P_\beta(x_J)x_{\bar J}^{\beta}. $$
Every nonzero coefficient has order at least $m-D$ along the closure of the projection of $Z$ onto $J$, where $D$ is the total degree in the omitted variables. In fact at a generic point translate all coordinates. Each coefficient of the omitted displacement variables vanishes to order at least $m-D$ in the retained displacement variables. Undoing translation in only the omitted variables takes constant linear combinations over the function field, preserving this lower bound. The resulting coefficients are exactly the translated $P_\beta$. Vanishing of each required expansion coefficient descends to the projected variety by density.

Apply this to $J=(y,z_i)$. The projection closure has dimension $n-c$ by independence and is the irreducible hypersurface $Q_i=0$. Thus every coefficient vanishes to order at least $h$ there. A polynomial of order at least $h$ on an irreducible hypersurface is divisible by its defining polynomial to that power. Indeed at least one first derivative of $Q_i$ is nonzero since the field is perfect and $Q_i$ irreducible. It cannot vanish identically on the hypersurface by its smaller degree. At the generic point $Q_i$ therefore has order one and the factor coprime to it has order zero. This argument permits the nonzero derivative to be in a free coordinate. The $Q_i$ are pairwise nonassociate since each depends on its own $z_i$ and none of the other dependent variables. This proves the divisibility.

If $2h>b$, no $Q_i$ can have any individual degree at least two and no two of them can share a variable. The common zero set is a product of irreducible hypersurfaces on disjoint variables, times affine space, so is irreducible of codimension $c$ over the algebraically closed field. It contains $Z$ and is therefore equal to $Z$. At $h=b$ even the remaining factor can involve none of the variables of any $Q_i$. Conversely such a product has generic order $bc$ there. This proves the theorem. $\square$

The irreducible bound is attained for every $c\ge2,b\ge1$ by
$$
 P=\sum_{i=1}^c y_i\prod_{j\ne i} z_j^b,\qquad Z=\{z_1=\cdots=z_c=0\}.
$$
This polynomial is primitive and linear as a polynomial in the $y$ variables over $K[z]$, with relatively prime coefficients. Its order is $b(c-1)$. The strict threshold for disjoint variable sets also matters. For even $b$ take $c=2$, $Z=\{z_1=y,\ z_2=y\}$ and
$$ P=(z_1-y)^{b/2}(z_2-y)^{b/2}(z_1-z_2)^{b/2}. $$
The order is $2b-b/2$ and the two relations share $y$.

## 2. Matrix pencils

Suppose $M(x)=A+\sum_i x_i B_i$ has generic rank $N$, with $\operatorname{rank} B_i\le b$. Every nonzero $N$-minor has individual degrees at most $b$ by multilinearity and alternating cancellation of dependent columns. Where rank is at most $N-q$, each such minor has order at least $q$: any lower-degree term retains more than $N-q$ columns of the constant matrix.

Thus every irreducible component of this locus has codimension at least $\lceil q/b\rceil$. For a component of codimension $c$ with $q>b(c-1)$, **all** maximal minors share the separated factors above, each to exponent at least $q-b(c-1)$. One may use individual direction bounds instead, subtracting the total degree of the omitted coordinates as in the projection argument. In particular an irreducible nonzero determinant forces codimension at least $1+\lceil q/b\rceil$ for $q>b$. These statements require no positivity or symmetry.

## 3. Connected diagonal completions

Fix the off-diagonal entries of a symmetric $n$-by-$n$ matrix over $K$, and vary the diagonal $x$. Let $g$ be the number of connected components of the graph of nonzero off-diagonal entries, counting isolated vertices.

**Corollary.** For $1\le q\le n$ the set of completions of nullity at least $q$ has dimension at most $n-q$. It has that dimension precisely when $q\le g$. In particular for a connected graph and $q\ge2$ the upper bound improves to $n-q-1$. The same characterization of equality holds for real positive semidefinite completions.

*Proof.* The determinant is multiaffine and contains $\prod_i x_i$ with coefficient one. Its irreducible factors are exactly the determinants of the connected components. To see this, any factorization must use disjoint variable sets by individual degrees. The coefficient missing just $x_i$ from the full monomial is zero. Across a factor partition the coefficient missing $x_i,x_j$ would therefore be zero too, whereas it is the negative square of the prescribed $ij$ entry. Thus no edge crosses a partition. The component factorization follows.

If dimension $n-q$ is attained, the multiplicity theorem forces at least $q$ distinct irreducible factors. Conversely choose $q$ components and make each singular with one diagonal variable solved by a Schur complement, leaving all other variables free on a nonempty open set. This gives dimension $n-q$. In the real positive semidefinite case take all unsolved principal submatrices positive definite by sufficiently large diagonals. The same Schur complements give the desired dimension, while the complex algebraic bound applies to real dimension as well. $\square$

For connected graphs the improved bound is sharp for every $2\le q<n$. Prescribe all off-diagonal entries one. Starting with the all-ones matrix, keep $q+1$ diagonal entries equal to one and increase the others independently by positive amounts. The resulting real positive semidefinite family has rank $n-q$ and dimension $n-q-1$.
