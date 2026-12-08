# The QS(4) genus-one congruence core (Γ) is effective relative to one Mordell–Weil input

**Status: written proof, not independently audited.** Informal mathematics. Full proofs in [Proof.md](Proof.md).

The package [QuadraticSystemsInFourUnknownsThreeHardCores](../QuadraticSystemsInFourUnknownsThreeHardCores/) (commit 3fac23e) reduces QS(4) to three geometric cores. The first, **(Γ)**, asks for rational points on a smooth genus-one quartic E_0 ⊂ P^3 lying in prescribed residue classes of primitive vectors modulo D, and was shown decidable **conditional on Sha(Jac E_0/Q)[2^∞] finite**. This package pins down exactly where that hypothesis is used.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | The scalar-congruence condition p ≡ μw (mod D) factors by CRT into independent local conditions, one per prime ℓ \| D; the admissible set is a product U = ∏_{ℓ\|D} U_ℓ ⊂ ∏ E_0(Q_ℓ) | PROVED |
| 2 | Each U_ℓ is clopen and computable: it is the preimage of an explicit finite set S_ℓ ⊆ E_0(Z/ℓ^{a_ℓ}) under reduction mod ℓ^{a_ℓ}. So U is a reduction-mod-D condition cut out by the finite sets E_0(Z/ℓ^{a_ℓ}) | PROVED |
| 3 | **Effective post-processing.** Given a rational point P_0 and Mordell–Weil generators of J = Jac(E_0), the truth value of (Γ) is a finite computation in the finite group ∏_{ℓ\|D} E_0(Q_ℓ)/H_ℓ, with index bound [Z^r:Λ] \| ∏_{ℓ\|D} #(E_0(Q_ℓ)/H_ℓ); **no Sha hypothesis enters** | PROVED |
| 4 | **Theorem A.** (Γ) ≤ (effective Mordell–Weil for Jac E_0) by an explicit reduction whose post-processing is primitive-recursive with explicit bounds; all incomputability, if any, lives in the single oracle "point / generators, or E_0(Q)=∅" | PROVED |
| 5 | Unconditional NO when E_0 is not everywhere locally soluble (good reduction outside an explicit finite set; finite local test) | PROVED |
| 6 | Period of E_0 divides 4, so if ELS then [E_0] ∈ Sha(J)[2^∞]; hence Sha(J)[2^∞]=0 forces E_0(Q)≠∅ (the hinge used in the two-Selmer package) | PROVED |

Net effect: the parent package's Sha dependence for core (Γ) is relocated entirely into the classical Mordell–Weil computation for the Jacobian (Swanson's equivalence); the residue-class filter that makes (Γ) special to QS(4) is unconditionally effective.

## Open questions

1. A uniform effective bound on the Mordell–Weil generators of Jac(E_0) over the family of genus-one quartics (the sole remaining non-elementary step) — equivalent to effective Mordell–Weil, open in general.
2. Sharpness of the index bound ∏_{ℓ\|D} #(E_0(Q_ℓ)/H_ℓ) in Theorem B.
3. Does the filter interact with the Cassels–Tate pairing to decide some positive-rank (Γ)-instances without full generators? (Partly addressed in the two-Selmer companion.)

## Related packages

- `qs4-gamma-analytic-rank-20261207`: discharges the oracle unconditionally when Jac(E_0) has analytic rank 0 or 1.
- `qs4-gamma-two-selmer-20261207`: discharges it unconditionally when the 2-Selmer rank is 0.

## Literature

We searched (2026-12-07) for decidability of genus-one quartics with residue-class conditions and for the localisation of the Sha dependence. Swanson (VT thesis, 2024) gives point-existence ≡ Mordell–Weil with conditional termination; the formal-group/reduction filtration and clopen ℓ-adic descriptions are classical. We found no treatment of the QS(4) residue-class filter nor its reduction to a finite coset problem with explicit index bound; the novelty is confined to that.

## Credits

The parent package QuadraticSystemsInFourUnknownsThreeHardCores (Dugongue/MathProofs, 3fac23e); M. Swanson (point-existence ≡ Mordell–Weil, VT 2024); S. An, S. Kim, D. Marshall, S. Marshall, W. McCallum, A. Perlis (Jacobians of genus-one curves); J. H. Silverman (formal groups and reduction); J. W. S. Cassels and J. Tate (Weil–Châtelet and Sha).
