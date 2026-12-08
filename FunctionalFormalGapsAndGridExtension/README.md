# FunctionalFormalGapsAndGridExtension

Status: **written proof, not independently audited.**

When does a small arithmetic circuit that agrees with a multilinear polynomial f on the Boolean cube give a small *formal* circuit for f? This package tests the candidate rescues: low formal degree, homogeneity, multilinearity, and larger evaluation grids. It uses the formal VP ≠ VNP bound for the Hamiltonian cycle polynomial, claimed in the AI-written preprint hexagon:2611.00954v1 and unchecked by humans, only as a marked hypothesis.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | An explicit monotone 2-CNF φ_n has polynomial functional circuits over every field, but its multilinearisation is not in VP over any field | CONDITIONAL (preprint HC bound) + KNOWN (Hrubeš 2015) |
| 2.1–2.2 | Walk polynomial: the y-degree-m part of ML((X·diag(y))^m)_{11} is HC_m·y_1⋯y_m; hence L(HC_m) ≤ O(m^2) L(F_m) over every field | PROVED |
| 2.3 | F_m has a homogeneous ABP of size O(m^3) and formal degree exactly deg F_m agreeing with it on the cube, yet needs superpolynomial formal circuits. So degree and homogeneity bounds do not rescue the cube | CONDITIONAL (preprint HC bound) |
| 3.1 | Individual degree ≤ 1 plus agreement on the cube implies formal equality | KNOWN (FKS 2016, Obs. 1.5) |
| 3.2–3.3 | Over F_2, semantically multilinear circuits are exactly {∧,⊕}-circuits whose ∧-gates join functions on disjoint essential-variable sets; parity of directed Hamiltonian cycles needs superpolynomial size there | PROVED (3.3); CONDITIONAL (3.2) |
| 3-cal | That Boolean model is weak: det mod 2 (in P) already needs n^{Ω(log n)} multilinear formulas | KNOWN (Raz) |
| 4 | Over F_2, p-projections preserve the cube, so all p-projection-VNP-complete multilinear families have polynomially equivalent functional complexity | PROVED |
| 5.1 | Permanent mod odd p: a cube-functional circuit for perm_{m'} gives an F_p^n-functional circuit for perm_m, m' = m + m^2 p(p−1)/2 | PROVED |
| 5.2 | Exact failing step to formal: reduction mod x^p − x (individual degree < p). No 0/1 gadget reaches F_{p^k}, because perm of a 0/1 matrix lies in F_p | PROVED; step (d) CONDITIONAL |

## Known versus new

Hrubeš (ECCC TR15-067) already proved that multilinearisation is hard assuming VP ≠ VNP. Combining that with the preprint is immediate. Raz's and Forbes–Kumar–Saptharishi's results are cited. The degree-exact homogeneous gap (Theorem 2.3), the Boolean characterisation (Lemma 3.3) and the permanent grid extension (Theorem 5.1) are not found in the literature as stated. Each is elementary.

## Weakest step

Corollary 1.1 relies on the exact reduction types in Hrubeš's Theorem 1. Theorem 2.3 is a self-contained substitute. Every conditional item rests on the unchecked preprint.

## Open questions

- Is there a cheap reduction mod (x^p − x) for the permanent circuits produced in Theorem 5.1? By the companion package this is equivalent to Mod_pP ⊄ P/poly, given the preprint.
- A 0/1 gadget extension for HC over odd p (vertices cannot take loops).
- Unconditional superpolynomial lower bounds for semantically multilinear circuits (open even arithmetically).

## Credits

P. Hrubeš (hardness of multilinearisation, 2015); M. A. Forbes, M. Kumar, R. Saptharishi (functional lower bounds, 2016); R. Raz (multilinear formulas, 2004/2009); N. Alon, M. Kumar, B. L. Volk (syntactically multilinear circuits); I. Koutis, R. Williams (multilinear monomial detection); L. G. Valiant (permanent gadgets, parity completeness); V. Strassen (homogenisation). The conditional formal bound is from the preprint hexagon:2611.00954v1.
