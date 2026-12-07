# Geometric invariants and Hilbert's tenth problem over fields: statements and proofs

Status: written proof, not independently audited.

## 0. Conventions

All fields are commutative. For a field K, H10(K) is the set of finite systems of polynomial equations with integer coefficients that have a solution in K (the positive-existential theory of K in the ring language, no parameters). "Diophantine in K" means definable in K by a formula ∃y (f_1(x,y) = … = f_m(x,y) = 0) with integer coefficients; "Diophantine with parameters from k" allows coefficients from a subfield k. Since b ≠ 0 is equivalent to ∃c (bc = 1), existential formulas with inequalities are equivalent to Diophantine ones, and we use them freely. Root(K) is the set of one-variable integer polynomials with a root in K.

The properties compared:

- (a) K is large: every smooth curve over K with one K-rational point has infinitely many.
- (b) K is existentially closed in K((t)).
- (c) Every nonzero abelian variety A over K has A(K) of infinite rank.
- (d) K has no proper infinite subfield that is existentially definable with parameters.
- (e) char K = 0 and Z is not Diophantine in K.
- (f) Every infinite subset X of K that is existentially definable with parameters satisfies |X ∖ K_1| = |K| for every proper subfield K_1 of K ("subfield avoidance").
- (g) H10(K) is Turing reducible to Root(K).

Standard inputs used below:

- [P] Pop (1996): K is large iff K is existentially closed in K((t)); a large field K has Zariski-dense K-points on every smooth geometrically integral K-variety that has a K-point; K((t)) is large for every K; algebraic extensions of large fields are large.
- [F] Fehm, Subfields of ample fields I (J. Algebra 2010; arXiv 0811.2895), Corollary 7: if K is perfect and large and X ⊆ K is infinite and existentially definable with parameters, then |X ∖ K_1| = |K| for every proper subfield K_1. Corollary 8: such K has no proper infinite existentially definable subfield.
- [FP] Fehm–Petersen (IJNT 2010) and the all-characteristics completion in arXiv 1912.10710: if K is large and not algebraic over a finite field, every nonzero abelian variety over K has infinite rank.

Statements marked "assuming Bhargava–Burungale" use: Z is Diophantine in Q (Bhargava–Burungale, arXiv 2611.16130).

## 1. Theorem A (trace law above a large field)

**Theorem A.** Let k be a large field and K ⊇ k a field in which k is existentially closed. Let φ(x) be an existential formula with parameters from k and D = φ(K). Then D ∩ k = φ(k). Consequently:

1. if k is perfect, D ∩ k is either finite or satisfies |(D ∩ k) ∖ k_1| = |k| for every proper subfield k_1 of k;
2. if char k = 0, Z is not Diophantine in K, even with parameters from k;
3. H10(K) = H10(k), and more generally K and k satisfy the same existential sentences with parameters from k.

Fields K covered include every K with k ⊆ K ⊆ k((t)) (for instance k(t), the henselisation of k(t) at t, k((t)) itself), the iterated fields k((t_1))…((t_n)), and the function field k(V) of every geometrically integral k-variety V that has a smooth k-point.

*Proof.* If a ∈ k and K ⊨ φ(a), then k ⊨ φ(a) because φ(a) is existential with parameters in k and k is existentially closed in K. Conversely existential formulas persist from k to K. So D ∩ k = φ(k).

(1) φ(k) is existentially definable in k with parameters; apply [F, Cor. 7] in k.

(2) Suppose D = Z. Then φ(k) = Z, so Z is Diophantine in k with parameters, and so is Q = { a/b : a, b ∈ Z, b ≠ 0 }. Q is an infinite subfield of k, proper because Q is not large (a genus-two curve over Q with a rational point has finitely many rational points by Faltings). Characteristic 0 fields are perfect, so this contradicts [F, Cor. 8].

(3) is the case of sentences.

The examples: k is existentially closed in k((t)) by [P]; existential closedness passes to intermediate fields; k((t)) is large, so k((t)) is existentially closed in k((t))((t_2)), and by transitivity k is existentially closed in each iterated Laurent field. If V has a smooth k-point p of dimension n, the completed local ring at p is k[[t_1,…,t_n]], so k(V) embeds over k into Frac k[[t_1,…,t_n]] ⊆ k((t_1))…((t_n)). ∎

**Remarks.**
- For k = C or R the conclusion (2) needs no input from [F]: φ(k) is constructible (Chevalley), respectively semialgebraic (Tarski), so it is never Z.
- The parameter restriction is essential. In the language with a constant for t, Denef (Trans. AMS 242, 1978) built a Diophantine model of Z in K(t) for every formally real K, so H10 of R(t) with coefficients in Z[t] is undecidable, while by (3) the parameter-free H10(R(t)) equals H10(R) and is decidable. Becher–Daans–Dittmann (arXiv 2311.06044) prove undecidability with suitable coefficients for function fields in one variable over many large fields. Parameter-free H10 cannot see a regular transcendental extension of a large field.

## 2. Theorem B (constant fields of purely transcendental extensions)

**Theorem B.** Let k be a large field and K = k(T) a purely transcendental extension with T a nonempty set of indeterminates (of any cardinality). Then k is Diophantine in K by a formula with integer coefficients and no parameters.

This is a special case of Koenigsmann (J. Symbolic Logic 67, 2002, Theorem 2), who proves existential definability of K in every regular function field F/K over a large field K. We include a short self-contained proof because it makes the formula explicit and parameter-free.

*Proof.* Let E be the elliptic curve y² = x³ − x if char k ≠ 2, and y² + y = x³ if char k = 2. Both are smooth over the prime field. Let E° be the affine part and X = { x ∈ K : ∃y ∈ K, (x, y) ∈ E°(K) }.

*Step 1: E(K) = E(k), so X = x(E°(k)) ⊆ k.* A K-point of E lies over a finitely generated subfield k(t_1,…,t_n) and is a rational map A^n ⇢ E over k. Over an algebraic closure, its restriction to a general line is a rational map from P^1 to a curve of genus one, hence constant (Riemann–Hurwitz); so the map is constant. The value is a point with coordinates algebraic over k and lying in k(t_1,…,t_n), in which k is algebraically closed; so it is a k-point.

*Step 2: X is infinite and contains a point where x is étale.* E has the k-point at infinity, so by largeness E(k) is infinite. The function x : E → P^1 is separable of degree 2 (in characteristic 2 the extension k(x,y)/k(x) is Artin–Schreier), so dx vanishes at only finitely many points. Pick P_0 ∈ E°(k) with dx(P_0) ≠ 0.

*Step 3: k = { (w − z)/(u − v) : u, v, w, z ∈ X, u ≠ v }.* The right side lies in k since X ⊆ k. Conversely let c ∈ k. If c = 0 take w = z and any u ≠ v in X. If c ≠ 0, let W_c ⊆ (E°)^4 be the hypersurface x(P_3) − x(P_4) = c(x(P_1) − x(P_2)). The point p = (P_0, P_0, P_0, P_0) lies on W_c, and the differential of the defining function at p has the nonzero component dx(P_0) in the third factor, so W_c is smooth of dimension 3 at p. The unique irreducible component W′ through the smooth k-point p is geometrically integral, so by [P] W′(k) is Zariski dense in W′. If W′ were contained in {x(P_1) = x(P_2)}, then on W′ also x(P_3) = x(P_4), and W′ would lie in a subvariety of dimension 2, impossible. So some (P_1, …, P_4) ∈ W′(k) has u = x(P_1) ≠ v = x(P_2), and c = (w − z)/(u − v) with w = x(P_3), z = x(P_4).

The displayed description is an existential formula with integer coefficients: ∃ u, v, w, z, y_1, …, y_4, s with (u, y_1), …, (z, y_4) on E°, s(u − v) = 1 and c(u − v) = w − z. ∎

**Remark (why this fails over number fields).** The same scheme over a number field k produces X = x(E(k)), the image of a finitely generated group, and nothing forces rational expressions in X to exhaust k. Whether Q is Diophantine in Q(t) without extra hypotheses is open; Garcia-Fritz–Pasten (Proc. AMS 153, 2025) prove it under conjectures on elliptic surfaces, and the brief argument "assuming Bhargava–Burungale" (specialising t at rational points of a real interval and using continuity) gives Z, hence Q, Diophantine in Q(t).

## 3. Theorem C (a non-large field with every rank infinite)

Bary-Soroker and Fehm (Open problems in the theory of ample fields, arXiv 1106.1310, §2.4) state that one can construct a non-large field over which every abelian variety has infinite rank, without giving the construction, and note that no example algebraic over Q is known. We give an explicit construction and control further invariants.

**Theorem C.** Let K_0 be a field and D a smooth projective geometrically integral curve over K_0 of genus at least 2 with D(K_0) finite and nonempty. There is a field K ⊇ K_0 such that

1. every nonzero abelian variety over K has infinite rank over K;
2. every smooth projective geometrically integral curve of genus ≥ 2 defined over K_0 has the same points over K as over K_0; in particular D(K) = D(K_0), so K is not large.

Taking K_0 = Q and D: y² = x⁵ + 1 (finitely many rational points by Faltings) gives a countable example of characteristic 0. Taking K_0 = C(t) and D: y² = x(x−1)(x−2)(x−3)(x−t) (non-isotrivial, with the point (0,0), finitely many C(t)-points by the theorem of Manin and Grauert) gives a field K which in addition has:

3. C is Diophantine in K without parameters, so K has a proper infinite Diophantine subfield (property (d) fails);
4. Z is not Diophantine in K, even with parameters from C, and H10(K) = H10(C) is decidable while Root(K) is the set of all nonconstant polynomials, so (g) holds.

*Construction.* Given K_n, let 𝒜_n be a set of representatives of the isomorphism classes of nonzero abelian varieties over K_n. For every finite family of pairs (A, i) with A ∈ 𝒜_n and i ∈ N, the product P of the corresponding copies of A is an abelian variety over K_n; its function field K_n(P) is a regular extension of K_n. For finite families F ⊆ F′ the projection P_{F′} → P_F is dominant and gives K_n(P_F) ⊆ K_n(P_{F′}). Let K_{n+1} be the direct limit, and K = ⋃_n K_n.

*Proof of 1.* Fix A ∈ 𝒜_n and m. In K_n(A^m) ⊆ K_{n+1} the m coordinate projections π_1, …, π_m are points of A. If N Σ a_i π_i = 0 with N ≠ 0 and integers a_i, then the homomorphism A^m → A, (x_i) ↦ Σ N a_i x_i, is zero; its restriction to the i-th factor is [N a_i], so all a_i = 0. Hence rank A(K_{n+1}) ≥ m for all m. A nonzero abelian variety over K is defined over some K_n and is then isomorphic over K to the base change of some A ∈ 𝒜_n; since A(K_{n+1}) ⊆ A(K), its rank is infinite.

*Proof of 2.* Let C be such a curve. A K_n(P)-point of C is a rational map f : P ⇢ C over K_n. Over an algebraic closure, compose with an Abel–Jacobi embedding j : C → J. The rational map j∘f from the abelian variety P to the abelian variety J extends to a morphism (Weil), which is a homomorphism followed by a translation; its image is a translate B + c of an abelian subvariety and lies in the closed curve j(C). If f were nonconstant then B + c = j(C), so C would have genus 1. Hence f is constant; its value has coordinates algebraic over K_n and lying in K_n(P), in which K_n is algebraically closed, so it is a K_n-point. By induction C(K) = ⋃ C(K_n) = C(K_0). With C = D this gives a smooth curve with a K-point and only finitely many, so K is not large.

*Proof of 3 and 4 (K_0 = C(t)).* Let H: y² = x⁵ + 1, defined over Q. Over C(t), H is constant, so H(C(t)) = H(C) (a rational map from P^1 to a curve of positive genus is constant). By 2, H(K) = H(C). Hence { x ∈ K : ∃y, y² = x⁵ + 1 } = C, because every complex x has a complex square root of x⁵ + 1. For 4, C is algebraically closed, hence existentially closed in every extension field, so Theorem A(2) and (3) apply (or directly: φ(C) would be a constructible subset of C equal to Z). Every nonconstant integer polynomial has a root in C ⊆ K. ∎

**Remark.** In the field of Theorem C over K_0 = C(t), properties (c) and (g) hold while (a) and (d) fail. So neither infinite ranks nor relative decidability, even together, imply largeness or the absence of Diophantine subfields.

## 4. Proposition D (rank-exponent obstruction)

**Proposition D.** Let K be a perfect large field, K_0 ⊊ K a proper subfield, and A a nonzero abelian variety over K_0. Then for every integer N ≥ 1, |N·A(K) ∖ A(K_0)| = |K|. In particular the group A(K)/A(K_0) has infinite exponent: no N ≥ 1 kills it.

*Proof.* Fix an affine open U ⊆ A over K_0 and a nonconstant regular function x on U defined over K_0. A is smooth with the K-point 0, so A(K) is Zariski dense in A by [P], and so is its image N·A(K) under the surjective morphism [N]. Hence X = { x(Q) : Q ∈ N·A(K) ∩ U(K) } is infinite. It is existentially definable in K with parameters from K_0 (cover A by finitely many affine charts to express "Q = N·P for some P ∈ A(K)" by polynomial equations). By [F, Cor. 7], |X ∖ K_0| = |K|. Each Q with x(Q) ∉ K_0 is not in A(K_0). ∎

**Sharpness (perfectness is needed).** Let p ≥ 5 be a prime with p ≡ 2 mod 3 and E: y² = x³ + 1 over F_p, which is supersingular with trace of Frobenius 0, so the p-power Frobenius endomorphism π satisfies π² = −p. Let K = F_p((t)) (large, imperfect) and K_0 = K^p = F_p((t^p)), a proper subfield. For P ∈ E(K), p·P = −π²(P) has coordinates in K^{p²} ⊆ K_0. So p·E(K) ⊆ E(K_0): the quotient E(K)/E(K_0) has exponent dividing p.

**Proposition D′ (finite exponent gives a Diophantine set inside a subfield).** Let K_0 ⊆ K be fields and A a nonzero abelian variety over K_0 with A(K_0) infinite and N·A(K) ⊆ A(K_0) for some N ≥ 1 (this holds, for example, when A(K) is finitely generated and rank A(K) = rank A(K_0) > 0). Then K has an infinite subset, existentially definable with parameters from K_0, contained in K_0. If K is perfect and K_0 ≠ K, then K is not large.

*Proof.* The set N·A(K_0) is infinite, since A(K_0) is infinite and the kernel of [N] is finite. Cover A by finitely many affine opens defined over K_0, each with a closed embedding into affine space over K_0. One chart U contains infinitely many points of N·A(K_0), and one coordinate function x of that chart takes infinitely many values on them (a set of points with finitely many values in every coordinate is finite). Then X = { x(Q) : Q ∈ N·A(K) ∩ U(K) } is existentially definable in K with parameters from K_0, contained in K_0 because N·A(K) ⊆ A(K_0) and x is defined over K_0, and infinite. The last sentence follows from [F, Cor. 7]. If A(K)/A(K_0) is finitely generated and torsion, it is finite, so a single N works. ∎

**Reading.** Every Diophantine definition of Z in rings of integers obtained from elliptic curves (Denef, Poonen, Shlapentokh, Mazur–Rubin, Koymans–Pagano, Alpöge–Bhargava–Ho–Shnidman) uses a curve whose points over the big field come, up to bounded index, from a smaller field. Proposition D shows that this situation never occurs in a perfect large field, for any proper subfield and any abelian variety, even with infinitely generated groups; the example above shows that it can occur in an imperfect large field.

## 5. Elementary links and separations

**Proposition E.** Let K have characteristic 0.

1. If K ≠ Q and Z is Diophantine in K, then Q is a proper infinite Diophantine subfield. So (d) implies (e) for K ≠ Q.
2. Assuming Bhargava–Burungale: Z is Diophantine in K iff Q is Diophantine in K.
3. Assuming Bhargava–Burungale: Q satisfies (d) and (f) (vacuously: Q has no proper infinite subfields) but not (e).

*Proof.* (1): Q = { a/b : a, b ∈ Z, b ≠ 0 }. (2): "⇒" is (1)'s formula; "⇐": if z ∈ Z ⟺ ∃w ∈ Q^m P(z, w) = 0 in Q, then in K the formula ∃w (w_1, …, w_m ∈ Q ∧ z ∈ Q ∧ P(z, w) = 0) defines Z. (3) is immediate. ∎

**Proposition F.** C(t) and R(t) satisfy (e) and (g) and fail (a), (c) and (d).

*Proof.* (e) and (g) by Theorem A with k = C, R, since H10(C) and H10(R) are decidable (Tarski) and Root(C(t)) = Root(C), Root(R(t)) = Root(R) are computable. (d) fails: C, respectively R, is Diophantine by Theorem B (directly: for R, x(E(R)) contains a half-line, and every real number is a difference of two of its elements). (c) fails: a non-isotrivial elliptic curve over k(t), such as the Legendre curve y² = x(x−1)(x−t), has trivial k(t)/k-trace, so its Mordell–Weil group is finitely generated (Lang–Néron). (a) fails: a non-isotrivial curve of genus 2 with a k(t)-point has finitely many k(t)-points (Manin, Grauert; Samuel). ∎

**Proposition G (assuming Bhargava–Burungale and the existential Ax–Kochen–Ershov transfer of Anscombe–Fehm).** Q((t)) is large, satisfies (c), (d), (e), (f), and fails (g).

*Proof.* Q((t)) is henselian, hence large, of characteristic 0, so (c) by [FP], (d) and (f) by [F], (e) by Theorem A(2) with k = K = Q((t)). Root(Q((t))) = Root(Q) is computable because Q is algebraically closed in Q((t)). Anscombe–Fehm (Algebra & Number Theory 10, 2016) show that the existential theory of an equicharacteristic-zero henselian field is determined by, and Turing equivalent to, that of its residue field; so H10(Q((t))) ≥_T H10(Q), which is undecidable assuming Bhargava–Burungale. We did not re-derive that reduction, but the direction needed here has a direct proof. For a projective variety W over Q, W(Q((t))) = W(Q[[t]]) by the valuative criterion, and reduction modulo t gives a point of W(Q); so W has a point over Q((t)) iff it has one over Q. "W has a point" is a positive-existential sentence (a finite disjunction over affine charts). By Poonen (J. Eur. Math. Soc. 11, 2009), H10(Q) is Turing reducible to the problem of deciding whether a smooth projective variety over Q has a rational point. Hence H10(Q) ≤_T H10(Q((t))). ∎

**Caution.** H10(Q((t))) and H10(Q) are Turing equivalent but not equal as sets. If W is a curve of genus ≥ 2 with exactly one rational point P, smooth at P, then the affine curve W ∖ {P} has no rational point but has Q((t))-points by Hensel's lemma. The inequality of the two sets is exactly the failure of Q to be large.

**Proposition H (computability cell).** Let K ⊆ Q̄. If Root(K) is computably enumerable, then H10(K) is computably enumerable. Hence if some K ⊆ Q̄ with Root(K) computably enumerable of degree 0′ had Z Diophantine, it would satisfy (g) and fail (e).

*Proof.* A system has a solution in K iff it has one in a finitely generated subfield Q(α) ⊆ K; Q(α) ≅ Q[x]/(f) embeds in K iff the minimal polynomial f of α lies in Root(K). Enumerate pairs (f, solution in Q[x]/(f)) with f irreducible, f ∈ Root(K). If Z is Diophantine, H10(Z) many-one reduces to H10(K), so H10(K) ≡_T 0′ ≡_T Root(K). ∎

**Proposition I (henselian fields, standard).** Let K be a field of characteristic 0 with a nontrivial henselian valuation, or a real closed field. Every infinite existentially definable (with parameters) subset of K has nonempty interior in the valuation, respectively order, topology.

*Sketch.* Write X = π(V(K)) with V affine and π a coordinate. Let W be an irreducible component of the Zariski closure of V(K) on which π is nonconstant. Generic smoothness gives a K-point of W, smooth on W, at which dπ|_W ≠ 0, because W(K) is Zariski dense in W. The implicit function theorem holds over henselian fields of characteristic 0 and over real closed fields, so π(W(K)) contains a neighbourhood of the image point. ∎

## 6. The map

Arrows (characteristic 0 unless stated; BB = assuming Bhargava–Burungale):

| Arrow | Status | Witness or source |
|---|---|---|
| (a) ⇔ (b) | known | Pop 1996 |
| (a) ⇒ (c) | known, unless K is algebraic over a finite field | Fehm–Petersen; F_p^alg is large with all ranks 0 |
| (c) ⇒ (a) | false | Theorem C (existence remarked by Bary-Soroker–Fehm) |
| (a) ⇒ (f) ⇒ (d) | known for perfect K | Fehm 2010; false for imperfect K: K^p is Diophantine in F_p((t)) |
| (a) ⇒ (e) | known | Fehm 2010 + Proposition E(1) |
| (d) ⇒ (e) | true for K ≠ Q; false for K = Q (BB) | Proposition E |
| (e) ⇒ (d), (e) ⇒ (a) | false | C(t), R(t) (Proposition F) |
| (d) ⇒ (a), (f) ⇒ (a), (d) ⇒ (c) | false | Q |
| (c) ⇒ (d) | false | Theorem C over C(t) |
| (a), (c), (d), (e), (f) ⇒ (g) | false (BB) | Q((t)) (Proposition G) |
| (g) ⇒ (a), (c), (d) | false | C(t) |
| (d) ⇒ (g) | false (BB) | Q |
| (g) ⇒ (e) | open | Proposition H reduces it to Z being Diophantine in a suitable algebraic field |
| (c) ⇒ (e) | open | needs a non-large example; Theorem C's field over Q is untested |

## 7. What Bhargava–Burungale changes

1. At K = Q, properties (d) and (f) hold vacuously and (e) fails. Before, the expected picture (Mazur's conjectures) had Q satisfying (e).
2. The weak form of Mazur's conjecture for Q fails: if Z = π(V(Q)) for a variety V and coordinate π, the closure of V(Q) in V(R) maps into the closure of Z, which is Z, so it has infinitely many connected components. Mazur's original form had already been refuted by Colliot-Thélène, Skorobogatov and Swinnerton-Dyer.
3. Q((t)) satisfies every geometric bigness property in the list ((a)–(f), plus nonempty interior for infinite Diophantine sets) and still has undecidable H10 (with the Anscombe–Fehm transfer). Bigness of Diophantine sets, including the absence of a Diophantine copy of Z, no longer suggests decidability: undecidability comes through the residue field.
4. Plain H10 over Q and over Q(t) coincide (specialise t at a rational number outside the finitely many poles), and both are Σ⁰₁-complete.

## 8. Algebraic extensions of Q and the ring side (known results)

- Number fields: Z is Diophantine in O_K (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman). Whether Z, equivalently (BB) Q, is Diophantine in the field K is a separate question, not treated here.
- Infinite extensions: Shlapentokh (arXiv 0901.4168) lifts a Diophantine model of Z, and a one-universal-quantifier definition of Z, to integral closures of large subrings in an infinite extension K_∞ whenever E(K_∞) is finitely generated of rank one. Mazur–Rubin–Shlapentokh (arXiv 2208.09963) prove Z existentially definable in O_L for abelian L/Q ramified at finitely many primes. Shlapentokh (arXiv 1307.0743) obtains first-order undecidability for abelian extensions of Q with finitely many ramified primes.
- Totally real rings: J. Robinson defined Z in the ring of all totally real integers (first-order undecidable), while the field Q^tr is large with decidable theory (Fried–Haran–Völklein). Vidaux–Videla (Bull. LMS 2016): a subring of the totally real integers with the Northcott property has Julia Robinson number +∞ and undecidable first-order theory.
- Northcott does not obstruct largeness: there is a Galois extension of Q that is pseudo-algebraically closed and has the Northcott property (Fehm, Rend. Lincei 2018). Propositions D and D′ explain why rank-stability methods cannot reach such fields, which are large and perfect.

## 9. Open questions

1. Is there a non-large algebraic extension of Q over which every nonzero abelian variety has infinite rank? (Bary-Soroker–Fehm; compare the Frey–Jarden question for Q^ab and Larsen's conjecture.)
2. Is there a field of characteristic 0 with Z Diophantine and H10(K) ≤_T Root(K)? By Proposition H it suffices to find K ⊆ Q̄ with Root(K) computably enumerable of degree 0′ in which Z is Diophantine.
3. Is there a field with every abelian variety of infinite rank in which Z is Diophantine? Is Z Diophantine in the field of Theorem C over Q (assuming Bhargava–Burungale)?
4. For a perfect field K with proper infinite subfields, does (f) imply largeness?
5. For the pseudo-algebraically closed Northcott fields above, is the first-order theory of the ring of integers undecidable?
