# The complexity-separation questions of this project are absolute

**Status: synthesis / placement note, not independently audited. No new deep theorem.**
Recombines `indep-vs-decid` (4e767d4) with `dag-npd-s12` (4f84cca); touches `cfi-count`
(fc32a75) and `hyperbolicity-sign-wedge` (4d4bb03).

`indep-vs-decid` showed the project's *decidability* problems (Σ⁰ₙ / Σ¹₁ over rings) are
Shoenfield-absolute, so none can be ZFC-independent by forcing. This note carries the ceiling
to the *complexity-separation* questions the W4 lanes touch — `P = NP`, `NP = coNP`, `MRDP`,
`per ∉ VP`, and the `cfi-count` symmetric circuit lower bound.

## Results

| # | Statement | Status |
|---|---|---|
| §1 | Each separation question is at worst `Π⁰₂` arithmetic — finite circuits/proofs/witnesses coded by integers, no quantification over uncountable sets | OBSERVATION |
| Thm (§2) | Hence each is Shoenfield-absolute: one definite truth value across `V`, `L`, every forcing extension. None can be forcing-independent in the Erdős/CH manner of `indep-vs-decid` | PROVED (standard absoluteness; placement is the point) |
| Cor (§3) | The only possible unprovability is **Gödelian** (independence from a fixed base theory `T ⊇ S¹₂`); `dag-npd-s12` pins this to provability strength over `S¹₂` (`S¹₂ ⊢ MRDP ⟺ S¹₂ ⊢ P = NP`; `(Y)` adds no separation). Set-theoretic method is provably irrelevant to their truth | PROVED (trichotomy + reductions) |
| §4 | Caveat: breaks only for a reformulation quantifying over uncountable objects (`Σ²₁`); the standard finite-object formulations never approach that boundary | NOTED |

## The point

Two senses of "unprovable" are often conflated. Forcing-independence (CH, measurables) lives
*above* the Shoenfield ceiling; the project's decidability problems *and* its
complexity-separation questions live *below* it. So when a W4 lane cannot settle
`S¹₂ ⊢ NP = coNP` or `per ∉ VP`, the obstruction is a Gödel-type gap in a fixed arithmetic
theory — never forcing, large cardinals, or `L`. This is the complexity-side mirror of
`indep-vs-decid`.

## Credits

Recombined: `indep-vs-decid` (4e767d4), `dag-npd-s12` (4f84cca); touched `cfi-count` (fc32a75),
`hyperbolicity-sign-wedge` (4d4bb03), `BoundedArithmeticNPEqualsD`,
`LogicalFormOfDecidabilityQuestions`. Shoenfield; Lévy; Mostowski; Buss; Yamagata
(arXiv:2612.09010); Yu (hexagon 2612.00279).

Proof: [Proof.md](Proof.md)

🤖 Generated with [Claude Code](https://claude.com/claude-code)
