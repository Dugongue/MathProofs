# The independent-set count identity for CFI product systems over Z_m

Status: written proof, not independently audited. The central count identity is due to a recent external (AI-generated, unaudited) work; it is **reproved here independently and unconditionally**, and the logical corollaries rest on refereed results, not on unaudited claims.

The Cai–Fürer–Immerman construction over the ring Z_m encodes a linear system whose solvability is governed by one global twist Σc − Σb. From a base graph B with right-hand sides (b, c) one builds a graph M whose independent sets are the partial solutions of the system. The exact identity is

  #IS(M) = Σ_{S ⊊ V} m^{d(S)} + [ Σc − Σb = 0 ] · m^{β(B)},

with d(S) independent of (b, c) and β(B) = |E| − |V| + 1.

## Results

| # | Statement | Status |
|---|---|---|
| ★ | The count identity above, over every Z_m | REPROVED here (incidence/boundary-map argument, §2), unconditional |
| A | Solvability of the CFI/product system equals a single residue of #IS(M) mod p (any p ∤ m), minus an RHS-independent constant; for odd m the two cases differ in parity | PROVED (elementary) |
| B | For the Z_{2^q} subfamily, the counting query "#IS(M) ≡ C_0 (mod p)" is not definable in uniform rank logic IFP+R, nor in FPR/FPS | PROVED, from ★ + refereed CFI / Grädel–Pakusa / Lichter |
| C | Symmetric threshold circuits and symmetric LP/SDP lifts deciding that counting query have size 2^{Ω(N)} | PROVED, from ★ + refereed symmetric-circuit lower bounds |

B and C transfer, to our Mod_mL box-CSP family, results of the external work; they rest on the reproved identity and on refereed logic/complexity inputs, **not** on any unaudited step.

## Why it crosses our project

In `FiniteHSpaceExtensionPrimeSpectra` the box-CSP feasibility predicate is coMod_mL-complete and its rank-logic definability is governed by the available prime characteristics. The CFI systems over Z_m are exactly the hard instances of that predicate, and their solvability predicate SOLV_m is a uniform slice of our Mod_mL box-CSP solvability. The identity turns SOLV_m into a counting query #IS(M) mod p, giving a counting witness of non-definability and a new symmetric-circuit lower bound for counting independent sets in our gadgets.

## Known vs new

The construction, the identity and the logic corollaries originate in the external work. New or independent here: the incidence/boundary-map proof of the identity valid over every Z_m (making the no-parity-subtlety-for-proper-S phenomenon transparent), the explicit local-to-global solvability detector (Corollary A), and the transfer of non-definability and the symmetric-circuit bound to our Mod_mL box-CSP / product-system family with every ingredient either reproved or cited to the refereed literature.

## Weakest step

The continuity of first-order interpretations for counting-logic equivalence (Corollary C), used in the standard form "C^{o(N)}-equivalent inputs give C^{o(N)}-equivalent encodings"; routine (Hella; Otto), cited not re-derived. The refereed inputs (CFI, Grädel–Pakusa, Lichter, Anderson–Dawar) are used verbatim.

## Open questions

1. Definability of the parity query over Z_{2^q} (open; not unless ⊕P ⊆ P).
2. A Tutte-polynomial closed form for the RHS-independent constant C_0(B, m).
3. Whether the counting detector extends from linear CFI gadgets to the bilinear product systems H_n.
4. The infinite-base shadow: the twist still governs solvability where no single modular functional can (links to the Σ¹₁ line of the analytic-hierarchy work).

## Credits

Cai–Fürer–Immerman; Atserias–Maneva; Dawar–Holm; Grädel–Pakusa (rank logic); Lichter (separating rank logic from P); Anderson–Dawar and Dawar–Wang (symmetric circuits and LP/SDP lifts). The identity and its logic corollaries are due to a recent external AI-generated, unaudited work, reproved and crossed here. Repository: `FiniteHSpaceExtensionPrimeSpectra`, `FreeThreeProductSystemsDecidable`, `TwoProductSystemsAreInNP`, `LogicalFormOfDecidabilityQuestions`.

Proof: [Proof.md](Proof.md)
