# Hilbert's tenth problem over fields: inheritance laws and residue cores

Status: written proof, not independently audited.

## 0. Conventions

For a field K, **H10(K)** is the set of finite systems of polynomial equations with integer coefficients that have a solution in K. Since a ≠ 0 is equivalent to ∃w (aw = 1), H10(K) is many-one equivalent to the existential theory Th∃(K) of K in the language of rings without parameters. For a tuple a of elements of K, Th∃(K, a) is the existential theory with constants for a. All reductions are many-one (≤_m) unless written ≤_T. "Σ1-complete" means many-one complete for computably enumerable sets.

When we write "assuming BB" we use: **Bhargava–Burungale (arXiv 2611.16130): ℤ is a Diophantine subset of ℚ.** With the Davis–Putnam–Robinson–Matiyasevich theorem this makes H10(ℚ) Σ1-complete, and every field K with H10(K) computably enumerable then satisfies H10(K) ≤_m H10(ℚ).

A valuation is allowed to be trivial unless "nontrivial" is said. Kv denotes the residue field of (K, v).

---

## 1. Algebraic parameters can be removed

**Proposition 1.** Let K be any field and a = (a_1, …, a_n) ∈ K^n with every a_i algebraic over the prime field k_0. Then Th∃(K, a) ≤_m Th∃(K).

*Lemma 1.1 (antichain lemma).* Let θ ∈ K be algebraic over k_0 with minimal polynomial h, and let R ⊂ K be the set of roots of h in K. For r ∈ R let tp(r) be the set of existential formulas φ(x) without parameters with K ⊨ φ(r). If tp(θ) ⊆ tp(θ') for θ, θ' ∈ R, then tp(θ) = tp(θ').

*Proof.* By compactness there are an elementary extension K* ⪰ K and a field embedding f: K → K* with f(θ) = θ'. (Take the elementary diagram of K together with the quantifier-free diagram of K on new constants d_b (b ∈ K) and the axiom d_θ = θ'. A finite part mentions finitely many d_b; it is satisfied in K because each quantifier-free fact χ(θ, b_1, …, b_m) of K yields ∃y χ(θ, y) ∈ tp(θ) ⊆ tp(θ').) Since K ⪯ K*, h has the same number of roots in K* as in K, so its roots in K* are exactly R. The injective map f sends R into R, so it restricts to a permutation π of R. For every r ∈ R, tp(r) ⊆ tp^{K*}(f(r)) = tp(π(r)), the equality because K ⪯ K*. Following the cycle of π through θ gives tp(θ) ⊆ tp(πθ) ⊆ … ⊆ tp(π^mθ) = tp(θ), so all these types are equal, and θ' = πθ lies on that cycle. ∎

*Proof of Proposition 1.* The field k_0(a) is finite over k_0 and separable (k_0 is perfect), so k_0(a) = k_0(θ) for some θ and a_i = g_i(θ) with g_i ∈ k_0[x]. Let h be the minimal polynomial of θ (cleared to integer coefficients) and θ_1, …, θ_s the roots of h in K whose type differs from tp(θ). By Lemma 1.1, tp(θ) ⊄ tp(θ_j), so there is an existential ψ_j ∈ tp(θ) ∖ tp(θ_j). Put ψ = ψ_1 ∧ … ∧ ψ_s. For an existential sentence φ(a) with constants a,

  K ⊨ φ(g(θ))  ⟺  K ⊨ ∃x (h(x) = 0 ∧ ψ(x) ∧ φ(g(x))).

Left to right is clear. Conversely a witness x is a root of h satisfying ψ, hence not any θ_j, hence tp(x) = tp(θ), so φ(g(x)) ∈ tp(θ). Denominators in the g_i are cleared with ∃ over inverses. ∎

The reduction is not uniform in K: ψ depends on K.

---

## 2. Finite extensions

**Proposition 2 (going down).** (a) For every field K and n ≥ 1, the set H10_{≤n}(K) of systems solvable in some field extension of K of degree ≤ n satisfies H10_{≤n}(K) ≤_m H10(K), uniformly in n and K.
(b) If L = K(α) with α algebraic over the prime field, then H10(L) ≤_m H10(K).

*Proof.* (a) For d ≤ n, a commutative associative unital K-algebra of dimension d is given by structure constants c ∈ K^{d³} satisfying polynomial identities with integer coefficients. Writing each unknown of a system X in coordinates gives a system over ℤ in (c, coordinates) whose K-solutions are exactly the pairs (algebra A_c, point of X over A_c). If X has a point over A_c then it has one over A_c/𝔪 for a maximal ideal 𝔪, a field extension of degree ≤ d. Conversely every extension of degree d is some A_c. Take the disjunction over d ≤ n.
(b) Let g be the minimal polynomial of α over K. Its coefficients are algebraic over the prime field. Weil restriction along K[x]/(g) = L reduces X(L) ≠ ∅ to an existential sentence over K with those coefficients as constants, and Proposition 1 removes them. ∎

**Corollary 2.1.** If L/K is as in (b) and H10(L) is Σ1-hard, so is H10(K). In particular the class of number fields with Σ1-complete H10 is closed under passing to subfields.

**Proposition 3 (going up fails).** There are fields K ⊂ L with [L : K] = 2 and H10(K) ≰_T H10(L). Moreover K is not existentially definable in L with any finite set of parameters.

*Proof.* Let S be a set of primes with S ≰_T ∅′, put ε_p = 1 for p ∈ S and ε_p = −1 otherwise, and let K = ℚ(√(ε_p p) : p prime), L = K(i). Since √p = −i·√(−p), L = ℚ(i, √p : p prime), a field with a computable presentation, so H10(L) and Th∃(L, c) for any finite c are computably enumerable. By Kummer theory the rational numbers that are squares in K are exactly the products of a square with the ε_p p over finite sets of primes; hence p is a square in K iff ε_p = 1, i.e. S ≤_m H10(K). Also −1 is not of that form, so i ∉ K and [L : K] = 2. If H10(K) ≤_T H10(L) ≤_T ∅′ then S ≤_T ∅′, a contradiction. If K were existentially definable in (L, c) then Th∃(K) ≤_m Th∃(L, c) ≤_m ∅′, the same contradiction. ∎

Going up does hold whenever K has an existential interpretation in L (with parameters that can be removed by Proposition 1); this is standard.

---

## 3. Specialization

**Proposition 4.** Let k be a field and V an integral k-variety with V(k) Zariski dense. Then H10(k(V)) = H10(k) (equality of sets). The same holds for existential theories with parameters from k.

*Proof.* k ⊆ k(V) gives ⊆. If a system X has a solution (f_1, …, f_m) in k(V), the f_i are regular on a dense open U ⊆ V, and U(k) ≠ ∅ by density. Evaluation at P ∈ U(k) is a ring homomorphism O(U) → k, so (f_i(P)) is a solution in k. ∎

**Corollary 4.1.** (i) If k is infinite, H10(k(t_1, …, t_n)) = H10(k). (ii) If k is large (every smooth curve with a k-point has infinitely many) and V has a smooth k-point, H10(k(V)) = H10(k), since then V(k) is Zariski dense (Pop). (iii) H10(ℚ(t_1, …, t_n)) = H10(ℚ), which is Σ1-complete assuming BB. (iv) H10(ℂ(t_1, t_2)) = H10(ℂ) and H10(ℝ(t)) = H10(ℝ) are decidable, in contrast with the undecidability of the corresponding theories with the t_i named (Kim–Roush; Denef). (v) H10(𝔽_q(t_1, …, t_n)) = H10(𝔽_q(t)) for all n ≥ 1, because 𝔽_q(t_1, …, t_{n−1}) is infinite.

For finite k the proposition fails: (x^q − x)y = 1 is solvable in 𝔽_q(t) but not in 𝔽_q.

---

## 4. Residue cores

Following Anscombe and Fehm (Proc. London Math. Soc. 115 (2017), arXiv 1602.01233), a field F **has embedded residue** if there are fields F_1, F_2 elementarily equivalent to F and a nontrivial valuation w on F_1 such that F_1w embeds into F_2.

**Fact 4.0 (Anscombe–Fehm 2017, Theorem 3.11 and Remark 3.13).** If F has no embedded residue, there is an existential formula θ_F(x) in the language of rings without parameters such that θ_F(K) = O_v for every henselian valued field (K, v) whose residue field is elementarily equivalent to F, *including trivially valued fields* K ≡ F, where O_v = K. Examples of fields without embedded residue (their Proposition 6.1): finite fields; PAC fields without a separably closed subfield; PRC and PpC fields of characteristic 0 without real closed, resp. p-adically closed, subfields; ℚ.

**Theorem 5 (residue-core reduction).** Let F be a field without embedded residue. There is a computable map X ↦ σ_X from systems over ℤ to existential sentences such that, for every field L that contains a subfield isomorphic to F and carries a valuation w (possibly trivial) with Lw ≡ F,

  X has a solution in F  ⟺  L ⊨ σ_X.

In particular H10(F) ≤_m H10(L), by one reduction that does not depend on L.

*Proof.* Put σ_X := ∃x (θ_F(x_1) ∧ … ∧ θ_F(x_m) ∧ X(x)). If a ∈ F^m solves X, then θ_F(a_i) holds in the trivially valued F (Fact 4.0) with witnesses in F, and the image of everything under F ↪ L witnesses σ_X in L. Conversely let L ⊨ σ_X and let (L^h, w^h) be a henselization; its residue field is Lw ≡ F and it is henselian, so θ_F(L^h) = O_{w^h}. Existential sentences go up, so L^h ⊨ σ_X with all x_i ∈ O_{w^h}. Reducing modulo the maximal ideal is a ring homomorphism, so X has a solution in Lw, and therefore in F because Lw ≡ F. ∎

**Proposition 6.** Every number field F with at least one real place has no embedded residue.

(For F = ℚ this is Anscombe–Fehm 2017, Proposition 6.1(6); the argument below extends theirs.)

*Proof.* Let σ_1, …, σ_r (r ≥ 1) be the real places. Write F = ℚ(θ); the complete type of θ in F is isolated by h(x) = 0 together with one formula, because h has finitely many roots in F, so any F_1 ≡ F contains θ_1 with (F_1, θ_1) ≡ (F, θ). We use parameters from ℚ(θ) freely and transfer them this way.

(1) *The orderings of F_1.* Let T be the set of sums of four squares; in F, T is the set of totally positive elements and 0 (Hilbert–Landau, Siegel). For each sign vector ε ∈ {±1}^r fix c_ε ∈ F with sign ε_i at σ_i (weak approximation). In F every nonzero x lies in exactly one set c_ε(T∖{0}), and c_ε c_ε′ ∈ c_{εε′} T. These are first-order statements with parameters, so they hold in F_1. If P is the positive cone of an ordering of F_1 then T ⊆ P, so P is determined by the signs s(ε) of the c_ε, and s is a character of {±1}^r, i.e. s(ε) = ∏_{i∈I} ε_i for some I ⊆ {1, …, r}. Since −1 ∈ c_{(−1,…,−1)}T and −1 ∉ P, |I| is odd. The corresponding set P_I is defined by one formula with parameters. For |I| ≥ 3, P_I(F) is not an ordering of F (the only orderings of F are σ_1, …, σ_r), and since P_I is multiplicatively closed with P_I ∪ −P_I = F and P_I ∩ −P_I = {0}, additive closure must fail: F ⊨ ∃x, y (x, y ∈ P_I ∧ x + y ∉ P_I). This transfers to F_1. Hence the orderings of F_1 are exactly the definable P_{{i}}, which we call σ_i again.

(2) Suppose F_1, F_2 ≡ F, w is a nontrivial valuation on F_1 and F_1w embeds into F_2. Since F_2 is formally real, so is F_1w, and by the Baer–Krull theorem some ordering of F_1 is compatible with w, i.e. O_w (hence also its maximal ideal 𝔪_w) is convex for some σ_i.

(3) Choose a prime p with √p ∉ F. For each i, F ⊨ ∀δ (δ >_i 0 → ∃a: 0 ≤_i p − a² ≤_i δ), because σ_i(F) is dense in ℝ. This transfers to F_1. Take δ ∈ 𝔪_w with δ >_i 0. Then p − a² ∈ 𝔪_w by convexity, so a ∈ O_w and the residue of a is a square root of p in F_1w ⊆ F_2. But "p is a square" is false in F, hence in F_2. Contradiction. ∎

For totally imaginary number fields, the absence of embedded residue is stated as a result of the manuscript S. Anscombe and A. Fehm, *Residue fields of valuations on nonstandard number fields* (2016), cited in their 2017 paper. We did not see that proof; statements below that need it are marked **conditional**.

**Corollary 7 (henselian equality).** Let (K, v) be a nontrivially valued henselian field of equal characteristic whose residue field F has no embedded residue and embeds in K (automatic in residue characteristic 0, where a coefficient field exists). Then H10(K) ≡_T H10(F).

*Proof.* H10(F) ≤_m H10(K) is Theorem 5. For the converse, Anscombe–Fehm (Algebra & Number Theory 10 (2016), Theorem 6.5 and Corollary 7.4) show that the theory of nontrivially valued equicharacteristic henselian fields whose residue field satisfies Th∃(F) ∪ Th∀(F) decides every existential sentence. Its theorems are computably enumerable relative to Th∃(F), so Th∃(K) ≤_T Th∃(F). ∎

**Corollary 8 (assuming BB).** H10(K) is Σ1-complete for K = ℚ((t)), the henselization ℚ(t)^h (the relative algebraic closure of ℚ(t) in ℚ((t))), the iterated Laurent series fields ℚ((t_1))…((t_n)), the Hahn fields ℚ((t^Γ)), and the Puiseux series field over ℚ; H10(L) is Σ1-hard for every field L with ℚ ⊆ L ⊆ any of these (and Σ1-complete when L has a computable presentation).

*Proof.* Each carries a valuation with residue field ℚ; restricted to an intermediate L ⊇ ℚ, the residue field is still ℚ. Apply Theorem 5 with F = ℚ. For ℚ((t)), Th∃(ℚ((t))) = Th∃(ℚ(t)^h) because ℚ(t)^h ⪯ ℚ((t)) (Ax–Kochen–Ershov), and ℚ(t)^h has a computable presentation, so the set is c.e. The other fields have the same existential theory as ℚ((t)) by Anscombe–Fehm 2016, Corollary 7.2. ∎

**Remark 8.1 (hardness without a Diophantine ℤ).** ℚ((t)) is perfect and large, so by Fehm (J. Algebra 2010) it has no existentially definable infinite proper subfield; in particular neither ℚ nor ℤ is Diophantine in ℚ((t)). Assuming BB, H10(ℚ((t))) is nevertheless Σ1-complete. Undecidability comes from the existentially definable valuation ring and its residue field, not from a definable copy of ℤ. Note also that H10(ℚ((t))) ≠ H10(ℚ) as sets: if C is a smooth affine curve over ℚ with C(ℚ) finite and nonempty, removing those points leaves a variety with no rational point but with ℚ((t))-points (Hensel's lemma near a removed point).

**Proposition 8.2 (projective route; independent of Fact 4.0, Turing reductions only).** Let F be a number field and L ⊇ F a field with a valuation w whose residue field is F (that is, F → Lw is an isomorphism). Then H10(F) ≤_T H10(L).

*Proof.* The valuation w is trivial on F, since its residue characteristic is 0 and F is algebraic over ℚ. Let W be a projective F-variety. By the valuative criterion W(L) = W(O_w), and reduction modulo the maximal ideal maps W(O_w) to W(Lw) = W(F); conversely W(F) ⊆ W(L). So W has an L-point iff it has an F-point. "W has an L-point" is an existential sentence over L with a constant for a primitive element of F (a finite disjunction over affine charts), and Proposition 1 removes the constant. Hence the problem "does a projective F-variety have an F-point" many-one reduces to H10(L). By Poonen (J. Eur. Math. Soc. 11 (2009), arXiv 0712.1782), for a number field F the problem of deciding whether an arbitrary F-variety has an F-point is Turing reducible to that problem. ∎

Consequences. (i) Corollary 8 holds at the level of Turing degree without Fact 4.0: assuming BB, every field L with ℚ ⊆ L and a valuation with residue field ℚ has undecidable H10. (ii) Theorem 9 below holds with ≤_T in place of ≤_m for every number field F′ over which V has a smooth point, totally imaginary ones included, with no appeal to the unpublished manuscript. (iii) What Fact 4.0 adds is the many-one form, a single reduction formula, and residue fields that are only elementarily equivalent to F.

---

## 5. Finitely generated fields of characteristic zero

Let K be a finitely generated field of characteristic 0, F the algebraic closure of ℚ in K (a number field), and V a geometrically integral F-variety with K = F(V).

**Theorem 9.** Let F′ ⊇ F be a number field such that V has a smooth F′-point. Then H10(F′) ≤_m H10(K) if V(F′) is Zariski dense in V or F′ has a real place. For other F′ the same conclusion holds conditionally on the absence of embedded residue for totally imaginary number fields (see §4).

*Proof.* K′ := K ⊗_F F′ = F′(V) is a field (V is geometrically integral) and K′ = K(α) with α algebraic, so H10(K′) ≤_m H10(K) by Proposition 2(b). If V(F′) is dense, H10(K′) = H10(F′) by Proposition 4. Otherwise, the local ring of V_{F′} at a smooth F′-point is regular with residue field F′, so its completion is F′[[x_1, …, x_n]] and K′ embeds over F′ into F′((x_1))…((x_n)). That field carries a valuation with residue field F′, and so does its restriction to K′ ⊇ F′. Theorem 5 with Proposition 6 gives H10(F′) ≤_m H10(K′). ∎

**Corollary 10 (assuming BB).** If K = ℚ(V) for a geometrically integral ℚ-variety V with a smooth ℚ-point, then H10(K) is Σ1-complete. This includes the function field of every curve over ℚ with a rational point on its smooth model, for instance the Fermat quartic x⁴ + y⁴ = 1, whose rational points are finite in number, so that specialization (Proposition 4) does not apply.

*Proof.* Theorem 9 with F′ = ℚ (real place), and H10(K) is c.e. because K has a computable presentation. ∎

**Corollary 11.** H10(K) is Σ1-complete as soon as one number field F′ as in Theorem 9 has Σ1-complete H10. By Corollary 2.1 it suffices that some finite extension of such an F′ has Σ1-complete H10.

**Example 12 (the first case not covered).** Let K_0 be the function field of the conic x² + y² + 1 = 0 over ℚ. Then K_0(i) ≅ ℚ(i)(t), so by Propositions 2 and 4,

  H10(ℚ(i)) ≤_m H10(K_0)  and  H10(K_0) ⊆ H10(ℚ(i)(t)) = H10(ℚ(i)).

K_0 has no place with residue field elementarily equivalent to ℚ (places trivial on ℚ have residue fields that are number fields in which −1 is a sum of two squares; other places have positive residue characteristic). So with BB alone the methods here do not decide whether H10(K_0) is undecidable; it is if H10(ℚ(i)) is.

---

## 6. Number fields

**Remark 13.** Assuming BB, for a number field F: ℤ is Diophantine in F ⟺ ℚ is Diophantine in F (⇒: ℚ = {a/b : a, b ∈ ℤ, b ≠ 0}; ⇐: compose with the BB definition). Either implies H10(F) Σ1-complete. Every H10(F) is c.e. and ≤_m H10(ℚ) (Proposition 2(b) with K = ℚ).

**Status of hardness for number fields other than ℚ** (literature, as of December 2026): Z. W. Sun (arXiv 2611.25002) claims a Diophantine definition of ℤ in ℚ(√2), ℚ(√3), ℚ(√6); its abstract cites OpenAI's announced result over ℚ, and we did not check which inputs the proof uses. Pasten–Vidaux (arXiv 2611.24748) prove that ℤ is Diophantine in every quadratic field assuming the abc conjecture over that field, and in every number field K assuming abc over K and the existence of an elliptic curve over ℚ of positive rank whose rank does not grow over K. Koymans–Pagano and Alpöge–Bhargava–Ho–Shnidman prove ℤ Diophantine in every ring of integers O_K; that does not settle the field K.

The BB argument uses, over ℚ: real intervals with a denominator bound that isolates an integer, a square-denominator criterion from the Tian–Yuan–Zhang genus-point theorem, a height bound from quaternionic abelian surfaces, and the Green–Tao theorem. None of these transfers verbatim to a number field; we did not attempt the adaptation.

---

## 7. Positive characteristic

No finitely generated field of positive characteristic is known to have undecidable H10 in the language without parameters; already 𝔽_p(t) is open (Daans, arXiv 2509.02290, Question 1.1). By Corollary 4.1(v) the question for 𝔽_q(t_1, …, t_n), n ≥ 1, is the same as for 𝔽_q(t). The residue-core method cannot help as it stands. Theorem 5 needs a field F without embedded residue that embeds into the given field L. Subfields of a finitely generated field are finite or finitely generated. Finite fields have decidable H10. A function field over 𝔽_q with a place of degree 1 has embedded residue (that place has residue field 𝔽_q, which embeds back), and we know of no finitely generated field of positive transcendence degree without embedded residue.

---

## 8. Open questions

1. Is H10(F) Σ1-complete for every number field F? By Corollary 2.1 it suffices to treat a family cofinal under inclusion, e.g. all Galois number fields.
2. Is H10 of the conic function field K_0 of Example 12 undecidable (assuming only BB)?
3. Do totally imaginary number fields have no embedded residue (a proof in print)?
4. Is H10(L) ≤_T H10(K) for every finite extension L/K, without the hypothesis that L is generated by an algebraic element?
5. Is H10(F) ≤_T H10(F((t))) for every field F of characteristic 0? It holds when F is large (then H10(F((t))) = H10(F)) and when F has no embedded residue (Corollary 7).
6. Plain H10 of 𝔽_p(t).
7. Does ℤ admit a Diophantine model (injective, with Diophantine graphs of + and ·) in ℚ((t))? By Remark 8.1 it is not a Diophantine subset.

## References

- M. Bhargava, A. Burungale, A Diophantine definition of ℤ in ℚ, arXiv 2611.16130.
- S. Anscombe, A. Fehm, The existential theory of equicharacteristic henselian valued fields, Algebra & Number Theory 10 (2016), arXiv 1501.04522.
- S. Anscombe, A. Fehm, Characterizing diophantine henselian valuation rings and valuation ideals, Proc. LMS 115 (2017), arXiv 1602.01233.
- S. Anscombe, A. Fehm, Residue fields of valuations on nonstandard number fields, manuscript (2016), as cited in the previous item.
- A. Fehm, Subfields of ample fields. Rational maps and definability, J. Algebra 323 (2010).
- F. Pop, Embedding problems over large fields, Ann. of Math. 144 (1996).
- N. Daans, Decidability of polynomial equations over function fields in positive characteristic, arXiv 2509.02290.
- H. Pasten, X. Vidaux, On Hilbert's tenth problem for number fields, arXiv 2611.24748.
- Z. W. Sun, On Hilbert's tenth problem over quadratic fields, arXiv 2611.25002.
- P. Koymans, C. Pagano; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman: undecidability over rings of integers of number fields (2024–2026).
- J. Denef, The Diophantine problem for polynomial rings and fields of rational functions, Trans. AMS 242 (1978); K. H. Kim, F. W. Roush, Diophantine unsolvability over ℂ(t_1, t_2) (1992).
