# Lexicographic canonical forms for tensor isomorphism are NP-complete

Written proof, not independently audited.

## 0. Setting

F is a finite field F_q (fixed; the hardness holds for every fixed q). A 3-way array is given as a matrix tuple **A** = (A_1, …, A_s), A_k ∈ F^{n×n'}. The group GL_n(F) × GL_{n'}(F) × GL_s(F) acts by

  (**A**·(P, Q, R))_k = Σ_l R_{kl} · P A_l Qᵀ.

This is 3-tensor isomorphism (3-TI) in the matrix-space model of Grochow–Qiao: **A** and **B** are in one orbit iff the matrix spaces span(**A**), span(**B**) are equivalent under (P, Q) and have equal dimension, and the number of zero slices is preserved. It is the same problem as matrix code equivalence.

**Order.** Fix any total order on F in which 0 is the least element; let ω be the largest element. Read **A** as a word of length s·n·n': slice A_1 row by row, then A_2, and so on. The *lex-leader* LL(**A**) is the lexicographically least word in the orbit of **A**.

**LEX-LEADER (decision).** Input: **A** and a word w of the same length. Question: is LL(**A**) ≤_lex w?

LEX-LEADER is in NP: a witness is (P, Q, R) with **A**·(P, Q, R) ≤_lex w, checked in polynomial time. The function LL is computable in FP^NP by fixing the word one letter at a time with LEX-LEADER queries.

## 1. Two lemmas

**Lemma 1.1 (leading zeros of one matrix).** Let M ∈ F^{n×n'} be nonzero of rank ρ. The maximum, over P ∈ GL_n, Q ∈ GL_{n'}, of the number of leading zeros of the row-major word of P M Qᵀ is n'(n − ρ) + n' − 1.

*Proof.* Upper bound: if the first k rows of P M Qᵀ vanish then its rank is at most n − k, so k ≤ n − ρ; if k = n − ρ, row k + 1 is nonzero (otherwise the rank is below ρ) and contributes at most n' − 1 leading zeros. So the count is at most n'(n − ρ) + n' − 1. Lower bound: the matrix with ones at positions (n − ρ + i, n' + 1 − i), i = 1, …, ρ, and zeros elsewhere has rank ρ (ρ ≤ min(n, n')), and every rank-ρ matrix is equivalent to it; its first n − ρ rows vanish and row n − ρ + 1 is the last unit vector. ∎

**Lemma 1.2 (first slice).** If A_1, …, A_s are linearly independent, the first slices of the orbit of **A** are exactly the matrices P M Qᵀ with M ∈ span(**A**) ∖ {0} and P, Q invertible.

*Proof.* The first slice of **A**·(P, Q, R) is P (Σ_l R_{1l} A_l) Qᵀ. The first row of an invertible R is an arbitrary nonzero vector, and independence makes Σ_l R_{1l} A_l nonzero. ∎

**Corollary 1.3.** If A_1, …, A_s are independent and ρ_min is the least rank of a nonzero element of span(**A**), then LL(**A**) begins with exactly n'(n − ρ_min) + n' − 1 zeros.

*Proof.* Since 0 is the least letter, a word with more leading zeros is lexicographically smaller, so LL(**A**) maximises the number of leading zeros over the orbit. Every first slice is nonzero (Lemma 1.2), so that number is the number of leading zeros of the first slice. By Lemmas 1.1 and 1.2 its maximum is max over ranks ρ ≥ ρ_min of n'(n − ρ) + n' − 1, attained at ρ = ρ_min. ∎

## 2. NP-completeness

**Theorem 2.1 (PROVED).** For every finite field F_q, LEX-LEADER for 3-TI over F_q is NP-complete under deterministic polynomial-time many-one reductions.

*Proof.* Reduce from MINIMUM DISTANCE over F_q: given a generator matrix G ∈ F_q^{s×n} of rank s with rows g_1, …, g_s and an integer w with 1 ≤ w ≤ n, is there a nonzero codeword of Hamming weight at most w? This is NP-complete under deterministic reductions: over F_2 by Vardy (1997), over every finite field by Austrin–Khot (deterministic gap reduction, which in particular gives exact hardness).

Map (G, w) to **A** = (diag(g_1), …, diag(g_s)) ∈ (F^{n×n})^s and the word w₀ = 0^L ω^{s n² − L} with L = n(n − w) + n − 1.

- rank(Σ_k x_k diag(g_k)) = rank diag(Σ_k x_k g_k) = wt(Σ_k x_k g_k), so ρ_min = d(C), the minimum distance, and the slices are independent because the g_k are.
- LL(**A**) ≤_lex w₀ iff LL(**A**) has at least L leading zeros: if it has at least L, the remaining letters are ≤ ω, so it is ≤ w₀; if it has fewer, its first nonzero letter sits where w₀ has 0, so it is > w₀.
- By Corollary 1.3, LL(**A**) has n(n − d(C)) + n − 1 leading zeros, which is ≥ L iff d(C) ≤ w.

So d(C) ≤ w ⟺ LL(**A**) ≤_lex w₀. The map is computed in polynomial time. Membership was shown in §0. ∎

**Corollary 2.2 (PROVED).** The following lex-leader problems are NP-complete over every F_q, by the same reduction or a one-line padding:
(a) matrix code equivalence (canonical generator tuple of a matrix code);
(b) d-tensor isomorphism for every d ≥ 3 (pad with modes of dimension 1; the GL_1 factors act by scalars, which do not change zero patterns or orbits beyond what R already does);
(c) homogeneous bilinear-system instances under change of unknowns and row operations (the coefficient data of such a system is a matrix tuple acted on exactly as above; see the companion package on equivalence of bilinear-system instances).

For d = 2 (one matrix under GL × GL) the lex-leader is determined by the rank and computable in polynomial time. So the lex-leader problem goes from P to NP-complete between 2 and 3 modes, the same transition Grochow–Qiao observe for isomorphism problems (Remark 3.3 of their paper), but landing at NP-completeness instead of TI-completeness.

**Theorem 2.3 (alternating matrix spaces; PROVED).** Let **A** = (A_1, …, A_s) be a tuple of alternating N × N matrices, with GL_N × GL_s acting by (**A**·(P, R))_k = Σ_l R_{kl} P A_l Pᵀ (alternating matrix space isometry, TI-complete by Grochow–Qiao). Its lex-leader problem is NP-complete over every F_q, including characteristic 2.

*Proof.* Alternating forms of rank 2t are congruent over every field to the form whose only nonzero entries pair rows N − 2t + i with N + 1 − i (i = 1, …, t), with entries ±1. In it rows 1, …, N − 2t vanish and row N − 2t + 1 is a multiple of the last unit vector. If the first k rows of an alternating matrix vanish, so do its first k columns, so the rank is ≤ N − k; hence the analogue of Lemma 1.1 holds with ρ = 2t and the maximum N(N − 2t) + N − 1. Lemma 1.2 and Corollary 1.3 go through with P Pᵀ in place of P Qᵀ. Map a codeword c ∈ F_q^n to J(c) = Σ_i c_i (E_{2i−1, 2i} − E_{2i, 2i−1}) ∈ F^{2n×2n}, which is alternating of rank 2·wt(c), and set N = 2n, L = N(N − 2w) + N − 1. ∎

## 3. Contrast with isomorphism

**Proposition 3.1 (KNOWN ingredients, composition PROVED).** If LEX-LEADER for 3-TI over F_q is polynomial-time Turing reducible to 3-TI over F_q, then the polynomial hierarchy collapses to its second level.

*Proof.* 3-TI over F_q is in NP ∩ coAM (Grochow–Qiao, Remark 3.4, by the graph-isomorphism protocol). Every set in NP ∩ coAM is low for Σ₂ᵖ (Schöning 1988). If SAT ≤_T^p 3-TI then Σ₃ᵖ = Σ₂ᵖ^{SAT} ⊆ Σ₂ᵖ^{3-TI} = Σ₂ᵖ. ∎

So: a polynomial-time canonical form for TI, if one exists, cannot be the lex-leader for any order with 0 least unless P = NP, and lex-leaders are not even computable from a TI oracle unless the hierarchy collapses. The graph analogue (lex-least adjacency matrix is NP-hard) is due to Babai and Luks; the tensor version above uses rank in place of the graph-theoretic gadgets, and its source of hardness is the minimum distance of codes (equivalently, homogeneous MinRank on diagonal matrix spaces).

## 4. Self-check

- Lemma 1.1 needs ρ ≤ min(n, n') (automatic) and uses only that equivalence classes of matrices are classified by rank.
- The step "lex-least maximises leading zeros" uses that 0 is the least letter. For an order in which 0 is not least the argument does not apply; we make no claim there.
- Lemma 1.2 needs independent slices. The reduction provides them, and hardness only needs those instances; for inputs with dependent slices the lex-leader has leading zero slices and we make no separate claim.
- Theorem 2.3 uses Pᵀ on the right; the canonical alternating form above has ±1 entries, and the leading-zero count does not depend on which nonzero values appear.
- Weakest step: the imported NP-hardness of exact minimum distance over odd-characteristic fields (Austrin–Khot; we use only the exact consequence of their gap theorem). Over F_{2^k} it suffices to use Vardy plus extension of scalars, which preserves minimum distance.

## 5. Open

- Is LL for 3-TI FP^NP-complete (compare Krentel's lex-max satisfying assignment)?
- Symmetric matrix spaces and cubic forms: the analogue of Lemma 1.1 depends on isotropy (the first row of a block can be a unit vector only if the block form is isotropic), so the clean count fails; the complexity of their lex-leaders is open.
- Lex-leader for matrix tuple equivalence (R fixed to the identity), where isomorphism is in polynomial time.

## References

J. A. Grochow, Y. Qiao, Isomorphism problems for tensors, groups, and cubic forms: completeness and reductions, arXiv:1907.00309 (SIAM J. Comput. 2023). A. Vardy, The intractability of computing the minimum distance of a code, IEEE Trans. Inform. Theory 43 (1997). P. Austrin, S. Khot, A simple deterministic reduction for the gap minimum distance of code problem, ICALP 2011 / IEEE Trans. Inform. Theory 2014 (arXiv:1010.1481). U. Schöning, Graph isomorphism is in the low hierarchy, J. Comput. System Sci. 37 (1988). L. Babai, E. M. Luks, Canonical labeling of graphs, STOC 1983. M. W. Krentel, The complexity of optimization problems, J. Comput. System Sci. 36 (1988).
