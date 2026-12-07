# Stellar certificates for graphs in the plane have elementary length

**Status: written proof, not independently audited.** It uses the stellar certificate theorem of the companion package StellarCertificatesForPLProblems, which rests on Hexagon 2612.00685, Theorem 1.1 (or on Adiprasito–Pak). Here, however, the certificate is built explicitly, so for graphs in the plane that theorem is not needed. Proofs: [Proof.md](Proof.md).

A *stellar certificate* that K embeds in ℝᵈ consists of stellar subdivision sequences K → K′ and Δᵈ → D′ with K′ isomorphic to a subcomplex of D′. Its length is the total number of moves. For d ≥ 5 the worst-case length is not computably bounded (companion package, Theorem 2).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Every planar graph with n vertices and m edges has a stellar certificate for ℝ² of length ≤ n + 2(3n+3)(2^m − 1) = 2^{O(n)}. Only edge moves are used on the graph side, and at most n vertex insertions followed by edge moves on the simplex side. | PROVED |
| 2 | In dimension 1 (complexes in ℝ¹) the certificate length is linear. | PROVED (routine) |
| 3 | For 2-complexes in ℝ³ the length is computably bounded, because embeddability is decidable (Matoušek–Sedgwick–Tancer–Wagner). No explicit bound is given. | remark |

Item 1 answers, for graphs in the plane, the question whether certificate lengths in low dimensions are bounded by an elementary function.

## Idea

Take a straight-line (Fáry) drawing inside the triangle. Insert the vertices, then walk along each edge segment. Each time the segment crosses an existing edge, apply the edge stellar move at the crossing point. The crossing point then becomes adjacent to the previous point on the segment. Each move creates at most one new straight "line" that later segments can cross, and a segment crosses each line at most once. So the number of lines at most doubles per inserted edge.

## Open

- A polynomial bound for planar graphs.
- Graphs in ℝᵈ, d ≥ 3: the same walk gives an exponential bound once a general-position step is written out (sketched, not claimed).
- Explicit bounds for 2-complexes in ℝ³ and ℝ⁴, and explicit lower bounds anywhere.

## Credits

- Hexagon 2612.00685, S. D. Kominers, *Making piecewise linear maps simplicial via stellar subdivision*.
- Published: I. Fáry (straight-line drawings); J. Matoušek, E. Sedgwick, M. Tancer, U. Wagner (decidability in ℝ³); K. Adiprasito, I. Pak (stellar refinements).
