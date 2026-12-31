# Recovering a projected group from a hidden flag

Use the notation and constant $\eta$ of [the irreducible lemma](Irreducible.md). Let $S=k^n$, $H\le\mathrm{GL}(S)$ and $D\ge1$ an integer. We aim to certify the order of $H$ when
$$
 \frac{q^{\binom n2}}{|H|_p}\le D. \tag{1}
$$
No generators of $H$ or special basis are supplied. We separate the group argument from its [tensor implementation](Pencils.md). First allow polynomial time in $n,q,D$, using the following operations.

* Test membership in $H$.
* For a complete flag $F$ with $[U_F:H\cap U_F]\le D$, find generators and order of $H\cap B_F$, and test for an element of $H$ sending $F$ to a given flag, returning one on success. Here $B_F$ preserves the flag and $U_F$ acts trivially on each successive quotient.

We force a unique flag and recover generators and the order of $H$. All internal searches after a guess use fixed orders and deterministic choices. A subroutine may also use one unique complete transcript, including on a negative answer.

## 1. Short lists around a guessed flag

Guess $F$ in canonical subspace coordinates. Generate $U_F$ by elementary matrices in a fixed adapted basis. Test $Q=H\cap U_F$ for index at most $D$ by traversing its cosets, comparing them by membership and rejecting on reaching $D+1$. The traversal gives the exact index and generators of $Q$ by Schreier rewriting. Put $d=\log_q[U_F:Q]\le\log_q D$. By Sylow's theorem and triangularization of $p$-groups in characteristic $p$, a guess meeting the index bound exists under (1).

Order the strictly upper entries by increasing distance from the diagonal, breaking ties lexicographically. On matrices of $Q$ with earlier entries zero, each next entry is an additive homomorphism, since cross terms involve earlier entries. Assign a weight $1-\log_q s$ to this position where $s$ is its image size. The weights sum to $d$. Images and successive kernels are obtained by prime-field elimination or Schreier rewriting. To avoid growing generator lists, compress a unitriangular generator list by sifting each matrix through retained prime-field pivots. Cancel available leading values with powers of retained matrices and insert each nonzero remainder. The retained elements generate every input generator and belong to the original subgroup. There are at most $[k : \mathbb F_p]\binom n2$ independent insertions. Apply this compression after each kernel calculation.

Every $Q$-invariant complete flag is $u w F$ for an upper unitriangular $u$ and permutation $w$ by Bruhat decomposition. Since $Q$ acts trivially on its one-dimensional quotients, $u^{-1}Qu\le U_F\cap wU_Fw^{-1}$. Conjugation by $u$ preserves the leading entry of a matrix minus identity. Thus every position $(i,j)$ with $i<j$ and $w^{-1}i>w^{-1}j$ must have weight one. Enumerate subsets of the at most $\lfloor d\rfloor$ weight-one positions, keeping inversion sets of permutations. A cell has $q^{\ell(w)}$ elements, explicitly enumerated by echelon forms with these inversion entries free. Equivalently the unitriangular groups supported on the inversion set and its complement have trivial intersection and product of sizes $|U_F|$, so the first is a transversal for the second. Test invariance. This costs polynomial time since $2^d q^d\le D^2$.

Require $Q$ to be a Sylow subgroup of $H$. Check that none of the listed flags $G$ has a larger $H\cap U_G$. Each contains $Q$ inside its unitriangular group, so each traversal stays within budget. A Sylow subgroup containing $Q$ fixes some flag on the list, proving the test.

## 2. Generators even with coupled factors

Fix a prefix of $F$, possibly empty, ending at $A$. Let $J$ be its stabilizer in $H$. It contains $Q$. Use all listed flags $G$ extending the prefix. For each include generators for $H\cap B_G$. In this section positions refer to $S/A$ in a basis adapted to $G$.

Project $Q$ to the quotient. It has index at most $q^d$ in the quotient unitriangular group, by surjectivity of the ambient projection. Compute its pivot weights anew. Enumerate collections of disjoint consecutive coordinate intervals of lengths $m_i\ge2$ such that each contains a position of weight at least $\eta$ and
$$
                        \sum_i m_i^2\le d/\eta .
$$
Include the empty collection. Choose a subset of the at most $d/\eta$ witness positions, one per interval, sort by first coordinate, assign lengths of total at most $d/\eta$, and give the offset of the first coordinate within each interval. There are $2^{O(d/\eta)}$ choices by compositions and $\prod m_i\le2^{\sum m_i}$. Bounds involving logarithms can be checked by integer powers.

Allow arbitrary changes of the complete refinements inside those intervals. Also allow an adjacent change on at most one consecutive pair of coordinates disjoint from the intervals. Such a pair has $q+1$ possible intermediate lines. Enumerate all simultaneous changes, using at most $q^{\sum m_i^2}$ basis choices in the intervals. For each resulting flag test whether an element of $H$ sends $G$ to it, and include one if it does. Every element collected lies in $J$.

**Why this suffices.** Consider a composition series for $J$ on $S/A$. It has a complete refinement fixed by $Q$, by triangularizing on each quotient. Its lift with the prefix is one of the $G$ considered above. Fix this $G$ for the proof only. In each composition interval of dimension $m_i\ge2$ let $e_i$ be the sum of the internal weights. Select exactly those with $e_i\ge\eta m_i^2$. Each contains a position of weight at least $\eta$, so this collection occurs in the enumeration.

For any union of composition intervals, the joint projection of $Q$ has order at least the product of the pivot image sizes at the included internal positions. Take representatives for each pivot value, zero in earlier positions, and multiply in increasing order. At the first differing choice the corresponding entry differs. Thus the logarithmic $p$-deficit of the joint image of $J$ is at most the sum of the corresponding $e_i$.

On each unselected interval of dimension at least two, the irreducible lemma gives the full special linear group in the projection of $J$. These special linear groups act independently **after forgetting the selected intervals**. To prove this, first use the intervals with perfect special linear groups. The terminal derived subgroup of the joint image projects onto each such special linear group, since determinants have abelian image. Modulo centers this is a subdirect product of nonabelian simple groups by simplicity of $\mathrm{PSL}_m(q)$ outside $(m,q)=(2,2),(2,3)$. A proper such subdirect product links some pair by an isomorphism. Indeed induct on the number of factors. Once the projection on all but the last is full, the image in the last factor of its kernel is full or trivial by simplicity. In the latter case the last factor is a quotient of the preceding product, hence comes from one factor by commutation and simplicity.

A linked pair is impossible. The joint image normalizes this diagonal link. In the projective general linear groups its two projective actions are determined by either one, since the centralizer of the projective special linear group there is trivial. Indeed a lift commutes with each elementary transvection up to a scalar, which is one by its eigenvalues. The elementary matrices force a scalar centralizer. Thus the $p$-part of the pair has size at most $q^{\binom{m_i}2}$, with $\binom{m_i}2=\binom{m_j}2$ by isomorphism and centers of order prime to $p$. The deficit is at least $\binom{m_i}2$, contradicting $e_i+e_j<\eta(m_i^2+m_j^2)$. Once full modulo centers, the terminal derived image is full by perfection, since central corrections disappear from commutators.

For the exceptional solvable factors any positive weight is one and the unselected intervals of this kind have no loss. The simultaneous projection of $Q$ on them contains the product of their upper unitriangular groups by the pivot estimate. The terminal derived subgroup kills these solvable projections. Its perfect projections can therefore cancel any correlations of those $p$-elements on the perfect factors, where they have determinant one. Conjugation then gives independent special linear groups on the exceptional factors too.

The collected subgroup acts transitively on tuples of complete refinements of the unselected intervals. Each single adjacent change is possible, allowing arbitrary movement in selected intervals. From an already reached tuple pull the next change back by the word reaching it and use the corresponding collected element. Complete flags are connected by adjacent changes, as is seen in a common adapted basis by adjacent permutations. For any $j\in J$ we can consequently cancel its changes on the unselected intervals. The remaining changes lie in the enumerated intervals and were tested too. The residual element stabilizes $G$ and was included by generators. This proves generation.

## 3. Canonical flag and order

At prefix $A$ find the lexicographically least nonzero vector of $S/A$ fixed by some Sylow $p$-subgroup of $J$, in fixed quotient coordinates independent of the rest of the guess. Require the next cut to be its line modulo $A$. This rule is intrinsic. At each step a full Sylow subgroup of $H$ remains in the next prefix stabilizer, since one fixes the chosen vector modulo $A$. At the final flag such a subgroup lies in $U_F$. Thus a uniquely forced flag passes whenever (1) holds.

Here is the polynomial calculation of the rule. In quotient coordinates adapted to $F$, separate nonzero vectors by their last nonzero position $i$ and value $c$. Write them uniquely as $(I+t e_i^*)(ce_i)$ with $t$ in the preceding span. Lift those shears to $U_F$ acting identically on the prefix. Partition the parameter $t$ by equality of the cosets $Q(I+t e_i^*)$. Each part is affine over $\mathbb F_p$, since the shear group is elementary abelian. Compute these parts by a coset traversal on this subgroup and Schreier generators for its intersection with $Q$, followed by linear algebra. There are at most $D$ per stratum. Two vectors in one part are $Q$-related.

Join two parts whenever a generator of $J$ or its inverse maps a vector of one into the other. This is an affine intersection test. The components are precisely the $J$-orbits. Select those meeting the common fixed space of $Q$ by another linear test. Sylow conjugacy shows that their union is precisely the desired set. Lexicographic minimization on each affine part uses successive linear feasibility for prime-field digits. At most $q$ digit values are tried. The index for the next cut is the number of vectors in the union of the orbits of all nonzero scalar multiples of the chosen vector, divided by $q-1$. Sum sizes of disjoint parts, counting each once. Multiplying the indices and the final $|H\cap B_F|$ gives $|H|$.

Thus all guessed data reduce to one canonical flag with uniquely reproducible calculations. The empty prefix calculation also gives generators for $H$.

