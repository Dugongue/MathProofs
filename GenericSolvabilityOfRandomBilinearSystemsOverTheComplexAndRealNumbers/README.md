# Generic solvability of random bilinear (Manin) systems over C and R

Status: written proof, not independently audited.

Random B-systems Σ a_ij^{(q)} B(u_i, v_j) = c_q (integer coefficients in a height box, I left and J right unknowns, R rows) with unknowns over C or over R. Over C, Manin's problem is equivalent to the Nullstellensatz problem for every B; here we ask how often random instances are solvable, and how easily this is certified.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Over C the density of solvable systems tends to a bit b(B, I, J, R) ∈ {0, 1}. b = 1 iff the map (U, V) ↦ (A ⊗ B)(U ⊗ V) is dominant for generic A. b is computable, and certifiable when b = 1, in randomised polynomial time | PROVED |
| 2.1 | Necessary conditions: B spans C^p; Rp ≤ min(I, RJ)m' + Jn' − 1 (and symmetric); Rp ≤ Im' + Jn' − dim G_B when I ≥ m' or J ≥ n' | PROVED |
| 2.2 | "b = 1 iff Rp ≤ Im' + Jn' − dim(autotopy group)" | KILLED (B = scalar × vector, J = 1, R = 2) |
| 3.1 | Scalar B: b = 1 iff R ≤ I + J − 1 | PROVED |
| 3.2 | Multiplication of an order in an étale algebra (e.g. a number field): b = 1 iff R ≤ I + J − 1 | PROVED |
| 3.3 | Scalar × vector B (u ∈ C, v ∈ C^n): b = 1 iff R ≤ J or (n ≤ J and n(R − J) ≤ I − 1). The dimension bounds of 2.1 are not sufficient | PROVED |
| 4.1 | R ≥ IJ + 1: errorless polynomial-time NO answers by linearisation, over C and R | PROVED (technique KNOWN) |
| 4.2 | Errorless certification between the generic threshold and IJ rows | OPEN |
| 5.1 | Scalar B over R: density 1 if R ≤ max(I, J), 0 if R ≥ I + J, positive in between, and strictly between 0 and 1 at (I, J, R) = (2, 2, 3) | PROVED |
| 5.2 | Étale B over R: totally imaginary ⟹ complex zero–one law (threshold I + J − 1); a real place ⟹ density strictly in (0, 1) at (2, 2, 3) | PROVED |
| 5.3 | Density < 1 throughout max(I, J) < R ≤ I + J − 1 for real places | OPEN |
| — | Closed formula for b for every B | OPEN |

## Known versus new

Known: Chevalley's theorem, generic projections of cones, the Segre variety, the linearisation idea (Kipnis–Shamir), Gröbner-basis bounds for generic bilinear systems (Faugère–Safey El Din–Spaenlehauer). Not found in the literature: the generic thresholds 3.1–3.3 for Manin's systems over C, the counterexample 2.2, and the real-place dependence of the average-case behaviour (5.1–5.2), which mirrors the worst-case dependence (∃R versus HN) proved in the companion package ManinBilinearProblemOverFieldsAndFunctionRings.

## Weakest step

Theorem 5.2(b) outside the shape (2, 2, 3): only positivity of the density is proved in general, and the upper bound < 1 is open. All other proofs are short dimension or tangent-space arguments.

## Open questions

1. A closed formula for b(B, I, J, R) for every B, presumably in terms of the module structure of B over its adjoint ring.
2. Errorless average polynomial time between I + J − 1 and IJ rows (scalar B), over C.
3. Over R: is the density strictly below 1 throughout the middle range whenever the centre of B has a real place?

## Credits

C. Chevalley; A. Kipnis, A. Shamir; J.-C. Faugère, M. Safey El Din, P.-J. Spaenlehauer; the companion packages cited in the proof.
