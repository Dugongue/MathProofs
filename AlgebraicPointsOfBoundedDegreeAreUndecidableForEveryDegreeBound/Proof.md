# Algebraic points of bounded degree are undecidable for every degree bound

Status: written proof, not independently audited.

## 0. Conventions

A polynomial instance is G ∈ ℤ[x₁, …, x_n], with n arbitrary. For a class 𝒞 of number fields, closed under isomorphism,

  H10(𝒞) = { G : G has a zero in K^n for some K ∈ 𝒞 }.

For an algebraic point x ∈ ℚ̄^n, its degree is deg x = [ℚ(x) : ℚ]. Put

  Pts_{≤d} = { G : G has an algebraic zero of degree ≤ d },  Pts_{=d} = { G : G has an algebraic zero of degree exactly d }.

Pts_{≤d} = H10(𝒞_{≤d}), where 𝒞_{≤d} is the class of number fields of degree ≤ d, because a zero x ∈ K^n has ℚ(x) ⊆ K. HTP_N(𝒞) is the restriction to N unknowns.

**Input (★).** For every number field L, ℤ is Diophantine in L (Alpöge et al., Dec 2026, confirmed, with Bhargava–Burungale 2612.08971), and the definition can be taken with integer coefficients and no parameters (repository packages HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField and PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy). Hence H10(L), for integer-coefficient instances, is many-one Σ⁰₁-complete.

## 1. A combiner for fields of bounded degree

**Lemma 1.1.** Fix d ≥ 1 and put Φ_d(X, Y) = X^{d+1} − 2Y^{d+1}. For every field K of characteristic 0 with [K : ℚ] ≤ d, and all a, b ∈ K,

  Φ_d(a, b) = 0 ⇔ a = b = 0.

Given F₁, …, F_m ∈ ℤ[x], put S₁ = F₁ and S_{j+1} = Φ_d(S_j, F_{j+1}). Then S_m ∈ ℤ[x] and, in every such K, {S_m = 0} = {F₁ = ⋯ = F_m = 0}.

*Proof.* z^{d+1} − 2 is irreducible over ℚ (Eisenstein at 2). If b ≠ 0 and Φ_d(a, b) = 0, then (a/b)^{d+1} = 2, so K contains an element of degree d + 1 over ℚ, which is impossible since [K : ℚ] ≤ d. So b = 0, and then a^{d+1} = 0. The second claim follows by induction on m. ∎

## 2. Degree forcing

**Theorem 2.1.** Let 𝒞 be a nonempty class of number fields of bounded degree, let d be the largest degree of a member, and let L ∈ 𝒞 have degree d. Let θ be a primitive element of L with minimal polynomial f, scaled to lie in ℤ[t]. Then

  G(x₁, …, x_n) ↦ R_G(x, t) = Φ_d(G(x), f(t))

is a many-one reduction H10(L) ≤_m H10(𝒞) that adds one unknown. The same map reduces H10(L) to Pts_{=d}.

*Proof.* If G(x) = 0 with x ∈ L^n, then (x, θ) is a zero of R_G in L ∈ 𝒞, and deg(x, θ) = [ℚ(x, θ) : ℚ] = [L : ℚ] = d.

Conversely, let (x, t) ∈ K^{n+1} be a zero of R_G with K ∈ 𝒞. Since [K : ℚ] ≤ d, Lemma 1.1 gives G(x) = 0 and f(t) = 0. Then ℚ(t) ≅ L has degree d and lies in K, whose degree is at most d. So K = ℚ(t) ≅ L, and x gives a zero of G in L^n.

For Pts_{=d}: a zero (x, t) of degree exactly d lies in K = ℚ(x, t) of degree d, so the same argument applies. ∎

**Corollary 2.2.** For every d ≥ 1:

1. Pts_{≤d} and Pts_{=d} are many-one Σ⁰₁-complete. In particular, it is undecidable whether an integer polynomial has a quadratic point, or a cubic point.
2. The same holds for zeros in totally real fields of degree ≤ d, in CM fields of degree ≤ 2d, in fields of degree ≤ d with a prescribed signature, and in fields of degree ≤ d whose Galois closure has a prescribed group, whenever the class contains a field of the largest degree allowed.
3. More generally, for every nonempty class 𝒞 of bounded degree, H10(𝒞) is Σ⁰₁-hard. It is Σ⁰₁-complete whenever 𝒞 is computably enumerable as a set of minimal polynomials.

*Proof.* Hardness is Theorem 2.1 with (★) for L. For membership, Pts_{≤d} and Pts_{=d} are c.e.: enumerate irreducible f ∈ ℤ[t] of degree ≤ d and points of (ℚ[t]/f)^n, and test G = 0 exactly. The same applies to any c.e. 𝒞.

For item 2 the class needs a member of the top degree. A totally real field of degree exactly d exists: choose a prime q ≡ 1 (mod 2d), by Dirichlet. The subfield of ℚ(ζ_q) of degree d is the fixed field of the subgroup of order (q − 1)/d of the cyclic group (ℤ/q)^×. That order is even, so the subgroup contains −1, that is, complex conjugation, and the field is totally real. For CM fields of degree 2d, take a totally real L₀ of degree d and adjoin √−1. Signatures and Galois groups are handled the same way, given one field of the top degree with the required property. ∎

**Remark 2.3.** The degree bound is essential. Every nonconstant G ∈ ℤ[x] has a zero in ℚ̄, so with no degree bound the question is trivial. The companion package HilbertTenthOverFamiliesOfNumberFieldsHasTheEnumerationDegreeOfTheSubfieldClosure shows that "a zero in some totally real field" (no degree bound) is decidable, whereas by Corollary 2.2 "a zero in some totally real field of degree ≤ d" is Σ⁰₁-complete for every d.

## 3. Unknown counts

**Corollary 3.1.** If HTP_N(L) is undecidable for some L of degree d, then HTP_{N+1}(𝒞) is undecidable for every bounded class 𝒞 whose largest degree is d and which contains L. In particular HTP_{N+1} of Pts_{≤d} and of Pts_{=d} is undecidable.

For d = 1, Pts_{≤1} is H10(ℚ), and the unconditional count in our convention is 27 (Z.-W. Sun, arXiv 2610.20691). For d ≥ 2 no explicit unconditional count is available, because none is known for any number field L ≠ ℚ. Every quadratic count in the repository (54, 101, 114, and 102/115 for subrings) rests on retained external premises listed in ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain: carrier or rank-stability inputs of the ℤℚ Diophantine Project. None of them uses the 3k + 8 selector behind the conditional ℚ-count 22, but none is unconditional in our convention either. Under those premises, Corollary 3.1 gives 1 + (that count) for quadratic points.

## 4. Independence uniform over all fields of degree ≤ d

Statements about Pts_{≤d} are formalised in arithmetic in the standard way. "G ∉ Pts_{≤d}" is Π⁰₁.

**Theorem 4.1.** Let T be a consistent c.e. theory containing Robinson's Q, and let d ≥ 1. There is G ∈ ℤ[x] with no algebraic zero of degree ≤ d such that T does not prove "G has no algebraic zero of degree ≤ d". The same holds with "exactly d".

*Proof.* Every Π⁰₁ sentence provable in T is true: otherwise its negation is a true Σ⁰₁ sentence, provable in Q ⊆ T, and T is inconsistent. So the set P_T = {G : T ⊢ G ∉ Pts_{≤d}} is c.e. and contained in the complement of Pts_{≤d}. If it were equal to the complement, then the complement would be c.e., and Pts_{≤d} would be decidable, contradicting Corollary 2.2. ∎

**Remark 4.2 (what is not uniform).** Theorem 4.1 gives one G that is unrefutable for the union of all fields of degree ≤ d. It does not say that T fails to prove "G has no zero in K" for each such K separately. For K ≇ L, the factor f(t) of the reduction has no root in K, and T proves that. A G that is T-independent over every field of degree ≤ d simultaneously would need a reduction from H10(ℤ) that is uniform in K of degree ≤ d. That is the bounded-shape uniformity question of UniformDiophantineIntegersAcrossNumberFields, which is open.

**Remark 4.3 (unbounded degree).** For no nonconstant G is "G has no zero in any number field" true. For totally real fields of unbounded degree, the question is decidable (companion package). So T-independence uniform over a degree-unbounded class of these two kinds is impossible, for any T that proves the correctness of the decision procedure (for example ZFC).

## References

- L. Alpöge et al., announced statements (Dec 2026, confirmed); M. Bhargava, A. Burungale, arXiv 2611.16130 and 2612.08971.
- Z.-W. Sun, arXiv 2610.20691 (27 unknowns over ℚ).
- G. Eisenstein (irreducibility criterion); P. G. L. Dirichlet (primes in progressions).
- M. Davis (diagonal independence, 1973 form).
- Repository: HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField; PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy; UniformDiophantineIntegersAcrossNumberFields; OneEquationIndependentOverEverySubringOfANumberField; ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain; HilbertTenthOverFamiliesOfNumberFieldsHasTheEnumerationDegreeOfTheSubfieldClosure.
