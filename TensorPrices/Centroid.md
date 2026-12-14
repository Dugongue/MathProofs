# Which tensors split an algebra multiplication tensor?

Let $B$ be a nonzero finite-dimensional commutative unital algebra over a field $k$, with $m=\dim_k B$. Write $M_B$ for the tensor of multiplication, $\Delta_m$ for the diagonal tensor, and $C$ for any nonzero three-factor tensor over $k$. Group corresponding modes in all products. We classify the catalysts for
$$
 \Delta_m^{\otimes n}\otimes C \longrightarrow M_B^{\otimes n}\otimes C
 \qquad(n\ge1),                                               \tag{1}
$$
where the arrow allows arbitrary $k$-linear maps on the three modes. The same classification holds for the reverse direction.

**Theorem.** If $B$ is not finite étale, (1) is impossible at every positive power. If $B$ is finite étale, let $E$ be its splitting field, the compositum of the normal closures of its field factors in a fixed separable closure of $k$. The following are equivalent.

1. The restriction (1) holds for some $n$.
2. $E$ embeds as a unital $k$-subalgebra of the centroid of $C$ on its concise supports.
3. $\Delta_m\otimes C$ and $M_B\otimes C$ are isomorphic on their concise supports.

In particular, the same $C$ then works in both directions at every power. All three mode ranks of $C$ are divisible by $[E:k]$. The simultaneous minimum is $[E:k]$, attained by $M_E$.

## 1. Centroids and products

Pass to the smallest mode spaces containing a tensor, namely the images of the complementary flattenings. On these supports a tensor is called concise. This operation preserves restrictions in both directions by inclusion and projection. The support dimensions multiply under grouped tensor products, since each flattening is a tensor product of flattenings up to reorderings. Both $\Delta_m$ and $M_B$ are concise of mode ranks $(m,m,m)$ by the unit of $B$. Thus any restriction in (1) on concise supports is an isomorphism, because each local map must surject onto a space of the same dimension.

For a concise $T\in U_1\otimes U_2\otimes U_3$ define
$$
 Z(T)=\{(D_1,D_2,D_3)\in\textstyle\prod_i\operatorname{End}_k(U_i)
       \mid D_1 T=D_2 T=D_3 T\},
$$
with the action on the indicated mode. For related notions of centers of multilinear forms see [Huang, Lu, Ye and Zhang](https://arxiv.org/abs/2110.07915). Here the spaces may differ and the only facts needed are proved next.

Conciseness makes each map $D_i\mapsto D_i T$ injective. Given $D,F\in Z(T)$ and distinct $i,j,l$,
$$
 D_i F_i T = D_i F_j T = F_j D_i T = F_j D_l T
 = D_l F_j T = D_l F_i T = F_i D_l T = F_i D_i T.
$$
Consequently the entries commute on each mode, and $D_i F_i T=F_j D_j T=D_j F_j T$ proves closure under coordinatewise multiplication. Thus $Z(T)$ is a commutative unital algebra. Isomorphic tensors have isomorphic centroids by conjugation.

Identify the centroid linearly with the intersection of the three images $\operatorname{End}(U_i)T$. On a product $T\otimes T'$ the respective images are tensor products of the individual images. Their intersection is the tensor product of the intersections. Indeed for subspaces $A_i\subset U$ and $B_i\subset V$, membership in every $A_i\otimes B_i$ means that contraction with any covector on either side lands in the corresponding intersection on the other side. These two conditions suffice by extending bases of the intersections. The resulting isomorphism
$$
 Z(T\otimes T')=Z(T)\otimes_k Z(T')
$$
is multiplicative because it is induced by tensoring the mode operators.

The centroid of $M_B$ is $B$. Write a centroid relation in terms of the output map $D$ and transposes $F,G$ on the input spaces. It says $D(xy)=F(x)y=xG(y)$. Substituting the unit shows all three are multiplication by the same element, and conversely all such triples work. The diagonal case is $B=k^m$.

## 2. Necessity over arbitrary fields

Write $Z=Z(C)=\prod_{i=1}^h Z_i$ as a product of local Artinian algebras, with residue fields $K_i$. Put $N=m^n$. From (1) and Section 1 we have a $k$-algebra isomorphism
$$
 B^{\otimes n}\otimes Z \simeq Z^N
$$
where the right side is a direct product of $N$ copies. Count local factors, without supposing that this isomorphism preserves the distinguished copy of $Z$. The right side has $Nh$ local factors. In each $B^{\otimes n}\otimes Z_i$, passage to $B^{\otimes n}\otimes K_i$ kills a nilpotent ideal, hence leaves the number of maximal ideals unchanged. The quotient has dimension $N$ over $K_i$, so has at most $N$ local factors. Equality for the sum forces equality for each $i$, hence
$$
 (B\otimes K_i)^{\otimes_{K_i} n}\simeq K_i^N .
$$
Inside this algebra $B\otimes K_i$ embeds by adjoining units. Every unital $K_i$-subalgebra of $K_i^N$ is a product of copies of $K_i$. In fact it is reduced and Artinian, and every field factor embeds into some coordinate by its idempotent. Therefore $B\otimes K_i\simeq K_i^m$. This argument also works over finite fields.

After extension to an algebraic closure containing a copy of $K_i$, the algebra $B$ thus splits into copies of the algebraic closure. This forces $B$ finite étale. In particular a nonreduced or inseparable factor cannot pass the test. Every $K_i$ contains a copy of the splitting field $E$, since all separable field factors of $B$ split over $K_i$. This last implication does not require $K_i/k$ separable.

Each embedding $E\hookrightarrow K_i$ lifts to $Z_i$. To see this, write $E=k[\alpha]$ with separable minimal polynomial $f$. Lift the residue image of $\alpha$ arbitrarily to $v$. Then $f'(v)$ is a unit, and repeatedly replacing $v$ by $v-f(v)/f'(v)$ squares the ideal containing the error $f(v)$. Nilpotence gives an exact root. Combining the resulting unital embeddings gives $E\hookrightarrow Z$.

## 3. Sufficiency and minimal dimensions

If $E\subset Z(C)$, each mode of $C$ is an $E$-vector space through its centroid action. A scalar in $E$ can move freely between the three modes when acting on $C$. The isomorphism $B\otimes E\simeq E^m$ gives three invertible matrices over $E$ taking $\Delta_m$ to $M_B$ over $E$. In mode $i$ replace each matrix entry by its action on the $i$th space of $C$. The resulting $k$-linear block matrices are invertible, since their inverses come from the inverse matrices. In each summand the three scalar actions on $C$ combine into the action of their product in any one mode. Thus the matrices take $\Delta_m\otimes C$ to $M_B\otimes C$, exactly. This also proves the divisibility of the mode ranks. For $C=M_E$ the centroid is $E$ and the three mode ranks equal $[E:k]$.

**Extraction of a field catalyst.** More generally, whenever a finite extension $E/k$ embeds in $Z(C)$ we have $C\to M_E$, even for inseparable $E/k$. Regard $C$ as a trilinear form on the three dual mode spaces. The transpose centroid action makes each dual an $E$-vector space, and a scalar can move between slots. Choose vectors $v_1,v_2,v_3$ with $C(v_1,v_2,v_3)\ne0$. On their respective $E$-lines the form becomes
$$
 (x,y,z)\longmapsto C(xv_1,yv_2,zv_3)=\lambda(xyz),
 \qquad \lambda(a)=C(av_1,v_2,v_3).
$$
The pairing $(x,y)\mapsto\lambda(xy)$ is perfect over $k$ since every nonzero $x$ is invertible and $\lambda\ne0$. Identifying one factor by this pairing gives exactly $M_E$. No trace pairing is needed. If the three mode ranks are $[E:k]$, these line restrictions are isomorphisms on the supports.

## 4. A factorial gap

For any finite étale $B$, the isomorphism after tensoring with $M_E$ implies that every normalized multiplicative restriction-monotone invariant takes the same value on $M_B$ and $\Delta_m$, provided its value on $M_E$ is nonzero. For ordinary spectral points that condition is automatic since a nonzero tensor restricts to the scalar one. Yet an exact comparison at any power can require a large catalyst.

For example, let $F$ be any field and $L=F(t_1,\dots,t_m)$ with independent indeterminates. Let $k=L^{S_m}$ under the permutation action. By the [fixed-field theorem](https://stacks.math.columbia.edu/tag/09I3), $L/k$ is Galois of degree $m!$. The orbit of $t_1$ consists of all $m$ variables, so $B=k(t_1)$ has degree $m$ and splitting field $L$. Every catalyst therefore requires mode ranks divisible by $m!$, and $(m!,m!,m!)$ is attainable. The base field here is a function field. For $k=\mathbb F_q$ and $B=\prod_i\mathbb F_{q^{d_i}}$, the analogous minimum is $\operatorname{lcm}_i d_i$, by the subfield criterion for finite fields.

This example concerns a different input pair from [the universal construction](Catalysts.md). There an arbitrary scheme of points is prescribed. Here the algebra structure of the input pair makes it possible to characterize all working catalysts.
