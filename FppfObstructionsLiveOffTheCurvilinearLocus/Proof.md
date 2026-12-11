# Proofs: fppf obstructions live off the curvilinear locus

**Status: written proof, not independently audited.**

All rings are commutative with 1. A ring is *absolutely integrally closed* (AIC) if every monic polynomial of positive degree has a root. A local ring (A, 𝔪, k) is *fppf-local* if every faithfully flat finitely presented A-algebra admits an A-algebra map to A (a *retraction*, i.e. a section of the cover). For a finite free A-algebra B we write B̄ = B/𝔪B for its closed fibre.

A local Artinian k-algebra (C, 𝔫) with residue field k is *curvilinear* if its embedding dimension dim_k 𝔫/𝔫² is at most 1, equivalently C ≅ k[t]/(tᵉ) with e = dim_k C. Its Hilbert function is (1, 1, …, 1).

## 1. The curvilinear law

**Lemma 1.1.** An AIC local ring (A, 𝔪, k) is henselian, and k is algebraically closed.

*Proof.* A monic ḡ ∈ k[T] lifts to a monic g ∈ A[T]; a root of g reduces to a root of ḡ, so k is algebraically closed. For henselianity we use the criterion: A is henselian iff every monic g ∈ A[T] with g(0) ∈ 𝔪 and g′(0) ∈ A^× has a root in 𝔪 (Stacks Project, Tag 04GG). Since A is AIC, g = ∏ᵢ (T − rᵢ) with rᵢ ∈ A (divide off one root at a time). Modulo 𝔪, ḡ = ∏ (T − r̄ᵢ) has 0 as a simple root (ḡ(0) = 0, ḡ′(0) ≠ 0), so exactly one r̄ᵢ vanishes, and that rᵢ ∈ 𝔪 is a root of g. ∎

**Lemma 1.2.** Let (A, 𝔪, k) be henselian with k algebraically closed and let B be a nonzero finite free A-algebra. Then B = B₁ × ⋯ × B_s with each Bⱼ local, finite free over A of positive rank eⱼ, with residue field k, and B̄ = ∏ B̄ⱼ with B̄ⱼ local Artinian of length eⱼ.

*Proof.* A finite algebra over a henselian local ring is a finite product of local rings (Tag 04GG). Each factor Bⱼ is a direct summand of B as an A-module, hence finite projective, hence free over the local ring A; it is nonzero, so its rank is positive. The residue field of Bⱼ is finite over k, hence equal to k. Reducing mod 𝔪 gives the last statement. ∎

**Theorem 1.3 (curvilinear law).** Let A be an AIC local ring and B a nonzero finite free A-algebra, decomposed as in Lemma 1.2. If some local factor B̄ⱼ of the closed fibre is curvilinear, then B admits a retraction B → A.

*Proof.* Write C = Bⱼ, e = eⱼ, and fix an isomorphism C̄ ≅ k[t]/(tᵉ). Lift t to τ ∈ C. The elements 1, τ, …, τ^{e−1} span C̄ over k, so by Nakayama they generate the finite A-module C. Since C is free of rank e, a generating set of e elements is a basis (a surjection Aᵉ → Aᵉ of finite free modules over a commutative ring is an isomorphism). Write τᵉ = Σ_{i<e} cᵢτⁱ with cᵢ ∈ A and put g = Tᵉ − Σ cᵢTⁱ. The A-algebra map A[T]/(g) → C, T ↦ τ, sends the basis 1, T, …, T^{e−1} to a basis, so it is an isomorphism. As A is AIC, g has a root r ∈ A, and T ↦ r defines A[T]/(g) → A. Composing B → C ≅ A[T]/(g) → A gives the retraction. ∎

Contrapositive form: **if B has no retraction, every local factor of its closed fibre has embedding dimension at least 2.**

**Corollary 1.4 (small ranks and Gorenstein fibres).** Let A be AIC local and B finite free of rank n ≥ 1.
1. (n ≤ 2) B has a retraction (recovers Low, Hexagon 2612.01253, Remark 3.2).
2. If some local factor of B̄ is k itself (a reduced k-point of the fibre), B has a retraction. In particular every finite étale A-algebra of positive rank has a retraction (recovers the splitting of finite étale covers over strictly henselian rings).
3. If n ≤ 3 and B̄ is Gorenstein (for instance B syntomic, or a local complete intersection, over A), then B has a retraction.
4. If n = 3 and B has no retraction, then B is local and B̄ ≅ k[x, y]/(x, y)². (Low's counterexample has this fibre; this shows it is the only possible fibre in rank 3.)
5. If n = 4 and B has no retraction, then B is local and B̄ has Hilbert function (1, 3) or (1, 2, 1).

*Proof.* A non-curvilinear local Artinian algebra with residue field k has length ≥ 3 (Hilbert function starts 1, e with e ≥ 2). If B has no retraction, Theorem 1.3 forces every local factor to be non-curvilinear, so each factor has length ≥ 3. (1) is then immediate. (2) is the case e = 1 of Theorem 1.3, and a finite étale algebra over A with k algebraically closed has fibre kⁿ. (4) and (5): with n ≤ 5 there is room for only one factor, of length n and embedding dimension ≥ 2; length 3 forces Hilbert function (1, 2), i.e. 𝔫² = 0, so B̄ ≅ k[x,y]/(x,y)²; length 4 forces (1, 3) or (1, 2, 1). (3) A Gorenstein local Artinian algebra of embedding dimension e ≥ 2 has 𝔫² ≠ 0 (otherwise its socle would be 𝔫, of dimension e ≥ 2), so its Hilbert function is (1, e, …, ≥1) and its length is at least e + 2 ≥ 4. Hence for n ≤ 3 a Gorenstein fibre has only curvilinear local factors, and Theorem 1.3 applies (B̄ is Gorenstein iff each local factor is). Syntomic and lci algebras have complete-intersection, hence Gorenstein, fibres. ∎

**Remark 1.5 (first open syntomic case).** Low conjectures (2612.01253, Remark 3.3) that some AIC local ring is syntomic-local but not fppf-local. Corollary 1.4 shows syntomic covers of rank ≤ 3 never obstruct, and a rank-4 syntomic obstruction must be local with fibre of Hilbert function (1, 2, 1) and Gorenstein, i.e. a complete intersection k[x,y]/(F, G) with F, G ∈ 𝔫² of length 4 (in characteristic ≠ 2 this is k[x,y]/(x², y²) up to isomorphism). So any syntomic obstruction of rank 4 is a pair of conics x² = α + βx + γy + δxy, y² = α′ + β′x + γ′y + δ′xy with all eight coefficients in 𝔪 and no common A-point.

## 2. Obstructions in every rank n ≥ 3

**Binary n-ic rings.** For a binary form f = f₀xⁿ + f₁x^{n−1}y + ⋯ + fₙyⁿ over a ring R, the Nakagawa–Wood ring R_f is a commutative R-algebra, free of rank n, defined by a multiplication table with coefficients in ℤ[f₀, …, fₙ], and compatible with base change (Nakagawa 1989; Wood, *Rings and ideals parametrized by binary n-ic forms*, J. London Math. Soc. 83 (2011)). For n = 3 it is the Delone–Faddeev cubic ring used by Low. We use one input from Wood's paper:

**(W)** If f is primitive (its coefficients generate the unit ideal), then Spec R_f is canonically isomorphic, over Spec R, to the closed subscheme S_f ⊂ ℙ¹_R cut out by f. Being compatible with base change, the same holds over any scheme on which f is primitive.

For n = 3, (W) is the geometric description in Low §2 (the rank-one matrix M(ξ, η)).

**The rings A_N.** Let F be a countable field and N ≥ 4. Put B₀ = F[x₁, …, x_N] localized at (x₁, …, x_N). As in Low §3, define stages B_{j+1} = (B_j[T]/(g))_𝔫 for a monic g of positive degree and a maximal ideal 𝔫 over the maximal ideal of B_j, enumerating all monic polynomials over all stages, and set A_N = colim_j B_j.

**Lemma 2.1 (Low, Lemma 3.1, with N parameters).** A_N is an AIC local ring. Each B_j is a Noetherian local complete intersection of dimension N in which x₁, …, x_N is a regular sequence and a system of parameters.

*Proof.* Low's proof uses only that the base is regular local of dimension N with the parameters x₁, …, x_N; it applies verbatim. (Each step B → B′ is local and flat, so x₁, …, x_N stays regular and B′/(x)B′ is Artinian, giving dim B′ = N; the complete-intersection presentation lifts g to a monic polynomial over the regular ambient ring. Locality and the AIC property of the colimit follow from the enumeration.) ∎

**Theorem 2.2 (rank-n obstructions).** Let 3 ≤ n ≤ N − 1 and let f = x₁Xⁿ + x₂X^{n−1}Y + ⋯ + x_{n+1}Yⁿ, a binary n-ic over B₀ whose coefficients are the first n + 1 parameters. Then the rank-n algebra R_f ⊗ A_N has no A_N-algebra retraction. In particular:
- for every n ≥ 3 there is an AIC local ring that is not fppf-local because of a free algebra of rank exactly n;
- for every N ≥ 4 a single AIC local ring A_N carries obstructions in every rank 3, 4, …, N − 1;
- by Theorem 1.3 every local factor of the closed fibre of R_f ⊗ A_N has embedding dimension ≥ 2.

*Proof.* Suppose a retraction exists. R_f is finitely presented, so the retraction is given by finitely many elements of A_N satisfying finitely many polynomial equations, all of which hold at some stage: there is a retraction R_f ⊗ B → B for some stage B = B_j. Let I = (x₁, …, x_{n+1})B and let P be a minimal prime of I. Since B is Cohen–Macaulay and x₁, …, x_{n+1} is part of a regular sequence, every minimal prime of I has height n + 1. Put D = B_P: a Noetherian local complete intersection of dimension n + 1 ≥ 4, in which I D is primary to the maximal ideal 𝔪_D. Localizing the retraction gives a retraction R_f ⊗ D → D. Let U = Spec D ∖ {𝔪_D}.

*Step 1 (parafactoriality).* A local complete intersection of dimension ≥ 4 is parafactorial (Grothendieck, SGA 2, Exp. XI, Th. 3.13(ii)): Pic(U) = 0 and D → Γ(U, 𝒪) is an isomorphism (depth ≥ 2).

*Step 2 (a point of ℙ¹).* Every prime of U misses some coefficient of f, so f is primitive over U. By (W), the retraction restricted to U is a section of S_f ⊂ ℙ¹_U. A section U → ℙ¹_U is a line bundle L with a surjection 𝒪_U² → L; by Step 1, L ≅ 𝒪_U and the surjection is given by (w₁, w₂) ∈ Γ(U, 𝒪)² = D² with V(w₁, w₂) ∩ U = ∅. The section lies in S_f iff f(w₁, w₂) = 0 in Γ(U, 𝒪) = D.

*Step 3 (a linear factor).* Put ℓ = w₂X − w₁Y. On the open set D(w₁) ⊂ U substitute Y = (w₂X − ℓ)/w₁: then f(X, Y) = ℓ·q + Xⁿ·f(1, w₂/w₁), and f(1, w₂/w₁) = w₁^{−n} f(w₁, w₂) = 0, so f = ℓq with q a binary form of degree n − 1. Similarly on D(w₂). Since ℓ has a unit coefficient on each of these opens, it is a non-zero-divisor in the polynomial ring there (McCoy), so q is unique and the local quotients glue to a form q with coefficients in Γ(U, 𝒪) = D. The identity f = ℓq holds in Γ(U, 𝒪)[X, Y] = D[X, Y].

*Step 4 (Krull).* Write c(h) for the ideal generated by the coefficients of a form h. Then V(c(ℓ)) ∩ U = ∅.
- If c(ℓ) = (w₁, w₂) is proper, it is 𝔪_D-primary with two generators, so dim D ≤ 2 by Krull's height theorem.
- If c(ℓ) = D, then c(q) is proper: otherwise ℓ and q are both nonzero modulo 𝔪_D, and since k[X, Y] is a domain f = ℓq would be nonzero modulo 𝔪_D, contradicting c(f) ⊆ 𝔪_D. For p ∈ U, f ∉ p[X, Y] and f = ℓq give c(q) ⊄ p. So c(q) is 𝔪_D-primary with n generators, and dim D ≤ n.

Both cases contradict dim D = n + 1. The last bullet follows from Theorem 1.3. ∎

**Remark 2.3 (the threshold n ≥ 3 is forced).** For n = 2 the argument must fail, and it does: dim D = 3 < 4 and parafactoriality is not available. This matches Corollary 1.4(1). For n = 3 and N = 4 the theorem is Low's Theorem 1.1. The argument above simplifies Low's Lemma 2.2: because the linear factor comes from a point of ℙ¹, its coefficient ideal is already primary or trivial.

**Remark 2.4 (obstruction is independent of smoothability).** The closed fibre of R_f is a degeneration of étale algebras: over the generic point of Spec B₀ the discriminant of f, which equals the discriminant of R_f (Nakagawa, Wood), is nonzero, so R_f is generically étale. Restricting to a general line through the origin (over k) gives a one-parameter smoothing of the closed fibre. So fppf obstructions occur on smoothable fibres (of embedding dimension ≥ 2 by Theorem 1.3; for n = 3 the fibre is k[x,y]/(x,y)², Hilbert function (1, 2)). Whether non-smoothable fibres, such as the Hilbert function (1, d, 3) algebras of Hexagon 2612.01258 for d ≥ 14, also carry obstructions is open.

## 3. What the law does not give

- **Integral AIC local rings are fppf-local** (Schröer, *Points in the fppf topology*, 2017, Prop. 4.2) is a different mechanism (normality plus an algebraically closed fraction field). Theorem 1.3 does not imply it, and it does not imply Theorem 1.3. In particular Low's ring and every A_N are not domains.
- The converse of Theorem 1.3 is false: a non-curvilinear fibre need not obstruct. For example A[x, y]/(x², y²) has fibre k[x,y]/(x²,y²) and retracts by x, y ↦ 0.
