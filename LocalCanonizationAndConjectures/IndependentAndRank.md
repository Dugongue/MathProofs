# Exact rank of independent AND graphs under affine auxiliary elimination

Let
\[
 A=\{(x,y,z)\in\mathbb F_2^3:z=xy\}.
\]
A Boolean quadratic presentation of A^m is a system of degree-at-most-two equations whose solution set projects onto A^m in the visible variables. The generic polar rank is the rank of the alternating matrix of the polar form of a linear combination of the equations, with an independent indeterminate for each equation. The common radical is the subspace in the kernel of every polar form.

**Theorem.** For each m, the minimum generic polar rank is exactly 2m in either of these classes.
 
- Presentations admitting an affine map from the visible coordinates to auxiliary values that lifts every point of A^m to a solution.
- Presentations in which every auxiliary coordinate enters only affinely with constant coefficients, so the equations have the vector form q(x)+M u=0 for a constant matrix M and a quadratic vector q in the visible variables.

The first class includes the case of no auxiliary variables. In fact every presentation with no auxiliary variables has generic polar rank exactly 2m. With arbitrary auxiliaries and mixed terms, the minimum possible codimension of the common radical is exactly 2m. This last claim concerns the common radical of the whole pencil, a different invariant from the rank of a generic member.

## The visible quadratic vanishing space

In a single AND block, the functions 1,x,y,z restricted to A are a basis of the four-dimensional space of functions from A to the binary field. To check independence, evaluate at (0,0,0),(1,0,0),(0,1,0),(1,1,1) in that order to recover the four coefficients. The three square-free products of distinct coordinates, xy,xz,yz, all restrict on A to z.

A square-free quadratic polynomial on the visible variables is a linear combination of a constant, linear coordinates, products within one block, and products across two distinct blocks. Restrict it to A^m and expand in the tensor product of the preceding bases. A product across two blocks is a separate tensor-basis element with two nonconstant factors. Within-block products contribute only to the z factor of their own block. Thus a vanishing quadratic has zero coefficients on all cross-block terms. Moreover, if it has no quadratic coefficient within a given block, its linear coefficients in that block vanish too. This argument is unchanged if a degree-two expression uses squares, because on Boolean points a square can first be replaced by the corresponding linear variable and its polar form is zero.

Every defining equation of a visible-only presentation vanishes on A^m. Its polar form is therefore block diagonal with 3 by 3 alternating blocks. In each block there must be a nonzero quadratic coefficient in some row, since otherwise all defining equations would be independent of the three coordinates of that block, while their common zero set fixes the relation z=xy there. The generic linear combination has a nonzero alternating block at each position, because the coefficient of each row is an independent indeterminate. A nonzero 3 by 3 alternating matrix has rank two. A nonzero off-diagonal entry gives a nonsingular 2 by 2 principal minor, and a 3 by 3 alternating matrix has determinant zero. The total rank is 2m. The standard equations z_i+x_iy_i=0 attain it.

## Two rules for eliminating auxiliary coordinates

Suppose an affine map u=a(x) takes every allowed visible point to at least one valid lift. Substitute it into all equations. Every point of A^m satisfies the resulting system. Any other visible point that satisfied the resulting system would have a valid lift in the original system, contradicting exact projection. Thus the substituted equations present A^m without auxiliaries. Their generic polar form is the pullback of the original one by the linear part of the graph of a. This follows by taking mixed differences of each equation under the affine substitution. Pullback cannot increase rank over the rational function field. The visible-only theorem therefore gives the original rank lower bound.

For q(x)+Mu=0, the visible condition is q(x) in the image of M. Choose a basis of all rows annihilating M, and multiply the equation vector by that matrix. This eliminates the auxiliary variables and is equivalent to membership in the image because the annihilator is its full dual complement. The resulting polar pencil is a linear specialization of the original pencil, restricted to the visible coordinates. Its rank is at most that of the original generic pencil: every minor polynomial that vanishes identically on the original coefficients still vanishes after the substitution. Again apply the visible-only result.

## Exact common-radical bound with arbitrary auxiliaries

More generally, let a system project onto a finite nonempty set S of visible vectors whose translation stabilizer is trivial. Write W for the intersection of the radicals of the polar forms, and k for its codimension. On each coset v+W, every equation is an affine function of the W-coordinate, with the same linear part on each coset. Indeed the mixed term B(v,w) vanishes and the restriction to W is affine. Thus the solution set on each coset is empty or a translate of one fixed subspace K of W, namely the common kernel of those affine linear parts.

Write pi for visible projection. The projected solution set S is a union of at most 2^k translates of pi(K). Translation by any element of pi(K) preserves this union. Trivial stabilizer forces pi(K)=0. Each nonempty W-coset contributes one visible point, so |S|<=2^k.

The stabilizer of A is trivial. If translation by (a,b,c) preserves A, then for every x,y,
\[
 c=(x+a)(y+b)+xy=ay+bx+ab.
\]
This implies a=b=0 by varying y and x, then c=0. The stabilizer of the product is also trivial by projecting to each block. Since |A^m|=4^m, it follows that k>=2m in every presentation. The standard equations have common radical spanned by the z coordinates, so their common radical has codimension 2m. The generic-rank conjecture for unrestricted mixed quadratic lifts remains a distinct question, because common-radical codimension can exceed generic rank.
 
## An exact bound mixing selectors and nonlinear support

The common-radical bound admits a version with a prescribed selector block. In the full coordinate space of any exact projected quadratic presentation of A^m, take any linear subspace W of codimension t. Restrict every polar form to W and let R be the common radical of those restricted forms inside W. If s is the codimension of R in W, then
\[
 2t+s\ge 2m.
\]
This is sharp. With the standard equations take W to be the whole space or the subspace where all x coordinates vanish.

To prove the bound, fix one W-coset and project its solutions to the visible set S_0 contained in A^m. On each R-coset within that fixed W-coset, the equation in an R-direction has the same linear part. For a displacement w in W, the additional polar term on an R-direction r is B(w,r)=0. Thus S_0 is a union of at most 2^s cosets of one subspace of visible translations, of dimension d say. In particular |S_0|<=2^{s+d}. Empty S_0 requires no estimate.

In any AND block that sees a nonzero projected translation, the whole block projection of S_0 is contained in a pair. Indeed each direction between two points of A determines a unique unordered pair: two different pairs with the same nonzero difference would be disjoint and would make A an affine plane, whereas 1,x,y,z are independent on A. All points of S_0 must stay in A under the chosen translation, so in that block every point belongs to this one pair. The visible translation subspace projects to dimension at most one per block. It must therefore be nonzero on at least d blocks. This gives the independent estimate |S_0|<=2^{2m-d}. Multiplying the two bounds gives |S_0|<=2^{m+s/2}. There are 2^t W-cosets. Their visible union has size 2^{2m}, yielding the stated inequality.
 
## Exact generic rank at minimum nonlinear support

A further case with unrestricted mixed auxiliary terms follows. If an exact presentation of A^m has common radical of codimension at most 2m, then its generic polar rank is at least 2m. In fact the codimension is exactly 2m by the preceding bound.

Write the full coordinate space as U direct sum W, where W is that common radical and U has dimension 2m. For fixed a in U the system on W has the form Lw=q(a), with one fixed linear map L and a vector of quadratic polynomials q(a). As above, the visible projection of the kernel of L is zero. All 2^{2m} cosets are feasible, and each contributes a different visible point, because there are exactly 2^{2m} required points. Choose a linear right inverse on the image of L. Applying it to q(a), then projecting the resulting full solution, gives a quadratic bijection Phi from U onto A^m. Each coordinate's polar form belongs to the span of the original forms restricted to U.

In each output block, define p_i(a) to be one exactly when block i of Phi(a) is (0,0,0). Because 1,x,y,z are a basis on A, this indicator is an affine linear combination of the three visible coordinates, specifically 1+x+y+z. Thus p_i is quadratic and has weight 1/4 on U. Such a quadratic is the indicator of a codimension-two affine flat. To see this, a nonconstant linear derivative along the radical would pair its zeroes with ones, giving zero mean sign. Here the mean sign is 1/2, so the quadratic is invariant under the radical. On the quotient by its radical the squared mean sign is 2^{-rank}, by expanding the square as a sum over translations and using character cancellation off the radical. Its rank is therefore two, and it equals one on exactly one of the four quotient points.

The intersection of these m affine flats is one point, the preimage under Phi of the all-zero block tuple. Their 2m normal covectors are independent, since the intersection has codimension 2m. The polar form of the indicator of a codimension-two flat is the alternating product of its two normal covectors, obtained by writing the indicator as the product of the two affine tests. The sum of the m indicator polars therefore has rank 2m in the basis of all their normals. It lies in the original span restricted to U. The generic polar rank is at least the rank of this specialization, giving the result. This includes presentations attaining minimum common-radical codimension without requiring an affine lift of visible points.
