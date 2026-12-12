# Non-big Galois algebraic fields realise the first-order top in every Turing degree: proofs

Status: written proof, not independently audited.

## 0. Setting and inputs

An *algebraic field* is a subfield L ⊆ ℚ̄. Its root set is Root(L) = {f ∈ ℤ[x] : f has a root in L}. Th(L) is the complete first-order theory of L in the language of rings, without parameters. For a set S ⊆ ℕ, S^(ω) = {⟨n, x⟩ : x ∈ S^(n)} is the ω-jump. Th(ℕ, +, ·, S) is the theory of arithmetic with a predicate for S, and it is Turing equivalent to S^(ω).

L is *big* if every positive integer divides the degree of some number field contained in L. Otherwise L is *non-big*. Equivalently, L is p-finite for some prime p, meaning ord_p [L:ℚ] < ∞ as a supernatural number.

**[MRS]** B. Mazur, K. Rubin, A. Shlapentokh, *Defining ℤ using unit groups*, arXiv 2303.02521.
- Theorem 4.8: one parameter-free ∀∀∃…∃ formula defines ℤ in O_L for every non-big algebraic L.
- Corollary 1.10 and its proof: if M is a non-big Galois extension of a number field, or the compositum of all extensions of degree ≤ d of a number field, then O_M is first-order definable in M (via Shlapentokh, Israel J. Math. 2018, uniform p-boundedness), so ℤ is first-order definable in M.

The definition of O_M may use parameters from M.

**[AFS]** Companion package AlgebraicFieldsHilbertTenthSpectrum, Theorem 10. For S ⊆ ℕ and primes p_0 < p_1 < ⋯ put

  K_S = ℚ(√p_{2n} : n ∈ S)(√p_{2n+1} : n ∉ S).

Then Root(K_S) ≡_T S. By Kummer theory, for every n: p_{2n} is a square in K_S iff n ∈ S.

## 1. Removing parameters in Galois fields

**Lemma 1.1.** Let L be an algebraic field, Galois over ℚ (possibly of infinite degree). Let X ⊆ L^k be first-order definable in L with parameters and invariant under Aut(L). Then X is definable without parameters.

*Proof.* Let X = ψ(L; a) with a ∈ L^r. Choose a primitive element θ of ℚ(a), with minimal polynomial h ∈ ℤ[x], and g ∈ ℚ[x]^r with a = g(θ). Put

  ψ′(x) := ∃t (h(t) = 0 ∧ ψ(x; g(t))),

with the rational coefficients of g cleared by integer multiples. Let t ∈ L be a root of h. Some σ ∈ Gal(ℚ̄/ℚ) has σ(θ) = t. Because L is normal, σ restricts to τ ∈ Aut(L). Then

  ψ(L; g(t)) = ψ(L; τ g(θ)) = τ(ψ(L; g(θ))) = τ(X) = X.

So ψ′(L) = X. ∎

**Corollary 1.2.** For every non-big algebraic field L that is Galois over ℚ, ℤ is first-order definable in L without parameters.

*Proof.* L is a non-big Galois extension of ℚ, so ℤ is definable in L with parameters by [MRS]. ℤ is fixed pointwise by Aut(L). Apply Lemma 1.1. ∎

Examples:
- every multiquadratic field, including K_S for every S, since its degree is a power of 2 and it is 3-finite;
- the field ℚ(ζ_{ℓ^∞}) of all ℓ-power roots of unity, of degree (ℓ−1)ℓ^∞, which is p-finite for every prime p not dividing ℓ(ℓ−1);
- every Galois field all of whose finite Galois subextensions have degree prime to a fixed prime p.

## 2. The upper bound for every algebraic field

**Proposition 2.1.** For every algebraic field L, L has a presentation computable from Root(L). Hence Th(L) ≤_T Root(L)^(ω).

*Proof.* Enumerate ℤ[x] as f_0, f_1, …. We build number fields K_0 = ℚ ⊆ K_1 ⊆ ⋯, each given as ℚ[x]/(g_s), maintaining the invariant that K_s embeds into L.

At stage s:
- factor f_s over K_s;
- for each irreducible factor q, form K_s[y]/(q) and compute the minimal polynomial g′ over ℚ of a primitive element;
- query whether g′ ∈ Root(L);
- let K_{s+1} be the field of the first factor that passes, or K_s if none passes.

Each test is computable from Root(L), and g′ ∈ Root(L) means K_{s+1} embeds into L.

(i) U = ⋃_s K_s embeds into L. Each K_s has finitely many embeddings into L, and restriction maps embeddings of K_{s+1} to embeddings of K_s. König's lemma gives a compatible system.

(ii) Root(L) ⊆ Root(U). Let f = f_s have a root β ∈ L, and let ι: K_s → L be an embedding. Then ι(K_s)(β) ⊆ L. It is isomorphic over K_s to K_s[y]/(q) for the irreducible factor q of f_s that has the ι-transport of β as a root. So some factor passes the test, and K_{s+1} contains a root of f.

From (ii), every number subfield ℚ(γ) ⊆ L embeds into U, and König's lemma gives L ↪ U. An algebraic field that embeds into itself does so surjectively, because each element's conjugates in the field are finitely many and are permuted injectively. So L ↪ U ↪ L forces L ≅ U.

U is presented computably in Root(L). Truth in a structure computable in D is computable in D^(ω). ∎

## 3. The top is attained in every degree

**Theorem 3.1.** For every S ⊆ ℕ,

  Th(K_S) ≡_m Th(ℕ, +, ·, S),  so  Th(K_S) ≡_T S^(ω) ≡_T Root(K_S)^(ω).

*Proof.*

(≥) By Corollary 1.2, a parameter-free formula δ defines ℤ in K_S. By Lagrange, ν(x) := ∃a, b, c, d (δ(a) ∧ … ∧ δ(d) ∧ x = a² + b² + c² + d²) defines ℕ. The function n ↦ p_{2n} is definable in (ℕ, +, ·) by a formula π(n, p). Translate an arithmetic sentence with predicate S as follows:
- relativise quantifiers to ν;
- keep + and · as field operations;
- replace S(n) by ∃p ∃y (π(n, p) ∧ y² = p), with π itself relativised.

By the Kummer fact in [AFS], the translation preserves truth. It is computable.

(≤) K_S has a presentation in which the field operations are computable from S: adjoin √p for p in the set P of adjoined primes, which is computable from S, with arithmetic in the multiquadratic basis. Relations computable from S are definable in (ℕ, +, ·, S). Translating each quantifier over K_S into a quantifier over codes gives a computable map from Th(K_S) into Th(ℕ, +, ·, S).

Finally, Th(ℕ, +, ·, S) ≡_T S^(ω) is standard, and Root(K_S) ≡_T S by [AFS]. ∎

**Corollary 3.2 (first-order top in every degree).** For every Turing degree 𝐝 there is an algebraic field L with deg Root(L) = 𝐝 and deg Th(L) = 𝐝^(ω), the largest value Proposition 2.1 allows. For 𝐝 = 𝟎 one can take any computable multiquadratic field, for example ℚ(√p : p prime), whose theory is ≡_T 𝟎^(ω), the degree of true arithmetic.

This settles the first-order analogue of question 2 of AlgebraicFieldsHilbertTenthSpectrum. The existential version, H10(K_S) ≡ Root(K_S)′, remains open. By the companion package NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields (Corollary 4.5), it is equivalent to the existence of a dense Diophantine core in K_S. Unconditionally, Root(K_S) ≤_m H10(K_S) ≤_T Root(K_S)′.

## 4. Fragments

**Proposition 4.1.** Let c be the larger of the numbers of quantifier blocks in fixed prenex forms of ν(x) and of ¬ν(x). Then for every n ≥ 1 and every S:
(a) the set of Σ_n sentences true in K_S is Σ⁰_n(S);
(b) every Σ⁰_n(S) set of natural numbers is definable in K_S by a parameter-free Σ_{n+c+1} formula, and the Σ_{n+c+1} fragment of Th(K_S) is Σ⁰_n(S)-hard under many-one reductions.

*Proof.* (a) In the presentation of Theorem 3.1 the matrix is decidable in S, and n alternating blocks of quantifiers over codes give Σ⁰_n(S).

(b) A Σ⁰_n(S) set is defined in (ℕ, +, ·, S) by a prenex formula with n blocks, with S occurring in the matrix. Relativise each quantifier, using ∃x (ν(x) ∧ …) and ∀x (¬ν(x) ∨ …). Replace each S(t) by its existential translation and each ¬S(t) by the universal one. Prenexing adds at most c + 1 blocks. ∎

So the prenex hierarchy of Th(K_S) realises the arithmetical hierarchy relative to S, up to a fixed shift. Compare PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy, where for number fields the shift is 0 because the definition of ℤ is existential. Whether the shift can be 0 for any infinite algebraic field is the Diophantine core question.

## 5. Relation to (★)

(★) is not used in Theorem 3.1. It enters through the comparison with number fields:
- every number subfield K ⊆ K_S has Σ⁰₁-complete H10(K), with shift 0;
- the infinite union attains the full theory 𝐝^(ω) only at a positive shift.

By the compactness result of (UniformDiophantineIntegersAcrossNumberFields, Proposition 4.2), shift 0 for K_S would need a single existential formula that is sound in every finite multiquadratic subfield.

## References

B. Mazur, K. Rubin, A. Shlapentokh, arXiv 2303.02521 (Theorem 4.8, Corollary 1.10). A. Shlapentokh, First order decidability and definability of integers in infinite algebraic extensions of the rational numbers, Israel J. Math. 226 (2018), arXiv 1307.0743. C. Springer, arXiv 1910.01239. C. Martínez-Ranero, J. Utreras, C. Videla, Undecidability of ℚ^(2), Proc. AMS (2020), arXiv 1809.04670. L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2612.08971. Companion packages: AlgebraicFieldsHilbertTenthSpectrum, NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields, UniformDiophantineIntegersAcrossNumberFields, PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy.
