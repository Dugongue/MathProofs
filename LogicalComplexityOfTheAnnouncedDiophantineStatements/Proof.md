# Proofs

Conventions. Number fields, varieties over ℚ̄, polynomials and points are coded by natural numbers in the usual way, through minimal polynomials and isolating intervals for algebraic numbers. Equality and order of algebraic numbers, Gröbner bases, primary decomposition, and Galois groups of explicit polynomials are computable. "Π⁰ₙ at face value" means: replace each quantifier over a countable type by a number quantifier, and verify that the matrix is decidable or of the stated complexity.

## 1. The analytic statements 1–3 are Π⁰₁

**ERH (1).** By Hecke, (s − 1)ζ_F(s) extends to an entire function. The extension is unique, so the Lean statement is equivalent to: no zero of ζ_F with 0 < Re s and Re s ≠ 1/2. For Re s ≥ 1 there are no zeros (Landau's prime ideal theorem; at s = 1, (s − 1)ζ_F has the nonzero residue). So ¬ERH ⇔ ∃F ∃ zero ρ with 0 < Re ρ < 1, Re ρ ≠ 1/2.
ζ_F is computable on compact sets, uniformly in F, with explicit error bounds (approximate functional equation, Hecke). Suppose ρ is such a zero. There is a rational rectangle R, disjoint from the critical line, containing ρ, whose boundary avoids the zeros. The integer (1/2πi)∮_{∂R} ζ′/ζ ≥ 1 can then be certified by finite-precision evaluation on ∂R, given a positive lower bound for |ζ_F| on ∂R, also certified. Conversely, any such certificate gives a zero off the line. So ¬ERH is Σ⁰₁.

**Artin (3) and Dedekind (2).** A Galois extension M/k and a representation ρ with algebraic character values are finite data. By Brauer, L(s, ρ) = ∏ L(s, χᵢ)^{nᵢ} with Hecke characters χᵢ and integers nᵢ, computable from ρ. So L(s, ρ) is meromorphic and computable away from its poles. A pole at s₀ is certified by a rational circle around s₀, free of zeros and poles on its boundary, on which the argument-principle integral is negative. For Re s > 1 there are no poles (convergent Euler product), so the search is over a bounded region. Hence ¬Artin is Σ⁰₁. Dedekind's two clauses are entireness statements for explicit quotients of Dedekind zeta functions and are treated identically.

## 2. Explicit inequalities 4 and 11

**abc (4).** The inequality c ≤ T(n)·rad(abc)^{1+1/(n+1)} is equivalent to the integer inequality c^{n+1} ≤ T(n)^{n+1}·rad(abc)^{n+2}. T(n) is an explicit tower, computable. So abc is ∀a,b,c,n (decidable), i.e. Π⁰₁.

**Roth (11).** The hypothesis log y ≥ T(1 + log‖f‖₁) reads y ≥ (e·‖f‖₁)^T. The right side is transcendental (Lindemann), hence never equal to the integer y, and the comparison is decided by computing to sufficient precision. The conclusion |α − x/y| > y^{−2−1/(n+1)} compares two algebraic numbers. Comparison of algebraic numbers is decidable, equality included. So 11 is Π⁰₁.

## 3. Counting statements 23, 32, 33, 34, 36

In each case the statement has the form ∀(finite data D) [Hyp(D) → Conc(D)], and ¬Conc(D) is witnessed by finite data.
- **23 Count.** D = (F, plane model, list of ack(11, g + d + 5) + 1 distinct F-points). The geometric genus is computable (normalisation, adjoint curves), and ack is computable. Π⁰₁.
- **32 Torsion.** D = (K, equations of A with a group law, a list of distinct torsion points). "Proper, geometrically integral group object of dimension ≤ g" is decidable from the equations (Gröbner bases, valuative properness through projective closure plus the identity A = closure). Torsion is checked by finitely many group operations. Π⁰₁.
- **33 LargeImageAbove.** D = (K, E, p). Non-CM is decidable: j(E) is not an algebraic integer, or End(E_{K̄}) = ℤ, which is checked by computing the class polynomials of the finitely many discriminants allowed by deg j ≤ [K:ℚ]. The mod-p image is the Galois group of the p-division field, computable. Π⁰₁.
- **34.** "#{fields …} ≤ C·X^{…}" with explicit computable C: a counterexample is a list of distinct fields satisfying decidable conditions. Π⁰₁.
- **36 InjectiveFrom 421.** A counterexample is (n, two distinct rational pairs). Π⁰₁.

## 4. Π⁰₃ clauses

- **37.** f(ℤ²) = ℕ is (∀z f(z) ∈ ℕ) ∧ (∀n ∃z f(z) = n), i.e. Π⁰₂. "No f with f(ℤ²) = ℕ" is ∀f (Σ⁰₂), i.e. Π⁰₃. Same for the rational version.
- **38 FewIfBelow.** "Bounded below" is Σ⁰₂ (∃B ∀z). LandauFew is ∃C ∀N (a decidable count): Σ⁰₂. ∀f (Π⁰₂ ∨ Σ⁰₂) is Π⁰₃.
- **25 BombieriLang.** PointsNotDense F is ∃G, e ∀x (decidable): Σ⁰₂. If IsGeneralType is Σ⁰₁ (Theorem 2), the clause ∀k, V, n [¬GT ∨ ∀F Σ⁰₂] is Π⁰₃. If the hand-made IsGeneralType is merely arithmetical, the clause is arithmetical.
- **28 Count.** The hypothesis is ∀ points ξ (equivalently ∀ closed subvarieties W of X, a countable family): the field generated is of general type. That is ∀W ∃m (certificate) = Π⁰₂. So ∀X [¬Π⁰₂ ∨ Π⁰₁] = ∀X [Σ⁰₂ ∨ Π⁰₁] = Π⁰₃.

**Theorem 2.** General type is Σ⁰₁: a projective integral variety W over ℚ̄ is of general type iff there are a resolution W̃ → W and an m ≥ 1 such that the map given by H⁰(W̃, mK) is birational onto its image. A resolution can be computed (algorithmic Hironaka: Villamayor; Bierstone–Milman, cited by name). Given W̃ and m, the space H⁰(mK) and birationality of the map are computable. So GT ⇔ ∃(W̃, m, certificate). For curves, GT ⇔ genus ≥ 2, which is decidable. A product of curves of genus ≥ 2 is HGT: every subvariety maps to a factor with a fibre in a smaller product, and subadditivity over a base of general type applies (Viehweg, cited by name; see Lemma 1.2 of PointCountingMeasuresOnTheHyperbolicPartOfTheGrothendieckRing). On such subclasses the hypothesis of 28 is decidable, and 28 restricted there is Π⁰₁ by the argument for 23. ∎

## 5. The two second-order clauses

**25 HyperbolicFinite.** The clause is ∀(k, ι, G) [Hyp(G) → ∀F Fin(F, G)]. An entire map f: ℂ → ℂ^N is coded by its Taylor coefficients, a real sequence with lim sup |aₙ|^{1/n} = 0, which is arithmetical in the code. "f(z) ≠ 0 for all z" is arithmetical in the code (for every closed rational disc there is a rational ε > 0 with |f| > ε on it, checked on a finite grid by the coefficient-derived Lipschitz bound). "g(f(z)) = 0 for all z" means the power series g∘f vanishes, which is arithmetical. "Values pairwise proportional" means the 2×2 minors of f vanish identically, again arithmetical. So ¬Hyp(G) = ∃f (arithmetical) is Σ¹₁, and Fin(F, G) is Σ⁰₂. The clause ∀(k, G, F)[Σ¹₁ ∨ Σ⁰₂] is Σ¹₁, because number quantifiers in front of Σ¹₁ stay Σ¹₁ (countable choice: collect the witnesses into one real).

**38 SectorPacking.** ∀α ∈ ℝ ∀f ∈ ℝ[x, y] [0 < α ∧ Bij(α, f) → deg f = 2 ∧ α ∈ ℚ]. The matrix is arithmetical in the reals (α, coefficients of f): equality and order of reals are Π⁰₁ and Σ⁰₁ in Cauchy codes, and the bijection condition quantifies only over ℕ × ℕ and ℕ. So the clause is Π¹₁.

## 6. Theorem 1

Combine §1–§5: Φ ⇔ (∧ Π⁰₁) ∧ (∧ Π⁰₃) ∧ σ ∧ π, with σ Σ¹₁ and π Π¹₁. The equivalence is provable in ZFC; each step uses only theorems of ZFC: Hecke, Brauer, Landau, Lindemann, algorithmic resolution.
- (a) Arithmetical sentences are absolute between transitive models of ZF with the same ω. Σ¹₁ and Π¹₁ sentences are absolute for transitive models of ZF (Mostowski absoluteness, cited by name). So Φ^M ⇔ Φ for M = L or any forcing extension V[G]. The ZFC-provability of the equivalence makes the reduction itself hold in M.
- (b) A finite conjunction of Π⁰₁ sentences is Π⁰₁. If it is false, its negation is a true Σ⁰₁ sentence, provable in Robinson's Q (Σ⁰₁-completeness). Hence if the core is consistent with Q (a fortiori with PA or ZFC), it is true. ∎

## Self-check

- No claim is made about the unclassified clauses. The absoluteness statement in (a) is only for the classified conjunction. The unclassified ones are, by inspection of their shape (quantifiers over countable algebraic data, explicit constants), presumably arithmetical, but this was not verified.
- The Π⁰₁ classification of 23 and 32 depends on decidability of the hypotheses for the Lean (hand-made) definitions. We used the standard notions (fidelity flag: genus, abelian variety).
- The lower bounds (that 28 or the Brody clause is *not* Π⁰₁) are not claimed. They would follow only from a non-arithmetical or undecidable description of HGT or of hyperbolicity.
