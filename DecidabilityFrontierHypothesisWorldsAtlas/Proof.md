# DecidabilityFrontierHypothesisWorldsAtlas: proofs

Status: written proof, not independently audited.

## 0. Hypotheses, stated exactly

- **HT(R; t)**, for R ⊇ ℚ[t]: uniform decidability of solvability in R of finite systems of polynomial equations with coefficients in ℤ[t]. HT(ℂ(t); t) is open (Hexagon 2612.00860, synthesis, open problem 4).
- **RHO**: there is an algorithm that, given a(t), b(t) ∈ ℚ̄[t] defining a non-isotrivial elliptic surface over ℚ̄, outputs the Picard number of its Kodaira–Néron model. Open for χ ≥ 3 (HilbertTenthForCurvesOverCtAndPicardNumbers).
- **H10(K)**, K a number field: solvability in K of systems with coefficients in O_K. For K imaginary quadratic: OPEN; ℤ Diophantine over O_K is Denef (1975), over K it is OPEN.
- **WSC**: the weak Schanuel conjecture of Macintyre–Wilkie. Th(ℝ, exp) is the complete first-order theory of the real exponential field.
- **RANK, RANK₂, m\*, k\*, QS(4), Γ, Σ, Δ**: as in ThreeFourFiveProductsComputeMordellWeilGroups, Section 0.

## 1. Rules used, with sources

- (R1) Hilbert's Nullstellensatz over the algebraically closed field ℚ̄: a system of polynomial equations and one inequation over ℚ̄ with a solution in ℂ has a solution in ℚ̄. Classical.
- (R2) RHO ≤_tt G1^quart, where G1^quart asks whether y² = g(x), g ∈ ℚ̄[t][x] of degree 4, has a ℂ(t)-point. Proved: HilbertTenthForCurvesOverCtAndPicardNumbers (Theorem B).
- (R3) For every infinite field K, faithful realisability of point–line configurations with every point on exactly three lines (lines of at most seven points) is many-one equivalent to Th_∃⁰(K), the parameter-free existential theory, by reductions independent of K. Proved: BoundedDegreeConcurrenceUniversality (60aced4, degree ≤ 4) and FieldClassificationOfTheConcurrenceWallAtThree / ConcurrenceWallForMatroidsAndArrangements (exact degree 3; completeness inherits the degree-4 construction, unaudited).
- (R4) Rank-3 partial matrix completion over a ring A is many-one equivalent to HT(A). Proved: Hexagon 2612.00860 (matrix completion B_k, k ≥ 3).
- (R5) For G isogenous to Eⁿ with E an elliptic curve with CM by the imaginary quadratic field K, the upstairs torsion theory ∃⁺Th(ℂ, ℚΛ) is many-one equivalent to H10(K). Proved: UpstairsSpecialSetsAreH10OfTheTrapField, Thm 11(b) (Schneider's theorem used).
- (R6) Th(ℝ, exp) ≡_T a Π⁰₁ set (KCP_0), and Th(ℝ, exp) is decidable ⇔ WSC. Proved: RealExponentialDecidabilityIsZeroRecognition (e09a24c), using Berarducci–Gallinaro and Macintyre–Wilkie.
- (R7) Theorems 1–8 of ThreeFourFiveProductsComputeMordellWeilGroups.
- (R8) Γ ≤_tt QS(4) and Δ ≤_m QS(4). Proved: QuadraticSystemsInFourUnknownsThreeHardCores.

## 2. H10 over ℂ(t) with the constant t (results 1, 2)

**Lemma 1.** A finite system φ with coefficients in ℚ̄[t] has a solution in ℂ(t) iff it has one in ℚ̄(t). Hence HT(ℂ(t); t) ≡_m HT(ℚ̄(t); t), and both are Σ⁰₁.

*Proof.* (⇐) is trivial. (⇒) A solution is x_i = a_i(t)/b(t) with a_i, b ∈ ℂ[t], b ≠ 0. Let c ∈ ℂ^r list all coefficients of the a_i and of b. Clearing the denominator, each equation of φ becomes a polynomial identity in t whose coefficients are polynomials over ℚ̄ in c; so c satisfies a finite system G(c) = 0 over ℚ̄, together with the inequation "some coefficient of b is nonzero". By (R1) there is c' ∈ ℚ̄^r with the same properties, and substituting c' gives a solution in ℚ̄(t). For Σ⁰₁: ℚ̄ is a computable field, so ℚ̄(t)-tuples can be enumerated and identities in ℚ̄[t] checked. For coefficients in ℚ̄ rather than ℤ: adjoin an unknown a for each algebraic coefficient α with its minimal polynomial; any σ ∈ Aut(ℂ) extends to ℂ(t) fixing t and maps solutions of the α-system to solutions of the σ(α)-system, so the choice of root is irrelevant. ∎

This is folklore; it is recorded because it fixes the arithmetical level of the hypothesis: HT(ℂ(t); t) is c.e., so it is decidable iff its complement is c.e.

**Theorem 2.** RHO ≤_tt HT(ℂ(t); t). Hence HT(ℂ(t); t) decidable ⇒ RHO, and ¬RHO ⇒ HT(ℂ(t); t) undecidable.

*Proof.* By (R2), RHO ≤_tt G1^quart. A G1^quart instance is the question whether y² = g(x) has a ℂ(t)-point on its smooth projective model: the affine points are solutions of one equation over ℚ̄[t], an HT(ℂ(t); t) instance by Lemma 1; the points at infinity exist iff the leading coefficient of g is a square in ℂ(t), which is decidable by factoring. ∎

So the hypothesis "HT(ℂ(t); t) decidable" settles a named problem, computability of Picard numbers of elliptic surfaces (unconditional only for χ ≤ 2, and under the Tate conjecture in general).

## 3. Imaginary quadratic fields (results 3, 4)

**Theorem 3.** Let K be an imaginary quadratic field and E an elliptic curve with CM by K. The following four problems are pairwise many-one equivalent: (a) H10(K); (b) realisability over K of configurations with every point on exactly three lines; (c) rank-3 partial matrix completion over K; (d) ∃⁺Th(ℂ, ℚΛ) for G = Eⁿ.

*Proof.* (b) ≡_m Th_∃⁰(K) by (R3). Th_∃⁰(K) ≡_m H10(K): one direction is inclusion of instances; for the other, write K = ℚ(θ) with θ ∈ O_K a root of an integral quadratic m(X); replace θ by a new unknown y with m(y) = 0. Since K/ℚ is Galois, conjugation is a field automorphism of K, so the system with y = θ is solvable iff the system with y = θ̄ is; hence the new parameter-free system is solvable iff the original is. (c) ≡_m H10(K) by (R4) with A = K (coefficients in O_K handled by the same unknown y). (d) ≡_m H10(K) by (R5). ∎

**Corollary 4 (B).** If ℤ is Diophantine over K (equivalently ℚ is, given that ℤ is Diophantine over ℚ by Bhargava–Burungale, arXiv 2611.16130), all four problems are undecidable. So "any one of (a)–(d) is decidable" and "ℤ is Diophantine over K" cannot both hold. *Proof:* immediate from Theorem 3 and Matiyasevich. ∎

*Comment.* The class contains a pure incidence-geometry problem, a linear-algebra problem and a transcendental problem about complex exponentials of CM tori. Each is a faithful meter for the same open arithmetic question. Denef's theorem (ℤ Diophantine over O_K) does not transfer, because integrality is not expressible in (b), (c) or (d).

## 4. Th(ℝ, exp) (result 5)

**Theorem 5 (A).** In both the WSC world and the ¬WSC world: Th(ℝ, exp) is not many-one complete for Σ⁰₁ or for Π⁰₁; and Th(ℝ, exp) is c.e. ⇔ it is co-c.e. ⇔ it is decidable ⇔ WSC.

*Proof.* Let T = Th(ℝ, exp), a complete theory in a recursive language, viewed as a set of sentences. The map φ ↦ ¬φ is computable and sends T onto the set of sentences not in T; so the complement of T is many-one equivalent to T (sentencehood is decidable). If T is Σ⁰₁, its complement is Σ⁰₁ too, so T is decidable; symmetrically for Π⁰₁. A Σ⁰₁-m-complete set is Σ⁰₁ and undecidable, so T is not one; same for Π⁰₁. The last equivalence is (R6). ∎

*Case-split reading.* In the WSC world T is decidable; in the ¬WSC world T is Turing equivalent to a Π⁰₁ set by (R6) yet is itself neither Σ⁰₁ nor Π⁰₁. In both, the conclusion of Theorem 5 holds. The proof does not actually use the split; it is listed because the HypoWorld method found it as world-independent, and it is elementary.

## 5. Rank-type worlds (results 6–8)

**Theorem 6.** (i) QS(4) decidable ⇒ RANK. (ii) H_5 decidable or U_3 decidable ⇒ RANK. (iii) ¬RANK₂ ⇒ m\* = 3; ¬RANK ⇒ m\* ≤ 5 and k\* ≤ 3.

*Proof.* (ii), (iii): (R7), Theorems 3, 4, 5, 6. (i): Γ ≤_tt QS(4) by (R8). RANK ≤_tt Γ: take E_0 = the model X_C of ThreeFourFiveProductsComputeMordellWeilGroups (a smooth intersection of two quadrics in P³), and the residue tuples ρ ∈ R(π) of its Theorem 2.4. Because every ρ_p is p-primitive and Δ(ρ_p) depends on ρ_p only up to units, the Γ-condition ρ ∈ ℤw + Mℤ⁴ for a primitive point w (equivalently ρ ≡ λw mod M, forcing λ to be a unit modulo M) holds iff w ≡ uρ (mod M) for a unit u, iff [w] ∈ ∏ Δ(ρ_p). So the queries of Theorem 2.4 are Γ instances. ∎

**Result 7.** Γ ≡_T RANK is in Hexagon 2612.00860 (Section on quadratic systems) and GammaCoreCongruenceFilterIsEffective; the proof of Theorem 6(i) re-derives the direction RANK ≤ Γ.

**Result 8.** QS(4) ∧ ¬RANK is contradictory by Theorem 6(i). For Δ ∧ ¬RANK no contradiction is known: Δ asks for integral points on affine log Calabi–Yau surfaces, and the only reduction between Δ and Γ is the fibration semi-decision of FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores, which runs from Δ to (unconditionally decidable) fibres and does not compute ranks.

## 6. Killed and not attempted

- **Pair contradictions among Γ, Σ, Δ.** In the world "Ш(E/ℚ)[2^∞] finite for all E" + explicit abc + "integral Brauer–Manin is the only obstruction for log quartic del Pezzo surfaces with strong approximation off ∞", all three cores are decidable (QuadraticSystemsInFourUnknownsThreeHardCores and the three core packages). That world is not known to be inconsistent, so no pair "core i decidable ∧ core j decidable" can be refuted, and "core i decidable ⇒ core j undecidable" is KILLED.
- **Transfer between imaginary quadratic fields.** No reduction from H10(K) to H10(K') for K ≠ K' is known; KILLED as a claim.
- **"Th(ℝ, exp) ≢_T 0′".** Not provable from what we hold; in the ¬WSC world T may be Turing complete. KILLED.
- **j-graph in Σ⁰₁ under Schanuel.** Typical witnesses are certifiable (holomorphic square systems have positive local degree, so a winding-number test certifies an isolated zero), but atypical witnesses sit in weakly special subvarieties with transcendental constant coordinates, and certifying them is a Zilber–Pink-type problem. No proof; recorded as OPEN.
- **Th(ℂ, CM points of A_g).** The ∃⁺ part is decidable given the announced effective André–Oort (UniformizationFlipsDecidabilityOfSpecialPoints, conditional), and unconditionally for Y(1)ⁿ (Scanlon). The full first-order theory for g ≥ 2 was not attempted.
- **Trilinear Manin problem; Stage(RCF).** Not attempted in this package.
