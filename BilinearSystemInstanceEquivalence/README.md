# Equivalence of bilinear-system instances is tensor isomorphism

Status: written proof, not independently audited.

A system of bilinear equations Σ a_{ij} B(u_i, v_j) = c_q in the input language of Manin's Conjecture 7.2 (fixed bilinear map B: Z^m × Z^n → Z^p) can be changed by invertible substitutions of the unknowns and invertible row operations. This package determines the complexity of deciding whether two such instances are equivalent, over fields, over Q and over Z, and contrasts it with semantic equality of solution sets.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Over every field K, for every fixed p, instance equivalence of B-systems is equivalent to 3-tensor isomorphism over K under polynomial-time many-one reductions (TI-complete in the Grochow–Qiao sense; uniform in q over F_q). | PROVED |
| 2 | The key step: 3-TI with up to p pinned vectors in the third mode reduces to 3-TI, via rank-separated identity blocks (two per pin, one for their sum) and absorption of the common scalar into the kernel of the action. | PROVED |
| 3 | If the right-hand sides have full rank, or over a fixed F_q if the number of rows is O(√log n), equivalence is in polynomial time (module isomorphism). | PROVED from KNOWN module-isomorphism algorithms |
| 4 | Over Z, instance equivalence is decidable (Grunewald–Segal); over Q it is equivalent to 3-TI over Q. | KNOWN (application); equivalence over Q PROVED |
| 5 | Semantic equality of solution sets: coNP-complete in a box [−N, N] with N ≥ N_B, and Π⁰₁-complete over Z without a box. | PROVED (uses feasible Manin 7.2 and Σ⁰₁-completeness of Manin's problem) |
| 6 | The lex-leader canonical form of instances is NP-complete, while equivalence over F_q is in NP ∩ coAM. | PROVED (companion package) |

## Known versus new

- KNOWN: 3-TI and its completeness class (Grochow–Qiao, arXiv:1907.00309); module isomorphism in polynomial time (Chistov–Ivanyos–Karpinski; Brooksbank–Luks); decidability of arithmetic-group orbit problems (Grunewald–Segal).
- Not found in the literature: the reduction of tensor isomorphism with pinned mode vectors to plain 3-TI by the gadget of item 2, and the classification of bilinear-system instance equivalence.

## Weakest step

The normalisation bookkeeping before the gadget (pins to a coordinate subspace, independence of the free slices and of the pins modulo the free span, stripping of radicals); each step is elementary but they must be done in the stated order. Item 4 relies on the Grunewald–Segal hypotheses, not re-read here.

## Open questions

- Input p: the gadget block sizes grow like 2^{2p}; is pinned 3-TI with a growing number of pins still polynomial-time reducible to 3-TI?
- Complexity (not just decidability) of instance equivalence over Z, for bounded-height substitutions.
- Semantic isomorphism (box solution sets equal up to a signed permutation of the unknowns): it lies in Σ₂ᵖ and is coNP-hard (same reduction as item 5); its exact class is open, and the Agrawal–Thierauf barrier for Boolean formula isomorphism suggests it is not Σ₂ᵖ-complete.

## Credits

F. Manin (Conjecture 7.2 and its input language); J. A. Grochow and Y. Qiao; A. Chistov, G. Ivanyos and M. Karpinski; P. A. Brooksbank and E. M. Luks; F. Grunewald and D. Segal.

See [Proof.md](Proof.md).
