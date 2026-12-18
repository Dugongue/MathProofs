# Minimal border rank of concise tensors is NP-hard, and how far border rank is from the Nullstellensatz

**Status.** Informal written proofs for review. Not independently audited, not formalised. Theorem 2.2 and Lemma 3.1 of [Concise.md](Concise.md) were re-read once after writing; the other proofs were not re-checked. Several results rest on the unaudited notes of [BorderRankExtensions](../BorderRankExtensions/) and are marked so. No priority claim: the prior-art search was arXiv titles and abstracts, the texts of the papers named below, and web search.

**Relation to earlier work in this repository.** [ConciseUniversality](../ConciseUniversality/) (added 2026-12-15, before this package) already proves NP-hardness of minimal border rank for concise tensors with an identity slice and pairwise-annihilating rank-one slices, over the algebraic closure of every field, together with ∃ℝ-completeness of the real version, an affine section theorem realising arbitrary ideals, and the consequences for the principal component of commuting tuples. Its circuit degeneration lemma ([Corner.md](../ConciseUniversality/Corner.md)) covers the sufficiency half of the criterion in Concise.md. So the concise NP-hardness below is an independent second proof, not a first. What this package adds is the exact two-sided criterion (Concise.md, Theorem 2.2), the zero-tangent obstruction (Proposition 2.4) and the other three notes. This was missed by the search when the package was first published.

**What this is.** Four notes on the exact complexity of the problem BR: given a three-way tensor with rational entries and an integer s, is its complex border rank at most s? Known before: BR is NP-hard ([Hexagon 2612.02001](https://hexagonmath.org/abs/2612.02001v1)), and BR lies in the counting hierarchy as a special case of approximate polynomial satisfiability, APS (preprints arXiv 2610.00644, 2610.42138, 2611.05289, all resting on arXiv 2602.17904). The notes ask where BR sits between those bounds, in particular against HN, feasibility of polynomial systems over the complex numbers.

## Files

| File | Contents |
|---|---|
| [Concise.md](Concise.md) | a square-zero lift from slice spaces to concise cubic tensors, an exact criterion for minimal border rank of the lift, and NP-hardness of minimal border rank on concise tensors |
| [AffineVersusProjective.md](AffineVersusProjective.md) | a line-by-line check of the reduction from projective feasibility to border rank, and what blocks the affine case |
| [FlatteningThreshold.md](FlatteningThreshold.md) | converse reductions when the threshold equals the number of independent slices; a two-sided equivalence on a promise class |
| [ApproximateSatisfiability.md](ApproximateSatisfiability.md) | what a reduction from APS to border rank would need, and why the existing tensor families cannot supply it |

## Selected results

| Result | Status | Where |
|---|---|---|
| **Square-zero lift.** For r independent matrices spanning U, the concise, 1_A-generic (r+1) x (r+1) x (r+1) tensor with slices the identity and the square-zero lifts of U has border rank r+1 if and only if U is a limit of r-dimensional spaces spanned by r+1 rank-one matrices any r of which are independent. | proved | Concise.md, Theorem 2.2 |
| **Minimal border rank is NP-hard on concise n x n x n tensors** (deterministic many-one reduction from graph 3-colourability; an independent second proof, the first being in ConciseUniversality). The hard inputs are 1_A-generic and satisfy the A-Strassen and A-End-closed equations. Equivalently, deciding whether a tuple of commuting square-zero matrices is a limit of simultaneously diagonalisable tuples is NP-hard. | proved modulo the extension theorem and Hilbert-function test of BorderRankExtensions | Concise.md, Theorem 3.2, Corollary 3.4 |
| Projective feasibility of homogeneous forms (degrees in unary) reduces to the same concise problem by a randomised reduction with one-sided error. | proved modulo the same notes | Concise.md, Corollary 3.3 |
| The lift is strictly finer than the threshold test: a slice space with at most r rank-one points, all with zero tangent, lifts outside the minimal border rank locus even when its own border rank is r. | proved | Concise.md, Proposition 2.4 |
| The reduction from projective feasibility to border rank in BorderRankExtensions (sections 1 to 4 of its projective note, with the parts of the extension theorem they use) is correct as written, for degrees given in unary. Its real, p-adic and resultant parts were checked in outline only. | line-by-line check | AffineVersusProjective.md, section 2 |
| Within a fixed input format, no reduction from HN or from APS to border rank can depend continuously on the input coefficients: u x - 1 is solvable exactly when u is nonzero, and the yes-set of border rank is closed. | proved | AffineVersusProjective.md, section 3.1 |
| HN reduces to border rank for systems whose top-degree forms have only the trivial common zero. | proved modulo BorderRankExtensions | AffineVersusProjective.md, section 3.2 |
| A homogeneous integer system with a zero in which one coordinate exceeds S times all the others (S the largest coefficient norm) also vanishes at that coordinate point, so large-constant and repeated-squaring gadgets always create zeros at infinity. | proved | AffineVersusProjective.md, section 3.3 |
| On tensors whose first r-1 slices are given rank-one matrices and whose rank-one section is those r-1 reduced points or which have rank r, border rank at threshold r is many-one equivalent to projective feasibility of quadrics. Approximations of order one suffice there. | proved; the hardness direction modulo BorderRankExtensions | FlatteningThreshold.md, Theorems 3, 6, 8 |
| Two 4 x 3 x 3 tensors with the same ideal of 2 x 2 minors of the slice pencil and different border rank, so that ideal alone does not decide border rank at the flattening threshold. The two tensors differ in a flattening rank, so tests that also read the other flattenings are not excluded. | proved | FlatteningThreshold.md, section 3.1 |
| Smoothability of a finite commutative algebra reduces to border rank at the flattening threshold (multiplication tensor, threshold the dimension). | proved modulo Bläser–Lysikov, arXiv 1606.04253, Corollary 3.3 (statement read, proof not) | FlatteningThreshold.md, section 3.2 |
| Border rank with degeneration order at most q reduces to HN with size polynomial in q. A polynomial bound on the order would put all of border rank in the class of HN. | proved | FlatteningThreshold.md, section 3.3 |
| Tensors with r-1 fixed reduced isolated rank-one slices and one free slice are decided by exact data, so a reduction from APS landing in that class would give a reduction from APS to HN, an open question of arXiv 2610.42138. | proved as an implication; its application to the existing families rests on unaudited claims about them | ApproximateSatisfiability.md, Theorem D, Corollary D' |
| Exact substitution for rank-one free directions, and one direction of its border analogue. | proved | ApproximateSatisfiability.md, Propositions F, F' |

## Open

1. Does HN reduce to border rank? Through the projective family this is equivalent to whether affine feasibility reduces many-one to projective feasibility, which the literature read reports as open (Bürgisser, arXiv 2606.25121; Isik 2016).
2. Does APS reduce to border rank? Not refuted. The remaining lead is approximate completion with rank-one free directions: its hardness, and the converse of Proposition F'.
3. Is minimal border rank on concise tensors in the class of HN? Membership is a closure of circuit spans, so the same gap returns. A deterministic version of the reduction from projective feasibility is also open.
4. Is the degeneration order of border rank polynomially bounded in the format?
5. Binding concise tensors, that is, smoothability of finite algebras given by structure constants: no hardness is known.

## Credits

The slice-space method and the NP-hardness of border rank are from David Ganz, [Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/abs/2612.02001v1). The projective reduction, extension theorem and Hilbert-function test are from [BorderRankExtensions](../BorderRankExtensions/). Outside results used or compared: Jelisiejew–Landsberg–Pal, *Concise tensors of minimal border rank* (arXiv 2205.05713); Jagiełła–Jelisiejew (arXiv 2604.24879); Bläser–Lysikov (arXiv 1606.04253); Bläser–Ikenmeyer–Lysikov–Pandey–Schreyer (arXiv 1911.02534), where the complexity of border rank is stated as unknown; Grenet–Koiran–Portier on the resultant; Balaji–Shirmohammadi–Tavenas–Worrell (arXiv 2610.00644); Agarwal–Hari–Pandey–Shukla (arXiv 2610.42138); Andrews–Garg–Oliveira–Schost (arXiv 2611.05289); Andrews–Garg–Schost (arXiv 2602.17904); Koiran (arXiv 2404.07801). The four 2026 preprints on the counting hierarchy are unrefereed; results depending on them say so.
