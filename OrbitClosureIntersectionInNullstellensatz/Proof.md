# Orbit closure intersection for tensor actions reduces to Hilbert's Nullstellensatz

Written proof, not independently audited.

## 0. Setting

Orbit closure intersection (OCI) for a representation X of a reductive group G over ℂ: given x, y ∈ X with rational (or Gaussian-rational) coordinates, decide whether cl(Gx) ∩ cl(Gy) ≠ ∅. Zariski and Euclidean closures agree here.

We treat the tensor tuple sequences of Lysikov–Walter. Here G = GL(V_1) × ⋯ × GL(V_m) with V_i = ℂ^{n_i}, and X is a direct sum of tensor products of copies of the V_i and V_i^*, of dimension polynomial in the parameters. The class TOCI is the closure of these problems under Karp reductions. We also treat the products of special linear groups SL(V_1) × ⋯ × SL(V_m) acting on such X. This includes the tensor action of SL_a × SL_b × SL_c on ℂ^a ⊗ ℂ^b ⊗ ℂ^c, which Lysikov–Walter (Question I.13) and Doğan–Maar–Oliveira–Qiao discuss.

HN_ℂ is the problem of deciding whether a finite system of integer polynomials, given as a list of polynomials in dense or straight-line form, has a common complex zero.
- KNOWN: HN_ℂ is NP-hard and in PSPACE (via effective Nullstellensatz bounds).
- KNOWN: HN_ℂ is in AM under GRH (Koiran 1996).
- Its abstract states that HN_ℂ reduces to approximate polynomial satisfiability, and that this problem lies in the counting hierarchy (arXiv:2610.00644).

Straight-line programs convert to dense systems by one new variable per gate, so the two input forms are interchangeable.

Notation. T ⊆ G is the diagonal torus. The standard basis of X consists of T-weight vectors: coordinate c has a character χ_c ∈ Z^D, D = Σ n_i, with ‖χ_c‖_1 ≤ d, where d is the largest number of tensor factors in a summand. For w ∈ Z^D, D_w(t) = diag(t^{w}) ∈ T acts on coordinate c by t^{⟨χ_c, w⟩}. For the SL case, w is required to have coordinate sum 0 in each block. For a vector z ∈ X put
- P_w(z): keep the coordinates c with ⟨χ_c, w⟩ = 0 and set the others to 0;
- N_w(z): the condition that z_c = 0 for every c with ⟨χ_c, w⟩ < 0.

## 1. A certificate lemma

**Theorem 1.0 (KNOWN; Richardson, Kempf, Birkes).** Let G be reductive over ℂ acting linearly on X, let x ∈ X, and let Z be the unique closed orbit in cl(Gx). There is a one-parameter subgroup λ of G with lim_{t→0} λ(t)x ∈ Z.

Every one-parameter subgroup of G is conjugate into T: λ(t) = g D_w(t) g^{-1} with g ∈ G and w ∈ Z^D. Since scalars commute, conjugating by GL instead of SL gives the same set of one-parameter subgroups in the SL case. Then

  λ(t)x = g · D_w(t) · (g^{-1}x),

so the limit exists iff N_w(g^{-1}x) holds, and then it equals g · P_w(g^{-1}x).

**Lemma 1.1 (small weights; PROVED).** If w works for g and x (the limit exists), then some w′ with integer entries of absolute value at most (dD)^{O(D)} gives the same limit. This is O(D log(dD)) bits per entry.

*Proof.* Let Σ be the support of z = g^{-1}x. The existence condition and the limit depend only on the signs s_c = sign⟨χ_c, w⟩ for c ∈ Σ. Consider the polyhedron

  Q = {w′ ∈ ℝ^D : ⟨χ_c, w′⟩ ≥ 1 for s_c = +, ≤ −1 for s_c = −, = 0 for s_c = 0 (c ∈ Σ); block sums 0 in the SL case}.

It is nonempty, because a large multiple of w lies in Q. A nonempty polyhedron has a minimal face. That face is an affine subspace cut out by turning some constraints into equalities, and it contains a point obtained by solving a square subsystem with integer coefficients of absolute value at most d. By Cramer's rule and Hadamard's inequality, this point is rational with numerators and denominators at most (d√D)^D. Multiply by the common denominator, a positive integer; the signs are unchanged. ∎

**Proposition 1.2 (certificate characterisation; PROVED).** x and y are closure-equivalent iff there exist w, w′ ∈ Z^D with entries bounded as in Lemma 1.1, g, h ∈ GL-products, and k ∈ G, such that:
- N_w(g^{-1}x) and N_{w′}(h^{-1}y) hold;
- k · g P_w(g^{-1}x) = h P_{w′}(h^{-1}y).

*Proof.* (⇐) The two limits x′ := g P_w(g^{-1}x) and y′ lie in cl(Gx) and cl(Gy). Then y′ = kx′ ∈ cl(Gx), because cl(Gx) is G-stable. So y′ lies in both closures.

(⇒) If the closures meet, their intersection is closed, G-stable and nonempty. It therefore contains a closed orbit, which is then the unique closed orbit Z in each closure. Theorem 1.0 gives λ and μ with limits in Z. Lemma 1.1 shrinks the weights. Two points of the single orbit Z differ by some k ∈ G. ∎

## 2. The reduction

**Theorem 2.1 (PROVED).** For every tensor tuple sequence (X; ∏GL(V_i)), and for every SL-product version, OCI ≤ HN_ℂ under deterministic polynomial-time Karp reductions. In particular:
(a) TOCI is contained in the Karp closure of HN_ℂ. So TOCI ⊆ PSPACE, TOCI ⊆ AM under GRH, and TOCI is in the counting hierarchy (via the cited reduction from HN_ℂ to approximate polynomial satisfiability).
(b) The same bounds hold for OCI of SL_a × SL_b × SL_c on 3-tensors, for every SL-product tensor action, and for the null-cone problems (y = 0).

*Proof.* Given (x, y), clear denominators and, for Gaussian-rational data, add a variable ι with ι² + 1 = 0. Then write the system below. Every piece is a polynomial-size arithmetic circuit, encoded with one variable per gate.

1. **Weights.** Use Boolean variables b with b² − b = 0 for the sign-magnitude binary expansions of w and w′, with the length from Lemma 1.1. For each coordinate c, an arithmetised Boolean circuit (AND as a product, NOT as 1 − a) computes the bits neg_c = [⟨χ_c, w⟩ < 0] and zero_c = [⟨χ_c, w⟩ = 0], and likewise neg′_c, zero′_c for w′. These are integer additions and comparisons of poly-size numbers. In the SL case, add the circuit conditions "block sums of w and w′ are 0".
2. **Group elements.** Use matrices g_i, ĝ_i, h_i, ĥ_i, k_i, k̂_i with g_i ĝ_i = I, and so on. In the SL case add det k_i = 1, written with Berkowitz's division-free polynomial-size circuit for the determinant. The conjugators g, h may stay in GL.
3. **Transformed points.** z = ĝ · x and z′ = ĥ · y, where an element acts on V_i by itself and on V_i^* by the transpose of its inverse. Here ĝ is available, and the transpose of the inverse of ĝ is g^T. Contract one tensor factor at a time, with auxiliary variables for the partial contractions, so the size is polynomial.
4. **Limit conditions.** neg_c · z_c = 0 for all c. Then x′ = g · (zero_c · z_c)_c. Likewise for y′ with h and z′.
5. **Matching.** k · x′ = y′.

The Boolean equations force the b's into {0, 1}. Every solution therefore gives a certificate as in Proposition 1.2, and every certificate gives a solution. The construction is deterministic polynomial time in the input size and the parameters. ∎

*Remark 2.2.* Doğan–Maar–Oliveira–Qiao (CCC 2026) put OCI for SL_n × SL_n × SL_m with m = O(1) in coRP. They note that before their work this case was known only in exponential time. Theorem 2.1 gives the general (unbounded m, all three dimensions varying) tensor action in AM under GRH and in PSPACE. This answers half of Lysikov–Walter's Question I.11 ("Can they be put in NP ∩ coAM like graph isomorphism?") in a weak form: AM under GRH, not NP ∩ coAM. The coAM side is untouched. The natural non-intersection certificate is a separating invariant, and invariant degrees can be exponential.

## 3. Real closures

**Corollary 3.1 (PROVED modulo the cited real Hilbert–Mumford theorem).** Let G(ℝ) = ∏GL_{n_i}(ℝ) or ∏SL_{n_i}(ℝ) act on a real tensor tuple space. Then deciding whether the Euclidean closures of G(ℝ)x and G(ℝ)y meet reduces in polynomial time to HN_ℝ, so it is in ∃R.

*Proof.* Birkes (1971) and Richardson–Slodowy (1990): the closure of G(ℝ)x contains a unique closed G(ℝ)-orbit, and it is reached by an ℝ-one-parameter subgroup. The diagonal torus is a maximal ℝ-split torus, and ℝ-one-parameter subgroups are G(ℝ)-conjugate into it. Run Section 2 over ℝ, with all group variables real. Lemma 1.1 is unchanged. ∎

## 4. TOCI versus TI

Tensor isomorphism over ℂ for rational inputs (TI_ℂ) is trivially ≤ HN_ℂ. Theorem 2.1 therefore places both classes, TOCI and TI_ℂ, inside the same HN_ℂ class, without relating them to each other.

**Proposition 4.1 (continuity barrier for TI → OCI; PROVED, elementary).** Let R: X → Y be a continuous map (for example polynomial, rational and defined on X, or semialgebraic) such that x ≅_G x′ ⟺ R(x) ~_{cl} R(x′) for OCI(Y; H) with H reductive. Then every G-orbit in X is closed.

In particular, no continuous reduction maps 3-tensor isomorphism into any OCI problem, because scaling degenerates every tensor to 0.

*Proof.* π: Y → Y//H is continuous, and closure-equivalence is equality of π. The map π ∘ R is constant on G-orbits, hence on their closures. So x′ ∈ cl(Gx) implies R(x′) ~ R(x), which implies x′ ≅ x. ∎

**What a reduction TOCI → TI needs.** By Proposition 1.2, x ~ y iff some closed-orbit points x° ∈ cl(Gx) and y° ∈ cl(Gy) are G-isomorphic. Orbit equality for tensor tuple sequences over ℂ reduces to 3-tensor isomorphism (Futorny–Grochow–Sergeichuk, Grochow–Qiao; as used by Lysikov–Walter, Theorem V.31). Hence:

**Proposition 4.2 (PROVED as an implication; both hypotheses OPEN).** Suppose there is a polynomial-time map x ↦ x° that outputs a point of the closed orbit in cl(Gx), with coordinates in a number field given explicitly in the output, and suppose TI over ℂ restricted to such inputs is in TI. Then TOCI ≤ TI. By Kempf's rationality theorem (perfect base field), a Q-rational one-parameter subgroup reaching the closed orbit exists, so a Q-rational x° exists. The open point is whether it has polynomial height and can be computed.

In the certificate of Proposition 1.2, the Boolean part (the weights) has polynomial size. All the difficulty sits in the continuous conjugators g and h. Whether TOCI ⊆ TI is OPEN (Lysikov–Walter, Question I.11).

The orbit-count route from the earlier repository package ManinSolvabilityVersusTensorIsomorphism stays dead. Over ℂ the orbits are infinite, and over F_q orbit closures of finite sets are the sets themselves.

## 5. Self-check

- Theorem 1.0 needs G reductive and char 0. Products of GL and SL qualify. The closed orbit in cl(Gx) is unique (Mumford, GIT).
- In the SL case, k must be in SL, so it is constrained by det = 1. The conjugators g, h may be taken in GL. The weight vector must lie in the SL cocharacter lattice (block sums 0), and Lemma 1.1 keeps this constraint in Q.
- Lemma 1.1 uses only the coordinates in the support of g^{-1}x. Coordinates outside the support are zero whatever their sign, so the limit is unchanged.
- The determinant of an n × n matrix has exponentially many monomials, so it is written as a circuit (Berkowitz), never expanded.
- Action on dual factors: the transpose of the inverse of a group element. In step 3 that is g^T for ĝ, and ĥ^T etc. for the others. Both are available without inversion.
- Weakest step: the cited theorems (Richardson/Kempf/Birkes for the existence of the one-parameter subgroup; Koiran for AM under GRH; the counting-hierarchy result is taken from the abstract of arXiv:2610.00644). Novelty of Theorem 2.1 is unverified beyond the statements of Lysikov–Walter and Doğan–Maar–Oliveira–Qiao; the argument is short enough that it may be folklore.

## References

- V. Lysikov, M. Walter, Complexity theory of orbit closure intersection for tensors, FOCS 2025, arXiv:2411.04639.
- M. L. Doğan, J. Maar, R. Oliveira, Y. Qiao, Fixed-parameter degree bounds and complexity of the orbit closure intersection problem for tensors, CCC 2026.
- G. Kempf, Instability in invariant theory, Ann. of Math. 108 (1978).
- R. W. Richardson, On orbits of algebraic groups and Lie groups, Bull. Austral. Math. Soc. 25 (1982).
- D. Birkes, Orbits of linear algebraic groups, Ann. of Math. 93 (1971).
- R. W. Richardson, P. Slodowy, Minimum vectors for real reductive algebraic groups, J. London Math. Soc. 42 (1990).
- D. Mumford, J. Fogarty, F. Kirwan, Geometric Invariant Theory.
- P. Koiran, Hilbert's Nullstellensatz is in the polynomial hierarchy, J. Complexity 12 (1996).
- S. J. Berkowitz, On computing the determinant in small parallel time, Inform. Process. Lett. 18 (1984).
- Approximate polynomial satisfiability is in the counting hierarchy, arXiv:2610.00644.
- J. A. Grochow, Y. Qiao, Isomorphism problems for tensors, groups, and cubic forms, arXiv:1907.00309; V. Futorny, J. A. Grochow, V. V. Sergeichuk, Wildness for tensors.
