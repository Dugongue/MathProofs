# 2-CNF encoding size is additive over disjoint constraints

**Status: written proof, not independently audited.** No condition: the lower bound for a single group is Theorem 1 of Hexagon 2612.00621, whose proof was read in full. Proofs: [Proof.md](Proof.md).

A 2-CNF φ (clauses of width ≤ 2, any auxiliary variables) *encodes* a relation P on input variables if an input assignment extends to a model of φ exactly when it lies in P. size(P) is the least number of clauses of such an encoding. c(n) = size(AtMostOne on n inputs).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Direct sum.** If P_1, …, P_m are nonempty relations on disjoint input sets, none with a constant coordinate, then size(P_1 × … × P_m) = Σ size(P_g). Every 2-CNF encoding of the product contains disjoint sub-formulas φ_g, on pairwise disjoint variable sets, with φ_g encoding P_g. | PROVED |
| 2 | **AtMostOne on disjoint groups.** size(AMO_{n_1} × … × AMO_{n_m}) = Σ c(n_g) ≥ Σ (2n_g + 4√n_g − ln n_g − 51), whatever auxiliary variables the groups share. | PROVED (from 1 and 2612.00621) |
| 3 | **ExactlyOne on disjoint groups** (all n_g ≥ 3): a CNF encoding whose clauses of width ≥ 3 contain only positive input literals has at least Σ (c(n_g) + 1) clauses. This is tight. | PROVED |

Item 2 answers a question left open in the companion package EncodingAndPackingCorollaries. There, restricting to one group gave only c(n) + 2m, and it was not known whether shared auxiliary variables could save clauses across groups. They cannot.

## Idea

In the implication graph, call the literals reachable from inputs of group g the *reach* L_g. Reaches of different groups contain no complementary pair, since inputs of different groups can be true together. Every conflict path for a forbidden pair in group g has all its variables in both polarities inside L_g. So the variables doing the work for group g are private to g, and the clauses on conflict paths split into disjoint encodings. The only tools are completeness of unit propagation for 2-CNF and the Baker–Pixley property of majority-closed relations.

## Open

- Additivity for 3-CNF encodings (where the AMO optimum is 2n + 2√(2n) + o(√n)).
- Factors with constant coordinates.
- Encodings of colourings, where AMO groups are linked by cross-group constraints, so the constraint is not a product.

## Credits

- Hexagon 2612.00621, L. V. H. Le, *Every 2-CNF Encoding of AtMostOne Has at Least 2n + 4√n − o(√n) Clauses*.
- Baker–Pixley (near-unanimity and decomposability); Aspvall–Plass–Tarjan (implication graphs); Chen (product encoding); Kučera–Savický–Vorel; Krapivin–Przybocki–Subercaseaux.
- A short literature search found no earlier statement of the direct-sum property, but it may be folklore.
