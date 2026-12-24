# Arbitrary observation rules on a single tensor

Keep the conventions of [Theorem 1](Reflection.md). A tuple is the linear map $`z\mapsto D(z)`$ from its coefficient space to a matrix space. Its full equivalence group allows arbitrary changes in all three spaces.

**Theorem 2.** Give each of $`n`$ observers one coefficient coordinate and make two further coordinates public. For each nonempty subset $`D`$ prescribe an independent quiver representation space, or a tuple of $`2|D|`$ endomorphisms acted on by simultaneous conjugation. There is a single affine-linear embedding of their product into rectangular matrix tuples with $`n+2`$ slices. For **every** coalition $`C`$, restrict to its coordinates and the two public ones.

* Equivalence is exactly isomorphism of the data indexed by $`D\subseteq C`$. Degeneration is exactly their independent degeneration. Both assertions hold even with arbitrary mixing of the observed coefficients.
* For any fixed reference product point the inverse image ideal of the observed orbit closure is the sum of the extended orbit ideals on those visible factors. The same conclusion applies after arbitrary polynomial substitution into the source. More generally a finite union of target closures gives the ideal of the union of the corresponding visible product closures before substitution.
* Any restriction of dimension at most two, including oblique planes, is constant up to equivalence across the entire family.

Here and below a factor can be omitted. In the single-factor case on its full coefficient space the comparison of germs up to smooth factors survives full coefficient mixing.

**Theorem 3.** Let $`\pi_i:H\to H_i`$ be any finite list of surjections with $`\dim H_i\ge1`$. With three public coordinates, the same assertions about equivalence, degeneration and ideals hold for **every linear subspace** $`L\subseteq H`$ at once. Observe $`L`$ together with the public coordinates. The visible factors are exactly those with $`\pi_i(L)=H_i`$. Factor $`i`$ can carry $`2\dim H_i`$ endomorphisms or a quiver. Again every two-dimensional restriction is constant up to equivalence.

### Building the tuple

In Theorem 2 use the projection onto the public plane and the coordinates indexed by $`D`$. In Theorem 3 write $`A=k^3`$ for the public space and extend each projection by a surjection $`\rho_i:A\to k^2`$ with pairwise distinct kernel lines. Take the direct sum of tuples from Theorem 1 precomposed by these maps. Each individual coefficient dimension is at least three. The embedding is split since each projection is onto. We add constant scalar blocks below.

Fix any allowed observation space $`R`$. Each resulting projection has rank at least two. Call its kernel $`K_i`$ and write $`E_i=K_i^\perp\subseteq R^*`$. Visibility means the projection still has full original rank. Hidden tuples are constant by Theorem 1 since their coefficients range in a proper subspace. In Theorem 3 the $`K_i`$ are distinct by restriction to $`A`$. In Theorem 2 a visible block has distinct kernel from every other visible block, although collisions with hidden ones can occur.

### Recovering the visible factors with coefficients fixed

Write $`V_0`$ for the total target of the stack and $`B\subseteq R^*\otimes V_0`$ for its image. For each active block $`i`$ the column space $`B_i`$ lies in $`E_i\otimes V_i`$. In a hidden block it is this whole space. In a visible block it is the copy of $`W_i`$ of Theorem 1. For each nonzero vector in the annihilator of $`W_i`$ in $`E_i^*\otimes V_i^*`$ its components are $`N_j u`$ with $`u\ne0`$. They are independent by injectivity of every $`N(c)`$. Their collective span as $`u`$ varies is $`V_i^*`$ since the quotient row is onto.

The following extraction also allows scalar blocks, for which $`E_i`$ is a line and $`B_i=E_i\otimes V_i`$. For each distinct label $`E`$ define
```math
 M_E=\sum_{z\in E^\perp}\operatorname{im}D(z)
      =\bigoplus_{E_j\not\subseteq E}V_j,\qquad
 Q_E=V_0/M_E .
```
The equality follows because every nonzero effective combination is onto. Within $`Q_E`$ the desired summand is
```math
 V_{=E}=\bigcap_{F\subsetneq E} \operatorname{im}(M_F\to Q_E)
       =\bigoplus_{E_j=E}V_j ,
```
where $`F`$ runs over the distinct proper members of the list contained in $`E`$. An empty intersection is the entire quotient. Indeed the intersection removes each proper summand using its own label, and retains every summand with label $`E`$.

Project $`B`$ to $`R^*\otimes Q_E`$ and intersect with $`E\otimes V_{=E}`$. This gives precisely the columns of the blocks with that label. Take their annihilator inside $`E^*\otimes V_{=E}^*`$. Hidden blocks contribute zero. For a visible label the support in $`V_{=E}^*`$, meaning the span of all contractions with elements of $`E`$, is exactly the one visible dual target. Regarding the annihilator in this support recovers the stack of the $`N_j`$ up to its domain frame, hence the original data by the quotient and kernel charts of Theorem 1.

All operations are regular locally on the reduced reference closure near any model point in it. At each step the ranks on the actual orbit and all model points agree by the displayed direct sums. Larger minors vanish by density and the required lower rank is open. Thus images, intersections, annihilators and frame choices are regular on pivot charts, successively, also on a finite union. The recovered factors on the orbit belong to the reference orbits up to frame. Therefore every equation of their product closure pulls back to zero on the reduced target closure in these charts. Restriction to the model gives the required inclusion of ideals, since changing frames preserves invariant ideals even for variable frames. For a union use equations of the union of products. Conversely the visible product orbits lift by block basis changes with all hidden blocks equivalent, so vanishing on their reduced closures gives the reverse inclusion. Outside the relevant closed sets the localized ideals are units. This proves ideal equality and orbit reflection with fixed coefficients.

### Allowing arbitrary mixing on each observation

Choose a basis $`f_j`$ of the full coefficient dual, and mark all its members and all $`f_j+f_l`$ with $`j<l`$. Choose the basis so these marked forms are nonzero and pairwise nonproportional even on the public space. This is a finite intersection of nonempty open conditions. Each pair of formal markers is independent before restriction, and an invertible change can send it to two forms independent on the public plane or three-space. For a single block without public coordinates one just uses the full space. Add a scalar matrix block $`\ell I_{b_\ell}`$ for each mark with distinct positive sizes. The marks stay distinct on every observation in question.

For fixed observation let $`r`$ be the generic matrix rank. On the orbit and every model the greatest common divisor of all $`r`$-minors is, up to scalar,
```math
 \prod_\ell \ell^{b_\ell}.
```
Indeed away from the scalar hyperplanes the other rank losses have codimension at least two. At a generic point on a scalar hyperplane only the marked block vanishes and some maximal minor has exactly the indicated order. This argument works as well for the doubled tuples below, using doubled sizes and generic ranks.

On the reduced full orbit closure take the reduced closure of the graph on the orbit recording these ordered projective forms. Projection is proper and onto. Divisibility of every $`r`$-minor by the indicated product persists there, since divisibility by a varying nonzero form of fixed degree is a closed condition by coefficient linear algebra. At a model point the degree is exhausted, and the number of distinct factors equals the number of marks, forcing distinct lines and their unique ordering. Along a marked line all minors of order $`r-b_\ell+1`$ vanish by divisibility by $`\ell`$ on the orbit. At a model some such minor has order exactly one, by using one pivot from this block and all the remaining generic pivots. A vertical tangent $`\ell+\epsilon p`$ would have to divide this fixed minor $`\ell Q`$ modulo $`\epsilon^2`$, whence $`\ell\mid p`$ since $`\ell\nmid Q`$. These divisibility equations hold scheme-theoretically on the reduced graph by local polynomial division. Thus every geometric fiber at a model point is a single reduced point.

By upper semicontinuity of fiber dimension and [properness with finite fibers](https://stacks.math.columbia.edu/tag/02LS) the map is finite locally there. Nakayama's lemma makes its structure algebra generated by one as a module near that point, and reducedness of the base and surjectivity give injectivity. Hence the marks are recovered regularly. On a finite union use the same graph construction over the individual orbits together.

Pick basis forms among the restricted $`f_j`$. Their lines and the marked sums with the first fix their relative scalars regularly on local charts. This recovers the mixing up to scalar, which can be absorbed by matrix equivalence. Undo it locally. On actual orbits this returns the fixed-coefficient problem, hence by density the preceding recovery and ideal proof applies. At model points one can normalize the recovered frame to be the identity. In fact locally the full closure is the product of a projective frame chart with the strict closure near the models. Mixing by the chosen lift supplies the inverse, with identities on dense orbit sets extending by reducedness.

For the single fully observed block the strict rectangular closure also splits locally. The images of the tuple on each marked hyperplane span the whole target except its matching scalar summand. Intersect these spans to recover the core target. In $`B`$ the projection onto the scalar quotient is exactly the direct sum of the marked line spaces with their multiplicities. The kernel is the core column space. On a target splitting chart the remaining freedom consists of graphs from those marked spaces into the core column quotient. All such graphs occur. For each mark the projection $`\ell\otimes V\to (Z^*\otimes V)/W`$ is onto by injectivity of $`N(\ell)`$, so changing the lift of its target block gives any graph. The target configuration is a smooth flag chart (the scalar quotients give independent quotient directions), and the injective stack has a free source frame. These local affine and frame factors give the claimed comparison with the core, using the same rank-open and density argument. No marker source splitting is required.
