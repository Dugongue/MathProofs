# Forcing every positive degree in the dominant morphism problem

*Research draft. This uses [the rigidity of dominant maps](RefGeometry.md), hence the proposed [ordinary isomorphism construction](https://github.com/Dugongue/MathProofs/tree/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism). It complements the [single elliptic tower](RefEtale.md) by allowing nonsquare degrees.*

## 1. Statement

Fix any positive integer $R$. For each divisor $m$ of $R$ there is a smooth projective family $D_{m,p}$ over $\mathbb P^1_{\mathbb Q}$ with geometrically integral fibres. For any $m,n\mid R$ and rational parameters $p,q$ one has, over every characteristic-zero field,
$$
 D_{m,p}\longrightarrow D_{n,q}\ \text{by a dominant morphism}
 \quad\Longleftrightarrow\quad n\mid m\ \text{and}\ p\sim q .
$$
In every positive case **every dominant morphism is finite étale of degree $m/n$**. The relation $\sim$ is a fixed universal computably enumerable equivalence relation with c.e.-complete class of $1$.

There are two versions.

* In the curve construction the dimension is independent of $R$ and the Kodaira dimension is one.
* In the abelian construction the Kodaira dimension is zero and the dimension may depend on $R$.

In particular take $R=r$, $m=r$, $n=1$, $q=1$ for any prescribed $r\ge2$. Existence of a dominant morphism to the **fixed** target, existence of a finite étale morphism to it, and existence of such a morphism of degree exactly $r$ are all c.e.-complete on the given source parameters. The target here is fixed once $R$ and the version are chosen. We do not claim that one target serves all $R$. The elliptic tower gives one target for all square degrees.

## 2. Geometric input

Write $X_p$ for the simply connected Kodaira-dimension-zero family of [the companion theorem, §§1–4](RefGeometry.md). We use the following properties proved there.

1. Every dominant morphism $X_p\to X_q$ is an isomorphism. Such an isomorphism exists precisely when $p\sim q$, and for rational parameters the positive cases have rational witnesses.
2. On the model birational to $Y\times T$, all isomorphisms act identically on $T$. In particular at every unused rational level $t$ of $T$ they preserve the subvariety $Y\times\{t\}$ in the sense of matching the same level in the two models. There are infinitely many such levels.
3. $X_p$ has no global one-forms and no global vector fields. For the latter, a vector field restricts off the exceptional locus to the complement of codimension at least two in a product of K3 surfaces. It extends on that product by local freeness and normality, hence is zero by contraction on each K3 with its volume form. The one-form assertion follows similarly.

We use repeatedly the fact that a family of isomorphisms $X_p\to X_q$ parametrized by a smooth integral variety is constant in characteristic zero. Differentiation in a parameter direction gives a section of the pullback of the target tangent bundle on the fibre, hence a global vector field via that isomorphism. All such derivatives vanish. Evaluation at each point is therefore constant by separability.

## 3. Curves and a finite number of levels

Put $d=2R$ for $R\ge2$, and $d=4$ for $R=1$. Let $C$ be the complete intersection in $\mathbb P^3$ given by
$$
 x^d+y^d+z^d+w^d=x^d+2y^d+3z^d+4w^d=0.
$$
It is smooth because linear dependence of the two gradients would permit at most one nonzero coordinate. It is geometrically connected by the complete intersection sequence, and has positive canonical degree by adjunction. The group scheme $\mu_R$ acts by multiplying $x,y$ by the same root of unity and leaving $z,w$ unchanged. The two possible fixed lines for a nonidentity element are disjoint from $C$, by the distinct coefficients. Thus the action is free. Form the smooth quotient curves
$$
 C_m=C/\mu_{R/m},\qquad \alpha_m\colon C_m\longrightarrow C_1 .
$$
These are defined over $\mathbb Q$, and $\alpha_m$ is finite étale of degree $m$. All genera exceed one by Riemann–Hurwitz. For $n\mid m$ there is a natural map $C_m\to C_n$ over $C_1$.

Choose finitely many nonconstant rational functions $g$ generating $\mathbb Q(C_1)$ as a field. Regard each as a morphism to $\mathbb P^1$. For each $g$ choose $2R\deg g+1$ distinct rational values $\lambda$ away from its branch locus. Assign to each pair $(g,\lambda)$ its own distinct unused rational level $t_{g,\lambda}$ of $T$. In $X_p\times C_m$ blow up the disjoint smooth centers
$$
 (Y\times\{t_{g,\lambda}\})\times
 (g\alpha_m)^{-1}(\lambda).
$$
These are defined over $\mathbb Q$ as entire fibres even when individual points are not rational. This defines the first $D_{m,p}$. It is the étale base change of $D_{1,p}$ along $\alpha_m$. The centers are smooth relatively in $p$, which gives the smooth projective families. Birational invariance and the product formula for pluricanonical sections give Kodaira dimension one.

### Recovering the curve maps

Consider a dominant morphism between two such models, working geometrically. Its projection to $C_n$ is constant on each unmodified $X_p$ fibre of the source, since a nonconstant map would pull back a nonzero one-form nontrivially. This gives a nonconstant map $\beta\colon C_m\to C_n$ by taking a constant section over the unmodified open and extending over the smooth curve. Equality holds everywhere by separatedness. Riemann–Hurwitz gives
$$
 \deg\beta\le\frac{g(C_m)-1}{g(C_n)-1}=\frac mn .
$$
On a dense open in the curve the induced maps $X_p\to X_q$ are dominant, since the whole map is generically finite. They are isomorphisms, and by §2 equal a fixed isomorphism $a$. Consequently the given morphism on blowdowns agrees everywhere with $a\times\beta$. In particular $p\sim q$.

For each pair $(g,\lambda)$ we have
$$
 (g\alpha_n\beta)^{-1}(\lambda)\subseteq(g\alpha_m)^{-1}(\lambda)
$$
as sets. Indeed, otherwise over a violating point the source is unmodified near the corresponding $T$ level, since distinct pairs were assigned distinct levels. The inverse image of the target center there is nonempty of codimension three, even if $\beta$ ramifies. Its ideal would have to be invertible by pulling back the exceptional divisor through a dominant morphism, which is impossible.

For fixed $g$, the maps $g\alpha_n\beta,g\alpha_m$ to the line now agree at at least one distinct point for each chosen value. Their degrees are each at most $R\deg g$. Two unequal maps to the line agree at at most the sum of their degrees, by pulling back the diagonal of bidegree $(1,1)$. Hence they are equal. The chosen generators imply $\alpha_n\beta=\alpha_m$. Thus $n\mid m$ and $\beta$ is étale of degree $m/n$.

The map $a\times\beta$ now pulls back all centers exactly, scheme-theoretically. The induced map of blowups is finite étale of that degree by flat base change, and equals the given map by separatedness. Conversely the natural quotient map of curves and a rational witness for $p\sim q$ give a morphism as claimed. In particular this construction requires no finiteness theorem for maps of curves.

## 4. Abelian varieties and a finite set generating a dense subgroup

Let $E/\mathbb Q$ be the elliptic curve $y^2=x^3-x+1$ with the infinite-order point $P=(1,1)$ as in [the elliptic construction](RefEtale.md). Choose a finite Galois extension $K/\mathbb Q$ of degree $b\ge2$ over which $E$ has a point of exact order $R$. Let $A$ be the [Weil restriction](https://swc-math.github.io/aws/2024/PAWSDembele/2023PAWSDembeleNotes.pdf#page=43) of $E_K$ to $\mathbb Q$. Thus geometrically $A$ is a product of $b$ copies of $E$ permuted by Galois, and $A(\mathbb Q)=E(K)$. Let $H$ be the rational cyclic subgroup generated by the chosen torsion point. With $H_j$ its subgroup of order $j$, put
$$
 A_m=A/H_{R/m},\qquad B=A_1,\qquad \alpha_m\colon A_m\to B.
$$
These are étale isogenies of degrees $m$. Again there are compatible maps for divisibility.

In $B$ let $S$ consist of zero and the images from $A$ of the $b$ points having $P$ in one coordinate and zero elsewhere. This finite reduced set is Galois stable, has no torsion difference between distinct members, and its differences generate a Zariski dense subgroup of $B$. Indeed before quotienting one obtains a product of infinite cyclic subgroups of elliptic curves, and the quotient has finite kernel.

Put $L_m=\operatorname{Bl}_{\alpha_m^{-1}(S)}A_m$ and take the second version of $D_{m,p}$ to be $X_p\times L_m$. These smooth projective families have Kodaira dimension zero by the product formula and birational invariance.

### Recovering the isogenies

A dominant morphism $D_{m,p}\to D_{n,q}$ followed by projection to $A_n$ factors through $L_m$, since each $X_p$ has no one-forms and the cotangent bundle of an abelian variety is generated by invariant forms. The map from $L_m$ descends through $A_m$ because every exceptional projective space maps constantly to $A_n$. For detail, the image of its graph in $A_m\times A_n$ projects properly and quasi-finitely to $A_m$ and is birational, hence isomorphic by normality. The resulting map $\beta\colon A_m\to A_n$ is an isogeny followed by a translation by the rigidity lemma for abelian varieties and dominance. As in §3, on the general fibres the map is one fixed isomorphism $a\colon X_p\to X_q$. We again have $p\sim q$.

Write $\alpha_n\beta=h+c$ with $h$ an isogeny. The exceptional ideal argument at any unmodified point gives
$$
 (h+c)^{-1}(S)\subseteq\alpha_m^{-1}(S)
$$
since the blown-up points have codimension $b\ge2$. Taking any two points of the same fibre over a member of $S$, their difference is torsion and so their $\alpha_m$-images coincide. Thus $\ker h\subseteq\ker\alpha_m$ and $\alpha_m=\gamma h$ for an isogeny $\gamma$ of $B$. The affine map $s\mapsto\gamma(s-c)$ sends $S$ into $S$. It is injective there by the absence of torsion differences. A positive power therefore fixes every member, and the same power of $\gamma$ fixes all differences. Density gives that this power of $\gamma$ is the identity.

It follows that $\gamma$ is an automorphism, $n\deg\beta=m$, and the inclusion of finite reduced sets is equality by cardinality. The given morphism is again the flat base change lift of $a\times\beta$, hence finite étale of degree $m/n$. Conversely the natural map between the quotients and a rational isomorphism on the first factor suffice. All necessity arguments were geometric and the witnesses are rational, proving the field assertions in both versions.
