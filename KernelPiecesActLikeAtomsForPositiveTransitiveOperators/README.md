# Kernel pieces act like atoms for positive transitive operators

Status: written proof, not independently audited.

P. Tradacete (Hexagon 2612.00658) built a positive quasinilpotent operator on L²[0,1] for which every nonzero vector is cyclic. Our packages extended this to every separable rearrangement-invariant space with one operator, and showed that an atom forbids quasinilpotent examples. Three questions were left open: ℓ² and L²[0,1] ⊕ ℂ, non-symmetric atomless lattices, and a kernel-operator version.

This package settles the kernel-operator question in the negative for every quasinilpotent mechanism. On any order continuous Banach function space, a piece of kernel operator in some power of T does exactly what an atom does. It forces a rank-one minorant T^N ≥ c·1_A ⊗ 1_B. Through that minorant it gives a uniform positive lower bound for the local spectral radius at every positive vector, and, for transitive T, r_ess(T) = r(T) > 0. So positive transitive operators split into two classes. Either every power is diffuse (orthogonal to all kernel operators), which is the class Tradacete's mechanism lives in. Or T is of "atomic type", with the same necessary conditions as on ℓᵖ. A kernel version of Tradacete's theorem is therefore exactly as hard as the ℓ² question. Two smaller results come along. First, adding a positive finite-rank or Hilbert–Schmidt operator to a quasinilpotent positive operator never gives a transitive one. Second, weighted spaces with any weight, doubling or not, are already covered by the rearrangement-invariant theorem after a change of measure.

## Main results

**Theorem 1 (dichotomy).** Let X be an order continuous Banach function space over a σ-finite measure (atoms allowed), dim X ≥ 2, and let T ≥ 0 have no nontrivial closed invariant ideal. Exactly one of the following holds.
- (D) Every power Tᵐ is diffuse.
- (K) Some power dominates a nonzero kernel operator. Then T^N ≥ c·1_A ⊗ 1_B for some N, some c > 0 and some sets A, B of positive measure, and there is ρ₀ > 0 with liminf ‖Tⁿx‖^{1/n} ≥ ρ₀ for every x > 0. If T is transitive and X is infinite-dimensional, then also r_ess(T) = r(T) ≥ ρ₀.

If the measure has an atom, (K) always holds.

**Corollary 2.** Every positive quasinilpotent transitive operator (Tradacete's, and ours on Lᵖ and on rearrangement-invariant spaces) has all powers diffuse. A positive transitive kernel operator on an infinite-dimensional space, Lᵖ[0,1] included, satisfies r_ess = r > 0, is nowhere locally quasinilpotent on the positive cone, and is not Riesz, power-compact, or quasinilpotent plus compact.

**Corollary 3.** If Q ≥ 0 has r_ess(Q) = 0 and C ≥ 0 is a nonzero compact operator dominating a nonzero kernel operator (positive finite-rank, positive Hilbert–Schmidt), then Q + C has a nontrivial closed invariant subspace.

**Proposition 4.** For every σ-finite measure with separable atomless measure algebra there is one positive operator that is a quasinilpotent contraction with every nonzero vector cyclic on every rearrangement-invariant space over that measure with absolutely continuous norm. Multiplicative weights Y_w = {f : fw ∈ Y} transfer by conjugation.

## Results

| Statement | Status |
| --- | --- |
| Proposition 1.2: a kernel piece in a power forces T^N ≥ c·1_A ⊗ 1_B (ideal-irreducible T) | PROVED |
| Theorem 2.1: uniform lower bound ρ₀ > 0 for local spectral radii on X₊ ∖ {0} | PROVED |
| Theorem 3.1: dichotomy (D)/(K); atoms force (K) | PROVED |
| Corollary 3.2: quasinilpotent transitive positive operators are purely diffuse in all powers | PROVED |
| Corollary 3.3: kernel version must have r_ess = r > 0 (answers the kernel question negatively for every quasinilpotent construction) | PROVED |
| Corollary 3.4: positive quasinilpotent + positive compact kernel piece is never transitive (atomless analogue of the atom-coupling no-go) | PROVED |
| Proposition 4.1–4.2: every r.i. space over every separable atomless σ-finite measure, and all multiplicatively weighted versions | PROVED (transfer) |
| Existence of a positive transitive kernel operator on L²[0,1] | OPEN, equivalent in kind to ℓ² (same necessary conditions) |
| ℓ², L²[0,1] ⊕ ℂ | OPEN |
| Mixed norm Lᵖ(L^q), Lᵖ ⊕ L^q (p ≠ q) | OPEN; any quasinilpotent example must be purely diffuse, and for Lᵖ ⊕ L^q must contain a diffuse Lᵖ-improving coupling, which exists (Cantor–Lebesgue convolution) |

Proofs: [Proof.md](Proof.md).

## Relation to the literature

- The special case "positive quasinilpotent kernel operator on Lᵖ ⇒ invariant ideal" is the Ando–Krieger theorem. Drnovšek (Publ. Math. Debrecen, 2001) extended it to semigroups. Positivity of r(T) for ideal-irreducible operators dominating compact or kernel pieces is in the circle of de Pagter (Math. Z. 192, 1986) and Abramovich–Aliprantis–Burkinshaw (Math. Z. 211, 1992; J. Funct. Anal. 124, 1994). We expect r(T) > 0 in Theorem 1(K) to be known, and claim no priority for it. What we add: the uniform local bound with an elementary proof (no Lomonosov-type theorem), the unification with the atom obstruction, and its consequences for transitive operators. The main consequence is the answer to the kernel-operator question left open by *OnePositiveTransitiveOperatorForAllRearrangementInvariantSpaces*.
- *AtomObstructionsForPositiveTransitiveOperators*: its Theorems B and C and Corollary D1 become the atomic instance of Theorem 1 and Corollary 3.
- The natural classes named for ℓ² (quasinilpotent; r_ess = 0; compact-friendly) are settled as follows. The first two are impossible. The third is no restriction: on ℓᵖ every positive transitive operator is compact-friendly, since by the atom dichotomy a power dominates a positive rank-one operator. So none of these classes can contain an ℓ² example, apart from compact-friendly, which contains all of them.

## Open questions

1. Is there a positive transitive kernel operator on L²[0,1]? It must satisfy the ℓ²-type conditions of Corollary 2. Does an ℓ² example produce one, or conversely?
2. ℓ² and L²[0,1] ⊕ ℂ (unchanged).
3. Lᵖ ⊕ L^q and Lᵖ(L^q), p ≠ q: build a quasinilpotent example from diffuse Lᵖ-improving operators, or show the cell construction cannot be made to work there.

## Score

4/10. It is a clean structural theorem that closes the kernel-operator question for every quasinilpotent mechanism and unifies the atomic and kernel obstructions. The core spectral-radius statement is in a well-studied circle (Ando–Krieger, de Pagter), and the hard cases ℓ² and L² ⊕ ℂ are untouched. Proposed Top-40 rank: below the bar (about 45).

## Credits

- P. Tradacete, *A positive operator on L²[0,1] without nontrivial closed invariant subspaces*, Hexagon 2612.00658.
- *A counterexample to the invariant subspace problem on ℓ²*, Hexagon 2612.00240; expositions by C. Badea (Hexagon 2612.00458) and S. Nayak (Hexagon 2612.00541).
- T. Ando; M. Krieger; R. Drnovšek (Publ. Math. Debrecen, 2001); B. de Pagter (Math. Z. 192, 1986); Y. A. Abramovich, C. D. Aliprantis, O. Burkinshaw.
- A. C. Zaanen, *Riesz Spaces II* (kernel operators form a band; Köthe duals); H. H. Schaefer, *Banach Lattices and Positive Operators*; C. Bennett and R. Sharpley, *Interpolation of Operators*.
- M. Christ, Lᵖ-improving property of Cantor–Lebesgue measures (Rev. Mat. Iberoam., 1985).
