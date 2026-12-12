# Splitting multiplicity spaces with both bounded groups and field units

This lemma supplies the splitting step for mixed diagonal actions. It extends Sections 3–5 of [the bounded-block argument](Blocks.md). Smooth orders may be large. In particular a group acting on an extension field need not have bounded exponent.

## 1. Input and output

Work over a fixed finite field $k$ of characteristic $p$. Let $S$ be a finite-dimensional semisimple $k$-algebra and $Z$ a nonzero finite-dimensional $S$-bimodule. The smooth group $H_s$ acts by lifts with the following properties.

* Its lifts on $Z$ are linear and respect both $S$ actions through their common automorphism of $S$. Lifts of the same parameter differ by inner bimodule maps $z\mapsto u z u^{-1}$ for $u\in S^\times$. Products of lifts implement products of parameters. Changes by inner maps are permitted.
* The group $H_s$ has a normal $p$-subgroup $P_s$. The quotient embeds in a product of bounded finite groups of orders at most a fixed $c$ and cyclic groups of explicitly factored smooth orders. More generally it suffices to have the accessible normal series described below, with bounded or smooth cyclic factors. We can work with the successive kernels, generator lists and word lifts. The number and bit lengths of the coordinates are polynomial. A smooth order here has only polynomially bounded prime divisors.

An additional large-prime action on $Z$ is allowed. We assume $Z$ simple for the combined linear actions and both sides of $S$. Put $\mathcal B=\operatorname{End}_{S\text{-}S}(Z)$. We are at the stage with just one incident rational pair of factors of $S$ and with $\mathcal B$ simple. Write $\mathcal B=\operatorname{End}_K(U)$ for a finite field $K$ and a multiplicity space $U$. Suppose a field
$$
 K\subseteq L\subseteq\mathcal B
$$
normalized by the smooth lifts is supplied, containing the large-prime linear action in its units. It suffices that adjoining that action to $K$ generates a field normalized by the smooth lifts. If the algebra so generated is instead a product of fields, its primitive idempotents give a permuted splitting as described below whenever the algebra is normalized. Throughout this note only the linear actions matter, even if translations are present in the comparison.

**Lemma.** In deterministic polynomial time one can obtain one of the following two results.

1. A direct decomposition of $Z$ into $s\ge2$ equal-dimensional $S$-subbimodules, each invariant under the large action. There is an explicit subgroup of $H_s$ preserving each piece, of index at most $s^C$ for an absolute exponent depending only on the fixed bounds. A transversal and the subgroup generators with lifts are computable. For permuted decompositions it is enough to use blocks of a maximal proper invariant equivalence relation on the pieces.
2. A possibly enlarged field $L$ as above and a subgroup $H_0\le H_s$ of polynomial index such that the lifts over $H_0$ can be corrected by inner maps to act as elements of $L^\times$ on $Z$. On the supplied generators the resulting scalars can be chosen to have smooth order. Every smooth lift on $Z$ normalizes $L$.

The second alternative is terminal for this splitting procedure. The polynomial index there is never used as a branching factor for a smaller submodule.

### Group calculations

The coordinate hypotheses give an explicitly accessible normal series of $H_s$ down to $P_s$ with every successive factor bounded or cyclic. Indeed use the kernels of the first $j$ diagonal coordinates. All terms are normal in the original group, and intersecting each term with any subgroup preserves the stated bounds. For the groups in the application, take the bounded matrix coordinates and the cyclic field coordinates in any fixed order, followed by the radical layers. Refine a cyclic coordinate by its prime indices for sifting, but keep track of its entire kernel for the normal series. Use [Blocks, Section 1](Blocks.md) at bounded noncyclic levels and [Subgroups, Section 1](Subgroups.md) at additive or prime-index levels. On a cyclic coordinate group of smooth order the required logarithms are obtained by prime-power digit calculations. In particular one can produce an element generating the projection of a subgroup to such a cyclic coordinate by taking a Bézout combination of the exponents of its generators and the group order. This also gives a generator in any cyclic image factoring through that coordinate.

All nonabelian composition factors of every permutation image of $H_s$ have bounded order by this series. For a transitive permuted splitting take a maximal proper invariant equivalence relation and sum the pieces in each class. On $s$ classes the primitive permutation image has polynomial order in $s$ by [Babai, Cameron and Pálfy](https://www.sciencedirect.com/science/article/pii/0021869382903234). Trace this image with words and take its kernel. This gives the first outcome for any transitive permuted splitting, with equal dimensions by transitivity.

## 2. The first nontrivial projective image

The smooth group acts on $\mathcal B$ by algebra automorphisms, independent of choices of lifts since inner bimodule maps centralize $\mathcal B$. The implementers on $U$ are semilinear over $K$, determined up to $K^\times$. They are semilinear also over $L$ since they normalize this subfield. No nonzero proper $L$-space in $U$ is stable under all the implementers. Indeed the endomorphisms over $K$ with range in that space give a right ideal of $\mathcal B$ stable by smooth conjugation. The sum of their images on $Z$ is a subbimodule, stable also under the large action because the space is $L$-linear. It is nonzero and proper since $Z$ as a left $\mathcal B$-module is a direct sum of copies of $U$. This contradicts simplicity.

Let $H_0$ be the kernel of the smooth action on $L$. Its index is at most $[L:k]$. We compute it but do not branch at that index. We obtain a projective action $\pi:H_0\to\mathrm{PGL}_L(U)$. As in [Blocks, Section 4](Blocks.md), $P_s\cap H_0$ acts trivially projectively. Explicitly, the inverse image of its projective image in $\mathrm{GL}_L(U)$ is a central extension of a $p$-group by $L^\times$. Its unique Sylow $p$-subgroup is normalized by all smooth implementers and has a nonzero fixed space in characteristic $p$. That fixed space is $L$-linear and hence is all of $U$.

If $\pi=1$ use Section 4 below. Otherwise intersect the normal series with $H_0$ and choose the last nontrivial image $N$ under $\pi$. It is normalized by the semilinear implementers of **all** of $H_s$. Each test for triviality uses only the generators and asks if they are $L$-scalars. The group $N$ either has order at most $c$ or is cyclic of possibly large order.

Take the $L$-span $\mathcal A$ of representatives of $N$ in $\operatorname{End}_L(U)$. For the bounded group enumerate the projective matrices. For a cyclic image it suffices to take powers of one linear representative of a generator until their span stabilizes. The resulting span is a unital algebra, normalized by all smooth implementers. It commutes with the large action since it is $L$-linear. Its radical is zero, as the radical image on $U$ is invariant under the smooth implementers and is proper by nilpotence. The algebra strictly contains $L$.

Whenever such a normalized semisimple algebra has several simple factors, its primitive central idempotents give actual $S$-subbimodules of $Z$ by their images. They are permuted by the smooth lifts and each is large-invariant. Transitivity follows from combined simplicity, giving outcome 1. When the algebra is a field enlarge $L$ to it and repeat. Every enlargement at least doubles $[L:K]$, bounded above by $\dim_K U$, and does not branch. These two cases dispose of any cyclic $N$ since its span is commutative. A remaining simple noncommutative algebra is $\mathcal A=M_a(L')$ with $a>1$, and comes from a projective group of order at most $c$.

## 3. The center action may have large smooth order

Let $\Gamma$ be the image of $H_s$ on $\mathcal A$ and $\Gamma_0$ its kernel on the center $L'$. As in [Blocks, Section 5](Blocks.md),
$$
 |\Gamma_0|\le c!\,c^c .
$$
Indeed it permutes the at most $c$ projective lines of $N$ over $L$ spanning $\mathcal A$. An element of $\Gamma_0$ fixing all lines is determined by its scalar action on each line. These scalars form a homomorphism $N\to L^\times$ since it fixes the multiplication constants in $L$. Thus $\Gamma$ is enumerable in polynomial time, its quotient by $\Gamma_0$ being cyclic of order at most $[L':k]$.

Choose $\gamma\in\Gamma$ inducing a generator of that cyclic quotient. Choose a positive integer $r$ bounded in terms of $c$ only such that $\gamma^r$ centralizes $\Gamma_0$. For example, take the order of its permutation of the elements of $\Gamma_0$ by conjugation. Since $\Gamma$ is generated by $\gamma$ and $\Gamma_0$, the element $\gamma^r$ is central in $\Gamma$. Let $f$ be the order of its action on $L'$.

If $\gamma^{rf}$ is not the identity, it is inner on $\mathcal A$, say implemented by $R\in\mathcal A^\times$ computed by matrix units. Centrality shows that every element of $\Gamma$ carries $R$ to a nonzero $L'$-multiple of itself. Thus $L'[R]$ is a normalized commutative algebra strictly containing $L'$ and commuting with the large action. It is semisimple by the radical argument of Section 2. Split by its primitive idempotents or enlarge $L$ to this field as in that section. In particular no index growing with $f$ has been paid.

If $\gamma^{rf}=1$, the group $\langle\gamma^r\rangle$ acts faithfully on the center. Its index in $\Gamma$ is at most $r|\Gamma_0|$, bounded in terms of $c$ alone. The fixed algebra is a full matrix algebra of size $a$ over the fixed field of the center. This is the elementary semilinear descent of [Blocks, Section 5](Blocks.md), valid also when the group order is divisible by $p$. Compute its matrix units by linear equations and finite algebra decomposition. The diagonal units act on $Z$ by bimodule projections, and the off-diagonal units identify their images. These $a$ equal summands are large-invariant since $\mathcal A$ commutes with $L$. They are preserved individually by the preimage in $H_s$ of $\langle\gamma^r\rangle$, giving outcome 1.

## 4. The scalar subgroup

When $\pi=1$, the conjugation action on $\mathcal B$ of each member of $H_0$ is implemented by an element of $L^\times$. The two incident centers act on $Z$ through $K$, so they are fixed pointwise by $H_0$. Each lift can therefore be adjusted by an inner bimodule map to commute with both $S$ actions. Use a matrix-unit implementation on each incident factor as in [Triangular, Section 4.1](Triangular.md). The adjusted linear map belongs to $\mathcal B^\times$ and still implements on $\mathcal B$ the same automorphism as the element of $L^\times$. Thus it differs from that element by a member of $K^\times$ and belongs to $L^\times$ itself.

For a generator of order $u$ let its adjusted action be $T$. Then $T^u$ is induced by central units of the two incident factors, since the underlying parameter is the identity and the action is a bimodule map. To recover a central preimage solve $c_i z=(T^u z)c_j$ on $Z$ with the two variables in their respective center fields and a single variable if the incident factors coincide. A nonzero solution works since each nonzero field scalar acts invertibly. Project $T$ to its smooth component by powering with an exponent equal to one modulo $u$ and modulo the smooth part of $|L|-1$, and zero modulo the remaining part of $|L|-1$. The adjustment is a power of $T^u$, hence implementable by the recovered central unit without changing the parameter. A known smooth multiple of $u$ suffices. This gives outcome 2 and completes the proof.

When the lemma is used for affine actions, all adjustments above change only the choice of lift by kernel units. On a splitting the projections and their complements commute with the two $S$ actions, so the standard projected comparisons admit central translations. The lemma itself handles the splitting and the terminal linear action. The translations must be retained in the subsequent comparison.
