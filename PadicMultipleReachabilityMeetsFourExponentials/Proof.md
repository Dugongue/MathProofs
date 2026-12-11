# Proofs

Throughout, p is an odd prime, v = v_p, and |x| = |x|_p = p^{−v(x)}. A set X ⊆ ℚ_p^n is *p-adic semialgebraic* if it is definable in the ring language over ℚ_p with parameters that are algebraic numbers lying in ℚ_p. Such parameters are themselves definable from a rational polynomial and a rational isolating ball, so every question below is a sentence of Th(ℚ_p, +, ·, 0, 1) with rational parameters. That theory is decidable (Ax–Kochen, Ershov) and admits quantifier elimination in Macintyre's language. Consequently projections, images under rational maps, interiors and closures of p-adic semialgebraic sets are p-adic semialgebraic and computable, and their emptiness is decidable. We use these facts freely.

## 0. Two facts from p-adic analysis

(F1) For p odd, log : 1 + pℤ_p → pℤ_p and exp : pℤ_p → 1 + pℤ_p are mutually inverse group isomorphisms and isometries: |exp(x) − exp(y)| = |x − y| and |log(1+x)| = |x| for v(x) ≥ 1. In particular 1 + pℤ_p is torsion-free and log is injective on it.

(F2) If w ∈ 1 + pℤ_p and ℓ = log w, then t ↦ w^t := exp(tℓ) is a continuous homomorphism ℤ_p → 1 + pℤ_p that extends n ↦ w^n on ℤ. If w ≠ 1, its image is U := 1 + p^{v(ℓ)}ℤ_p, and |w^t − w^{t'}| = |ℓ|·|t − t'|.

## 1. Theorem A

**Theorem A.** Let u_1, u_2, a, b ∈ ℚ ∩ (1 + pℤ_p) with v(u_1 − 1) = v(u_2 − 1) = 1, M = diag(u_1, u_2), S = {(1,1)}, T = T_{a,b} = {(y_1, y_2) : |y_1 − a| < |y_2 − b|}. For every n ∈ ℕ,

  M^n(1,1) ∈ T ⟺ v(n − A) > v(n − B),  where A := log a / log u_1, B := log b / log u_2 ∈ ℤ_p.

Consequently: if Δ := log a · log u_2 − log b · log u_1 = 0 then the orbit never visits T; if Δ ≠ 0, it visits T at every n ∈ ℕ with n ≡ A (mod p^{k+1}), k := v(A − B), and so infinitely often.

*Proof.* Put ℓ_i = log u_i, α = log a, β = log b. By (F1), v(ℓ_i) = v(u_i − 1) = 1, so ℓ_i = pL_i with L_i ∈ ℤ_p^×, and v(α), v(β) ≥ 1. Hence A = α/ℓ_1 and B = β/ℓ_2 lie in ℤ_p. Since u_1^n ∈ 1 + pℤ_p, (F1) gives

  |u_1^n − a| = |log(u_1^n) − log a| = |nℓ_1 − α| = |ℓ_1|·|n − A| = p^{−1}|n − A|,

and likewise |u_2^n − b| = p^{−1}|n − B|. So M^n(1,1) = (u_1^n, u_2^n) lies in T if and only if |n − A| < |n − B|, that is, v(n − A) > v(n − B).

Now A = B if and only if α ℓ_2 = β ℓ_1, that is, Δ = 0. If A = B the condition v(n − A) > v(n − A) never holds. If A ≠ B, let k = v(A − B). For every n ∈ ℕ with v(n − A) ≥ k + 1, the ultrametric equality gives v(n − B) = v((n − A) + (A − B)) = k < v(n − A). So n is a visit. The set of such n is the set of natural numbers in a residue class modulo p^{k+1}, which is infinite. ∎

**Corollary A.1.** On this family, p-MR_1 = p-MR_m (every m) = p-MR_∞ = "Δ ≠ 0". The map (u_1,u_2,a,b) ↦ (M, S, T_{a,b}) is computable, and conversely Δ ≠ 0 is decided by any procedure for any of these problems on the family. The set {Δ ≠ 0} is c.e.: compute α, β, ℓ_1, ℓ_2 to precision p^{−N} for N = 1, 2, … until the approximation of Δ is visibly nonzero. ∎

**Corollary A.2 (modulo the p-adic Four Exponentials Conjecture).** The conjecture in exponential form: if x_1, x_2 ∈ ℂ_p are linearly independent over ℚ, y_1, y_2 ∈ ℂ_p are linearly independent over ℚ, and every x_i y_j lies in the domain of exp_p, then some exp_p(x_i y_j) is transcendental. Assume it. Then Δ = 0 if and only if

 (R) there are integers (r, s) ≠ (0, 0) with a^r = u_1^s and b^r = u_2^s, or
 (C) there are integers (r, s) ≠ (0, 0) with a^r b^s = 1 and u_1^r u_2^s = 1.

*Proof.* If (R) holds, then r ≠ 0 (otherwise u_1^s = 1 with s ≠ 0, impossible as 1 + pℤ_p is torsion-free and u_1 ≠ 1). So r log a = s log u_1 and r log b = s log u_2, and Δ = 0. If (C) holds, (r, s) is a common kernel vector of the rows (log a, log b) and (log u_1, log u_2), so Δ = 0.

Conversely let Δ = 0. Since ℓ_1 ≠ 0, put y := ℓ_2/ℓ_1. Then log u_2 = yℓ_1, and Δ = 0 gives log b = y·log a. Take x_1 = log a, x_2 = ℓ_1, y_1 = 1, y_2 = y. The four products x_i y_j are log a, ℓ_1, log b, ℓ_2 ∈ pℤ_p, and their exponentials are a, u_1, b, u_2, which are algebraic. By the conjecture, either the x's or the y's are ℚ-linearly dependent. If r log a = s ℓ_1 with (r, s) ≠ 0, then multiplying by y gives r log b = s ℓ_2, and injectivity of log on 1 + pℤ_p gives (R). If y = s'/r' ∈ ℚ, then r'ℓ_2 = s'ℓ_1 and r' log b = s' log a, which is (C) with (r, s) = (s', −r'). ∎

Conditions (R) and (C) are decidable by prime factorisation of the four rationals. Hence the family is decidable under the conjecture, and the algorithm "test (R), (C); else compute until Δ is seen to be nonzero" halts on every input exactly when no member of the family violates the conjecture.

**Example.** p = 5, u_1 = 6, u_2 = 11, a = 16, b = 21. Neither (R) nor (C) holds, so the conjecture predicts a visit, and a computation of Δ to sufficient precision confirms one for this particular instance. The difficulty is uniform: no algorithm is known that halts on every member of the family.

## 2. One-base exponential equations

**Lemma 2.** Let F be a number field, w ∈ F^× not a root of unity, A ⊂ ℤ^r finite and c_α ∈ F^× (α ∈ A). Then

  Z(c, A) := {n ∈ ℤ^r : Σ_{α∈A} c_α w^{α·n} = 0}

is a Presburger set: a finite union of sets defined by linear equations and strict linear inequalities with integer coefficients. A presentation is computable from (F, w, A, c).

*Proof.* By Kronecker's theorem, an algebraic number of absolute value 1 at every place of F is a root of unity. So there is a place v of F with |w|_v ≠ 1. Replacing w by w^{−1} and A by −A, assume |w|_v > 1. Put κ := log|w|_v > 0, η := h(w), D := [F : ℚ]. We use two height facts: the Liouville inequality log|γ|_v ≥ −D h(γ) for γ ∈ F^× (product formula), and h(Σ_{s=1}^t γ_s) ≤ Σ h(γ_s) + log t, h(γδ) ≤ h(γ) + h(δ), h(w^e) = |e|η.

Induction on |A|. If |A| = 1, Z = ∅. Let |A| ≥ 2. For n ∈ ℤ^r, the values α·n determine an ordered partition π(n) of A into classes of equal value. Each of the finitely many ordered partitions π is realised by a Presburger set R_π (equalities inside classes, strict inequalities between consecutive classes). It suffices to compute Z ∩ R_π.

Fix π, with classes B_1, …, B_t in increasing order and values E_1 < … < E_t, where each E_s is a linear form in n. Put C_s := Σ_{α∈B_s} c_α. Drop the classes with C_s = 0; they contribute nothing to the sum, and the test is exact arithmetic in F. If no class remains, R_π ⊆ Z. If one remains, Z ∩ R_π = ∅. Otherwise rename the remaining classes so that C_1, …, C_t ≠ 0 with t ≥ 2, and put g_s := E_{s+1} − E_s ≥ 1.

Let H := max_s h(C_s), Σ_v := Σ_s |C_s|_v, Φ(γ) := tH + t²ηγ + log t. Define thresholds Γ_0 := 0 and

  Γ_{i+1} := max(Γ_i + 1, ⌈(log^+ Σ_v + D Φ(Γ_i)) / κ⌉ + 1)  (i = 0, …, t − 1).

The t − 1 gaps cannot meet all t intervals (Γ_i, Γ_{i+1}], so for every n ∈ R_π there is a level i ∈ {0, …, t−1} such that every gap is either ≤ Γ_i ("small") or > Γ_{i+1} ("large").

*Case 1: no large gap.* Then 0 ≤ E_s − E_1 ≤ (t−1)Γ_i for all s. The vector (g_1, …, g_{t−1}) takes finitely many values. For each value, the sum equals w^{E_1} times an explicit element of F, whose vanishing is checked exactly. The set of n in this case is a finite union of sets {n ∈ R_π : g(n) = g^0}.

*Case 2: some large gap.* Let s* be the index of the last large gap. All gaps g_s with s > s* are small. Split the sum as P + w^{E_{s*+1}} Q, where

  P := Σ_{s≤s*} C_s w^{E_s},  Q := Σ_{s>s*} C_s w^{E_s − E_{s*+1}},

and the exponents in Q lie in [0, (t−1)Γ_i]. Then |P|_v ≤ Σ_v |w|_v^{E_{s*}}. If Q ≠ 0, then h(Q) ≤ Φ(Γ_i), so

  |w^{E_{s*+1}} Q|_v ≥ |w|_v^{E_{s*} + g_{s*}} exp(−DΦ(Γ_i)) > Σ_v |w|_v^{E_{s*}} ≥ |P|_v,

because κ g_{s*} > κΓ_{i+1} > log^+ Σ_v + DΦ(Γ_i). So the sum is nonzero. Hence the sum vanishes if and only if Q = 0 and P = 0. Whether Q = 0 depends only on the small gaps g_{s*+1}, …, g_{t−1}, which take finitely many values; it is checked exactly. Moreover, on R_π, P = Σ_{α∈A′} c_α w^{α·n}, where A′ ⊊ A is the set of all α (including those in dropped zero-sum classes, which contribute 0 on R_π) whose class value is ≤ E_{s*}; A′ ≠ A because the top part contains a class with C_s ≠ 0. So by induction Z(c|_{A′}, A′) is a computable Presburger set.

Z ∩ R_π is the union, over levels i, over "Case 1 with an admissible gap vector" and over "Case 2 with index s*, an admissible small-gap vector after s*, and n ∈ Z(c|_{A′}, A′)", of the corresponding Presburger sets. Each condition (gap equalities, g_s ≤ Γ_i, g_s > Γ_{i+1}) is linear in n, so the union is Presburger and computable. ∎

**Lemma 3 (rank drop).** In the setting of Lemma 2, suppose Σ c_α τ^α is a nonzero Laurent polynomial f (distinct α, nonzero c_α). Write Z(c, A) as a finite union of pieces P_k ∩ (a_k + Λ_k) with P_k a rational polyhedron and Λ_k ⊆ ℤ^r a lattice. Then no piece has rank Λ_k = r together with a recession cone rec(P_k) with nonempty interior.

*Proof.* Suppose a piece had both. Then it contains n_0 + ℕv_1 + … + ℕv_r for linearly independent v_1, …, v_r ∈ Λ_k ∩ rec(P_k). Put V = (v_1 | … | v_r). On k ∈ ℕ^r,

  f(w^{n_0 + Vk}) = Σ_α c_α w^{α·n_0} (w^{V^Tα})^{·k},

which is a combination of the monoid characters k ↦ w^{γ·k} with γ = V^Tα. These γ are pairwise distinct (V invertible), and distinct γ give distinct characters because w is not a root of unity. Distinct characters of the monoid ℕ^r are linearly independent over ℂ (Artin's argument works verbatim for monoids). The sum vanishes identically on ℕ^r, so all c_α = 0, a contradiction. ∎

## 3. Theorem B

Let M be as in Theorem B: diagonalizable over ℚ_p, eigenvalues λ_1, …, λ_d ∈ ℤ_p^× (algebraic numbers in ℚ_p), r_p(M) ≤ 1.

**Normalisation.** Compute a basis of eigenvectors; it has algebraic entries in ℚ_p. Conjugating S and the T_j by the change of basis preserves p-adic semialgebraicity, so assume M = diag(λ_1, …, λ_d).

- If r_p(M) = 0, then every ⟨λ_i⟩ = 1 by (F1). So λ_i^{p−1} = 1 and M^{p−1} = I, and each orbit is periodic with period dividing p − 1. OMR_m then reduces to finitely many Tarski-type sentences over ℚ_p (choose which residues are visited), MR_∞ likewise. Decidable.
- If r_p(M) = 1, there are ℓ ∈ pℤ_p \ {0} and q_i ∈ ℚ with log_p λ_i = q_iℓ. Let D_0 be a common denominator of the q_i and L := (p−1)D_0. Then λ_i^L = ⟨λ_i⟩^L = exp(Lq_iℓ) = exp(e_iℓ) with integers e_i := Lq_i. With g := gcd(e_i), replace ℓ by gℓ (still in pℤ_p) and e_i by e_i/g; the products e_iℓ are unchanged and now gcd(e_i) = 1. Put w := exp(ℓ) ∈ 1 + pℤ_p. With Bezout coefficients Σ c_i e_i = 1, w = Π (λ_i^L)^{c_i} is algebraic. It is not a root of unity because w ≠ 1 and 1 + pℤ_p is torsion-free. Then M^L = diag(w^{e_1}, …, w^{e_d}). The algebraic data (e_i, w) are computable: the multiplicative relations among the λ_i^L are computable (Masser), and here they form a corank-one lattice.

**Residue splitting.** Exactly as in Goel's Lemma 4.1, write n_j = Lk_j + s_j. Replace the T_j by M^{−s_j}T_j, merge targets when k_j = k_{j+1}, and obtain finitely many instances for M^L with strictly increasing k. (The argument is order-combinatorial and field-independent.) So it suffices to decide instances of the following form.

**Problem I(r, C, Λ, c, W).** Given r ≥ 0, a rational polyhedron C ⊆ ℝ^r, an integer m × r matrix Λ with rows Λ_j, c ∈ ℤ^m and a p-adic semialgebraic W ⊆ (ℚ_p^×)^m: is there n ∈ C ∩ ℤ^r with φ(n) := (w^{c_j + Λ_j·n})_{j≤m} ∈ W?

The original instance is r = m, Λ = I, c = 0, C = {n_1 ≥ 0, n_{j+1} − n_j ≥ 1} and

  W = {z ∈ (ℚ_p^×)^m : ∃ y ∈ S′ ∀j (z_j^{e_i} y_i)_{i≤d} ∈ T′_j},

which is p-adic semialgebraic.

**Decision procedure for I, by induction on r.**

*r = 0.* Test C ≠ ∅ and φ() ∈ W, a sentence over ℚ_p.

*Step 1.* If C ∩ ℤ^r = ∅ (integer linear programming), answer no.

*Step 2 (bounded directions).* Compute rec(C), V_rec := span_ℚ rec(C) and the saturated lattice Λ_rec := ℤ^r ∩ V_rec. If rank Λ_rec < r: C ⊆ P + rec(C) with P a polytope, so the image of C ∩ ℤ^r in ℤ^r/Λ_rec is finite and computable. Split C ∩ ℤ^r into the finitely many cosets b + Λ_rec, choose a basis of Λ_rec, and pull back C and φ. This gives finitely many instances with smaller r, which are decided recursively.

*Step 3 (density).* Now rec(C) has nonempty interior. Put U := 1 + p^{v(ℓ)}ℤ_p, and let

  W′ := {τ ∈ U^r : (w^{c_j} τ^{Λ_j})_{j≤m} ∈ W},

which is p-adic semialgebraic (τ^{Λ_j} is a Laurent monomial). Then φ(n) ∈ W if and only if τ(n) := (w^{n_1}, …, w^{n_r}) ∈ W′.

*Claim: {τ(n) : n ∈ C ∩ ℤ^r} is dense in U^r.* Let t ∈ ℤ_p^r and N ≥ 1. Since rec(C) contains an open cone, C contains an integer cube x_0 + {0, …, p^N − 1}^r. That cube contains an n with n_i ≡ t_i (mod p^N) for all i. By (F2), |w^{n_i} − w^{t_i}| = |ℓ| |n_i − t_i| ≤ p^{−N−1}. Every point of U^r is of the form (w^{t_i}), so this proves the claim.

(a) Decide whether W′ has nonempty interior in U^r (a sentence over ℚ_p). If it does, then by the claim some τ(n) with n ∈ C ∩ ℤ^r lies in it, and the answer is yes.

(b) Otherwise W′ ⊆ U^r has empty interior, so dim W′ < r (p-adic semialgebraic dimension theory: a subset of ℚ_p^r of dimension r has interior; Scowcroft–van den Dries). The Zariski closure of a p-adic semialgebraic set has the same dimension, so W′ lies in the zero set of some nonzero polynomial with algebraic coefficients, hence (taking the norm to ℚ of that polynomial) of some nonzero f ∈ ℚ[τ]. Such an f is found by enumerating polynomials and deciding the sentence ∀τ ∈ W′ f(τ) = 0. Every solution n of I satisfies f(τ(n)) = 0, i.e. n ∈ Z(c_f, A_f) in the notation of Lemma 2 (F := ℚ(w)). By Lemma 2 this is a computable Presburger set. Write Z(c_f, A_f) ∩ C as a finite union of pieces P_k ∩ (a_k + Λ_k), with P_k ⊆ C a rational polyhedron. By Lemma 3, each piece has rank Λ_k < r, or rank Λ_k = r and rec(P_k) with empty interior. In the first case, parametrize a_k + Λ_k ≅ ℤ^{rank Λ_k} and pull back P_k, Λ and c; φ keeps its form. This gives an instance with smaller r. In the second case, Step 2 applied to (P_k, Λ_k) splits it into instances with smaller r. Decide all of them recursively. The answer is yes iff one of them is yes; this is correct because every solution lies in one of the pieces.

The induction on r terminates, so Problem I, and with it p-OMR_m and p-MR_m (the case T_1 = … = T_m), is decidable. ∎

## 4. Theorem C (infinitely many visits)

Normalise as in Section 3 (case r_p = 1; the case r_p = 0 is periodic and trivial). Then {n : M^n y ∈ T} is infinite if and only if, for some s ∈ {0, …, L−1}, the set K_s(y) := {k ∈ ℕ : M^{Lk}(M^s y) ∈ T} is infinite. Put

  A_s(y) := {τ ∈ U : (τ^{e_i}(M^s y)_i)_{i≤d} ∈ T} ⊆ U,

a p-adic semialgebraic subset of a one-dimensional space. Then k ∈ K_s(y) if and only if w^k ∈ A_s(y). A p-adic semialgebraic subset of ℚ_p is the union of its interior and a finite set: the rest has empty interior, so has dimension 0, so is finite. Since w is not a root of unity, each point of the finite part is w^k for at most one k. If int A_s(y) ≠ ∅, it contains a ball w^{t}(1 + p^{v(ℓ)+N}ℤ_p), which contains w^k for every k ∈ ℕ with k ≡ t (mod p^N), so for infinitely many k. Hence some y ∈ S visits T infinitely often if and only if ∃ s < L ∃ y ∈ S : int A_s(y) ≠ ∅. That is a sentence over ℚ_p, so it is decidable. ∎

## 5. Remarks

1. **Why the real proof does not transfer.** Goel's Proposition 5.2 (case k = 0) uses Lemma 5.1: an orbit of a rotation group is dense in a torus T of dimension equal to the angle rank. Every open condition is then settled on T by Tarski–Seidenberg. Over ℚ_p, the closure of {(u_1^n, …, u_d^n)} is the image of ℤ_p under t ↦ (exp(tℓ_i)), a one-dimensional analytic curve inside the algebraic torus. When r_p ≥ 2 this curve is transcendental, and whether it meets an open semialgebraic set can depend on an exact transcendence relation. Theorem A exhibits the simplest one, a vanishing 2 × 2 determinant of logarithms.
2. **What r_p ≤ 1 buys.** At r_p ≤ 1 the curve is the full group U embedded by monomials, so it is semialgebraic and density holds again (Claim in Step 3). The equality cases are exponential equations in one base w, which are effective by Lemma 2 without any Subspace-type input.
3. **Comparison with the real rank-2 case.** For M = diag(6, 11) the real problem (real spectrum, modulus rank 2) is decided by Goel's Theorem 1.2(1), and for one visit unconditionally by Almagor–Ouaknine–Worrell. The real proof needs only that one ratio log 11 / log 6 is irrational (Gelfond–Schneider). The p-adic problem for the same matrix and a one-point source needs to know whether log_p a · log_p 11 = log_p b · log_p 6, a two-ratio question.
