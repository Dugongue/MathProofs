# Sum-product expanders in number fields of bounded degree

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.** Results labelled PROVED use the announced statement `ErdosSzemeredi.lean` (L. Alpöge and coauthor, announced
statements, December 2026, alpo.ge/statements_only.tar.gz; full proof not yet public) plus cited literature.

## Question

The announced Lean statement `ErdosSzemeredi` has two parts. `ManyTerms` is the h-fold Erdős–Szemerédi conjecture
over number fields of degree ≤ d with an explicit tower constant. `ThreeSets` is an asymmetric three-set version:
for A, B, C in a number field of degree ≤ d (0 ∉ A, C), all of size ≤ N, N ≥ tower(9, 10⁹(n+1)² + d),

    |A + B| > |A||B|N^(−1/(n+1))   or   |A·C| > |A||C|N^(−1/(n+1)).

What does the asymmetric form give beyond max(|A + A|, |AA|), and how does it sit next to the 2026 counterexamples
over R (Bloom–Sawin–Schildkraut–Zhelezov; Roche-Newton–Schildkraut–Warren), which live in fields of growing degree?

## Results (ε = 1/(n+1), sets in a number field K of degree ≤ d, |A| ≥ tower(9, 10⁹(n+1)² + d), A* = A \ {0})

| # | Statement | Status |
|---|---|---|
| Fidelity | Exact reading of `ThreeSets` / `ManyTerms`: only bounded degree; B may contain 0; the threshold depends on d and n; nothing over R or C | reading |
| Lemma 1 | Universal expansion: if \|AA\| ≤ \|A\|^(2−ε) then \|A + X\| > \|A\|^(1−ε)\|X\| for EVERY X with \|X\| ≤ \|A\|; if \|A + A\| ≤ \|A\|^(2−ε) then \|AY\| > \|A\|^(1−ε)\|Y\| for every Y ⊂ K* with \|Y\| ≤ \|A\| | PROVED |
| Thm 2 | \|A + AA\|, \|A(A + A)\|, \|A(A − A)\|, \|(A + A)(A + A)\|, \|(A − A)(A − A)\|, \|A + A/A\| all exceed \|A*\|^(2−2ε) (up to replacing \|A\| by \|A\| − 1) | PROVED |
| Thm 3 | max(\|A ± A\|, \|A(A + 1)\|) and max(\|A ± A\|, \|(A + 1)(A + 1)\|) exceed (\|A\| − 1)²\|A\|^(−ε) | PROVED |
| Cor 4 | h-fold Erdős–Szemerédi over Z and every number field (Erdős problem #52 and its h-fold form) | KNOWN-IMPLICATION (restatement of `ManyTerms`) |
| Prop 5 | Consistency with Bloom–Sawin–Schildkraut–Zhelezov: any valid threshold for `ThreeSets` (even A = B = C) must exceed 2^(d(n+1))/C₁^d for infinitely many d and all n ≥ n₁; the announced tower threshold is consistent; no d-independent threshold can exist | PROVED (unconditional) |
| Cor 6 | Degree window: exponent 2 − ε holds for sets generating a field of degree d ≤ log₂^(9)\|A\| − 10⁹(n+1)² (announced) and fails for some sets with d ≍ ε log₂\|A\| (BSSZ); transition in between | PROVED / OPEN |
| Rem | Expanding exponent of xy + z: 2 over every bounded-degree number field (Thm 2.1; over Z known, Shakan), < 2 over R (Roche-Newton–Schildkraut–Warren) | PROVED (bounded degree) |
| Open | \|A(A + 1)\| ≥ \|A\|^(2−ε) and max(\|AA\|, \|(A + 1)(A + 1)\|) ≥ \|A\|^(2−ε) in bounded degree: not reached (the method is blind when A is additively near-Sidon) | OPEN |

## Known versus new

Known: the conjectures themselves (|A + AA|, |A(A + A)| ≥ |A|^(2−o(1)) are folklore expander conjectures; best
unconditional exponents over R are 3/2 + c), Shakan's |AA + A| ≥ |A|² over Z, Solymosi's few-sums-many-products
bound, the 2026 counterexamples over R. New here: the observation that the asymmetric three-set form (unlike the
symmetric one) yields all the two-operation expanders above with exponent 2 − 2ε and the universal-expansion
dichotomy, by one-line choices of (A, B, C); the quantitative consistency check against the counterexamples showing
that the threshold must grow at least exponentially in the degree; and the resulting degree window. We found no
earlier statement of these reductions.

## Weakest step

All derivations are one application of `ThreeSets` with an explicit choice of the three sets and N. The weakest
point is the constant bookkeeping in Proposition 5, which relies on the shape of Lemma 4.1 of
Bloom–Sawin–Schildkraut–Zhelezov and on Martinet's fields of bounded root discriminant.

## Open questions

- |A(A + 1)| and max(|AA|, |(A + 1)(A + 1)|) in bounded degree.
- The exact transition degree between log^(9)|A| and log|A|.
- Over R: is the expanding exponent of x(y + z) below 2?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. P. Erdős and
E. Szemerédi; J. Solymosi; G. Shakan; N. Alon, I. Ruzsa, J. Solymosi; T. F. Bloom, W. Sawin, C. Schildkraut,
D. Zhelezov (arXiv 2605.28781); O. Roche-Newton, C. Schildkraut, A. Warren (arXiv 2606.24583); B. Murphy,
O. Roche-Newton, I. Shkredov; J. Martinet; T. Kővári, V. Sós, P. Turán.

Proofs: [Proof.md](Proof.md).
