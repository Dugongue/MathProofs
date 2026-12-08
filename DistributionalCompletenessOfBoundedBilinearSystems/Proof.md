# Distributional completeness of bounded bilinear systems, and the flatness barrier

Written proof, not independently audited.

## 0. Setting and definitions

Fix a nonzero bilinear map B: Z^m × Z^n → Z^p. A *B-system* has left unknowns u_1, …, u_r ∈ Z^m, right unknowns v_1, …, v_r ∈ Z^n and rows Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) = c_q (1 ≤ q ≤ s). BQBLIN_N(B) is the set of systems with a solution in the box [−N, N]. We use from the package FeasibleManinBilinearSystems (FMBS):

- the adjoint ring 𝒜 and its centre C, a primitive idempotent e of C (FMBS Lemma 1.1);
- the centre compiler and the system S_φ attached to a 3-CNF φ (FMBS Construction 1.2);
- FMBS Theorem 2.1(a): for N ≥ N_B, φ is satisfiable ⟺ S_φ has an integer solution ⟺ S_φ has a solution in [−N_B, N_B].

**Levin's framework.** A distributional problem is a pair (L, μ), μ = (μ_ℓ) a probability distribution on instances (we use a single distribution on all strings, as Levin does). μ is *P-computable* if its cumulative distribution μ*(x) = Σ_{y ≤ x} μ(y) is computable in polynomial time, for the standard order (shorter strings first, then lexicographic). DistNP is the class of (L, μ) with L ∈ NP and μ P-computable. A (deterministic) *average-case reduction* from (L, μ) to (L', μ') is a polynomial-time f with x ∈ L ⟺ f(x) ∈ L' and the *domination* condition: for some polynomial π,

  μ'(y) ≥ (1/π(|y|)) · Σ_{x : f(x) = y} μ(x)  for every y.

AvgP is closed under such reductions (Levin 1986; Gurevich 1991; Ben-David, Chor, Goldreich, Luby 1992). (L, μ) is *DistNP-complete* if it is in DistNP and every problem in DistNP reduces to it.

**Bounded halting (KNOWN, Levin 1986; see Goldreich's survey "Notes on Levin's theory of average-case complexity").** BH is the set of triples (M, x, 1^t) such that the nondeterministic machine M accepts x within t steps. With

  μ_BH(M, x, 1^t) = c_0 · 2^{−|M|} |M|^{−2} · 2^{−|x|} |x|^{−2} · t^{−2},

(BH, μ_BH) is DistNP-complete under deterministic average-case reductions.

## 1. A Levin-style complete distribution for every B

Fix a universal nondeterministic machine U that, on input w = ⟨M, x⟩ (a self-delimiting pair: |M| in unary-doubled binary, then M, then x), simulates M on x, so that M accepts x within t steps iff U accepts w within T(t, |w|) = (t + |w|)^{c_U} steps, for a constant c_U.

**Construction 1.1 (the template G_{t,k}).** For integers t, k ≥ 1 let T = T(t, k) and let φ_{t,k}(w) be the standard Cook–Levin 3-CNF for "U accepts w within T steps", with the k input cells of the first row of the tableau as unit clauses. Compile φ_{t,k}(w) as in FMBS Construction 1.2, except that the k input literals are not compiled as clauses: for input position ℓ the ring variable Z_ℓ of that tableau bit gets the k rows

  β(x^{Z_ℓ}_i, b_j) − w_ℓ · β(x^E_i, b_j) = 0   (all i, j),

which, since E = e on every solution, force Z_ℓ = w_ℓ · e. Call the result G_{t,k}(w). All rows are B-system rows with coefficients in a fixed finite set; w enters only as k coefficient bits w_ℓ ∈ {0, 1}, at fixed positions. Write every coefficient in a fixed-width field, and pad G_{t,k} with repeated copies of a frame row (which change no solution set) so that its length λ(t, k) is a polynomial-time computable injective function of (t, k).

**Lemma 1.2.** (a) G_{t,k}(w) ∈ BQBLIN_{N_B}(B) ⟺ G_{t,k}(w) has an integer solution ⟺ U accepts w within T(t, k) steps. (b) (t, k, w) ↦ G_{t,k}(w) is injective, computable in time poly(t + k), and inverted in polynomial time. (c) For fixed (t, k), w ↦ G_{t,k}(w) is increasing for the lexicographic order.

*Proof.* (a) The modified compilation is the centre compiler applied to the ring circuit "Z_ℓ = w_ℓ E" together with the gates of FMBS Construction 1.2; the rows Z_ℓ = w_ℓ E are constant gates (X = K with K ∈ {0, e}), so FMBS Lemma 1.3, Proposition 1.4 and Theorem 2.1(a) apply verbatim: normalised solutions are satisfying assignments of φ_{t,k}(w), all lifts lie in [−N_B, N_B], and an integer solution of any size yields a satisfying assignment. (b) The length determines (t, k) by injectivity of λ; the coefficient fields at the k fixed input positions give w. (c) The strings G_{t,k}(w) of one length differ only in the k input fields, in order. ∎

**Definition 1.3 (μ_B).** μ_B(G_{t,k}(w)) = c_1 · t^{−2} k^{−2} 2^{−k}, and μ_B = 0 on all other strings (c_1 normalises).

**Lemma 1.4.** μ_B is P-computable.

*Proof.* Given a string y of length L, the pairs (t, k) with λ(t, k) < L number at most poly(L) (λ(t, k) ≥ t + k), and they are enumerated in time poly(L); their total mass is Σ c_1 t^{−2} k^{−2}. If y has length λ(t, k), the mass of strings of that length that are ≤ y is c_1 t^{−2} k^{−2} 2^{−k} · #{w : G_{t,k}(w) ≤ y}, and the count is read off y by Lemma 1.2(c) (compare y with the template outside the input fields, then read the input fields as a binary number). ∎

**Theorem 1.5 (PROVED; pattern KNOWN).** For every nonzero B, (BQBLIN_{N_B}(B), μ_B) is DistNP-complete under deterministic average-case reductions. The same holds for BQBLIN_N(B) for every fixed N ≥ N_B.

*Proof.* Membership: BQBLIN_{N_B}(B) ∈ NP (FMBS Theorem 2.1(b)) and μ_B is P-computable (Lemma 1.4). Hardness: reduce (BH, μ_BH) by f(M, x, 1^t) = G_{t,k}(w) with w = ⟨M, x⟩, k = |w|. Correctness is Lemma 1.2(a) and the choice of U. f is injective, so the domination sum has one term; since k ≤ |M| + |x| + 2 log₂|M| + 2,

  μ_B(f(M, x, 1^t)) = c_1 t^{−2} k^{−2} 2^{−k} ≥ (c_1/4) t^{−2} k^{−2} |M|^{−2} 2^{−|M|−|x|} = (c_1/(4 c_0)) · (|x|²/k²) · μ_BH(M, x, 1^t) ≥ μ_BH(M, x, 1^t) / π(|f(M,x,1^t)|)

for a polynomial π, because |f(…)| ≥ t + k ≥ |M|, |x|. The same reduction works for every fixed N ≥ N_B since Lemma 1.2(a) is box-independent above N_B. ∎

*Remarks.* (i) The randomness of μ_B lives only in k coefficient bits of a fixed template, exactly as in Levin's tiling problem (random first row, fixed tile set). (ii) Livne (Computational Complexity 19 (2010), "All natural NP-complete problems have average-case complete versions") proves that every NP-complete problem with a natural paddability property has a DistNP-complete P-computable version; Theorem 1.5 is an explicit instance of that pattern for B-systems, valid for every nonzero B with a constant box. The novelty is only the explicit form "fixed bilinear template, random coefficient bits"; we did not find this instance in the literature. (iii) As Goldreich observes in his survey, such results show that P-computable is not the same as natural; they do not say that any distribution a cryptographer would use is hard.

**Corollary 1.6 (CONDITIONAL on a worst-case assumption; uses Hirahara 2021).** If UP ⊄ DTIME(2^{O(n / log n)}), then for every nonzero B, (BQBLIN_{N_B}(B), μ_B) ∉ AvgP.

*Proof.* Hirahara (STOC 2021, "Average-case hardness of NP from exponential worst-case hardness assumptions") proves: UP ⊄ DTIME(2^{O(n/log n)}) ⟹ DistNP ⊄ AvgP. AvgP is closed under average-case reductions and (BQBLIN_{N_B}(B), μ_B) is complete by Theorem 1.5. ∎

The proof of Hirahara's theorem is not a black-box worst-case-to-average-case reduction (it goes through meta-complexity of time-bounded Kolmogorov complexity and assumes exponential, not polynomial, worst-case hardness), which is how it avoids the Bogdanov–Trevisan barrier; see the companion package WorstToAverageBarriersForBoundedBilinearSystems.

## 2. The flatness barrier: no natural uniform distribution is complete under deterministic reductions

A distribution μ is *flat* if there is ε > 0 with μ(x) ≤ 2^{−|x|^ε} for all x.

**Theorem 2.1 (KNOWN, Gurevich 1991, Section 8).** If D ∈ DEXP = ∪_c DTIME(2^{cn}), μ is flat, and (D, μ) is hard for DistNP under deterministic polynomial-time average-case reductions, then DEXP = NEXP.

**Lemma 2.2.** For fixed B and N, BQBLIN_N(B) ∈ DEXP.

*Proof.* A system of length ℓ has at most ℓ unknown vectors, so at most (2N+1)^{(m+n)ℓ} = 2^{O(ℓ)} box assignments, each checked in time poly(ℓ). ∎

**Definition 2.3 (shape-uniform distributions).** A *shape* is (r, s, A, H): r left and r right unknowns, s rows, coefficients a^{(q)}_{ij} uniform in [−A, A], right sides uniform in [−H, H]^p, all independent. A *shape-uniform* distribution chooses a shape with any P-computable probability ν(r, s, A, H) and then a uniform system of that shape, encoded with fixed-width fields.

**Lemma 2.4.** If every shape in the support satisfies s r² log₂(2A+1) ≥ λ^ε, where λ is the encoded length of systems of that shape, then the shape-uniform distribution is flat.

*Proof.* The probability of a system is ν(shape) · (2A+1)^{−s r²} (2H+1)^{−ps} ≤ 2^{−s r² log₂(2A+1)} ≤ 2^{−λ^ε}. ∎

In particular the shape-uniform distribution in which the coefficients carry a constant fraction of the length (the usual "random system" model) is flat.

**Theorem 2.5 (PROVED from Theorem 2.1).** For every nonzero B, every N, and every flat P-computable μ on B-systems (in particular every shape-uniform distribution as in Lemma 2.4), if (BQBLIN_N(B), μ) is DistNP-complete under deterministic average-case reductions then DEXP = NEXP.

*Proof.* Lemma 2.2 and Theorem 2.1. ∎

So Theorem 1.5 cannot be upgraded, by deterministic reductions, from μ_B to a uniform distribution on systems of a given shape without proving DEXP = NEXP. Theorem 1.5 escapes Theorem 2.1 because μ_B is not flat: G_{t,k}(w) has length poly(t + k) but probability about 2^{−k}, with k much smaller than the length.

**Open 2.6.** Venkatesan and Levin (1988; journal version Venkatesan–Levin) showed that a flat problem (random edge-coloured digraphs) can be DistNP-complete under *randomized* reductions. Whether some shape-uniform distribution on B-systems is DistNP-complete under randomized reductions is OPEN. By the companion package RandomBoundedBilinearSystemsSharpThreshold, shape-uniform distributions with s ≥ r² + t rows, where (2A+1)^t ≥ (2N+1)^{r(m+n)} · r^{ω(1)}, are solved in errorless average polynomial time (linearisation: the s × r² coefficient matrix has full column rank except with probability at most 2(2A+1)^{r²−s} by Odlyzko's lemma, and then the system is decided in polynomial time), so any complete shape-uniform distribution must live below s ≈ r² rows.

## 3. Self-check

- Lemma 1.2(a): the input rows are constant gates of the centre compiler with K ∈ {0, e}, both of which occur in FMBS; they introduce no new class values, so N_B is unchanged. The equivalence "integer solution ⟺ box solution" is FMBS Remark 2.2 (soundness uses no box).
- Domination: the only loss is the self-delimiting encoding (factor |M|^{O(1)}) and the k^{−2}, t^{−2} weights; T(t, k) is not sampled, it is a function of (t, k), so no loss from the simulation overhead.
- P-computability (Lemma 1.4) needs the length λ(t, k) injective and the input fields at fixed positions with fixed width; both are arranged by padding.
- Theorem 2.5 depends on the exact form of Gurevich's theorem (hardness for DistNP under deterministic polynomial-time reductions with domination, D ∈ DEXP). We read the statement from the paper's abstract and Section 8 summary, not the full proof.
- Weakest step: the exact hypotheses of Gurevich's Theorem 2.1 (DEXP versus EXP; the paper's "RNP" is DistNP with P-computable distributions). Theorem 1.5 itself rests only on FMBS and Levin's completeness of BH.

## References

L. A. Levin, Average case complete problems, SIAM J. Comput. 15 (1986). Y. Gurevich, Average case completeness, J. Comput. System Sci. 42 (1991). S. Ben-David, B. Chor, O. Goldreich, M. Luby, On the theory of average case complexity, J. Comput. System Sci. 44 (1992). R. Venkatesan, L. Levin, Random instances of a graph coloring problem are hard, STOC 1988. N. Livne, All natural NP-complete problems have average-case complete versions, Comput. Complexity 19 (2010). O. Goldreich, Notes on Levin's theory of average-case complexity (survey). S. Hirahara, Average-case hardness of NP from exponential worst-case hardness assumptions, STOC 2021. Repository package FeasibleManinBilinearSystems.
