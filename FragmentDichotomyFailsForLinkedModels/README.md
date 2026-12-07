# The fragment dichotomy fails for rings with a linked model of Z; surviving form and obstruction over Z

**Status: written proof; internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed (see the Audit section of README.md).** Informal mathematics.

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

## Audit (2026-12-07)

Internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.

| # | Verdict | Literature |
|---|---|---|
| 1.1 | VERIFIED | NOT-FOUND-IN-LITERATURE (routine) |
| Denef input | VERIFIED-MODULO [Miller–Shlapentokh arXiv 1706.03302, Thm 4.3, read: Z single-fold Diophantine in D[x] with the constant x, any characteristic-0 domain D]; Denef 1978 itself not obtained (abstract only) | KNOWN |
| 1.2 | VERIFIED (justification for linear systems added: faithful flatness of K_Y[T] over Q[T]) | NOT-FOUND-IN-LITERATURE |
| 2.1 | VERIFIED-MODULO [Sun's 11-unknown theorem; audited by another part of this audit] | KNOWN ingredients |
| 2.2, 3.1 | VERIFIED | CLASSICAL |
| 3.2 | VERIFIED-MODULO-UNREAD [Baker–Coates, Poulakis–Voskresenskaya]; conditional on effective Mordell | FOLKLORE-LIKELY |
| §3 list "decidable: degree ≤ 2 in any number of unknowns" | **FALSE for systems** (every system is equivalent to a quadratic system, so H10_{v,2}(Z) is 1-complete for large v); true for single equations. Corrected | — |

Stress test of 1.2: the counterexample ring K_Y[T] is not finitely generated; the infinitely generated constant field carries the root data. Its constant field K_Y is real multiquadratic, not PAC; only Kummer theory over Q is used. The surviving conjecture FD_fg is untouched by the audit.

## Credits

J. Denef (polynomial rings over characteristic-0 domains); R. Friedberg and A. Muchnik; J. Myhill; Z.-W. Sun; Y. Matiyasevich, M. Davis, H. Putnam and J. Robinson (DPRM); A. Baker, J. Coates, D. Poulakis and E. Voskresenskaya (effective integral points); N. Elkies (abc implies Mordell); C. L. Siegel, F. Grunewald and D. Segal (quadratic equations); B. Birch (forms in many variables); J. M. Rojas (height bounds and decidability).
