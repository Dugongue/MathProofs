# Which rank-loss schemes can occur in all dimensions simultaneously?

Write $`G_j=\operatorname{Gr}(j,Z)`$ for $`1\le j\le n=\dim Z`$ and $`S=\mathbb A^b_k`$. For $`i<j`$ write $`F_{ij}`$ for the flag variety of $`i`$-planes contained in $`j`$-planes, with projections $`p_i,p_j`$ also denoting their products with $`S`$. For any affine-linear system $`T(x)`$ define
```math
 \mathcal M_j=\operatorname{coker}\big(W\otimes\mathcal O\longrightarrow
                      \mathcal H_j^*\otimes V\big),\qquad
 \mathcal A_j=\operatorname{Ann}(\mathcal M_j)
```
on $`S\times G_j`$. Here $`\mathcal H_j`$ is tautological. The annihilator defines the scheme-theoretic support. On geometric points it records exactly failure of surjectivity of the stack.

**Theorem 12.** Closed subschemes $`X_j\subseteq S\times G_j`$ arise **simultaneously** with ideals $`\mathcal A_j`$ from one split affine-linear family whose every nonzero coefficient matrix is onto if and only if
```math
 X_1=\varnothing,\qquad
 p_i^{-1} X_i\ \subseteq\ p_j^{-1} X_j
 \quad\text{as closed subschemes of }S\times F_{ij}\quad(i<j).
```
One may require $`W`$ large enough that $`\dim W\ge n\dim V`$. If all $`X_i`$ through dimension $`r`$ are empty, every stack there is onto and observations of each such dimension have just one equivalence type.

Thus for closed sets alone, every Zariski closed increasing failure rule on subspaces, empty on lines, occurs without individual rank drops. For schemes the statement uses the annihilator, which can differ from the zeroth Fitting ideal. [Theorems 2–3](Grassmann.md) give the finer determinantal prescription in one chosen dimension.

### Necessity

Restriction to a smaller plane gives a surjection $`p_j^*\mathcal M_j\to p_i^*\mathcal M_i`$. The projections are flat since they are Grassmann bundles. Annihilators of finite modules here commute with flat base change: choose finitely many generators and express the annihilator as the kernel of the map sending a scalar to its products with those generators. Thus the pulled-back ideal at $`j`$ is contained in the one at $`i`$. Surjectivity on lines gives $`X_1=\varnothing`$ by Nakayama.

### A graded calculation for one generator scheme

Fix $`d\ge2`$ and a closed subscheme $`X\subseteq S\times G_d`$. Regard it inside $`S\times\mathbb P(\bigwedge^d Z)`$ and choose a finitely generated homogeneous defining ideal $`I`$ over $`k[S]`$, including the Plücker equations. Choose $`m\ge1`$ at least the largest generator degree. In Theorem 2 use as the degree-$`m`$ list **all** monomial multiples of the generators that reach degree $`m`$. These generate $`I_m`$ over the base. Use its exterior and symmetric injection
```math
 \Gamma^m(\bigwedge^d Z)\longrightarrow Z\otimes P .
```
For every $`j\ge d`$, the cokernel of the resulting stack on the $`j`$-plane bundle is locally the degree-$`m`$ component of
```math
 \mathcal B_j=\operatorname{Sym}\big((\bigwedge^d\mathcal H_j)^*\big)
                      \big/ (I|_{\mathcal H_j}) .
```
The notation denotes restriction of the homogeneous equations by the inclusion of the exterior powers, with the coefficients pulled back from $`S`$.

Indeed the first quotient block of the dual stack has kernel precisely $`\Gamma^m(\bigwedge^d\mathcal H_j)`$ by the adapted-coordinate calculation of Theorem 2. Its rank is constant on this Grassmannian. Taking the transpose after splitting its unit pivots leaves the quotient of the dual of this kernel by the restricted degree-$`m`$ equations. The linearization copies add only unit pivots and zero source columns of the stack, so they do not alter that cokernel. For $`j<d`$ it is zero. This also proves the fiber formula
```math
 \dim\operatorname{coker} B_H=
 \dim_k\big(\operatorname{Sym}((\bigwedge^d H)^*)/(I(x)|_H)\big)_m .
```
Here the right side is the degree component of the stated quotient, with no implicit saturation at the individual fiber.

### Elimination by the annihilator

The relative projective scheme of $`\mathcal B_j`$ is the scheme of flags with $`d`$-plane in $`X`$ and $`j`$-plane arbitrary containing it. This follows by the Plücker embedding on a locally split inclusion $`\mathcal H_j\subseteq Z`$. Explicitly the linear subspace $`\mathbb P(\bigwedge^d H)`$ cuts out $`G_d(H)`$ inside $`G_d(Z)`$ as schemes. In a nonzero inside Plücker chart the remaining outside coordinates of the graph matrix are signed ratios of Plücker coordinates with one outside index, hence zero. These charts cover the intersection.

For all sufficiently large $`m`$ the annihilator of $`(\mathcal B_j)_m`$ is exactly the ideal of the scheme-theoretic image of this flag scheme on $`S\times G_j`$. Here is a direct proof. On an affine chart with a frame the graded ring is a quotient of $`A[y_1,\ldots,y_N]`$ with $`A`$ Noetherian. A scalar $`a\in A`$ restricts to zero on the projective scheme if and only if for each $`i`$ some power of $`y_i`$ kills $`a`$ in the quotient, by the standard projective open cover. This is equivalent to $`a`$ annihilating every monomial in some sufficiently high degree, by pigeonhole. The annihilator ideals in successive degrees are increasing because the ring is generated in degree one over the base. They stabilize by Noetherianity, and their union is the asserted image ideal. Finitely many charts and finitely many $`j`$ give a common degree. This proof does not require flatness of the flag scheme over the observation base.

### Simultaneous assembly

For each $`d\ge2`$ apply the construction to $`X_d`$, choosing sufficiently high degrees as above. On dimension $`j`$ the summands with $`d>j`$ give zero cokernel. For $`d<j`$ compatibility implies their flag images lie scheme-theoretically in $`X_j`$, so their annihilators contain the ideal of $`X_j`$. The summand with $`d=j`$ has image exactly $`X_j`$ since the only possible $`d`$-plane is the observed plane itself. Its annihilator equals the required ideal. Take the direct sum of all the systems. Its cokernel is the direct sum, whose annihilator is the intersection of the individual annihilators. This is exactly the ideal of $`X_j`$ simultaneously for every $`j`$. Add zero source coordinates as needed and use the unused coordinate copies of Theorem 2 for a split parameter embedding. In dimension $`n=1`$ or for entirely empty data a free evaluation with an invertible affine shear also suffices.

For reduced increasing closed sets, taking their reduced subschemes satisfies the compatibility condition, since pullback by the Grassmann bundle projections preserves reducedness. Conversely the point sets of any realizable diagram are increasing. This proves the set version too.

### Uniform bundle consequence

If $`X_2`$ is empty, the evaluation kernel defines bundles $`E`$ on $`S\times\mathbb P(Z)`$ with common splitting type on all lines as in [Theorem 11](Bundles.md). For $`j\ge3`$ the first higher direct image of the restricted $`E`$ over $`S\times G_j`$ is exactly $`\mathcal M_j`$ by the relative line bundle sequence. Thus the same classification realizes every compatible diagram empty through the planes by the scheme-theoretic supports of these higher direct images of a single uniform family.
