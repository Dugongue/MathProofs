# Proof of Theorem 1

Informal, not independently audited. Revision: the two field-arithmetic facts of Step 2, formerly quoted from memory, now carry Fried–Jarden theorem numbers taken from opened sources, and (b) also gets a direct proof in the quadratic case.

H10(F) is the set of finite systems of polynomial equations with integer coefficients solvable in F. The root data of F is RD(F) = {f ∈ ℚ[x] : f has a root in F}; it depends only on the algebraic part F ∩ ℚ̄. Trivially RD(F) ≤_m H10(F) (one equation in one unknown, after clearing denominators).

## Step 1: the involution σ_X

By Kronecker–Weber, ℚ^{ab} = ⋃_n ℚ(ζ_n) and Gal(ℚ^{ab}/ℚ) ≅ Ẑ^× = ∏_p ℤ_p^×, with u ∈ Ẑ^× acting by ζ_n ↦ ζ_n^{u mod n}. Given X, define σ = σ_X by its components

σ_2 = −1 ∈ ℤ_2^×,  σ_p = +1 if p ∈ X,  σ_p = −1 if p is odd and p ∉ X.

Then σ² = 1 and σ ≠ 1. Let A = A_X be the fixed field of σ in ℚ^{ab}.

*i ∉ A, and A(i) = ℚ^{ab}.* σ acts on ζ_4 = i through σ_2 mod 4 = −1, so σ(i) = −i. The subgroup fixing A(i) is ⟨σ⟩ ∩ Gal(ℚ^{ab}/ℚ(i)) = {1}, because σ moves i. So A(i) = ℚ^{ab}.

*RD(A) computes X.* Let p ≡ 3 (mod 4). Then √(−p) ∈ ℚ(ζ_p) (Gauss sums), and it generates the unique quadratic subfield of ℚ(ζ_p), fixed exactly by the squares in (ℤ/p)^×. The element σ acts on ℚ(ζ_p) as multiplication by σ_p mod p = ±1. Since p ≡ 3 (mod 4), −1 is not a square mod p. Hence σ fixes √(−p) iff σ_p = +1 iff p ∈ X. As √(−p) ∈ ℚ^{ab}, this gives

p ∈ X ⟺ x² + p has a root in A ⟺ x² + p ∈ RD(A).

So X ≤_m RD(A).

*RD(A) ≤_T X.* Given f ∈ ℚ[x], factor it; a root α of an irreducible factor g lies in A iff it lies in ℚ^{ab} and is fixed by σ. Whether g has a root in ℚ^{ab} is decidable (iff the splitting field of g is abelian over ℚ, i.e. Gal(g) abelian; Galois groups over ℚ are computable); if so, compute a conductor n with the roots of g in ℚ(ζ_n), express them in ℚ(ζ_n), and test whether σ mod n fixes one of them. σ mod n is computable from X (it needs σ_p for p | n, and σ_2 mod 2^k). So RD(A) ≡_T X.

*RD(ℚ^{ab}) is decidable* by the same test without the last step.

## Step 2: a PAC field over A

Two facts from field arithmetic (PAC = pseudo algebraically closed: every geometrically integral variety over K has a K-point):

(a) Every field A has a regular extension K that is PAC. Fried's construction: adjoin algebraically independent generic points of all absolutely irreducible varieties over A, iterate, and take the union. Reference: Fried–Jarden, *Field Arithmetic* (1st ed., 1986), Prop. 12.11, as quoted with this description in Geyer–Jarden, "Non PAC fields whose Henselian closures are separably closed" (Introduction), which we opened. Regularity is immediate from the construction: each step is a purely transcendental extension followed by function fields of absolutely irreducible varieties, and a union of a chain of regular extensions is regular.

(b) Every algebraic extension of a PAC field is PAC. Reference: Fried–Jarden, *Field Arithmetic* (3rd ed., 2008), Corollary 11.2.5, as quoted in Beyarslan–Chatzidakis arXiv 1602.07462 (§1) and in Hong arXiv 1801.00226 (Fact 2.24), both opened. For the quadratic extension used below, a direct argument also works: if V is absolutely irreducible over K(i), the Weil restriction R_{K(i)/K}V is absolutely irreducible over K (over K̄ it is V × V^σ), so it has a K-point, which is a K(i)-point of V.

We did not open the book itself; the theorem numbers are those given by the two cited sources.

Take K PAC and regular over A, so K ∩ ℚ̄ = A, and i ∉ K. Then K(i) is PAC by (b), and K(i) ∩ ℚ̄ = A(i) = ℚ^{ab}. Indeed ℚ̄ ∩ K(i) ⊇ A(i). Conversely, a finite extension A' of A inside K(i) is linearly disjoint from K over A (K/A is regular), so [A' : A] = [A'K : K] ≤ [K(i) : K] = 2; hence ℚ̄ ∩ K(i) has degree ≤ 2 over A and equals A(i).

## Step 3: the two degrees

*H10(K(i)) is decidable.* By LargeFieldsAndTheSecondKey (`36ace44`, Theorem 2), for a PAC field F of characteristic 0 the positive-existential theory (here without parameters) is Turing-equivalent to RD(F). For completeness, the direction needed: a system S with integer coefficients defines an affine ℚ-variety V. Decompose V_{ℚ̄} into irreducible components; each is defined over a number field, computable. If some component W is defined over F (equivalently, its field of definition embeds in F ∩ ℚ̄, a question about RD(F)), then W_F is geometrically integral and has an F-point because F is PAC. Let V' be the union of all intersections W ∩ W' of distinct geometric components of V. It is Galois-stable, hence defined over ℚ (and computable), and dim V' < dim V. If P ∈ V(F) lies on no component defined over F, then P lies on some component W, and on σW ≠ W for some σ ∈ Gal(ℚ̄/F ∩ ℚ̄) (the set of components through the F-rational point P is Galois-stable), so P ∈ V'. Hence V(F) ≠ ∅ iff some component of V is defined over F, or V'(F) ≠ ∅. Recurse on V'. The recursion terminates by dimension and uses only membership questions in RD(F). Hence H10(F) ≤_T RD(F). With F = K(i), RD(K(i)) = RD(ℚ^{ab}) is decidable, so H10(K(i)) is decidable.

*H10(K) ≡_T X.* Lower bound: X ≤_m RD(A) = RD(K) ≤_m H10(K). Upper bound: K is PAC, so H10(K) ≤_T RD(K) = RD(A) ≤_T X by the argument just given. ∎

## Corollaries

*Corollary 2.* If K were positive-existentially definable in K(i) without parameters, CompletionCollapseAndWeilRestriction (`e2c1ce7`, Theorem B) would give H10(K) ≤_m H10(K(i)), decidable, contradicting H10(K) ≡_T X for non-computable X. (With parameters the argument needs H10(K(i); parameters), which for transcendental parameters can encode more root data, so we claim only the parameter-free statement.)

*Corollary 3* is the remark that the hypothesis of Corollary 2 must be verified field by field: Theorem 1 shows a general invariance principle is false.

*Corollary 4.* O_L is free over ℤ, so H10(O_L) ≤_m H10(ℤ); ℤ is positive-existentially definable in O_L (Koymans–Pagano), so H10(ℤ) ≤_m H10(O_L).

## Remarks

1. The algebraic part had to be of infinite index in ℚ̄: if [ℚ̄ : A] = 2 then A is real closed (Artin–Schreier), and both A and A(i) are decidable. ℚ^{ab} is the natural replacement, with Ẑ^× supplying continuum many involutions.
2. The same construction gives PAC pairs K ⊂ L of any finite degree with H10(L) decidable and H10(K) of arbitrary degree: replace i by a primitive element of a cyclic subextension and σ by an element of the corresponding order whose fixed field encodes X.
3. Novelty: the ingredients are standard in field arithmetic and the example is presumably known in some form to model theorists; we found no statement of it as an answer to the strictness question for Hilbert's tenth problem under Weil restriction.
