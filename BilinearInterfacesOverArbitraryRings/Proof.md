# Bilinear interfaces over arbitrary rings: proofs

Status: informal, not independently audited.

R is a commutative ring with 1. A subset D ⊆ R^m is *Diophantine over R* (with parameters) if D = {c : ∃ x ∈ R^k, P_1(c, x) = … = P_s(c, x) = 0} for polynomials P_i ∈ R[c, x]. The standard R-pairing on R^r is B(x, y) = Σ_b x_b y_b. A B-system over R is as in FixedObjectUniversalityForDecisionProblems (sha 4d86d3f), with unknowns in R^r and right sides in R; its *pattern* is the integer coefficient data, and the right sides are elements of R.

## 1. The ring-independent core

### Theorem 1.1
Let r ≥ 1. For every Diophantine D ⊆ R^m there is a B-system over R whose coefficients are in {0, ±1}, with at most three terms per equation, whose right sides are fixed elements of R except m right sides equal to c_1, …, c_m, such that the system is solvable iff (c_1, …, c_m) ∈ D. Conversely the set of right-side tuples making a fixed pattern solvable (with the other right sides fixed) is Diophantine over R. For r ≥ 3 the same holds with one-term systems (every equation B(u_i, v_j) = right side).

*Proof.* (Converse.) Writing unknown vectors in coordinates, a B-system is a polynomial system over R of degree ≤ 2.

(Forward, r ≥ 1.) Put P_i in a straight-line normal form: unknowns z with equations z = x + y, z = xy, z = a (a ∈ R a coefficient of some P_i, or a = c_l a parameter). Frame unknowns E_1, …, E_r, F_1, …, F_r with B(E_a, F_b) = δ_ab: for the matrices E, F this is EFᵀ = I in M_r(R), so det E · det F = 1 and E ∈ GL_r(R), F = E^{−T}. The change u ↦ uE^{−1}, v ↦ vEᵀ preserves B and moves the frame to the standard basis; it is a bijection on solutions. Carriers u_z, v_z with B(u_z, F_b) = 0 = B(E_b, v_z) for b ≥ 2 and B(u_z, F_1) − B(E_1, v_z) = 0 force u_z = v_z = zε_1 with z ∈ R. Gadgets: B(u_x, F_1) + B(u_y, F_1) − B(u_z, F_1) = 0 for z = x + y; B(u_x, v_y) − B(u_z, F_1) = 0 for z = xy; B(u_z, F_1) = a for z = a. All ring elements appear only as right sides.

(One-term, r ≥ 3.) The carrier construction of FixedObjectUniversalityForDecisionProblems, Theorem 4.3, uses only ring operations (the links x + y + 1 = 1 ⇒ y = −x, the product gadget xy′ + w + 1 = 1 ⇒ w = −xy′, the auxiliary rows (1, 0, s), (0, 1, s)); it works verbatim over R, the frame being standard after the GL_3(R) change. Coordinates beyond the third are pinned to 0. ∎

### Corollary 1.2 (what a fixed pattern over R can realise)
The answer sets of fixed patterns over R, as m right sides vary over R, are exactly the Diophantine subsets of R^m. In particular, with the right sides restricted to integers n·1_R:
1. if some Diophantine D ⊆ R² satisfies D ∩ (ℕ·1)² = {(e, n) : n ∈ W_e} (the universal relation), there is one fixed pattern whose answer sets R_e are exactly the c.e. sets, with all the index-set consequences of FixedObjectUniversalityForDecisionProblems Cor. 2.2;
2. this holds whenever ℤ·1 (or ℕ·1) is Diophantine over R and R has characteristic 0 (compose DPRM with the Diophantine definition);
3. if R is a computable ring with decidable positive-existential theory (H10(R) decidable with parameters from a computable presentation), every fixed-pattern answer set is decidable, and no fixed pattern is universal.

*Proof.* Theorem 1.1. For 3, the answer set of a fixed pattern at (e, n) is an instance of H10(R). ∎

## 2. The table over rings

| R | Status of H10(R) | Fixed-pattern answer sets |
|---|---|---|
| ℤ | undecidable (DPRM) | all c.e. sets (recovers the universal Diophantine equation) |
| ℚ | undecidable: ℤ Diophantine in ℚ (Bhargava–Burungale arXiv 2611.16130) | all c.e. sets |
| O_K, any number field K | undecidable (Koymans–Pagano arXiv 2412.01768) | all c.e. sets |
| totally real number fields | undecidable (arXiv 2612.08971) | all c.e. sets |
| F_q(t) | undecidable (Pheidas 1991, odd q; Videla 1994, even q) | in characteristic p the integers n·1 are periodic, so parameters must be coded (e.g. as t^n); with such a coding through the Diophantine models used in those proofs a fixed pattern is expected to be universal (not re-derived here) |
| ℝ, real closed fields | decidable (Tarski) | semialgebraic, decidable |
| ℂ, algebraically closed fields | decidable (Chevalley) | constructible, decidable |
| ℚ_p | decidable (Ax–Kochen, Ershov) | p-adic semialgebraic, decidable |
| ℂ(t) | open | universal iff H10(ℂ(t)) realises the universal relation on integer points; open |
| O(ℂ) | open (Rubel) | open |

So over a ring R the fixed-object question for unimodular R-pairings is *equivalent* to the positive-existential question for R. Universality needs the ring to see ℤ.

## 3. Integral pairings on objects over ℂ(t)

The table says nothing about ℂ(t)-objects whose *discrete invariants* carry an integral pairing. Then the ring of the interface is ℤ, not ℂ(t), and universality holds regardless of H10(ℂ(t)).

### Theorem 3.1 (a fixed elliptic curve over ℂ(t))
Let E : y² = x³ + t⁵ + 1 over ℂ(t). Its Mordell–Weil group E(ℂ(t)) with the Néron–Tate (Shioda) height pairing is the E_8 lattice (Shioda; Oguiso–Shioda classification of Mordell–Weil lattices of rational elliptic surfaces). Consequently:
1. there is one fixed finite pattern of pairs (i, j) and values in {0, 1}, except two values e and n, such that points P_i, Q_j ∈ E(ℂ(t)) with ⟨P_i, Q_j⟩ equal to the prescribed values exist iff n ∈ W_e;
2. if every pairing ⟨P_i, Q_j⟩ (i ∈ I, j ∈ J) is prescribed, existence is decidable: it holds iff the prescribed matrix has rank ≤ 8;
3. geometrically: on the associated rational elliptic surface S → ℙ¹ (all singular fibres irreducible, of type II at the five roots of t⁵ + 1 and at ∞), sections are smooth rational curves, and by Shioda's height formula ⟨P, Q⟩ = 1 + (P·O) + (Q·O) − (P·Q). So the existence of sections with prescribed values of (P_i·O) + (Q_j·O) − (P_i·Q_j) on a fixed pattern is universal on this one fixed rational surface.

*Proof.* (Fibres.) The Weierstrass equation has a_4 = 0, a_6 = t⁵ + 1 of degree ≤ 6, so S is rational (χ = 1). The discriminant is −432(t⁵ + 1)²; at a simple root of t⁵ + 1, ord(a_6) = 1, ord Δ = 2: type II. At ∞, with s = 1/t, a_6 becomes s⁶(s^{−5} + 1) = s + s⁶, ord = 1: type II. All fibres are irreducible, so the correction terms in Shioda's formula vanish, the trivial lattice is U, and the Mordell–Weil lattice is the orthogonal complement of U in the unimodular lattice H²(S, ℤ) ≅ I_{1,9}, an even (since K_S is orthogonal to it) unimodular positive definite lattice of rank 8, hence E_8; torsion is trivial. Shioda's height formula with χ = 1 and no corrections gives ⟨P, Q⟩ = χ + (P·O) + (Q·O) − (P·Q).

(1) The unknowns P_i and Q_j form two independent families in E_8 ≅ ℤ⁸ with Gram matrix G ∈ GL_8(ℤ); the substitution Q ↦ GQ turns ⟨P, Q⟩ into the standard pairing. FixedObjectUniversalityForDecisionProblems Theorem 4.3 (one-term, r = 8 ≥ 3) gives the fixed pattern. (2) is §5.3(b) of the same package. (3) is the translation through the height formula. ∎

### Theorem 3.2 (a fixed K3 surface)
Let X be a complex K3 surface with NS(X) ≅ U ⊕ E_8(−1) ⊕ E_8(−1) (even unimodular of signature (1, 17); the lattice is a primitive sublattice of the K3 lattice U³ ⊕ E_8(−1)², so such X exist by surjectivity of the period map). Then the existence of line bundles L_i, M_j on X with prescribed intersection numbers L_i·M_j on a fixed pattern, two of them equal to e and n, is universal (one-term, by the unimodular substitution and Theorem 4.3 of the cited package); with all L_i·M_j prescribed it is decidable (rank ≤ 18).

*Proof.* As 3.1(1), (2). ∎

### Remark 3.3 (number fields: integrality fails)
Over a number field the Néron–Tate pairing on E(K) is real-valued and in general not rational, so prescribing integer values is not a pinned interface; the theorems above use that over function fields of curves the height pairing on the Mordell–Weil lattice is integral up to a fixed denominator. This is where a pairing on a ℂ(t)-object sees ℤ although the field ℂ(t) may not.

## 4. What this separates

H10(ℂ(t)) is open, and both known routes to undecidability of ℂ(t) are blocked. Theorem 3.1 shows that one fixed ℂ(t)-object nonetheless has a universal decision problem, as soon as the question is about its integral discrete invariants (heights, intersection numbers) rather than about solutions in the field. Decidability of the field and universality of the object are independent. Conversely Corollary 1.2(3) shows that pairings with values in a decidable ring never give universality, so the integrality of the invariant is not cosmetic.
