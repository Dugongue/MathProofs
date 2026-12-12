# Rings of integers of totally real algebraic fields attain the existential top in every degree above 0′: proofs

Status: written proof, not independently audited.

## 0. Setting and inputs

Notation as in the companion package DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet ("[DS]"): Root(L), O_L, HTP(O_L), ≤_e, total sets. For every algebraic L, Root(L) ≤_m HTP(O_L) after the monic normalisation f ↦ f̃, and HTP(O_L) ≤_e Root(L) ([DS] Theorem 3.1 (⇒)). So deg Root(L) ≤ deg HTP(O_L) ≤ deg Root(L)′. We call the right end the *existential top*.

Fix E: y² + y = x³ − x (conductor 37). E(ℚ) ≅ ℤ, and E has no complex multiplication (j = 110592/37 is not an integer).

**Inputs.**
- [MR] Mazur–Rubin, Diophantine stability (Amer. J. Math. 2018), Theorem 1.2, as quoted in [MRS] Theorem 16.5. For a non-CM elliptic curve over a number field K, for all but finitely many primes ℓ there are infinitely many cyclic extensions M/K of degree ℓ with E(M) = E(K).
- [MRS] Mazur–Rubin–Shlapentokh, arXiv 2208.09963, through [DS] Proposition 4.1: one integer system F_E defines ℤ over O_L for every totally real L with E(L)/E(ℚ) torsion.
- [DS] Theorem 3.1 and Corollaries 3.2, 3.3.

Fix a computable partition of the primes into infinite sets P_0, P_1, P_2, …, for example: the k-th prime lies in P_j iff k = ⟨j, m⟩ for some m, where ⟨·,·⟩ is a computable pairing bijection.

## 1. The towers

**Construction.** Let D ⊆ ℕ. Define number fields K_0 = ℚ ⊆ K_1 ⊆ ⋯ and primes ℓ_0 < ℓ_1 < ⋯ as follows. Given K_i, let j = 2i if i ∈ D and j = 2i + 1 if i ∉ D. Search, in a fixed order, through pairs (ℓ, h) with ℓ ∈ P_j, ℓ > max(ℓ_{i−1}, i + 1), and h ∈ K_i[x] of degree ℓ, such that:
- K_i[x]/(h) is a field, cyclic Galois of degree ℓ over K_i;
- E(K_i[x]/(h)) = E(K_i).

Take the first such pair and put K_{i+1} = K_i[x]/(h), ℓ_i = ℓ. Let L_D = ⋃_i K_i.

**Lemma 1.1.** The search always succeeds. Every K_i is totally real with E(K_i) = E(ℚ), so L_D is totally real with E(L_D) = E(ℚ).

*Proof.* By induction. E is non-CM over K_i. By [MR], all but finitely many ℓ ∈ P_j (an infinite set) admit infinitely many cyclic M/K_i of degree ℓ with E(M) = E(K_i). So a pair exists. If K_i is totally real and M/K_i is cyclic of odd prime degree, then for each real embedding of K_i, complex conjugation induces an automorphism of M over K_i of order ≤ 2 in a group of odd order. It is trivial, so all extensions of that embedding are real. Hence M is totally real. E(K_{i+1}) = E(K_i) = E(ℚ). A point of E(L_D) lies in some E(K_i). ∎

**Lemma 1.2.** The tower (K_i, ℓ_i)_i is computable from D ⊕ ∅′.

*Proof.* Being a cyclic field extension of degree ℓ is decidable. "E(M) = E(K_i)" says that every point of E(M) lies in E(K_i). Points of E(M) can be enumerated, and membership in E(K_i) is decidable, so the condition is Π⁰₁ and is decided by ∅′. The bit "i ∈ D" is read from D. ∎

**Lemma 1.3 (degrees).** (a) [K_n : ℚ] = ℓ_0 ⋯ ℓ_{n−1}. A prime ℓ divides the degree of some number field contained in L_D iff ℓ = ℓ_i for some i.
(b) If f ∈ ℤ[x] has a root in L_D, then it has a root in K_{deg f}.

*Proof.* (a) The first claim holds by construction. Every number subfield of L_D lies in some K_m, so its degree divides ℓ_0 ⋯ ℓ_{m−1}. And ℓ_i divides [K_{i+1} : ℚ].
(b) Let α ∈ L_D be a root and m minimal with α ∈ K_m. If m ≥ 1, then α ∉ K_{m−1} and [K_m : K_{m−1}] = ℓ_{m−1} is prime, so K_m = K_{m−1}(α) and ℓ_{m−1} ≤ deg f. Since ℓ_{m−1} > m, this gives m < deg f. ∎

## 2. Degrees of the root set and of HTP

**Theorem 2.1.** Let D ≥_T ∅′. Then:
(a) Root(L_D) ≡_T D, and Root(L_D) is total. Indeed D ⊕ (ℕ ∖ D) ≤_e Root(L_D) ≤_T D.
(b) ℤ is Diophantine over O_{L_D}, by the system F_E, which does not depend on D.
(c) The Diophantine subsets of ℕ over O_{L_D} are exactly the sets c.e. in D, and HTP(O_{L_D}) ≡_m D′. So the existential top deg HTP = (deg Root)′ is attained.
(d) For every n ≥ 1 the Σ_n fragment of Th(O_{L_D}) is Σ⁰_n(D)-complete, and Th(O_{L_D}) ≡_T D^(ω).

*Proof.* (a) Since D ≥_T ∅′, Lemma 1.2 makes the tower computable from D. By Lemma 1.3(b), f ∈ Root(L_D) iff f has a root in K_{deg f}, which is decidable from the tower. So Root(L_D) ≤_T D.

Conversely, by Lemma 1.3(a): i ∈ D iff ℓ_i ∈ P_{2i} iff some prime of P_{2i} divides the degree of a number subfield of L_D. That holds iff there is a monic irreducible g ∈ Root(L_D) whose degree has a prime factor in P_{2i}. This is an enumeration reduction of D to Root(L_D). The same with P_{2i+1} reduces ℕ ∖ D. So D ⊕ (ℕ ∖ D) ≤_e Root(L_D).

Totality: ℕ ∖ Root(L_D) ≤_T D, so it is ≤_e D ⊕ (ℕ ∖ D) ≤_e Root(L_D).

(b) Lemma 1.1 and [DS] Proposition 4.1.

(c) By [DS] Theorem 3.1 the Diophantine sets are those ≤_e Root(L_D). Since Root(L_D) is total and ≡_T D, these are the sets c.e. in D. HTP(O_{L_D}) is m-complete for that class ([DS] Corollary 3.2), hence ≡_m D′.

(d) [DS] Corollary 3.3, with Σ⁰_n(Root(L_D)) = Σ⁰_n(D). ∎

**Theorem 2.2 (degree 0).** For L = ℚ(ζ_{p^∞})⁺ (p prime), Root(L) is computable, ℤ is Diophantine over O_L, the Diophantine subsets of ℕ over O_L are exactly the c.e. sets, and HTP(O_L) ≡_m ∅′.

*Proof.* ℤ is Diophantine over the ring of integers of every abelian field with finitely many ramified primes ([MRS] Theorem 1.10, due to Shlapentokh, Kato, Ribet and Rohrlich), and L is totally real. Root(L) is computable. L is Galois over ℚ, so an irreducible f has a root in L iff ℚ(α) ⊆ L for a root α of f. By Kronecker–Weber this holds iff ℚ(α) is abelian over ℚ, totally real, and unramified outside p. All three conditions are decidable: compute the Galois group of f, the signature, and the primes dividing the discriminant of ℚ(α). Factor a general f into irreducibles first. Apply [DS] Corollary 3.2 with a computable, hence total, Root(L). ∎

**Corollary 2.3 (spectrum).** The set of Turing degrees deg Root(L), for totally real algebraic L at which the existential top for O_L is attained (HTP(O_L) ≡_m Root(L)′, with ℤ Diophantine over O_L), contains 𝟎 and every 𝐝 ≥ 𝟎′. There are 2^ℵ₀ such fields, pairwise non-isomorphic.

*Proof.* Theorems 2.1 and 2.2. Distinct D give non-isomorphic L_D, because D is recovered from the set of primes dividing degrees of number subfields (Lemma 1.3(a)), which is an isomorphism invariant. ∎

So the analogue of question 2 of AlgebraicFieldsHilbertTenthSpectrum (is the top attained in every degree?) has a positive answer for rings of integers, on the cone above 𝟎′ and at 𝟎. The field version (H10(L) ≡ Root(L)′) stays open. By NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields it is equivalent to a dense Diophantine core in L, and it would follow from O_{L_D} being Diophantine in the field L_D.

## 3. Consequences for the Manin bilinear problem

BLIN(R) is the problem: given integer matrices A_1, …, A_r and an integer vector c, are there x ∈ R^r and y with (Σ x_i A_i) y = c?

**Corollary 3.1.** For D ≥_T ∅′, BLIN(O_{L_D}) ≡_m D′, and BLIN(O_{ℚ(ζ_{p^∞})⁺}) ≡_m ∅′.

*Proof.* The lower reduction HTP_{r−1}(R) ≤ BLIN_r(R) holds over every commutative ring (FewLeftUnknownsOverEveryNumberField, sandwich lemma), so HTP(O_L) ≤_m BLIN(O_L). Conversely, BLIN is an existential question over O_L with integer data, so BLIN(O_L) ≤_m HTP(O_L). Apply Theorems 2.1 and 2.2. ∎

So the hard side of the Manin dichotomy, which over every number field sits at 𝟎′ by (★) (ManinConjectureHoldsOverEveryNumberField), sits at exactly 𝐝′ over these rings, for every 𝐝 ≥ 𝟎′.

## 4. Limits

1. Degrees strictly between 𝟎 and 𝟎′ are not reached. The construction needs ∅′ to certify diophantine stability (a Π⁰₁ condition), so Root(L_D) ≡_T D ⊕ ∅′ for arbitrary D. Abelian fields with finitely many ramified primes form only a countable family of computable fields.
2. The fields L_D are not Galois over ℚ, and nothing here says that ℤ is Diophantine in the field L_D. The field-level existential top, H10(K_S) ≡ Root(K_S)′ for multiquadratic K_S, is untouched.
3. The construction is pointwise: the reduction from D′ to HTP(O_{L_D}) is uniform in D, but the field L_D depends on the first-found stable extensions.

## References

B. Mazur, K. Rubin, Diophantine stability, Amer. J. Math. 140 (2018), Theorem 1.2. B. Mazur, K. Rubin, A. Shlapentokh, arXiv 2208.09963 (Theorems 1.10, 3.5, 16.5, Remarks 3.2, 3.6). J.-P. Serre, Propriétés galoisiennes des points d'ordre fini des courbes elliptiques (1972). L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava, A. Burungale, arXiv 2612.08971, used only in the comparison with number fields. Companion packages: DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet, AlgebraicFieldsHilbertTenthSpectrum, NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields, FewLeftUnknownsOverEveryNumberField, ManinConjectureHoldsOverEveryNumberField.
