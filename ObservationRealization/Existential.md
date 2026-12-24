# General moving observations with hidden witnesses

[Theorem 22](Incidence.md) classifies closed diagrams. With finitely many hidden affine coordinates one obtains an intrinsic criterion that does not assume closedness or even an initial presentation by equations.

For each $`0\le j\le n`$ prescribe a predicate $`P_j(x,H;R)`$ on all commutative $`k`$-algebras, including zero, where $`x\in R^b`$ and $`H`$ is a direct summand of $`R^n`$ of constant rank $`j`$. Use $`n\ge3`$ and algebraically closed $`k`$. Products of points have their usual coordinatewise meaning. For the subspace coordinate one may choose any idempotent matrix with the given image in each factor and take their product. This is independent of choices: two idempotents $`E,F`$ have the same image exactly when $`EF=F`$ and $`FE=E`$. Constant rank is preserved by products since for an idempotent rank $`j`$ is equivalent to characteristic polynomial $`t^{n-j}(t-1)^j`$, as can be checked in residue fields and local adapted bases.

**Theorem 23.** The following are necessary and sufficient.

1. Every test through dimension two passes.
2. Passing restricts on flags, for all base algebras.
3. Passing is preserved by change of receiving algebra, including arbitrary specialization, and by set-indexed products of passing points of each fixed rank, including the empty product.
4. Every passing point over a directed colimit comes from a passing point at some stage.

The realization is one finite-dimensional affine-linear system $`T(x,y)`$ with one finite tuple of hidden coordinates $`y`$ of fixed length and one reference. A test passes exactly when there exists $`y`$ over the **same algebra** for which the observation on $`H`$ is isomorphic to the reference observation. Strict and full equivalence agree even for each completed input. All individual matrices and stacks have maximal possible ranks everywhere, all pencils are equivalent, and the low-dimensional tests have strict equivalences over every base. The system is split affine in all parameters.

### Necessity

The low-dimensional and strict restriction conditions give (1) and (2). Transport the witness and strict changes along a ring map. Take products of witnesses and strict invertible matrices, including their inverses. For directed descent, lift $`x`$, a projector onto $`H`$, the witnesses and the strict changes and inverses using finitely many entries. The identities for the projector and its characteristic polynomial, the inverse equations, and equality of the systems on the projected coordinate vectors are finitely many equations. They hold at some common stage. This proves necessity, including for nonfree summands.

### Hidden equations on the projector spaces

For $`j\ge3`$ pull the predicate back to the affine scheme of pairs $`(x,E)`$ where $`E^2=E`$ has the indicated characteristic polynomial. It satisfies the second row of [Theorem 15](Witnesses.md). For finite witnessing, if $`(x,E)`$ passes in the colimit, descend the passing image point by (4) and choose a projector $`F`$ there. Independently lift $`E`$ and its finite defining equations. At a further common stage enforce equality of the $`x`$ coordinates and the equations $`EF=F`$, $`FE=E`$, which hold in the limit. Thus the lift of $`(x,E)`$ passes. The other axioms are immediate.

We obtain finite equation lists $`F_j(x,E,w)=0`$ with existential coordinates $`w`$. Include the projector and characteristic polynomial equations in each list. The lists need not come with any compatibility between their witnesses.

### A common closed refinement

Use one hidden affine block for every $`d=3,\ldots,n`$ consisting of $`E_d,w_d`$, and add selector coordinates $`a_d`$. For an observation of rank $`j\ge3`$ impose
```math
 a_d^2=a_d,\qquad a_d a_e=0\ (d\ne e),\qquad
 \sum_{d=3}^n a_d=1,\qquad a_d=0\ (d<j),
```
and for every $`d\ge j`$ impose
```math
 a_d F_d(x,E_d,w_d)=0,\qquad
 a_d(I-E_d)|_{\mathcal H_j}=0 .
```
The second equation is a vector bundle map vanishing, hence closed without choosing a frame of the moving plane. At ranks below three impose no equations. These are closed incidence-decreasing subschemes in the enlarged affine parameter space times the Grassmannians. When passing to a smaller rank any newly relevant block was previously switched off, and containment in the selected larger summand restricts. All inclusions hold as schemes.

If the original input passes, take $`a_j=1`$ and a projector onto $`H`$ with its witnesses. Conversely split the base by its finite orthogonal idempotents into the rings $`a_d R`$. On each nonzero selected piece the completed equations certify a passing $`d`$-plane containing the observed one. These form a flag since nested summands with projective ambient quotients have projective intermediate quotient, as follows by splitting the surjection of ambient quotients. Restrict and then combine by finite products. The zero algebra is covered by the empty-product condition. This proves exact equivalence with existence of a completion. Apply Theorem 22 to the common closed refinement.

### Field points alone

**Corollary 24.** On $`k`$-points of the affine space times the Grassmannians the possible existential profiles of this form are exactly the **constructible** subsets at each level, containing the whole first three levels $`j=0,1,2`$ and decreasing under incidence.

Necessity follows by projecting the equations of strict equivalence with inverses and the hidden coordinates, using [Chevalley's theorem](https://stacks.math.columbia.edu/tag/054K). Sufficiency uses the same projector construction. The inverse image of any prescribed constructible locus in the affine projector scheme is a finite union of sets given by equations and nonvanishings. Use a witness $`u`$ and $`ug=1`$ for a nonvanishing, and orthogonal idempotent selectors for the finite alternatives. Over a field exactly one alternative is chosen. The common closed refinement and Theorem 22 now apply. The ring-valued criterion of Theorem 23 is stronger than this field-point conclusion.

### Without witnesses

**Corollary 25.** For predicates on all algebras as above, replace condition (4) of Theorem 23 by reflection along injective changes of algebra. Together with (1)–(3) this is equivalent to realization by a closed diagram as in Theorem 22, with no hidden coordinates.

On the affine rank-$`j`$ projector presentation, the pullback is a closed equation functor by [Theorem 5](Laws.md). Its ideal is finitely generated since the presentation is Noetherian. The map from projectors to the Grassmannian has regular local sections by coordinate complements. Pulling back the closed schemes by those sections gives the desired local equations. On overlaps the predicates agree over all algebras, hence the ideals agree by applying the tests to their own quotient rings in affine charts. They therefore glue, and the flag inclusions hold scheme-theoretically for the same reason. For a test not lying on a single chart, take a finite principal open cover of its affine source refining the chart cover. Passing on the cover gives passing over the product of the localizations, hence over the original algebra by injectivity into that product and reflection. Conversely closed equations reflect along injections because membership is vanishing of the pulled-back ideal in the receiving ring. They are stable under arbitrary products, as is seen by using the affine projector presentation. This proves the claim.
