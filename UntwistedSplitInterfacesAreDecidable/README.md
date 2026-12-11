# Untwisted split interfaces are decidable

Status: informal, not independently audited. Theorem 3.1 is proved modulo Diekert–Elder (arXiv 1701.03297, Thm 14.2). Proposition 5.1 is proved modulo Serre's fixed-point lemma for groups acting on trees (cited by name, not opened). Everything else is elementary.

**Question.** A one-term bilinear interface is a finite family of integral bilinear forms on ℤ^m × ℤ^n, observed one value per equation, with constant vectors allowed. Is there a general theorem that proves decidability on the "no product read-out" side, for every family and not cell by cell?

**Answer.** Yes, for every family that has no readable carrier functional on either side and is untwisted. "No readable functional" turns out to be an exact linear-algebra condition, *splitness*: whatever an instance pins on one unknown vector, the different 2-dimensional views of that vector stay independent. Under splitness every instance reduces to equations with rational constraints in GL_2(ℤ), provided the views carry lattices on which every form is unimodular up to a scalar (*untwisted*). Without that lattice condition the reduction lands in GL_2(ℤ[1/M]), the same group that controls rank-two completion over ℤ[1/p].

**Why it matters outside logic.** Prescribing many integer pairings ⟨u_i, v_j⟩ of lattice vectors under several 2-dimensional "views" (matrix completion with several rank-two statistics, Gram data of planar sublattices, one coordinate of a commutator) is algorithmically tame exactly when the views of each vector cannot be coupled by the data. The coupling is detected by one finite rank computation on the observation spaces. When coupling is possible, universality appears (2-edge path, sum observations). The twisted case ties integral systems to the arithmetic group GL_2(ℤ[1/M]).

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Port number ≤ 2 forces every form to have rank ≤ 2. | proved |
| 2.1 | **Side characterisation.** For families of rank ≤ 2 forms: no realisable column carrier has a readable functional (π_V ≤ 1) ⟺ the family is *V-split*: for every realisable S ⊆ V*, σ^{−1}(S) = ⊕_P (S ∩ P), where σ sums the distinct right observation planes P. Same for rows. So π ≤ 1 ⟺ split on both sides. | proved |
| 2.2 | Splitness is strictly weaker than "all rank-2 forms share their radicals" (a pencil). Split families include fans, trees and cycles of views, direct sums, and rank-one forms inside summands. For diagonal families: split ⟺ the support graph is a matching. | proved |
| 3.1 | **Split on both sides + untwisted ⇒ decidable.** Each instance is a finite disjunction of existential sentences with rational constraints over GL_2(ℤ). | proved modulo Diekert–Elder |
| 3.2 | Recovers rank ≤ 2 forms (RankLaw 1.1), sign-proportional matchings (SupportGraph 3; sign-proportional ⟺ untwisted), finite products. New: every split untwisted family, diagonal or not (fans, view trees, untwisted view cycles). | proved |
| 4.1 | **Twisted split families** reduce to existential sentences with rational constraints over GL_2(ℤ[1/M]), unknowns confined to SL_2(ℤ). The minimal cases are twisted pencils (u_1v_1+u_2v_2, u_1v_1+2u_2v_2) and non-unimodular one-family binary forms (⟨1⟩⊕⟨2⟩). This is the group of the ℤ[1/p] completion cell. | proved (reduction only) |
| 5.1 | Untwistedness is decidable: a lattice class fixed by the holonomy group of the view graph, checked prime by prime on Bruhat–Tits trees. View forests are always untwisted. | proved modulo Serre |
| §6 | One-family systems: same theorem; the open non-unimodular Gram cell of RankLaw §3 is exactly the twisted case. | proved (same proof) |
| 7.1 | **Invariance.** Splitness and untwistedness are invariant under coordinate changes, transposition, scaling, invisible coordinates, pullback along surjections and direct sums, and preserved by subfamilies and by restriction to realisable subspaces. So the decidable class is closed under every linear construction used in the universality proofs. The port number itself is not invariant under pp-definitional expansion. Under computable reductions nothing finer than "universal or not" can be invariant. | proved |
| §8 | Exact escape set: twisted split families; one-sided families with one readable direction (smallest: u·(v_1,v_2), u·(v_3,v_2)). Everything else is either covered here or universal. | assembly |

## The law after this package

Count readable carrier directions of a gate form on the column side and on the row side.
- **Universal:** two readable directions on one side (a single-equation three-port gate: rank ≥ 3; the triangle; the sum observation of OneSidedThreePortGateIsUniversal), or a readable pair with one direction on each side and dual pairing λ* ≠ 0 (the 2×2 dual-basis block: TwoEdgePathIsUniversal; DualPairingCriterionForRankTwoBlocks, same release).
- **Correction (later release):** an earlier version said "at least one readable direction on each side ⇒ universal". That is too strong. The alternating two-edge path has one on each side with λ* = 0; it interprets positive existential (ℤ; +, |) and is open (see AlternatingTwoPathInterpretsDivisibilityArithmetic, IsotropicBlocksAreLocallyTame).
- **Decidable (proved here):** no readable direction on either side, untwisted.
- **Open:** exactly one readable direction, on one side only; twisted split families.

So the port law "π = 3 ⇔ universal" is false (π = 2 can be universal), and the necessity statement that survives is: **no readout ⇒ decidable**, proved for all untwisted one-term families over ℤ.

## Prior art and credits

Diekert–Elder (rational constraints in virtually free groups); Serre (fixed points on trees); the SL_2(ℤ) double-coset reduction of RankLawForIntegralBilinearForms and SupportGraphDichotomyForDiagonalInterfaces; the realisability and reader calculus of PortNumberOfBilinearInterfaces; the transfer-set viewpoint of ProductReadoutLawAndTheDecidableSide (Theorem 3.1 here is an instance of its variant (T2′)–(T3′) with Γ = GL_2(ℤ) acting view by view); the universality of the 2-edge path (TwoEdgePathIsUniversal, same release). No statement of this kind for families of forms was found in the literature; equations with rational constraints in GL_2(ℤ[1/p]) are not known to be decidable.

## Open

1. Twisted split families: existential sentences with rational constraints over GL_2(ℤ[1/M]), unknowns in SL_2(ℤ). Even the twisted pencil is open.
2. One readable direction on one side (u·(v_1, v_2), u·(v_3, v_2) on ℤ² × ℤ³): the readout is a divisibility shadow x | κ − w, with no visible three-variable addition.
3. The same theorem over imaginary quadratic O_K (views over O_K, GL_2(O_K) virtually special). Expected from the Bianchi package, not written.
4. Is the decidable class closed under adjoining every pp-definable one-term relation? This is equivalent to settling 1 and 2.
