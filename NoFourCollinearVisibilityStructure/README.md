# Visibility graphs of point sets with no four collinear points: structure, counting barrier, complexity

Status: informal, not independently audited.

## Question

Let P be a finite set of points in the plane with no 4 collinear. Its visibility graph V(P) joins two points when no point of P lies strictly between them. What structure does V(P) have? How far does counting go towards the big-line-big-clique conjecture at ℓ = 4? And what can be said about recognising such graphs? In particular, does the Δ = 3 realisability theorem (DesarguesForcingAndTheConcurrenceWallAtThree), or its projective dual, give ∃ℝ-hardness here, as a circulating prompt suggested?

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Blocker injection.** For each p ∈ P, sending a non-neighbour q of p to the unique point strictly between p and q is an injection from the non-neighbours of p into the neighbours of p. Hence deg p ≥ (n − 1)/2. Equality holds iff every line through p is 3-rich with p at one end | proved |
| 2 | **Non-edges are 3-rich lines.** The non-edges of V(P) correspond bijectively to the 3-rich lines (each gives its outer pair). Hence \|E(V(P))\| = C(n,2) − t₃ ≥ n(n − 1)/3, and V(P) contains a triangle once n ≥ 4 (Mantel for n ≥ 5) | proved |
| 3 | **The counting barrier is exact at K₄.** For n ≥ n₀ (Green–Tao), min \|E(V(P))\| over n-point sets with no 4 collinear equals C(n,2) − ⌊n(n−3)/6⌋ − 1. This is ⌊n²/3⌋ = ex(n, K₄) when 3 ∤ n, and ⌊n²/3⌋ − 1 when 3 \| n. So edge counting proves K₃ and is exactly unable to prove K₄. Yet K₄ is always present for large n (Kára–Pór–Wood) | proved modulo Green–Tao, arXiv 1208.4714, Thm 1.3 and Prop 2.6 (opened) |
| 4 | **Independent sets.** Every independent set S of V(P) is in general position and is blocked by P \ S. Hence α(V(P)) ≤ (n + 3)/3, and α(V(P)) ≤ (8/33 + o(1))n using the Dumitrescu–Pach–Tóth blocker bound | proved (the second modulo the bound b(m) ≥ (25/8 − o(1))m, as stated in Pór–Wood, arXiv 0912.1150 §2) |
| 4′ | If Pinchasi's conjecture b(m) = Ω(m log m) holds, then α(V(P)) = O(n/log n) and χ(V(P)) = Ω(log n) for no-4-collinear P | proved, conditional on that named conjecture (special case of Pór–Wood, Prop 9) |
| 5 | **Recognition reformulated.** G is the visibility graph of a set with no 4 collinear iff some betweenness triple system with outer-pair graph equal to the complement of G is exactly realisable. The problem lies in ∃ℝ | proved |
| 6 | **Line rigidity.** In a set with no 4 collinear, the points on any line have no projective modulus (PGL₂ is 3-transitive). So no reduction can store a value as a cross-ratio of points on one line. Values must be read from configurations that span the plane, such as pencils of ≥ 4 concurrent lines. By duality this is the exact form of Thm B, which is open | proved (the observation); hardness itself **open** |
| 7 | **The Δ = 3 theorem does not apply.** Every realisation of a hard instance of Thm A or Thm B has a line with ≥ 4 points. So those instances have no realisation without 4 collinear points, and no hardness for no-4-collinear visibility graphs follows | proved (from the source construction) |

## Relation to projective duality and to the Δ = 3 theorem

- **Faithful versus exact.** The Δ = 3 theorem is about *faithful* realisability: undeclared lines may carry many points, and the proof uses this through virtual lines built from chained Desargues gadgets. A visibility graph of a set with no 4 collinear is the opposite regime. It records every collinear triple, together with its middle point, and forbids every 4-point line. So the relevant decision problem (Result 5) is *exact* realisability of 3-point-line systems with prescribed betweenness. Its unoriented version is the open exactness question studied in a parallel run.
- **Duality.** The dual of "every line has at most 3 points, and no undeclared collinear triple" is "every point is on at most 3 lines, and no undeclared concurrent triple". This is the exact form of Thm B. Result 6 says that a hardness proof on our side must read values from pencils. Dually, it must read values from points on lines, as von Staudt does, but with every point on at most 3 lines and no accidental concurrences. Thm B achieves this only faithfully: its virtual concurrences are accidental incidences. So duality moves the difficulty to the other side without removing it.
- Cardinal–Hoffmann (arXiv 1503.07082, Thm 7) prove ∃ℝ-completeness of point visibility graph recognition in general. Their fans (Lemma 5) put arbitrarily many points on each ray, so their proof says nothing about bounded collinearity.

## Prior art

- Kára–Pór–Wood (DCG 2005): (k, ℓ) = (4, any). Pór–Wood (arXiv 0912.1150) observe the Turán barrier for k ≥ 5 using Burr–Grünbaum–Sloane / Füredi–Palásti sets. Result 3 sharpens this to K₄, using the exact orchard theorem of Green–Tao. Their §2 contains the triangulation blocker bound b(m) ≥ 2m − 3, and their Prop 9 links colourings and blockers. Result 4 is the specialisation to ℓ = 4, where colour classes are in general position.
- Results 1 and 2 are elementary. We did not find them stated in this form, and they may be folklore.
- Cardinal–Hoffmann: ∃ℝ-completeness of point visibility graph recognition (Thm 7), and point visibility graphs with no grid realisation (Thm 9). Ghosh–Goswami (arXiv 1012.5187) survey the open problems.

## Open questions

1. Is recognition of visibility graphs of sets with no 4 collinear ∃ℝ-hard? Is it NP-hard? For which fixed ℓ, if any, is recognition with no ℓ collinear known to be ∃ℝ-hard?
2. Middle forcing: build graph gadgets that force which point of a collinear triple is the middle. By Result 5, this together with a hardness proof for exact 3-point-line realisability with prescribed betweenness would give hardness of recognition.
3. Is α(V(P)) = o(n) for sets with no 4 collinear? By Result 4 this is weaker than superlinearity of blockers (Pór–Wood Conjecture 3).

## Credits

J. Kára, A. Pór, D. R. Wood; B. Green, T. Tao; S. Burr, B. Grünbaum, N. Sloane; Z. Füredi, I. Palásti; A. Dumitrescu, J. Pach, G. Tóth; R. Pinchasi; J. Matoušek; J. Cardinal, U. Hoffmann; S. K. Ghosh, P. P. Goswami; P. Turán; W. Mantel.
