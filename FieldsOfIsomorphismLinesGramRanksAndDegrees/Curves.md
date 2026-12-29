# Exact fields of isomorphism of curves and polarized Jacobians

[Goldstein, Guralnick, Howe and Zieve, Question 1.14](https://arxiv.org/pdf/0801.4614#page=4) asks whether a prescribed pair of linearly disjoint finite extensions of $K$ can both be minimal fields over which two curves become isomorphic. Minimal means minimal under passage to an intermediate field.

* For nontrivial finite **separable** extensions the answer is yes, over every $K$. We obtain the whole isomorphism criterion over every extension at once.
* For general finite extensions the universal assertion as written is false. Section 4 gives a pair of nontrivial linearly disjoint extensions of prime degree for which no such curves exist.

The proof combines the [mark construction for hypersurface twists](../FunctorialityAndUniversalFanoSchemes/Twists.md) and [Bragg's curve realization theorem](https://arxiv.org/abs/2304.02778). It uses the full geometric automorphism group, which is essential for the converse.

## 1. Exact classification in genus at least two

Let $K$ be arbitrary. A nonempty finite list of finite separable extensions $L_i/K$, taken up to $K$-isomorphism, occurs as **exactly** the set of minimal isomorphism extensions of two geometrically isomorphic smooth proper geometrically integral curves of genus at least two if and only if it is an antichain under $K$-embedding. The genus can be arbitrarily large. For all extensions $F/K$ the curves satisfy
$$
 C_F\simeq D_F\quad\Longleftrightarrow\quad
 \text{some }L_i\text{ admits a }K\text{-embedding into }F .
 \tag{1}
$$
Necessity follows since the isomorphism scheme is finite étale. Indeed the automorphism group of a smooth geometric curve of genus at least two is finite, and its tangent space vanishes by negativity of the tangent bundle. The geometric isomorphism scheme is a torsor under this group, and finite étaleness descends. The residue fields give a finite list whose minimal members give exactly the antichain, even when testing on arbitrary extensions.

For sufficiency take a finite Galois extension $E/K$ containing copies of all $L_i$, and write $\Gamma=\operatorname{Gal}(E/K)$ and $H_i=\operatorname{Gal}(E/L_i)$. Form the conjugacy-invariant family
$$
 \mathcal F=\{J\le\Gamma\mid J\le gH_i g^{-1}
       \text{ for some }g,i\}.
$$
It is closed under subgroups and contains $1$.

For a finite $\Gamma$-set take the vector of its fixed point counts at all subgroup conjugacy classes. For the transitive sets $\Gamma/H$ this square matrix is triangular after ordering by subgroup size. Its diagonal entries are $|N_\Gamma(H):H|$. Invert it over $\mathbb Q$ on the vector that is zero on $\mathcal F$ and one elsewhere. Clear denominators by a common positive integer and separate positive and negative coefficients. This gives genuine $\Gamma$-sets $\Omega,\Omega'$ with fixed point counts equal precisely on $\mathcal F$. Their cardinalities agree by the mark at $1$. Add common trivial points if needed.

For every $J\le\Gamma$,
$$
 \Omega|_J\simeq\Omega'|_J\quad\Longleftrightarrow\quad J\in\mathcal F .
$$
Necessity follows by counting $J$-fixed points. For sufficiency all submarks agree, so the same triangular argument for $J$ proves equality of the transitive multiplicities.

Label both sets by $1,\ldots,N$. By [Bragg, Theorem 1.1](https://arxiv.org/pdf/2304.02778#page=1) take a smooth proper geometrically integral curve of arbitrarily high genus with **all** geometric automorphisms defined over $K$ and group $S_N$. The two actions give homomorphisms $\Gamma\to S_N$, hence two descent data on this curve over $E$. They are effective by Galois descent for projective curves. The corresponding twists over $F$ are isomorphic precisely when the actions are conjugate on the image $J_F$ of the absolute Galois group of $F$ on a copy of $E$ in a separable closure of $F$. A geometric isomorphism is a permutation, and its descent condition is exactly intertwining the restricted actions. There is no issue of purely inseparable points since the isomorphism scheme is finite étale.

Now $J_F$ lies in a conjugate of $H_i$ precisely when it fixes a copy of $L_i$ pointwise, equivalently that copy lies in $F$. Any $K$-embedding of $L_i$ into $F$ can be considered inside the chosen copy of the normal extension $E$. This proves (1). Minimality is exactly the antichain condition.

## 2. The disjoint pair and a simultaneous refinement

For linearly disjoint nontrivial finite separable $L,M$, the subgroup fixing $L$ acts transitively on the embeddings of $M$ because $L\otimes_K M$ is a field. The set of embeddings has more than one element, so none is fixed. Hence $M$ cannot embed in $L$, and conversely. This gives the claimed pair, with exactly two minimal extensions up to $K$-isomorphism. If one extension is $K$ and the other is proper, minimality of both is impossible.

For each $J\le\Gamma$ one can prescribe a partition $\Pi_J$ of any fixed finite index set. Assume conjugation invariance, one block at $1$, and that $\Pi_J$ refines $\Pi_I$ whenever $I\le J$. Label the blocks at each subgroup class by distinct integers. For each index form the vector of its block labels, invert the mark matrix and clear all denominators together. Add the same vector of transitive multiplicities to everyone to make all entries nonnegative. The resulting sets are equicardinal since their marks at $1$ agree. Two restrictions to $J$ are isomorphic exactly when their indices are together in $\Pi_J$, by agreement of all submarks. The preceding twists give one curve per index. Over every $F$ their isomorphism partition is $\Pi_{J_F}$. All three compatibility conditions are necessary for forms split by $E$ when the data are read over the fields $E^J$.

Taking one block on $\mathcal F$ and singletons elsewhere gives arbitrary finite families with the identical exact rule (1) for each distinct pair. Questions 1.11 and 1.12 in the cited paper already have degree-level answers there. For Question 1.13, Bragg's Theorem 1.2 already realizes the finite étale group scheme specified by a finite group and a Frobenius action.

## 3. Two transfers of the same rule

**Polarized Jacobians.** The same field criteria hold for isomorphism of the canonically principally polarized Jacobians. Indeed by [strong Torelli, Milne, Theorem 12.1](https://jmilne.org/math/xnotes/JVs.pdf#page=38) a geometric polarized isomorphism is induced by a curve isomorphism up to sign. For a chosen possible sign the inducing curve isomorphism is unique, including in the hyperelliptic case. A polarized isomorphism defined over $F$ therefore gives a Galois-fixed geometric curve isomorphism, and finite étaleness descends it to $F$. The converse is functoriality. This argument does not remove the polarization.

**Lines, maps and contracted fibers.** Put $W=\coprod_i\operatorname{Spec}L_i$ and choose a projective embedding over $K$. Apply [Families, Theorems 1 and 2](Families.md) with $k=1$. For every $F/K$, (1) is equivalent to the existence of an $F$-line on the smooth rational projective host, to an $F$-point of the maximal tangent stratum on its contraction, and to a stable map defined over $F$ of genus zero and any one chosen positive degree in the prescribed window. Indeed the stable-map space is the product with $W$, and a degree-$e$ power map of the projective line supplies the other factor, also in positive characteristic. Over finite fields [the sieve](Sieve.md) gives the same line and map comparison for smooth hypersurfaces. For infinite $K$ the antichain embeds in $\mathbf A^1_K$ by separable primitive elements and distinct minimal polynomials, so the projective bundle host can be a threefold.

## 4. A counterexample without separability

Take $K$ to be a separable closure of $\mathbf F_p(s,t)$ and let
$$
 L=K(s^{1/p}),\qquad M=K(t^{1/p}).
$$
Over the rational function field the two independent roots give total degree $p^2$, by the monomial basis over its subfield of $p$-th powers. This degree survives separable base change, by linear disjointness of purely inseparable and separable extensions. Thus $L,M$ are linearly disjoint of degree $p$ each.

Over a separably closed field any geometrically isomorphic pair of smooth proper connected curves is isomorphic over the field. Connected curves here are geometrically connected since the remaining algebraic extension is purely inseparable. Their isomorphism scheme is smooth and nonempty. Over the algebraic closure this follows from smoothness of the automorphism group, which is $\mathrm{PGL}_2$ in genus zero, the translations extended by the finite étale pointed automorphisms in genus one, and finite étale in higher genus. For the pointed group in genus one, vector fields vanishing at the origin are zero. Smoothness descends. A nonempty smooth scheme of finite type has a point over a separably closed field, by an étale chart to affine space and a rational point in its open image. Consequently no proper extension can be minimal for any pair that becomes isomorphic over $L$ or $M$. This uses the smooth complete curve convention of the cited paper. The counterexample gives no classification of all inseparable cases in low genus.