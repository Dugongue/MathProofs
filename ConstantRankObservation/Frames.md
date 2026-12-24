# Intrinsic recovery of every visible label

This completes the mixing and ideal arguments for [Theorem 1](Supports.md). The issue is that a change of observed coefficients can move different subspaces simultaneously. We first recover their positions, then their internal frames.

### Recovering labels successively

Fix an observation $`H`$. Write $`R\subset H\otimes P`$ for its stack relation space. Among remaining visible labels take the least dimension $`d`$, and among that dimension the greatest weight $`u_D`$. For any $`d`$-plane $`F`$ the model formula gives
```math
 \dim(R\cap(F\otimes P))=\sum_{E\subseteq F} u_E .
```
In particular there is a unique $`F`$ with this dimension at least $`u_D`$, namely $`D`$. Its intersection is $`N_D(U_D)`$ and the span of all contractions of that intersection is $`P_D`$.

For regularity close the graph of this choice on the orbit in the product with the Grassmannian. Its projection is proper, and the indicated kernel bound is a closed condition. At a model point in the closure the geometric fiber is a singleton. A vertical tangent $`L:D\to H/D`$ must satisfy
```math
 (L\otimes 1)r\in\operatorname{im}\big(R\to (H/D)\otimes P\big)
 \quad\text{for every }r\in N_D(U_D).
```
This follows by lifting the kernel on the rank chart, or by differentiating the rank minors at equality. Projection to $`P_D`$ kills the right-hand space and fixes the left side. Since a nonzero $`r`$ has coefficient support $`D`$, one has $`L=0`$.

We will use the following elementary incidence argument throughout. A proper projection from a reduced graph closure onto a reduced base, surjective by density, is finite locally near a point with a finite fiber by upper semicontinuity and [properness with finite fibers](https://stacks.math.columbia.edu/tag/02LS). A single geometric point with zero tangent is a reduced point by Nakayama's lemma. The finite direct image algebra is then generated as a module by its unit near that point, again by Nakayama. The resulting surjection from the structure sheaf is injective by reducedness and surjectivity on points. This proves a local isomorphism. The same argument applies to closures of finitely many orbit graphs together if their model fibers are the same.

Consequently the chosen label, its kernel space and its contraction span are regular locally, using constant-rank minors on the latter two maps. Replace $`P`$ by $`P/P_D`$ and $`R`$ by its image. This removes precisely the chosen label on the orbit and at the models. The ranks agree there, hence the construction is regular in the corresponding open chart of the reduced closure. Repeat until no label remains. This argument never has to separate colliding equal-dimensional labels by specialization of a guessed basis.

For abstract equivalence even between different observations the smallest dimension supporting a nonzero relation, and the maximum intersection dimension at that size, are intrinsic. Thus the globally distinct weights within that dimension recover the label name. Repetition recovers the list, including the case of zero relation space.

### Recovering the internal frames

For a recovered block use a local frame of $`N_D(U_D)`$, contract to its target span and take the kernel of the resulting quotient $`D^*\otimes U_D\to P_D`$. This recovers $`A_D(S_D)`$ and hence, after a domain frame, the original marked tuple. These are the regular presentation changes of Theorem 1.

For this paragraph work in its $`d`$-dimensional coefficient space. Off the marked projective points the kernel dimension of $`A_D(z)`$ is at most $`s`$. At $`[c_j]`$ it is exactly $`b_j`$, since the core there is injective. Track the ordered points and all joining projective lines on the actual orbit, closing the graph in the projective incidence varieties. We justify that none coalesce over a model point.

On a joining line each full source minor of the matrix of linear forms is divisible by the two point factors with their specified weights. Indeed at either point that many source columns can be made zero by constant basis changes. The divisibility persists in the closed graph, by using a local frame on the moving line and the closed condition of divisibility of binary forms by a fixed-degree varying product. This condition is closed since multiplication by a nonzero form has constant full column rank. At collision the orders add. But on **every** line through a model mark of weight $`b`$ some full source minor has order exactly $`b`$. The other summands are injective at the mark and the derivative on the vanishing summand along that line is injective modulo their images. Independent pivot rows give the assertion. The greatest weight is forced to its own point, and no other can collide there. Descending through the weights forces all the points. The joining lines are now unique.

Infinitesimal motion of a marked point at fixed tuple would induce zero from the kernel to the cokernel by the rank bound at equality. On its vanishing marker summand the induced map is tensoring by that tangent modulo $`k c_j`$, forcing zero tangent. Joining lines of distinct points then have no motion either. The incidence argument gives regular recovery. In particular, after undoing the ordered projective frame, mixing on that label is scalar.

With these points fixed their kernels recover the marker sources and the spans of all images of those sources recover their targets. The quotients give exactly the original core system. Straightening the first two arrows and then the pair and tie coordinates as in Theorem 1 recovers the representation up to vertex changes. All choices on minor charts preserve its orbit. In the model one can use the prescribed bases throughout.

### Orbit and ideal statements

On every relevant model the recovery maps are regular near it on the reduced reference closure. The recovered representations there lie in the corresponding product of orbit closures since this holds on the dense orbit. The same applies to a finite union, using its union of products. Conversely, independent visible changes lift, while invisible factors are equivalent to fixed surjections. This proves the equivalence and degeneration assertions, including the comparison of isomorphism types on different observation spaces.

For the ideal statement it is important to apply the recovery to schemes. Pull the reduced target closure back to the model parameter space, without reduction. On this inverse image the recovered flags and frames agree with the prescribed model constructions, up to regular group changes. To see this also in nilpotent directions, the fixed labels satisfy the rank incidence identically on the entire model family. On a rank chart the incidence with a fixed tensor has at most one lift of its recovered plane through any square-zero extension because its vertical tangent kernel is zero. Induct through the nilpotent ideal of the inverse image, using the reduced equality first. This applies successively to each quotient label, and to the marked points by their rank bounds, with joining lines then forced. Equivalently one can use uniqueness over local Artin test rings. All subsequent kernels, images and quotient frames commute with these base changes by the pivot formulas.

Thus equations of the visible product closure vanish on the scheme inverse image, giving one ideal inclusion. A variable basis change preserves invariant ideals because the group times the reduced invariant variety is reduced over $`k`$ and the inverse change is regular as well. For the opposite inclusion every equation of the target closure vanishes on the visible product orbits times the unrestricted hidden parameters, hence on their reduced closures. Products with the unrestricted affine factors are reduced. For a finite union use the same argument on each included product. This proves equality on the original representation spaces, and arbitrary parameter substitutions now preserve it. In particular no commutation of inverse image with taking a scheme union is assumed.
