# Manin's bilinear systems over idempotent semirings

**Status:** informal, not independently audited. Written proofs; no computation is used as proof. Nothing here is Lean.

## Summary

Manin's Conjecture 7.2 (arXiv 2007.10632, §7) asks whether, for a fixed nonzero bilinear map B, systems of equations that are integer combinations of pairings B(u_i, v_j) are undecidable over Z. The package [BilinearDiophantineUndecidability](../BilinearDiophantineUndecidability/) proves this for every fixed nonzero integral B. Its proof normalises an unknown frame by an inverse matrix, using a determinant-growth argument to show that the frame is unimodular. This package carries the problem over to additively idempotent semirings (a + a = a), where there is no subtraction, no determinant and no inverse.

| Semiring S | Every fixed nonzero integral B (exact Manin format) | Reference |
|---|---|---|
| Boolean semiring 𝔹 = ({0,1}, ∨, ∧) | **NP-complete**; B = 0 is in P | Theorem 3 |
| every finite commutative semiring | exact format ≡ format with named basis vectors (frame theorem) | Theorem 1 |
| finite S that retracts onto 𝔹 (e.g. finite bounded distributive lattices, finite chains) | NP-complete | Theorem 4 |
| tropical T_N = (N∪{−∞}, max, +), T_Z, T_Q, T_R (rational input) | NP-complete | Theorem 5 |
| any additively idempotent S with a semiring map onto 𝔹 that splits | NP-hard | Theorem 4 |
| (N, +, ·), for contrast | undecidable (scalar B is H10 over N) | — |

Two points are new:

1. **An idempotent replaces the inverse in frame normalisation (Theorem 1).** Over a finite semiring, a frame (A, D) satisfying the frame equations need not be invertible; we give examples. But some power E = A^N, F = D^N is idempotent. Applying A^{N−1}, D^{N−1} to every unknown preserves every equation and turns the frame into (E e_i), (F f_j). These vectors act in every pairing exactly like the standard basis vectors, because β(Eu, v) = β(u, v) for all u, v. This is the semigroup-theoretic content of the package: the ω-power of an element of a finite semigroup does the job of the inverse.
2. **The fixed-B dichotomy collapses to "B = 0 or NP-complete".** This is the idempotent analogue of [FeasibleManinBilinearSystems](../FeasibleManinBilinearSystems/) (commit 0eaa0f3): over Z, B-systems restricted to a box [−N_B, N_B] are NP-complete for every fixed nonzero B. Over an idempotent semiring that retracts onto 𝔹 the box is unnecessary: idempotence plays the role of the box. Over the tropical semirings the solution space is unbounded but polyhedral, so the problem stays in NP.

---

## 0. The problem over a semiring

Let S be a commutative semiring with 0 ≠ 1. Fix B : S^m × S^n → S^p, B(u, v)_q = Σ_{k,l} β^q_{kl} u_k v_l with β^q_{kl} ∈ S. Call B **integral** if every β^q_{kl} is in the image of N → S. In an additively idempotent S, n·1 = 1 for n ≥ 1, so an integral B has entries in {0, 1}. It is the same thing as a support pattern β ⊆ [m]×[n]×[p].

**BIL_S(B), exact (Manin) format.** The input is a list of equations in left unknowns x_1, …, x_r ∈ S^m and right unknowns y_1, …, y_r ∈ S^n:

  Σ_{(i,j)} a_{ij} B(x_i, y_j) = c   (one-sided),

with coefficients a_{ij} ∈ S drawn from a fixed finite set (for idempotent S and integral data, a_{ij} ∈ {0,1}) and constant vectors c ∈ S^p. Without subtraction it is also natural to allow two-sided equations Σ a B = Σ a′ B. All hardness results below use only one-sided equations. All membership results allow two-sided ones.

**BIL^aff_S(B), affine format.** As above, but a pairing may also have a fixed standard basis vector e_k or f_l in place of an unknown.

The integer conjecture lives in the exact format, which is why Theorem 1 matters.

---

## 1. Frame theorem: idempotents replace inverses

**Theorem 1.** Let S be a finite commutative semiring and B any fixed bilinear map over S. Then BIL_S(B) and BIL^aff_S(B) are polynomial-time many-one equivalent. This holds for both the one-sided and the two-sided versions.

*Proof.* Exact ≤ affine is trivial. For affine ≤ exact, introduce frame unknowns a_1, …, a_m (left) and b_1, …, b_n (right) with the one-sided equations

  B(a_i, b_j) = B(e_i, f_j)   for all i, j.   (F)

Replace every occurrence of e_i in a pairing by a_i and every f_j by b_j. Call the result Σ′.

*Completeness.* A solution of the affine system extends to Σ′ with a_i = e_i, b_j = f_j.

*Soundness.* Take a solution of Σ′. Let A be the m×m matrix over S with columns a_i, and D the n×n matrix with columns b_j. Bilinearity over the commutative semiring S and (F) give

  B(Au, Dv) = Σ_{i,j} u_i v_j B(a_i, b_j) = Σ_{i,j} u_i v_j B(e_i, f_j) = B(u, v)   for all u, v.   (1)

By induction, B(A^s u, D^s v) = B(u, v) for every s ≥ 0. The multiplicative monoids M_m(S), M_n(S) are finite. So there is N ≥ 1 with E := A^N and F := D^N both idempotent: take N to be a common multiple of the two idempotent exponents. Apply A^{N−1} to every left unknown and D^{N−1} to every right unknown, the frame included. Every equation of Σ′ is a sum of pairings, so by (1) with s = N − 1 every equation still holds. The new frame vectors are A^{N−1} a_i = E e_i and F f_j.

Now (1) with s = N reads B(Eu, Fv) = B(u, v). Substituting Eu for u and using E² = E:

  B(u, v) = B(E·Eu, Fv) = B(Eu, v),

and symmetrically B(u, Fv) = B(u, v). Hence B(E e_i, y) = B(e_i, y) and B(x, F f_j) = B(x, f_j) for all x, y. In the transformed solution every frame vector behaves in every pairing exactly like the basis vector it replaced. The transformed unknowns therefore solve the affine system. □

**The frame really is not invertible in general.** Over 𝔹 take m = 1, n = 2, B(u, v) = u(v_1 ∨ v_2). Then a_1 = 1, b_1 = b_2 = f_1 satisfies (F), and D is singular. A reduced example with no twin indices is the chain pattern on [2]×[2], p = 1, B(u, v) = u_1 v_1 ∨ u_2 v_1 ∨ u_2 v_2. There a_1 = e_1, a_2 = e_1 ∨ e_2, b_1 = f_1, b_2 = f_2 satisfies (F) with A not a permutation. So the integer argument (zero radicals ⇒ unimodular ⇒ invertible) has no analogue here. The idempotent power is the replacement.

**Remark (scope).** The proof uses only that the monoids M_m(S), M_n(S) are periodic, meaning every element has an idempotent power. It therefore applies to every commutative semiring whose matrix monoids are periodic, for instance every locally finite semiring. It fails for T_Z and for 𝔹[Z²]. There, A ↦ A^s has no idempotent power in general, and §5 below and the companion package [BooleanGroupSemiringsAndTheIdempotenceWall](../BooleanGroupSemiringsAndTheIdempotenceWall/) handle those semirings differently.

---

## 2. Pinning to a scalar line in the affine format

Work over 𝔹 with an integral (0/1) B ≠ 0. For a left index k write the row R_k = {(l, q) : β^q_{kl} = 1} ⊆ [n]×[p]. Then B(e_k, y)_q = 1 iff some l ∈ supp y has (l, q) ∈ R_k. Write β_{kl} ∈ 𝔹^p for the vector B(e_k, f_l). Use x ≤ y for the natural order (x ∨ y = y), coordinatewise.

**Choice of corner.** Choose k with R_k nonempty and inclusion-minimal among nonempty rows. Then choose l with β_{kl} ≠ 0 and inclusion-minimal among the nonzero vectors β_{kl′}, l′ ∈ [n]. Put w := β_{kl} ≠ 0.

**Lemma 2.** Suppose the left unknown u satisfies the one-sided equations B(u, f_j) ∨ B(e_k, f_j) = β_{kj} for all j ∈ [n], and the right unknown v satisfies B(e_k, v) ∨ B(e_k, f_l) = w. (Both sides are sums of pairings equal to a constant, so these are equations in Manin's format.) Then there are bits λ(u), ρ(v) ∈ 𝔹 with

  B(u, y) = λ(u) B(e_k, y) for all y,   B(e_k, v) = ρ(v) w,   B(u, v) = λ(u) ρ(v) w.

Moreover λ(u) w = B(u, f_l) and ρ(v) w = B(e_k, v).

*Proof.* The constraints say B(u, f_j) ≤ β_{kj} for every j. So every k′ ∈ supp u has R_{k′} ⊆ R_k. By minimality R_{k′} is ∅ or R_k. Since B(e_{k′}, y) depends only on R_{k′}, B(u, y) = ⋁_{k′∈supp u} B(e_{k′}, y) = λ(u) B(e_k, y), where λ(u) = 1 iff supp u meets {k′ : R_{k′} = R_k}. For v, every l′ ∈ supp v has β_{kl′} ≤ w, so by minimality β_{kl′} ∈ {0, w}. Hence B(e_k, v) ∈ {0, w}. Combining the two gives the product formula. □

So under these pinning equations, B restricted to the pinned unknowns is the scalar pairing λρ, written out along the fixed nonzero vector w. Every pinning equation is one-sided with a constant right side.

---

## 3. The Boolean semiring

**Theorem 3.** For every fixed integral B over 𝔹, BIL_𝔹(B) in the exact one-sided Manin format is NP-complete if B ≠ 0 and in P if B = 0. The same holds for the two-sided and affine formats.

*Proof.* Membership: guess the Boolean vectors. If B = 0 every pairing vanishes, and a system is solvable iff every constant is 0.

Hardness, affine format. Reduce 3-SAT. Fix the corner (k, l, w) of §2. For each propositional variable t take a left unknown u_t and a right unknown v_t, each with the pinning equations of Lemma 2. Here λ(u_t) stands for the literal t and ρ(v_t) for the literal ¬t. Impose

  B(u_t, f_l) ∨ B(e_k, v_t) = w   and   B(u_t, v_t) = 0.

By Lemma 2 these say λ ∨ ρ = 1 and λρ = 0, so ρ(v_t) = ¬λ(u_t). For a clause ℓ_1 ∨ ℓ_2 ∨ ℓ_3 impose ⋁_s T(ℓ_s) = w, where T(t) = B(u_t, f_l) and T(¬t) = B(e_k, v_t). Since w ≠ 0, an equation of the form (bit)·w = w says the bit is 1. So solutions correspond exactly to satisfying assignments. In the other direction, the intended solution is u_t = λ e_k and v_t = (¬λ) f_l, and it satisfies the pinning equations.

Exact format: apply Theorem 1 (𝔹 is finite). Every equation used is one-sided. □

**Remark.** The scalar case m = n = p = 1 needs no pinning. With the anchor u_0 v_0 = 1, linear terms appear as u_t v_0 and u_0 v_t, and the clauses and negations above become one-sided equations in pairings only.

---

## 4. Retraction transfer

**Theorem 4.** Let S be additively idempotent. Suppose there is a semiring homomorphism π : S → 𝔹 with π(0) = 0 and π(1) = 1 (then {0, 1} ⊆ S is a copy of 𝔹, and π restricted to it is the identity). Then for every fixed nonzero integral B, BIL_𝔹(B) ≤_p BIL_S(B) by the identity map on instances. Hence BIL_S(B) is NP-hard. If S is finite it is NP-complete.

*Proof.* An instance of BIL_𝔹(B) is also an instance over S, because B, the coefficients and the constants all lie in {0,1}. A 𝔹-solution is an S-solution, since {0,1} ⊆ S is a subsemiring (1 + 1 = 1). Applying π coordinatewise to an S-solution gives a 𝔹-solution, because π is a homomorphism fixing all the data. □

**Examples of such π.**
- Zero-sum-free entire S (x + y = 0 ⇒ x = y = 0; xy = 0 ⇒ x = 0 or y = 0): the support map x ↦ [x ≠ 0]. This covers the tropical semirings T_N, T_Z, T_Q, T_R, finite chains (as (max, min) lattices), and the Boolean group semirings 𝔹[G].
- Bounded distributive lattices (L, ∨, ∧, 0, 1): the indicator of a prime filter.
- Boolean algebras 2^r with r ≥ 2 have zero divisors, so the support map is not a homomorphism, but a prime filter (projection to one coordinate) still gives π.

We know no additively idempotent S with 0 ≠ 1 for which BIL_S(B) is in P for some nonzero integral B; see open question 2.

---

## 5. Tropical semirings

**Theorem 5.** Let T be one of T_N = (N∪{−∞}, max, +), T_Z, T_Q, or T_R with rational input data. For every fixed nonzero integral B (entries in {−∞, 0}), BIL_T(B) is NP-complete, in the exact one-sided format and in the two-sided and affine formats.

*Proof.* Hardness: Theorem 4 with π = support, which applies because T is zero-sum-free and entire.

Membership, for two-sided equations, the frame unknowns included (the problem has no frames to normalise; we simply guess). A tropical bilinear term is β^q_{kl} + a + x_{ik} + y_{jl}, with every constant in {−∞, 0} or a rational given in the input.

1. Guess which unknown coordinates are −∞. This fixes which terms are −∞.
2. For each scalar coordinate equation max(L) = max(R), guess one term attaining the maximum on each side.
3. The result is a system of linear equalities and inequalities among sums of at most two finite unknowns plus rational constants: the two guessed maxima are equal, and every other term is ≤ that value. Add x ≥ 0 for T_N.

The guessed system is feasible iff the original equations hold with the guessed maximisers. The guess has polynomial size. Over T_Q and T_R the system is a rational linear program, whose feasibility is in P; a real solution exists iff a rational one does. Over T_Z and T_N it is an integer linear system, which has a solution of polynomial bit-size whenever it has one (Borosh–Treybig 1976; Papadimitriou, J. ACM 1981). So the problem is in NP. □

**Non-integral tropical B.** For general entries β^q_{kl} ∈ Q ∪ {−∞} the membership proof is unchanged. Hardness transfers whenever B is *diagonally equivalent* to an integral B: β^q_{kl} = α_k + γ_l + δ_q on its support. The substitution u_k ↦ u_k + α_k, v_l ↦ v_l + γ_l, together with shifting constants in output q by δ_q, gives an isomorphism of problems. For B not diagonally equivalent to a 0/−∞ pattern, hardness is open (open question 3).

**Comparison with linear tropical systems.** For two-sided max-plus *linear* systems A ⊙ x ⊕ c = B ⊙ x ⊕ d, solvability is in NP ∩ coNP and polynomially equivalent to mean-payoff games (Bezem, Nieuwenhuis and Rodríguez-Carbonell, *The max-atom problem and its relevance*, LPAR 2008; Akian, Gaubert and Guterman 2012; Grigoriev and Podolskii on tropical linear systems). Theorem 5 locates the jump to NP-hardness: it happens as soon as a single fixed nonzero bilinear pairing is available, mirroring the integer side, where one fixed nonzero B already carries all of H10. NP-completeness of tropical *polynomial* systems in the "maximum attained twice" (tropical prevariety) sense is due to Theobald (J. Symbolic Comput. 2006). That is a different equation notion; Theorem 5 concerns two-sided semiring equations and fixed B.

---

## 6. What changes from the integer proof

| Integer proof step | Over an idempotent semiring |
|---|---|
| Quotient by radicals, giving a free lattice | The quotient of 𝔹^m by "same row behaviour" is a finite join-semilattice, not free. We avoid it by pinning to a minimal row (Lemma 2). |
| Frame unimodular by determinant growth, then inverse | Frame need not be invertible (examples in §1). An idempotent power works for every finite S (Theorem 1). |
| Adjoint centre C, then H10(C) undecidable | Over finite S the centre is finite and the target problem is the positive-existential theory of a finite semiring, hence in NP. The scalar corner suffices. |
| Every fixed nonzero B undecidable | Every fixed nonzero integral B NP-complete (𝔹, retracts, tropical); B = 0 in P. |

## Open questions

1. **Counting.** Is #BIL_𝔹(B) #P-complete for every nonzero integral B under parsimonious reductions? The frame normalisation of Theorem 1 is not parsimonious: many frames map to the same normalised solution.
2. **Finite semirings without a retraction onto 𝔹.** Is BIL_S(B) NP-hard for every finite commutative semiring S with 0 ≠ 1 and every B ≠ 0? A CSP-style dichotomy over the polymorphisms of the positive-existential structure of S would settle this.
3. **Non-integral tropical B.** For B over T_Q not diagonally equivalent to a 0/−∞ pattern, is BIL_T(B) NP-hard?
4. **Infinite idempotent semirings in the exact format.** Theorem 1 needs periodic matrix monoids. For T_Z we get exact-format hardness only through Theorem 4, so only for integral B. For 𝔹[Z²] see the companion package.

## Credits and prior art

Manin's conjecture: F. Manin, *Rational homotopy type and computability*, arXiv 2007.10632, §7. The integer theorem and frame normalisation: [BilinearDiophantineUndecidability](../BilinearDiophantineUndecidability/). The box analogue: [FeasibleManinBilinearSystems](../FeasibleManinBilinearSystems/) (commit 0eaa0f3). Integer programming in NP: I. Borosh and L. B. Treybig, Proc. AMS 55 (1976); C. H. Papadimitriou, J. ACM 28 (1981). Max-plus linear systems and mean-payoff games: M. Bezem, R. Nieuwenhuis and E. Rodríguez-Carbonell, *The max-atom problem and its relevance* (LPAR 2008); D. Grigoriev and V. Podolskii, work on the complexity of tropical linear systems and tropical Nullstellensätze; M. Akian, S. Gaubert and A. Guterman, *Tropical polyhedra are equivalent to mean payoff games* (2012). Tropical prevarieties: T. Theobald, *On the frontiers of polynomial computations in tropical geometry*, J. Symbolic Comput. 41 (2006). The idempotent-power argument is the standard fact that every element of a finite semigroup has an idempotent power; its use for frame normalisation appears to be new here.
