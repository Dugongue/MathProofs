# What has to come back through a translation?

## 1. A test for arbitrary systems of witnesses

Let $\mathcal C$ be a small category of contexts and allowed changes of context. Examples include a test ring, a problem instance, a time horizon, or a combination. A system of witnesses is a covariant functor $X$ to sets. Use the opposite category when the changes act by restriction. A decoding is a natural transformation $q:Y\to X$. A coherent choice of encodings is a natural section $s$ with $qs=1_X$. Multiple encodings of a single witness are allowed.

For a **fixed query** $T$, the space of compatible answers is $\operatorname{Nat}(T,X)$. A list of $T$-answers can carry equations between them and can be regarded as one larger query. The following elementary criterion is useful precisely because it specifies the quantifiers.

**Lifting criterion.** The following are equivalent.

1. Every compatible answer lifts along $q$, for every query.
2. The identity answer lifts for the single query $X$.
3. There is a coherent choice of encodings.

Indeed the second assertion supplies $s$, and composition with $s$ lifts all answers. Requiring every answer to have a unique lift is equivalent to $q$ being a natural isomorphism. To check the latter it even suffices to use the representable queries $\mathcal C(c,-)$ by the [Yoneda lemma](https://stacks.math.columbia.edu/tag/001L). In each case the criterion permits additional simultaneous constraints carried by arrows in the diagram.

The existential version behaves differently. Surjectivity on the representable queries is just pointwise surjectivity. For a one-object category with arrows the group of order two, let that group interchange the two elements of $Y$ and act trivially on the singleton $X$. Every separate witness lifts, but the fixed point has no invariant lift. A section also does not preserve literal equality of arbitrary lifts. When interpreting predicates on $Y$ by inverse images along surjective $q$, equality in $X$ becomes equality **after decoding**. With that convention both quantifiers transfer by induction at each context. Arbitrary extra predicates on auxiliary data have no such guarantee.

## 2. A finite test for coherent choice on presented diagrams

Suppose $X$ is presented by generators $x_i\in X(c_i)$ and relations
$$
 X(a_\nu)x_{i_\nu}=X(b_\nu)x_{j_\nu}
$$
where each pair of arrows has a common target. Presentation means that every element is the image of a generator and that all equalities follow from these relations under composition and equivalence closure. Equivalently one takes a quotient of a coproduct of representable functors. A natural section exists exactly when one can choose $y_i\in Y(c_i)$ over each $x_i$ satisfying those same relations. Necessity is naturality. For sufficiency send $X(a)x_i$ to $Y(a)y_i$. Relations and their consequences ensure well-definedness, and the formula proves naturality.

For finitely many generators and relations this is a single finite system of compatibility conditions. The individual tests may be infinite or undecidable. With any number of generators, if every candidate fibre over a generator is finite and all finite subsystems have solutions, compactness of the product of those finite sets gives a global section. The same proof with compact Hausdorff fibres and closed constraints also works. Neither conclusion asserts computability. The [trajectory example](Effective/Effective.md) explains why infinite discrete fibres change the result.

For a single affine scheme $X=\operatorname{Spec}A$ over $R$, its point functor on algebras has one generator, the universal $A$-point, and no relations in this functor presentation. Thus surjectivity on **all** algebra probes gives a natural section by lifting that point. If $X$ is finitely presented, using all finitely presented algebras already includes this test. Merely using every finite ring does not. For instance the projection of the smooth correspondence in [Effective, §3](Effective/Effective.md) to its two state coordinates is surjective on every finite ring and omits some pairs of integers.

**Simultaneous affine form.** Let $X_i=\operatorname{Spec} A_i$ be a diagram with finitely many objects and finitely many generating arrows, and let $Y_i\to X_i$ be a natural decoding. Each $Y_i$ need only be a point functor. Choose $y_i\in Y_i(A_i)$ above the identity. For each generating arrow $f:i\to j$ test the one equation in $Y_j(A_i)$
$$
 Y_f(A_i)(y_i)=Y_j(f^*)(y_j).
$$
These tests are necessary and sufficient for a section simultaneously natural in **every** base algebra and **every** arrow of the diagram. Indeed the universal points give the separate sections by substitution. The tests impose commutation on the generators, and composition propagates it to the entire category. This does not require a finite category of composites.

## 3. When is a translation invisible to an observation?

For two functors $X,Y$ define the presheaf of comparison data on a chosen collection of observations as follows. On any finite subdiagram of contexts and arrows take all families of bijections on its objects commuting with its arrows. Restrict by forgetting data. Here a finite subdiagram can be a finite graph of arrows, whether or not its composites stay in the list. Then the compatible families over all lists are exactly the natural isomorphisms on the generated category. The possible failure of a limit is real even when every individual test has a computably producible answer.

There are three useful departures from having to inspect this whole diagram.

* **Retracts.** If every context $c$ is a retract of a retained $d$, with $c\xrightarrow{i}d\xrightarrow{p}c$ and $pi=1$, then restriction to the full retained subcategory is fully faithful on functors. Extend a comparison $\eta$ by $Y(p)\eta_d X(i)$. Naturality for the maps $i'fp$ proves the formula, including independence of the retract choices. [Observations, §2](Observations/Observations.md) gives a sharp size cost for finite local rings.
* **Jointly separating observations.** If the images of a witness under the retained maps distinguish every pair of possible outputs, any comparisons already fixed on those observations admit at most one compatible value at that witness. Finite-horizon existence then forces coherence for nested horizons. [Theorem B](Coherence.md) gives the exact universal cutoff for reductions over $\mathbb Z$.
* **Gluing.** A family of local outputs must be in the image of the restriction map from global witnesses. In [Descent, §1](Descent/Descent.md) both injectivity and the image condition have a graph test on Noetherian sources. The number-ring theorem there proves a sharp converse even under smoothness assumptions.

These observations distinguish existence of a compatible family, uniqueness, effective construction, and cost. For example a product $Y=X\times H$ with a chosen point of $H$ has a section. Finite nonempty $H$-fibres permit division of counts. Yet an arbitrary translation of diagrams with extra factors may have no simultaneous section, as the two-element example shows. The [matrix representation](Matrix.md) avoids extra factors altogether. The results concern the indicated tests and operations. No transfer of arbitrary ambient geometric properties follows from these principles.
