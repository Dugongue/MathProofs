# A one-sided three-port gate is universal: proofs

Status: informal, not independently audited. Universality uses DPRM in straight-line form (FixedObjectUniversalityForDecisionProblems, Lemma 1.1, as used in SupportGraphDichotomyForDiagonalInterfaces Thm 2, Step 4) and J. Robinson's identity. The decidability contrast uses UntwistedSplitInterfacesAreDecidable Thm 3.1 (same release), hence Diekert–Elder Thm 14.2.

## 1. The interface

Rows u = (u_1, u_2) ∈ ℤ². Columns v = (v_1, v_2, v_3, v_4) ∈ ℤ⁴, written v = (y; y′) with y = (v_1, v_2), y′ = (v_3, v_4). Write u·z = u_1z_1 + u_2z_2. Three forms:

  F_1(u, v) = u·y,  F_2(u, v) = u·y′,  F_3(u, v) = u·(y + y′) = F_1 + F_2.

𝔉 = {F_1, F_2, F_3}; instances are one-term systems F_k(u, v) = κ with unknown or constant rows and columns.

*Matrix reading.* Factorisations M = RC with R an integer p × 2 matrix and C an integer 2 × N matrix whose columns come in triples (y_j, y′_j, y_j + y′_j): prescribe some entries of M. Without the third column of each triple this is rank-two integer completion with a factor structure, decidable (RankLaw Thm 1.1, or Thm 3.1 of the companion package).

## 2. Port structure: one-sided, with three ports

**Observation spaces.** Every F_k has left radical 0, so all three share the single left view A = U* (dim 2). The right observation planes are B_1 = ⟨v_1*, v_2*⟩, B_2 = ⟨v_3*, v_4*⟩, B_3 = ⟨v_1* + v_3*, v_2* + v_4*⟩: three pairwise transversal planes in V* ≅ ℚ⁴, linearly dependent.

### Proposition 2.1
(a) No realisable row carrier has a readable functional (π_U = 1): 𝔉 is U-split. In particular 𝔉 has no two-sided readable block in the sense of TwoEdgePathIsUniversal / DualPairingCriterionForRankTwoBlocks (same release).
(b) The column carrier with S = ⟨v_4*, v_1* + v_3*⟩ has gate form F_1 and two readers, F_2 and F_3, reading independent functionals: π_V = 3.
(c) Each two-element subfamily {F_1, F_2}, {F_1, F_3}, {F_2, F_3} is split on both sides and untwisted, hence decidable.

*Proof.* (a) There is one left view and it is all of U*; a row carrier is all of U = ℚ², S = 0, and no plane meets 0 in a line. (b) S ∩ B_1 = 0 (a·v_4* + b(v_1* + v_3*) ∈ ⟨v_1*, v_2*⟩ forces a = b = 0), so S ⊕ B_1 = V* and F_1 is a gate form. S ∩ B_2 = ⟨v_4*⟩ and S ∩ B_3 = ⟨v_1* + v_3*⟩ are lines, so F_2 and F_3 are readers (dual form of PortNumber Lemma 1.1; see UntwistedSplitInterfacesAreDecidable §0). In V*/S, v_3* ≡ −v_1* and v_2* + v_4* ≡ v_2*, so F_2 reads v_1 and F_3 reads v_2: independent. (c) Any two of B_1, B_2, B_3 are complementary in V*, so V* = B_i ⊕ B_j and every realisable S is the direct sum of its intersections with them; the view graph (one left view joined to two right views) is a tree, hence untwisted. Apply Thm 3.1 of the companion package. ∎

## 3. Gadgets

All pins are imposed by equations against constant vectors. Constant rows e_1 = (1, 0), e_2 = (0, 1); constant columns E_1 = (1, 0, 0, 0), E_2 = (0, 1, 0, 0).
- Row pins: F_1(u, E_1) = u_1, F_1(u, E_2) = u_2.
- Column pins: F_1(e_1, v) = v_1, F_1(e_2, v) = v_2, F_2(e_1, v) = v_3, F_2(e_2, v) = v_4, F_3(e_1, v) = v_1 + v_3, F_3(e_2, v) = v_2 + v_4.

**Slots.** An *X-slot holding a* is an unknown row (a, 1) (pin u_2 = 1). A *Z-slot holding a* is an unknown row (1, a) (pin u_1 = 1).

**Links and copies.** A column L = (1, s, ∗, ∗) (pin v_1 = 1) gives F_1((a, 1), L) = a + s. Two X-rows (a, 1), (a′, 1) with F_1 = k, k′ against the same L force a′ = a + (k′ − k): copies and shifts of X-values. A column L′ = (s, 1, ∗, ∗) (pin v_2 = 1) gives F_1((1, a), L′) = s + a: copies and shifts of Z-values. The starred coordinates occur in no equation.

**Gate I (X × Z → X).** Carrier column D with pins v_4 = 1 and v_1 + v_3 = 1, so D = (Y, W, 1 − Y, 1) with Y, W free. Then

  F_1((x, 1), D) = xY + W,  F_2((1, z), D) = (1 − Y) + z,  F_3((x′, 1), D) = x′ + (W + 1).

The second equation links Y to a Z-slot, the third links W to an X-slot.

**Gate II (Z × X → Z).** Carrier column D′ with pins v_3 = 1 and v_2 + v_4 = 1, so D′ = (Y′, W′, 1, 1 − W′). Then

  F_1((1, x), D′) = Y′ + xW′,  F_2((x′, 1), D′) = x′ + (1 − W′),  F_3((1, z), D′) = (Y′ + 1) + z.

**Operations** (right sides chosen as shown).
- *Multiplication* of an X-value a by a Z-value b, result in an X-slot: copy a into the row (a, 1) of Gate I and b into the row (1, b) of the Y-reader; F_2 = 1 gives Y = b; F_1 = 0 gives W = −ab; F_3((c, 1), D) = 1 gives c = −W = ab.
- *Transfer* of an X-value a to a Z-slot: Gate II with the constant row (1, 1) in place of (1, x): F_2((a, 1), D′) = 1 gives W′ = a; F_1((1, 1), D′) = 0 gives Y′ = −a; F_3((1, c), D′) = 1 gives c = −Y′ = a.
- *Successor, constants, parameters:* shifted copies; pins u_1 = c on X-rows (F_1(u, E_1) = c), with right sides e and n for the two parameters.

**Exactness.** Every coefficient of a free coordinate in every equation is 1. So a solution of the gadget equations assigns integers to all slots and satisfies each gate relation exactly (no divisibility side conditions), and conversely any integer values of the slots extend to integer vectors satisfying all gadget equations (free starred coordinates set to 0, carrier coordinates as displayed).

## 4. Universality

### Theorem 4.1
𝔉 has one fixed instance, in which only two right sides depend (as e and n) on parameters, that is solvable iff n ∈ W_e. Over every integral domain R the same construction reduces POLY(R) to 𝔉-instances over R.

*Proof.* Let 𝒮 be the fixed straight-line DPRM system in gates z = xy, z = x + 1, z = 1, z = e, z = n (FixedObjectUniversality Lemma 1.1), with addition replaced by J. Robinson's identity

  z = x + y  ⟺  P(x + 1, y, z + 1) ∧ P(x + 2, y, z + 2),  P(x, y, z): (xz + 1)(yz + 1) = z²(xy + 1) + 1,

valid in every integral domain, so that only products, successors and constants remain. Give every variable of 𝒮 a home X-slot. Realise each product z = xy by transferring y to a Z-slot and applying Gate I (output in an X-slot, copied to the home slot of z), each successor by a shifted copy, each constant by a pin. Every requirement uses fresh gadget vectors, so no vector receives two requirements. By §3 (exactness), the instance is solvable iff 𝒮 is, i.e. iff n ∈ W_e; the only parameter-dependent data are the right sides e and n of two pins. Over a domain R the same instance with arbitrary right sides for the constants reduces POLY(R). ∎

### Corollary 4.2
(a) *Sum observations create universality.* Two observations F_1, F_2 that are jointly decidable become universal when their sum F_1 + F_2 is added as a third observation. No form has rank ≥ 3, no equation has two terms, the ring is ℤ, and no row carrier is readable.
(b) *Matrix form.* Integer rank-two factorisation completion is decidable; the same problem with the column factors constrained to triples (y, y′, y + y′) is universal, with a fixed pattern.
(c) *The port law's sufficiency direction holds here beyond diagonal minors.* PortNumber Thm 2.1 proves π = 3 ⇒ universal only for diagonal minors; 𝔉 has π = 3 and no diagonal minor with π = 3 (a diagonal minor needs a surjection ℤ² → ℤ^k, so k ≤ 2, and a diagonal family on two coordinates has π ≤ 1).

## 5. What this does to the candidate necessity laws

1. **"One-sided readability ⇒ decidable" is false as a statement about all one-sided families.** 𝔉 has no readable row functional (Prop 2.1(a)) and is universal. The conjecture survives only for families with exactly one readable direction on one side, the smallest being u·(v_1, v_2), u·(v_3, v_2) on ℤ² × ℤ³ (π_V = 2: two right planes meeting in a line can give only one reader).
2. **Two mechanisms on the universal side.** The universal side of every settled cell is supplied by one of two gadgets: a *single-equation gate with two readable carrier directions* (rank ≥ 3, the triangle and 3-edge path of PortNumber/SupportGraph, and 𝔉), or a *2 × 2 dual-basis block with one readable direction on each side* (the 2-edge path). Both have **total readable dimension 2**. The decidable side proved in general (UntwistedSplitInterfacesAreDecidable) has total readable dimension 0.
3. **Corrected law (conjecture).** For an untwisted one-term family over ℤ, universal ⟺ some gate form has total readable dimension ≥ 2 (counting readable carrier functionals on its row side and column side). Proved: dimension 0 ⇒ decidable (all families); dimension 2 on one side ⇒ universal (single forms of rank ≥ 3, diagonal minors, 𝔉); one direction on each side ⇒ universal (diagonal families; general two-sided criterion in DualPairingCriterionForRankTwoBlocks). Open: total readable dimension exactly 1.

**Most likely weak point.** The general statement "two readable directions on one side ⇒ universal" is not proved here. The compile of §3 used that the two readers read exactly the input coordinate Y and the output coordinate W of the gate, and that both gate orientations exist. In general the readers read some basis of Q*, which need not be aligned with the gate's coordinates, and the row slices of the gate must be realisable; then a three-variable linear relation would be needed to feed the gate.
