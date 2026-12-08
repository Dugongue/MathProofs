# Admissible lower-bound instruments for the permanent–determinant sign wedge

**Status: written proof, not independently audited. SYNTHESIS of two prior packages + one
refereed input.** Recombines `hyperbolicity-sign-wedge` (4d4bb03) and `cfi-count` (fc32a75)
with Dawar–Wilsenach (*Symmetric Arithmetic Circuits*, ICALP 2020).

`per − det = 2|·|⁻`, and Valiant's conjecture is `|·|⁻ ∉ VP` (the **sign wedge**, `det` the
isolated easy point). An **instrument** `μ` hopes to prove `per ∉ VP` by comparing `μ(per)`
and `μ(det)`. We characterise exactly when that can work and use it to kill the two leading
candidate families at once.

## Results

| # | Statement | Status |
|---|---|---|
| **Thm 1** | `μ` can prove `per ∉ VP` (non-vacuously) **iff** `μ` is (S) a subadditive `R_{≥0}` measure, (T) sign-sensitive, and (P) projection-monotone; and then the quantity to lower-bound is `μ(|·|⁻)` | PROVED (near-folklore criterion; the application is the content) |
| Prop 2 | **Family I — geometric real-rootedness** (hyperbolicity, stability, Lorentzian / completely log-concave) fails clause (S): `0/1` cone predicates, not additive measures. Rules out the *whole* family, extending `hyperbolicity-sign-wedge` R4/R5a | PROVED |
| Prop 3 | **Family II — symmetric arithmetic circuit size** satisfies (S) and (T) — with an *unconditional* `2^{Ω(n)}` separation of `per` from `det` (Dawar–Wilsenach) — yet fails (P): projections break symmetry, so some VP-member has super-poly symmetric size | PROVED (uses Dawar–Wilsenach as cited black box) |
| **Cor 4** | **No symmetry-restricted measure is admissible.** Any `μ_G` (symmetric arithmetic/Boolean circuits, rank logic, symmetric LP/SDP lifts — the `cfi-count` instruments) with `G` smaller than VP's projection monoid fails (P). One corollary rules out the entire symmetry-definability family | PROVED |

## The point

Both leading families *already point the right way* (clause T): hyperbolicity singles out
`det` as the hyperbolic endpoint; symmetric circuit size gives an unconditional exponential
lower bound for `per`. That is exactly what makes them seductive — and Theorem 1 shows it is
not enough. Family I is **not a measure** (fails S). Family II is a perfectly good measure
with an unconditional separation but **in the symmetry-restricted category** (fails P): the
`symmetric ⟹ general` step is provably not a measure-comparison theorem, because a hypothetical
VP permanent could be asymmetric and escape the bound. The recombination's payoff: the
`cfi-count` symmetric lower bounds and the Dawar–Wilsenach symmetric separation are the **same
failure mode of the same clause (P)**.

The only survivor in the table is general circuit size itself (whose large value on `per` is
the conjecture) — and the subadditive, projection-monotone measures of geometric complexity
theory / shifted partials, which Theorem 1 places *inside* the admissible class (Open Q 1).

## Open questions

1. Does any *natural* admissible instrument (shifted partials, GCT) attain clause (T)?
2. Is there a largest group `G*` under which VP is still projection-closed (would give a new
   admissible symmetric instrument; conjecturally trivial)?
3. The exact Boolean mirror of Cor 4 for the `cfi-count` symmetric circuit / LP-SDP bounds.

## Credits

Recombined: `hyperbolicity-sign-wedge` (4d4bb03), `cfi-count` (fc32a75), the VP/VNP
sign-wedge line. Refereed: Dawar–Wilsenach (ICALP 2020); Anderson–Dawar; Grädel–Pakusa;
Lichter; Atserias–Maneva; Dawar–Wang; Valiant; Blekherman–Lindberg–Shu / arXiv:2612.00707.

Proof: [Proof.md](Proof.md)

🤖 Generated with [Claude Code](https://claude.com/claude-code)
