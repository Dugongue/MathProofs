# Enumerating simple algebras normalized by a linear group

Let $V=\mathbb F_p^d$, $n=p^d$, and fix $c$. Suppose $J\le\mathrm{GL}(V)$ acts irreducibly and $|J|\le n^c$. Assume a cyclic normal subgroup $U$ with
$$
       S\trianglelefteq J/U,\qquad S=\prod_i S_i,\qquad
       Q=(J/U)/S,\qquad \log(2|Q|)\le (\log\log(16n))^{O(1)}
$$
up to fixed constant factors, where the $S_i$ are nonabelian finite simple groups. Empty products and the trivial cyclic subgroup are allowed. Logarithms are binary. By [Small](Small.md) this includes all linearly primitive $J$ of the indicated order.

**Theorem.** All unital simple $\mathbb F_p$-subalgebras of $\operatorname{End}_{\mathbb F_p}(V)$ normalized by $J$ can be listed deterministically in polynomial time in $n$ and the input length. Neither their centers nor tensor decompositions nor $U,S$ need to be supplied.

The important case is a matrix algebra over a possibly large extension field with arbitrarily many identical copies of its column module. We enumerate two projective actions with opposite factor sets.

## 1. Bounding the number of factor sets

For any $J$-module $A$ cyclic as an abelian group of order at most $n$, we claim
$$
                              |H^2(J,A)|\le n^{O(1)}.
$$
For $N\trianglelefteq L$ and finite coefficients $M$ use the low-degree size bounds of the Lyndon–Hochschild–Serre spectral sequence (G. Hochschild and J.-P. Serre, [Cohomology of group extensions](https://doi.org/10.1090/S0002-9947-1953-0052438-8)). In degree $j$ the order is at most the product of
$$
                |H^i(L/N,H^{j-i}(N,M))|,\qquad 0\le i\le j,
$$
since each associated graded term is a subquotient of the indicated term. Positive-degree cohomology is killed by the group order, by restriction and transfer to the identity subgroup.

Write $L=J/U$. For $N=U$ the restriction term is at most $|U|$ by the cyclic resolution, since positive cohomology of a cyclic group with cyclic coefficients is cyclic. In the mixed term the coefficients $H^1(U,A)$ are cyclic as well. Their action by $S$ is trivial by perfectness. Every crossed homomorphism of $L$ into these coefficients vanishes on $S$ and factors through $Q$. Its first cohomology therefore has order at most $|Q|^{\lceil\log |Q|\rceil}$. Indeed values on a generating set determine a cocycle, so this cohomology is a subquotient of at most $\lceil\log |Q|\rceil$ cyclic factors and is killed by $|Q|$.

The quotient term is $H^2(L,A^U)$. Apply the same estimate for $S\trianglelefteq L$. The mixed term vanishes by perfectness. By [Small, Section 3](Small.md), with cyclic coefficients the term on $Q$ has order at most $2^{O(\log^3(2|Q|))}$ even for a nontrivial action. The restriction term has order at most $|S|^{O(1)}$ by the simple multiplier bound there. The proof only needs $S$ to act trivially, automatic since $A^U$ is cyclic.

For another verification of the last bound, first use one nonabelian simple factor $T$. On the primary component $M$ at a prime $\ell$ of the cyclic coefficients, multiplication by $\ell$ factors through $\ell M$, whose inclusion back into $M$ induces an injection on second cohomology since $H^1(T,M/\ell M)=0$. Thus $H^2(T,M)[\ell]$ is an image of $H^2(T,M[\ell])$. Its rank is absolutely bounded by [Guralnick, Kantor, Kassabov and Lubotzky, Theorem B′](https://arxiv.org/pdf/math/0602508#page=5), applied to the trivial simple module. The exponent of $H^2(T,M)$ divides the $\ell$-part of $|T|$. Multiply over the primes and then the factors, using the vanishing mixed terms.

All the estimates together prove the claim since every fixed power of $\log\log(16n)$ is $O(\log(2n))$.

## 2. Enumerating actions

Try $f\mid d$, $q=p^f$, an abstract field $E=\mathbb F_q$ and every homomorphism $\chi:J\to\operatorname{Gal}(E/\mathbb F_p)$. Field construction by exhaustive irreducible polynomial search is polynomial here. Since the target is cyclic, the number of homomorphisms is at most the order of the abelianization of $J$. They are listed by solving additive congruences on the multiplication table. Give $E^\times$ the action $\chi$ and take one normalized cocycle $\alpha$ per class in $H^2(J,E^\times)$. Use the congruence algorithm of Small, Section 3, in exponent coordinates for the multiplicative group. These coordinates can be tabulated by exhaustive enumeration since $q\le n$. The preceding bound concerns **classes**. Enumerating all cocycles need not fit the time limit.

For each choice form two associative skew group algebras over $\mathbb F_p$. For the first use a free left $E$-space with symbols $u_g$ indexed by $J$ and relations
$$
             u_g b=\chi(g)(b)u_g,\qquad u_g u_h=\alpha(g,h)u_{gh}.
$$
Associativity is the cocycle identity. The second uses $\alpha^{-1}$ with the **same** field action. Their dimensions over the prime field are $f|J|$. Obtain one copy of each simple module of each algebra by decomposing the semisimple quotient of the regular algebra with its quotient map. Use [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18), in the deterministic version polynomial also in $p$. The column modules of the simple factors give the required list over $\mathbb F_p$. The embedded field $E$ acts on each, so ordinary linear algebra gives bases over $E$.

Try all pairs of simple modules $W,Z$, one per algebra, with $f\dim_E(W)\dim_E(Z)=d$. On $W\otimes_E Z$ the maps
$$
                         w\otimes z\longmapsto u_g w\otimes u'_g z
$$
are well defined and $\chi(g)$-semilinear. They form an ordinary prime-field representation since the factors cancel. List all prime-field $J$-isomorphisms $V\to W\otimes_E Z$. One nonzero source vector generates by irreducibility. Try its $n$ possible images, propagate on its orbit, and test the resulting linear maps. Pull back $\operatorname{End}_E(W)\otimes 1$ along every isomorphism, removing duplicate subspaces. Every output is a normalized simple algebra.

## 3. Completeness

Let $\mathcal A$ be any required algebra. It is a full matrix algebra over its finite center $E$. As a unital module, $V$ is a sum of identical columns. Thus in some coordinates
$$
          V=W\otimes_E Z,\qquad \mathcal A=\operatorname{End}_E(W)\otimes 1 .
$$
Conjugation by $J$ on the center gives $\chi$. For each $g\in J$, cancel entrywise $\chi(g)$ on the coordinates of the tensor product, leaving an $E$-linear normalizer. Its action on the first matrix algebra is inner. Indeed twisting the column module by this action gives another simple module of the same matrix algebra, hence an isomorphic one. After removing a first-factor matrix implementing the action, what remains centralizes the algebra and so lies in $1\otimes\mathrm{GL}_E(Z)$ by the matrix units. Undoing the field correction expresses $g$ as a tensor of two invertible $\chi(g)$-semilinear maps.

Such factorizations differ only by reciprocal scalars. Choose identity lifts at the identity. The resulting products on the two factors have reciprocal factor sets, the first a normalized cocycle for the chosen field action by associativity. Rescale reciprocally so that it is exactly the representative selected in Section 2. Both factors must be simple modules for the indicated skew algebras, since tensoring a proper nonzero stable $E$-subspace with the other factor gives a proper nonzero $J$-submodule of $V$. Module isomorphisms in Section 2 respect the embedded field. Their tensor product therefore gives one of the prime-field intertwiners tried there, and its pullback returns $\mathcal A$. This proves the theorem. $\square$
