# Manin's bilinear problem over fields and function rings

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

Manin's bilinear problem (integer coefficients, integer right sides, no named vectors) is undecidable over Z for every fixed nonzero B. What is its exact complexity when the unknowns range over other rings: C, ℝ, finite fields, polynomial rings, entire functions, continuous functions?

| # | Statement | Status |
|---|---|---|
| 1.2 | Over a field k of characteristic 0: polynomial systems over the centre C ⊗ k reduce to B-systems over k, and B-systems over k are ≡_p polynomial systems over k as soon as one residue field of the centre embeds in k | PROVED |
| 2.1 | For every nonzero B and every nonzero commutative C-algebra R (C[z], C[[z]], C(z), meromorphic functions, O(C), C^ω, C^∞, C(C,C), C(X)): B-systems over R are the same set as over C, and ≡_p Hilbert's Nullstellensatz problem HN. So decidable, NP-hard, in PSPACE | PROVED |
| 2.1' | ... and in AM | PROVED from the announced ExtendedRiemannHypothesis (via Koiran) |
| 2.2 | Allowing the coefficient z: over C[z] Σ⁰₁-complete (Denef); over O(C) equivalent to the open Hilbert tenth problem for entire functions | PROVED from KNOWN |
| 3.1 | Over ℝ: HN ≤ B-systems ≤ ∃R for every B; ∃R-complete when the centre has a real place; ≡ HN for imaginary quadratic multiplication maps; the complex-only general case OPEN | PROVED / OPEN |
| 4.1 | Over F_q: NP-complete (KNOWN); every F_q-algebra with an F_q-point (F_q[t], …) gives the same set; with the coefficient t, Σ⁰₁-complete; over F̄_p-algebras ≡ HN_p; counts = |Aut|·q^ρ·#SAT on compiled instances; counts ≡ [right sides 0] mod q − 1, so no parsimonious reduction for q ≥ 3 unless NP ⊆ RP; exact parsimony for q = 2, B = uv | PROVED |

## Idea

The coefficient-only language cannot name any element of the ring beyond the integers. Any two rings with homomorphisms both ways therefore have the same solvable B-systems, and over any complex algebra a solution can be pushed to a residue field and then, by the Nullstellensatz, back to Q̄. In the other direction the frame-and-centre compiler of the source proof reduces polynomial systems over the centre C ⊗ k; a residue field of the centre that embeds in k closes the loop.

## Known versus new

KNOWN and cited: Hilbert's Nullstellensatz problem (NP-hard, PSPACE, AM under GRH by Koiran, counting hierarchy by Andrews–Garg–Schost); ∃R-completeness of real polynomial feasibility (Schaefer); Denef's undecidability over polynomial rings (characteristic 0 and p); NP-completeness for finite value modules (Top10CrossoverProofs/BilinearComplexityTrichotomy). Not found in the literature or in this repository: the collapse of Manin's problem over all complex algebras to HN, the archimedean-place dependence over ℝ, and the counting and parity statements over F_q. Most are short consequences of the source compiler.

## Weakest step

Koiran's AM theorem, quoted, for the AM bound; the identification of its hypothesis with the announced ExtendedRiemannHypothesis.Statement (GRH for all Dedekind zeta functions). Everything else is elementary given the frame-and-centre compiler.

## Open questions

1. Over ℝ, if no residue field of the centre has a real place, is the problem always ≡_p HN? The obstruction: the centre then contains a copy of C, but the target W need not carry a compatible complex structure.
2. Over F_q(t), Q(t), C(t)-type fields without a point, and over number fields (residue fields of the centre of degree ≥ 2 that do not embed): exact degrees.
3. The entire-function problem with coefficient z (Theorem 2.2(b)).

## Credits

F. Manin; J. Denef; P. Koiran; M. Schaefer; L. G. Valiant and V. V. Vazirani; D. Andrews, A. Garg and É. Schost (as quoted). The announced ExtendedRiemannHypothesis is due to L. Alpöge (announced December 2026, full proof not yet public).
