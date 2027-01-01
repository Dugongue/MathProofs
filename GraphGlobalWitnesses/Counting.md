# Counting comparisons by the subgroups they expose

Work on explicit graphs, optionally with named vertex colors. A comparison means an actual color-preserving isomorphism. Products act right to left. Put $G=\operatorname{Aut}X$. On a positive input the set $\mathcal I$ of comparisons $X\to Y$ is a right $G$-torsor. Fix any one lexicographic order of the image strings, using polynomial-time deterministic orders on the two vertex sets. None of $G$, its orbits or a seed comparison need be supplied.

## 1. A uniform verifier

Fix a deterministic polynomial-time rule giving generators for $H_f\le G$ from a comparison $f$. Write
$$
 C_f=fH_f,\qquad m_f=[G:H_f].
$$
Assume the following implication for all comparisons, before any rejection tests.
$$
 g\in C_f\quad\Longrightarrow\quad H_g\le H_f. \tag{1}
$$
Equivalently, $g\in C_f$ implies $C_g\subseteq C_f$. Fix an integer $D\ge 1$ computable in polynomial time and bounded by a polynomial in the input length.

Guess one map in fixed width with one encoding per map. Verify it on all vertices and pairs. Require $f$ to be the least element of $C_f$, computed by successive point images and stabilizers. In addition perform the following deterministic test.

* In $H_f$ form a polynomial list of elements meeting every left coset of every subgroup of index at most $D$.
* Reject if any listed $w$ gives $H_{fw}<H_f$.

Additional deterministic polynomial-time tests may reject on exhibiting any $g\in C_f$ with $H_g<H_f$. Orders, membership, point stabilizers, greedy coset minimization and generator reduction use the polynomial permutation group algorithms of [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). The tests recompute the subgroup rule alone, without recursively invoking the verifier.

**Construction of the list.** Pair each generator with its inverse as two labels, and include a pair of identity labels. Let $\pi$ interchange each pair. For each $1\le s\le D$ use the deterministic traversal sequence of [Reingold, Theorem 5.4](https://omereingold.wordpress.com/wp-content/uploads/2014/10/sl.pdf#page=15) with inputs $1^s,\pi$. Include the identity and the successive products starting at identity, multiplying on the left by the indicated generators. For any $L\le H_f$ of index $s$, on the vertices $aL$ use the edge with label $i$ to $s_i aL$, with reverse label $\pi(i)$. This is a connected regular graph in the rotation-map model, allowing loops and parallel edges. The same sequence visits every coset for every such $L$. The traversal sequence algorithm is log-space with polynomial output and time. In particular one never enumerates the subgroups.

**Completeness.** On a positive input take an inclusion-minimal set among the $C_f$, then its least element $u$. By (1) every element of this set has exactly this set as its own coset, so $u$ passes. On a negative input there are zero accepting words. This is a verifier for GI on all inputs. It gives no nonisomorphism certificate.

## 2. Bounds

Let $S$ be the accepted comparisons and let expectations be uniform over **all** comparisons on a positive input. Then
$$
 1\le |S|\le
 \min\left\{
 \operatorname{lcm}_{g\in\mathcal I}m_g,\quad
 \mathbb E_g\left[m_g\left(1+\frac{m_g-1}{D+1}\right)\right]
 \right\}. \tag{2}
$$
Moreover for any real $1\le M\le D$,
$$
             \sum_{f\in S,\ m_f\le M}\frac{1}{m_f}\le1. \tag{3}
$$
Thus at most $\lfloor M\rfloor$ such words survive, with **no** condition on the indices of the other words. If every $m_g\le D$, the answer is exactly one word per inclusion-minimal coset.

**Proof.** For distinct realized cosets $C$ put $U_C=\{g:C_g=C\}$. These nonempty sets partition $\mathcal I$. By (1), $C$ is the disjoint union of $U_E$ over $E\subseteq C$ among realized cosets. Induction on size shows that every $|U_C|$ is divisible by $\gcd_g |H_g|=|G|/\operatorname{lcm}_g m_g$. There is at most one accepted minimum per coset. This proves the first bound.

For fixed $g$, each accepted $f$ with $g\in C_f$ is least in $fH_g$, since $H_g\le H_f$. These are distinct cosets of $H_g$ so there are at most $m_g$ such $f$. At most one has $H_f=H_g$. Each other has $[H_f:H_g]>D$, since the list otherwise hits $f^{-1}gH_g$, and every comparison in $gH_g$ has subgroup contained in $H_g$. Its weight $m_f$ is therefore at most $m_g/(D+1)$. Now
$$
 |S|=\mathbb E_g\sum_{f\in S,\ g\in C_f}m_f,
$$
by counting each $f$ with probability $1/m_f$. This gives (2).

For (3), if two such cosets intersect at $z$, their intersection is $z(H_f\cap H_{f'})$. Its relative index on either side is at most the other subgroup's index in $G$, hence at most $D$. The list on each side hits the intersection. By (1) and survival this gives both subgroup inclusions, so the cosets and their minima coincide. Disjointness gives (3). Finally if all $m_g\le D$, every nonminimal coset contains a proper realized subcoset of relative index at most $D$, which the list detects. This proves the exact assertion.

## 3. Consequences and interfaces

Taking $D=1$ recovers the second-moment estimate $\mathbb E[m_g(m_g+1)/2]$ even if the list just contains identity. A quasipolynomial second moment gives quasipolynomial ambiguity. A polynomial second moment gives polynomial ambiguity. If a polynomial $D$ bounds every index, the sharper bound is $\max_g m_g$. An average can help even when the maximum is much larger. The expectation in (2) includes rejected comparisons.

Any deterministic polynomial-time extra screen on words whose passage implies $m_f\le D$ yields an **ordinary FewP language** of pairs having a passing accepted word, by (3). On any family of positives where some minimal coset's least element passes, it still accepts. One may not infer GI in FewP on all pairs from such a screen. [Motion](Motion.md) gives a test that requires no true group or orbit data.

**One-sided and two-sided preprocessing.** If a fixed computed $A\le G$ lies in all $H_f$, also $|S|\le [G:A]$ since each survivor is least in $fA$. If a fixed $B\le\operatorname{Aut}Y$ lies in every $fH_ff^{-1}$, there is at most one survivor in each $BfA$, since that whole set is in $C_f$ for every representative. In particular a default rule is
$$
 H_f=\langle A,f^{-1}Bf\rangle .
$$
Indeed replacement of $f$ by $fh$ with $h\in H_f$ only conjugates the second generating subgroup by a member of the join. Each $m_f$ divides $\gcd([G:A],[\operatorname{Aut}Y:B])$. See also the [two-sided pin test](../GraphPinsAndAmbiguity/History.md). More generally an extensive, monotone, idempotent subgroup operator on subgroups of $G$, computable on these joins, may be applied to the join. The two generators at the new comparison are contained in the old closed subgroup, so (1) follows.

**Unrestricted fallback.** For each fixed positive integer $a$, the [short pin theorem and its proof](../GraphPinsAndAmbiguity/History.md) give a deterministic source list $P$ and generators of $K=G_{(P)}$ with
$$
 d=|P|\lceil\log_2(n+1)\rceil
 =O_a(1+n\,2^{-a(\log_2(n+1))^{1/3}}).
$$
Here $n$ is the common order. The theorem also computes the full extension coset of any proposed images of $P$ in polynomial time. We use the version based on [Babai](https://arxiv.org/abs/1512.03547) with the corrected string analysis in [Helfgott, Bajpai and Dona, p. 38](https://arxiv.org/pdf/1710.04574#page=38). No improved exponent for general strings is needed.

Whenever $K\le H_f$ throughout, guess just the pin images in $d$ bits, rejecting invalid codes. Compute the least extension in the fixed order and test it as above. Every accepted full map is already least in its $K$-coset of extensions, and hence occurs exactly once. Thus all the counts still apply, and also
$$
                  |S|\le [G:K]\le 2^d. \tag{4}
$$
The order need not put the pins first. The use of $K$ here is important. Intersecting arbitrary independent selection rules can destroy completeness. In particular replacing $H_f$ by an arbitrary larger group need not preserve (1).
