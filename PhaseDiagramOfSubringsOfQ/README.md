# The phase diagram over the subrings of ℚ

Status: informal, not independently audited. Full proofs in `Proof.md`. Builds on the companion package DiophantineSetsOverSubringsOfQ (Theorem 1 there: X is Diophantine over ℤ[S⁻¹] iff X ≤_e S).

External inputs: Bhargava–Burungale, arXiv 2611.16130 (opened); Shitov, arXiv 1611.01559, Theorem 7 (rank-three completion ≡ polynomial systems over every commutative ring; as used in the companion completion packages of this collection); Kharlampovich–López–Myasnikov, arXiv 1903.10068 v3 abstract (opened) and Kharlampovich–Miasnikov, arXiv 2502.09442 §1 (opened): the Diophantine problem in BS(1, k) with constants is open. From this collection: RankTwoCompletionAndTheUnitsOfTheRing (Theorem 2: rank-2 completion ≡ polynomial systems over semilocal rings with all residue fields of size ≥ 8), ThreeMechanismsPhaseDiagram (Theorems 1.1, 4.1, 4.2), ManinAIFrontiers/completion (rank-2 integer completion is NP-complete).

## Why a mathematician outside logic should care

"Decidable over ℤ, undecidable over ℚ" suggests a phase diagram. Draw the number system on one axis and a size parameter (rank, number of terms) on the others, and shade the region where an algorithm exists. The subrings of ℚ are a Cantor set's worth of number systems, one for each set S of inverted primes. The natural hope is a phase boundary like a curve in a physical phase diagram. We prove this hope fails in a precise way. For every problem that can ask "is p invertible?", the decidable rings form a countable dense set. The boundary is therefore the whole axis, with codimension 0. The real geometry is in the *degree* of the problem, which lies between the degree of S and the enumeration jump of S. Along a chain ℤ ⊂ R ⊂ ℚ, decidability and degree can go up and then down. In the rank and terms directions, by contrast, the boundary is sharp. Over ℤ it has a triple point where polynomial-time, NP-complete and undecidable cells meet.

## Setting

R_S = ℤ[S⁻¹], S ⊆ P, identified with 2^P (Cantor space, product measure). A *family* P assigns to each ring a set P(R) of instances drawn from a fixed computable set. P is **existential** if there is a c.e. relation V such that, for all S, i ∈ P(R_S) iff some finite tuple q of elements of R_S has V(i, q). P **sees units** if there is a computable p ↦ i_p with i_p ∈ P(R_S) ⟺ p ∈ S. Linear systems, every completion problem COMPL_r, Hilbert's tenth problem and the Diophantine problem of R_S ⋊ U_S⁺ are existential and see units.

## Main results

**Theorem A (sandwich law).** If P is existential and sees units, then uniformly in S

  S° ≤_m P(R_S) ≤_1 HTP(R_S) ≅ K_{S°}.

Both ends are attained. Linear Diophantine systems (LIN) and one-term rank-one completion (COMPL_1) satisfy P(R_S) ≡_T S° and P(R_S) ≡_e S°. Hilbert's tenth problem, COMPL_r for r ≥ 3, and two-term rank-one systems are ≅ K_{S°}.

**Theorem B (the decidable region has no interior and full boundary).** For P as in Theorem A, D_P = {S : P(R_S) decidable} consists of computable sets. So D_P is countable, Lebesgue-null and meagre, and has empty interior. If D_P contains all finite S, then D_P and its complement are both dense, and the topological boundary of D_P is all of 2^P.

**Theorem C (non-monotonicity along inclusions).**
1. LIN is decidable at ℤ, undecidable at R_S for every noncomputable S, and decidable at ℚ. One increasing chain S₀ ⊂ S₁ ⊂ … ⊂ P alternates decidable/undecidable infinitely often.
2. The degree of Hilbert's tenth problem along ℤ ⊂ R_{P∖U} ⊂ ℚ, U a Turing-complete c.e. set, is 0′, 0″, 0′.
3. For finitely generated rings (S finite), Hilbert's tenth problem has the constant degree 0′. No natural family is known to be non-monotone on finite S (open cell).

**Theorem D (four families on the Cantor axis).**

| family | S = ∅ (ℤ) | S finite nonempty | S infinite, co-infinite | S cofinite | ℚ |
|---|---|---|---|---|---|
| LIN, COMPL_1 | P | P | decidable ⟺ S computable; degree = deg S | P (given P∖S) | P |
| COMPL_2 | NP-complete | open (ℤ[1/p]) | open | ≡ HTP, Σ⁰₁-complete, if 2, 3, 5, 7 ∈ S | ≡ HTP |
| Aff⁺: DP(R_S ⋊ U_S⁺) | decidable (= DP(ℤ)) | \|S\| = 1: DP(BS(1,p)), open | open | ≡ HTP, Σ⁰₁-complete (every cofinite S) | ≡ HTP |
| HTP, COMPL_{≥3} | ∅′ | ∅′ | ≅ K_{S°}: every degree ≥ 0′ occurs | ∅′ | ∅′ |

New here: the Aff⁺ row (Theorem D4), the reduction DP(R_S ⋊ U_S⁺) ≡ positive-existential theory of (R_S, +, U_S⁺ acting), and the COMPL_1 degree computation. The unit law (conjectured in RankTwoCompletionAndTheUnitsOfTheRing) predicts that the decidable region of both COMPL_2 and Aff⁺ is exactly {∅}: a single point of the Cantor axis.

**Theorem E (triple points; codimension).** Over ℤ, in the (rank r, terms t) plane of bilinear systems, the cells (1,1) polynomial time, (2,1) NP-complete and (1,2) undecidable share a vertex. In the (ring, rank) plane at t = 1, the block {ℤ, ℚ} × {1, 2} has cells P, NP-complete, P, undecidable. If P ≠ NP these are triple points. In the full diagram 2^P × ℕ_r × ℕ_t, the decidable/undecidable interface contains the whole Cantor fibre over (r,t) = (1,1), so it has codimension 0 in the ring direction. It meets no fibre with r ≥ 3 or t ≥ 2.

## Corollaries and prior art

| Statement | Source / status |
|---|---|
| HTP(R_S) undecidable for all S | Miller (conditional, 1602.03239 Thm 5.6) + Bhargava–Burungale; see companion package |
| r*(ℤ) = 3, r*(ℤ_(p)) = 2 (p ≥ 11), r*(ℚ) = 2 | RankTwoCompletionAndTheUnitsOfTheRing; here extended to all cofinite S ⊇ {2,3,5,7} (semilocal case of its Theorem 2) |
| COMPL_1 polynomial over fields, decidable over PIDs with computable ideals | ThreeMechanismsPhaseDiagram Thms 4.1, 4.2; here: exact degree over every R_S |
| DP(BS(1,k)) decidable | claimed in the published version of 1903.10068, retracted (v3 abstract; 2502.09442 §1). Open |
| Aff(ℚ), B₂(ℚ), SL₂(ℚ) interpret (ℚ, +, ·) | catalogue package of this collection (squares trick). Here the positive-unit version over every cofinite R_S |

## Open cells

1. COMPL_2 and Aff⁺ at S = {p}. For Aff⁺ this is exactly the open Diophantine problem of BS(1, p).
2. Aff⁺ at infinite co-infinite S. Undecidability follows as soon as some fixed multiple N·R_S consists of bounded signed sums of positive units. Whether that holds for, say, S = primes ≡ 1 mod 4 is a question in additive number theory.
3. A natural family that is non-monotone on finitely generated rings, e.g. decidable at ℤ and ℚ but undecidable at ℤ[1/p].
4. A degree-theoretic description of the relative-decidability region of each family (for HTP: companion package, Cor. 8).

## Credits

Bhargava–Burungale; Miller, Kramer–Miller, Eisenträger–Miller–Park–Shlapentokh (the HTP operator on 2^P); Shitov (rank three); Kharlampovich, López, Myasnikov (BS(1, k), and their correction); J. Robinson (the identity (xz+1)(yz+1) = z²(xy+1)+1); Matiyasevich, Davis, Putnam, Robinson.
