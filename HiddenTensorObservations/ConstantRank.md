# Hiding the frame as well as the data

The scalar marks in the simultaneous observation proof distinguish some coefficient hyperplanes by rank. For one fully observed system even these exceptional ranks can be eliminated.

**Theorem 13.** For every finite quiver of fixed dimensions and every $`h\ge3`$ there is a split affine embedding of its representation space into $`h`$-dimensional spaces of rectangular matrices, presented by ordered bases, such that

1. **every nonzero matrix is surjective**, and the common kernel is zero,
2. the restriction to any $`l`$-dimensional coefficient space, $`1\le l<h`$, is the universal evaluation tuple with fixed extra zero columns, independent both of the parameters and of the subspace up to a coefficient basis,
3. full tensor equivalence, even with arbitrary mixing, reflects exactly quiver isomorphism. The inverse image of each orbit closure has exactly the original ideal, with the corresponding local singularity type up to smooth factors.

The square symmetric and alternating versions have constant rank on every nonzero combination as well, of twice the rectangular target dimension. All single-system transfers to forms and algebra laws above apply. The associated uniform bundles retain orbit classification even when projective changes of the base are allowed. The constant-rank assertion concerns the coefficient matrices or polar forms, not arbitrary directional derivatives of a higher form.

### Put the markers before the two changes of presentation

Use the quiver pair $`X,Y`$ at the end of [Reflection](Reflection.md), so $`X`$ is a fixed diagonal matrix. Let $`S`$ have its size $`s`$ and start with the arrows $`A_1,A_2`$ into $`S^2`$ and $`A_3=(X,Y)^{\mathsf t}`$ in column notation, with higher arrows zero. The notation means $`A_3(v)=(Xv,Yv)`$. On the coefficient space of this initial tuple take $`h+1`$ points $`[c_j]`$ in projective frame position, with all coordinates nonzero and
```math
 c_{j1} I+c_{j3}X\quad\text{invertible for every }j .
```
These are finitely many open conditions attainable over the infinite field. Thus $`A(c_j)`$ is injective throughout the family.

Choose pairwise distinct integers $`b_j>s`$. At point $`[c_j]`$ add the summand with source $`k^{b_j}`$, target $`(k^h/k c_j)\otimes k^{b_j}`$ and value at $`z`$ given by
```math
 u\longmapsto (z\bmod k c_j)\otimes u.
```
Call the enlarged tuple $`\widetilde A`$. These markers lose rank at **points** in this initial presentation. They will be carried through both changes of presentation.

### Recovery and the local product at the initial stage

Outside the marked points the kernel dimension of an individual matrix is at most $`s`$, and at the marked points it is exactly the corresponding $`b_j`$. Track the ordered projective points on the full orbit by closing the graph in a product with projective spaces. The graph also records a frame on the orbit. A concern is that two points might coalesce on passage to a closure. We exclude this as follows.

At an actual orbit point the kernel spaces at all the marks are independent. For each subset of marks the common target map on the sum of their source spaces at a variable coefficient $`z`$ has those individual linear factors in the following sense. Every minor of order equal to the full source dimension vanishes to order at least $`b_j`$ at $`c_j`$ by column expansion. To control collisions, use also the following line restriction argument.

Take any two marked points and record the projective line joining them in the graph. On that line every full source minor is divisible as a binary form by the two point factors with their respective exponents. This holds on the graph closure by closedness of divisibility, including a double point with added exponents, using a local frame of the line. At a model point, along **every** projective line through a mark of size $`b`$ some full source minor has order exactly $`b`$ there. The original block and all other markers are injective there. In the marked summand a nonzero tangent to the line gives an injection on all its $`b`$ columns modulo its zero value. Choose independent pivot rows in each summand. Thus a collision at that mark cannot have combined weight greater than $`b`$.

The largest marked point is forced first by its kernel dimension. No other can coincide with it by the line argument. Descending induction forces all points and all joining lines uniquely. A vertical tangent moving a point must keep the matrix rank at most the full source dimension minus its weight. The induced map from its kernel to cokernel is therefore zero by the pivot chart for a determinantal locus. In the marked summand this is precisely tensoring by the tangent modulo $`k c_j`$, which forces zero tangent. Joining lines of distinct points then have no vertical motion. The proper projection is a local isomorphism by the finite-fiber and Nakayama argument in [Observations](Observations.md). Undo the regular projective frame. The scalar ambiguity is absorbed by a change of basis. This gives the same frame product for full mixing as before.

With coefficients fixed, the kernel at each marked point recovers its source and the span of the images of that source under the whole tuple recovers its target. The obtained subspaces have constant ranks at models and on the orbit and form independent sums. Taking the quotients gives the original tuple. This proves ideal recovery by the regular chart and lifting argument, including finite unions.

For the smooth comparison straighten these source and target subspaces on their smooth configuration charts. Their diagonal maps are arbitrary choices of isomorphisms from $`(k^h/k c_j)`$ tensored with the recovered source to the recovered target, an open frame condition. The remaining off-diagonal maps go from the original source to the marker targets. For one marker with tuple $`T`$ they arise from splitting changes as the image of
```math
 (B,C)\longmapsto (T_i B-C A_i)_i .
```
This map is injective at all corresponding core models. Indeed $`C`$ is determined on both summands by $`C A_1=T_1B`$ and $`C A_2=T_2B`$. If $`h>3`$, then $`T_4 B=0`$ forces $`B=0`$. If $`h=3`$, substitute into $`C A_3=T_3 B`$ and use $`c_1 T_1+c_2 T_2+c_3 T_3=0`$. Independence of the two target directions gives $`B(c_1 I+c_3X)=0`$, hence $`B=0`$. The same holds throughout the respective orbits. The off-diagonal freedom is therefore a vector bundle in this rank chart. On the actual orbit the entire image occurs by the splitting changes. Taking its closure locally gives that vector bundle over the original closure, with the configuration and frame parameters free. This proves the smooth comparison.

### Reflection removes the rank drops

Apply both changes of presentation of Theorem 1 to $`\widetilde A`$. They commute with coefficient basis changes up to inverse transpose on the relevant coefficient index. Indeed changing the stack by $`g\otimes I`$ induces the quotient change, and the coordinate inclusions transform by $`g^{-1}`$ in that quotient. Dualizing and taking the next kernel has the same frame interpretation. Thus the exact-sequence charts compare full orbits and their closures too.

The construction is a direct sum on the core and the constant marker summands. In every marker the first two inclusions have independent images since $`c_j`$ is not supported on the first two coordinates. Each nonzero stacked source vector therefore has at least two independent components, as for the core. This proves the injectivity of every $`N(c)`$ and the full restriction property of Theorem 1. The marker summands of the final tensor are constant so the core still gives the affine left inverse. The resulting tuple has no rank drop at all off zero.

For doubling simply use the proof of [Congruence](Congruence.md) with no external scalar markers. The active block now includes the reflected markers. The disjoint-image tests there and in [Forms](Forms.md) hold because the first two maps are injective. The two generic kernels still span the source. For full mixing one may first recover the intrinsic rectangular system in the doubled orbit, since every independent pair of directions works, and then use the full rectangular orbit comparison just proved. The freely varying complementary block and the translation rank arguments are unchanged. The single-form and algebra incidence arguments apply once the polar rank exceeds $`h`$. This is ensured by enlarging the marker multiplicities.

Finally the bundle on projective coefficient space has the same restriction and cohomology formula of [Bundles](Bundles.md), using the new source and target dimensions. The dual evaluation presentation recovers the tuple up to basis changes, functorially also under projective pullback. Thus even projective equivalence of these bundles reflects exactly the original quiver isomorphism. The unrestricted deformation assertion of Theorem 6 is only made there for its specified unmarked ranks.
