# QS(4) core (Γ) is decided by 2-descent alone when the 2-Selmer rank is zero

**Status: written proof, not independently audited.** Informal mathematics. Full proofs in [Proof.md](Proof.md).

The parent package [QuadraticSystemsInFourUnknownsThreeHardCores](../QuadraticSystemsInFourUnknownsThreeHardCores/) (3fac23e) decides core **(Γ)** only conditional on Sha(Jac E_0/Q)[2^∞] finite. This package gives a subfamily on which a single 2-descent settles (Γ) with **no Sha hypothesis at all** — finiteness is replaced by an outright vanishing the descent verifies.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For any abelian group, A[2]=0 ⟹ A[2^∞]=0 (a 2-group has 2-torsion) | PROVED |
| 2 | 2-Selmer rank s := dim Sel^2(J/Q) − dim J(Q)[2] satisfies s = rank J(Q) + dim Sha(J)[2]; so s=0 ⟹ **unconditionally** rank J(Q)=0 and Sha(J)[2^∞]=0 | PROVED |
| 3 | period(E_0) \| 4, so E_0 ELS ⟹ [E_0] ∈ Sha(J)[2^∞]; with s=0 this is 0, forcing E_0(Q)≠∅ and E_0(Q)=J(Q)_tors finite computable | PROVED |
| 4 | **Main theorem.** E_0 ELS and 2-Selmer rank 0 ⟹ (Γ) decidable by a finite congruence check, no Sha hypothesis. Not-ELS ⟹ (Γ) is NO | PROVED |
| 5 | Sub-subfamily Sel^2(J/Q)=0: E_0(Q) has odd order; cleanest single-descent certificate | PROVED |
| 6 | s=1 is semi-decided unconditionally and fully decided once a non-torsion point is found; descent-through-2,4,8… is unconditionally correct and halts iff Sha[2^∞] finite | PARTIAL / reframing |

Net: for the 2-Selmer-rank-0 subfamily the parent package's Sha-finiteness hypothesis is not merely a theorem but unnecessary — the descent certificate proves the stronger Sha[2^∞]=0 directly.

## Open questions

1. ELS curves with a nontrivial 2-torsion Sha class and rank 0 (s≥1 with the Sha branch) — the classical hard case, not decided here.
2. An effective height bound making the s=1 point search terminate (= effective Mordell–Weil in rank 1).

## Related packages

- `qs4-gamma-filter-20261207`: the unconditional congruence filter used to finish (Γ).
- `qs4-gamma-analytic-rank-20261207`: a complementary unconditional subfamily (analytic rank ≤ 1) covering many positive-rank curves.

## Literature

We searched (2026-12-07) for 2-descent decidability of genus-one quartics with residue conditions. The 2-descent exact sequence, s = rank + dim Sha[2], and A[2]=0⟹A[2^∞]=0 are classical; Swanson (VT 2024) gives point-existence ≡ Mordell–Weil. We found no statement that the QS(4) core (Γ) is decided by 2-descent alone on the 2-Selmer-rank-0 family using period(E_0)\|4 to force [E_0]=0; that is the novelty.

## Credits

The parent package (Dugongue/MathProofs, 3fac23e); J. W. S. Cassels and J. Tate (descent, Weil–Châtelet, Cassels–Tate pairing); J. H. Silverman (descent exact sequence); J. Cremona (2-descent algorithms); B. Mazur (torsion); An–Kim–Marshall–Marshall–McCallum–Perlis (Jacobians of genus-one curves); M. Swanson (point-existence ≡ Mordell–Weil, VT 2024).
