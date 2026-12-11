# Proofs

Written proof, not independently audited.

## 0. Conventions and rules used

K denotes a number field. A set A ⊆ Kⁿ is **Diophantine in K** if there is a polynomial P ∈ K[x₁,…,xₙ,y₁,…,y_m] with A = {x ∈ Kⁿ : ∃ y ∈ K^m, P(x,y) = 0}. Parameters from K are allowed, which is the standard convention. When a subfield F ⊆ K is called Diophantine in K, F is regarded as a subset of K.

Rules. Each rule is labelled as proved, with its reference, or as standard.

- **R1** (Bhargava–Burungale, arXiv 2611.16130; proved). ℤ is Diophantine in ℚ.
- **R2** (arXiv 2612.08971; proved). ℤ is Diophantine in every totally real number field.
- **R3** (Denef 1975 for quadratic fields; Koymans–Pagano, arXiv 2412.01768, for every number field; proved). ℤ is Diophantine in O_K, with the definition taken over O_K.
- **R4** (standard). Over a field, Diophantine sets are closed under finite unions, finite intersections, projections and products. The relation x ≠ 0 is Diophantine (∃y, xy = 1).
- **R5** (transitivity; standard). Suppose A ⊆ K is Diophantine in K and B ⊆ Aⁿ is defined by B = {a ∈ Aⁿ : ∃ b ∈ A^m, P(a,b) = 0}, where P has coefficients in A. Then B is Diophantine in K. The defining condition is "a ∈ Aⁿ, ∃ b ∈ K^m with every b_j ∈ A, and P(a,b) = 0", which is Diophantine by R4.
- **R6** (Weil restriction; standard). Let F ⊆ K with basis ω₁,…,ω_d of K over F, and let B ⊆ Fⁿ be Diophantine in K. Then B is Diophantine in F.

  *Proof.* Write B = {x ∈ Kⁿ : ∃ y ∈ K^m, P(x,y) = 0} with B ⊆ Fⁿ. For x ∈ Fⁿ, substitute y_j = Σ_k y_{jk} ω_k with y_{jk} ∈ F. Expand every coefficient of P in the basis, and reduce every product ω_a ω_b through the structure constants, which lie in F. The result is P(x, Σ y_{jk} ω_k) = Σ_k Q_k(x, (y_{jk})) ω_k with Q_k ∈ F[x, y_{jk}]. So P = 0 holds iff every Q_k = 0. Hence B = {x ∈ Fⁿ : ∃ (y_{jk}) ∈ F^{md}, Q₁ = … = Q_d = 0}. A finite system defines a Diophantine set by R4, applied over F. ∎

- **R7** (standard). For x ∈ K with n = [K:ℚ], x ∈ O_K iff x is a root of some monic polynomial in ℤ[X] of degree n.

  *Proof.* If x ∈ O_K, the characteristic polynomial of multiplication by x on K over ℚ is monic of degree n. Its coefficients are the elementary symmetric functions of the conjugates of x, so they are rational algebraic integers, that is, integers. By Cayley–Hamilton it vanishes at x. The converse is the definition of integrality. ∎

## 1. Theorem 1

**Theorem 1.** For every number field K, the following are equivalent:
- (a) ℤ is Diophantine in K;
- (b) ℚ is Diophantine in K;
- (c) O_K is Diophantine in K;
- (d) every subfield F ⊆ K is Diophantine in K;
- (e) some totally real subfield F ⊆ K is Diophantine in K;
- (f) ℤ is Diophantine in some finite extension L ⊇ K.

*Proof.*
- **(a) ⇒ (b).** x ∈ ℚ ⇔ ∃ a, b, c ∈ K: a ∈ ℤ, b ∈ ℤ, bc = 1, xb = a. This is Diophantine by R4.
- **(b) ⇒ (a).** By R1, ℤ = {t ∈ ℚ : ∃ y ∈ ℚ^m, Φ(t,y) = 0} with Φ ∈ ℚ[t,y]. Apply R5 with A = ℚ.
- **(a) ⇒ (c).** By R7, x ∈ O_K ⇔ ∃ a₀,…,a_{n−1} ∈ K with every a_i ∈ ℤ and xⁿ + a_{n−1}x^{n−1} + … + a₀ = 0. This is Diophantine by R4.
- **(c) ⇒ (a).** By R3, ℤ is Diophantine in O_K over O_K. Apply R5 with A = O_K, whose defining polynomial has coefficients in O_K.
- **(b) ⇒ (d).** Let f₁,…,f_e be a ℚ-basis of F, used as parameters. Then x ∈ F ⇔ ∃ q₁,…,q_e ∈ ℚ with x = Σ q_i f_i. This is Diophantine by (b) and R4.
- **(d) ⇒ (e).** Take F = ℚ, which is totally real.
- **(e) ⇒ (a).** By R2, ℤ is Diophantine in F over F. Apply R5 with A = F.
- **(a) ⇒ (f).** Take L = K.
- **(f) ⇒ (a).** ℤ ⊆ K is Diophantine in L. Apply R6 with F = K.

∎

*Remark.* Before R1 was available, only (a) ⇔ (c) and (a) ⇔ (e) were known (folklore). The new content is (b) and (f), together with the fact that all six conditions express a single hypothesis. The imaginary-quadratic CM case of (a) ⇔ (b) also appears in this repository's trap-field law (TheTrapFieldLawFinalDichotomy, Thm 8).

## 2. Corollary 2: lattice laws

Let 𝒟 = {K : ℤ is Diophantine in K}.

- **(i) Subfields.** If L ∈ 𝒟 and K ⊆ L, then K ∈ 𝒟. This is Theorem 1 (f) ⇒ (a) applied to K. Hence ℚ ∈ 𝒟, and every totally real field is in 𝒟 (R2).
- **(ii) Cofinal families.**
  - By Kronecker–Weber every abelian field lies in some ℚ(ζ_N). So by (i), every abelian field is in 𝒟 ⇔ every ℚ(ζ_N) is in 𝒟.
  - Every number field lies in its Galois closure. So 𝒟 = {all number fields} ⇔ every Galois number field is in 𝒟.
  - In particular, every imaginary quadratic field is in 𝒟 if ℚ(ζ_{4d}) ∈ 𝒟 for all squarefree d, because ℚ(√−d) ⊆ ℚ(ζ_{4d}).
- **(iii) Extensions.**
  - For K ⊆ L: L ∈ 𝒟 ⇔ ℚ is Diophantine in L (Theorem 1). This holds ⇔ some K ⊆ L with K ∈ 𝒟 is Diophantine in L.
    - (⇐) Compose: ℤ is Diophantine in K by (a), and K is Diophantine in L, so R5 applies.
    - (⇒) Take K = ℚ.
  - If L ∈ 𝒟, every intermediate field is Diophantine in L, by Theorem 1(d) for L.
- **(iv) CM fields.** For a CM field K with maximal totally real subfield K⁺: K ∈ 𝒟 ⇔ K⁺ is Diophantine in K. Direction (⇐) is Theorem 1 (e) ⇒ (a), and direction (⇒) is (a) ⇒ (d).
- **(v) Hilbert's tenth problem.** H10(K) means solvability in K of finite systems over K, with coefficients given in ℚ-coordinates of a fixed basis.
  - R6 with F = ℚ turns each system into a system over ℚ with the same solvability. Hence H10(K) ≤_m H10(ℚ). Since H10(ℚ) is c.e., H10(K) is c.e.
  - If K ∈ 𝒟, then a ℚ-system S has a rational solution ⇔ the K-system "S, and every variable lies in ℚ" has a solution, and the latter is Diophantine by (b). Hence H10(ℚ) ≤_m H10(K).
  - H10(ℚ) is Σ⁰₁-complete: by R1, MRDP transfers to ℚ. Therefore H10(K) ≡_m H10(ℚ) is Σ⁰₁-complete.

∎

## 3. Mazur's conjecture at an archimedean place

**Hypothesis M(K,v).** Let v be an archimedean place of K, so K_v = ℝ or ℂ. For every separated K-scheme X of finite type, the closure of X(K) in X(K_v), with the analytic topology, has finitely many connected components.

For K = ℚ and v = ∞ this is Mazur's Conjecture 3 (Mazur 1995), and it is false by R1 (this is known; Cornelissen–Zahidi mechanism plus R1). For an imaginary quadratic K and its complex place, M(K,∞) is a hypothesis whose status we do not know (open question 3).

**Lemma 3.1.** Assume M(K,v). Let D ⊆ Kⁿ be Diophantine in K. Then there are connected sets Γ₁,…,Γ_N ⊆ cl_v(D) with D ⊆ Γ₁ ∪ … ∪ Γ_N. In particular, D meets only finitely many connected components of cl_v(D).

*Proof.* Write D = π(X(K)), where X = {(x,y) : P(x,y) = 0} ⊆ A^{n+m} and π is the projection to the x-coordinates. By M(K,v), the closure of X(K) in X(K_v) has finitely many connected components C₁,…,C_N. π is continuous, so Γ_i := π(C_i) is connected. Moreover Γ_i ⊆ π(cl X(K)) ⊆ cl π(X(K)) = cl_v(D). Finally D = π(X(K)) ⊆ ∪ Γ_i. ∎

**Theorem 3.** For every number field K and every archimedean place v, M(K,v) ∧ (K ∈ 𝒟) is inconsistent.

*Proof.* Suppose K ∈ 𝒟, so D = ℤ ⊆ K is Diophantine in K. Its image under the embedding of K in K_v is the usual ℤ ⊆ ℝ ⊆ ℂ, which is closed and discrete. So cl_v(D) = ℤ, and its connected subsets are points. By Lemma 3.1, ℤ is covered by finitely many points, which is a contradiction. ∎

**Corollary 3.2 (world-independent fallout).**
- For every K ∈ 𝒟 and every archimedean v, M(K,v) is false. In particular this holds for every totally real K and every real place (R2), and for K = ℚ (already known).
- The same proof refutes M(K,v) whenever K has *some* infinite Diophantine subset that is discrete at v.

**Corollary 3.3.** Let K be imaginary quadratic and assume M(K,∞). Then:
- ℤ, ℚ and O_K are not Diophantine in K (Theorems 3 and 1);
- every number field containing K is outside 𝒟 (Cor 2(i));
- K has no infinite Diophantine subset that is discrete in ℂ (Lemma 3.1).

**Proposition 3.4 (a disagreement target).** Let K be imaginary quadratic. Suppose W is a ℚ-variety such that the closure of W(ℚ) in W(ℝ) has infinitely many connected components, and suppose W(K) = W(ℚ), that is, W is Diophantine-stable for K/ℚ. Then M(K,∞) is false.

In the M(K,∞) world, therefore, the Bhargava–Burungale variety V, which has π(V(ℚ)) = ℤ, satisfies V(K) ≠ V(ℚ), and the same holds for every ℚ-counterexample to Mazur's conjecture.

*Proof.* W(ℝ) is closed in W(ℂ), so the closure of W(K) = W(ℚ) in W(ℂ) equals its closure in W(ℝ). That closure has infinitely many components. Apply this to W_K. For V: the closure of V(ℚ) has infinitely many components, since its image under π is contained in ℤ and meets infinitely many points of ℤ. ∎

*Remark (Weil restriction).* For K imaginary quadratic, R_{K/ℚ}X(ℚ) = X(K) and R_{K/ℚ}X(ℝ) = X(K ⊗ ℝ) = X(ℂ). So M(K,∞) is exactly Mazur's Conjecture 3 over ℚ restricted to the varieties R_{K/ℚ}X. It is a sub-statement of a false statement, so R1 does not refute it.

## 4. Proposition 4 (conditional)

**Proposition 4.** Let K be quadratic. Suppose E/ℚ is an elliptic curve with rank E(K) = rank E(ℚ) ≥ 1. Then K contains an infinite subset S ⊆ ℚ that is Diophantine in K.

*Proof.* E(ℚ) ⊆ E(K) are finitely generated groups of the same rank, so the index m = [E(K) : E(ℚ)] is finite, and mE(K) ⊆ E(ℚ). The graph of addition on E is Diophantine: in affine Weierstrass coordinates it is given by the chord–tangent formulas, together with finitely many case distinctions (equal points, opposite points, the point O). Hence the graph of P ↦ mP is Diophantine, as a chain of m additions. Define

S = {x(mP) : P ∈ E(K), mP ≠ O}.

Then S ⊆ x(E(ℚ)) ⊆ ℚ, and S is infinite because mE(K) has rank ≥ 1 and x is at most 2-to-1. ∎

Mazur–Rubin show that such an E exists for every cyclic extension of prime degree, conditional on the finiteness of Sha. This is recorded, for example, in arXiv 1008.0809. Proposition 4 is therefore CONDITIONAL. Lemma 3.1 does not rule S out in the M(K,∞) world: the closure of x(E(ℚ)) in ℝ is a finite union of intervals.

## 5. Killed

- "Mazur–Rubin–Shlapentokh (J. Number Theory 254, 2024) give 'K Diophantine in L' for fields." KILLED. Their abstract, checked, proves that O_K has a Diophantine definition over O_L, for rings of integers, under an abelian-variety stability hypothesis. It is not a statement about fields.
- "M(ℚ,∞) is refuted by R1." This is true but prior work: Cornelissen–Zahidi (2000) together with R1, and it is recorded in this repository's Mazur packages. It is included only as the K = ℚ case of Cor 3.2.
