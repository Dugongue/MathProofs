# Generic Schanuel property and countable fibres

**Status: PARTIAL. Schanuel's Conjecture remains open.** Proved here: Schanuel's inequality (indeed full transcendence degree 2n) at very general points of C^n and R^n; the sharp Ax-type bound n − r + d at very general points of any irreducible analytic family; an exact fibre theorem (adjoining a cocountable choice of one more coordinate lowers the Schanuel defect by exactly one); and a barrier showing that no genericity statement of this kind can establish Schanuel's Conjecture at any prescribed point. No new transcendence statement about any specific number is claimed. The results are known in substance (Ax 1971 and the standard measure/category argument); this package gives complete proofs, the fibre form and the barrier.

Schanuel defect: δ(z) = n − trdeg_Q Q(z, e^z). SC says δ(z) ≤ 0 whenever z_1..z_n are Q-linearly independent.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1 | Σ c_m(z) e^{m·z} with polynomial coefficients, distinct m, not all c_m = 0, is not identically zero on R^n (elementary, no Ax) | PROVED |
| Theorem A | For countable K: {z : trdeg_K K(z,e^z) < 2n} is a countable union of analytic hypersurfaces; null and meagre in C^n and in R^n; Hausdorff dimension 2n − 2 for K = Q; dense, contains Q̄^n. Off it, SC (and real SC) holds with defect −n | PROVED |
| Theorem B | A irreducible analytic of dim d, r = dim of rational linear relations constant on A: very general a ∈ A has trdeg_K K(a, e^a) ≥ n − r + d; sharp (lines with algebraic direction) | PROVED (from Ax 1971) |
| Theorem C | Fibre theorem: for any z' ∈ C^{n−1}, δ(z', w) = δ(z') − 1 for all but countably many w | PROVED |
| Cor. C2 | Unconditional, n = 2: every vertical and horizontal fibre of the SC-exceptional set E_2 ⊂ C^2 is countable | PROVED |
| Cor. C4 | SC holds at (1, iπ, w) for cocountably many w, with td = trdeg Q(e, π) + 2 exactly: the e, π question is transported, not decided | PROVED |
| Theorem D | Genericity barrier: every point of a prescribed countable set lies in the exceptional set relative to a suitable countable field; "outside N_n(Q)" is strictly stronger than SC at the point | PROVED (NO-GO for genericity methods) |
| Measurability | E_n is Borel, null, meagre, dim_H E_n ≤ 2n − 2 | PROVED |

## Transcendence test

e + π, eπ, e^e, π^e, log 2 · log 3 are values at named points; Theorem D shows they lie in the exceptional set of every theorem here relative to a suitable countable field, and Corollary C4 shows the e, π question passes through the fibre theorem with its uncertainty intact. Consistent with Lindemann–Weierstrass, Gelfond–Schneider, Baker and Nesterenko; implies none of the open cases.

## Open questions

1. Is dim_H E_n < 2n − 2 provable unconditionally (SC predicts E_n = ∅)? For n = 2, every fibre of E_2 in either coordinate direction is countable; this alone does not lower the Hausdorff dimension bound 2.
2. An arithmetic analogue of Theorem C over Z: for fixed z', is δ(z', log n) = δ(z') − 1 for a density-one set of integers n? The density-one theorem for (log n, n^β) (arXiv 2612.00773) is the first case of this type and uses Baker–Waldschmidt–Diaz input.
3. Uniformity: in Theorem B, is the exceptional set contained in a countable union of *algebraic* (rather than analytic) subsets when A is algebraic? (Expected from uniform Ax–Schanuel; not proved here.)

## Credits

- J. Ax, On Schanuel's conjectures, Ann. of Math. 93 (1971) 252–268 — functional Schanuel (used in Theorem B).
- Hermite–Lindemann and Lindemann–Weierstrass theorems (used in Corollaries C2, C3).
- M. Bays, J. Kirby, A. Wilkie, A Schanuel property for exponentially transcendental powers, Bull. London Math. Soc. 42 (2010) — a deeper genericity-type Schanuel result in the same spirit.
- B. Zilber, pseudo-exponentiation, and J. Kirby's work on generic exponential fields — Schanuel holds "generically" in the model-theoretic sense.
- H. Zhang, Algebraic independence of log n and n^β for almost all integers n, arXiv 2612.00773 — arithmetic counterpart cited for contrast.
