# General five-row rank-2 completion reduces to elliptic rank, not to genus-one points

**Summary.** Rank-2 completion of a five-row partial matrix over a field K is the same problem as finding a K-rational line in P⁴ that meets five K-rational planes Λ_j outside prescribed lines Δ_j ⊂ Λ_j (package TransversalLinesAreDecidableInThreeSpaceAndUniversalInHigherDimension, Theorem 1). That package reduced the problem to GO(K): the existence of K-points on genus-one curves. It asked whether the problem is GO-hard.

On the general stratum it is not. When the planes are in general position, the closure C of the solution set is an elliptic normal quintic in Gr(2,5). Projecting from any one of the K-rational planes gives a K-rational line bundle on C whose degree is prime to 5, so C always has a K-point. The only question left is whether the elliptic curve (C, O) has a K-point outside an explicit finite set T. That is decided by finding a torsion point outside T, or else by rank positivity. So on the general stratum, five-row completion is Turing-reducible to rank positivity for elliptic curves. The local-global (Ш) part of the genus-one problem plays no role.

## Results

| # | Statement | Status |
|---|---|---|
| A | K any field, C = Gr(2,V) ∩ P(U) a smooth proper codimension-5 section (dim V = 5), Π = P(T) a K-rational plane meeting every line of C. Then the subbundle S ∩ T of the tautological bundle has degree −d with 1 ≤ d ≤ 4, so C has index 1 and C(K) ≠ ∅. For five general planes, d = 3: projecting from Π gives a K-map C → P¹ of degree 2, because lines in P³ meeting four general lines number 2. | PROVED (unaudited). It also follows from the Shinder–Zhang identification of the HPD-dual section as Jac₂ (see Remark). The proof here is elementary |
| B | Duality. For U ⊂ ∧²V with orthogonal Ω = U^⊥ ⊂ ∧²V*, and both sections C_U ⊂ Gr(2,V) and C′_Ω ⊂ Gr(2,V*) smooth curves, C_U(K) ≠ ∅ ⇔ C′_Ω(K) ≠ ∅. | PROVED (A applied in both directions); KNOWN in substance (Shinder–Zhang 1907.01335 with HPD, Kuznetsov) |
| C | For five-row instances in the general stratum (the closure of the solutions is a smooth proper codimension-5 section of Gr(2,5)), and K a number field: a K-point of C is found by search, and the answer is yes iff E = (C, O) has a torsion point outside T or rank E(K) > 0. So the general stratum is ≤_T RANK₊(K). This is strictly below GO(K) in the sense that no local-global obstruction enters | PROVED (unaudited) |
| D | Over ℂ(t), C is the generic fibre of an elliptic surface with a section. By Shioda–Tate, the general stratum is ≤_T the Picard-number problem, compatible with Top-20 item 17 | PROVED (unaudited) |
| E | Every general configuration of five K-rational planes can be put in coordinate (matrix-completion) shape, so Results C and D cover a Zariski-dense open set of five-row instances | PROVED (cyclic coordinate choice, §6 of the parent package) |
| F | Degenerate five-row strata: genus-one curves of Plücker degree 4 (index possibly 2 or 4), and genus-one curves arising as bases of higher-dimensional solution components | OPEN |
| G | Hardness: is RANK₊(K) many-one or Turing reducible to five-row completion? | OPEN |

## What it combines
- Top-20 item 16 (rank-2 completion ≡ H10(K)) and item 6 (lines) through the parent transversal-line package.
- Alpöge statements 14–15 (effective Mordell) for the genus ≥ 2 pieces, and 31–32 (Lang–Silverman, uniform torsion), which make the torsion step effective and uniform.
- Classical enumerative geometry: σ₁⁴ = 2 on Gr(2,4), σ₁⁶ = 5 on Gr(2,5).

## Honest assessment
Score 4.5. The index-one statement is consistent with, and essentially implied by, the HPD duality of Shinder–Zhang. What is new is the application: the five-row threshold of rank-2 completion, on its general stratum, is governed by elliptic rank and not by Ш. This answers half of open question 1 of the parent package, and only on a dense open set. The question as posed ("genus-one hard or decidable") remains OPEN: rank positivity is not known to be decidable, and the degenerate strata are not classified.

## Open questions
1. Classify the degenerate strata (F). Can a five-row instance produce a pointless genus-one quartic in Gr(2,5)?
2. Hardness (G): realise every elliptic curve with E(K)_tors ⊆ T as a general five-plane configuration. Five K-points on the dual curve are needed, and when E(K) is finite they must come from torsion.
3. Over ℚ, rank positivity is decidable under finiteness of Ш[p^∞] for one prime p. Does any of the 41 Alpöge statements give it?

## Credits
Shinder–Zhang (arXiv 1907.01335) and Kuznetsov (HPD for Grassmannians of lines) for the duality of codimension-5 sections of Gr(2,5). Shioda–Tate. Alpöge's statements as cited.
