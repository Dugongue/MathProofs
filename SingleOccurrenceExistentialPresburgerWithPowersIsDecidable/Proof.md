# Proofs: single-occurrence existential Presburger arithmetic with powers

Status: written proof, not independently audited. Named inputs: (EU) and (EE) below, both consequences of the effective Subspace Theorem announced by Alpöge et al., used as in Hexagon 2612.01090, 2612.01119 and 2612.01143. Theorems B and C and Lemmas 4.1–4.2 use no input.

## 0. Setting

L ⊆ Z_{≥2} is finite and pairwise multiplicatively independent (γ^m = δ^n with m, n ∈ N forces m = n = 0 for γ ≠ δ in L). Z_L^< = (Z, +, −, 0, 1, <, (γ^N)_{γ∈L}).

**Single-occurrence sentences.** An existential sentence of Z_L^< is *single-occurrence* if it has the form

 ∃x̄ ∃y_1 … ∃y_k ( U_{γ_1}(y_1) ∧ … ∧ U_{γ_k}(y_k) ∧ φ(x̄, ȳ) )

with γ_1, …, γ_k pairwise distinct elements of L and φ quantifier-free in {+, −, 0, 1, <}. So each power set is used for at most one unknown, while φ is an arbitrary Boolean combination of linear equations and inequalities in the Presburger unknowns x̄ and the power unknowns ȳ. Examples: ∃a, b, c, d (0 < 2^a + 3^b − 5^c − 7^d < 100); every "box sentence" of §7.

**The relation lattice.** R(L) = {m ∈ Z^L : Σ_{γ∈L} m_γ / log γ = 0}.

## 1. Inputs

Let S be a finite set of primes and Z_S^+ the set of positive integers all of whose prime factors lie in S.

**(EU)** There is an algorithm which, given S, n ≥ 1 and q_1, …, q_n ∈ Q^×, lists the non-degenerate solutions (u_1, …, u_n) ∈ (Z_S^×)^n of q_1u_1 + ⋯ + q_nu_n = 1 (non-degenerate: no subsum over a non-empty index set vanishes). This is the input of the companion package IntegersWithAdditionAndFinitelyManyPowerSetsAreDecidable, §1, from Hexagon 2612.01090.

**(EE) Effective Evertse inequality.** There is an algorithm which, given S, n ≥ 2, c ∈ (Z∖{0})^n and ε ∈ (0, 1) ∩ Q, outputs C > 0 and a finite set E ⊆ P^{n−1}(Q) such that for every u ∈ (Z_S^+)^n with no vanishing subsum Σ_{i∈I} c_iu_i (∅ ≠ I ⊆ {1, …, n}) and (u_1 : … : u_n) ∉ E,

 |c_1u_1 + ⋯ + c_nu_n| ≥ C · (max_i u_i)^{1−ε}.

The ineffective form is Evertse's theorem on sums of S-units (Compositio Math. 53, 1984; Evertse–Győry, *Unit Equations*, CUP 2015). It comes from the Subspace Theorem as follows. Let x = (u_1, …, u_n) divided by the gcd, and let u_{i_0} be the largest coordinate. Apply the S-adic Subspace Theorem with the forms X_1 + ⋯ + X_n and X_i (i ≠ i_0) at ∞ and X_1, …, X_n at each p ∈ S. By the product formula for S-units the double product of the form values is |Σ c_iu_i| / max_i u_i up to the gcd factor, so a violation of the inequality puts x in one of finitely many proper subspaces; inside each subspace one obtains a shorter relation and inducts on n, ending in a vanishing subsum or in finitely many projective points. If the exceptional subspaces and the height bound are computable, which is what an effective Subspace Theorem provides, C and E are computable. The one-variable special case for linear recurrences is the effective growth theorem of Hexagon 2612.01119. We use (EE) as a named input.

## 2. Equations between powers of distinct bases

Throughout, a *power unknown* is y ∈ c·g^N, where c ∈ Z_S^+ and g = γ^P for some γ ∈ L and P ≥ 1. Two power unknowns are *of distinct bases* if their γ's differ.

**Lemma 2.1.** Assume (EU). Let y_1, …, y_n be power unknowns of pairwise distinct bases, a ∈ Z^n, b ∈ Z. For every i with a_i ≠ 0, the values of y_i over all solutions of a_1y_1 + ⋯ + a_ny_n = b form a finite set, and these finite sets are computable.

*Proof.* Let I = {i : a_i ≠ 0}. Take a solution. The terms a_iy_i (i ∈ I), together with −b if b ≠ 0, sum to 0, so they split into blocks, each a minimal non-empty vanishing subsum (remove one minimal vanishing subset at a time). A block B containing −b gives Σ_{i∈B∖{−b}} (a_i/b) y_i = 1 with no vanishing subsum (a vanishing subsum would be a smaller vanishing subset of B), so by (EU) (y_i)_{i∈B} lies in a computable finite set. A block B not containing −b has |B| ≥ 2 because single terms are non-zero. Fix i_0 ∈ B. Then Σ_{i∈B∖{i_0}} (−a_i/a_{i_0})(y_i/y_{i_0}) = 1 is non-degenerate, so each ratio y_i/y_{i_0} lies in a computable finite set. For a fixed ratio q, the equation c_ig_i^{k} = q·c_{i_0}g_{i_0}^{l} has at most one solution (k, l) ∈ N² because g_i and g_{i_0} are multiplicatively independent (compare p-adic valuations), and it is computable. So y_i and y_{i_0} lie in computable finite sets. Taking the union over the finitely many block decompositions proves the lemma. ∎

## 3. Reduction to strict inequalities

**SI₁.** An instance consists of power unknowns y_1, …, y_n of pairwise distinct bases, y_j ∈ c_jg_j^N, and finitely many strict inequalities ℓ_r(y) > b_r (r = 1, …, R) with ℓ_r(y) = Σ_j a_{rj}y_j, a_{rj}, b_r ∈ Z. Question: is there a solution?

**Proposition 3.1.** Assume (EU). There is an algorithm that converts every single-occurrence sentence of Z_L^< into a finite list of SI₁ instances (with bases in L) such that the sentence is true iff some instance is solvable.

*Proof.* (1) Presburger elimination. By Presburger's quantifier elimination over (Z, +, −, 0, 1, <) with the predicates D_m (Cooper's algorithm), ∃x̄ φ(x̄, ȳ) is effectively equivalent to a quantifier-free ψ(ȳ) built from atoms t(ȳ) = 0, t(ȳ) < 0 and D_m(t(ȳ)), t linear with integer coefficients. (2) Normal form. Put ψ in disjunctive normal form and remove negations: ¬(t = 0) becomes t < 0 ∨ −t < 0, ¬(t < 0) becomes t = 0 ∨ −t < 0, ¬D_m(t) becomes ⋁_{0<r<m} D_m(t − r). Each disjunct is a conjunction of equations, strict inequalities and congruences. (3) Congruences. Let M be the lcm of the moduli in a disjunct. For y_i = γ_i^{e}, the sequence γ_i^e mod M is eventually periodic with computable preperiod π_i and period P_i. Split each e into the finitely many values e < π_i (then y_i is a constant and is substituted) and the classes e = π_i + ρ + Pk, k ∈ N, 0 ≤ ρ < P, with P a common multiple of the P_i. In each case y_i ∈ c_ig_i^N with c_i = γ_i^{π_i+ρ}, g_i = γ_i^P, and every y_i mod M is fixed, so every congruence becomes true or false. (4) Equations. By Lemma 2.1, each unknown occurring with a non-zero coefficient in an equation ranges over a computable finite set; substitute each value (a finite case split). What remains is a conjunction of strict inequalities in power unknowns of pairwise distinct bases: an SI₁ instance. Unknowns that occur nowhere are harmless. ∎

## 4. Kronecker lemmas (no input)

Let y_j ∈ c_jg_j^N (j = 1, …, n) have pairwise distinct bases γ_j ∈ L, and put h_j = log g_j > 0. Let V = R^n / R(1, …, 1) and let h̄_j be the image of h_j e_j in V.

**Lemma 4.1.** The subgroup G of V generated by h̄_1, …, h̄_n is dense if and only if no non-zero m ∈ Z^n has Σ_j m_j / log γ_j = 0. In particular G is dense whenever R(L) = 0.

*Proof.* Write g_j = γ_j^{P_j}, so h_j = P_j log γ_j. If n = 1, V = 0. Let n ≥ 2. A closed subgroup of the vector space V is proper iff there is a non-zero linear φ : V → R with φ(Ḡ) ⊆ Z (closed subgroups of R^d are V' ⊕ Λ with Λ discrete; a proper one is annihilated by a non-trivial character). Linear maps φ on V are given by c ∈ R^n with Σ c_j = 0, φ(t) = Σ c_jt_j.

If Ḡ is proper, take such φ ≠ 0. Then c_jh_j = n_j ∈ Z, not all 0, and Σ n_j/h_j = 0, i.e. Σ (n_j/P_j)/log γ_j = 0. Multiplying by Q = lcm(P_j) gives the non-zero integer relation m_j = n_jQ/P_j.

Conversely, if m ≠ 0 is an integer relation, put c_j = m_j/log γ_j. Then Σ c_j = 0, so φ is defined on V and non-zero, and φ(h̄_j) = c_jh_j = m_jP_j ∈ Z. So G lies in the proper closed subgroup φ^{−1}(Z), and G is not dense. ∎

**Lemma 4.2.** Suppose G is dense. Then for every non-empty open set W ⊆ V and every K ∈ N there is k ∈ N^n with all k_j ≥ K and Σ_j k_jh̄_j ∈ W.

*Proof.* For n = 1 take k_1 = K. Let n ≥ 2 and r_j = h_1/h_j (j = 2, …, n). By Dirichlet's simultaneous approximation theorem there are infinitely many N ∈ N and integers m_j with |Nr_j − m_j| < N^{−1/(n−1)} for all j ≥ 2. Then

 w_N := N h_1 e_1 + Σ_{j≥2} m_j h_j e_j = N h_1 (1, …, 1) − Σ_{j≥2} (Nr_j − m_j) h_j e_j,

so the image of w_N in V tends to 0, while all its coefficients N, m_j ≈ Nr_j tend to infinity. Given W, pick an integer vector z (entries of any sign) with Σ z_jh̄_j in W at distance ≥ η from the complement of W (density of G), then N large so that the image of w_N has norm < η and N, m_j ≥ K + max_j |z_j|. Then k = z + (N, m_2, …, m_n) works. ∎

Note that the image of log y = (log c_j + k_jh_j)_j in V is the translate of Σ k_jh̄_j by the fixed vector (log c_j), so Lemma 4.2 also places log y mod R(1, …, 1) in any prescribed non-empty open set with all y_j as large as desired.

## 5. Theorem A: SI₁ is decidable when R(L) = 0

**Theorem A.** Assume (EU) and (EE). There is an algorithm deciding SI₁ instances whose bases γ_j satisfy: no non-zero m with Σ m_j/log γ_j = 0. Consequently, for every finite pairwise independent L with R(L) = 0, the single-occurrence existential theory of Z_L^< is decidable, uniformly in L among such sets.

*Proof.* Rows with empty support say 0 > b_r and are checked directly. Recursion on n; n = 0 is trivial.

*The threshold B_0.* For each row r with support J_r ≠ ∅:
- if |J_r| ≥ 2, apply (EE) to (a_{rj})_{j∈J_r}, S = primes dividing ∏γ_j, ε = 1/2, obtaining C_r, E_r; if |J_r| = 1 put C_r = 1, E_r = ∅;
- for each J ⊆ J_r with |J| ≥ 2, compute by (EU) (dividing by one term) the finite set of projective points (u_j)_{j∈J} with Σ_J a_{rj}u_j = 0 and no smaller vanishing subsum.

A projective point with at least two coordinates is attained by at most one tuple (y_j)_{j∈J} of power unknowns of distinct bases (a ratio y_i/y_{i'} pins (k_i, k_{i'}) as in Lemma 2.1). Let B' bound all coordinates of all tuples that attain a point of some E_r or one of the listed vanishing points (over all r), and

 B_0 = max(B', max_r (2|b_r|/C_r)² ) + 1.

*Claim.* If all y_j > B_0, then for every row with J_r ≠ ∅ we have |ℓ_r(y)| > |b_r|, hence ℓ_r(y) > b_r ⟺ ℓ_r(y) > 0.

Indeed, a vanishing subsum of ℓ_r(y) contains a minimal one, which is one of the listed points, forcing some y_j ≤ B' < B_0; and [y_{J_r}] ∈ E_r would force coordinates ≤ B' as well. So (EE) applies: |ℓ_r(y)| ≥ C_r (max_{J_r} y_j)^{1/2} > C_r B_0^{1/2} ≥ 2|b_r| when b_r ≠ 0, and |ℓ_r(y)| > 0 = |b_r| when b_r = 0. If ℓ_r(y) > b_r and ℓ_r(y) < 0, then ℓ_r(y) < −|b_r| ≤ b_r, a contradiction; conversely ℓ_r(y) > 0 gives ℓ_r(y) > |b_r| ≥ b_r.

*Algorithm.* (i) For each j and each value v ∈ c_jg_j^N with v ≤ B_0, substitute y_j = v and decide the resulting instance with n − 1 unknowns (same bases minus γ_j) recursively; if one is solvable, answer yes. (ii) Otherwise answer whether the open polyhedral cone

 O = {θ ∈ R^n_{>0} : ℓ_r(θ) > 0 for every row with J_r ≠ ∅}

is non-empty, by rational linear programming (maximize t subject to θ_j ≥ t, ℓ_r(θ) ≥ t, Σθ_j ≤ 1; O ≠ ∅ iff the optimum is positive).

*Correctness.* A solution with some y_j ≤ B_0 is found in (i). A solution with all y_j > B_0 satisfies ℓ_r(y) > 0 by the Claim, so y ∈ O and (ii) answers yes. Conversely, if O ≠ ∅, pick θ ∈ O. O is an open cone, so log O is open and invariant under adding multiples of (1, …, 1); its image in V is open. By Lemma 4.1 G is dense, and Lemma 4.2 gives y with all y_j > B_0 and log y in log O, i.e. y ∈ O. By the Claim y is a solution. The recursion terminates since n drops. The second sentence follows from Proposition 3.1. ∎

## 6. Theorem B: when R(L) = 0 is known

**Theorem B.**
(a) If the multiplicative group generated by L has rank ≤ 2, then R(L) = 0. (No conjecture.)
(b) If |L| = 3, the four exponentials conjecture implies R(L) = 0.
(c) Schanuel's conjecture implies R(L) = 0 for every finite pairwise independent L.

*Lemma 6.1 (partial fractions).* Let λ_1, …, λ_s be pairwise non-proportional non-zero linear forms in Q[X_1, …, X_r]. Then 1/λ_1, …, 1/λ_s are linearly independent over Q in Q(X).

*Proof.* Suppose Σ M_i/λ_i = 0. Multiply by ∏λ_i: Σ_i M_i ∏_{i'≠i} λ_{i'} = 0. Restrict to the hyperplane λ_1 = 0: every term with i ≠ 1 contains λ_1 and vanishes, leaving M_1 ∏_{i'≠1} λ_{i'} restricted to {λ_1 = 0}, a product of non-zero linear forms on that hyperplane (non-proportional to λ_1), hence non-zero. So M_1 = 0; similarly every M_i = 0. ∎

*Proof of Theorem B.* Write the group generated by L (a subgroup of Q_{>0}^×, torsion-free) with basis π_1, …, π_r, and log γ = Σ_i a_{γi} log π_i with a_γ ∈ Z^r. Pairwise independence of L means the a_γ are pairwise non-proportional.

(c) Schanuel's conjecture applied to the Q-linearly independent numbers log π_1, …, log π_r (with exponentials π_i ∈ Q) gives that they are algebraically independent. A relation Σ M_γ/log γ = 0 is then the evaluation of the rational function Σ M_γ/λ_γ, λ_γ = Σ a_{γi}X_i, at an algebraically independent point, so the rational function is 0 and Lemma 6.1 gives M = 0.

(a) If r = 1, |L| ≤ 1 and there is nothing to prove. Let r = 2 and x = log π_1/log π_2. It is irrational (π_1, π_2 are multiplicatively independent), hence transcendental by the Gelfond–Schneider theorem. Dividing a relation by 1/log π_2 gives Σ M_γ/(a_{γ1}x + a_{γ2}) = 0. The rational function Σ M_γ/(a_{γ1}X + a_{γ2}) vanishes at the transcendental x, hence identically, and Lemma 6.1 (r = 1 after homogenizing, or directly: distinct poles −a_{γ2}/a_{γ1}, at most one constant form) gives M = 0.

(b) If the rank is ≤ 2 use (a). Let L = {a, b, c} be multiplicatively independent and M_a/log a + M_b/log b + M_c/log c = 0 with M ≠ 0. Multiply by log a log b log c:

 M_a log b log c + M_b log a log c + M_c log a log b = 0.

If M_c = 0 this reads log c · log(b^{M_a}a^{M_b}) = 0, so b^{M_a}a^{M_b} = 1 and M_a = M_b = 0. If M_c ≠ 0, the 2 × 2 matrix

 ( log c          log a )
 ( log b^{−M_c}   log(b^{M_a}a^{M_b}) )

has determinant log c · log(b^{M_a}a^{M_b}) + M_c log a log b = M_a log b log c + M_b log a log c + M_c log a log b = 0, so rank 1. Its rows are Q-linearly independent: a relation s·row_1 + t·row_2 = 0 gives, in the first coordinate, s log c − tM_c log b = 0, hence s = t = 0 because b, c are multiplicatively independent and M_c ≠ 0. Its columns are Q-linearly independent: s·col_1 + t·col_2 = 0 gives, in the first coordinate, s log c + t log a = 0, hence s = t = 0. The four exponentials conjecture (Lang, Ramachandra) says a 2 × 2 matrix of logarithms of algebraic numbers with Q-independent rows and Q-independent columns has rank 2. Contradiction. ∎

Examples for (a): L = {2, 3, 6}, {2, 3, 12, 18}, or any finite set of pairwise non-proportional 3-smooth bases. For (b) the first open case is L = {2, 3, 5}: R({2, 3, 5}) = 0 says that log 3·log 5, log 2·log 5, log 2·log 3 are Q-linearly independent. We know no proof of this.

## 7. Theorem C: the theory sees R(L) (no input)

For L = {γ_0, …, γ_s} (s ≥ 1) and rationals 0 < α_i < β_i (i = 1, …, s), the *box sentence* is

 Box(α, β): ∃y_0 … ∃y_s ( ⋀_{i=0}^{s} U_{γ_i}(y_i) ∧ ⋀_{i=1}^{s} α_i y_0 < y_i < β_i y_0 ),

written with integer coefficients after clearing denominators. It is single-occurrence.

**Theorem C.** R(L) = 0 if and only if every box sentence for L is true in Z_L^<.

*Proof.* (⇒) The set {θ : α_iθ_0 < θ_i < β_iθ_0} is a non-empty open cone; Lemmas 4.1 and 4.2 (with c_j = 1, g_j = γ_j) give a point of ∏γ_j^N in it.

(⇐) Let m ∈ R(L), m ≠ 0, and λ(t) = Σ_i m_i t_i / log γ_i on R^{s+1}. Since Σ m_i/log γ_i = 0, λ vanishes on (1, …, 1), so λ(t) = Σ_{i≥1} (m_i/log γ_i)(t_i − t_0). Some m_i with i ≥ 1 is non-zero (otherwise m_0/log γ_0 = 0), so λ is a non-zero linear function of u = (t_i − t_0)_{i≥1}. For y_i = γ_i^{e_i}, λ(log y) = Σ m_ie_i ∈ Z. Choose u* with λ = 1/2 and a box ∏(log α_i, log β_i) with rational α_i, β_i around u* inside {|λ − 1/2| < 1/4}. A witness of Box(α, β) has u ∈ that box, so λ(log y) ∈ (1/4, 3/4) ∩ Z = ∅. So Box(α, β) is false. ∎

**Corollary C.1.** "Every box sentence of (Z, +, <, 2^N, 3^N, 5^N) is true" is equivalent to the Q-linear independence of log 3·log 5, log 2·log 5, log 2·log 3. It follows from the four exponentials conjecture and is, as far as we know, open. For L = {2, 3, 6} (or any rank-2 L) every box sentence is true, unconditionally.

So the homogeneous part of the existential theory with three independent power sets encodes a transcendence problem, not only a Diophantine one. Theorem A shows that, once that transcendence problem is settled in the expected direction, the Diophantine part (inhomogeneous windows such as 0 < 2^a + 3^b − 5^c < 100) is exactly what the effective Subspace Theorem handles.

## 8. Several unknowns over the same base (open)

When two unknowns share a base, Lemma 2.1 fails (2^a − 2^b = 2^b(2^{a−b} − 1) gives infinite families) and Lemma 4.1 fails in that direction (ratios of same-base unknowns are discrete). After the generic-regime reduction of §5 one is left with linear programs whose coefficients are exponential in the offsets between same-base unknowns, and with near-cancellations between offsets and other bases. For |L| = 2 Karimov–Luca–Nieuwveld–Ouaknine–Worrell handle this with Baker's theorem and a Fourier–Motzkin-type elimination. We expect the same scheme to go through with (EE) in place of Baker's theorem and Lemma 4.1 in place of the irrationality of log_α β.

**Conjecture D.** Assume (EE). For every finite pairwise independent L with R(L) = 0, the full existential theory of Z_L^< is decidable.

By Theorem C, Conjecture D for L = {2, 3, 5} cannot be proved with a procedure that answers "true" to every box sentence unless one also proves the four exponentials instance of Corollary C.1, or finds a procedure that does not depend on R(L).

## 9. What is new

- Theorem A: the first decidability result for existential Presburger arithmetic with three or more independent power predicates and the order, on the single-occurrence fragment (Karimov et al. treat two bases, all occurrences). Inputs: (EU), (EE) and R(L) = 0.
- Theorem B(a): removes the Q-independence hypothesis that Hieronymi–Reitmeir–Wang flag (footnote to their Section 3.3) for all base sets of rank ≤ 2, by Gelfond–Schneider. B(b) identifies it for triples with the four exponentials conjecture.
- Theorem C and Corollary C.1: a sharp, input-free statement that the existential theory with three power sets encodes an open transcendence question. It refines Conjecture 2 ("∃ is scale-blind") of the repository package ComparisonLawForIndependentScales, whose open test case was exactly ∃(Z, <, +, 2^N, 3^N, 5^N).
