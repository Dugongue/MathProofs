# Stellar certificates for graphs in the plane: proofs

**Status: written proof, not independently audited.**

## 0. Setting

This package continues StellarCertificatesForPLProblems. That package shows (Theorem 1 there, from Hexagon 2612.00685, Theorem 1.1) that a finite complex K PL-embeds in ℝᵈ iff there are stellar sequences turning K into K′ and the d-simplex Δᵈ into D′ with K′ isomorphic to a subcomplex of D′. The *certificate length* is the total number of stellar moves. For d ≥ 5 its worst case is not computably bounded. This package treats the smallest nontrivial case, graphs in the plane, and gives an explicit elementary bound.

We use geometric stellar subdivision: subdividing a simplex σ of a geometric complex at a point x of its relative interior. Its combinatorial type is the abstract stellar subdivision at σ and does not depend on x (StellarCertificatesForPLProblems, "Abstract stellar moves"). So every geometric sequence below is a certificate.

In dimension 2 the moves are:

- *face move*: a new vertex in an open triangle, joined to its three corners;
- *edge move*: a new vertex x in an open edge ab, joined to the opposite vertex of each triangle containing ab.

## 1. Theorem

**Theorem 1.** Let K be a planar graph, viewed as a 1-dimensional simplicial complex, with n vertices and m edges. Then K has a stellar certificate for embeddability in ℝ² of length at most

 n + 2(3n + 3)(2^m − 1) = 2^{O(n)}.

Moreover, K′ is obtained from K by edge subdivisions only, and D′ from Δ² by at most n face or edge moves followed by edge moves.

*Proof.* By Fáry's theorem, K has a straight-line embedding. Scale it into the interior of a triangle Δ ⊂ ℝ², so the edges are segments s_1, …, s_m that meet only at common endpoints. We build D′ in two phases.

*Phase 1 (vertices).* Insert the vertices of K one at a time. If a vertex lies in an open triangle, use a face move; if it lies in an open edge, use an edge move; if it is already a vertex, do nothing. At most n moves.

*Lines.* Every edge of the current triangulation is a straight segment. Call a *line* a maximal straight segment that is a union of edges of the current triangulation and that does not lie on a segment s_i already inserted. Subdividing an edge does not create a new line: its two halves stay on the same line. Let L_j be the number of lines before s_{j+1} is inserted. The three sides of Δ are lines that are never crossed, since everything happens in the interior. A face move creates 3 new lines and an edge move creates 2, so L_0 ≤ 3 + 3n.

*Phase 2 (edges).* Insert s_1, s_2, … in turn. Suppose s = s_{j+1} goes from p to q. Walk along s from p. At each stage we stand at a vertex P on s and look at the open piece of s leaving P. Exactly one of the following holds.

1. The piece runs along an existing edge Pv. Then v ∈ s, and we continue from v.
2. The piece enters an open triangle t containing P. Then t = P ∗ e for the opposite edge e, and s leaves t through e. It cannot leave through a vertex of e, by the observation on vertices below. Let x = s ∩ e, and apply the edge move at x. The triangle P ∗ e becomes P ∗ (half of e) twice, so Px is an edge along s. We continue from x.

*Vertices on s.* Every vertex of the current triangulation is a corner of Δ, a vertex of K, or a crossing point created while inserting an earlier segment s_i, and that point lies in the interior of s_i. Since the s_i meet only at endpoints, no vertex other than p and q lies on s. So case 1 occurs only with v = q, and case 2 never meets a vertex of e.

*Counting moves.* Each move in case 2 happens at a point where s crosses the interior of an edge transversally. That edge lies on some line λ, and λ is not a side of Δ. It is not part of an inserted segment, because segments do not cross. Two distinct straight segments meet transversally at most once, so s makes at most one move on each line. Hence the number c_{j+1} of moves for s satisfies c_{j+1} ≤ L_j − 3.

An edge move at x on the line λ keeps λ as one line. It adds the edge Px, which lies on s and so is not a line, and the edge xc to the opposite vertex c of the triangle beyond. That is at most one new line. So L_{j+1} ≤ L_j + c_{j+1} ≤ 2L_j, and L_j ≤ (3n + 3)·2^j. The D-side moves therefore number at most n + Σ_{j<m} L_j ≤ n + (3n + 3)(2^m − 1).

*K side.* After all insertions, every s_i is the union of the edges joining consecutive points among p, the crossing points created for s_i, and q. No later move puts a vertex on s_i: later segments do not meet it, and later moves happen only at points of later segments. Let K′ be obtained from K by subdividing each edge s_i at its c_i crossing points. These are c_i edge moves on K. Then the vertices of K and the crossing points span a subcomplex of D′ isomorphic to K′. The K-side moves number Σ c_i ≤ (3n + 3)(2^m − 1).

Adding the two sides gives the bound. For a simple planar graph m ≤ 3n − 6, so the bound is 2^{O(n)}. ∎

**Remarks.**

1. The bound is elementary. This answers, for (k, d) = (1, 2), the question in StellarCertificatesForPLProblems whether certificate lengths in low dimensions are bounded by an elementary function. The trivial lower bound is n − 3 on the D side: D′ needs n vertices.
2. Dimension 1 (complexes in ℝ¹) is trivial. A complex embeds iff it is a disjoint union of paths and points, and Δ¹ subdivided into a path on N vertices (N − 2 edge moves) contains any such complex with N vertices, counting the gaps. So the length is linear.
3. *Where the argument stops in higher dimension.* The same walk works for graphs in ℝᵈ with straight segments, but there a segment may leave a simplex through a lower-dimensional face. The stellar move at an edge of a 3-complex creates as many new simplices as the edge has incident tetrahedra, so the doubling recurrence becomes T_{j+1} ≤ T_j + c·T_j². A general-position argument, keeping all exit points in open (d−1)-faces, would restore L_{j+1} ≤ (1 + d(d−1))L_j and an exponential bound for graphs in every ℝᵈ, d ≥ 3. That genericity step was not written out, so it is not claimed.

## 2. Open

- A polynomial bound for planar graphs. The doubling of lines is an artefact of inserting segments in an arbitrary order.
- 2-complexes in ℝ³ and ℝ⁴. Embeddability of 2-complexes in ℝ³ is decidable (Matoušek–Sedgwick–Tancer–Wagner), so the certificate length is computably bounded there, but no explicit or elementary bound is known to me.
- Explicit lower bounds, for example via the arithmetic reductions, in the undecidable range.

## References

- Hexagon 2612.00685, S. D. Kominers, *Making piecewise linear maps simplicial via stellar subdivision* (via the companion package, Theorem 1 there).
- I. Fáry, On straight line representation of planar graphs, Acta Sci. Math. (Szeged) 11 (1948).
- J. Matoušek, E. Sedgwick, M. Tancer, U. Wagner, Embeddability in the 3-sphere is decidable, J. ACM 65 (2018).
