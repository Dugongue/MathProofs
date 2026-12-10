# Diophantine sets over subrings of ℚ are the sets enumerable from the inverted primes

Status: informal, not independently audited. Full proofs in `Proof.md`.

External inputs, all opened: Bhargava–Burungale, *A Diophantine definition of ℤ in ℚ*, arXiv 2611.16130 v2, Theorem A and Corollary 1.2(2); Miller, *Baire category theory and Hilbert's Tenth Problem inside ℚ*, arXiv 1602.03239, Definition 3.2, Proposition 3.3, Theorem 5.6; Kramer–Miller, *The Hilbert's-Tenth-Problem operator*, arXiv 1712.08686, Lemma 3.1, Theorem 3.2, Corollary 3.3, Theorem 5.1; Miller, *HTP-complete rings of rational numbers*, arXiv 1907.03147, Definition 3.1, Theorem 4.1, Theorem 5.2, Lemma 6.1, Theorem 6.5, Definition 6.6, Theorem 6.7, Corollary 6.8, Theorem 6.9; Eisenträger–Miller–Park–Shlapentokh, arXiv 1601.07158, Proposition 5.1 and Corollary 5.2.

## Why a mathematician outside logic should care

Between ℤ and ℚ sit uncountably many rings R_S = ℤ[1/p : p ∈ S], one for each set S of primes. Matiyasevich's theorem says the Diophantine subsets of ℕ over ℤ are exactly the listable sets. Which subsets of ℕ are Diophantine over R_S? Now that ℤ is known to be Diophantine in ℚ, there is a complete answer. A set is Diophantine over R_S exactly when it can be listed by a procedure that is fed the primes of S one at a time and never learns which primes are missing. So every ring between ℤ and ℚ has its own Matiyasevich theorem, and the arithmetic complexity of the ring is a precise invariant of S. That invariant is the *enumeration degree* of S. It is not the Turing degree, and it does not grow monotonically with S.

## Notation

P is the set of primes, p_n the n-th prime, R_S = ℤ[S⁻¹] for S ⊆ P, and S° = {n : p_n ∈ S} ⊆ ℕ. HTP(R) is the set of integer polynomials with a zero in R. X ≤_e A means X is *enumeration reducible* to A: there is a c.e. set W of pairs with x ∈ X ⟺ ∃ finite D ⊆ A with ⟨x, D⟩ ∈ W. K_A = {⟨e, x⟩ : x ∈ Ψ_e(A)} is the universal set enumeration reducible to A, where Ψ_e is the e-th enumeration operator. A is *total* if ℕ ∖ A ≤_e A.

## Main theorem

**Theorem 1 (MRDP for every subring of ℚ).** For every S ⊆ P and every X ⊆ ℕ:

  X is Diophantine over R_S  ⟺  X ≤_e S°.

The ⇐ direction is uniform. From an index of the enumeration reduction one computes a single polynomial F_e(x, y) ∈ ℤ[x, y], independent of S, with x ∈ Ψ_e(S°) ⟺ ∃ y ∈ R_S^k F_e(x, y) = 0, simultaneously for all S.

**Corollary 2.** HTP(R_S) is computably isomorphic to K_{S°} for every S. In particular

  HTP(R_V) ≤_1 HTP(R_W)  ⟺  V° ≤_e W°.

So V ↦ HTP(R_V) embeds the enumeration degrees of sets of primes into the 1-degrees, and its image is exactly the 1-degrees of the sets K_A.

## Corollaries

| # | Statement | Status |
|---|---|---|
| 3 | HTP(R_S) is undecidable for every S ⊆ P, and ℤ is defined in all R_S by one existential formula | prior art, conditional on ℤ being Diophantine in ℚ: Miller 1602.03239 Thm 5.6 and 1907.03147 Lemma 6.1; now unconditional |
| 4 | If S° is total, HTP(R_S) ≅ (S°)′. Every Turing degree ≥ 0′ is the degree of HTP(R_S) for some S | new as stated (uses Thm 1 and Friedberg jump inversion) |
| 5 | **Complement law.** For every c.e. U ⊆ P: HTP(R_U) ≅ ∅′ and HTP(R_{P∖U}) ≅ U′. So HTP(R_U) ≡_T HTP(R_{P∖U}) iff U is low | new; contains Kramer–Miller Thm 5.1 (a priority construction of one c.e. U whose complement's HTP is a full jump higher) as the case U ≡_T ∅′ |
| 6 | **HTP-complete = Diophantine-complete = total.** W′ ≤_1 HTP(R_W) ⟺ every set c.e. in W is Diophantine over R_W ⟺ P∖W ≤_e W. Equivalently, the jump W′ is Diophantine over R_W iff the complement P∖W is | new; answers Miller's remark (1907.03147, after Def. 3.1) that the only known Diophantine-complete sets were the finite ones. Every computable, co-c.e. or A ⊕ Ā-coded set qualifies. Makes Miller Thm 4.1 (every Turing degree contains an HTP-complete set) immediate |
| 7 | The HTP operator respects m-reducibility, and more: it respects and reflects e-reducibility | Miller 1907.03147 Thm 6.5 (1)⇒(2), conditional; now unconditional and sharpened to an iff |
| 8 | **Relative decidability region.** 𝓡 = {S : HTP(R_S) ≤_T S} is nonempty (it contains every c.e. S ≡_T ∅′), closed under finite change, dense and co-dense in 2^P, Lebesgue-null and meagre, and it contains no total S | new as stated |
| 9 | For almost every S, in measure and in category (every generalized-low S), HTP(R_S) ≡_T S ⊕ ∅′ | immediate: the lower bound S ⊕ HTP(ℚ) of Kramer–Miller now equals S ⊕ ∅′ |
| 10 | The boundary set 𝓑 = ⋃_f B(f) has measure 1, so the HTP-generic subrings form a comeager null class. For every left-c.e. u and ∅′-left-c.e. v with u + v < 1 there is f with μ(A(f)) = u, μ(B(f)) = v. Boundary measures can be noncomputable, hence transcendental, and no algorithm computes μ(B(f)) from f | Miller 1907.03147 Thm 6.7, Cor 6.8, Thm 6.9, all conditional on an existential definition of ℤ in ℚ; now unconditional. This answers the measure questions in Miller 1602.03239 §6 and Kramer–Miller 1712.08686 §6 |

## Prior art and how it appears here

| Known | Here |
|---|---|
| Shlapentokh: nonzero elements are Diophantine in every subring of ℚ (via EMPS 1601.07158 Prop 5.1) | re-proved in one line, Lemma 1.1 |
| Miller (slides, 2015) and Kramer–Miller: HTP(R_W) ≡_e W, trivially; W ⊕ HTP(ℚ) ≤_1 HTP(R_W) ≤_1 W′ | Theorem 1 upgrades ≡_e to 1-completeness for the e-cone. The lower end becomes W ⊕ ∅′ and the upper end is attained exactly at total W |
| Miller: ℤ Diophantine in ℚ ⇒ one formula in all R_W (1602.03239 Thm 5.6; 1907.03147 Lemma 6.1) | Lemma 1.2, same trick |
| Kramer–Miller: the HTP operator does not preserve Turing reducibility | explained: it preserves e-reducibility, and Turing and e-degrees differ (Corollary 5) |
| Bhargava–Burungale Thm A | the only number-theoretic input |

## Open questions

1. Characterise 𝓡 = {S : K_{S°} ≤_T S°} in degree-theoretic terms. It contains all c.e. sets of degree ∅′. Which non-c.e. sets does it contain?
2. Number fields. The same proof works for O_{K,S} whenever ℤ is Diophantine in K (totally real fields by arXiv 2612.08971). It needs a Diophantine definition of the nonzero elements of O_{K,S}, which Shlapentokh provides. Write it out in that generality.
3. Does the analogue hold for *bounded* or *height-bounded* Hilbert's tenth problem over R_S?

## Credits

Bhargava–Burungale (ℤ Diophantine in ℚ). Matiyasevich, Davis, Putnam, Robinson. Shlapentokh (nonzero elements). Eisenträger, Miller, Park, Shlapentokh; Kramer and Miller; Miller (the HTP operator programme and its conditional theorems, which become unconditional here). Jockusch and Kurtz (relatively c.e. sets). Friedberg (jump inversion). Selman, Rogers, Cooper (enumeration reducibility).
