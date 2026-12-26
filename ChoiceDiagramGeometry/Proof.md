# Free involutions and the minimum row width of planar vector discrepancy

For a finite or countable real matrix $M$ with finite rows, write

$$
D_M(u)=\sup_i\left|\sum_j M_{ij}u_j\right|,\qquad u_j\in S^1\subset\mathbb C.
$$

We consider the space of minimizing configurations modulo simultaneous rotations, with its remaining reflection action. Equivalently, fix one column vector at $1$ and let reflection act by complex conjugation on the whole configuration. Use the product topology. Row width is the supremum of the numbers of nonzero entries per row.

For a nonempty compact metrizable space $X$ with a fixed-point-free involution $\tau$, write $\operatorname{ind} X$ for the least $n$ admitting a continuous equivariant map to the antipodal sphere $S^n$. This integer is finite. Indeed continuous odd functions separate each point from its mate by antisymmetrization. Compactness gives finitely many such functions with no common zero, and one normalizes their vector.

**Theorem 1.** If $\operatorname{ind} X=n$, then $X$, with its involution, occurs equivariantly homeomorphically as the planar minimum space modulo rotations of a nonnegative rational matrix with Euclidean unit columns. All rows have width at most six except for one of width $n+2$. The column supports are bounded by an absolute constant, and the minimum is an absolute positive rational. The matrix can be finite if $X$ is a finite simplicial complex with a free simplicial involution.

**Theorem 2.** Suppose in addition that $X$ is connected and every continuous map $X\to S^1$ has a continuous real argument. Then every matrix realizing $X$ has a row of width at least $n+2$, even allowing arbitrary real entries. There is no restriction on column supports in this lower bound.

Thus for $n\ge4$ under the hypotheses of Theorem 2 the minimum possible width is **exactly $n+2$**. For example this holds with finite matrices for every antipodal sphere $S^n$ in that range, by the Borsuk–Ulam theorem and simple connectivity. For these examples the quotient by the full orthogonal group is real projective space and the two choices over each point form the antipodal double cover. More generally Theorem 1 realizes every double cover of compact metrizable spaces as the map from the rotation quotient to the orthogonal quotient.

For comparison, [Csorba](https://arxiv.org/abs/math/0406118) studies realization of free involutions up to equivariant homotopy by box complexes. See also [King](https://arxiv.org/abs/math/9807023) on planar linkage spaces and [Chewi, Gerber, Rigollet and Turner](https://arxiv.org/abs/2109.08280) on rank-constrained vector discrepancy. A difficulty here is to perform arithmetic without introducing a distinguished orientation. A continuous choice of a perpendicular to the fixed first vector, compatible with conjugation, would already force index zero.

## 1. The width obstruction

View the column vectors as continuous functions $u_j$ on $X$ with $u_j(\tau x)=\overline{u_j(x)}$. Choose real arguments $\theta_j$. The sum $\theta_j(x)+\theta_j(\tau x)$ is a constant $2\pi k_j$ by connectedness. Hence

$$
u_j(x)=\sigma_j e^{i b_j(x)},\qquad
\sigma_j=(-1)^{k_j},\qquad b_j=\theta_j-\pi k_j
$$

with $b_j$ odd. If a row has $s$ terms with $2\le s\le n+1$, all $s$ corresponding $b_j$ agree somewhere. Otherwise the $s-1$ differences from the first, normalized together, give an equivariant map to $S^{s-2}$. At such a point the row norm equals its value on the fixed signs $\sigma_j$. This also holds for zero or one term. If every row has width at most $n+1$, these **same** signs therefore meet the minimum bound for every row. Their orbit is fixed by reflection, a contradiction. This proves Theorem 2.

## 2. Arithmetic without an orientation

We work at row bound one and temporarily allow rational linear equations on unit vectors and tests $|L|\le 1$ with rational coefficients. Write $e=1$ for the fixed unit vector. A requirement $|L|=r$ for positive rational $r$ uses the equation $L=rw$ with a new unit vector $w$. All auxiliary choices in the following operations are unique and continuous and commute with conjugation.

### Reflection near the diagonal

Given nearby unit vectors $x,b$, we first construct $b^2/x$. In coordinates divided by $b$ put $z=x/b$, $y=Y/b$ and require

$$
|Y-x-a b|=|a|.
$$

For the rational $a$ below the two possibilities near $z=1$ are

$$
y=z,\qquad y=(z+a)/(1+a z).
$$

Indeed the second point is the reflection of the first across the line through $0,z+a$, and these are the intersections of the two circles, possibly coincident at tangency. Put $k=(1-a)/(1+a)$. Add the test

$$
|b+B(x-b)+D(Y-b)|\le1
$$

using one of the following rows of constants.

| $a$ | $k$ | $B$ | $D$ |
|---|---|---|---|
| $-1/3$ | $2$ | $-1/2$ | $1/4$ |
| $3$ | $-1/2$ | $1/16$ | $-1/8$ |

On $y=z\ne1$ the test fails because $B+D<0$. On the second branch the half-angle tangent is multiplied by $k$, directly from the fractional linear formula. For $z=e^{i\theta}$ the squared left side on this branch is

$$
1-\big(B+Dk^2-(B+Dk)^2\big)\theta^2+o(\theta^2).
$$

The coefficient in parentheses is respectively $1/2$ and $1/64$. Thus the second branch passes for all sufficiently small angles. At zero the branches agree. Applying the two operations in the indicated order with the same $b$ multiplies the half-angle tangent by $-1$ and so gives $b^2/x$ on a fixed neighborhood of the diagonal.

This constructs $\bar x$ near $e$, and also products of two units near $e$. To multiply $x,y$, introduce $s$ near $e$ with $s^2=y$ using reflection of $e$ across $s$. Restrict $s$ by a small fixed rational bound on $|s-e|$, inside the reflection neighborhood and less than one. The near root exists uniquely for $y$ sufficiently close to $e$. Reflect $\bar x$ across $s$ to get $xy$. All equations and tests have at most four terms. These constructions use only real rational linear combinations and norm tests.

### Odd scalar operations

Choose a sufficiently small rational $t>0$, let $\gamma=4\arctan t$ and put

$$
\delta=\sin\gamma=\frac{4t(1-t^2)}{(1+t^2)^2},
\qquad h=2\sin(\gamma/2)=\frac{4t}{1+t^2}.
$$

Represent $x\in[-1,1]$ by the unit $U=U(x)$ with $|U-e|\le h$ and imaginary part $\delta x$. This parametrizes the arc bijectively since $\gamma<\pi/2$. Conjugation acts by $x\mapsto-x$. Take $t$ small enough for all products and conjugations of up to three such inputs to work within the preceding neighborhoods. This is possible by continuity at the common value $e$ and the fixed finite depth of the operations.

Write $J(U)=U-\bar U=2i\delta x$. Linear equations in at most three scalars without constant term now use at most six vector terms. In particular zero, negation and averages are available. To realize $w=xyz$ for three scalar inputs with units $U,V,W$, expand

$$
J(U)J(V)J(W)=J(UVW)-J(UV\bar W)-J(U\bar V W)+J(U\bar V\bar W).
$$

Each product on the right is available by the unit construction. Form two scalars with $J$ values equal to the first two signed terms summed and divided by eight, and the last two signed terms summed and divided by eight, respectively. These are in range because the absolute imaginary part of a product of three units is at most the sum of the three absolute imaginary parts. Require the sum of these two $J$ values to equal $-(\delta^2/2)J(U(w))$. This gives exactly $w=xyz$. No equation exceeds six terms.

Consequently any odd polynomial with rational coefficients can be evaluated up to a positive scale. Odd monomials use repeated triple products, and signed integer multiplicities after clearing denominators are implemented by repeated terms and binary averages padded with zeros to a power of two. All intermediate scalars stay in range.

We can also impose $xy\ge0$ since

$$
\left|e+\tfrac12(UV+\overline{UV}-U\bar V-\bar U V)\right|
=|1-2\delta^2xy|.
$$

The test that this be at most one is equivalent to the desired sign condition. Thus only the width of an initial requirement forcing some nonzero coordinate remains to be considered.

## 3. One exceptional row

Use $m=n+1$ distinguished scalars $y_1,\ldots,y_m$. For each $i$ require the odd polynomial $(\sum_j y_j^2-1)y_i$ to vanish. Either $y=0$ or $y\in S^n$. To exclude zero impose the single row

$$
\lambda\,\left|e+\sum_{j=1}^m U(y_j)\right|\le1,\qquad
\frac{1}{m+1}<\lambda<\frac{1}{\sqrt{(m+1)^2-\delta^2}},
$$

choosing any rational in the indicated interval. The squared norm of the sum of $m+1$ unit vectors is $(m+1)^2$ minus the sum of their pairwise squared distances. The distances from $e$ alone contribute at least $\delta^2\sum_j y_j^2$. This proves that the exceptional row accepts the entire sphere and rejects zero.

With this sphere present, an even polynomial $P$ can be required to be nonnegative by evaluating the odd polynomials $P y_i$ up to positive factors and imposing $(P y_i)y_i\ge0$ for all $i$. Equality is imposed likewise by requiring all $P y_i=0$. Here even and odd refer to simultaneous negation of all scalar variables.

## 4. Describing the prescribed space

Take an equivariant map $X\to S^n$ for the distinguished scalars. Embed $X$ equivariantly in the countable cube $[-1,1]^{\mathbb N}$ with this map as the first $m$ coordinates. To see that enough additional odd continuous functions exist, separate distinct points by prescribing compatible opposite values on the finitely many points in their two orbits, extending continuously and antisymmetrizing. A countable collection suffices by second countability of the complement of the diagonal in $X\times X$.

On this cube the collection of all products $x_i x_j$, including squares, determines a point up to simultaneous sign. Indeed one nonzero coordinate determines all others once its sign is chosen, and the zero vector causes no ambiguity. The image of the prescribed compact set in product coordinates is closed. Its complement is a union of countably many open rational balls on finite coordinate sets. For each such ball forbid it by

$$
\sum_{(i,j)\in I}(x_i x_j-a_{ij})^2-r^2\ge0.
$$

These are even polynomial conditions. The original image is invariant under simultaneous sign, so pulling the conditions back gives exactly that image. The construction in the preceding sections implements them all, with unique auxiliary variables.

### Finite construction

Suppose $X$ is a finite simplicial complex with a free simplicial involution. Choose one vertex $v_j$ in each orbit and put $x_j=t_{v_j}-t_{\tau v_j}$ in barycentric coordinates. No face contains both members of such a pair, since their edge would have a fixed midpoint. Thus these coordinates embed $X$ with simultaneous sign reversal.

For clarity, one may use auxiliary **even** scalars $a\in[0,1]$ within polynomial conditions. Introduce odd coordinates $b_i$ and abbreviate $a=\sum_i b_i y_i$. Require $b_i=a y_i$ for all $i$ and impose the two even inequalities bounding $a$. These rules represent exactly $b=a y$, uniquely for each $a$. Polynomial expressions in such scalars mean substitution of their defining expressions.

Use this device for $a_j=|x_j|$ by imposing $a_j^2=x_j^2$. Require $\sum_j a_j=1$ and put $t_{v_j}=(a_j+x_j)/2$, $t_{\tau v_j}=(a_j-x_j)/2$. For every nonface $F$ impose the even equation

$$
\prod_{v\in F}t_v+\prod_{v\in \tau F}t_v=0.
$$

Nonnegativity shows that the support must be a face. These equations describe exactly the signed barycentric image.

To prescribe the sphere coordinates uniquely, approximate a continuous equivariant map to $S^n$ on this image by a rational polynomial vector $P(x)$ within Euclidean error $1/2$. This follows from Stone–Weierstrass and rational approximation of the finitely many coefficients. Antisymmetrizing gives an odd rational polynomial vector with the same bound. It is nowhere zero on the image. Require

$$
y_i P_j(x)-y_j P_i(x)=0\quad\text{for all }i,j,\qquad
\sum_i y_i P_i(x)\ge0.
$$

These even conditions force $y=P(x)/\|P(x)\|$. This completes the finite description using the actual index $n$.

## 5. Compiling the rows

For any signed rational equation $L=0$ choose one unit term $U$ already occurring in it. Impose the two tests

$$
|U+L|\le1,\qquad |-U+L|\le1 .
$$

Adding squares gives $2+2|L|^2\le2$, proving equivalence. Combine the coefficient of $U$ in each test so the width does not increase. Trivial empty equations can be omitted.

Create two physical columns for each occurrence of each logical vector in the resulting tests, called positive and negative. For units $A,B$ the row $|2A+B|\le1$ forces $B=-A$, and conversely. Use this row for the two columns at each occurrence. For each logical vector list its occurrences in finite or one-sided infinite order and impose the same row on the positive column at each occurrence and the negative one at the next. Every vector can be assumed to occur by adding a singleton test if needed. Read each signed coefficient using its absolute value at the corresponding positive or negative column. This gives nonnegative rational entries. All copies and signs are forced without creating orientation choices.

Every column now appears at most three times, once in its original test and at most twice more. The magnitudes of all coefficients are bounded by an absolute constant. Indeed the elementary linear and norm operations form a fixed finite list, large polynomial coefficients were implemented by repetitions and averages, and $\lambda\le1$ in the only long row. Include a singleton test of weight one before the copy construction to ensure a lower bound one.

Choose an absolute integer $C$ larger than the resulting column norms. For each column the deficit in squared norm is positive rational, say $N/D^2$ for positive integers $N,D$. Write $N$ as a sum of four squares by Lagrange's theorem. For each square $a^2$ append $C^2$ private singleton rows of weight $|a|/(CD)$, omitting zeros. The weight is at most one, and these rows complete the squared norm to $C^2$. Divide all entries by $C$. This gives unit columns with at most $3+4C^2$ nonzeros each and changes the minimum to $1/C$.

Finally fix a positive copy of $e$ at $1$ to remove rotations. All auxiliary vectors are continuous functions of the original point, coordinate by coordinate, and conjugation acts by the given involution because the scalar coordinates are odd and all choices are forced by real constraints. Conversely every minimizing configuration yields exactly one such point. Compactness and the Hausdorff property give the equivariant homeomorphism. This proves Theorem 1.
