# QS(4) core (Γ) is unconditionally decidable when Jac(E_0) has analytic rank 0 or 1

**Status: written proof, not independently audited.** Informal mathematics. Full proofs in [Proof.md](Proof.md).

The parent package [QuadraticSystemsInFourUnknownsThreeHardCores](../QuadraticSystemsInFourUnknownsThreeHardCores/) (3fac23e) makes core **(Γ)** — rational points on a smooth genus-one quartic E_0 ⊂ P^3 in prescribed residue classes mod D — decidable only **conditional on Sha(Jac E_0/Q)[2^∞] finite**. This package removes the hypothesis on an explicit subfamily.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Analytic rank 0 is a decidable test: L(J,1)/Ω_J ∈ Q is computable (modular symbols); nonvanishing certifies rank 0 | PROVED (cites modularity, Manin) |
| 2 | Analytic rank 1 is certifiable with a non-torsion witness: sign −1 plus a non-torsion Heegner point y_K (decidable torsion test) certifies ord L = 1 via Gross–Zagier | PROVED (cites Gross–Zagier) |
| 3 | Analytic rank ≤ 1 ⟹ Sha(J/Q) finite (Kolyvagin; Rubin for CM rank 0) and Mordell–Weil generators effectively computable (Heegner point + effective Kolyvagin index bound + saturation) | PROVED (cites Kolyvagin) |
| 4 | Hence the parent package's Sha[2^∞]-finite hypothesis is a **theorem** for these J; E_0(Q)≠∅ is decided by terminating descent, and the congruence filter of qs4-gamma-filter-20261207 finishes (Γ) | PROVED |
| 5 | **Main theorem.** If Jac(E_0) has certifiable analytic rank 0 or 1, then (Γ) is decidable **unconditionally** (modulo the cited theorems: modularity, Gross–Zagier, Kolyvagin — no conjecture assumed) | PROVED |
| — | CM curves and small-conductor curves are subsumed (CM rank 0 via Rubin); analytic rank ≥ 2 is not covered | SCOPE |

## Open questions

1. Analytic rank ≥ 2: Sha-finiteness is open; the method is silent.
2. An a priori bound on the Heegner-field search in the rank-1 certificate (beyond cited nonvanishing).
3. Making the Kolyvagin index bound in the Mordell–Weil computation small in practice.

## Related packages

- `qs4-gamma-filter-20261207`: the unconditional congruence filter used in step 4.
- `qs4-gamma-two-selmer-20261207`: a different unconditional subfamily (2-Selmer rank 0), via a 2-descent that needs no Sha input at all.

## Literature

We searched (2026-12-07) for analytic-rank / Heegner-point decidability of genus-one quartics with residue conditions. Modularity, Gross–Zagier, Kolyvagin, Rubin, modular-symbol L-values and Swanson's point-existence ≡ Mordell–Weil equivalence are cited. We found no statement that the QS(4) core (Γ) is unconditionally decidable on the analytic-rank-≤1 family; the novelty is this assembly applied to (Γ).

## Credits

The parent package (Dugongue/MathProofs, 3fac23e); A. Wiles, R. Taylor, C. Breuil, B. Conrad, F. Diamond (modularity); B. Gross and D. Zagier (Heegner points and L′); V. Kolyvagin (Euler systems, finiteness of Sha in rank ≤ 1); K. Rubin (CM, elliptic units); Yu. Manin (modular symbols, rational L-values); An–Kim–Marshall–Marshall–McCallum–Perlis (Jacobians of genus-one curves); M. Swanson (point-existence ≡ Mordell–Weil, VT 2024).
