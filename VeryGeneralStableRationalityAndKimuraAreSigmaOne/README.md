# VeryGeneralStableRationalityAndKimuraAreSigmaOne

**Summary.** Several open problems about very general members of algebraic families can each be written as one Σ⁰₁ arithmetical sentence:
- stable rationality and rationality;
- Kimura finite-dimensionality of the Chow motive;
- Bloch's conjecture for surfaces with p_g = q = 0.

The reduction has two parts. A very general complex member of a family defined over ℚ̄ has the property exactly when the geometric generic fibre does, and that fibre is an explicit variety over a countable, computable algebraically closed field. A property that holds for the very general member also holds for every smooth member, by specialization (Kontsevich–Tschinkel, Nicaise–Shinder, and Fulton's specialization of cycles).

For cubic fourfolds this gives the following. "Every smooth complex cubic fourfold is stably rational" is equivalent to one explicit Σ⁰₁ sentence. So the conjecture that the very general cubic fourfold is not stably rational is a Π⁰₁ sentence. If it is independent of ZFC, it is true. The global conjectures of Kimura and Bloch are Π⁰₂ sentences.

These are world-independent statements. A *hypoworld* (hypothesis world) is an open hypothesis H together with everything already proved. The statements above hold in the H-world and in the ¬H-world, for H any of the conjectures involved.

## Worlds used
- **SR4**: the very general cubic fourfold is stably rational. **¬SR4**: it is not. This is open; see Schreieder's 2025 survey, arXiv 2510.13679.
- **R4**: the very general cubic fourfold is rational. **¬R4** is announced by Katzarkov–Kontsevich–Pantev–Yu, arXiv 2508.05105. We use it only as a named announced input.
- **KF**: every Chow motive with ℚ-coefficients is finite-dimensional in Kimura's sense. We also use **KF(F)**, which is KF for the very general member of a family F.
- **BL**: Bloch's conjecture, CH₀(S) = ℤ for every complex surface S with p_g = q = 0. We also use **BL(F)**.
- **Pair worlds**:
  - KF ∧ ¬BL is known to be inconsistent (killed).
  - SR4 ∧ ¬R4 is consistent so far, and it is the expected world if the announced result is right.
  - The "every ℚ̄-member" world versus the "very general member" world: no implication from the first to the second is known (Remark 4).

## Results

| # | Statement | Type | Status | Score |
|---|---|---|---|---|
| 1 | Descent lemma: for an algebraically closed Ω ⊂ ℂ and varieties over Ω, the following descend from ℂ to Ω: isomorphism, birationality, stable birationality, retract rationality, equality in K₀(Var), rational equivalence with ℚ-coefficients, and any finite system of identities between correspondences | A | PROVED (standard spreading out; written in full) | 3 |
| 2 | For explicit X over an explicit algebraically closed field, each of the following is a Σ⁰₁ property of the code of X: X_ℂ rational, stably rational, retract rational, unirational; h(X_ℂ) Kimura-finite; X_ℂ admits a ℚ-decomposition of the diagonal (for surfaces with p_g = q = 0, this is BL(X)) | A | PROVED | 4 |
| 3 | For a smooth projective family over an irreducible ℚ̄-variety, the property P (any property in row 2) holds for the very general member ⇔ P holds for the geometric generic fibre ⇔ an explicit Σ⁰₁ sentence. With specialization, it is also ⇔ P holds for every smooth member | A | PROVED (specialization cited: Kontsevich–Tschinkel 2019, Nicaise–Shinder 2019, Fulton Ch. 20) | 5 |
| 4 | "Every smooth complex cubic fourfold is stably rational" ⇔ one Σ⁰₁ sentence. "The very general cubic fourfold is not stably rational" is Π⁰₁. If it is independent of ZFC, it is true. If it is false, it is refutable in PA | A | PROVED | 5 |
| 5 | The same holds for Kimura finiteness of the very general K3 surface of any fixed degree, the very general quintic surface, and so on: each is a Σ⁰₁ sentence, and if it is independent of ZFC it is false | A | PROVED | 4 |
| 6 | The Kimura conjecture (all complex smooth projective varieties) and Bloch's conjecture (all p_g = q = 0 surfaces) are each equivalent to a Π⁰₂ sentence | A | PROVED | 4 |
| 7 | Under ¬R4 (announced), "every smooth cubic fourfold is rational" is a false Σ⁰₁ sentence. So its negation is a true Π⁰₁ sentence, and it has a ZFC proof (the announced proof) | D | CONDITIONAL on arXiv 2508.05105 | 3 |
| 8 | Remark: "every smooth cubic fourfold defined over ℚ̄ is stably rational" is Π⁰₂ and is not known to imply SR4. The stably rational locus is a countable union of closed sets, and such a union can contain every ℚ̄-point | — | OPEN | — |
| 9 | KF ∧ ¬BL is inconsistent | B | KILLED (Kimura 2005; Guletskii–Pedrini 2003) | — |
| 10 | Generic Weil Hodge conjecture is Σ⁰₁ | A | KILLED (already in the programme's package HodgeSandwichAndUniformWitnessReductions) | — |

Status: written proof, not independently audited.

## Open questions
- Does "every ℚ̄-cubic fourfold is stably rational" imply SR4? Equivalently, can the stably rational locus contain all ℚ̄-points of the moduli space without being everything?
- What is the exact arithmetical complexity of the standard conjecture D for a fixed explicit X: Π⁰₂, or lower?
- Is the set of codes of explicit smooth projective threefolds over ℚ̄ that are rational Σ⁰₁-complete? Row 2 gives the upper bound.

## Credits
- Specialization of rationality: Kontsevich–Tschinkel, Invent. Math. 217 (2019).
- Specialization of stable rationality: Nicaise–Shinder, Invent. Math. 217 (2019).
- Specialization of cycles: Fulton, *Intersection Theory*, Ch. 20.
- Decomposition of the diagonal: Bloch–Srinivas, Amer. J. Math. 105 (1983).
- Finite-dimensional motives: Kimura, Math. Ann. 331 (2005).
- Kimura finiteness and Bloch's conjecture: Guletskii–Pedrini (2003).
- Announced irrationality of the very general cubic fourfold: Katzarkov–Kontsevich–Pantev–Yu, arXiv 2508.05105.
- Survey of open cases: Schreieder, arXiv 2510.13679.
- Programme context: D. Ganz, Hexagon 2612.01162 (Grothendieck ring), and the Hodge-barrier packages.
