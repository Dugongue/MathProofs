# Finite companion counts of arbitrary computably enumerable degree

Fix the smooth projective geometrically integral variety $X=X_1$ over $\mathbb Q$ from [the product lemma](Companions.md). It is simply connected over $\mathbb C$ and has Kodaira dimension zero. For an algebraic extension $K/\mathbb Q$, define $c_K(n)$ to be the number of $K$-isomorphism classes of smooth projective varieties isomorphic to $X^n$ over every completion of $K$. Take $c_K(0)=1$.

**Theorem.** There is one sequence of local fields, one finite extension of $\mathbb Q_p$ for each prime $p$ and $\mathbb R$ at infinity, with the following property. For each computably enumerable set $W\subseteq\mathbb N$ there is a computable totally real algebraic field $K$ with precisely those completions up to isomorphism above each rational place, such that

* every $c_K(n)$ is finite,
* the function $n\mapsto c_K(n)$ has exactly the Turing degree of $W$,
* truth of first-order ring sentences with parameters in $K$ in all completions is decidable, as is truth at all places above all but finitely many rational primes.

Replacing everywhere local isomorphism by local isomorphism above all but finitely many rational primes gives exactly the same companion classes. The field is fixed as $n$ varies.

## 1. The counting formula

Use the common field $M$ in [Arithmetic, Theorem 1](Arithmetic.md). For every second-countable profinite group $H$ the construction there gives a subfield $K$ over which $M$ is the maximal everywhere completely split extension and $\operatorname{Gal}(M/K)\simeq H$. We have a bijection
$$
 \{\text{companions of }X^n\text{ over }K\}/\simeq_K
 \longleftrightarrow
 \{\text{continuous }H\text{-sets of size }n\}/\simeq_H .
$$
Indeed isomorphism over any one completion ensures geometric isomorphism by specialization over a finitely generated $K$-algebra. Forms correspond by [Companions, §2](Companions.md) to finite absolute Galois sets. To compare with the split form, every decomposition group must act trivially. This says precisely that the finite Galois extension cut out by the action splits completely at every place. By [Arithmetic, §1](Arithmetic.md) this is equivalent to containment in $M$, even if a finite set of rational primes is excepted. The action therefore factors through $H$, and conversely every such action works.

In particular let $b_d(H)$ be the number of conjugacy classes of open subgroups of index $d$. If all are finite, orbit decomposition gives the formal identity
$$
                  \sum_{n\ge0} c_K(n)t^n
                  =\prod_{d\ge1}(1-t^d)^{-b_d(H)} .
                  \tag{1}
$$
There is one independent multiplicity for each transitive action. The two sequences determine each other effectively since at degree $d$ the contribution from the new factor is exactly $b_d(H)$. If some $b_d(H)$ is infinite, then so is every $c_K(n)$ for $n\ge d$ by adjoining fixed points. Such counts are at most countably infinite since finite continuous actions factor through a countable sequence of finite quotients.

## 2. Procyclic groups with prescribed missing primes

Index the primes $p_i$ in increasing order starting at $i=0$. Take
$$
                 H=\prod_{i\notin W} C_{p_i}.
$$
This group is procyclic by the Chinese remainder theorem. It has a computable inverse sequence even when membership in $W$ is undecidable. At stage $s$ take the product over $i\le s$ not enumerated by stage $s$. Map the next product back by projection to surviving coordinates and the identity element in deleted coordinates. Permanently surviving coordinates are free, and every eventually deleted coordinate must be trivial in the limit. The possibly nonsurjective maps are allowed in [Arithmetic, Theorem 1](Arithmetic.md), giving a computable presentation of $K$ and the stated local decision procedures.

Each finite continuous quotient factors through finitely many coordinates. Thus $b_d(H)=1$ for squarefree $d$ with every prime divisor outside the indexed set $\{p_i:i\in W\}$, and is zero otherwise. This includes $b_1(H)=1$. Formula (1) proves finiteness. With an oracle for $W$ only primes at most $n$ need testing for the coefficient of $t^n$. In the other direction recover $b_{p_i}(H)$ from the counts up to $p_i$. It vanishes exactly for $i\in W$. This proves both reductions. All fields use the same $M$, and their completions identify with its completions under inclusion. $\square$

In fact a direct comparison with the ordinary partition function is possible if one uses $\prod_{i\notin W}\mathbb Z_{p_i}$ instead. Use cyclic groups of order $p_i^{s+1}$ at stage $s$ with the same deletions and reduction maps. Then the coefficient counts partitions allowing exactly the parts coprime to every $p_i$ indexed by $W$, by the same finite quotient argument.

## 3. Undecidability of finiteness in a single smooth family

There is also **one** computable totally real multiquadratic field $K$ with local degrees at most two and the two local decision procedures above, for which the fixed family
$$
                              X_1\times X_t
$$
has one companion or countably infinitely many on rational parameters. Infinitude is computably enumerable complete. Moreover the companions of $X_1^2$ **all have models over $\mathbb Q$**, and isomorphism over $K$ on an explicit computable list of these models is universal among computably enumerable equivalence relations.

Use the field constructed in [Arithmetic, §§5–6](Arithmetic.md) from the binary vector space on the vertices of the universal enumerable graph modulo the edge relations. This space has countably infinite dimension, since it has a basis indexed by components and different rows never meet. It is the whole kernel of the map on square classes from $K$ to its completions. Every element has a representative $a\in\mathbb Q^\times$.

When $t\not\sim1$ the two distinct factors admit only the trivial form, by [the product lemma](Companions.md). When $t\sim1$, a form of the square corresponds to a quadratic étale algebra. The companions are precisely the elements of the indicated square-class kernel, including the split algebra. A rational model is the restriction of scalars of $X_1$ from $\mathbb Q[T]/(T^2-a)$ after base change to that algebra. Taking the vertex representatives $a=q_x$ of [Arithmetic, §6](Arithmetic.md) realizes the universal relation, since two such forms coincide exactly when the two vertices lie in the same component. The class of $1$ under $\sim$ is computably enumerable complete, proving the finiteness dichotomy. $\square$


## 4. The same counts after localization and reduction

In both results the fields can be chosen so that, for every fixed input variety in question, its companions have pairwise distinct images in
$$
 \left(K_0(\mathrm{Var}_K)[\mathbb L^{-1}]\otimes_{\mathbb Z}\mathbb Q\right)_{\mathrm{red}}.
$$
In particular even the sequence counting distinct classes in this ring can be finite term by term and have arbitrary computably enumerable degree.

To make a single choice for all powers, let $b$ be the second Betti number of $X$ and choose a prime $\ell>b$. By comparison the second $\ell$-adic cohomology of $X$ has dimension $b$. It is positive by projectivity and positive dimension. Choose an invariant $\mathbb Z_\ell$-lattice, which exists by compactness, and let $L/\mathbb Q$ be the finite Galois extension cut out by its reduction modulo $\ell$.

In either construction of [Arithmetic](Arithmetic.md) choose the prescribed finite splitting set to include a nonsplit prime for each nontrivial Galois subextension of $L/\mathbb Q$, possible by Chebotarev. Then $M\cap L=\mathbb Q$ because that intersection is Galois and every prescribed prime splits completely in it. These are fixed finite data independent of $W$. In particular every $h\in H$ lifts to an element $g$ of the absolute Galois group of $K$ acting trivially on $L$. Indeed extend the compatible pair on $M,L$ to the algebraic closure. Its trace on the second cohomology of $X$ is $b$ modulo $\ell$, hence nonzero.

In §2 distinct finite $H$-sets have distinct permutation characters. On a common finite cyclic quotient, the number of fixed points of the $j$-th power of a generator is the sum of $d$ times the number of orbits of size $d$ over $d\mid j$. This recovers all orbit counts successively. In §3, for a square of $X$, distinct two-point actions likewise give distinct characters, being a constant one plus the respective quadratic character. Choose $h$ distinguishing the actions and lift as above.

On smooth projective $Z/K$ take
$$
 [Z]\longmapsto
 \sum_i \operatorname{Tr}\bigl(g\mid H^i_{\mathrm{et}}(Z_{\bar K},\mathbb Q_\ell)\bigr)z^i .
$$
This is a ring map by the same Bittner and Künneth argument as in [Companions, §5](Companions.md). The Tate twists now multiply the shifted terms by powers of the inverse cyclotomic character at $g$, so $\mathbb L$ maps to $\chi_\ell(g)^{-1}z^2$. The map thus extends to the displayed reduced ring with values in the domain $\mathbb Q_\ell[z,z^{-1}]$. Since $H^1(X)=0$, the coefficient of $z^2$ on each companion is the trace on $H^2(X)$ times the number of fixed points of $h$ in its indexing set. These coefficients differ. This proves the separation simultaneously with the earlier statements. $\square$


## 5. All powers for pro-$p$ groups

There is a different separation theorem which needs **no disjointness choice**. Over any characteristic-zero field $k$, two forms of $X^n$ whose indexing actions both have finite $p$-group image for the same prime $p$ are isomorphic if and only if their classes agree in the reduced rational Grothendieck ring with $\mathbb L$ inverted. In particular for every pro-$p$ group realized in §1, the ring separates all companions in every fixed degree, even when their permutation characters coincide.

Take the common image $P$ of the two actions together, a subgroup of the product of two finite $p$-groups. Nonisomorphic $P$-sets differ in fixed-point number for some subgroup $J\le P$. Indeed choose a subgroup maximal by order among those with different orbit multiplicities of type $P/J$. A point fixed by $J$ has stabilizer containing $J$. Larger stabilizers make equal contributions, and each orbit of type $P/J$ contributes $|N_P(J)/J|$.

Use the split graded cohomology invariant of [Companions, §5](Companions.md) with coefficients $\mathbb F_p$. The Tate twist in the image of $\mathbb L$ is invertible for tensor product, since its dual gives its inverse. Pass to any common finite quotient of the absolute Galois group carrying the cohomology modules, the action on $P$-sets and the modules in a proposed split additive relation. Take a Sylow $p$-subgroup of the inverse image of $J$. It maps onto $J$ and acts trivially on every one-dimensional Tate twist, whose character has order dividing $p-1$. In particular the exceptional divisor gives a trivial direct summand of the restricted second cohomology.

Now the transfer quotient in [Companions, §5](Companions.md), with $p$ replacing two, vanishes on every term containing a nonfixed orbit and has dimension one on a trivial line. Every proper subgroup has index divisible by $p$, which proves the latter assertion. For every positive power of the difference, the lowest possible nonzero coefficient therefore tests as the same power of the nonzero fixed-point difference times a positive integer. As before this excludes vanishing after localization, rationalization and reduction. $\square$
