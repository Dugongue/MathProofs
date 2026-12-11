# Projective invariance and the duality table for extremal discrete geometry

Status: informal, not independently audited.

## Question

A circulating prompt claimed that projective duality, together with the Δ = 3 realisability theorem (DesarguesForcingAndTheConcurrenceWallAtThree: faithful realisability of schemes whose declared lines all have 3 points is equivalent to Th_∃⁰(K)), "points at" a list of extremal problems: big-line-big-clique, empty k-gons, Erdős #101, orchard and Sylvester–Gallai, Erdős #135, and parallelogram-free sets. This package makes three things precise:

1. which 4-point conditions duality can transport;
2. what duality does to the affine conditions (parallelograms, trapezoids);
3. in what exact sense a completeness theorem cannot decide an extremal question.

It then gives the problem-by-problem table. Statuses are taken from opened sources and from the companion packages of this run.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Projective invariance of 4-point conditions.** Over every field K, PGL(3, K) has one orbit on 4-sets in general position and one orbit on 4-sets with exactly one collinear triple. On collinear 4-sets the orbits are classified by the cross-ratio, up to the action of S₄. Hence every projectively invariant property of 4-point sets is a Boolean combination of "some 3 collinear", "all 4 collinear" and conditions on the cross-ratio of collinear 4-sets. The dual statement holds for 4 lines. | proved (classical ingredients) |
| Cor 1.1 | Over ℝ, none of the following 4-point conditions is projectively invariant, so projective duality cannot transport any of them: Dumitrescu's eight distance patterns, "≥ 5 distinct distances", parallelogram, trapezoid, convex position (4-hole), and betweenness of 3 collinear points. | proved |
| Thm 2 | **Pole duality for affine patterns.** Let L be the pole of the line at infinity. A point set A has a non-degenerate trapezoid (resp. parallelogram) exactly when the dual line set A* has 4 lines in general position whose complete quadrilateral has at least one (resp. at least two) of its three diagonals through L. | proved (elementary) |
| Prop 2.1 | In AG(2, q), a set with no two disjoint pairs spanning parallel or equal lines has n(n−1)/2 ≤ 3(q+1). Dually: m lines of PG(2, q) avoiding a point L, with no two vertices of disjoint line pairs collinear with L, satisfy m(m−1)/2 ≤ 3(q+1). | proved (elementary) |
| Prop 2.2 | In {1, …, N}², a set with no non-degenerate parallelogram has at most 2N − 1 points, and this is sharp. A weak Sidon set (degenerate collinear parallelograms forbidden too) has at most 2√2·N + 1 points. | known (folklore), proofs included |
| Thm 3 | **Tally barrier.** Every extremal question in the table, posed with unary input ("is ex(n) ≥ k?", "does every n-point set contain …?"), is decidable in PSPACE. It is not ∃ℝ-hard, nor even NP-hard, under polynomial-time many-one reductions, unless P = NP. | proved modulo Berman's theorem (tally NP-hard sets ⇒ P = NP) and Canny (ETR ∈ PSPACE) |
| Table | Problem → what duality gives → what Δ = 3 / ∃K-completeness gives → what incidence bounds give → status, for every item of the prompt | below |

## The table

"Dual" means projective duality unless marked. "Δ = 3" means the faithful theorem and its follow-ups. In those theorems undeclared lines may carry many points.

| Problem | Duality | Δ = 3 / ∃K-completeness | Incidence / polynomial tools | Status (Dec 2026) |
|---|---|---|---|---|
| **Big-line-big-clique** (k, ℓ) | No projective dual: betweenness is not invariant (Cor 1.1). The affine point–line duality (a, b) ↦ y = ax − b gives an exactly equivalent statement for arrangements seen from a viewpoint (BigLineBigCliqueStatusAndFieldFreeAnalogues, P6). Projective visibility makes ℓ = 4 trivial. | Point visibility graph recognition is ∃ℝ-complete (Cardinal–Hoffmann, arXiv 1503.07082). Thm A/B do not give hardness for sets with no 4 collinear, because their hard instances need virtual lines with ≥ 4 points. Visibility graphs of no-4-collinear sets are equivalent to triples plus betweenness (NoFourCollinearUniversalityAudit, Prop 4.1). Hardness at ≤ 3 per line is open. | Szemerédi–Trotter-type counts in the original proofs. Sarkar's cubic container (arXiv 2605.00918) gives linear visible cliques near cubics. The ordinary-line analogue is false over every field, so order is essential. | k ≤ 4 (all ℓ) and (5, ℓ) (all ℓ) proved; (6, 4) proved (Bonnet, arXiv 2608.19468). Open: (7, 4), (6, 5). The prompt's status was out of date and misattributed (5, 4). |
| **k-holes, collinear triples allowed** | Holes are not dual to faces of the dual arrangement (the counts differ). The correct dual is a band condition (EmptyPolygonsAsBandsUnderDuality). Convex position is not projectively invariant (Cor 1.1). | Order-type realisability is ∃ℝ-complete already for uniform order types (Mnëv; Shor), so "no 4 collinear" never made recognition easier. Existence of holes is a Ramsey statement about all realisable types. No input from Thm A/B. | Green–Tao structure: few ordinary lines ⇒ near a cubic ⇒ linear holes. Hence 6-hole-free sets with no 4 collinear have > n(log log n)^c ordinary lines (EmptyHexagonsWithCollinearTriples). | ℓ = 4: 5-holes guaranteed (Abel et al.; Θ(ℓ²) Barát et al.); 7-holes fail (Horton, general position). 6-holes with no 4 collinear: open (Abel et al., open problem). h(6) = 30 in general position (Heule–Scheucher). |
| **Erdős #101** (no 5 collinear, 4-point lines o(n²)?) | Exact: quadruple points of arrangements with no 5 concurrent. | Padding gives hardness for declared 4-point-line patterns, but the hard instances violate "no 5 collinear" and carry no counting information (ErdosHundredOneCurvesAndEuler). | Melchior: t₄ ≤ (C(n,2) − 3)/7. Hirzebruch over ℂ: t₄ ≤ n(n−3)/12. On curves of bounded degree, O(n^{11/6}) (Raz–Sharir–de Zeeuw). False over F_q (FourRichLinesOverFiniteFields). | Open, $100. Lower bound n^{2−O(1/√log n)} (Solymosi–Stojaković). Paste correct. |
| **Orchard / Sylvester–Gallai** | Exact: ordinary lines ↔ double points, triple lines ↔ triple points (Melchior's dual form). "Only double and triple points" is dual to "no 4 collinear". | Exact realisability of partial Steiner triple systems is the right decision problem. It is not Thm A, which is faithful. Exact versions are under study in the no-four-collinear run (pencil-coordinate construction with unbounded point degree; bidegree (≤ 3, ≤ 3) has free constructions). | Green–Tao: exact orchard maximum ⌊n(n−3)/6⌋ + 1 and ≥ n/2 ordinary lines for large n; the extremisers lie on cubics. Csima–Sawyer 6n/13 for all n ≠ 7. | Orchard and Dirac–Motzkin settled for large n (Green–Tao). The "only double/triple points" orchard problem is the ordinary one (its extremisers have no 4 collinear). |
| **Erdős #135** (every 4 points ≥ 5 distances) | None: metric, not projectively invariant (Cor 1.1). | None directly. Recognising which Erdős–Gyárfás (4,5)-colourings are distance colourings: open (ErdosGyarfasBarrierForFourPointDistancePatterns). | Guth–Katz gives only n/log n. Colouring axioms give 5(n−1)/6 and can give no more. Over F_q, (4,5)-sets with O(n^{3/2}) distances exist, so arguments valid over finite fields stop at n^{3/2}. | Negative answer (Tao, arXiv 2409.01343: O(n²/√log n)). Lower side: superlinear is open (Dumitrescu Problem 3); best bound 5(n−1)/6. |
| **Parallelogram-free / trapezoid-free** | Affine, so dual only relative to the pole L (Thm 2). | None: the conditions are affine-additive (weak Sidon), not incidence-theoretic. | Sidon counting: 2N − 1 in the grid (non-degenerate), O(N) for weak Sidon. Over F_q the parabola is Sidon with q points; trapezoid-free sets have size O(√q) (Prop 2.1). | The grid extremal values are classical. They serve as the parallelogram-free input for Tao's #135 construction (Thiele, Dumitrescu, Erdős–Turán parabola). |
| **The prompt's general claim** ("no 4 collinear made dozens of problems easier") | — | Audited in NoFourCollinearUniversalityAudit: no such problem found. For oriented data, uniform order types were already ∃ℝ-complete. | — | False as stated. |

## How to read the table

- **Duality** is an exact dictionary for incidence counts (#101, orchard, Sylvester–Gallai, no-ℓ-collinear). It never changes their difficulty. By Thm 1 it is silent on metric, affine and order conditions. Affine conditions need a pole (Thm 2). Order conditions need the affine duality y = ax − b, which preserves above/below.
- **Δ = 3 / ∃K-completeness** speaks only about *recognising realisable patterns*. Its hard instances carry rich virtual lines, so it does not even reach the no-4-collinear world without an exactness theorem. By Thm 3, no completeness theorem can make a unary extremal question hard unless P = NP. Its only effect on extremal questions is an upper bound: each finite instance is decidable in PSPACE.
- **Incidence and polynomial tools** carry all the actual progress. In every row the finite-field analogue fails or changes the answer (#101 over F_q, ordinary-line BLBC over every field, #135 over F_q with power saving). So characteristic 0 and order are essential.

## Prior art

Projective frames and cross-ratio (classical). Melchior's inequality. Berman (1978) on tally sets. Canny (1988), ETR ∈ PSPACE. Mnëv and Shor on order types. Cardinal–Hoffmann (arXiv 1503.07082). Green–Tao (arXiv 1208.4714). Tao (arXiv 2409.01343). Statuses as verified in the companion packages BigLineBigCliqueStatusAndFieldFreeAnalogues, NoFourCollinearVisibilityStructure, EmptyHexagonsWithCollinearTriples, EmptyPolygonsAsBandsUnderDuality, ErdosHundredOneCurvesAndEuler, FourRichLinesOverFiniteFields, ErdosGyarfasBarrierForFourPointDistancePatterns, and in the audit NoFourCollinearUniversalityAudit.

## Open

1. Is exact realisability of partial Steiner triple systems (the true "no 4 collinear" decision problem) ∃ℝ-complete with bounded point degree?
2. Is visibility graph recognition ∃ℝ-hard for sets with no 4 collinear?
3. Is recognising distance colourings among Erdős–Gyárfás (4,5)-colourings ∃ℝ-hard?
4. Is there a natural extremal question with *binary* input (n in binary) that is ∃ℝ-hard? Thm 3 does not exclude this.

## Credits

G. Desargues, K. G. C. von Staudt, E. Melchior, L. Berman, J. Canny, N. Mnëv, P. Shor, J. Cardinal, U. Hoffmann, B. Green, T. Tao, J. Csima, E. Sawyer, A. Dumitrescu, T. Thiele, P. Erdős, P. Turán, and the authors cited in the companion packages.
