# Encoding and packing corollaries of three recent Hexagon works

**Status: written proof, not independently audited.** Section 2 is CONDITIONAL on the subexponential set-cover theorem of Koana–Kumabe–Nederlof, used through Hexagon 2612.00667. Proofs: [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For n ≥ 3, every CNF encoding of ExactlyOne(x_1, …, x_n) whose clauses of width ≥ 3 contain only positive input literals has exactly one such clause, x_1 ∨ … ∨ x_n, and at least c(n) + 1 ≥ 2n + 4√n − ln n − 50 clauses. Here c(n) is the optimal 2-CNF AtMostOne size. The optimum in this class is c(n) + 1 = 2n + 4√n + o(√n). | PROVED (uses 2612.00621, proof read) |
| 1′ | For 2 ≤ k < n, AtMost-k has no 2-CNF encoding at all. | PROVED (routine) |
| 2 | Full rainbow matching with p colours in time 2^{o(p)}·poly, independent of the number of edges. Hence transversals of n × n arrays in time 2^{o(n)}. | CONDITIONAL (KKN set cover) |
| 3 | Generalized Sudoku and partial Latin square completion, with lists, in time 2^{o(m)}·poly, where m is the number of empty cells. | CONDITIONAL (KKN set cover) |
| 4 | List edge colouring of hypergraphs of fixed rank r in time 2^{o(m)}, where m is the number of edges. | CONDITIONAL (KKN set cover) |
| 5 | Indel distance constant 2 − 2γ < 0.3998; Levenshtein constant at most 2(1 − γ) < 0.3998. | PROVED (routine, from 2612.00653) |

## Notes

- Item 1 uses only majority closure of 2-CNF models. The two majority tricks are: the majority of three single-input models gives the all-false input, and the majority of a bad model with two good ones isolates two true inputs. The width hypothesis matters: with 3-clauses AtMostOne drops to 2n + 2√(2n) + O(n^{1/3}) (Krapivin–Przybocki–Subercaseaux).
- Items 2–4 are direct applications of the disjoint-representatives reduction in §2 of 2612.00667. They are listed because the parameter that becomes subexponential (colours, empty cells, hyperedges) differs from the graph case treated there.

## Open

- Additivity: does a 2-CNF encoding of AtMostOne on several disjoint groups, with shared auxiliary variables, need the sum of the individual bounds? A positive answer would give sharp lower bounds for one-hot encodings of colouring problems. Restriction arguments only give c(n) + 2m.

## Credits

- Hexagon 2612.00621, Linh V. H. Le, *Every 2-CNF Encoding of AtMostOne Has at Least 2n + 4√n − o(√n) Clauses*.
- Hexagon 2612.00667, Or Zamir, *Subexponential-Time Algorithms for Edge Coloring and Total Coloring*.
- Hexagon 2612.00653, *Certified lower bounds above 0.8 for the Chvátal–Sankoff constant via a symmetric dynamic-programming automaton*.
- Koana–Kumabe–Nederlof (arXiv:2612.05927); Kučera–Savický–Vorel (TCS 2019); Chen (ModRef 2010).
