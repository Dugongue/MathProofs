# The trap-field law: final dichotomy

**Status: written proof, not independently audited.**

## Summary

This package completes the trap-field law for special points under arithmetic uniformizations, together with the companion package QuaternionicSubdataExistOutsideUnitaryDivisionType. Along the tower D → U(ℤ)∖D → Γ∖D there are three degrees. Upstairs the special set encodes Hilbert's tenth problem over a trap field. After the full unipotent quotient it is decidable (under Schanuel, with "true" answers unconditional). Downstairs it is decidable exactly when André–Oort or Manin–Mumford is effective.

Four items that the round-2 law left open are settled or pinned down here:
- **Siegel q-coordinates** flip exactly as the modular ones do. CM points with entries in a single ℚ(i) already realize every positive relation pattern.
- **The graph of j** (and of exp) is Σ⁰₁-hard and lies in Σ⁰₂. Its typical witnesses are computably enumerable, so all of the hardness sits on atypical witnesses.
- **For CM-power exponentials**, a trap reaching ℚ exists iff ℚ is Diophantine over the CM field K. This is the field analogue of Denef's theorem, and it is open.
- **For the universal abelian scheme**, the upstairs side is Σ⁰₁-complete, and the downstairs side is decidable iff mixed André–Oort is effective.

## The law

**Trap-Field Law (final form).** For the uniformization π: D → Γ∖D of a torus, a semiabelian variety, a Shimura variety or the universal abelian scheme:
- Upstairs, ∃⁺Th ≡_m H10(k) for a trap field k. The field k is totally real, so the theory is Σ⁰₁-complete, except in two cases:
  - CM powers, where k = K and the degree is exactly H10(K);
  - unitary groups of non-split division algebras, which are the only Shimura data without a quaternionic sub-datum.
- After the full unipotent quotient, ∃⁺Th is decidable under Schanuel.
- Downstairs, ∃⁺Th is decidable iff André–Oort or Manin–Mumford is effective.
- The graph of π (j or exp) is Σ⁰₁-hard and lies in Σ⁰₂ ∖ Π⁰₁, and only atypical witnesses carry the hardness.

## Instance table (recovered results)

| # | Instance | Row of the law | Source |
|---|---|---|---|
| 1 | exp⁻¹(μ_∞) = 2πiℚ encodes H10(ℚ); μ_∞ decidable | G_m: upstairs and downstairs | Bhargava–Burungale 2611.16130; Laurent, Aliev–Smyth |
| 2 | IQ⁺ Σ⁰₁-complete; singular moduli decidable | Y(1): upstairs and downstairs | round-1 package; Scanlon arXiv 2508.17485; Hexagon 2612.01194 |
| 3 | q(IQ⁺) decidable under Schanuel | Y(1): q-chart | QCoordinatesAlreadyFlipAndTheGraphOfJDefinesZ |
| 4 | ℤ = {x : j(i + x) = 1728, j(ρ + x) = 0} | graph of j: hardness | same package, Theorem 1 |
| 5 | Compact Shimura curves, orthogonal and unitary data Σ⁰₁-complete | Shimura upstairs | UpstairsSpecialSetsAreH10OfTheTrapField |
| 6 | CM powers ≡ H10(K) | semiabelian upstairs | same, Theorem 11(b) |
| 7 | ℤ Diophantine in O_K for imaginary quadratic K | the missing field step | Denef 1975 |

## New cases predicted and proved

1. **Siegel q-chart** (Theorem 3): ∃⁺Th(ℂ, q(𝔥_g^CM)) is decidable under Schanuel, and its "true" answers are unconditionally correct. The realizable patterns are exactly the positive rational subspaces, because points with entries in one imaginary quadratic field are CM (Lemma 1). Only the full U(ℤ) flips: partial quotients that leave a diagonal entry linear stay Σ⁰₁-complete (Remark 5).
2. **The graph theorem** (Theorem 7): ∃⁺Th(ℂ, Γ_j) and ∃⁺Th(ℂ, Γ_exp) are Σ⁰₁-hard, lie in Σ⁰₂, and are not in Π⁰₁. Sentences with a typical (nondegenerate) witness form a c.e. set.
3. **CM-power equivalence** (Theorem 8): ℚ is ∃⁺-definable upstairs iff ℚ is Diophantine over K, iff ℤ is Diophantine over K.
4. **Universal abelian scheme** (Theorem 9): the upstairs side is Σ⁰₁-complete, and the downstairs side is decidable iff mixed André–Oort is effective.

## Results

| Statement | Status |
|---|---|
| Lemma 1: Sym_g(K) ∩ 𝔥_g consists of CM points | PROVED |
| Thm 3(a): Siegel q-chart, "true" answers | PROVED |
| Thm 3(b,c): Siegel q-chart decidable | CONDITIONAL on Schanuel |
| Remark 5: partial unipotent quotients keep the trap | PROVED (example g = 2) |
| Thm 7(a): graph of j / exp Σ⁰₁-hard, in Σ⁰₂, not Π⁰₁ | PROVED |
| Thm 7(b): typical witnesses c.e. | PROVED |
| ∃⁺Th(ℂ, Γ_j) ∈ Σ⁰₁ | OPEN |
| Thm 8: CM-power trap ⇔ ℚ Diophantine over K | PROVED |
| ℚ Diophantine over imaginary quadratic K | OPEN (classical) |
| Thm 9(a): universal abelian scheme upstairs Σ⁰₁-complete | PROVED |
| Thm 9(b): downstairs ⇔ effective mixed André–Oort | PROVED as an equivalence; the effective input is OPEN |
| Downstairs A_g, all pure Shimura incl. E₆/E₇ | CONDITIONAL on Hexagon 2612.01220 / 2612.01192 (announced inputs) |

Score: 6/10. The law gives one table placing special points of every classical uniformization in the arithmetical hierarchy, with each row exact or reduced to a named classical problem. Logicians working on (ℂ, special points) and people working on unlikely intersections would use the table. No single row settles a famous problem.

## Open questions

1. Is ∃⁺Th(ℂ, Γ_j) in Σ⁰₁? This asks whether atypical witnesses can be certified, for instance by a modular zero test under a modular Schanuel conjecture.
2. Is ℚ Diophantine over an imaginary quadratic field?
3. What is the upstairs degree for second-type unitary data?
4. Is mixed André–Oort for 𝔄_g effective, even for g = 1?
5. Can Theorem 3(c) be proved unconditionally?

## Credits

Hexagon works:
- 2612.01192 "Effective and Uniform Generalized André–Pink–Zannier in All Pure Shimura Varieties" (D. Goel);
- 2612.01194 "Effective Singular Moduli Equations and Modular Zilber–Pink Hold in Every Dimension" (D. Goel);
- 2612.01220 "Effective Quantitative Oort–Torelli, Hyperelliptic, and Prym Unlikely Intersections" (D. Goel);
- 2612.01229 "Effective Unlikely Intersections for K3 Surfaces, Hyperkähler Manifolds, and Cubic Fourfolds" (D. Goel).

These rest on statements announced by Alpöge and a collaborator, and are used here only as named inputs for the downstairs rows.

Also cited:
- M. Bhargava, A. Burungale (arXiv 2611.16130, 2612.08971);
- J. Denef (Hilbert's tenth problem for quadratic rings, 1975);
- G. Shimura;
- Th. Schneider; A. Gelfond; S. Schanuel;
- M. Laurent; I. Aliev, C. Smyth;
- E. Hrushovski; G. Rémond;
- T. Scanlon (arXiv 2508.17485); G. Binyamini;
- J. Pila, J. Tsimerman (Ax–Schanuel for j);
- J. Pila, A. Shankar, J. Tsimerman (André–Oort);
- Z. Gao (mixed André–Oort);
- D. Richardson (zero test);
- R. Krawczyk (interval Newton);
- A. Tarski.

Related packages:
- QuaternionicSubdataExistOutsideUnitaryDivisionType
- UpstairsSpecialSetsAreH10OfTheTrapField
- QCoordinatesAlreadyFlipAndTheGraphOfJDefinesZ
- UniformizationFlipsDecidabilityOfSpecialPoints
- EffectiveAndreOortIsExistentialDecidability
