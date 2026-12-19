# Plain Hilbert's tenth problem with a fixed number of unknowns, Brauer–Manin tests for curves over function fields, and chains on cubics

**Status: Informal, for review.** Written proofs. Every external theorem is used as cited and credited. Nothing here is formalised.

This note checks and extends four recent results in arithmetic geometry:

- D. Goel, *Hilbert's tenth problem is undecidable for every function field of positive characteristic*, Hexagon 2612.04094v1. We use Theorems A and C and Corollary B.
- D. Goel, *The Brauer–Manin obstruction explains every failure of the Hasse principle for curves of genus at least two over global function fields*, Hexagon 2612.04116v1. We use Theorems A and D.
- D. Goel, *The Mumford–Tate conjecture holds at the prime 2 for mixed motives*, Hexagon 2612.04102v1. We use Corollary D and Corollary 9.1.
- N. F. Cardoso, *Secants, twists and retract rationality of cubic hypersurfaces*, Hexagon 2612.04055v1. We use Lemma 2.1.2, Theorem 1.1 and Proposition 1.6.

We cross them with D. Ganz, *Undecidable connectivity by rational curves on a fixed smooth projective variety*, Hexagon 2612.00539v1, and with the following packages in this repository: PlainHilbertTenthOverFiniteFieldFunctionFields, CurveLayerOverGlobalFunctionFields, HilbertTenthOverPerfectClosuresAndGenusZeroTowers, SubrankIsPolynomialFeasibilityInOneChart and TensorRankChartsAreExactlyTheExistentiallyDefinableSets.

**Headline.** Plain Hilbert's tenth problem over 𝔽_p(t) (integer coefficients, no constant for t) was listed as open in PlainHilbertTenthOverFiniteFieldFunctionFields. It is undecidable: Fehm (arXiv 2612.11560) for rational function fields, and Goel (Hexagon 2612.04094, Corollary B) for every infinite finitely generated field. We show that it is c.e.-complete already with a fixed number of unknowns. In characteristic p, every fragment in which both the number of unknowns and the degree are bounded is a finite problem, so the hardness has to come from growing degree or a growing number of unknowns. In characteristic 0 it does not: there the integer coefficients carry the input.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Over every global function field K, plain H10 restricted to N(K) unknowns is c.e.-complete. Only the degrees grow, and the reduction is polynomial time in the binary length. | PROVED modulo Goel, Theorem C |
| 2 | For every infinite finitely generated field K, in any characteristic, plain H10(K) is c.e.-complete. All of them are computably isomorphic. In particular H10(𝔽_p(t)) ≡ H10(𝔽_{p^k}(t)) ≡ H10(ℚ). This answers Open question 3 of PlainHilbertTenthOverFiniteFieldFunctionFields. | PROVED modulo Goel, Fehm, Demeyer, Jaswal–Ryan |
| 3 | Characteristic p: for every field K of characteristic p, each fragment with ≤ n unknowns and degree ≤ d is a finite problem. For infinite finitely generated K, the map (n, d) ↦ (finite answer table) is not computable, and neither is d ↦ table at n = N(K). The degree-2 fragment with unboundedly many unknowns is c.e.-complete. In characteristic 0 a single fixed-format fragment is already c.e.-complete. | PROVED (mod 1–2) |
| 4 | One uniform sentence family: for every c.e. A, every prime power q and every g, a computable n ↦ σ_n with a fixed number of unknowns such that, for **every** global function field K of genus ≤ g whose constant field lies in 𝔽_q, K ⊨ σ_n ⟺ n ∈ A. | PROVED modulo Goel, Theorem A, and Demeyer |
| 5 | Rational curves over 𝔽_p are undecidable. Whether an affine 𝔽_p-variety in 𝔸^N (fixed N) without 𝔽_p-points contains a geometrically integral curve of geometric genus 0 defined over 𝔽_p is c.e.-complete. Fixed-variety form: there are a fixed affine 𝔽_p-variety V_A and explicit plane curves Γ_n : y = P_n(x) such that π^{-1}(Γ_n) ⊂ V_A contains a rational curve dominating Γ_n iff n ∈ A. | PROVED (mod 1) |
| 6 | The parameter-free existential theory of L(T_i : i ∈ I) and of its perfect closure, for L algebraically closed, equals Th∃(L). It is therefore decidable, in particular for 𝔽̄_p(t) and 𝔽̄_p(t)^perf. This answers the parameter-free part of Open question 2 of HilbertTenthOverPerfectClosuresAndGenusZeroTowers. | PROVED (elementary) |
| 7 | Tensors with integer entries over 𝔽_p(t): subrank ≥ n is c.e.-complete. The same holds over every infinite finitely generated field of characteristic p. Over 𝔽_p((t)) and over 𝔽_p it is decidable. Over a global function field, 3-tensor sublevel rank charts are exactly the c.e. sets (with parameters), and exactly the c.e. endomorphism-stable sets (integer families). | PROVED modulo Goel and our subrank/chart packages |
| 8 | Brauer–Manin sets of curves of genus ≥ 2 over global function fields are decidable objects. Given finitely many places and jets, it is decidable whether X(𝔸_K)^Br meets the corresponding basic open set, and whether it is empty. This is unconditional for isotrivial curves, by an explicit "first M Frobenius iterates, then one period" test, and holds modulo the effective characteristic-p height bound for non-isotrivial curves. | PROVED modulo Goel (2612.04116) Thm A and our CurveLayer Thm 1 |
| 9 | Chains on smooth cubics (dimension ≥ 2, infinite field): an m-link chain of links of degree ≤ D merges into one link of degree ≤ D·16^{⌈log₃ m⌉} ≤ 16 D m^{log₃ 16}. If X is retract rational, one bound d(X) joins every pair of points over every extension field. For pairs in dom(r) the bound deg r holds explicitly; for the Fermat threefold it is 67 over ℚ(ω) and 268 over ℚ. Ganz's chain-length phenomena cannot occur on such cubics: chain length collapses to 1, and degree distance is polynomially controlled by chain length. | PROVED modulo Cardoso |
| 10 | 2-adic certificates for Abel–Jacobi images. If AJ_ℂ(Z) has finite order m, then AJ₂(Z) has order 2^{v₂(m)}. Non-vanishing of AJ₂(Z) is detected at a finite level 2^k. Hence "AJ_ℂ(Z) is zero or of odd order" is Π⁰₁, "v₂(ord AJ_ℂ(Z)) ≥ j" is Σ⁰₁, and "AJ_ℂ(Z) has infinite order" is Π⁰₂, relative to effective étale cohomology with finite coefficients. Under Goel's hypothesis (W) at every odd prime, "AJ_ℂ(Z) = 0" is Π⁰₁. | PROVED modulo Goel (2612.04102) Cor D |

## Proofs

Conventions. "Plain H10(K)" is the set of finite systems of polynomial equations with integer coefficients that are solvable in K. Since a ≠ 0 ⟺ ∃w (aw = 1), it is many-one equivalent to the parameter-free existential theory Th∃(K). For n ≥ 1 write n = Σ b_i 2^i in binary and put P_n(T) = Σ b_i T^i ∈ {0,1}[T]. The map n ↦ P_n is injective, and P_n has degree ⌊log₂ n⌋.

### 1. A fixed number of unknowns over a global function field

**Theorem 1.** Let K be a global function field with full constant field 𝔽_q and a fixed computable presentation. There is N = N(K) such that the set of systems in N unknowns lying in plain H10(K) is c.e.-complete. The reduction from the halting set is computable in time polynomial in the binary length of the input.

*Proof.* Let A be a c.e.-complete set and put

X_A = {(u, P_n(u)) : u ∈ K ∖ 𝔽_q, n ∈ A} ⊆ K².

(i) X_A is c.e.: u ∈ 𝔽_q ⟺ u^q = u is decidable in the presentation. Enumerate n ∈ A and u ∈ K with u^q ≠ u, and output (u, P_n(u)).

(ii) X_A is stable under every field endomorphism σ of K. σ is injective and fixes 𝔽_p pointwise. If σ(u) ∈ 𝔽_q, then σ(u^q − u) = 0, so u^q = u. Hence σ maps K ∖ 𝔽_q into itself. The coefficients of P_n are 0 and 1, so σ(P_n(u)) = P_n(σ(u)).

By Goel's Theorem C (Hexagon 2612.04094, proved there as Theorem 6.4; for 𝔽_q(t) due to Fehm), X_A is defined by an existential L_ring-formula φ(x, y) without parameters. Write it as a finite disjunction of systems of equations and inequations. Replace each inequation h ≠ 0 by hw = 1 with a new unknown, and each disjunction f = 0 ∨ g = 0 by fg = 0. This gives one system Ψ(x, y, z) with integer coefficients in a fixed number k of unknowns z such that φ(x, y) ⟺ ∃z Ψ(x, y, z). Let Σ_n be the system

(x^q − x)·w = 1,  Ψ(x, P_n(x), z) = 0

in the N = k + 2 unknowns x, w, z. If n ∈ A, take any x ∉ 𝔽_q: then (x, P_n(x)) ∈ X_A, so witnesses z exist. Conversely, a solution has x ∉ 𝔽_q and (x, P_n(x)) ∈ X_A. So P_n(x) = P_m(x) for some m ∈ A. Since x is transcendental over 𝔽_p, P_n = P_m and n = m ∈ A. The size of Σ_n is linear in deg P_n = O(log n). Membership of a system with N unknowns in H10(K) is c.e., because K is computable. ∎

*Remarks.* (a) Only forward stability σ(X) ⊆ X is needed, which is the form of Goel's Theorem C. (b) The same argument works for every c.e. relation: for each c.e. A ⊆ ℕ^r there is one existential formula, with a fixed number of unknowns, whose substitution instances at (P_{n_1}(x), …, P_{n_r}(x)) decide membership.

### 2. All infinite finitely generated fields are computably isomorphic

**Theorem 2.** For every infinite finitely generated field K, plain H10(K) is c.e.-complete. Hence any two of them are computably isomorphic (Myhill).

*Proof.* Characteristic p. K has transcendence degree r ≥ 1 over 𝔽_p, and its algebraic part is a finite field 𝔽_q. By Goel's Theorem A′ (Hexagon 2612.04094, proved there as Theorem 6.1) there is g with K ⊨ φ_{p,g}(x, u) ⟺ x ∈ 𝔽_p[u] for all u ∈ K transcendental over 𝔽_p, that is, all u with u^q ≠ u. By Demeyer (Invent. Math. 170), the c.e. set {P_n(T) : n ∈ A} ⊆ 𝔽_p[T] is Diophantine over 𝔽_p[T] in the language with T, by some θ_A(y, T). Relativise every unknown of θ_A to φ_{p,g}(·, u), replace T by u, and prefix ∃u ∃w ((u^q − u)w = 1 ∧ …). The resulting sentence σ_n holds in K iff θ_A(P_n(T), T) holds in 𝔽_p[T] (via the isomorphism 𝔽_p[T] ≅ 𝔽_p[u]), iff n ∈ A. Witnesses for n ∈ A lie in 𝔽_p(u), by the second clause of Goel's Theorem A. Characteristic 0: ℤ is existentially definable without parameters in every field finitely generated over ℚ (Jaswal–Ryan, as reported in Goel's introduction; for number fields this also follows from the cited theorems that H10 is undecidable over every number field). MRDP then gives c.e.-completeness. In both cases plain H10(K) is c.e., and Myhill's isomorphism theorem applies. ∎

*Consequence.* Open question 3 of PlainHilbertTenthOverFiniteFieldFunctionFields asks whether H10(𝔽_p(t)) ≤_m H10(𝔽_{p^k}(t)). The answer is yes, and the two are even computably isomorphic. The reduction is abstract, not the Weil-restriction type transfer that the question had in mind.

### 3. Bounded format in characteristic p versus characteristic 0

**Theorem 3.** (a) Let K have characteristic p. For each (n, d) the set H10_{n,d}(K) of systems with ≤ n unknowns and degree ≤ d in H10(K) is decidable. Solvability depends only on the reduction mod p, and there are finitely many systems mod p up to repetition of equations.
(b) If K is infinite and finitely generated, no algorithm computes the finite table of H10_{n,d}(K) from (n, d). Already at n = N(K) (Theorem 1), no algorithm computes it from d.
(c) The degree-≤2 fragment with unboundedly many unknowns is c.e.-complete.
(d) In characteristic 0 (K infinite, finitely generated) there is a fixed (n, d) with H10_{n,d}(K) c.e.-complete.

*Proof.* (a) Over 𝔽_p there are finitely many polynomials of degree ≤ d in n variables, hence finitely many sets of them. (b) Otherwise H10(K) would be decidable, contradicting Theorem 2, or Theorem 1 at n = N(K). (c) Introduce one new unknown for each product of two monomials already present. This is a standard polynomial-time reduction to degree ≤ 2. (d) Take a parameter-free existential definition of ℤ in K with k unknowns, and a universal Diophantine polynomial U(a, x_1, …, x_ν) over ℤ (Matiyasevich). The instances U(n, x) = 0, with the integer n written as a coefficient, have a fixed number of unknowns and a fixed degree. ∎

Theorem 3 sharpens the collapse theorem 4.2 of PlainHilbertTenthOverFiniteFieldFunctionFields: at a fixed p the hard instances must have large degree relative to p, and Theorem 1 shows that degree alone suffices. Proposition 3.1 there shows that two unknowns are decidable, so the least N_p with an undecidable N_p-unknown fragment satisfies 3 ≤ N_p ≤ N(𝔽_p(t)).

### 4. One sentence family for all global function fields of bounded genus

**Theorem 4.** Fix a prime p, q = p^a, g ≥ 0 and a c.e. set A. There is a computable n ↦ σ_n of parameter-free existential sentences with a fixed number of unknowns such that, for every global function field K of characteristic p with genus ≤ g and full constant field 𝔽_{p^b}, b | a, we have K ⊨ σ_n ⟺ n ∈ A.

*Proof.* The sentence σ_n is the one from the proof of Theorem 2. Its ingredients φ_{p,g}, θ_A and q depend only on (p, g, a, A). For such K, u^q ≠ u holds exactly for u outside the constant field, since 𝔽_{p^b} ⊆ 𝔽_q. Goel's Theorem A applies with k_0 = 𝔽_{p^b}, uniformly over all curves of genus ≤ g. ∎

Whether the bound on the constant field can be dropped is open (Question 2 below). The obstruction is that "u is nonconstant" is not obviously existential uniformly in the constant field.

### 5. Rational curves on affine 𝔽_p-varieties

By Proposition 2.2 of PlainHilbertTenthOverFiniteFieldFunctionFields (Lüroth), a system X is solvable in 𝔽_p(t) iff X_p has an 𝔽_p-point or contains a geometrically integral curve of geometric genus 0 defined over 𝔽_p.

**Theorem 5.** (a) Let R_N be the set of affine 𝔽_p-varieties in 𝔸^N, given by integer equations, that have no 𝔽_p-point and contain a geometrically integral curve of geometric genus 0 over 𝔽_p. For N = N(𝔽_p(t)), R_N is c.e.-complete.
(b) Fixed variety. For each c.e. A there is a fixed affine 𝔽_p-variety V_A ⊂ 𝔸^{N}, with coordinates (x, y, w, z) and projection π = (x, y) to 𝔸², such that for the explicit curves Γ_n = {y = P_n(x)} ⊂ 𝔸²: π^{-1}(Γ_n) contains a rational curve on which x is nonconstant ⟺ n ∈ A.

*Proof.* (a) The instance Σ_n of Theorem 1 for K = 𝔽_p(t) contains (x^p − x)w = 1, so it has no 𝔽_p-points. By Proposition 2.2 it lies in R_N iff it is solvable in 𝔽_p(t), iff n ∈ A. R_N is c.e., because rational curves of bounded degree can be enumerated and checked. (b) Let V_A = {(x^p − x)w = 1, Ψ(x, y, z) = 0}. A solution of Σ_n in 𝔽_p(t) is exactly a point of V_A(𝔽_p(t)) with y = P_n(x) and x ∉ 𝔽_p. The Zariski closure of its image is a curve of geometric genus 0 (Lüroth) in π^{-1}(Γ_n) on which x is nonconstant. Conversely, the generic point of such a curve gives such a solution. ∎

This is a finite-field counterpart of Ganz's theorem (Hexagon 2612.00539), where connectivity by chains of rational curves on one fixed variety over ℚ is undecidable. Here *existence* of a single rational curve over 𝔽_p on a fixed variety, inside a computable family of sections, is undecidable.

### 6. Algebraically closed constants: the parameter-free problem is decidable

**Proposition 6.** Let L be algebraically closed and let F be any extension of L, for instance L(T_i : i ∈ I) or its perfect closure. Then Th∃(F) = Th∃(L), so it is decidable.

*Proof.* An existential sentence true in L is true in F. Conversely, an algebraically closed field is existentially closed in every extension (Hilbert's Nullstellensatz, or model completeness of ACF). Th∃(L) is decidable (ACF_p is complete and decidable). ∎

HilbertTenthOverPerfectClosuresAndGenusZeroTowers, Open question 2, lists the parameter-free existential theory of 𝔽̄_p(t) and 𝔽̄_p(t)^perf as open. Proposition 6 settles the parameter-free version: it is decidable. Its own remark, that nonconstancy is not existentially definable there, is a symptom of this. With the parameter t named the problem is undecidable for 𝔽̄_p(t) (our RecentResultsCheckedAndExtended, and Goel's Theorem D for every curve over every algebraically closed field of characteristic p).

### 7. Tensors with integer entries

SubrankIsPolynomialFeasibilityInOneChart computes from an integer system Σ an integer tensor T_Σ whose subrank over every field F is n if Σ is solvable in F, and n − 1 otherwise.

**Corollary 7.** (a) For every infinite finitely generated field K of characteristic p, in particular 𝔽_p(t), the set {integer tensors T : Q_K(T) ≥ n} is c.e.-complete (Theorem 2). Over 𝔽_p((t)) the same problem is decidable, because Th∃(𝔽_p((t))) is decidable (Anscombe–Fehm 2016). Over 𝔽_p it is a finite computation. This is the strict chain 2.5 of PlainHilbertTenthOverFiniteFieldFunctionFields in tensor form: decidable ⊊ c.e.-complete ⊊ decidable.
(b) Over a global function field K, the 3-tensor sublevel rank charts {x : rank_K T(x) ≤ r} are exactly the c.e. subsets of K^m when the tensor family T may use constants from K. When T has integer coefficients they are exactly the c.e. subsets stable under all field endomorphisms. Full charts are exactly the finite Boolean combinations of these.

*Proof.* (a) Combine T_Σ with Theorem 2 and the cited decidability. (b) TensorRankChartsAreExactlyTheExistentiallyDefinableSets proves that sublevel charts are exactly the ∃-definable sets, with the formula's constants carried into the family, and that full charts are exactly their Boolean closure. Goel's Theorem C identifies the ∃-definable sets of a global function field. ∎

### 8. Deciding Brauer–Manin questions for curves over global function fields

Let K = k(D) be a global function field, k = 𝔽_q its constant field, and C/k a curve of genus ≥ 2, viewed as a constant curve over K. At a place v of degree δ_v put K_v = k(v)((π_v)), with k(v) = 𝔽_{q^{δ_v}}. A *basic request* is a finite set S of places with jets j_v ∈ C(O_v/π_v^{N_v}). It defines the open set U = ∏_{v∈S} U_v × ∏_{v∉S} C(K_v), where U_v consists of the points with jet j_v.

**Theorem 8.** (a) For constant C it is decidable whether C(K) ∩ U ≠ ∅. The algorithm tests the constant points, then for each element h of the finite computable set H of nonconstant k-morphisms D → C of inseparable degree < q it tests the iterates F^m h for m < M := ⌈log_q max N_v⌉, and then one period m ∈ [M, M + lcm δ_v).
(b) Consequently, it is decidable whether X(𝔸_K)^Br ∩ U ≠ ∅ and whether X(𝔸_K)^Br = ∅. This is unconditional for every isotrivial curve X/K of genus ≥ 2. For non-isotrivial X it holds modulo effectivity of the characteristic-p height bound (hypothesis EH_p of CurveLayerOverGlobalFunctionFields).

*Proof.* (a) The K-points of C are the k-morphisms D → C. Each nonconstant one factors uniquely as F^m ∘ h with h ∈ H and F the q-power Frobenius of C. H is finite and computable by CurveLayerOverGlobalFunctionFields, Theorem 1(a), Step 3 (Riemann–Hurwitz bound and finite étale Hom scheme). In a local affine chart at its reduction, a point of C(K_v) has coordinates c_0 + c_1π + ⋯ with c_i ∈ k(v). F^m raises coordinates to the power q^m, which gives c_0^{q^m} + c_1^{q^m}π^{q^m} + ⋯ ≡ c_0^{q^m} mod π^{q^m}. So for q^m ≥ N_v the N_v-jet of F^m h is the constant jet of σ_v^m(h(v)), where h(v) ∈ C(k(v)) is the reduction and σ_v generates Gal(k(v)/k), of order δ_v. The condition at v is then that j_v is a constant jet and m mod δ_v lies in the computable set {i : σ_v^i(h(v)) = point of j_v}. The conjunction over v ∈ S is periodic in m ≥ M with period lcm δ_v, so testing one period decides it. The finitely many m < M and the constant points (finitely many, in C(k)) are tested directly.
(b) By Goel's Theorem A (Hexagon 2612.04116), X(𝔸_K)^Br is the closure of X(K). A closed set meets the open set U iff X(K) does. For isotrivial X, CurveLayerOverGlobalFunctionFields Theorem 1(a) describes X(K) as D(F′)^G ⊔ {Φ^m ∘ h : m ≥ 0, h ∈ H^G} over a computable splitting extension L/K. The argument of (a) runs at the places of L above S. A jet condition mod π_v^{N_v} becomes a jet condition mod π_w^{e_w N_v}, and periodicity holds with period lcm of the residue degrees over 𝔽_Q. For non-isotrivial X, X(𝔸_K)^Br = X(K) is finite (Creutz–Voloch), and it is computable under EH_p (CurveLayer Theorem 1(b)). Emptiness is the case S = ∅. ∎

*Remarks.* The Brauer group of X is infinite, so a direct computation of X(𝔸_K)^Br is not available. Theorem 8 decides it through the description of rational points instead. By Goel's Theorem D, the reduced tuples in the closure are the specialisations of F^a ∘ f for profinite a ∈ Ẑ. That set is uncountable, while X(K) is countable.

### 9. Chains of rational curves on smooth cubics

Let X ⊂ ℙ^{n+1} be a smooth cubic of dimension n ≥ 2 over k. A link is a morphism ℙ¹_L → X_L with two marked points (Cardoso, §2).

**Theorem 9.** (a) Let L be infinite. An m-link chain over L whose links have degree ≤ D can be replaced by one link with the same endpoints and degree ≤ D·16^{⌈log₃ m⌉} ≤ 16 D m^{log₃ 16} (log₃ 16 ≈ 2.524).
(b) Suppose X is retract rational over k. Then there is d(X) such that for every extension field L/k (finite or not) and all a, b ∈ X(L), some link of degree ≤ d(X) joins a to b.
(c) Explicitly: if r : ℙ^{n+1} ⇢ X is an ambient retraction (Cardoso, Theorem 1.1(iv)) of degree e, then any two distinct a, b ∈ X(L) ∩ dom(r), over any L/k, are joined by a link of degree ≤ e. For the Fermat threefold this gives e ≤ 67 over ℚ(ω) and e ≤ 268 over ℚ (Cardoso, Proposition 1.6). Every ambient retraction of a smooth cubic threefold has e ≥ 6.

*Proof.* (a) Cardoso's Lemma 2.1.2 merges three consecutive links of degrees d_1, d_2, d_3 into one of degree ≤ 4(d_1 + 2d_2 + d_3). Constant links have degree 0, so we may pad the chain to length 3^s with s = ⌈log₃ m⌉. Merge in a balanced ternary tree. If every link at one level has degree ≤ D′, the next level has degree ≤ 4(D′ + 2D′ + D′) = 16D′. After s levels the degree is ≤ 16^s D. Finally 16^{⌈log₃ m⌉} ≤ 16·16^{log₃ m} = 16 m^{log₃ 16}.
(b) By Cardoso's Theorem 1.1, (i) ⇒ (v): for every L/k, taking C = ℙ¹_L and Z = {0, ∞}, the map Z → X_L sending 0, ∞ to a, b extends. So a single link joins a and b (the constant link if a = b). For fixed d, the property "a and b are joined by a link of degree ≤ d" is expressed by an existential formula J_d(a, b) over k. Indeed, choose binary forms f_0, …, f_{n+1} of degree e ≤ d with F(f) = 0 identically, f(1,0) proportional to a and f(0,1) proportional to b. The condition "no common zero over L̄" is equivalent to surjectivity of (g_i) ↦ Σ g_i f_i from forms of degree e − 1 to forms of degree 2e − 1. That is a non-vanishing minor, a condition independent of the field. Suppose no uniform bound exists. Then the theory consisting of the atomic diagram of k, the field axioms, F(a) = F(b) = 0 with a, b nonzero vectors, and ¬J_d(a, b) for all d is finitely satisfiable. A model gives a field L ⊇ k and a, b ∈ X(L) joined by no link, a contradiction.
(c) On X ∩ dom(r), the morphism r|_X agrees with the identity on a dense open subset, and X is reduced and separated, so r(a) = a and r(b) = b. Compose r with a linear parametrisation of the line ab. Its coordinates are forms of degree e. After cancelling common factors this is a morphism ℙ¹_L → X_L of degree ≤ e, and its marked points map to a and b. ∎

**Corollary 9′ (comparison with Ganz).** On a smooth cubic of dimension ≥ 2 over an infinite field, R-equivalence equals direct R-equivalence (Cardoso), so shortest-chain length is ≤ 1. Ganz's §6 realises Dehn functions as maximal shortest-chain lengths, and that realisation cannot use chain length on these cubics. The natural replacement is degree distance δ(a, b) = least degree of a joining link. By (a), δ ≤ 16·D·m^{2.524} for any chain of m links of degree ≤ D, and δ itself is the cost of a 1-link chain. So degree distance and degree-weighted chain cost are polynomially equivalent. Ganz's persistence of non-connectivity over every extension field, including ℂ, is impossible on any smooth cubic of dimension ≥ 2, and more generally on any rationally connected variety, since over an algebraically closed field of characteristic 0 all points are joined (classical).

### 10. 2-adic certificates for Abel–Jacobi images

Let X/K be smooth projective over a finitely generated K ⊂ ℂ, and Z a codimension-r cycle over K, homologous to zero. Goel's Corollary D (Hexagon 2612.04102) states ker AJ₂ = (ker AJ_ℂ ⊗ ℤ₂) ∩ ℤ^s on ℤ^s, for any finite list of cycles. Here AJ₂ is valued in H¹(G_K, T) with T the torsion-free quotient of 2-adic cohomology.

**Theorem 10.** (a) If AJ_ℂ(Z) has finite order m, then AJ₂(Z) has order exactly 2^{v₂(m)}. If AJ_ℂ(Z) has infinite order, so does AJ₂(Z).
(b) AJ₂(Z) ≠ 0 iff, for some k, the reduced extension 0 → T/2^k → E/2^k → ℤ/2^k → 0 (Goel's extension (4) mod 2^k) has no G_K-fixed lift of 1.
(c) Suppose that the finite Galois modules H^i_Y(X_{K̄}, ℤ/2^k) and H^i(U_{K̄}, ℤ/2^k), with their maps, are computable from (X, Z, k), as in the algorithms of Madore–Orgogozo and Poonen–Testa–van Luijk. Then "AJ_ℂ(Z) is zero or of odd order" is Π⁰₁, "v₂(ord AJ_ℂ(Z)) ≥ j" is Σ⁰₁, and "AJ_ℂ(Z) has infinite order" is Π⁰₂. Under Goel's hypothesis (W) at every odd prime, "AJ_ℂ(Z) = 0" is Π⁰₁.

*Proof.* (a) Take s = 1. Then ker AJ_ℂ = mℤ (or 0), so ker AJ₂ = mℤ₂ ∩ ℤ = 2^{v₂(m)}ℤ (or 0). (b) Since T is finite free over ℤ₂ and each H⁰(G_K, T/2^k) is finite, H¹_cont(G_K, T) = lim_k H¹(G_K, T/2^k) (Tate; Mittag-Leffler). So a class is non-zero iff its image at some finite level is non-zero. The image at level k is the obstruction δ_k(1) to a fixed lift of 1 in E/2^k. Equivalently: if fixed lifts exist at every level, they form an inverse system of non-empty finite sets, whose limit is a fixed lift in E. (c) "AJ₂(Z) = 0" is "∀k a fixed lift exists mod 2^k", and each instance is a finite check. By Corollary 9.1(1) of Goel this is "AJ_ℂ(Z) is zero or of odd order". "v₂ ≥ j" is "2^{j−1}AJ₂(Z) ≠ 0", which is Σ⁰₁ by (b) and (a). Infinite order is "∀j, 2^j AJ₂(Z) ≠ 0", which is Π⁰₂. Under (W) at every ℓ, Goel's Corollary 9.1(2) gives AJ_ℂ(Z) = 0 ⟺ ∀ℓ AJ_ℓ(Z) = 0, which is Π⁰₁ by the same argument at each ℓ. ∎

These placements match the repository's TheBirchSwinnertonDyerConjectureIsPiOne and TateShafarevichFinitenessIsSigmaTwo. For zero-cycles on curves, (a) is the classical statement that the 2-adic Kummer map on J(K) ⊗ ℤ₂ sees exactly the 2-part.

## Claims checked and corrected

- **Lemma 2.1.2 of Cardoso.** Correct as stated (we read the proof). The balanced ternary merge bound D·16^{⌈log₃ m⌉} is correct. The binary merge gives only D·8^{⌈log₂ m⌉} = O(D m³). The uniform-degree statement holds over *every* extension field, finite ones included, because Theorem 1.1(v) needs no infiniteness. Lemma 2.1.2 itself needs L infinite.
- **Uniform bound "by compactness".** Correct once one checks that bounded-degree joinability is existential. We supply that check (a non-vanishing minor of a Sylvester-type map). An explicit bound holds on dom(r)².
- **Fixed number of unknowns over global function fields.** Correct. The proof needs nonconstancy to be expressed existentially (u^q ≠ u, which uses the finite constant field) and the coefficients of P_n to be 0 and 1, so that every endomorphism commutes with P_n.
- **Local requests on constant curves.** Correct. The number of iterates tested directly is ⌈log_q max N_v⌉, followed by one period of length lcm δ_v. Theorem 8(a) does not use the Brauer–Manin theorem. That theorem is needed only to turn statements about rational points into statements about X(𝔸_K)^Br.
- **2-adic order equals the 2-part.** Correct, from Corollary D with s = 1. The finite-level certificate is correct by Mittag-Leffler and compactness. It certifies non-membership in {0} ∪ (odd torsion), not non-torsion.
- **Correction to our earlier open list.** The parameter-free existential theory of 𝔽̄_p(t) was listed as open. It is decidable (Proposition 6).

## Open questions

1. Find the least N_p such that plain H10(𝔽_p(t)) restricted to N_p unknowns is undecidable. Known: 3 ≤ N_p < ∞. The three-unknown case (surfaces in 𝔸³) remains open.
2. Uniformity across constant fields: is there one sentence family as in Theorem 4 valid for all global function fields of genus ≤ g in characteristic p, with no bound on the constant field?
3. Projective version of Theorem 5: is it undecidable whether a projective 𝔽_p-variety contains a geometrically integral rational curve over 𝔽_p that is not contained in a given hyperplane?
4. Smooth cubics over ℚ: is R-equivalence of two rational points decidable? Equivalently, by Lemma 2.1.2, is the existence of a single link of *some* degree decidable? Is the bounded-degree version, with the degree given in binary, hard?
5. Is "AJ_ℂ(Z) torsion" decidable for cycles over number fields, or is the Σ⁰₂/Π⁰₂ placement of Theorem 10 sharp in some relativised sense?
6. Non-isotrivial case of Theorem 8 without EH_p.

## Credits

D. Goel (Hexagon 2612.04094: Theorems A, A′, C, D and Corollary B; Hexagon 2612.04116: Theorems A and D; Hexagon 2612.04102: Corollary D and Corollary 9.1, hypothesis (W)). A. Fehm (arXiv 2612.11560: parameter-free existential definition of 𝔽_q[u] in 𝔽_q(t); the rational-function-field case of the DPRM property and of plain undecidability). N. F. Cardoso (Hexagon 2612.04055: Lemma 2.1.2, Theorem 1.1, Proposition 1.6). D. Ganz (Hexagon 2612.00539). B. Creutz and J. F. Voloch; B. Creutz, J. Pajwani and J. F. Voloch (the non-isotrivial and isotrivial cases of the Brauer–Manin theorem for curves). J. Demeyer (c.e. sets of polynomials over finite fields are Diophantine); J. Denef; M. Jaswal and J. Ryan (as reported by Goel); H. Pasten and X. Vidaux; N. Daans. Y. Matiyasevich (MRDP); J. Myhill (isomorphism theorem). S. Anscombe and A. Fehm (decidability of Th∃(𝔽_q((t)))). J. Tate (continuous cohomology). D. Madore and F. Orgogozo; B. Poonen, D. Testa and R. van Luijk (computability of étale cohomology with finite coefficients). J. Lüroth. B. Szpiro and M. Kim (characteristic-p height bounds, through our CurveLayer package).
