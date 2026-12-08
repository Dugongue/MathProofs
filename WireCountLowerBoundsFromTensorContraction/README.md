# WireCountLowerBoundsFromTensorContraction

**Status: written proof, not independently audited.**

**Question.** Assume the deterministic subexponential #k-SAT algorithm of OpenAI's "The Exponential Time Hypothesis is False" (October 2026). Which superlinear circuit lower bounds then follow for general circuits of unbounded depth, and how large is that superlinear factor?

The **D.1 hypothesis** used below is that paper's Theorem D.1, Boolean tensor contraction: a network with s edges is contracted in 2^{O(s/√log s)} time.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | E^NP needs more than c·m·√log m fan-in-2 gates, infinitely often. | KNOWN (the paper's own Cor. 1.4) |
| 1.2 | For B2 circuits the method's threshold is Θ(n√log n). The fixed-density bound has no log log loss, so the guess "n(log n)^{1/2−o(1)}" is wrong. | PROVED (bookkeeping) |
| 2.1 | A threshold gate (weights of bit length β) or a symmetric gate of fan-in f becomes a Boolean tensor sub-network with < 3f edges and degree O(β + log f). Contraction is preserved exactly. | PROVED |
| 2.3 | #SAT for circuits with W wires over B2 ∪ SYM ∪ THR ∪ {arbitrary gates of fan-in ≤ m^{0.8}} runs in 2^{O(m^{0.8})}·2^{O(W/√log W)}. | CONDITIONAL on D.1 |
| 3.1 | Some L ∈ E^NP needs more than c·m·√log m **wires**, infinitely often, in that model. This covers unbounded-depth threshold circuits, B2 ∪ SYM circuits, and circuits of arbitrary local gates. | CONDITIONAL on D.1 (plus known: Williams 2013, Jahanjou–Miles–Viola 2013, Žák 1983) |
| 4.1 | With a counter of time 2^{O(s/g(s))} the method gives exactly O(m·g(m)) and no more. With D.1, the exponent 1/2 is the end. | PROVED |
| 4.2 | NQP and NEXP versions at these sizes. | KILLED (Murray–Williams needs 2^{n^ε}-size circuits; easy-witness lemmas blow sizes up polynomially) |
| 4.3 | An almost-everywhere version via Chen–Lyu–Williams Thm 1.1. | KILLED unless their unstated constant K equals 1 |
| 4.4 | Formulas. | KNOWN better (n^{3−o(1)} lower bounds and n^{3−ε} #SAT algorithms) |
| 4.5 | Multiplicative-complexity route. | OPEN (depends on the AND count of the local-reduction decoder) |

## Known versus not found

- **Known.** Item 1.1 is in the asset paper. Wu–Wang (arXiv 2611.02560) extend it to gate counts over unbounded AND/OR plus binary XOR (m√log m / log log m), and over B2 plus a linear budget of XOR and symmetric gates (m√log m).
- **Not found in the literature.** The wire-count statement 3.1. It allows threshold gates, an unlimited number of symmetric gates, and arbitrary gates of fan-in up to m^{0.8}. Wu–Wang's results neither imply nor are implied by it.
- **Context.** For unbounded-depth threshold circuits, no superlinear wire lower bound for an E^NP function was found.
- **Comparison with the best unconditional bound.** The best unconditional explicit bound is Li–Yang's 3.1n − o(n), for B2 circuits and a function in P. Ours exceeds it only for astronomically large m, because the constant is not explicit.

## Weakest step

Theorem D.1 is used as a hypothesis and was not re-derived. It is also applied with gate tables of description length 2^{m^{0.8}}. D.1's hypotheses allow this, but the paper itself uses D.1 only with bounded tables.

## Open questions

- Is K = 1 achievable in Chen–Lyu–Williams? A yes would make the bound almost-everywhere.
- Does a local-reduction decoder exist with fewer than n/log₂3 AND gates? A yes would open the multiplicative-complexity route.
- Can the contraction bound be improved to 2^{O(s/(log s)^c)} with c > 1/2? By 4.1, the lower bound would move to m(log m)^c.

## Credits

- OpenAI: Theorem 1.1, Corollary 1.4, Theorem D.1.
- R. Williams: the witness-circuit argument.
- Jahanjou, Miles and Viola: local reductions.
- S. Žák: the nondeterministic time hierarchy.
- Chen, Lyu and Williams: almost-everywhere lower bounds.
- Murray and Williams: NQP lower bounds.
- J. Li and T. Yang: the 3.1n bound.
- M. Wu and M. Wang: extended gate bases.
- Impagliazzo, Paturi and Saks; Håstad; Tal; Chen, Kabanets, Kolokolova, Shaltiel and Zuckerman: formula and threshold-circuit bounds.
- S. Muroga: threshold weights.
