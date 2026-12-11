# Empty hexagons in point sets with collinear triples

Status: **informal, not independently audited.**

## The problem

A *k-hole* of a finite planar set P is a k-subset in strictly convex position whose convex hull meets P only in those k points. Abel, Ballinger, Bose, Collette, Dujmović, Hurtado, Kominers, Langerman, Pór and Wood (arXiv 0904.0262, Open Problem at the end of §5) asked: for which ℓ does every sufficiently large set contain ℓ collinear points or a 6-hole? For ℓ = 3 this is the empty hexagon theorem (Gerken; Nicolás). Barát, Dujmović, Joret, Payne, Scharf, Schymura, Valtr and Wood (arXiv 1207.3633, §1) record that "the case k = 6 remains open". We found no later resolution. The first open case is ℓ = 4: **sets with no 4 collinear points, collinear triples allowed.**

At ℓ = 4 everything else is settled: k ≤ 5 by Abel et al. (Theorem 3) and Barát et al. (Theorem 1: 328ℓ² points suffice for a 5-hole); k ≥ 7 fails by Horton's sets, which are in general position and so have no 4 collinear points. Only k = 6 is open.

We do not settle the problem. We prove that a counterexample, if one exists, is confined to a narrow regime: it must have many ordinary lines (it cannot be close to a cubic curve), it must have at least n/30 collinear triples, and its collinear triples cannot all sit at small scale.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Holes on a conic or cubic.** If F is an absolutely irreducible real conic or cubic, A = P ∩ {F = 0} and S = P ∖ {F = 0}, then |A| ≥ 93k(|S| + 28) + 27 forces a k-hole in P. No collinearity hypothesis. | proved |
| 2 | **Curves of degree ≤ 3.** No ℓ collinear and all but s points on a real curve of degree ≤ 3 ⇒ a k-hole once n ≥ s + ℓ − 1 + 93k(s + ℓ + 27) + 27. | proved |
| 3 | **Few ordinary lines ⇒ linear holes.** No ℓ collinear, at most Kn ordinary lines, n ≥ n₀(K, ℓ) ⇒ a k-hole with k ≥ c(K, ℓ) n. | proved modulo Green–Tao, arXiv 1208.4714, Theorem 1.4 |
| 4 | **Slightly more ordinary lines ⇒ unbounded holes.** At most n(log log n)^c ordinary lines ⇒ k-holes for every fixed k once n is large. | proved modulo Green–Tao, Corollary 1.6 |
| 5 | **Counterexamples have many ordinary lines.** Any arbitrarily large family with no 4 collinear and no 6-hole has more than n(log log n)^c ordinary lines. | proved (from 4) |
| 6 | **Few collinear triples ⇒ 6-hole.** Fewer than ⌊n/30⌋ collinear triples ⇒ a 6-hole (and fewer than ⌊n/10⌋ ⇒ a 5-hole). | proved modulo Heule–Scheucher, arXiv 2403.00737, Theorem 1 (h(6) = 30) |
| 7 | **Blow-up stability.** Replacing each point of any set by an arbitrary small cluster (collinear triples or anything else) never destroys a k-hole. | proved |
| 8 | Consequently no counterexample is a fine cluster blow-up of a set containing a 6-hole, e.g. of a general-position set of ≥ 30 points. | proved (from 7) |
| 9 | The statement "N exists for (k, ℓ)" is semi-decidable: counterexample sizes form an initial segment, and each size is one existential sentence over ℝ of polynomial size. | proved |
| — | Does every large set with no 4 collinear points contain a 6-hole? | **open** |

## Relation to projective duality and to the Δ = 3 theorem

- The Δ = 3 theorem (faithful realisability of schemes whose declared lines have exactly 3 points is equivalent to the existential theory of the field) concerns *deciding realisability* of a prescribed pattern, and its hard instances carry undeclared lines with 4 or more points. A no-4-collinear point set has no such lines, and the hexagon question is a Ramsey-type existence statement over all realisable patterns. The theorem therefore gives nothing here. The existential theory of the reals enters only through Result 9, as the cost of certifying one size.
- k-holes are affine, not projective, objects: convexity and emptiness need a chart. A projective transformation that keeps the line at infinity away from conv(P) preserves all holes. Under point–line duality a hole becomes a *band* condition on the dual arrangement, not a face of it; see the companion package `EmptyPolygonsAsBandsUnderDuality`. So the "dual face statement" (k-gon faces in arrangements with only double and triple points) is a different problem, not the dual of this one.
- The orchard side enters through Green–Tao. Sets with the most collinear triples (near n²/6), and more generally all sets with O(n (log log n)^c) ordinary lines, are close to cubic curves, and these have huge holes (Results 3–4). So the hexagon problem at ℓ = 4 lives entirely among sets with superlinearly many ordinary lines and at least n/30 triples.

## Prior art and credits

- The chord argument of Result 1 adapts the cubic-container method of S. Sarkar (arXiv 2605.00918, Theorems 1.2, 6.1, 1.3), which yields large *visible cliques* on cubic curves and for sets with few ordinary lines. A k-hole gives k pairwise visible points, so Result 3 implies the linear-clique conclusion of Sarkar's Theorem 1.3; Sarkar's clique *cover* is stronger in another direction. We have not found holes on cubics stated in the literature.
- B. Green and T. Tao, *On sets defining few ordinary lines* (arXiv 1208.4714), Theorem 1.4 and Corollary 1.6.
- M. J. H. Heule and M. Scheucher, *Happy ending: an empty hexagon in every set of 30 points* (arXiv 2403.00737), Theorem 1; formal verification arXiv 2403.17370. Harborth (1978): h(5) = 10.
- Big-line-big-clique (6, 4) is now known without 6-holes: É. Bonnet (arXiv 2608.19468) and S. Cambie (arXiv 2609.21035, N(4, 6) ≤ 880). Abel et al. had noted that a positive answer to the 6-hole question at ℓ would give this case. The hole question is open in its own right.

## Open questions

1. The main question at ℓ = 4. Results 5 and 6 bound a counterexample's number T of collinear triples: ⌊n/30⌋ ≤ T < (n(n−1)/2 − n(log log n)^c)/3 for large n. Can the lower bound n/30 be raised to n^{1+δ}? Can the Green–Tao input be pushed to o(n²) ordinary lines (their own remark after Corollary 1.6)? Either step would shrink the regime further.
2. The least N with "no 4 collinear and N points ⇒ 5-hole": at least 10 (Harborth's 9-point general-position examples; also the 3 × 3 grid) and at most 5248 (Barát et al.). Is it 10?
3. A quantitative Theorem 7 (an explicit ε in terms of the geometry of H) would make Corollary 8 intrinsic.
4. Holes on curves of degree ≥ 4. The chord argument fails because a chord line can meet other arcs twice; Sarkar uses Elekes–Szabó for cliques in that case. Do bounded-degree irreducible curves always give large holes when no ℓ points are collinear?

## Credits

Informal mathematics. Uses the published theorems named above, each with the theorem number checked in the source.
