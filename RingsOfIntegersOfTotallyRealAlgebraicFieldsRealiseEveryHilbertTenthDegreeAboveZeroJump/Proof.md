# Rings of integers of totally real algebraic fields realise every Hilbert-tenth degree above 0′: proofs

Status: written proof, not independently audited.

## 0. Notation and inputs

L ⊆ ℚ̄ is an algebraic field, O_L its ring of algebraic integers, Root(L) the set of f ∈ ℤ[x] with a root in L, HTP(O_L) the set of integer polynomial systems solvable in O_L. ≤_e is enumeration reducibility; A is *total* if ℕ ∖ A ≤_e A; K_A is the e-complete set of {X : X ≤_e A}, and K_A ≡_m A′ for total A.

E is the elliptic curve 37a1, y² + y = x³ − x. E(ℚ) ≅ ℤ and E has no complex multiplication.

**Inputs.**
- [MR] B. Mazur, K. Rubin, *Diophantine stability*, Amer. J. Math. 140 (2018), arXiv 1503.04642. We use: Definition 8.1 and Lemma 8.4 (the relative Selmer group Sel(L/K, A[λ]) ⊆ H¹(K, A[λ]) and its identification with the classical λ-Selmer group of the twist A_L); Proposition 8.8 (for L/K cyclic of degree ℓ: rank A(L) ≤ rank A(K) + rank_ℤ(R)·(ℓ − 1)·dim Sel(L/K, A[λ])); Theorem 9.21 (under hypotheses (H.1)–(H.7) there are infinitely many cyclic L/K of degree ℓ with Sel(L/K, A[λ]) = 0; see the second paragraph of its proof); Proposition 10.1 ((H.1)–(H.5) hold for all sufficiently large ℓ).
- [MRS] B. Mazur, K. Rubin, A. Shlapentokh, arXiv 2208.09963, Theorem 3.5 and Remarks 3.2(3), 3.6, in the form of [DS] Proposition 4.1: one integer system F_E defines ℤ over O_L for every totally real algebraic L with E(L)/E(ℚ) torsion.
- [DS] DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet: Theorem 3.1 (for such L, the Diophantine subsets of ℕ over O_L are exactly the sets ≤_e Root(L)), Corollaries 3.2 and 3.3.
- [TT] RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump: the tower construction and Lemma 1.3.
- J.-P. Serre, *Propriétés galoisiennes des points d'ordre fini des courbes elliptiques* (1972): for non-CM E/ℚ, ρ̄_{E,ℓ}(G_ℚ) = GL₂(𝔽_ℓ) for all large ℓ.
- R. Friedberg (1957), jump inversion: every Turing degree 𝐚 ≥ 𝟎′ is 𝐝′ for some 𝐝.

## 1. Mazur–Rubin hypotheses hold for all large ℓ over every number field

**Lemma 1.1.** Let K be a number field. For all sufficiently large primes ℓ, the image of G_{K(μ_ℓ)} in Aut(E[ℓ]) ≅ GL₂(𝔽_ℓ) contains SL₂(𝔽_ℓ), and (H.1)–(H.7) of [MR] hold for A = E over K with R = ℤ and λ = ℓ.

*Proof.* By Serre, ρ̄(G_ℚ) = GL₂(𝔽_ℓ) for ℓ large. The subgroup ρ̄(G_K) has index at most [K:ℚ] in GL₂(𝔽_ℓ), so H = ρ̄(G_K) ∩ SL₂(𝔽_ℓ) has index at most [K:ℚ] in SL₂(𝔽_ℓ). For ℓ > 11 every proper subgroup of SL₂(𝔽_ℓ) has index at least ℓ + 1 (Galois), so H = SL₂(𝔽_ℓ) once ℓ + 1 > [K:ℚ]. Since det ∘ ρ̄ is the mod-ℓ cyclotomic character, ρ̄(G_{K(μ_ℓ)}) = ρ̄(G_K) ∩ SL₂(𝔽_ℓ) ⊇ SL₂(𝔽_ℓ).

(H.1)–(H.5) hold for large ℓ by [MR] Proposition 10.1, whose proof is valid over any number field. For (H.6) take τ₀ ∈ G_{K(μ_ℓ)} acting as diag(a, a⁻¹) with a ∈ 𝔽_ℓ^× ∖ {1} and a² ≠ 1 when ℓ ≥ 5: no eigenvalue is 1, so E[ℓ]/(τ₀ − 1)E[ℓ] = 0. For (H.7) take τ₁ acting as the transvection (1 1; 0 1): (τ₁ − 1)E[ℓ] is a line, so the quotient has dimension 1, which is length 1 over End(E)/ℓ = 𝔽_ℓ. ∎

So, over every number field K, the conclusion of [MR] Theorem 9.21 holds for every sufficiently large ℓ, not only for a set of positive density. This also repairs the quotation "all but finitely many ℓ" used in [TT] Lemma 1.1, which in [MR] Theorem 1.2 reads "a set of positive density": for a non-CM elliptic curve the stronger form holds by Lemma 1.1.

## 2. A decidable certificate of diophantine stability

For a number field K and a cyclic extension M/K of prime degree ℓ, write Sel(M/K) := Sel(M/K, E[ℓ]) ⊆ H¹(K, E[ℓ]) ([MR] Definition 8.1).

**Lemma 2.1.** (a) If Sel(M/K) = 0 then rank E(M) = rank E(K).
(b) For every number field K and every sufficiently large prime ℓ there are infinitely many cyclic M/K of degree ℓ with Sel(M/K) = 0.
(c) The predicate "Sel(M/K) = 0", for K given by a minimal polynomial and M given by a polynomial h ∈ K[x] with K[x]/(h) cyclic of degree ℓ over K, is decidable.

*Proof.* (a) [MR] Proposition 8.8 with A = E, R = ℤ, n = 1.

(b) [MR] Theorem 9.21, whose hypotheses hold by Lemma 1.1. Its proof produces, for each finite set T₀ of silent primes, a cyclic M/K of degree ℓ with Sel(M/K) = 0 (the sentence "Proposition 9.17 shows Sel(L/K, A[λ]) = 0"), and these M are pairwise distinct.

(c) By [MR] Lemma 8.4, Sel(M/K) is the classical λ-Selmer group of the twist A_M, an abelian variety over K of dimension ℓ − 1, explicitly given as a factor of the Weil restriction Res_{M/K} E, with A_M[λ] ≅ E[ℓ] as G_K-modules. Let Σ be the finite computable set of places consisting of the archimedean places, the places above ℓ, the bad places of E and the places ramified in M. Then:
- Sel(M/K) is contained in H¹(G_{K,Σ}, E[ℓ]), the classes unramified outside Σ. This finite group is computable: by inflation–restriction it is determined by Hom(G_{F,Σ}, E[ℓ])^{Gal(F/K)} with F = K(E[ℓ]), and the relevant elementary abelian ℓ-extensions of F unramified outside Σ are computed by Kummer theory over F(μ_ℓ) from the Σ-unit group and the ℓ-torsion of the Σ-class group of F(μ_ℓ), both computable.
- For v ∈ Σ, the local condition is the image of the Kummer map A_M(K_v)/λA_M(K_v) → H¹(K_v, E[ℓ]). This image is finite of known order: for an isogeny λ of an abelian variety A over a local field, |A(K_v)/λA(K_v)| = |A(K_v)[λ]| · ‖det dλ‖_v^{−1} (Schaefer 1996, Lemma 3.8), the second factor being 1 for v ∤ ℓ; and A_M(K_v)[λ] ≅ E[ℓ]^{G_{K_v}} = E(K_v)[ℓ], since A_M[λ] ≅ E[ℓ] as G_K-modules ([MR] §6), which is computable. Enumerate points of A_M(K_v) to increasing p-adic precision and stop when their images generate a subgroup of that order. For v ∉ Σ the condition is the unramified subgroup.
- Sel(M/K) is the intersection of the computable finite group H¹(G_{K,Σ}, E[ℓ]) with the preimages of finitely many computable local subgroups. Whether it is 0 is a finite check. ∎

Only the implication (a), the existence (b) and the semi-decidability of "Sel(M/K) = 0" are used below; decidability is more than needed.

## 3. Computable towers for every set D

Fix a computable partition of the primes ≥ 5 into infinite computable sets P₀, P₁, P₂, … (for example by the index of the prime and a pairing function).

**Construction.** Let D ⊆ ℕ. Put K₀ = ℚ and ℓ₋₁ = 3. Given K_i and ℓ_{i−1}, let j = 2i if i ∈ D and j = 2i + 1 if i ∉ D. Search, in a fixed computable order, through pairs (ℓ, h) with ℓ ∈ P_j, ℓ > max(ℓ_{i−1}, i + 1), h ∈ K_i[x] of degree ℓ, such that
- K_i[x]/(h) is a field, Galois and cyclic of degree ℓ over K_i;
- Sel(K_i[x]/(h) / K_i) = 0.
Take the first pair found, put K_{i+1} = K_i[x]/(h), ℓ_i = ℓ, and L_D = ⋃_i K_i.

**Lemma 3.1.** (a) The search always halts. (b) The tower (K_i, ℓ_i)_i is computable from D, by one Turing functional Φ independent of D: the i-th stage uses only D ∩ {0, …, i}. (c) Every K_i is totally real and rank E(K_i) = 1, so L_D is totally real and E(L_D)/E(ℚ) is torsion.

*Proof.* (a) P_j is infinite, so it contains primes ℓ beyond the bound of Lemma 1.1 for K_i; for such ℓ, Lemma 2.1(b) gives a pair. (b) Both search conditions are decidable (Lemma 2.1(c); being a cyclic field extension of given degree is decidable). The only oracle query at stage i is "i ∈ D". (c) By induction: Lemma 2.1(a) gives rank E(K_{i+1}) = rank E(K_i) = rank E(ℚ) = 1. A cyclic extension of odd prime degree of a totally real field is totally real, since complex conjugation over a real place would have order dividing both 2 and ℓ. A point of E(L_D) lies in some E(K_i), so E(L_D) has rank 1 and E(L_D)/E(ℚ) is torsion. ∎

The difference from [TT] is only the stability test: [TT] tested "E(M) = E(K_i)", which is Π⁰₁ and needed ∅′. Here the test is the decidable sufficient condition Sel = 0, which by Mazur–Rubin is always eventually met.

## 4. Degrees

**Theorem 4.1.** For every D ⊆ ℕ:
(a) Root(L_D) ≡_T D, and Root(L_D) is total; in fact D ⊕ (ℕ ∖ D) ≤_e Root(L_D) ≤_T D.
(b) ℤ is Diophantine over O_{L_D}, by the integer system F_E, which does not depend on D.
(c) The Diophantine subsets of ℕ over O_{L_D} are exactly the sets c.e. in D, and HTP(O_{L_D}) ≡_m D′.
(d) For every n ≥ 1 the Σ_n fragment of Th(O_{L_D}) (parameter-free, language of rings) is Σ⁰_n(D)-complete, and Th(O_{L_D}) ≡_T D^{(ω)}.
(e) BLIN(O_{L_D}) ≡_m D′.

*Proof.* [TT] Lemma 1.3 holds verbatim for the new towers, because it uses only [K_{i+1}:K_i] = ℓ_i prime, ℓ_i increasing and ℓ_i > i + 1: (i) a prime ℓ divides the degree of a number subfield of L_D iff ℓ = ℓ_i for some i; (ii) if f ∈ ℤ[x] has a root in L_D, it has one in K_{deg f}.

(a) By (ii) and Lemma 3.1(b), f ∈ Root(L_D) iff f has a root in K_{deg f}, which is decidable from the first deg f stages of the tower, hence from D. Conversely, by (i), i ∈ D iff some monic irreducible g ∈ Root(L_D) has a degree with a prime factor in P_{2i}, and i ∉ D iff the same holds with P_{2i+1}. These are enumeration reductions. Totality: ℕ ∖ Root(L_D) ≤_T D, hence ≤_e D ⊕ (ℕ ∖ D) ≤_e Root(L_D).
(b) Lemma 3.1(c) and [DS] Proposition 4.1.
(c) [DS] Theorem 3.1 and Corollary 3.2 with Root(L_D) total of degree deg D.
(d) [DS] Corollary 3.3.
(e) As in [TT] Corollary 3.1: HTP(O_L) ≤_m BLIN(O_L) through the lower reduction HTP_{r−1} ≤ BLIN_r valid over every commutative ring, and BLIN(O_L) ≤_m HTP(O_L) since BLIN is an existential question with integer data. ∎

**Corollary 4.2 (the spectrum is the cone).** Let 𝒮 be the set of Turing degrees deg HTP(O_L), for L totally real algebraic with ℤ Diophantine over O_L. Then 𝒮 = {𝐚 : 𝐚 ≥ 𝟎′}. The same holds for m-degrees in the following sense: for every 𝐚 ≥ 𝟎′ there is such an L with HTP(O_L) ≡_m A′ for a set A with A′ ∈ 𝐚.

*Proof.* (⊆) If ℤ is Diophantine over O_L by φ, then a system P(x) = 0 is solvable in ℤ iff P(x) = 0 ∧ ⋀_i φ(x_i) is solvable in O_L, so H10(ℤ) ≤_m HTP(O_L) and deg HTP(O_L) ≥ 𝟎′ by Matiyasevich. (⊇) Given 𝐚 ≥ 𝟎′, Friedberg gives 𝐝 with 𝐝′ = 𝐚; take D ∈ 𝐝 and apply Theorem 4.1(c). ∎

**Corollary 4.3 (degrees strictly between 𝟎 and 𝟎′, and between 𝟎′ and 𝟎″).**
(a) For every D with ∅ <_T D <_T ∅′, the existential top is attained by O_{L_D}, with Root(L_D) of degree strictly between 𝟎 and 𝟎′. If moreover D is low (D′ ≡_T ∅′), then HTP(O_{L_D}) ≡_T ∅′: Hilbert's tenth problem over O_{L_D} is Turing-equivalent to the halting problem although Root(L_D) is not computable. The Diophantine subsets of ℕ over O_{L_D} are the sets c.e. in D; this class contains D and ℕ ∖ D, so it strictly contains the c.e. sets unless D is computable.
(b) Every degree 𝐚 with 𝟎′ ≤ 𝐚 ≤ 𝟎″, in particular every degree strictly between 𝟎′ and 𝟎″, is deg HTP(O_L) for some totally real L.
(c) For no D is HTP(O_{L_D}) ≡_T Root(L_D), since D <_T D′.

*Proof.* (a) Theorem 4.1 with D of the given degree. (b) Corollary 4.2. (c) Theorem 4.1(a), (c). ∎

[TT] reached deg HTP only in {𝟎′} ∪ {𝐝′ : 𝐝 ≥ 𝟎′} = {𝟎′} ∪ {𝐚 : 𝐚 ≥ 𝟎″}. The whole interval strictly between 𝟎′ and 𝟎″ (which is non-empty and dense by Sacks) is new.

**Corollary 4.4 (uniformity).** There is one Turing functional Φ and one integer system F_E such that, for every D ⊆ ℕ, Φ^D presents the tower of L_D, F_E defines ℤ over O_{Φ^D}, and the m-reduction of D′ to HTP(O_{L_D}) is uniform in D. Distinct D give non-isomorphic fields, so each Turing degree carries ℵ₀ (and the whole construction 2^ℵ₀) pairwise non-isomorphic such fields.

*Proof.* Lemma 3.1(b), Theorem 4.1, and [TT] Corollary 2.3 for non-isomorphism (D is read off from the set of primes dividing degrees of number subfields). ∎

## 5. What this does not do

1. Fields. Nothing here says that ℤ is Diophantine in the field L_D. Over the field the divisibility step of [DS] Proposition 2.1 is empty. The obstruction of UniformDiophantineIntegersAcrossNumberFields (no formula sound along a cofinal family in a large field) does not apply to L_D, which need not be large, but no formula sound along the whole tower K_0 ⊂ K_1 ⊂ ⋯ is known either.
2. Quadratic extensions. [MRS] also cover quadratic extensions F of totally real fields, so ℤ is Diophantine over O_F for every quadratic F/L_D ([MRS] Corollary 18.2). Root(F) and HTP(O_F) are located only partly; see the companion package on CM rings.
3. The certificate Sel(M/K) = 0 is stronger than diophantine stability. We do not claim that every stable extension is detected.

## References

B. Mazur, K. Rubin, Diophantine stability, Amer. J. Math. 140 (2018), arXiv 1503.04642 (Definition 8.1, Lemma 8.4, Proposition 8.8, Theorem 9.21, Proposition 10.1). B. Mazur, K. Rubin, A. Shlapentokh, arXiv 2208.09963. J.-P. Serre (1972). E. F. Schaefer, Class groups and Selmer groups, J. Number Theory 56 (1996) (local Kummer image orders); E. F. Schaefer, M. Stoll, How to do a p-descent on an elliptic curve, Trans. AMS 356 (2004). R. Friedberg (1957); J. Shoenfield (1959); G. Sacks (1964). Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971) for the number-field comparisons. Companion packages: DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet, RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump, AlgebraicFieldsHilbertTenthSpectrum, UniformDiophantineIntegersAcrossNumberFields, ManinConjectureHoldsOverEveryNumberField.
