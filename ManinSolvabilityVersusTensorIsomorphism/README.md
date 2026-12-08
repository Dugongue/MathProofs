# Solvability of Manin bilinear systems versus tensor isomorphism: the exact reduction map

Status: written proof, not independently audited.

Box-solvability of bilinear systems in the language of Manin's Conjecture 7.2 is NP-complete for every fixed nonzero bilinear map B (feasible Manin 7.2). Tensor isomorphism over a finite field is in NP ∩ coAM. This package records exactly which reductions between the two families can exist, and why.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | If box-solvability of B-systems (box N ≥ N_B) Turing-reduces to TI over F_q, then PH = Σ₂ᵖ; under bounded-error randomized many-one reductions, coNP ⊆ AM and PH = Σ₂ᵖ = AM. | PROVED from KNOWN facts (Grochow–Qiao; Schöning; Boppana–Håstad–Zachos) |
| 2 | TI over F_q many-one reduces to box-solvability. | trivial |
| 3 | Box-solvability is Karp-equivalent to bounded-height integral TI. | CONDITIONAL on the companion claim that bounded-height integral TI is NP-complete |
| 4 | No computable reduction from unbounded Manin solvability to TI over Z, C or F_q; the converse reductions exist. | PROVED |
| 5 | Torsorial bilinear families (solution sets are cosets of a samplable finite group of known order) have solvability in NP ∩ coAM; TI over F_q is torsorial, the feasible Manin systems are not (one free orbit per satisfying assignment). | PROVED (standard protocol) |
| 6 | The exact-orbit-count template of feasible Manin 7.2 gives a reduction from tensor orbit-closure intersection to TI. | KILLED: TOCI lives over algebraically closed fields with infinite orbits, and over F_q orbit closures are orbits. TOCI ⊆ TI remains OPEN. |

## Known versus new

- KNOWN: TI over F_q ∈ NP ∩ coAM (Grochow–Qiao, arXiv:1907.00309, Remark 3.4); lowness of NP ∩ coAM (Schöning); coNP ⊆ AM collapses PH (Boppana–Håstad–Zachos).
- The theorems here are compositions of these facts with feasible Manin 7.2; the torsorial/non-torsorial reading and the map of which arrows exist are not found in the literature as such.

## Weakest step

None internal. Item 3 depends on a companion package that has not been independently audited.

## Open questions

- TOCI ⊆ TI.
- Is there a natural intermediate family of bilinear systems (solution sets unions of polynomially many torsors) whose solvability is TI-complete rather than NP-complete?

## Credits

J. A. Grochow and Y. Qiao; U. Schöning; R. Boppana, J. Håstad and S. Zachos; S. Goldwasser and M. Sipser; F. Grunewald and D. Segal; V. Lysikov and M. Walter; F. Manin.

See [Proof.md](Proof.md).
