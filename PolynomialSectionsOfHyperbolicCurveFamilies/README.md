# Polynomial sections of hyperbolic curve families

Status: **written proof, not independently audited.** The main result is conditional on cited effective theorems (effective Mordell over function fields of characteristic 0, effective Riemann existence), which are not reproved here.

Question: given a polynomial system over Q̄[z] whose generic fibre (over Q̄(z)) is a curve of hyperbolic type, can one decide whether it has a solution in Q̄[z]? This was the last undecided piece of Hilbert's tenth problem over the ring O(C) of entire functions in generic fibre dimension ≤ 1. Proofs are in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | For every hyperbolic horizontal surface component, polynomial solutions have computably bounded degree. Non-isotrivial case: effective Mordell on a genus ≥ 2 étale cover (finitely many base covers, by Chevalley–Weil type pull-back). Isotrivial case: Riemann–Hurwitz bounds non-constant maps; constant points have bounded height (infinitely many may exist). | proved, modulo cited effective inputs |
| Cor 2 | Q̄[z]- (equivalently C[z]-) solvability through hyperbolic and 0-dimensional components is decidable. | proved, same inputs |
| Thm 3 | **H10 over O(C) with coefficients in Q̄[z] is decidable for systems whose generic fibre has dimension ≤ 1.** | proved, same inputs plus the companion packages EntireSolutionsOfTranscendenceDegreeOne and PellEquationsOverEntireFunctions (which cite the big Picard theorem for families) |
| §4 | For Q̄[z] itself the twisted-torus (Pell-type) components reduce to Skolem-type problems on exponential polynomials; not settled. | open |

Consequence: any proof that H10 over entire functions is undecidable must use systems whose generic fibre has dimension at least 2.

## Open questions

1. Q̄[z]-points on twisted-torus components: norm-one S-units with jet conditions at finitely many points. Decidable? (Skolem-type.)
2. Fibre dimension 2 over O(C): which surface types carry transcendental entire sections, and can they encode Z?
3. A version of Theorem 3 with C[z]-coefficients (transcendental constants) — the argument is uniform but the effective inputs must be run over finitely generated fields.

## Credits

Effective Mordell over function fields: Parshin (1968), Arakelov (1971), Szpiro (1981), Vojta (1991), Kim (1997). Big Picard theorem for families: Imayoshi (1983), Noguchi (1985). Denef (1978) for polynomial rings; Pheidas–Vidaux (arXiv:1711.09412), Garcia-Fritz–Pasten (arXiv:2004.00612, arXiv:2308.05714), Pasten (arXiv:2406.12791) for entire functions. Light literature search: Hilbert's tenth problem for C(z) and for O(C) are recorded as open; no statement of Theorem 3 was found.
