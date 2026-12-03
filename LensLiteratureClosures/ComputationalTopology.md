# Computational topology: two literature questions reduced to rational points

**Summary.** Counting homotopy classes of maps into even spheres, Vokřínek's Problem D, is computable below source dimension 4n. From dimension 4n on, it has exactly the difficulty of deciding rational points on projective varieties over ℚ. Computing the ℤ/2-index exactly is at least that hard, already on free 4m-dimensional complexes where the index is known to take one of two values.

**Status:** Written proofs, not independently audited.

Throughout, PROJ is the following problem: given homogeneous integral polynomials, decide whether they have a common nontrivial rational zero. No algorithm for it is known. Via the Veronese re-embedding, PROJ is Turing-equivalent to the same question for systems of quadratic forms (QF), and PROJ reduces to Hilbert's tenth problem over ℚ.

## 1. Problem D for spheres

**Source.** L. Vokřínek, *Algorithmic aspects of topological problems*, habilitation thesis, Masaryk University, 2017, §4. Problem D asks to compute [X,Y], meaning its number of elements, for finite X and simply connected Y. The thesis says: "We do not know of the exact status of Problem D in general." Later work: Manin (arXiv:2007.10632) computes [X,Y] when Y is rationally an H-space. Filakovský–Vokřínek (arXiv:2104.10152) handle the stable range. We found no resolution.

**Theorem 1.** Fix n ≥ 1.
- (a) [X,S^{2n}] is infinite iff H^{4n−1}(X;ℚ) ≠ 0, or some nonzero u ∈ H^{2n}(X;ℚ) has u∪u = 0. When the set is finite, its cardinality is computable.
- (b) Consequently, X ↦ |[X,S^{2n}]| is computable iff PROJ is decidable. Restricted to dim X ≤ 4n−1 it is computable. Restricted to dim X = 4n it is already PROJ-hard.

**Proof sketch.**
- **Rational classes.** The minimal model of S^{2n} is Λ(x,y) with dy = x². Rational classes of maps are pairs (u,w) with u² = 0. The fibre over u is H^{4n−1}(X;ℚ)/(2u∪H^{2n−1}(X;ℚ)). By Sullivan, [X,S^{2n}] → [X,S^{2n}_ℚ] is finite-to-one.
- **Realizing multiples.** If u is integral and u² is torsion, some multiple Nu is realized by a map. Run obstruction theory with degree-M postcompositions: by Hilton's formula, a suitable M kills every torsion obstruction and multiplies the free part by M². Postcomposing with degree-k maps then realizes Nku for every k.
- **Proof of (a).** Infinitely many realized rational classes appear exactly in the two cases stated. Otherwise every realized u is torsion and the rational image is a point. The set is then finite. Enumerate the finitely many Postnikov lifts and identify homotopic ones with the Filakovský–Vokřínek homotopy test.
- **Lower bound in (b).** Encode integral quadratic forms Q_j by X = ⋁S^{2n} with 4n-cells attached along Σ2q_{il}[ι_i,ι_l] + Σq_{ii}[ι_i,ι_i]. Then u² = 0 iff all Q_j(u) = 0, and H^{4n−1}(X) = 0.

**Rating.** PARTIAL: an exact answer for all spheres. Odd spheres are computable by Manin's theorem. Confidence 85%. The step to check first is the realization of multiples.

**Credits.** Vokřínek (problem statement). Čadek, Krčál, Matoušek, Sergeraert, Vokřínek and Wagner (Postnikov stages). Filakovský–Vokřínek (homotopy testing). Manin. Sullivan.

## 2. The ℤ/2-index

**Source.** L. Vokřínek, *Decidability of the extension problem for maps into odd-dimensional spheres*, Discrete Comput. Geom. 57 (2017), arXiv:1401.3758, §1: "it is possible to narrow ind X down to two possible values."

**Theorem 2.** Fix m ≥ 1. There is a computable family of free simplicial ℤ/2-complexes of dimension 4m, each with ind X ∈ {2m, 2m+1}. On this family, deciding whether ind X = 2m is Turing-equivalent to the following problem: do given integral quadratic forms Q_j(c,a) have a common integer zero with c odd? This is the quadratic case of Hilbert's tenth problem over ℤ_(2), and QF reduces to it. Exact index computation is therefore PROJ-hard. The bound is sharp: Čadek–Krčál–Vokřínek (arXiv:1307.6444) decide the existence of an equivariant map into S^{2m} whenever dim X ≤ 4m−1.

**Proof sketch.**
- **Construction.** Take the antipodal S^{2m} and attach free orbits of 2m-spheres S_i, σS_i. Then attach free orbits of 4m-cells along Σλ_{il}[ι_i,ι_l].
- **Maps on the 2m-skeleton.** An equivariant map has odd degree c on the base sphere and degrees a_i, −a_i on the attached copies.
- **Extension over the 4m-cells.** The composite with an attaching map is Q_j(c,a)[ι,ι], and [ι,ι] has infinite order.
- **Bounds on the index.** Borsuk–Ulam gives ind X ≥ 2m. Mapping the base sphere to the equator of S^{2m+1} gives ind X ≤ 2m+1.

**Rating.** PARTIAL: hardness and a sharp threshold. Confidence 80%.

**Credits.** Vokřínek. Čadek–Krčál–Vokřínek. Matoušek's *Using the Borsuk–Ulam theorem* (the index).

## Already settled elsewhere (not counted)
- **ROB-SAT on boxes**, Franek–Krčál (arXiv:1402.0858). With equations only, the problem reduces to a nullhomotopy test and is decidable by Filakovský–Vokřínek. See also ../ManinLensFallout.
- **Representatives of homotopy group generators**, asked in arXiv:1211.3093. Solved by Filakovský–Franek–Wagner–Zhechev (arXiv:1706.00380).
- **Metastable entries of the Matoušek–Tancer–Wagner table.** Solved by Čadek–Krčál–Vokřínek.

## No-gos and open questions
- **Targets with positive weights.** Mapping problems into such targets are projective in nature: dilations act on the set of realized classes. Unconditional undecidability of Problem D needs either a target without positive weights or the undecidability of PROJ.
- **Polynomial-time homotopy testing into even spheres** in fixed dimension is open. The path-space Mal'tsev method used for odd spheres in ../ManinExtensionReach needs a fibre with finite homotopy groups, and for even spheres the fibre has π_{4n−1} infinite.
- **Open: Franek–Krčál Problem 1.2** on the triviality of well groups (arXiv:1501.03641).
- **Open: subdivision complexity of explicit embeddings** in the metastable range.
