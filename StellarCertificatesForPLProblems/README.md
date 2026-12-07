# Stellar certificates for PL embedding and PL homeomorphism

Status: written proof, not independently audited.

| Result | Statement | Condition |
| --- | --- | --- |
| Theorem 1 | A finite complex K PL-embeds in ℝᵈ iff some iterated stellar subdivision of K is isomorphic to a subcomplex of some iterated stellar subdivision of the d-simplex. The certificate is purely combinatorial. | Hexagon 2612.00685, Theorem 1.1. Alternatively, the Adiprasito–Pak common stellar refinement theorem. |
| Theorem 2 | For d ≥ 5, the least length of such a certificate for embeddable (d−1)-complexes with n simplices is not bounded by any computable function of n. The same holds wherever k-complex embeddability in ℝᵈ is undecidable. | Theorem 1 together with Matoušek–Tancer–Wagner undecidability. |
| Theorem 3 | Polyhedra |K| ≅_PL |L| iff K and L have isomorphic iterated stellar subdivisions. This is Alexander's conjecture. | Adiprasito–Pak; reproved from 2612.00685. |
| Theorem 4 | The number of stellar moves (on both sides) needed to make a triangulated PL m-sphere (m ≥ 5) and the boundary of the (m+1)-simplex isomorphic is not computably bounded in the number of simplices. | Theorem 3 together with Novikov's undecidability of Sᵐ recognition. |

Proofs: [Proof.md](Proof.md).

## Context
Undecidability results for PL embeddability, including reductions from Hilbert's tenth problem over ℚ in the range ⌈(2d−1)/3⌉ ≤ k ≤ d, d ≥ 8, place "yes" instances behind certificates of unbounded size. Theorem 1 shows that these certificates can always be taken to be stellar on both sides, with no coordinates. Theorem 2 makes their size non-computable in the most rigid certificate format.

## Open questions
- Is there an explicit fast-growing lower bound for the function in Theorem 2, for instance via the arithmetic reductions, of the form "at least the size of the least solution of a Diophantine equation"?
- For d ≤ 4, or for k-complexes in the decidable range, is the stellar certificate length bounded by an elementary function?

## Credits
- S. D. Kominers, *Making piecewise linear maps simplicial via stellar subdivision*, Hexagon 2612.00685. Theorem 1.1 is used as stated. We read its statement, the comparison section and the proof outline, but did not audit them line by line.
- K. Adiprasito and I. Pak (common stellar refinements, Alexander's conjecture). J. Matoušek, M. Tancer and U. Wagner (undecidability of embeddability, d ≥ 5). M. Filakovský, U. Wagner and S. Zhechev (extended undecidable range). S. P. Novikov, and I. A. Volodin, V. E. Kuznetsov and A. T. Fomenko (unrecognizability of S⁵). A. Nabutovsky and S. Weinberger (bistellar analogue).
