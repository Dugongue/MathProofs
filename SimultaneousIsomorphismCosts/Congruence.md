# Isomorphic at every finite precision with prescribed exact lifting lengths

## 1. Statements

Use the family $X_t$ in [Symmetries §2](Symmetries.md). There is a finite set of primes $S$ and a smooth projective model of this entire family on the projective line over $R=\mathbb Z[1/S]$ with the following properties. Take any two rational parameters $s,t$, viewed as sections over $R$ via primitive integral coordinates.

* For every $m>1$ supported outside $S$, the two varieties are isomorphic over $\mathbb Z/m$. The isomorphism can be chosen with graph degree at most $m^C$ on every residue fibre, with fixed embeddings and one constant $C$ independent of $s,t,m$.
* For every $p\notin S$ and every $n\ge1$, the relative isomorphism scheme of $X_s$ and $X_t$ contains infinitely many open and closed components isomorphic over $R$ to $\operatorname{Spec}(\mathbb Z/p^n)$. This holds even when $s=t$. The scheme of involutions of $X_s\times X_t$ has the same property.
* In characteristic zero the isomorphism relation on the parameters is universal computably enumerable. Even for $s=1$ there is no computable upper bound in terms of $t$ on the least degree of an isomorphism graph on the positive instances. For each negative pair and each degree bound only finitely many remaining primes admit a geometric isomorphism within the bound.

Thus there are geometrically nonisomorphic smooth projective simply connected varieties with isomorphic reductions over **every** finite $R$-algebra. They have no isomorphism over any $\mathbb Q_p$. At every good prime the isomorphisms of their truncations exist at all depths but admit no compatible infinite sequence. The examples have Kodaira dimension zero and the Hilbert property as in [Hilbert](Hilbert.md).

## 2. One finite set of generators suffices locally

The group $F$ of [SimplyConnected §3](SimplyConnected.md) is generated projectively by opposite nonidentity integral unipotents. Its Zariski closure contains both unipotent root groups by taking powers, hence is all of $\mathrm{PSL}_2$. Its nontrivial normal subgroup $N$ is Zariski dense since the closure is normal and $\mathrm{PSL}_2$ is simple. Nontriviality already follows from the complete orbit test.

Choose two noncommuting elements of $N$ and matrix representatives in $\mathrm{SL}_2(\mathbb Z)$. They generate a Zariski dense subgroup there. Indeed their projective image is free of rank two by the subgroup theorem for free groups. It is not virtually solvable, whereas a proper algebraic subgroup of $\mathrm{SL}_2$ in characteristic zero has solvable identity component by dimension. Include the inverses in the generating set.

Choose lifts to automorphisms of $W$ from [Symmetries §2](Symmetries.md), using inverse lifts for inverses. Each acts simultaneously on the entire family of centres, so also on the total blowup family over its parameter action. All this spreads over $R$ after excluding finitely many primes. We spread only finitely many maps, their inverse identities, the smooth projective models, the product description at the moving level and the closed embedding of its parameter curve. The smooth centre blowup commutes with base change, as one sees in relative coordinates. Smoothness and the required geometric integrality hold uniformly after shrinking since the parameter line is proper. Enlarge $S$ to ensure the vanishing of global vector fields on geometric fibres of $W$ and of every $X_t$, by [Symmetries §3](Symmetries.md), semicontinuity and the same properness.

By strong approximation for Zariski dense subgroups of $\mathrm{SL}_2$ and [Bourgain and Varjú, Theorem 1](https://arxiv.org/abs/1006.3365), after another finite enlargement the generators surject modulo every such $m$ and give a family of expanders there. For strong approximation see also [Rapinchuk, Theorem 3.1](https://archive.birs.ca/files/2013/13w5019/files/Rapinchuk-StrongApproximation.pdf#page=20). Indeed openness of the adelic closure gives simultaneous surjectivity outside a finite set. The diameter is $O(\log m)$, since balls of size at most half the group grow by a uniform factor greater than one, the group has size at most $m^4$, and two larger balls meet. The group acts transitively on $\mathbb P^1(\mathbb Z/m)$ by completing unimodular columns to determinant one over this product of local rings.

Choose a word carrying $s$ to $t$ modulo $m$. Its lift gives an isomorphism, also after any further base change. Fix a very ample bundle $L$ on the total family over $R$. For one integer $k>1$, $kL-h^*L$ is relatively ample over $R$ for each generator lift $h$, in additive notation. For a word of length $l$, iteration gives $h_{\rm word}^*L\le k^lL$ in nef order on geometric fibres. The graph degree for the product polarization is at most
$$
 (1+k^l)^{\dim X_s}\deg_L(X_s)
$$
by nonnegativity of mixed nef intersections. The last degree is constant by flatness. The diameter estimate proves the polynomial bound.

## 3. Exact lengths

Fix $p,n$. Choose a residue parameter modulo $p^{n+1}$ agreeing with $t$ modulo $p^n$ but different at the next digit, in a local affine coordinate. There are infinitely many distinct projective words $g$ carrying $s$ to this parameter modulo $p^{n+1}$, since the congruence kernel has finite index in an infinite group. Put $u=g(s)$. Each word gives an isomorphism $X_s\to X_u$ over $R$, hence one from $X_s$ to $X_t$ modulo $p^n$ by the canonical identification.

They are distinct even modulo $p$. The automorphisms of $W$ are distinct in characteristic zero by their actions on the centres. Equal reductions on $X_s$ would give equal reductions on $W$ by dominant blowdown. Two sections of the unramified automorphism scheme of $W$ agreeing at $p$ agree on an open neighborhood, thus generically. Here and below relative isomorphisms are represented by the graph open in the disjoint union of projective Hilbert schemes, locally of finite type. The geometric relative tangent spaces at isomorphisms are global vector fields, proving unramifiedness in our situation.

Suppose one of these isomorphisms lifted to $B=\mathbb Z/p^{n+1}$. Composing with the inverse word would give an isomorphism $X_u\to X_t$ over $B$ equal to the canonical identification modulo $p^n$. The two maps from $X_u$ to $W$ given by blowdown directly and through this isomorphism agree modulo $p^n$. Their difference across the square-zero extension belongs, by the derivation description of lifts and flatness, to
$$
 H^0((X_u)_{\mathbb F_p},\pi^*T_{W_{\mathbb F_p}})=0,
$$
where $\pi$ denotes blowdown. Indeed $\pi_*\mathcal O=\mathcal O$ by proper birationality and normality on the special fibre. So the isomorphism would be over $W$.

Such an isomorphism recovers the centre **as a scheme** over $B$. In relative coordinates transverse to the smooth centre the blowup chart has $z_1=w$, $z_i=w v_i$ for $2\le i\le4$. Relative differentials over $W$ are free of rank three over the quotient by $w$, with basis $dv_i$. Their annihilator cuts out precisely the exceptional divisor. Its scheme-theoretic image is the centre, by the projective bundle description. But $C_u=C_t$ over $B$ forces $u=t$ there by projecting the product centre to its marked curve, using faithful flatness of the other factors. This is a contradiction.

For clarity, at each resulting $\mathbb F_p$-point of the isomorphism scheme the maximal ideal of the local ring is generated by $p$ by unramifiedness and Nakayama. The completion is a quotient of $\mathbb Z_p$ by successive expansion in digits, since the residue field is $\mathbb F_p$. The point over $\mathbb Z/p^n$ and failure to lift give precisely the quotient $\mathbb Z/p^n$. Indeed any such local map is unique on the completion. The local ring is itself Artinian by faithful flatness of completion. This closed point is isolated since its local dimension is zero and the scheme is locally Noetherian. It is closed globally since it is a rational point of the closed fibre locally of finite type. This proves the component assertion.

## 4. Involutions and compatibility

For each truncated isomorphism $a$ use the involution
$$
 (x,y)\longmapsto(a^{-1}(y),a(x)).
$$
Any lift even as an automorphism to $B$ would lift $a$. Fix a $B$-point in the second factor using a rational point and properness, restrict to this slice and project to the second output. A morphism of our flat projective $B$-schemes which is an isomorphism on the special fibre is an isomorphism. It is proper quasi-finite, hence finite. On affines the ring map is surjective by reduction and nilpotence, then injective by flatness over $B$ of the algebra on the source scheme and reduction of the kernel. Thus the preceding contradiction applies. The involution scheme is cut out by the square identity in the automorphism scheme with the identity section removed. It too is unramified, so the same local-ring argument applies. Distinct $a$ give distinct transpositions.

For a negative pair a compatible tower at one prime would give a $\mathbb Z_p$-point. All truncations factor through the same affine neighborhood of the closed point and one takes the inverse limit of the ring maps. This contradicts geometric nonisomorphism in characteristic zero. The same holds for nonidentity involutions by [Symmetries §4](Symmetries.md). On the other hand for any fixed nontrivial finite group the products in [Symmetries §5](Symmetries.md) admit faithful actions modulo every allowed $m$, by permutation after identifying the factors. Those identifications need not be compatible.

## 5. Bounding degrees in characteristic zero would decide the orbit problem

In a fixed Segre embedding an integral projective variety of dimension $r$ and degree at most $D$ is cut out set-theoretically by equations of degree at most $D$. To separate an exterior point, if the variety is not already a hypersurface, project to $\mathbb P^{r+1}$ from a general linear centre whose span with that point misses the variety. Such spans exist by the dimension count for linear spaces through a point. Projection from a disjoint centre is finite on the variety since it pulls back the hyperplane class to an ample class. The image is a hypersurface of degree at most $D$ by the projection formula, missing the image of the point. Pull back its equation. The ambient-space case is automatic.

Consequently one can test in the first-order theory of algebraically closed fields whether there is a closed subset of the product cut out by such equations with both projections bijective on geometric points. One needs at most the dimension of the space of equations in each degree, and projective quantification uses finitely many affine charts. In characteristic zero this test implies isomorphism. Give the subset its reduced structure. Each projection is proper quasi-finite, hence finite, with one dominating component because a dominating component already covers the target and there is pointwise uniqueness. Its closed points therefore exhaust the reduced subset. Thus the subset is integral. Each function-field extension is separable of degree one by generic injectivity, and normality of the smooth target finishes the proof.

If there were a total computable bound for the minimum graph degree on all positive instances, apply this test with that bound using quantifier elimination in characteristic zero. All constants of the fixed family are finite rational data. The test would decide the complete set $N(1)$. For a fixed negative pair and fixed $D$ the same sentence is false over $\overline{\mathbb Q}$, hence over $\overline{\mathbb F}_p$ outside finitely many primes by the Lefschetz principle, with equations spread out from the fixed models. Every graph of degree at most $D$ would pass the test also in positive characteristic. The converse there is unnecessary. $\square$

## 6. Arithmetic loci in a rigid pencil

Assume only for this section the height estimate specified in [Sections §1](Sections.md). For any fixed admissibility bound there is one Lefschetz pencil whose members at all rational parameters are smooth, pairwise geometrically nonisomorphic and geometrically without nonidentity automorphisms. Yet deciding whether the reduced Zariski closure of the rational points of a member has an involution, or has two real forms, is computably enumerable complete. All those closures have abstractly isomorphic reductions modulo every allowed $m$, and their involution schemes have the exact lengths of §1.

Indeed apply [Sections](Sections.md) with $r=1$ to the projective family $V_t=X_1\times X_t$ of [Symmetries](Symmetries.md). The closed immersion captures exactly the points over each admissible field and they are dense in the embedded fibre by [Hilbert §§5–6](Hilbert.md) and the product theorem, or by the common dense open. Thus the reduced closure is precisely $V_t$, even after replacing rational points by points over any admissible field and taking the closure there. Spread the immersion into the family of sections over $R$, enlarging $S$ once. Flatness of $V_t$ makes this embedded model the schematic closure of the characteristic-zero locus for every rational parameter. §§2–4 apply to these models. The reductions in this assertion are reductions of the closures taken in characteristic zero. No density of finite-field points is asserted.
