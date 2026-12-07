# The fragment dichotomy fails for rings with a linked model of Z; surviving form and obstruction over Z

**Status: written proof, not independently audited.** Informal mathematics.

The *fragment dichotomy* says that each fixed-shape fragment of Hilbert's tenth problem (bounded unknowns and degree) is either decidable or 1-complete. Earlier packages conjectured it over Z and over finitely generated rings, and suggested that an arithmetic source (a linked Diophantine model of Z) is what any proof would use. This package refutes the version for arbitrary rings with a linked model of Z, isolates the strongest surviving form, and pins down the obstruction over Z. Full proofs are in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | For any field K of characteristic 0, the one-unknown, degree-d fragment of H10(K[T]) (constant T) is tt-equivalent to Root_{≤d}(K). | PROVED |
| 1.2 | K_Y[T] with K_Y = Q(√p : p ∈ Y), Y c.e. of intermediate degree: a computable ring with 1-complete H10 and a linked Diophantine model of Z (Denef 1978), whose fragment of 1 unknown and degree 2 has the intermediate degree of Y. "Linked model ⇒ dichotomy" is false. | PROVED (given Denef's theorem) |
| 1.x | Surviving form: dichotomy for finitely generated rings and fields (Conjecture FD_fg). Its half θ_1 = θ_T holds for every ring. | CONJECTURE / PROVED part |
| 2.1 | Over Z, template parameter sets at the 11-unknown universal shape realise every c.e. degree, so the dichotomy is about maximal templates only. | PROVED (from DPRM and Sun) |
| 2.2 | No closure property (∧, ∨, padding, cylinder) forces the dichotomy: the positive Boolean closure of an intermediate set has all of them. | PROVED |
| 3.1 | Any reduction from a creative set makes a fragment 1-complete. Evidence of intermediacy would have to be an algorithm relative to a provably incomplete oracle, i.e. a natural solution of Post's problem. | PROVED (Myhill) |
| 3.2 | Assuming effective Mordell, H10(Z) in two unknowns is decidable. So an undecidable two-unknown fragment, complete or intermediate, would refute effective Mordell. | CONDITIONAL (expected folklore; not found stated) |

## What is known and what is new

Known: Denef's undecidability of H10(D[T]) for characteristic-0 domains D, via integers Diophantine in D[T]; Friedberg–Muchnik; Myhill's theorem; Sun's 11-unknown universal equation; effective integral points on curves of genus 0 and 1 (Baker; Baker–Coates; Poulakis–Voskresenskaya); Elkies' abc ⇒ Mordell.

New as far as our search shows: the counterexample to the dichotomy in the presence of a linked model of Z; the identification of finitely generated rings as the surviving scope; the template and closure no-go statements as formulated here.

## Open questions

1. Conjecture FD_fg, already for Z: is every fragment of H10(Z) decidable or 1-complete?
2. Single cubic equations: any reduction of their decidability to a standard conjecture, as effective Mordell does for two unknowns.
3. Finitely generated rings of positive characteristic (F_q[T]): is the dichotomy plausible there?

## Credits

J. Denef (polynomial rings over characteristic-0 domains); R. Friedberg and A. Muchnik; J. Myhill; Z.-W. Sun; Y. Matiyasevich, M. Davis, H. Putnam and J. Robinson (DPRM); A. Baker, J. Coates, D. Poulakis and E. Voskresenskaya (effective integral points); N. Elkies (abc implies Mordell); C. L. Siegel, F. Grunewald and D. Segal (quadratic equations); B. Birch (forms in many variables); J. M. Rojas (height bounds and decidability).
