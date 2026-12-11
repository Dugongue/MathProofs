# Tamagawa quality of elliptic curves and the five-torsion family

**Status: informal, not independently audited.** Theorems 1, 2 and 4 are unconditional. Theorem 3 uses statement 8 of the announced list (Alpöge, Dec 2026; proofs not public), `SzpiroConjectureSharp.lean`, clause `OverRationals`, through the earlier package TamagawaProductsOfEllipticCurvesUnderAnnouncedSzpiro.

## Question

For E/Q with conductor N and Tamagawa product τ(E) = ∏_p c_p, de Weger (arXiv 2301.03050, "A lot of fudge around A + B = C") defines the **Tamagawa quality**

  q_τ(E) = log τ(E) · log log N / log N.

He quotes Pasten's conjecture limsup q_τ ≤ (7/3) log 3 ≈ 2.563 and, at the end of the note, asks for **a positive lower bound for limsup q_τ**, observing that his searches among curves attached to good abc-triples do not settle it. The earlier package TamagawaProductsOfEllipticCurvesUnderAnnouncedSzpiro proved limsup q_τ ≥ log 2 ≈ 0.693 (quadratic twists of y² = x³ − x) and, given the announced Szpiro inequality, limsup q_τ ≤ log 6 ≈ 1.792. It asked which end is the truth.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **The five-torsion family.** For coprime squarefree A, B ∈ Z with A ≢ 3B (mod 5), the curve E_{A,B}: y² + (B − A)xy − AB²y = x³ − ABx² has the rational 5-torsion point (0, 0), is semistable, has conductor exactly N = rad(A·B·(A² − 11AB − B²)), and has split multiplicative reduction of type I₅ at every prime dividing AB. Hence τ(E_{A,B}) ≥ 5^{ω(AB)} | PROVED, unconditional |
| 2 | **limsup q_τ ≥ (log 5)/2 ≈ 0.8047.** Explicitly: split the primes p ≤ y into A and B with \|log A − log B\| ≤ log y. Then log τ ≥ π(y) log 5 and log N ≤ 2θ(y) + log y + log 13. This beats log 2 and answers de Weger's question with an explicit constant. The same holds inside the class of curves with a rational point of order 5 | PROVED, unconditional |
| 3 | **Window.** Given statement 8: (log 5)/2 ≤ limsup q_τ ≤ log 6. In particular Pasten's conjecture, in the form quoted by de Weger, holds given 8, with log 6 < (7/3) log 3 in place of (7/3) log 3 | lower end PROVED; upper end PROVED given 8 (earlier package); Pasten's paper cited by name, not opened |
| 4 | **Ceiling of family constructions.** Specialise a one-parameter family of elliptic curves (a binary form (c₄(A, B), c₆(A, B)) of weight κ ∈ ½Z) at coprime A, B made of many small primes, with split I_{n₁}, I_{n₂} on the two axes. The ratio such a construction can reach is ρ = (log n₁ + log n₂)/(2 + S), with S the conductor weight of the remaining singular fibres. Euler characteristic and Shioda–Tate give S ≥ 2κ and n₁ + n₂ ≤ 12κ − S. Hence ρ ≤ log 56/5 ≈ 0.8051 for every family, and ρ ≤ log 25/4 = (log 5)/2 for every family of integral weight, attained by Theorem 1. Single-axis constructions (B = 1) reach at most ≈ 0.736 | PROVED (surface inequality); the single-axis rational case cites the Miranda–Persson list by name, not opened |

## Corollaries

- In the Birch–Swinnerton-Dyer quotient, the Tamagawa factor alone can be as large as N^{((log 5)/2 − o(1))/log log N}, along semistable curves with a 5-torsion point. Given 8 it is never larger than N^{(log 6 + o(1))/log log N}.
- Theorem 4 explains de Weger's experience: abc-type Frey curves are a two-axis family (the cube version y² = x(x − A³)(x + B³) has formal ratio (2 log 6)/5 ≈ 0.717, and only if the axis nodes split). No two-axis construction from an elliptic surface reaches 0.81. Exceeding it needs curves with Szpiro ratio near 6 and I₆ at almost every bad prime, and no family produces those.

## Prior art

- Lorenzini (Torsion and Tamagawa numbers, Ann. Inst. Fourier 2011; cited by name, not opened): 5 divides τ(E) for E/Q with a 5-torsion point, except 11a3. Theorem 1 is a quantitative strengthening along a two-parameter subfamily.
- Tate normal form and the X₁(5) elliptic modular surface (fibres I₅, I₅, I₁, I₁): classical (Kubert; Shioda).
- Griffin–Ono–Tsai (arXiv 2105.03513): the average Tamagawa product is 1.8193…; this concerns averages, not extremes.
- de Weger 2023 (opened): the question answered here. Pasten 2021 (Contemp. Math. 766; not opened): the conjectured upper constant.
- Our packages: TamagawaProductsOfEllipticCurvesUnderAnnouncedSzpiro (log 2 lower bound, log 6 upper bound given 8). Theorem 2 improves the unconditional lower bound. Theorem 3 notes that the earlier upper bound implies Pasten's conjecture, which was not noted there.

## Open questions

1. Is limsup q_τ = (log 5)/2? A larger value needs either a weight-3/2 family with axis fibres (I₇, I₈) on an extremal K3 surface (worth at most log 56/5 ≈ 0.8051), or sporadic curves that come from no family.
2. Is limsup q_τ < log 6 given 8? Reaching log 6 would need Szpiro ratio near 6 with almost every bad prime of type I₆. Counting (c₄, c₆) in the relevant box suggests such curves are too rare to exist.
3. The same questions over a number field K, with log N(f_E) in place of log N.

## Credits

Question and definition of q_τ: B. M. M. de Weger. Upper-bound conjecture: H. Pasten. Announced statement 8: L. Alpöge and coauthor (Dec 2026). Classical inputs: J. Tate (normal form, algorithm), K. Kodaira and A. Néron (fibre types), T. Shioda and J. Tate (Shioda–Tate formula), R. Miranda and U. Persson (extremal rational elliptic surfaces), D. Lorenzini.

Proofs: [Proof.md](Proof.md).
