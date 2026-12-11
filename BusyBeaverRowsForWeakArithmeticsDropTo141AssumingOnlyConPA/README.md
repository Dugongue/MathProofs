# Busy Beaver rows for weak arithmetics drop to 141 assuming only Con(PA)

**Status: written proof, not independently audited.** The result is a transfer from the audited PA141 and ZF159 machines (E. Glazer, 11 December 2026). Full proofs are in [Proof.md](Proof.md).

## Summary

The bbchallenge "Logical independence" table gives the weak arithmetic rows (EFA 187, SEFA 305, PRA/IΣ₁/RCA₀/WKL₀ 235, Q + IΔ₀ + Ω₁ 217) an unconditional bound and "132 assuming Con(NF)". The PA141 machine, by plain proof inclusion, gives each of them **141 assuming only Con(PA)**. Over EFA, Con(PA) is strictly weaker than Con(NF), so this is a new Pareto point. The Zermelo row gets **159 assuming Con(ZF)**, which is incomparable with its listed 170 assuming Con(NF + AxCount).

We also prove a barrier. A machine searching for a T′-refutation can witness independence for a row T unconditionally (in EFA + Con(T)) only if neither theory proves the other's consistency. Every pair of current rows is separated by such a consistency proof, except Q against EFA, which we leave open. So no unconditional row can be lowered by transferring an existing machine. Lowering one needs a new machine.

## Main theorems

| # | Statement | Status |
|---|---|---|
| Lemma 1.1 | If EFA translates T-proofs into S-proofs, then EFA + Con(S) ⊢ R(S, k) → R(T, k) | proved |
| Thm 1.2 | EFA + Con(T) + Con(PA) ⊢ ∀b ¬Prov_T(BB(141) ≤ b) for T = EFA, SEFA, PRA, IΣ₁, RCA₀, WKL₀, Q, IΔ₀ + Ω₁, S₂ | proved from the PA141 audit |
| Thm 1.3 | EFA + Con(Z) + Con(ZF) ⊢ ∀b ¬Prov_Z(BB(159) ≤ b) | proved from the ZF159 audit |
| Prop 2.1 | Sufficient condition for an unconditional transfer: inclusion plus EFA ⊢ Con(T) → Con(T′) | proved |
| Prop 2.2 | Necessary condition: if T ⊢ Con(T′) or T′ ⊢ Con(T), a T′-machine is not a single-machine witness for T | proved |
| Cor 2.3 | No unconditional single-machine transfer between the rows PA, PRA, SEFA, EFA, Z₂, KP, NF, Z, NF + AxCount, ZF, NF + CS | proved from standard consistency facts |

## Comparison with the record rows

| Row | Their best (unconditional / conditional) | Ours | Status |
|---|---|---|---|
| EFA | 187 / 132 assuming Con(NF) | **141 assuming Con(PA)** | new Pareto point; 187 → 141 in the regime EFA + Con(PA) |
| SEFA | 305 / 132 assuming Con(NF) | **141 assuming Con(PA)** | same |
| PRA / IΣ₁ / RCA₀ / WKL₀ | 235 / 132 assuming Con(NF) | **141 assuming Con(PA)** | same |
| Q + IΔ₀ + Ω₁ | 217 / 132 assuming Con(NF) | **141 assuming Con(PA)** | same |
| Z | 219 / 170 assuming Con(NF + AxCount) | **159 assuming Con(ZF)** | incomparable Pareto point (fewer states, stronger hypothesis) |
| Z₂, KP | 245, 350 / 132 assuming Con(NF) | 159 assuming Con(ZF) | dominated, since Con(ZF) implies Con(NF) |
| every row, unconditional | as listed | no change possible by transfer | barrier (Prop 2.2) |

No unconditional entry is improved. This package does not reach the bar "strict improvement of an unconditional row". It records conditional Pareto points and a no-go.

## Open questions

1. Is Q + IΔ₀ + Ω₁ EFA-provably equiconsistent with EFA? By Friedman's characterisation this asks whether S¹₂ interprets EFA. A yes would lower the Q row from 217 to 187 unconditionally.
2. Dedicated machines for the weak rows: does a refutation search for EFA fit in fewer than 141 states? Our barrier says nothing about new machines.
3. Is there a theory, EFA-provably equiconsistent with PA (for example ACA₀) or with ZF, whose refutation search is shorter than 141 or 159? By Proposition 2.1 it would transfer unconditionally.

## Credits

E. Glazer (busy-beaver repository: PA141, ZF159, NF132 audit) and the bbchallenge wiki "Logical independence" page and its contributors; P. Hájek and P. Pudlák; J. Avigad; L. Beklemishev; H. Friedman; M. R. Holmes and S. Wilshaw; K. Gödel. Context: the ℤℚ Diophantine Project (E. Glazer, J. Brox and contributors), and Z.-W. Sun et al. for the Diophantine side treated in the companion package ExplicitFourUnknownEquationsIndependentOfPAZFAndNF.
