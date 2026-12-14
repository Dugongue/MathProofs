# Projective feasibility as a linear family of border-rank tests

**Research proof for review.** Fix $n\ge1$ and a list of positive degrees. For a system $F$ of homogeneous forms of these degrees in $n$ variables, there is a tensor $T(F)$ with the following properties.

1. Its entries are affine-linear in the coefficients, with size polynomial in the dense input length. Its $r$ matrix slices are independent for **every** specialization. All but one are given as rank-one matrices.
2. Over every field extension, $F$ has a projective point there exactly when the tensor has rank $r$. This works simultaneously at all positive grouped powers with threshold $r^a$.
3. Over an algebraically closed field, rank, border rank, cactus rank and border cactus rank at this threshold give the same decision at all those powers. Over the reals and over finite extensions of the $p$-adics, exact rank and ordinary topological border rank give the same decision on this family.
4. The projective rank-one locus in the slice space is the disjoint union of $r-1$ reduced points with specified coordinates and a copy of the full projective solution scheme times a projective space. In particular the part parametrizing solutions retains their nilpotent structure.

In characteristic other than two one can instead use symmetric slices at the cost of replacing affine-linear by degree at most two in the parameters. The real version can be made with a supplied complex optimum as described below. The general result concerns projective feasibility. No assertion about arbitrary affine feasibility reducing to complex border rank is needed.

The statements use the [extension theorem and finite-section test](Sections.md). This gives a direct reduction from the homogeneous Hilbert Nullstellensatz decision problem to thresholding the border rank of **fully specified** three-tensors, with no selection of a nonsingular chart or generic coefficient. For context see [Grenet, Koiran and Portier on the resultant](https://www.lirmm.fr/~grenet/publis/GKP10.pdf).


## 1. Keeping the whole projective scheme

First reduce to homogeneous quadrics. When there is a single variable, replace each form by its coefficient times the square of that variable. This preserves the entire scheme in projective dimension zero and retains each coefficient even for degrees given in binary. For at least two variables the dense input length bounds the largest degree. For maximum degree $d$ of the resulting list take $e=\lceil d/2\rceil$ and use one coordinate for each monomial of degree $e$. If the input list is empty take $e=1$. Impose the Veronese quadrics equating any two products giving the same monomial. For every input form take all its monomial multiples of degree $2e$ and express each as a quadric by splitting each degree-$2e$ monomial into two of degree $e$. This uses polynomial space and time in the dense input since $2e\le d+1$ and each degree-$d+1$ monomial is a variable times a degree-$d$ monomial.

For the scheme assertion, on a chart where the coordinate of $x_i^e$ is one, all coordinates are the indicated monomials in the coordinates of $x_i^{e-1}x_j$. This follows inductively by swapping one variable at a time into $x_i^e$. Such charts cover since taking the $e$-th power of a monomial coordinate gives the product of the corresponding pure-power coordinates by repeated swaps. On each chart the multiple by a pure power of the pivot recovers the original equation. Thus the construction preserves the projective scheme in every characteristic. Denote the resulting quadrics by $Q$ on $N$ coordinates and the solution scheme by $X$.

Introduce $N^2$ vector coordinates $z_{ij}$ and impose

* the two-rowed minors of $z$, and
* every equation of $Q$ on every column of $z$.

The resulting projective scheme is $X\times\mathbb P^{N-1}$ embedded by $z=xu^{\mathsf T}$. On a pivot chart the minors recover the pivot column and row and their outer product. The equations on the pivot column give $X$, and all other columns are multiples. This step provides a single test $\sum_i z_{ii}\ne0$ that can be passed over **any** field with a solution. Choose $u$ to select any nonzero coordinate of $x$.


## 2. Keeping the rank of the linear presentation constant

For a symmetric matrix $M$ on the $z$ coordinates, let $q_j(M)$ be the linearizations of all the preceding quadrics, replacing a monomial by its corresponding matrix entry. No factors of two are needed. Use the space
$$
 A=\{\operatorname{diag}(M,q_1(M),\ldots,q_b(M))\mid M=M^{\mathsf T}\}.
$$
The off-block entries are zero. Any nonzero rank-one point has $M\ne0$, since all the other entries depend linearly on it. A diagonal pivot inside $M$ gives a normalized square $zz^{\mathsf T}$ there and forces every extra diagonal entry to vanish. This also holds in the local rings, proving the scheme assertion before extension. The dimension of $A$ is independent of any relations among the equations, including specializations in which some vanish identically.

Let $\ell$ on $A$ be the matrix entry functional corresponding to $(\sum_i z_{ii})^2$, that is, sum $M_{(i,i),(j,j)}$ over all ordered pairs $i,j$. A diagonal matrix unit at $(1,1)$ in the original block has value one. Let $H$ be its image in $A$. Take $K=\ker\ell$ with coordinate basis obtained by subtracting multiples of $H$ from the other graph basis elements.

Apply the extension theorem to this $K$ using $h$ equal to the matrix size and $l=h+3$. Use the given rank-one matrices and $H$ as the slices of $T$. Their first $r-1$ members span the space $B$ of Sections, and $W/B=A/K$. For each basis matrix $M'$ of $K$ the factorization $M'=M'I$ in the two-sided lift makes one vector constant and one affine-linear, so all entries are affine-linear. The rows of the pairing matrices $P,Q$ depend only on sizes and the ground field. For the symmetric variant take $L=I,C=M'$ in that proof. This makes each displayed square at most quadratic in coefficients. The constructions use no inverse depending on the coefficients. For prime fields the constants can be computed by elimination in that characteristic.


## 3. The decision equivalences

If $X$ has a point over the field, the choice of $u$ in Section 1 gives a rank-one point with $\ell$ nonzero, hence a basis together with the $r-1$ given points. Express the slices in that basis to obtain a decomposition of length $r$. Conversely, extend $\ell$ to $W$ by zero on $B$. Any rank-one basis must include a point on which it is nonzero. This gives a solution. For a grouped power, apply the tensor power of the extended functional. A rank-one basis of $W^{\otimes a}$ must contain a matrix with nonzero value. Fix all but the first row and column letters at suitable indices. At least one such submatrix has nonzero extended functional by linearity, and lies in $W$ with rank one. This recovers the same solution. The flattening lower bounds are $r^a$ throughout.

In the absence of solutions over an algebraically closed field, the rank-one section consists of precisely $r-1$ reduced points. In the absence of real or local-field solutions the rational points of that section consist of just the displayed points with zero tangent. The corresponding conclusions for all powers now follow from Sections.

**Real specialization with a complex witness.** After the Veronese step on real input, adjoin two vector coordinates $v,w$, impose $v^2+w^2=0$ and keep all the quadrics produced by that step in the other variables. This preserves existence over the reals. Over the Gaussian rationals take $v=1,w=i$ and all original variables zero. The corresponding products and the prescribed rank-one basis give a polynomial-size Gaussian decomposition by rational linear algebra for rational input. The real feasibility of projective quadrics already suffices for hardness. For example take [ETR-INV](https://arxiv.org/pdf/1704.06969), impose the interval bounds by $x-1/2=s^2$, $2-x=q^2$, include the redundant bounds $4-x^2=y^2$ for each original variable, and homogenize all equations to degree two. At zero homogenizing coordinate every variable, including all auxiliaries, vanishes over the reals. This gives a second proof of the real hardness statement with all but one slice explicitly rank one.


## 4. Converse on a promise class

Over an algebraically closed field consider inputs with $r$ independent slices, the first $r-1$ of rank one. Promise either an exact rank-$r$ decomposition or that the projective rank-one section consists only of those $r-1$ reduced points. The preceding construction always meets this promise. On this class the four threshold decisions are equivalent under polynomial-time many-one reductions to projective feasibility of quadrics. Here is a direct reverse reduction. It does not require computing a saturation.

Write the matrix in the space as $\sum_i z_i M_i$. Expand every two-rowed minor as a quadratic in $z$. The coefficients of $z_i^2$ for $i<r$ vanish. Replace the other monomials by variables $y_{ij}=y_{ji}$ for $i\ne j$ and $y_{rr}$. Keep the resulting homogeneous linear equations and impose
$$
 y_{ij}y_{kl}=y_{ik}y_{jl}
$$
whenever all four variables exist, for all ordered choices with repetitions allowed. Linear equations can be squared if pure quadrics are desired.

In the yes case a rank-one basis has a point with $z_r\ne0$, giving a nonzero solution. To prove the converse under the promise, consider any projective solution $y$.

* If $y_{rr}\ne0$, scale it to one. The relations give $y_{ij}=y_{ir}y_{jr}$ for distinct $i,j<r$, so one recovers a point with $z_r=1$.
* Otherwise form a graph of the nonzero pairs. If it has a triangle, no vertex of the triangle can be $r$ since $y_{ir}y_{jr}=y_{ij}y_{rr}$. Label the triangle $1,2,3$ after renumbering. Scale the whole array by $y_{23}/(y_{12}y_{13})$, so $y_{23}=y_{12}y_{13}$. Then $z_1=1$ and $z_i=y_{1i}$ for $i\ne1$ recover all entries. Indeed swapping in $y_{2i}y_{13}=y_{1i}y_{23}$ gives the pairs at 2, and $y_{ij}y_{12}=y_{i1}y_{j2}$ gives the others. The pair relations at $r$ force $z_r=0$ here. This is an extra rank-one point.

* Without a triangle there are no disjoint edges, since both re-pairings of disjoint edges would be nonzero. The nonempty graph is a star. Its center can be chosen at an index $i<r$ because two different edges at $r$ are impossible. At the known point $z=e_i$ take the tangent vector with $i$-coordinate zero and other coordinates $y_{ij}$. This is a nonzero projective tangent. The linear equations in $y$ are exactly the derivatives of the minors there in this direction.

All three alternatives contradict the negative promise. For $r=1$ the only possible variable is $y_{11}$ and the first case suffices. In general the reverse test can accept additional instances with tangent directions or redundant rank-one points. No converse for unrestricted tensors is asserted.

## 5. Resultants as linear sections

For $n$ forms in $n$ variables, specialize the construction to the universal coefficient tuple. Over an algebraically closed field the inverse image of the border-rank locus is exactly the classical resultant hypersurface as a set. The same is true for the border cactus locus. One may take an actual affine-linear embedding of coefficient space. Indeed the displayed slices recover $A$ by intersecting the space with the original block. The graph space $A$ recovers every linear form $q_j$. On a fixed column these recover the coefficients of the original quadrics by evaluation on squares, and in the Veronese construction the monomial multiples recover all input coefficients by substitution. Thus the affine-linear map is injective.

Every equation of the rank locus restricts either to zero or to a multiple of the irreducible resultant, by the Nullstellensatz. Since the locus is closed and the resultant is not identically zero, some restriction is nonzero. This concerns polynomials in the original entries without extra quantified variables. It does not say the scheme-theoretic pullback is reduced or that every equation of the rank locus is hard to evaluate.
