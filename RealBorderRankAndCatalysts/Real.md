# Real border rank is complete for the existential theory of the reals

**Research proof for independent review.** The separate Lean interpolation lemma checks one step. No priority claim is made.

Given an explicitly listed integer three-tensor and a binary integer $r$, deciding whether its **real Euclidean border rank** is at most $r$ is $\exists\mathbb R$-complete under polynomial-time many-one reductions. Hardness holds with all the following restrictions at once.

* There are $r$ linearly independent symmetric matrix slices.
* An optimal decomposition of length $r$ over the Gaussian rationals $\mathbb Q(i)$ can be supplied with the input.
* On yes instances there is an exact real decomposition of length $r$ with equal first two factors in each term. On no instances even limits of length-$r$ real decompositions with unrestricted factors fail.

The same completeness holds for exact real rank and both versions requiring equal first and second factors on this input class. The theorem gives no bound on the relative gap.

The starting point is David Ganz, [Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/2612.02001v1), in particular the isolated-point argument for slice spaces. We replace discrete choices with arbitrary bounded quadratic solution sets. The main device enlarges a linear section by independent squares while controlling every real rank-one point at infinity. We prove the device and the limit argument below.

### Membership

Cap the rank parameter at a polynomial bound from the coordinate expansion. For equal factors and symmetric slices use the basis of squares of $e_i$ and $e_i+e_j$ for $i<j$. For exact rank use polynomial equations for a sum of outer products. For border rank let $P(a)$ be the list of residuals of that sum from the input. The distance between the graph $\{(a,P(a))\}$ and the plane $\{(b,0)\}$ is $\inf_a\|P(a)\|$. Both sets have polynomial-size quantifier-free descriptions. Use the distance-zero theorem of Schaefer and Štefankovič, recorded in [Schaefer, Cardinal and Miltzow, A40](https://arxiv.org/pdf/2407.18006). No bound on decomposition coefficients is needed.

## 1. The slice-space test

Work in characteristic zero. A tensor whose slices form a basis of an $r$-dimensional matrix space $W$ has rank at least $r$ by flattening. Equality holds precisely when $W$ has a basis of rank-one matrices. In one direction take the first two factors of an optimal decomposition. In the other use the coefficients expressing the slices in the rank-one basis as third factors. Each nonzero symmetric rank-one matrix is a scalar times $zz^{\mathsf T}$, with the scalar absorbable in the third factor. Write $z^2=zz^{\mathsf T}$ for vectors.

Over the reals suppose the projective rank-one points of $W$ are fewer than $r$ and have zero projective tangent space in the intersection. Then border rank exceeds $r$. Otherwise the convergent approximants eventually have independent slices by a nonzero minor. Their spaces $W_n$ converge to $W$ and admit $r$ distinct projective rank-one basis points. Pass to simultaneous limits by real projective compactness. Two must meet. Normalize both in a common matrix chart with one entry equal to one. Divide their difference by its norm and pass to a unit limit. It belongs to $W$, has zero pivot entry and kills the differentials of all two-rowed minors by the difference formula. This contradicts zero projective tangent. Even when approximants lack symmetry, a symmetric rank-one point has the same tangent test inside $W$ as a square. Indeed choose a nonzero diagonal pivot. In its normalized chart the minors express the matrix as the pivot column times the pivot row, and symmetry identifies these two vectors, including to first order.

## 2. A supply of independent squares

Let $D=\mathbb Q^m$ and $K\subseteq\operatorname{Sym}^2 D$ have rational basis $M_1,\ldots,M_s$. We construct an auxiliary space $Y$ and a space $B\subseteq\operatorname{Sym}^2(D\oplus Y)$ with these properties, unchanged on extension of the field.

1. $B$ has a specified basis of squares, each with nonzero $Y$ coordinate.
2. $B\cap\operatorname{Sym}^2 D=K$.
3. The only projective squares in $B$ with nonzero $Y$ coordinate are those basis points, all with zero projective tangent. Sizes and bit costs are polynomial.

If $s=0$ take $B=Y=0$. Otherwise use a fresh auxiliary block for each basis matrix.

### 2.1 A configuration with a single relation

Take $l=m+4$. Form a tripartite simplicial complex with parts indexed by $\mathbb Z/l$ and triangles
$$
 (a,b,a+b+\epsilon),\qquad \epsilon=0,1 .
$$
Keep exactly these faces and their subfaces. Every edge lies in two faces of opposite type. The graph joining triangles along edges is connected. From type zero, switching type across the first two vertices and then switching back while preserving the first and third increments $b$ by one. Preserving the last two instead increments $a$.

Use the nonempty faces of the original complex as coordinates, grouped by size. There are $d=3l+5l^2$ coordinates. Index columns $y_f$ by maximal flags (vertex in edge in triangle). Put ones at the three members of the flag and zero elsewhere. There are $2N=12l^2$ columns. Give each flag the sign $(-1)^\epsilon$ times the sign of the permutation listing its triangle's parts in the order they entered the flag.

Every comparable pair of distinct faces belongs to two flags of opposite signs. The graph joining flags sharing two members is connected, since adjacent swaps connect the six flags of a triangle and one can cross any edge. Thus
$$
 \sum_f \sigma_f y_f^2=0
$$
is the unique relation up to scalar. Off-diagonal entries force opposite coefficients across every adjacency. The diagonal entries cancel by grouping flags through a fixed face according to a second member of a fixed different size. There are equally many signs of each kind.

The only projective squares in the span of the $y_f^2$ are the displayed points. Within each group all off-diagonal entries vanish. The three group sums on vectors agree for every column, so differences of these sums annihilate every matrix on the left. On a nonzero square this forces one nonzero coordinate per group with a common value. Incomparable pairs have zero entry, so the support is a flag. In a chart fixing one of its coordinates to one, differentiating the within-group products kills every unused coordinate and equality of sums kills the rest. This also proves the tangent assertion.

### 2.2 Prescribing the residue of the relation

Let $P$ have columns $y_f$, and use the split form with diagonal entries $\sigma_f$ on $\mathbb Q^{2N}$. The row space $U$ of $P$ is totally isotropic. We have $N-\dim U\ge l^2-3l\ge m$. For any symmetric $M$ of size $m$ we can find a matrix $X$ of $m$ rows orthogonal to $U$ with Gram matrix $M$.

Pair the positive and negative coordinates arbitrarily. The diagonal subspace $L$ of equal paired coordinates satisfies $L=L^\perp$. The image of $L\cap U^\perp$ modulo $U$ has dimension $N-\dim U$ since the pairing from $L$ to $U^*$ has rank $\dim U-\dim(U\cap L)$. Choose $m$ representatives $p_i$ independent modulo $U$. Solve for $q_j\in U^\perp$ with $\langle p_i,q_j\rangle=\delta_{ij}$, possible by this independence. Replace each $q_i$ simultaneously by
$$
 q_i-\tfrac12\sum_j\langle q_i,q_j\rangle p_j .
$$
Their mutual pairings now vanish. Use rows $p_i+\tfrac12\sum_j M_{ij}q_j$ with these new $q_j$. This takes a constant number of stages of rational linear algebra. Minor bounds give polynomial bit lengths.

Write $x_f$ for the columns of $X$. The squares of $(x_f,y_f)$ have signed sum exactly $M$ on $D$ and zero on all other blocks. For $M=M_j$ place the columns in the $j$-th auxiliary block. Let $B$ be the span of all these squares. Killing the auxiliary diagonal blocks forces the coefficients in each block to be proportional to its unique relation, leaving exactly a combination of $M_j$ on $D$. Independence of the $M_j$ proves both the basis claim and the asserted intersection.

A square with nonzero auxiliary part uses only one block because all cross-block entries vanish. Normalize that part to $y_f$. The mixed $D,Y$ block must be $x_f y_f^{\mathsf T}$, since every ambiguity in the auxiliary projection is a relation with zero mixed part. Hence its $D$ part on vectors is $x_f$. Infinitesimally the auxiliary variation is zero by the flag calculation and the cross-block equations. The mixed block then has zero variation by the same relation argument, forcing zero variation also in $D$. This proves all three properties.

## 3. How an affine solution fills a slice space

Start with rational homogeneous quadratic equations in $(t,w)$ with $w\in D$. Linearize them on symmetric matrices by replacing every product by its corresponding entry. Let $A$ be the resulting kernel and let $K$ consist of its matrices with zero first row and column. Apply Section 2 to $K$. Embed $A$ and $B$ in the coordinates $(t,D,Y)$, filling missing blocks by zeros, and set
$$
 W=A+B,\qquad A\cap B=K .
$$
The first row on $(t,D)$ has kernel $B$ in $W$. The mixed $t,Y$ entries are always zero.

If the solutions on $t=1$ affinely span $D$, their squares project to rows $(1,w)$ spanning the entire first-row space. Together with the basis of $B$ they span $W$. Conversely any rank-one basis must use some $t\ne0$ if the first-row image is nonzero. Such a square has zero auxiliary part, so lies in $A$ by the intersection property and recovers a solution. Below the first-row image is always full, as can be checked after scalar extension.

If there is no real solution with $t=1$, and none with $t=0,w\ne0$ in the original equations, only the basis points of $B$ remain over the reals. Indeed at $t=0$ every square in $W$ is in $B$. At a basis point, the mixed $t,Y$ equations force the first-order variation of $t$ to vanish. The matrix variation therefore lies in $B$, so Section 2 gives zero projective tangent. Section 1 rules out even border rank $\dim W$ provided the first-row image is nonzero.

### Interpolation

Use $w=(u,v,z)$ where $u,v$ each have $p$ coordinates and $z$ has $p^2$ coordinates. Impose $t z_{ij}=u_i v_j$. Suppose one solution on $t=1$ has all $u_i,v_j$ nonzero and we may independently reverse their signs, recomputing $z$. This orbit affinely spans $D$. Indeed an affine functional becomes
$$
 c+\sum_i a_i u_i+\sum_j b_j v_j+\sum_{ij}d_{ij}u_i v_j.
$$
The mixed difference under one flip in each group isolates $4d_{ij}u_i v_j$. Single differences then recover the linear coefficients, and the constant follows. The base point, the single flips and the mixed pairs of flips suffice. These are exactly $1+\dim D$ points. The accompanying theorem SignInterpolation.orbit verifies the vanishing assertion over every field of characteristic other than two.

## 4. The real reduction

Start with [ETR-INV, Abrahamsen, Adamaszek and Miltzow, Theorem 7](https://arxiv.org/pdf/1704.06969). Its variables are in $[1/2,2]$ with constraints $x=1$, $x+y=z$ and $xy=1$. Include the bounds by equations $x-1/2=s^2$ and $2-x=q^2$ with new variables per input. Call this quadratic system $F(a)=0$. All real solutions have every coordinate of absolute value at most two.

Homogenize each equation to degree two with a new variable $b$, giving $F^h(a,b)=0$. Add
$$
 b^2=b,\qquad h^2=b-1 .
$$
Over the reals this forces $b=1,h=0$. Over $\mathbb Q(i)$ we can always take $a=0,b=0,h=i$. Denote the whole affine system by $G(X)=0$ with $X=(a,b,h)$ of length $k$.

Take $p=2k$ with indices $(i,+),(i,-)$. Use rational constants $c_i=1/4$ except $c_h=15/8$. On $t=1$ require
$$
 u_{i,+}^2+u_{i,-}^2=2,\qquad v_{i,\pm}^2=u_{i,\pm}^2,\qquad
 X_i=(u_{i,+}^2-1)/c_i .
$$
Here $X_i$ is an expression, never an extra coordinate. Encode $G$ by expansion. For a quadratic monomial $X_i X_j$ use
$$
 \frac{z_{(i,+),(j,+)}^2-u_{i,+}^2-v_{j,+}^2+1}{c_i c_j}.
$$
Include $z_{ij}=u_i v_j$ for all signed indices. Homogenize all the resulting equations to degree two in $(t,w)$. Add
$$
 \sum_{ij}z_{ij}^2=p^2 t^2 .
$$
This last equation is automatic at $t=1$ because each sum of squares of $u$ and $v$ is $p$. At $t=0$ the pair equations and the added equation leave no nonzero real vector.

Every original real solution lifts with all $u,v$ coordinates nonzero, since both $1\pm c_i X_i$ are positive. Conversely the substitutions recover the equations, including the closed endpoints of the intervals. The stated Gaussian solution also lifts with full support because $(5/4\pm3i/4)^2=1\pm15i/8$. In both cases all sign changes are available.

Apply Section 3. The Gaussian solution proves that the first-row projection is surjective already over the rationals by invariance of matrix rank. For $r=\dim W=\dim B+1+\dim D$, use a rational basis as slices, clearing denominators. In the yes case interpolation gives exact real rank $r$. In the no case there are precisely $\dim B$ real projective rank-one points, all with zero tangent. This proves the lower bound for real border rank.

For the supplied decomposition use the $\dim B$ rational basis squares followed by the $1+\dim D$ signed Gaussian squares from Section 3. Solve in this basis for the third factors. All data have polynomial bit length by the construction and ordinary determinant bounds over the Gaussian rationals. Although the flag blocks make the array large, the number of blocks is at most $m(m+1)/2$ for $m=\dim D$, each has $O(m^2)$ coordinates and squares, and the explicit array is polynomial in the original input. This completes the proof.

### The space of solutions is visible inside the tensor

On the normalized chart $t=1$ in the real projective rank-one section, the projection to the solutions of $G$ is a disjoint union of $2^{2p}$ copies. On each sign choice the inverse uses the signed positive square roots and then the products. These are semialgebraic homeomorphisms, also at the interval endpoints. The solutions here include the original auxiliary variables for the two bounds. Forgetting those variables can identify sheets.

In particular this method also works for any quadratic presentation with known rational bounds on all its real coordinates. Replace $1/4$ by a rational smaller than the reciprocal of one plus the bound. For any compact real algebraic set presented by such equations the real rank-one section consists of the indicated copies and finitely many specified isolated points. To see that these are topologically separate, each point in the second set has a neighborhood containing no other point by its zero tangent, and there are only finitely many. A bounded higher-degree presentation can also be used after introducing uniquely determined intermediate variables with available bounds. The polynomial bit-size claim for that extension requires bounds of polynomial description length.

