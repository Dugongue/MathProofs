# Concise minimal border rank: consequences for commuting matrices, Hilbert schemes, finite fields and geometric complexity theory

**Status.** Informal written proofs for review. Not independently audited, not formalised; none of the proofs was re-checked after writing. Most results take as input the NP-hardness of minimal border rank on concise square-zero tensors, proved in [ConciseUniversality](../ConciseUniversality/) and independently in [MinimalBorderRankOfConciseTensorsIsNPHard](../MinimalBorderRankOfConciseTensorsIsNPHard/). Both are unaudited, and results resting on them are marked "modulo the hardness input".

**Setting.** A concise tensor in C^n ⊗ C^n ⊗ C^n has border rank at least n; it has *minimal border rank* if equality holds. The hard class consists of tensors with one identity slice and the other slices lifted to square-zero block matrices from a space of rectangular matrices. Equivalently, it consists of tuples of commuting matrices with all pairwise products zero, and the question becomes whether a tuple lies in the principal component (the closure of the simultaneously diagonalisable tuples). This package takes that hardness theorem as given and works out what follows.

## Files

| File | Contents |
|---|---|
| [CoreTheorem.md](CoreTheorem.md) | the theorem in its strongest form: every characteristic, finite fields, a simpler gadget, the degree-bounded version, the gap to an exact complexity class |
| [CommutingMatricesAndQuot.md](CommutingMatricesAndQuot.md) | square-zero modules in every format, pairs and triples, quadruples, obstructions to reducing the number of matrices, Quot schemes of points |
| [AlgebrasAndHilbertSchemes.md](AlgebrasAndHilbertSchemes.md) | idealization, the nested Hilbert scheme, smoothability of finite algebras, the Gorenstein and cubic-form side |
| [GeometricComplexityBarriers.md](GeometricComplexityBarriers.md) | conditional and unconditional limits on equations, rank methods and occurrence obstructions for the minimal border rank locus |

## Selected results

| Result | Status | Where |
|---|---|---|
| **Every characteristic.** The exact criterion holds over every algebraically closed field: the square-zero lift of a slice space has minimal border rank iff the space is a Zariski limit of spans of rank-one circuits. An exact circuit gives an explicit approximation of degree 2 over the prime field. | proved, modulo the classical curve description of border rank | CoreTheorem.md, claims 1–4 |
| **A simpler gadget.** NAE-3SAT as the quadrics z_v² = z_0², (±z ± z ± z)² = z_0²: all zeros have coordinates ±1, so yes-instances are exact circuits. No Veronese step, Hilbert-function test or randomness. | proved modulo the lift lemma of ConciseUniversality | CoreTheorem.md, claim 5 |
| **Finite fields.** Over every field of characteristic ≠ 2, including F_q with q odd, minimal border rank (algebraic definition) on concise tensors is NP-hard. For each fixed approximation degree h ≥ 2 it is **NP-complete over F_q**. | proved modulo the lift lemma | CoreTheorem.md, claim 6 |
| **Degree-bounded version over Q.** With approximation degree ≤ h (fixed or in unary) the problem is NP-hard and lies in the class of Hilbert's Nullstellensatz, hence in AM under GRH. Its yes-set is not closed, so the continuity obstruction to Nullstellensatz-hardness does not apply to it. | proved modulo the lift lemma and Koiran's theorem | CoreTheorem.md, claims 7, 12 |
| **Square-zero modules in every format.** A square-zero tuple is in the principal component iff its slice space lies in a limit of spans of v+w rank-one matrices summing to zero. | proved | CommutingMatricesAndQuot.md, claim 1 |
| **Few matrices.** Every square-zero pair is principal (characteristic-free). Every square-zero triple is principal when v = w, \|v−w\| = 1 or max ≥ 2·min. A generic square-zero quadruple with v = w ≥ 6 is not principal. | proved | CommutingMatricesAndQuot.md, claims 3–5 |
| **Obstructions to reducing the number of matrices.** Membership depends only on the unital algebra the tuple generates. Principality does not pass to direct summands, even zero ones: a non-principal (2,2) square-zero quadruple becomes principal after adding a one-dimensional zero summand. | proved | CommutingMatricesAndQuot.md, claims 6, 7 |
| **Quot schemes.** Deciding whether a point of Quot^d_r(A^m) lies in the principal component is NP-hard (m and r growing). | proved modulo the hardness input and two statements of Jelisiejew–Šivic (proofs not checked) | CommutingMatricesAndQuot.md, claim 9 |
| **Nested Hilbert scheme.** For the idealization A = (C ⊕ U) ⋉ M of the square-zero module, the pair (A, M) is a limit of pairs (C^{2n}, n-dimensional ideal) iff M is principal. So membership in the principal component of the nested Hilbert scheme Hilb^(n,2n) is NP-hard. The comparison with the nested Hilbert scheme itself is sketched. | proved modulo the hardness input | AlgebrasAndHilbertSchemes.md, claim 2 |
| **Half of algebra smoothability.** Principal module ⇒ smoothable idealization. Hence every yes-instance maps to a smoothable cube-zero local algebra, and further to a smoothable Gorenstein algebra and a cubic form of minimal border Waring rank. | proved | AlgebrasAndHilbertSchemes.md, claims 3, 4, 8 |
| **Cubic forms.** For concise 1-generic cubics: border Waring rank n ⇔ border rank n ⇔ a canonical Frobenius algebra is smoothable. | proved modulo Bläser–Lysikov, Corollary 3.3 | AlgebrasAndHilbertSchemes.md, claim 7 |
| **Barrier for equations.** If coNP ⊄ MA, then for every polynomial s and infinitely many q there are binary concise 1_A-generic tensors outside the minimal border rank locus, satisfying the Strassen, End-closed and 111-equations, with no separating equation of circuit size ≤ s(q). This holds in every characteristic, and likewise for the principal component of commuting tuples. | proved modulo the hardness input | GeometricComplexityBarriers.md, claims 2–5 |
| **No complete set of small equations.** If polynomially many polynomial-size equations or rank tests (Koszul–Young flattenings included) cut out the locus on this class, then NP ⊆ P/poly. So the 111-equations cannot be completed by such a family unless NP ⊆ P/poly. | proved modulo the hardness input | GeometricComplexityBarriers.md, claims 6–8 |
| **Unconditional degree and GCT obstructions.** For q = 9025(k+1)(k+2)+2, the 111-equations plus all equations of degree < 2^k do not cut out the locus on concise 1_A-generic tensors. No multiplicity or occurrence obstruction of degree < 2^k separates the corresponding orbit closure. | proved modulo the one-entry theorem of ConciseUniversality | GeometricComplexityBarriers.md, claims 9, 10 |

## What does not follow

- Nothing for fixed explicit families such as matrix multiplication or determinant versus permanent: their border rank question is a tally language, so NP-hardness would give P = NP by Mahaney's theorem.
- Nothing directly for ω or for smoothability of algebras: the hard tensors are module tensors over the smoothable algebra k ⊕ N with N² = 0.
- Hardness for single instances via the section theorem: impossible by any reduction continuous in the input coefficients.
- Deterministic hardness from projective feasibility is not new here; it is in ConciseUniversality, Hardness §1.

## Open, most promising first

1. **Smoothability of finite algebras.** Does a smoothable idealization force a principal module, at least on the hard no-instances? A yes would make smoothability of finite commutative algebras (points of the Hilbert scheme of points) NP-hard. No complexity result for smoothability was found in the literature.
2. **Four commuting matrices.** Is principal-component membership NP-hard for square-zero quadruples with v, w growing? It is a four-slice tensor problem and the class is nontrivial. A yes gives hardness for commuting quadruples and for Quot schemes of A^4.
3. **Exact class.** Is the degree-bounded problem Nullstellensatz-hard, or is the approximation degree polynomially bounded on the class? Either answer pins the problem between projective feasibility and approximate polynomial satisfiability.
4. **Degree of separating equations.** Do the non-colourable instances have separating equations of degree polynomial in q? A no gives an unconditional exponential-degree bound on an NP-hard family.
5. The remaining square-zero triples (2 ≤ \|w−v\| < min(v,w); first open size (4,7)); characteristic 2 over F_2.

## Credits

Built on David Ganz, [Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/abs/2612.02001v1), and on the repository packages ConciseUniversality, MinimalBorderRankOfConciseTensorsIsNPHard and BorderRankExtensions. Outside results used: Jelisiejew–Landsberg–Pal (arXiv 2205.05713); Jelisiejew–Šivic, *Components and singularities of Quot schemes and varieties of commuting matrices* (arXiv 2106.13137); Bläser–Lysikov (arXiv 1606.04253); Bläser–Ikenmeyer–Lysikov–Pandey–Schreyer (arXiv 1911.02534); Cartwright–Erman–Velasco–Viray; Efremenko–Garg–Oliveira–Wigderson (arXiv 1710.09502); Ganesh–Koiran–Oliveira (arXiv 2608.10179, preprint); Koiran on HN in AM under GRH; Mahaney; Motzkin–Taussky; Guralnick; Šivic. Each file lists which statements and proofs were read.
