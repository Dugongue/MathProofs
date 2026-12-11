# Proofs

## N1

Suppose ZFC ⊢ ¬Prov_ZFC(⌜Φ → X⌝). Since ZFC ⊢ ∀ψ (¬Prov(Φ → ψ) → Con(ZFC + Φ)) (an inconsistent theory proves everything), ZFC ⊢ Con(ZFC + Φ), and hence ZFC ⊢ Con(ZFC). By Gödel's second theorem, ZFC is inconsistent. The argument does not use anything about Φ or X. ∎

## N2

**Logical forms.**
- *Rank.* E(ℚ) is computably enumerable from a Weierstrass equation. For points P₁, …, P_r, independence modulo torsion is equivalent to det(⟨P_i, P_j⟩) ≠ 0 for the Néron–Tate pairing. That determinant is a computable real, so "≠ 0" is Σ⁰₁. So "rank E ≥ r" is Σ⁰₁, and rank is the limit of a non-decreasing computable approximation. "Rank is computable" ⇔ ∃e [φ_e total ∧ ∀E (rank E ≥ φ_e(E) ∧ rank E ≤ φ_e(E))]. The matrix is Π⁰₂ ∧ Σ⁰₁ ∧ Π⁰₁, so the sentence is Σ⁰₃.
- *Manin.* For an explicit open U ⊂ X and an explicit height, N_U(B) is a computable function of B. With c a computable real and ρ fixed, "N_U(B)/(cB(log B)^{ρ−1}) → 1" is ∀ε ∃B₀ ∀B ≥ B₀ [|…| ≤ ε], which is Π⁰₃.
- *Schanuel.* For computable complex numbers w₁, …, w_m, algebraic independence over ℚ is ∀P ∈ ℤ[x] \ {0}: P(w) ≠ 0, i.e. Π⁰₂.

**Absoluteness.** Arithmetical sentences have the same truth value in all transitive models with the same ω (they are evaluated in ω). Φ minus 29, 30 is ZFC-provably equivalent to a conjunction of arithmetical sentences and one Σ¹₁ and one Π¹₁ sentence (27 ExplicitlyComputed, 38 DegreeTwo), all absolute by Mostowski (companion package, Corollary E). If M is a transitive model of ZFC + Φ, its forcing extensions and inner models agree with M, hence with V, on Φ and on X. Now let M ⊨ ZFC + Φ + ¬X with X true. If M were ω-standard, X^M = X would be true, since X is arithmetical. So M is ω-non-standard. ∎

## N3

Write Φ₁ = ∀z δ(z) with δ bounded. A finite conjunction of Π⁰₁ sentences is equivalent in PA to one Π⁰₁ sentence. Suppose PA + Φ₁ ⊢ ∀x∃y θ(x, y). By the deduction theorem,

 PA ⊢ ∀x [∃z ¬δ(z) ∨ ∃y θ(x, y)], hence PA ⊢ ∀x ∃w [¬δ((w)₀) ∨ θ(x, (w)₁)].

Let g(x) = min{w : ¬δ((w)₀) ∨ θ(x, (w)₁)}. It is PA-provably total. Since Φ₁ is true, ¬δ((w)₀) never holds, so θ(x, (g(x))₁) holds and min{y : θ(x, y)} ≤ (g(x))₁ ≤ g(x). The PA-provably total functions are exactly those bounded by F_α for some α < ε₀ in the fast-growing hierarchy (Kreisel; Wainer; cited by name). The Paris–Harrington principle, Goodstein's theorem and the totality of F_{ε₀} are Π⁰₂ with minimal-witness functions not so bounded (cited by name). So PA + Φ₁ proves none of them.

For rank: a "certificate form" is any Π⁰₂ sentence ∀E ∃y Cert(E, y) with Cert bounded and Cert(E, y) → rank(E) = r(y) computably. The bound above applies to its minimal certificates. ∎

**Remark.** The argument works for any true Π⁰₁ axiom set, and N3 is sharp in this sense: adding a true Π⁰₂ sentence can raise the ceiling, for example by adding Paris–Harrington itself. Whether the higher clauses of Φ do so is open question 2.

## N4

**Algebraic reduct.** As abstract groups, (ℂ, +) ≅ ℚ^{(𝔠)}. μ_∞ · ℝ_{>0} = μ_∞ × ℝ_{>0} is a divisible subgroup of ℂ*, so it has a complement D′ (divisible subgroups are direct summands). Put W = ℝ_{>0} × D′. Then ℂ* = μ_∞ × W, with W a torsion-free divisible group, i.e. a ℚ-vector space (written multiplicatively) of dimension 𝔠, and every prime p lies in W. Let z₁, …, z_n ∈ ℚ̄ be ℚ-linearly independent, and choose ω ∈ ℂ with {ω, z₁, …, z_n} ℚ-independent (any transcendental ω works). Write ℂ = ℚω ⊕ V with z_i ∈ V. Define E on ℚω by qω ↦ e^{2πiq} (this is the root of unity of order the denominator of q; it uses no analytic exponential). On V, use a ℚ-linear isomorphism φ: V → W with φ(z_i) = p_i, the i-th prime. It exists: both have dimension 𝔠, and the p_i are multiplicatively independent by unique factorisation, so they extend to a basis. Set E(v + qω) = φ(v)·e^{2πiq}. It is a homomorphism onto W·μ_∞ = ℂ*. If φ(v)e^{2πiq} = 1, then φ(v) ∈ W ∩ μ_∞ = 1, so v = 0 and q ∈ ℤ: the kernel is ℤω. And E(z_i) = p_i ∈ ℚ. So tr.deg ℚ(z₁, …, z_n, E(z₁), …, E(z_n)) = 0 < n.

Φ is a sentence of the language without E, so its truth value does not change when E is added. ∎

**Holomorphic reduct.** A holomorphic homomorphism E: (ℂ, +) → (ℂ*, ·) satisfies E′(z) = E′(0)E(z), so E(z) = exp(az) with a = E′(0). It is surjective iff a ≠ 0. The Schanuel instance for E at z is the instance for exp at az, so a holomorphic model breaks an instance only if Schanuel for exp fails at (az₁, …, az_n). It cannot do so by making the values algebraic when n ≥ 2. If E(z₁), E(z₂) are algebraic with z₁, z₂ algebraic and ℚ-independent, then az_i = log α_i with α_i algebraic, and log α₂/log α₁ = z₂/z₁ is algebraic and irrational, contradicting Gelfond–Schneider. For n = 1, E(z) = 2^{z/z₁} breaks the instance at z₁. ∎

## Self-check

- N1 is elementary but is the honest answer to "prove the conjunction does not imply X": no such ZFC theorem exists.
- N2 uses the absoluteness of Φ minus 29, 30 from the companion package. If 29 or 30 is of high projective level, the "same truth value in forcing extensions" claim for Φ itself needs those two removed, as stated.
- N3's list of Π⁰₁ clauses is taken from the two classification tables, which are face-value upper bounds. A clause misclassified as Π⁰₁ would only shrink Φ₁, and N3 holds for any true Π⁰₁ set.
- N4 (algebraic reduct) uses the axiom of choice for the Hamel bases. That is harmless in ZFC, but the models are non-measurable.
