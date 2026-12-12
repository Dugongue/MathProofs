# Hilbert's tenth problem over families of number fields has the enumeration degree of the subfield closure

Status: written proof, not independently audited. Theorems 1, 2 and 4 are proved here. Theorem 3 rests on classical decidability theorems, which are cited.

## 0. Setting

Number fields are coded by minimal polynomials f ∈ ℤ[t] of primitive elements (irreducible, scaled to integer coefficients). Two codes are equivalent if they define isomorphic fields, which is decidable. A **class** 𝒞 is a set of number fields closed under isomorphism, identified with its set of codes. Put

  H10(𝒞) = { G ∈ ℤ[x₁, …, x_n] : G has a zero in K^n for some K ∈ 𝒞 },

  𝒞↓ = { number fields F : F embeds into some K ∈ 𝒞 }  (the subfield closure).

A member L ∈ 𝒞 is **maximal** if every K ∈ 𝒞 into which L embeds is isomorphic to L. Every member of largest degree in a class of bounded degree is maximal.

≤_e is enumeration reducibility: A ≤_e B if some c.e. set W of pairs (a, D), D a finite set, satisfies a ∈ A ⇔ ∃ D ⊆ B with (a, D) ∈ W. The input (★) is as in the companion package AlgebraicPointsOfBoundedDegreeAreUndecidableForEveryDegreeBound: H10(L) is Σ⁰₁-complete for every number field L.

## 1. The enumeration degree

**Theorem 1.** For every class 𝒞 of number fields, H10(𝒞) ≡_e 𝒞↓. More precisely, 𝒞↓ ≤_m H10(𝒞) by f ↦ f, read as a one-variable instance, and H10(𝒞) ≤_e 𝒞↓.

*Proof.* (≥) A code f of F has a zero in K iff F embeds into K. So f ∈ H10(𝒞) iff F ∈ 𝒞↓.

(≤) If G has a zero x ∈ K^n with K ∈ 𝒞, then F = ℚ(x) ∈ 𝒞↓ and G has a zero in F. Conversely, a zero in some F ∈ 𝒞↓ is a zero in the member of 𝒞 into which F embeds. So G ∈ H10(𝒞) iff there are a code f ∈ 𝒞↓ and a point x ∈ (ℚ[t]/f)^n with G(x) = 0. The set of pairs (G, {f}) satisfying the second condition is c.e., since exact arithmetic in ℚ[t]/f is computable. ∎

**Corollary 1.1 (every enumeration degree).** For every S ⊆ ℕ, let 𝒞_S consist of ℚ and the fields ℚ(√q_m) with m ∈ S, where q_m is the m-th prime. Then H10(𝒞_S) ≡_e S. So every enumeration degree is the degree of H10 over some class of fields of degree ≤ 2.

*Proof.* 𝒞_S↓ = 𝒞_S, since the subfields of a quadratic field are ℚ and the field itself. m ∈ S iff the code t² − q_m lies in 𝒞_S↓. Conversely, a code f lies in 𝒞_S↓ iff deg f = 1, or deg f = 2 and ℚ[t]/f ≅ ℚ(√q_m) for some m ∈ S. The m is computable from f: it is the squarefree part of the discriminant, if that is a prime. So 𝒞_S↓ ≡_e S, and Theorem 1 applies. ∎

For example, S = ℕ ∖ K (the complement of the halting set) gives a class of quadratic fields whose H10 is Σ⁰₂, of enumeration degree 0′_e, and not c.e.

## 2. Maximal members force completeness

**Lemma 2.0 (combiner).** Let E = ℚ(η) be a number field of degree e ≥ 2, g ∈ ℤ[z] the minimal polynomial of η scaled to integer coefficients, and Φ_E(X, Y) = Y^e g(X/Y) its homogenisation. If K is a field into which E does not embed, then Φ_E(a, b) = 0 with a, b ∈ K forces a = b = 0.

*Proof.* If b ≠ 0, then g(a/b) = 0, so a/b generates a copy of E inside K. Hence b = 0, and then Φ_E(a, 0) = c·a^e with c the leading coefficient of g, so a = 0. ∎

**Theorem 2.** Let L be a maximal member of 𝒞, with code f and primitive element θ.

1. For finite systems of equations, H10^sys(L) ≤_m H10^sys(𝒞) by adding the unknown t and the equation f(t) = 0.
2. If moreover some number field E of degree ≥ 2 embeds into no member of 𝒞, then G ↦ Φ_E(G(x), f(t)) is a many-one reduction H10(L) ≤_m H10(𝒞) for single equations, with one extra unknown. So H10(𝒞) is Σ⁰₁-hard.
3. Every nonempty class of bounded degree satisfies the hypotheses of item 2: take L of largest degree d and E = ℚ(2^{1/(d+1)}).

*Proof.* (1) If G(x) = 0 in L, then (x, θ) is a zero of the system in L ∈ 𝒞. Conversely, a zero (x, t) in K ∈ 𝒞 has f(t) = 0, so L embeds into K. By maximality K ≅ L, and x gives a zero of G in L.

(2) In every K ∈ 𝒞, Lemma 2.0 makes Φ_E(G(x), f(t)) = 0 equivalent to the system G(x) = 0, f(t) = 0. Apply (1). Σ⁰₁-hardness follows from (★) for L.

(3) A member of largest degree is maximal, since a proper embedding would raise the degree. E has degree d + 1 (Eisenstein), so it embeds into no member. ∎

**Corollary 2.1.** For a class 𝒞 of bounded degree:

1. H10(𝒞) is never decidable, and it is m-hard for both the halting set and 𝒞↓.
2. H10(𝒞) is Σ⁰₁-complete iff 𝒞↓ is c.e.
3. H10(𝒞) ≤_T (𝒞↓)′, and its enumeration degree is that of 𝒞↓ (Theorem 1).

*Proof.* (1) is Theorem 2 and Theorem 1. (2): if 𝒞↓ is c.e., Theorem 1 makes H10(𝒞) c.e.; conversely 𝒞↓ ≤_m H10(𝒞). (3) follows from H10(𝒞) ≤_e 𝒞↓. ∎

**Example 2.2 (unbounded degree, still complete).** Let 𝒞 consist of ℚ(√2) and all number fields of odd degree. Then ℚ(√2) is maximal, because no odd-degree field contains √2. The quadratic field ℚ(√3) embeds into no member: not into odd-degree fields, and not into ℚ(√2). So H10(𝒞) is Σ⁰₁-complete, although 𝒞 has unbounded degree.

## 3. Classes without maximal members can be decidable

**Theorem 3.** H10(𝒞) is decidable in each of the following cases.

1. 𝒞 is nonempty and closed under finite extensions (for example all number fields, all fields containing a fixed field, all fields of even degree). Then H10(𝒞) = {G : G is nonconstant, or G = 0}.
2. 𝒞 is the class of number fields with a real place. Then H10(𝒞) = H10(ℝ).
3. 𝒞 is the class of number fields with a place of degree one over a fixed prime p, that is, fields that embed into ℚ_p. Then H10(𝒞) = H10(ℚ_p).
4. 𝒞 is the class of totally real number fields. Then H10(𝒞) = H10(ℚ^tr), where ℚ^tr is the field of all totally real algebraic numbers.

*Proof.* (1) A nonconstant G has a zero x ∈ ℚ̄^n. If K ∈ 𝒞, the compositum K(x) is a finite extension of K, so it lies in 𝒞. A constant G has a zero iff G = 0.

(2) A zero in a field with a real embedding gives a real zero. Conversely, ℚ̄ ∩ ℝ is real closed, hence an elementary substructure of ℝ (Tarski). So a real zero gives a zero x in ℚ̄ ∩ ℝ, and ℚ(x) has a real place. H10(ℝ) is decidable by Tarski's quantifier elimination.

(3) The same argument, with ℚ̄ ∩ ℚ_p. This field is henselian with residue field 𝔽_p and value group ℤ, so it is p-adically closed, and p-adically closed fields are model complete (Macintyre). Decidability of H10(ℚ_p) is Ax–Kochen–Ershov (or Macintyre).

(4) The compositum of finitely many totally real fields is totally real, so a zero in some totally real field is the same as a zero in ℚ^tr. Fried, Haran and Völklein proved that the elementary theory of ℚ^tr is decidable (cited, not reproved here). ∎

**Remark 3.1.** In each case of Theorem 3, 𝒞 has no maximal member, and in each of cases 2–4 the bounded-degree restriction of 𝒞 is Σ⁰₁-complete (Theorem 2, using a member of top degree: a real field, a field embedding into ℚ_p, or a totally real field of degree d). So within these natural classes the degree bound alone separates complete from decidable.

## 4. A directed class reduces to one field

**Proposition 4.** If 𝒞 is directed (any two members embed into a common member), then H10(𝒞) = H10(Ω) for any algebraic field Ω that is a directed union of a cofinal chain in 𝒞. Hence the open cases of Hilbert's tenth problem for infinite algebraic fields (ℚ^ab, ℚ^{(d)}, multiquadratic fields, and the fields of the totally real towers in the repository) are exactly the open cases of H10 over directed classes of number fields.

*Proof.* A zero lies in a finitely generated subfield, hence in one member, hence in Ω; conversely a zero in Ω lies in a member of the chain. ∎

## References

- L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava, A. Burungale, arXiv 2612.08971; for (★).
- A. Tarski (real closed fields); A. Macintyre, On definable subsets of p-adic fields (1976); J. Ax, S. Kochen, Yu. Ershov.
- M. Fried, D. Haran, H. Völklein, Real Hilbertianity and the field of totally real numbers, Contemp. Math. 174 (1994).
- H. Rogers (enumeration reducibility).
- Repository: AlgebraicPointsOfBoundedDegreeAreUndecidableForEveryDegreeBound; DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing; RootAndHilbertTenthDegreePairsOfFields; AlgebraicFieldsHilbertTenthSpectrum.
