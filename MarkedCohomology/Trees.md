# Arbitrary complexes of simultaneous minimum bond dimensions over a fixed quadratic ring

Let $R$ be a number ring with fraction field $K$. A tensor on a finite rooted tree has one finite free physical module $V_v$ per vertex. Each nonroot vertex $v$ receives a free module of width $b_v$ from its parent. Its linear map takes that module into $V_v$ tensored with the modules sent to its children. The root receives $R$. Evaluating at $1$ gives a tensor $T$ in the product of the physical modules. All tensor products are over $R$ unless indicated.

Write $r_v$ for the rank over $K$ of the flattening across the edge above $v$. Every realization has $b_v\ge r_v$. Say a set of edges is **tight** if a realization attains these ranks on those edges, allowing arbitrary widths elsewhere.

**Theorem 1.** For every simplicial complex on $n\ge1$ vertices containing all singletons, there is a star over $R=\mathbb Z[\sqrt{-5}]$ whose tight sets are precisely its faces. The root has physical dimension two, each leaf has physical dimension three and every cut rank is two. Every face can be realized using width three on its complement. At every nonzero prime, after localization all edges can be tight together. Even the integral flattening image and its saturation, as a pair inside the physical module at each leaf, are independent of the complex.

## Construction and proof

Set $s=\sqrt{-5}$ and $\mathfrak p=(2,1+s)$. The quotient by $\mathfrak p$ has order two and $\mathfrak p^2=(2)$ by squaring the generators and comparing norms. No element has norm two, so $\mathfrak p$ is nonprincipal. Also $1+s$ belongs to $\mathfrak p$ but lies outside $(2)$.

At each leaf take

$$
V_i=R\oplus\mathfrak p\oplus\mathfrak p^{-1},
\qquad Q_i=R\oplus\mathfrak p\oplus0,
\qquad P_i=R\oplus(2)\oplus0.
$$

The Steinitz classification makes $V_i$ free and $Q_i$ nonfree, while $P_i$ is free. In the first two rational coordinates write $e_0,e_1$ for the coordinate vectors. Denote by $E_H$ the product with $e_1$ exactly at positions in $H$ and $e_0$ elsewhere. In the tensor product of the $Q_i$ the coefficient ideal at $H$ is $\mathfrak p^{|H|}$, since multiplication identifies tensor products of invertible ideals with their products.

For root basis $a,b$ and collection $\mathcal H$ of minimal nonfaces take

$$
T=a\otimes E_\varnothing+
b\otimes\left(2\sum_i E_{\{i\}}+
\sum_{H\in\mathcal H}2^{|H|-1}(1+s)E_H\right).
$$

All coefficients belong to the indicated ideals. The image of the flattening into leaf $i$ contains $e_0$ and $2e_1$ by selecting the root coordinate and contracting all other leaves onto their first coordinates. The minimal nonfaces have size at least two. For a term containing $i$ and supported on $h$ leaves, contraction against the other leaves gives a second coordinate in $\mathfrak p^{2h-1}\mathfrak p^{-(h-1)}=\mathfrak p^h\subseteq(2)$ when $h\ge2$. Thus the image is exactly $P_i$ and its saturation is $Q_i$.

At width two the leaf map has rational rank two and is injective. Its free image must lie between $P_i$ and $Q_i$. Their quotient is simple, so the sole free choice is $P_i$. Consequently tightness on $S$ requires membership of $T$ in the tensor product with $P_i$ on $S$ and $V_i$ elsewhere, including the root. Membership also suffices by choosing bases at the tight leaves and identity maps elsewhere.

In this product the required coefficient ideal for $H$ is $\mathfrak p^{|H|+|H\cap S|}$. The singleton terms always qualify. A minimal nonface coefficient has exact valuation $2|H|-1$ at $\mathfrak p$, and all other primes impose no further condition. Thus membership holds precisely when $S$ contains no minimal nonface. Finally each $Q_i$ becomes free locally and their product already contains the leaf part of $T$. This proves the theorem. $\square$

For example a graph gives a tensor by taking its edges as the minimal nonfaces. Its minimum sum of widths is $3n-\alpha(G)$, where $\alpha(G)$ is the independence number. This follows by applying the two width bounds to the set of leaves of width two in any realization.

## A finite criterion on arbitrary trees

For nonzero $T$ let $W_v$ be the product of the physical modules in the subtree at $v$. For each nonroot vertex let $P_v$ be the image of contraction of $T$ by the dual of the complementary product and put $Q_v=(K P_v)\cap W_v$. For a lattice $L$ write $[\det L]$ for the ideal class of its top exterior power.

**Theorem 2.** A set $S$ is tight if and only if there exist lattices $P_v\subseteq L_v\subseteq Q_v$ satisfying

$$
[\det L_v]=1\quad(v\in S),\qquad
L_v\subseteq V_v\otimes\bigotimes_{w\text{ child of }v}L_w
$$

where the inclusion is imposed also at the root with $L_{\rm root}=RT$. Widths $r_v+1$ suffice off $S$.

**Proof.** From any realization take the image $A_v$ of the whole subtree map, with $A_{\rm root}=RT$. The $A_v$ satisfy the inclusions and contain the contraction images. Set $L_v=A_v\cap Q_v$ off the root. At tight edges $A_v$ already has the required rational span and is free by injectivity, so $L_v=A_v$ there.

To verify nesting, over the field the tensor lies in the product of the child support spaces $K P_w$ and all remaining factors. Indeed, extend bases of these spaces to bases of the child products. Each excluded coordinate vanishes by the definition of contraction image. Contracting outside $v$ gives the corresponding containment for $K P_v$. Inside each $A_w$, the intersection with $K P_w$ is a direct summand since the quotient is torsion-free and finitely generated over a Dedekind domain. Splitting these summands shows that intersecting the product of $V_v$ and the $A_w$ with the indicated rational product gives exactly the product of $V_v$ and the $L_w$. This proves nesting, including at the root.

Conversely the inclusions give a realization on the projective modules $L_v$. By Steinitz each prescribed module is free, and every other one becomes free after adjoining the inverse of its determinant as a direct summand. Insert the corresponding inclusion and projection on opposite ends of each edge. Their composite on $L_v$ is the identity. $\square$

The search is finite because each $Q_v/P_v$ is finite. Equivalently choose intermediate lattices locally at the primes dividing these quotients and take the inverse image of the sum of their subgroups in the primary decomposition. Inclusions can be checked locally. With $\ell_{v,\mathfrak q}$ the local length of $Q_v/L_v$, the remaining test is

$$
[\det L_v]=[\det Q_v]\prod_{\mathfrak q}[\mathfrak q]^{\ell_{v,\mathfrak q}},
$$

by diagonalizing the inclusion over each discrete valuation ring. Thus the full local inclusions and the determinant classes together decide the width region. The first theorem shows why keeping only separate cut data can lose an arbitrary collection of incidence constraints.

## Sources

The module facts used here are the classical structure theorem for finitely generated torsion-free modules over a Dedekind domain and elementary divisors over a discrete valuation ring. See Keith Conrad, [Ideal classes and relative integers](https://kconrad.math.uconn.edu/blurbs/gradnumthy/relativeintandidealclasses.pdf). The motivation to compare integral lattices through a common rational space comes from OpenAI, *Synthetic arithmetic cohomology III. Periods, heights and regulators*, December 25, 2026 edition, family 387. Its arithmetic comparison theorems are independent of the arguments above.
