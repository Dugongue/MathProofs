# Big-line-big-clique: status, and why order is essential

Status: informal, not independently audited.

## Question

The big-line-big-clique conjecture of Kára, Pór and Wood says: for all k, ℓ there is N(k, ℓ) such that every finite planar point set of size at least N(k, ℓ) has ℓ collinear points or k pairwise visible points (no point of the set in the open segment between them). A circulating prompt proposed (6, 4), (5, 5) and N(5, 4) as targets, and asked what projective duality, the Δ = 3 realisability theorem, and versions over other fields say about it.

## Short answer

1. **The status in the prompt is out of date.** (5, ℓ) has been known for every ℓ since 2009, and (6, 4) was settled in August 2026. The first open cases are (7, 4) and (6, 5).
2. **Order is essential.** The conjecture sits strictly between two field-free statements. The weaker one ("k points in general position") holds over every field with an explicit bound. The stronger one ("k points pairwise joined by 2-point lines") is false over ℝ, ℂ and every finite field already for k = 3, ℓ = 4. The counterexamples are the cubic-curve group sets, and these have linear-size visible cliques over ℝ (Sarkar). So no proof can use incidences alone; betweenness has to enter.
3. **Transfer.** Over every real closed field the threshold N(k, ℓ) is the same as over ℝ. Over every ordered field it is at most the real one. Whether it can be smaller over ℚ is open.
4. **Duality.** Projective duality turns the conjecture into an exactly equivalent statement about line arrangements seen from a viewpoint. In the projective plane, where visibility means "one of the two arcs is empty", the case ℓ = 4 becomes trivial for every k.

## Results

| # | Statement | Status |
|---|---|---|
| S | Status table below: known cases (k ≤ 4, all ℓ), (5, all ℓ), (6, 4); open (7, 4), (6, 5) | known; references opened |
| C | The prompt credits (5, 4) to Abel et al. In fact (5, 4) is Addario-Berry et al. (2007), and Abel et al. proved (5, ℓ) for every ℓ | correction |
| T1 | Over every field F, a set of n points in F² with no ℓ collinear (ℓ ≥ 3) contains at least √(2n/(ℓ − 1)) points in general position | proved (elementary; weaker than Füredi's √(n log n) for ℓ = 4 over ℝ) |
| T2 | For every n with 3 ∤ n there is an n-point set in ℝ² with no 4 collinear in which no 3 points are pairwise joined by ordinary lines. The same holds over ℂ, and over F_q for every q coprime to 3 (n = q). Over F_{3^m} the set {(t, t³)} has no ordinary lines at all | proved |
| T2′ | In every set from T2 the graph of ordinary pairs has at most n − 1 edges and no K₄. This holds even without 3 ∤ n | proved |
| T3 | Visible-clique contrast: the real sets of T2 lie on a cubic, so by Sarkar's cubic-container theorem (arXiv 2605.00918, Thm 1.2) they contain Ω(n) pairwise visible points | known (quoted) |
| T4 | For every real closed field R, N_R(k, ℓ) = N_ℝ(k, ℓ), finite or not. For every ordered field F, N_F(k, ℓ) ≤ N_ℝ(k, ℓ). If the conjecture fails over ℝ, it fails with real algebraic coordinates | proved (Tarski transfer) |
| P5 | Projective visibility in ℝP²: affine-visible implies projective-visible. With at most 3 points per line, every pair is projectively visible, so projective (k, 4) holds with N = k | proved |
| P6 | Dual form: every sufficiently large arrangement of lines in ℝP² with no ℓ concurrent, together with a point O on none of the lines, contains k lines that are pairwise O-visible (definition in Proof.md). This is equivalent to the conjecture, with the same N(k, ℓ) | proved |

### Status table (December 2026)

| Case | Status | Reference (opened) |
|---|---|---|
| ℓ ≤ 3, all k | trivial | general position gives a complete visibility graph |
| k ≤ 4, all ℓ | proved | Kára–Pór–Wood, DCG 34 (2005), as reported in arXiv 0904.0262 §1.4 and arXiv 2608.19468 §1 |
| (5, 4) | proved | Addario-Berry, Fernandes, Kohayakawa, de Pina, Wakabayashi (2007), same sources |
| (5, ℓ), all ℓ | proved, via "ℓ collinear points or an empty pentagon" | Abel et al., arXiv 0904.0262, Thm 3 and Thm 5 |
| N(5, ℓ) = Θ(ℓ²) for the empty-pentagon version | proved | Barát et al., SIAM J. Discrete Math. 29 (2015), as reported in arXiv 2609.25727 §1 (not opened) |
| (6, 4) | proved, N ≤ 10^{11055931} | Bonnet, arXiv 2608.19468, Thm 1, using Hujter–Kisfaludi-Bak (arXiv 1410.7273): χ(V(P)) ≥ 6 for n ≥ 2311 |
| (7, 4) up to one edge: 7 points with at most one non-visible pair; every H with χ(H) ≤ 5, or χ(H) = 6 with a colour-critical edge | proved | Bhattacharya, Das, Islam, Mohapatra, Sen, arXiv 2609.25727, Thm 1.1 and abstract |
| Sets with at most Kn ordinary lines; sets on an irreducible curve of bounded degree | proved (linear cliques for the first) | Sarkar, arXiv 2605.00918, Thm 1.3, Thm 1.4 |
| Infinite sets | false: an infinite set with no 4 collinear and triangle-free visibility graph | Pór–Wood, arXiv 1008.2988, as reported in arXiv 2608.19468 §1 |
| (7, 4), (6, 5), all k ≥ 7 or (k ≥ 6, ℓ ≥ 5) | **open** | — |

## Relation to projective duality and to the Δ = 3 theorem

- The Δ = 3 theorem (DesarguesForcingAndTheConcurrenceWallAtThree) is about deciding faithful realisability. It cannot settle a Ramsey statement, and it says nothing about this conjecture. Its realisations of hard instances contain 4-point (virtual) lines, so they are not even no-4-collinear sets.
- Duality (P6) gives an exactly equivalent statement. Betweenness on a line dualises to "slope between" in a pencil, which depends on a chosen viewpoint O, the dual of the line at infinity. Without a viewpoint one gets the projective version (P5), which is strictly weaker: it is trivial for ℓ = 4.
- T2 is a statement about the incidence structure alone: the matroid of the cubic group set. It shows that the "visibility" in the conjecture cannot be replaced by any notion that only looks at incidences and is at least as strong as "ordinary". This is the precise sense in which incidence-only tools, including realisability theorems about incidences, cannot prove the conjecture.

## Prior art

- Füredi (1991): every set with no 4 collinear in ℝ² has Ω(√(n log n)) points in general position, and o(n) can be forced via density Hales–Jewett. T1 is the elementary √n version over all fields; we did not open Füredi's paper.
- The cubic group sets and their ordinary lines are the extremal examples of Green–Tao (arXiv 1208.4714, Thm 1.3 and its remarks) and of Burr–Grünbaum–Sloane. That their ordinary-pair graph is triangle-free when 3 ∤ n is an elementary consequence. We did not find it stated.
- Tarski transfer for universal statements is standard. We did not find it applied to N(k, ℓ).

## Open questions

1. Is N_ℚ(k, ℓ) = N_ℝ(k, ℓ)? The cubic group construction of T2 is unavailable over ℚ: E(ℚ) has at most 16 torsion points (Mazur), and the additive and multiplicative groups of ℚ have almost no finite subgroups. Cardinal–Hoffmann (arXiv 1503.07082, Thm 9) give point visibility graphs with no rational realisation, so rational and real visibility really differ.
2. The ordinary-line version over ℚ: does every large rational set with no 4 collinear have 3 points pairwise on ordinary lines?
3. Projective (6, 5): the first projective case not implied by known affine cases.

## Credits

J. Kára, A. Pór, D. R. Wood; L. Addario-Berry, C. Fernandes, Y. Kohayakawa, J. Coelho de Pina, Y. Wakabayashi; Z. Abel et al.; J. Barát et al.; É. Bonnet; B. Hujter, S. Kisfaludi-Bak; B. B. Bhattacharya, S. Das, S. K. Islam, A. Mohapatra, S. Sen; S. Sarkar; B. Green, T. Tao; S. Burr, B. Grünbaum, N. Sloane; Z. Füredi; A. Tarski; J. Cardinal, U. Hoffmann.
