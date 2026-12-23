# 5. Universal affine schemes inside the nullcone

For each $r$ give three spaces of dimension $2r$ their standard alternating forms, or independently the split quadratic forms. Work over any algebraically closed field. Use the full isometry groups with the quadratic convention in characteristic two. In the primal halves put

$$
u_r=\sum_{i=1}^r e_i\otimes e_i\otimes e_i,\qquad
Y_r=\overline{G u_r}.
$$

**Theorem 5.1.** This one orbit closure per size has the following properties.

1. All positive-degree homogeneous invariants vanish throughout $Y_r$.
2. Its least set-theoretic defining degree is $\exp(\Theta(r^2))$.
3. Every affine scheme presented by a division-free arithmetic circuit of size $s$ is an exact affine-linear section of some $Y_r$ with $r=O(s+1)$. Nilpotents are retained.
4. There are parallel affine lines cutting out respectively a single point of length $B$ and $B$ distinct simple points for $B=\exp(\Omega(r^2))$ at the sizes of the five-slice construction.
5. In characteristic zero the prime ideal in the purely symplectic case is the sum of the ordinary ambient border-rank ideal and the isotropy quadrics. With full orthogonal modes the same sum defines a reduced scheme, allowing the additional flattening minors of §4.2.

Here circuit size counts inputs, gates, wires and outputs. The degree assertion concerns defining a specified orbit closure by arbitrary polynomials. Invariant separation of points from zero cannot do this.

## Proof

Scaling the first primal half by $t$ and its dual by $t^{-1}$ sends $u_r$ to $tu_r$. Thus every positive-degree homogeneous invariant vanishes at $u_r$, hence on the closure. In fact every point is conjugate to one in the primal halves, so every orbit in $Y_r$ has zero in its closure.

Let $B_r(E)$ denote the reduced locus of border rank at most $r$ in a three-factor space $E$. The ordinary orbit closure of $u_r$ in its primal $r\times r\times r$ space is all of $B_r$ there. Indeed its rank parametrization uses three arbitrary $r\times r$ matrices of columns and invertible triples are dense. Under slotwise linear maps border rank cannot increase, by the rank parametrization and passage to closure. Consequently inclusion into larger spaces followed by projection gives an exact scheme section of these reduced loci, by the ideal argument of Proposition 4.1.

It follows that, as a set, $Y_r$ is the full ambient $B_r$ subject to isotropy of all three column spaces, with total singularity for quadratic modes. One inclusion follows by closedness. For the other move the column spaces into primal halves and project. Moreover the inclusion

$$
k^5\otimes k^r\otimes k^r
\ \longrightarrow\ (k^r)^{\otimes3}
\ \xrightarrow{j}\ (k^{2r})^{\otimes3}
$$

for $r\ge5$ pulls $I(Y_r)$ back **exactly** to the five-slice border-rank ideal, by the two consecutive retractions. This last statement is valid in positive characteristic without invoking any decomposition of group representations.

The input from [D. Ganz, *Five slices, sharp defining degree, and universal affine schemes in tensor border rank*, Theorems 1.1–1.3](https://hexagonmath.org/2612.05634v1) is the exponential set-theoretic lower bound in format $5\times r\times r$, the exact affine circuit sections in that format and the pair of line sections with the stated lengths. Restriction cannot increase total degree. Composition of affine embeddings pulls back the ideals in succession, giving the three transfers, including the length assertions. Padding in the source theorem allows $r\ge5$. In fact the realizing affine spaces lie entirely in a fixed linear subspace contracted to zero by the same one-parameter subgroup.

For the upper bound the ambient rank parametrization has $6r^2$ scalar parameters and degree three. Its image closure has degree at most $3^{6r^2}$. One way to see the bound is to intersect the image with a general complementary affine plane of codimension its dimension $m$. The $\deg B_r$ points lie in the constructible image and have fibers of dimension $6r^2-m$. A general affine slice of the parameter space of codimension $6r^2-m$ meets each of these finitely many fibers in a nonempty finite set, so affine Bézout bounds the count by $3^m$. For a point outside the image closure, project its projective closure to dimension $m+1$ from a general center at infinity. The center can be chosen disjoint from the closure and the directions from the point to the closure, a set of dimension at most $m$. The image is a hypersurface of degree at most the original degree missing the projected point. Pulling back gives a separating equation. If the ambient border-rank locus is full there is nothing to separate. Adding the quadratic isotropy or total singularity equations proves the upper bound.

Finally in characteristic zero every translate of a pulled-back ordinary equation in Theorem 4.2 vanishes on the whole ambient $B_r$ by functoriality. Conversely the ambient ideal vanishes on $Y_r$. This proves equality of ideals with the extra equations specified there. The orthogonal flattening minors already vanish on $B_r$, so they may also be omitted from this particular sum. The purely symplectic group is connected, which gives primality in that case.

## Further consequences

At a point on the primal five-slice section every family of polynomial local ideal generators restricts to a local generating family below. Thus any lower bound for the number of linearly independent high-degree members required in every such family transfers to $Y_r$ at the embedded point. Independence of restrictions implies independence upstairs, and degree upstairs can only be larger. This applies to the local generator bound of Theorem 1.3 of the cited paper.

The same two retractions split the graded Koszul homology of the five-slice coordinate ring off that of $Y_r$, as in §4.1. Thus even though invariants are constant on this closure, the equations and their higher relations retain the complexity of the ordinary sections.

## 5.2 One group, one ordered cubic tensor

**Theorem 5.2.** The degree and universality assertions already hold with one group acting diagonally on the three slots of a single ordered tensor. The ambient space is $H(L)^{\otimes3}$, where $L=E_1\oplus E_2\oplus E_3$ and $\dim E_i=r$. Take the orbit closure of

$$
z_r=\sum_{a=1}^r e_{1a}\otimes e_{2a}\otimes e_{3a}
$$

under one symplectic or full split quadratic group of dimension parameter $6r$. The tensor is ordered, with no symmetrization.

In fact this closure is exactly the ambient border-rank-at-most-$r$ locus subject to total isotropy (total singularity in the quadratic case) of the **sum of the three supports**. Use the column equations of §4 on the horizontal concatenation of all three flattenings, so that cross-slot pairings are included.

Necessity follows by closure. Conversely put the sum inside a maximal isotropic half, then move that half to $L$. Projection puts the tensor in the ordinary border-rank locus on $L^{\otimes3}$. In the parametrization by $r$ triples, the $3r$ vectors are generically a basis of $L$. Every such basis is obtained by one general-linear change of $L$, which lifts. Density gives the entire border-rank locus there. This proves the set equality. The same parametrization bound as above uses $18r^2$ parameters. A single hyperbolic scaling contracts the entire primal space.

For the exact linear section, include $E_1\otimes E_2\otimes E_3$ and project each slot back to its own summand. The image of the orbit closure under this projection has border rank at most $r$, and the entire smaller locus embeds by the preceding paragraph. The two ideal pullbacks again split. Thus all the five-slice transfers, including nonreduced sections, survive the use of one group.

In characteristic zero the ideal is generated by the ambient border-rank ideal together with the concatenated column equations and the linear pair contractions within a tensor. Indeed the proof of Theorem 4.2 now uses $3d$ copies of a single space in polynomial degree $d$. The simultaneous permutation group permutes the $d$ triples. A paired insertion in different triples gives a column equation times a monomial. An insertion within one triple gives a **linear** contraction of two slots times a monomial. This accounts for the linear generators. They vanish since the combined support is isotropic. In the orthogonal case alternation on $3r+1$ slots gives equations already in the ambient border-rank ideal, since any tensor of rank at most $r$ lies in the cube of a space of dimension at most $3r$. After quotienting by insertions and those alternations the same top-generation argument applies, now with top weight $3d$. The top of the vanishing ideal is the pullback of the ordinary border-rank ideal on $L^{\otimes3}$, and its translates belong to the ambient border-rank ideal by projection. This proves the formula with the linear contractions included.

## 5.3 Exact depth after identifying the three groups

The direct-sum device has a separate quantitative property. Start with arbitrary ordered tensors on independent spaces $E_i$, place their slots in the respective summands of $L=\bigoplus_i E_i$ and use one hyperbolic group on $H(L)$. The least maximum depth of §3 is unchanged over any field.

Indeed independent maps lift by direct sum without increasing depth. Given a common witness $u$ over $k((t))$ of depth $b$, let $L_i$ be the saturation of $u(E_i)$ in the standard power series lattice, that is, the intersection of the generic subspace with that lattice. The output tensor is in the tensor product of the $L_i$ by the direct summand argument of §3. Its special support in position $i$ lies in $\bar L_i\cap E_i$. Choose an integral isomorphism from $L_i$ to the standard lattice on $E_i$ reducing to the identity on this intersection. It exists by completing and lifting bases. Compose with $u|_{E_i}$ to obtain the independent witness. The upper pole bound follows by integrality of the chosen isomorphism on $L_i$, since $t^b u$ maps the original lattice into $L_i$. The inverse bound follows by restricting $u^{-1}$ to $L_i$, since $t^b u^{-1}$ maps $L_i$ into the original lattice on $E_i$. Thus no depth is lost even though the padded witness acts simultaneously on every slot.
