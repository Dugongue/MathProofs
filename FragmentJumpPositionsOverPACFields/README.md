# Fragment jump positions over computable PAC fields

Status: written proof, not independently audited.

Question: over a computable field, the Turing degree of the fixed-shape fragment H10_{v,d} (≤ v unknowns, degree ≤ d) is monotone in (v, d). Where can it jump? Only at prime degrees? Only on the one-unknown axis? What about many-one degrees?

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | δ(v,d) = deg H10_{v,d} is monotone and sits between deg Root_{≤d} and deg Root_{≤T(v,d)} | PROVED (from known reductions) |
| 2.1 | An S_n-stem with non-real roots and a new ramified prime adds no element of degree < n over P = Q^tr(√−1) and stays primitive under the other stems | PROVED |
| 3.1 | For any computable n_1 < n_2 < … (prime or composite) and uniformly c.e. A_j, there is a computable PAC field with Root_{≤d} ≡_T ⊕_{n_j ≤ d} A_j: jumps at exactly the prescribed degrees, e.g. at d = 4 | PROVED |
| 3.2 | m-degree version: on the axis the fragments are m-equivalent to disjunctive closures of the coded sets | PROVED (sketch) |
| 4.1(a) | Every detection set is an up-set containing (1,d) iff d ≥ n and contained in {T(v,d) ≥ n} | PROVED |
| 4.1(b) | Jumps off the axis: stems built from complete-intersection points make δ jump at (2,2) with no jump at (1,2), (1,3); in general at (v,e) before (1,e^v) | PROVED (uses classical S_n monodromy) |
| 4.2 | Exact family of realisable detection sets (gap between about d^v and T(v,d)) | OPEN |

## Known versus new

Known: Root_{≤d} ≡_m H10_{1,d} and H10_{v,d} ≤_tt Root_{≤T(v,d)} (effective Bezout; see the companion package BoundedGaloisDataGovernFixedShapeHilbertTenth); Pop: Q^tr is PAC; Hilbert irreducibility; full symmetric monodromy for points of a generic complete intersection (Harris 1979).

New here, as far as a web search found: realisation of arbitrary jump positions, including composite degrees, over computable PAC fields; jumps off the one-unknown axis; the m-degree description.

## Weakest step

The upper bound in Theorem 3.1. It needs the ramification bookkeeping: the new prime of each stem ramifies in every non-trivial Galois subfield of its splitting field, so only finitely many stems can interact with a given polynomial. This is standard but written only in outline. The case n = 4 (the extra normal subgroup V_4) is checked by hand.

## Open questions

1. Which up-sets of the (v, d) plane are detection sets of a single stem? Equivalently: what is the largest permutation degree that a shape-(v, d) system can see?
2. Is there a computable PAC field whose fragment diagram is not of the form ⊕_{(v,d) ∈ S_j} A_j?
3. Same questions over pseudo-finite fields with all fragments decidable (see the companion package PseudoFiniteAndOmegaFreeFieldsWithoutArithmetic).

## Credits

F. Pop (Q^tr), J. Harris (Galois groups of enumerative problems), M. Fried and M. Jarden (Field Arithmetic). The fixed-shape reductions are from the companion package cited above.
