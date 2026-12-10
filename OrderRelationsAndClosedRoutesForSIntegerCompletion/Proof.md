# Order relations and closed routes: proofs

Status: informal, not independently audited. Notation and gadgets (universe rows R_a = (1, a), unit rows Z_ε = (0, ε), Q-rows (q, 0), the step gadget G1 and the product gadget G2, the constant row K = (1, 1)) are those of ExponentialUnitEquationsInsideRankTwoCompletion, Proof §0–§1.

## 1. Theorem 1 (order gadget)

Attach to a universe row R_a:
- a row V, with no anchor entries;
- a Q-row Q = (q, 0);
- columns C, U, S, with these anchor entries: (e_2, C) = 1, so C = (c_1, 1); (e_2, U) = 0, so U = (u, 0); (e_1, S) = μ, so S = (μ, s).

Specify

  R_a·C = 0,  V·C = 0,  V·U = 1,  Q·U = 1,  V·S = κ,

and tie Q to a unit row Z_ε by the column V′ of gadget G2 (Z_ε·V′ = 1, Q·V′ = 1, K·V′ = 0), which forces q = −ε.

*Derivation.*
- R_a·C = c_1 + a = 0 gives c_1 = −a.
- V·C = −a v_1 + v_2 = 0 gives V = v_1(1, a).
- V·U = v_1u = 1 and Q·U = qu = 1 give v_1 = q, a unit.
- V·S = v_1(μ + as) = κ gives as = κv_1^{−1} − μ.

With ν := v_1^{−1} = −ε^{−1}, this is as = κν − μ. Conversely, given a, s and a unit ν with as = κν − μ, put v_1 = ν^{−1}, ε = −v_1, and
- C = (−a, 1), V = (v_1, av_1), U = (v_1^{−1}, 0), S = (μ, s), Q = (v_1, 0);
- V′ = (q^{−1}, ε^{−1}) = (−ε^{−1}, ε^{−1}).

All specified entries check. The unit row Z_ε is shared with any other gadget, so ν = −ε^{−1} is an ELE term. ∎

## 2. Theorem 2 (divisibility of exponents)

### Lemma 2.1
Let O be ℤ[1/p] with θ = p², or a real quadratic O_K with θ = η² (η a fundamental unit). For m, n ∈ ℤ:

  (θ^m − 1) | (θ^n − 1) in O  ⟺  m | n.

*Proof.* We first reduce to m, n > 0.
- If m = 0: 0 divides θ^n − 1 iff θ^n = 1 iff n = 0, and 0 | n iff n = 0.
- θ^{−k} − 1 = −θ^{−k}(θ^k − 1) is an associate of θ^k − 1, and m | n ⟺ |m| divides |n|. So we may take m > 0 and n ≥ 0.
- If n = 0 both sides hold.

Now let m, n > 0 and d = gcd(m, n). In ℤ[x] the ideal (x^m − 1, x^n − 1) equals (x^d − 1): for n > m, x^n − 1 = x^{n−m}(x^m − 1) + (x^{n−m} − 1), so the ideal is unchanged when n is replaced by n − m, and the Euclidean algorithm ends at (x^d − 1, x^0 − 1) = (x^d − 1). Substituting θ, the O-ideal (θ^m − 1, θ^n − 1) equals (θ^d − 1).

(⇐) If m | n then (θ^m − 1) | (θ^n − 1).

(⇒) If (θ^m − 1) | (θ^n − 1), then (θ^m − 1) = (θ^m − 1, θ^n − 1) = (θ^d − 1). So ρ := (θ^m − 1)/(θ^d − 1) = Σ_{j=0}^{k−1} θ^{jd} with k = m/d is a unit. Suppose k ≥ 2.
- For ℤ[1/p], ρ is an integer with ρ ≡ 1 mod p and ρ > 1. So ρ is not ±p^j, i.e. not a unit.
- For real quadratic O_K, θ = η² > 1 has conjugate θ′ = 1/θ > 0 (since N(θ) = N(η)² = 1). So ρ > 1 and ρ′ = Σ_j θ^{−jd} > 1, hence |N(ρ)| = ρρ′ > 1, and ρ is not a unit.

So k = 1, i.e. d = m and m | n. ∎

### Proof of Theorem 2
Represent the integer m by the unit θ^m. The set θ^ℤ is the set of squares of units: over ℤ[1/p], (±p^k)² = p^{2k}; over O_K, (±η^k)² = η^{2k}. So we use the following pp formulas, built from ELE constraints realised by gadgets G1, G2:
- domain: ε = δ·δ;
- 0 ↦ ε = 1, and 1 ↦ ε = θ;
- addition m_3 = m_1 + m_2 ↦ ε_3 = ε_1ε_2;
- divisibility m | n ↦ take a universe row R_a with a − (−1) = 1·ε_m (gadget G1 starting from the constant row (1, −1), so a = θ^m − 1), and apply Theorem 1 with κ = μ = 1 to get as = ν − 1, where the unit variable ν is set equal to ε_n.

By Lemma 2.1 the last formula holds iff m | n. An existential sentence of (ℤ; +, |, 0, 1) thus translates, atom by atom, into a COMPL_2(O) instance that is solvable iff the sentence is true. ∎

## 3. Theorem 3
The first claim is Theorem 2.

For the second, run the decision procedure of ExponentialUnitEquationsInsideRankTwoCompletion Thm B, carrying the extra constraints along:
- write every unit as ζη^n;
- a divisibility constraint between exponents of θ-powers becomes a divisibility constraint between integer exponents. (θ = η² for real quadratic, and θ = p² = η² for ℤ[1/p], so θ^m = η^{2m}, and the exponent of η is even.)

After the finite guessing, the remaining problem is a conjunction of integer linear equations and divisibility atoms, i.e. an existential sentence of (ℤ, +, |). This is decidable by Lipshitz's theorem (by name). ∎

## 4. Theorem 4

### (a) Non-rationality
Let Z = {X ∈ SL_2(ℤ) : X_21 ∈ ±c·q^ℕ}, and write T(b) = (1 b; 0 1), L(m) = (1 0; m 1).

*A free subgroup of finite index with a retraction.* By Sanov's theorem (by name), ⟨T(2), L(2)⟩ is free on these two elements, and Γ(2) = {±I} × ⟨T(2), L(2)⟩. Conjugation by D = diag(2, 1) sends (a b; c d) to (a, 2b; c/2, d). It maps T(2) ↦ T(4) and L(2) ↦ L(1). It maps Γ(2) onto Γ^0(4) = {X ∈ SL_2(ℤ) : X_12 ≡ 0 mod 4}: for (a b; c d) ∈ Γ(2), 2b ≡ 0 mod 4 and c/2 ∈ ℤ, and conversely. Γ^0(4) has finite index in SL_2(ℤ). Hence F := ⟨T(4), L(1)⟩ is free on T(4), L(1) and has finite index (index 2 in Γ^0(4)). Let ρ : F → ℤ be the homomorphism with ρ(L(1)) = 1 and ρ(T(4)) = 0. Then ρ(L(m)) = m.

*The argument.* Suppose Z is rational in SL_2(ℤ). Then:
- Z ∩ F is rational in F (restriction of a rational subset to a finite-index subgroup; standard, by name);
- ⟨L(1)⟩ is a finitely generated subgroup of F, hence rational (Anisimov–Seifert);
- Z ∩ ⟨L(1)⟩ = (Z ∩ F) ∩ ⟨L(1)⟩ is rational in F (Benois: rational subsets of a free group are closed under intersection);
- its image under ρ is rational in ℤ (homomorphic images of rational sets are rational), hence semilinear (Ginsburg–Spanier, Eilenberg–Schützenberger).

But L(m)_21 = m, so Z ∩ ⟨L(1)⟩ = {L(m) : m ∈ ±c·q^ℕ}, and its image is {±cq^k : k ≥ 0}. This is infinite. An infinite semilinear subset of ℤ contains an infinite arithmetic progression {α + βk : k ≥ 0} with β ≠ 0. But consecutive elements of {cq^k} (and of {−cq^k}) are eventually more than |β| apart, so no such progression fits. Contradiction. ∎

*Relevance.* By SIntegerBorelCell Thm 2, COMPL_2(ℤ[1/p]) is integer rank-two completion up to rescaling row i by p^{k_i} and column j by p^{l_j}. After the content guess of the integer proof (RankTwoIntegerMatrixCompletionIsDecidable Theorem A; SIntegerBorelCell §1), each specified nonzero entry d becomes a transfer constraint X_ij ∈ {X ∈ SL_2(ℤ) : X_21 = ±d′p^{a_ij}}. Here a_ij ≥ 0 is subject to the potential condition a_ij = e_ij − k_i − l_j (integer constants e_ij). So even with the potentials dropped, the constraint sets are Z-type sets with q = p. They are not rational, and Diekert–Elder Thm 14.2 cannot be applied to them.

### (b)
This is SIntegerBorelCell Thm 3(a). ∎

## 5. Remark: the Martínez-Ranero gap
Martínez-Ranero's proof that multiplication is pos-ex definable in (O, 0, 1, +, |) when O^× is infinite (Thm 1.1 there, as reported in HeisenbergFragmentLaw) works with units ≡ 1 modulo free elements, together with linear equations and divisibility among free elements. Theorem 1 supplies the first ingredient inside COMPL_2(O). The rank-two analysis shows the obstruction to the others. A free vector joined by specified entries to two universe rows forces their difference into finitely many unit cosets (companion package, Remark after Thm A). So differences of free scalars are never free, and three-variable addition between free scalars does not appear in any gadget we know. Whether it is pp-definable at all is Open question 2.
