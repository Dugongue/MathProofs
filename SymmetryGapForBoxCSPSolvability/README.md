# The symmetry gap of box-CSP solvability

**Status: written proof, not independently audited. SYNTHESIS of four prior packages.**
The symmetric-model lower bounds are refereed (CFI; Grädel–Pakusa; Lichter; Anderson–Dawar;
Atserias–Maneva; Dawar–Wang) plus the independently reproved count identity of `cfi-count`;
the feasible-upper side is our informal S¹₂ work. The width-control glue is new.

The box-CSP / CFI solvability predicate `SOLV_m` is read on two effectivity axes:

- **asymmetric / feasible** — polynomial time, with a *polynomial-size S¹₂ proof of
  correctness* (the shared-subterm twist-sum evaluation, certified by Yamagata's DAG-like
  acyclic congruence `(Y)`);
- **symmetric** — rank logic `IFP+R`, symmetric threshold/arithmetic circuits, symmetric
  LP/SDP lifts.

The theorem is that the *same* family, with *one* structural width parameter
`w(Φ) = Θ(treewidth) = Θ(odd-cycle transversal)` as dial, sits at the easy end of the first
axis and the exponential end of the second — an unconditional gap between **asymmetric
feasibility and symmetric complexity**, switched on and off by width.

## Results

| # | Statement | Status |
|---|---|---|
| Prop 1 | `SOLV_m ∈ P`, and a poly-time decision procedure's correctness is provable in S¹₂ at poly proof size, the shared-subterm twist-sum certified by DAG-like `(Y)` | PROVED (informal; feasible-upper side is our S¹₂ work) |
| Prop 2 | On the expander CFI core: `SOLV_m` is not rank-logic (`IFP+R`/`FPR`/`FPS`) definable and needs `2^{Ω(N)}` symmetric circuits / symmetric LP-SDP lifts; same for the detector `#IS(M) mod p` | PROVED (refereed inputs + reproved identity ★) |
| Lemma 2 | At bounded width (`tw = O(1)` / `oct = O(log N)`) both axes collapse to poly: FPC-/rank-definable, poly symmetric circuits, linear-time exact asymmetric optimiser | PROVED (bounded-width FPC-definability; Anderson–Dawar) |
| **Thm 3** | **The width-indexed symmetry gap**: `w = O(log N)` ⇒ both axes easy; `w = Θ(N)` ⇒ still P with feasible S¹₂ correctness, yet `2^{Ω(N)}` in every symmetric model. One width parameter dials the exponential gap | PROVED (assembly) |

## Why it is higher than any input

Each of the four inputs states a fact on one axis: `cfi-count` a symmetric lower bound,
`dag-npd-s12` an asymmetric feasibility, the two width packages structure. None alone is a
separation. Together they give a single two-sided, width-indexed statement: the box-CSP
family is an unconditional witness that *asymmetric feasibility* and *symmetric complexity*
diverge exponentially, with width as the knob. The feasible-upper side (absent from the CFI
literature) and the `tw ≍ oct ≍` CFI-expansion equivalence are supplied here.

## What is and is not claimed

- `SOLV_m ∈ P` unconditionally — this is **not** a P ≠ NP or FPC ≠ P claim. The gap is
  between P (feasibly provable) and the *symmetric* models, and it is a theorem because CFI
  separates them unconditionally.
- The symmetric lower bound is refereed; the feasible-upper side is informal self-checked
  S¹₂ work, not in Lean.

## Open questions

1. A feasible (bounded-arithmetic) proof of the symmetric `2^{Ω(N)}` lower bound itself.
2. A sharp width threshold `w*(N)` where symmetric size jumps poly → super-poly.
3. A Weisfeiler–Leman third axis dialled by the same width parameter.
4. Transfer of the feasible-upper side to the bilinear product systems `H_n`.

## Credits

Recombined: `cfi-count` (fc32a75), `dag-npd-s12` (4f84cca), `almost-bipartite-box-csp`
(f966852), `planar-treewidth-encoding` (e90f80f); also `BoundedArithmeticNPEqualsD`,
`FiniteHSpaceExtensionPrimeSpectra`. Refereed: Cai–Fürer–Immerman; Dawar–Holm;
Grädel–Pakusa; Lichter; Anderson–Dawar; Atserias–Maneva; Dawar–Wang; Barto–Kozik; Bulatov;
Yamagata (arXiv:2612.09010); Yu (hexagon 2612.00279).

Proof: [Proof.md](Proof.md)

🤖 Generated with [Claude Code](https://claude.com/claude-code)
