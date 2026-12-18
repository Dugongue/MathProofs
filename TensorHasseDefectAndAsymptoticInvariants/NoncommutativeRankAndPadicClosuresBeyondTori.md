# Noncommutative versus commutative rank, and p-adic closures beyond tori

## Headline

**Theorem A.** For every linear space 𝒜 of matrices over an infinite field, ncr(𝒜) ≤ cr(𝒜) + f(⌊cr(𝒜)/2⌋). Here f(r) is the largest noncommutative rank of a space of commutative rank at most r. Consequently

  ncr(𝒜) ≤ 2·cr(𝒜) − s₂(cr(𝒜)),

where s₂ is the binary digit sum. The exact values are f(1), f(2), f(3), f(4), f(6), f(7) = 1, 3, 4, 6, 10, 11.

Under the weak p-adic Schanuel theorem of [LG], this gives an exact answer for Poonen's question on every commutative linear algebraic group over Q: the largest predicted dimension d compatible with a closure of dimension δ is exactly f(δ). So d = 2·dim Γ̄ never occurs, and d = dim Γ̄ is forced when dim Γ̄ ≤ 1.

Separately, and unconditionally, ⌈d/2⌉ ≤ dim Γ̄ now holds for all commutative linear groups, including vector-group factors. Abelian varieties get a noncommutative-rank formula for d and unconditional counterexamples to Poonen's Question 3.3.


## Results

| # | Statement | Status |
|---|---|---|
| 1 | ncr ≤ cr + f(⌊cr/2⌋); hence ncr ≤ 2cr − s₂(cr) (Theorem A) | PROVED |
| 2 | f(0..4) = 0,1,3,4,6; f(6) = 10; f(7) = 11; 7 ≤ f(5) ≤ 8; 13 ≤ f(8) ≤ 14 | PROVED (f(6) uses the Derksen–Makam theorem) |
| 3 | ⌈d/2⌉ ≤ dim Γ̄ ≤ d for every commutative linear algebraic group over Q. Also dim Γ̄ ≥ ⌈d/2⌉ for every commutative G whose abelian-quotient image of Γ is p-adically free (e.g. of rank ≤ 1) | PROVED |
| 4 | For linear G over Q, max{d(Γ) : dim Γ̄ = δ} = f(δ). So d ≤ 2δ − s₂(δ), ratio 2 is never attained, and dim Γ̄ ≤ 1 forces d = dim Γ̄ | CONDITIONAL on [LG] Thm 1.1 |
| 5 | Split tori over Q: (d, dim Γ̄) = (2, 1) occurs iff the logarithmic p-adic four exponentials conjecture fails for rational p-adic units | PROVED (equivalence) |
| 6 | Abelian varieties whose geometric simple factors have End = Z: d = ncr of an explicit inflated matrix space, d is computable, and dim Γ̄ is the rank of a specialisation of that space, so dim Γ̄ ≤ cr | PROVED |
| 7 | E/Q non-CM of rank ρ ≥ 3, k = ⌊(ρ−1)/2⌋: there is Γ ⊆ E^m(Q) with d = C(2k+1,k) and dim Γ̄ = C(2k,k) at every p. For example 5077a1 gives d = 3 and dim Γ̄ = 2, so Question 3.3 fails for abelian varieties. Q3.3 holds for Γ ⊆ E^n(Q) when ρ ≤ 1. For ρ = 2 it holds unless a ratio of two p-adic elliptic logarithms is an irrational algebraic number | PROVED |
| 8 | Γ ⊆ E^n(Q): under a p-adic Waldschmidt–Masser bound with constant c for elliptic logarithms, dim Γ̄ ≥ ⌈c·d⌉. Under algebraic independence of p-adic elliptic logarithms, dim Γ̄ = cr and d ≤ 2·dim Γ̄ − s₂(dim Γ̄) | CONDITIONAL (hypotheses [pWM_E(c)] and [pS_E] stated below; neither is known to us to be proved) |
| 9 | Unit groups (Leopoldt) have cr = ncr = rank, so Theorem A cannot improve the half-rank Leopoldt bound. No consequence for SignedRayGenerators | PROVED (negative) |

## Sources used

- B. Poonen, *The p-adic closure of a subgroup of rational points on a commutative algebraic group* (2007): axioms (1)–(3), Corollary 3.2, Proposition 4.1, Proposition 5.2, Question 3.3.
- The repository note TensorLocalGlobalAndPadicClosures, file "p-adic closures of subgroups of tori". It contains Theorem 1 (descent of d to Q̄), Theorem 2 (d = ncr for linear groups), Proposition 3 (dim Γ̄ is a specialisation rank), Theorem 4 (⌈d/2⌉ ≤ dim Γ̄ for tori), Theorem 7 (under [LG], dim Γ̄ = cr and every rational space is realised), and Lemma 7.1. These are cited below as "R1-Thm n". I rechecked the steps used and found no error.
- The repository note ExteriorPowersRefutePoonenQuestionThreeThree, §§1–2.
- H. Derksen, V. Makam, *On non-commutative rank and tensor rank*, arXiv 1606.06701. Their ratio theorem in the introduction (for e_i∧ on Λ^p K^{2p+1}, ncr = C(2p+1,p) and cr = C(2p,p), characteristic 0) and their proposition that ncr < 2cr.
- M. Fortin, C. Reutenauer, Sém. Lothar. Combin. 52 (2004): the shrunk-subspace formula for ncr.
- S. Dasgupta, arXiv 2303.02037, Thm 5.1 (p-adic Waldschmidt–Masser) and Conj. 4.4.
- "Arithmetic Tensor Geometry Done Right", Ch. 14, Cited result 14.1 (= [LG] Thm 1.1, weak p-adic Schanuel). This is announced, not established, so results that use it are labelled CONDITIONAL.

## Notation

- F is an infinite field. 𝒜 ⊆ Hom_F(Y, Z) is a linear space of maps between finite-dimensional spaces.
- cr(𝒜) = max_{A∈𝒜} rank A.
- ncr(𝒜) = min_{U ⊆ Y} (dim Y − dim U + dim 𝒜U), where 𝒜U = Σ_{A∈𝒜} A(U). This is the Fortin–Reutenauer shrunk-subspace formula. We use it as the definition, so no skew field is needed.
- f(r) := max{ncr(𝒜) : cr(𝒜) ≤ r}, over all sizes. It is finite (≤ 2r by R1-Lemma 7.1) and nondecreasing, with f(0) = 0.
- s₂(r) is the number of ones in the binary expansion of r.
- "Generic A ∈ 𝒜" means A in a nonempty Zariski-open subset of the affine space 𝒜. Finitely many such conditions can be imposed together, because 𝒜 is irreducible and F is infinite.

---

## 1. Theorem A (PROVED)

**Lemma 1.1 (block structure).** Let cr(𝒜) = r ≥ 1 and B ∈ 𝒜 with rank B = r. Put K = ker B and Z₁ = im B, and choose complements Y = Y₁ ⊕ K and Z = Z₁ ⊕ Z₂, so that B₁ := B|_{Y₁}: Y₁ → Z₁ is an isomorphism. Write every A ∈ 𝒜 in blocks: A₁₁: Y₁→Z₁, A₁₂: K→Z₁, A₂₁: Y₁→Z₂, A₂₂: K→Z₂. Then for every A ∈ 𝒜:
- A₂₂ = 0;
- A₂₁ (B₁^{-1}A₁₁)^j B₁^{-1} A₁₂ = 0 for all j ≥ 0.

*Proof.*
- For each t ∈ F, B + tA ∈ 𝒜, so rank(B + tA) ≤ r.
- det(B₁ + tA₁₁) is a polynomial in t that is nonzero at t = 0. So for all but finitely many t, B₁ + tA₁₁ is invertible. For those t the Schur complement formula gives rank(B + tA) = r + rank(S(t)), where S(t) = tA₂₂ − t²A₂₁(B₁ + tA₁₁)^{-1}A₁₂.
- So S(t) = 0 for infinitely many t. S is a rational function of t, so it vanishes identically.
- Divide by t and expand (B₁ + tA₁₁)^{-1} = Σ_j (−t)^j (B₁^{-1}A₁₁)^j B₁^{-1} as a power series at t = 0. Every coefficient vanishes: the constant term gives A₂₂ = 0, and the coefficient of t^{j+1} gives the second claim. ∎

Write 𝒜₁₂ = {A₁₂ : A∈𝒜} ⊆ Hom(K, Z₁) and 𝒜₂₁ = {A₂₁ : A∈𝒜} ⊆ Hom(Y₁, Z₂). Let c₁₂ = cr(𝒜₁₂) and c₂₁ = cr(𝒜₂₁).

**Lemma 1.2.**
- (a) c₁₂ + c₂₁ ≤ r.
- (b) ncr(𝒜) ≤ r + ncr(𝒜₁₂).
- (c) ncr(𝒜) ≤ r + ncr(𝒜₂₁).

*Proof.*
- (a) Take A generic, so that rank A₁₂ = c₁₂ and rank A₂₁ = c₂₁. By Lemma 1.1 with j = 0, B₁^{-1}(im A₁₂) ⊆ ker A₂₁ ⊆ Y₁. Hence c₁₂ ≤ r − c₂₁.
- (b) Let U ⊆ K. Since A₂₂ = 0, 𝒜U = 𝒜₁₂U. So dim Y − dim U + dim 𝒜U = r + (dim K − dim U + dim 𝒜₁₂U). Minimise over U ⊆ K.
- (c) Let U = U₁ ⊕ K with U₁ ⊆ Y₁. Then A(U) ⊆ Z₁ + A₂₁(U₁), so dim 𝒜U ≤ r + dim 𝒜₂₁U₁. The shrunk-subspace value is therefore at most (r − dim U₁ + dim 𝒜₂₁U₁) + r. Minimise over U₁. ∎

**Theorem A.** f(r) ≤ r + f(⌊r/2⌋) for r ≥ 1. Hence f(r) ≤ Σ_{i≥0} ⌊r/2^i⌋ = 2r − s₂(r), and every space satisfies

  ncr(𝒜) ≤ 2 cr(𝒜) − s₂(cr(𝒜)).

In particular ncr(𝒜) = 2cr(𝒜) only when 𝒜 = 0.

*Proof.*
- Let cr(𝒜) = r ≥ 1. By Lemma 1.2(b),(c), ncr(𝒜) ≤ r + min(f(c₁₂), f(c₂₁)).
- By (a), min(c₁₂, c₂₁) ≤ ⌊r/2⌋. Since f is nondecreasing, min(f(c₁₂), f(c₂₁)) ≤ f(⌊r/2⌋).
- Iterating from f(0) = 0 gives the sum. The identity Σ_{i≥0}⌊r/2^i⌋ = 2r − s₂(r) is Legendre's. ∎

*Remark.* Derksen and Makam (arXiv 1606.06701, proof of their Proposition "<2") proved ncr < 2cr by a minimal-counterexample version of the same block structure (Flanders' lemma). Theorem A turns that into a recursion with a quantitative loss.

## 2. Exact small values (PROVED)

**Lower bounds.**
- Direct sums: the space 𝒜 ⊕ 𝒜′ = {diag(A, A′)}, with independent parameters, has cr = cr(𝒜) + cr(𝒜′) and ncr = ncr(𝒜) + ncr(𝒜′). Hence f(a + b) ≥ f(a) + f(b).
  - cr is additive because generic elements of the two factors can be chosen simultaneously.
  - For ncr, "≤" comes from U = U₁ ⊕ U₂. For "≥", let p₁, p₂ be the projections of U ⊆ Y ⊕ Y′. Then (𝒜⊕𝒜′)U = 𝒜p₁U ⊕ 𝒜′p₂U, because diag(A,0) and diag(0,A′) both lie in the space, and dim U ≤ dim p₁U + dim p₂U. So the shrunk-subspace value of U is at least the sum of the values of p₁U and p₂U.
- The 3×3 skew-symmetric space (e_i∧ on F³ → Λ²F³) has cr 2 and ncr 3.
- Derksen–Makam: e_i∧ on Λ²F⁵ → Λ³F⁵ has cr = C(4,2) = 6 and ncr = 10, in characteristic 0. The repository note ExteriorPowersRefutePoonenQuestionThreeThree §2 proves ncr = 10 over Q independently.
- So f(1) ≥ 1, f(2) ≥ 3, f(3) ≥ 4, f(4) ≥ 6, f(5) ≥ 7, f(6) ≥ 10, f(7) ≥ 11, f(8) ≥ 13.

**Upper bounds from Theorem A.** f(1) ≤ 1, f(2) ≤ 3, f(3) ≤ 4, f(5) ≤ 5 + f(2) = 8, f(6) ≤ 6 + f(3) = 10, f(7) ≤ 7 + f(3) = 11.

**Lemma 2.1 (rank one).** A nonzero space of maps of rank ≤ 1 either has all images in one fixed line, or all kernels equal to one fixed hyperplane.

*Proof.*
- Fix C = u⊗α ≠ 0. A map v⊗β with v ∉ Fu and β ∉ Fα would give a sum of rank 2. So every element has image in Fu or row in Fα.
- If v⊗α′ (v ∉ Fu) and u⊗β (β ∉ Fα) both lie in the space, their sum has rank 2. ∎

**Lemma 2.2 (rank two, ncr three).** Let 𝒞 ⊆ Hom(P, Q) have cr 2 and ncr 3. Then:
- (a) no nonzero n ∈ Q lies in im C for all generic C;
- (b) the common kernel ∩_{C∈𝒞} ker C has codimension ≤ 3 in P.

*Proof of (a).*
- Let π: Q → Q/Fn. If n ∈ im C on a dense open set, then rank πC ≤ 1 there, hence everywhere, since rank ≤ 1 is a closed condition. So cr(π𝒞) ≤ 1, and ncr(π𝒞) ≤ f(1) = 1.
- But dim π(𝒞U) ≥ dim 𝒞U − 1 for every U, so ncr(π𝒞) ≥ ncr(𝒞) − 1 = 2. Contradiction.

*Proof of (b).*
- Apply Lemma 1.1 to 𝒞 with a rank-2 element C₀. Identify P₁ with Q₁ through C₀, and let K′ = ker C₀.
- By Lemma 1.2, 3 ≤ 2 + min(ncr 𝒞₁₂, ncr 𝒞₂₁) and c₁₂ + c₂₁ ≤ 2. So both block spaces are nonzero of rank exactly 1. Apply Lemma 2.1 to each.
- *Case (ii): C₁₂ = q(C)⊗ω₀ with ω₀ ∈ K′* fixed.* Every C kills ker ω₀, because C₂₂ = 0. That subspace has codimension ≤ 2 + 1 in P. Done.
- *Case (i): C₁₂ = ℓ₀⊗α(C) with ℓ₀ fixed.* Lemma 1.1 gives C₂₁C₁₁^jℓ₀ · α(C) = 0 identically. Since α ≢ 0 and polynomial functions on 𝒞 form a domain, C₂₁C₁₁^jℓ₀ ≡ 0 for all j.
  - With j = 0, C₂₁ kills ℓ₀. A rank-≤1 map from the 2-dimensional P₁ killing ℓ₀ has the form q′(C)⊗ω′, with ω′ the fixed functional of kernel Fℓ₀. This holds whether 𝒞₂₁ is of type (i) or (ii) in Lemma 2.1.
  - With j = 1, q′(C)·ω′(C₁₁ℓ₀) ≡ 0. Since q′ ≢ 0, C₁₁ℓ₀ ∈ Fℓ₀ for every C.
  - Take U = K′ ⊕ Fℓ₀. Then 𝒞U ⊆ Fℓ₀, and the shrunk-subspace value is (2 + dim K′) − (dim K′ + 1) + 1 = 2 < 3. Contradiction. So only case (ii) occurs. ∎

**Theorem 2.3.** f(4) = 6. Hence f(0..4) = 0,1,3,4,6, f(6) = 10, f(7) = 11, 7 ≤ f(5) ≤ 8, 13 ≤ f(8) ≤ 8 + f(4) = 14, and f(2^m) ≤ 2^{m+1} − 2 for m ≥ 2.

*Proof.*
- Suppose cr(𝒜) = 4 and ncr(𝒜) ≥ 7, and use the notation of Lemma 1.1.
- Lemma 1.2 gives min(ncr 𝒜₁₂, ncr 𝒜₂₁) ≥ 3 and c₁₂ + c₂₁ ≤ 4.
- f(1) = 1 forces c₁₂, c₂₁ ≥ 2. So c₁₂ = c₂₁ = 2, and f(2) = 3 forces ncr 𝒜₁₂ = ncr 𝒜₂₁ = 3.
- For generic A, B₁^{-1}im A₁₂ ⊆ ker A₂₁ inside the 4-dimensional Y₁, and both are 2-dimensional, so they are equal.
- By Lemma 2.2(b) for 𝒜₂₁ ⊆ Hom(Y₁, Z₂), the common kernel N₁ ⊆ Y₁ is nonzero. Then B₁N₁ ⊆ im A₁₂ for every generic A, which contradicts Lemma 2.2(a) for 𝒜₁₂.
- So f(4) ≤ 6, and skew₃ ⊕ skew₃ gives equality. The remaining values follow from Theorem A's recursion with this base. ∎

## 3. Half bound for all commutative linear groups (PROVED)

This answers Open Question 3 of the round-one note in TensorLocalGlobalAndPadicClosures.

**Theorem 3.1.** Let G be a commutative linear algebraic group over Q and Γ ⊆ G(Q)_f finitely generated. Then ⌈d(G,Γ)/2⌉ ≤ dim Γ̄ ≤ d(G,Γ). More precisely, after replacing Γ by Γ ∩ G°(Q) and writing G° = T × U (U ≅ G_a^n, since we are in characteristic 0), put Γ₀ = Γ ∩ T(Q) and a = rk(Γ/Γ₀). Then

  d ≤ d(T,Γ₀) + a and dim Γ̄ ≥ dim Γ̄₀ + a ≥ ⌈d(T,Γ₀)/2⌉ + a.

*Proof.*
- The reduction to G° uses Poonen Prop. 4.1(iv) and axiom (1).
- Γ/Γ₀ ≅ u(Γ) ⊆ Q^n is free of rank a, so Γ = Γ₀ ⊕ Γ₁ with rk Γ₁ = a.
- *The bound on d.* By Poonen 4.1(vii) and axiom (2), d(Γ) ≤ d(G,Γ₀) + d(G,Γ₁) ≤ d(G,Γ₀) + a. Axiom (1) gives d(G,Γ₀) = d(T,Γ₀).
- *The bound on dim Γ̄.* The Q_p-span S of log Γ ⊆ Lie T ⊕ Q_p^n contains the span of log Γ₀, which lies in Lie T. Its projection to Q_p^n is the Q_p-span of u(Γ) ⊆ Q^n. Rational vectors that are Q-independent stay Q_p-independent, so that projection has dimension a. Hence dim S ≥ dim Γ̄₀ + a.
- Γ₀ ⊆ T(Q)_f, because an element of T(Q_p) lying in a compact subgroup of G(Q_p) generates a relatively compact subgroup of the closed subgroup T(Q_p). So R1-Thm 4 gives dim Γ̄₀ ≥ ⌈d(T,Γ₀)/2⌉.
- Finally ⌈d_T/2⌉ + a ≥ ⌈(d_T + a)/2⌉ ≥ ⌈d/2⌉. ∎

**Corollary 3.2.** Let G be any connected commutative group scheme over Q, L its maximal connected linear subgroup, π: G → A = G/L, and Γ ⊆ G(Q)_f. Put ρ_A = rk πΓ and δ_A = dim of the closure of πΓ in A(Q_p). Then

  dim Γ̄ ≥ ⌈d/2⌉ − (ρ_A − δ_A).

In particular ⌈d/2⌉ ≤ dim Γ̄ whenever the points of πΓ are p-adically independent (δ_A = ρ_A), e.g. whenever ρ_A ≤ 1 (Poonen 4.1(viii)). This covers semiabelian varieties with such Γ.

*Proof.*
- dπ maps span(log Γ) onto span(log πΓ), and its kernel part contains span(log Γ_L), where Γ_L = Γ ∩ L(Q). So dim Γ̄ ≥ dim Γ̄_L + δ_A.
- As in Theorem 3.1, d ≤ d(L,Γ_L) + ρ_A.
- Γ_L ⊆ L(Q)_f by the argument in Theorem 3.1. Take Γ₁ ⊆ Γ free of rank ρ_A mapping onto a finite-index subgroup of πΓ. Then Γ_L + Γ₁ has finite index in Γ, so Poonen 4.1(iv), (vii) and axioms (1), (2) give d ≤ d(L,Γ_L) + ρ_A.
- Theorem 3.1 for L gives dim Γ̄_L ≥ d(L,Γ_L)/2 ≥ (d − ρ_A)/2.
- Hence dim Γ̄ + (ρ_A − δ_A) ≥ (d + ρ_A)/2 ≥ d/2. The left side is an integer, so dim Γ̄ ≥ ⌈d/2⌉ − (ρ_A − δ_A). ∎

## 4. The exact conditional profile (CONDITIONAL on [LG] Thm 1.1)

**Theorem 4.1.** Assume [LG] Thm 1.1 (textbook Cited result 14.1). For δ ≥ 0, over all commutative linear algebraic groups G over Q and all finitely generated Γ ⊆ G(Q)_f with dim Γ̄ = δ, the maximum of d(G,Γ) is exactly f(δ), and it is attained by split tori with rational generators. Hence:
- (i) d ≤ 2 dim Γ̄ − s₂(dim Γ̄); d = 2 dim Γ̄ only for Γ torsion;
- (ii) Question 3.3 holds whenever dim Γ̄ ≤ 1;
- (iii) the largest possible d is 3, 4, 6, 10, 11 for dim Γ̄ = 2, 3, 4, 6, 7;
- (iv) d/dim Γ̄ < 2 always, with supremum 2.

*Proof.*
- R1-Thm 7 gives dim Γ̄ = cr(𝒜_Γ), and R1-Thm 2 gives d = ncr(𝒜_Γ). So d ≤ f(dim Γ̄).
- Attainment: let 𝒜 achieve f(δ) with cr(𝒜) ≤ δ. If cr(𝒜) = c < δ, then 𝒜 ⊕ (1×1 identity)^{δ−c} has cr δ and ncr f(δ) + δ − c > f(δ), contradicting the definition of f. So cr(𝒜) = δ.
- R1-Thm 7(ii) realises 𝒜 as 𝒜_Γ for Γ ⊆ G_m^n(Q) generated by products of primes ≠ p.
- (i)–(iii) follow from Theorems A and 2.3. (iv) also uses the Derksen–Makam family. ∎

## 5. Exact attainment for tori is a four-exponentials problem (PROVED)

**Theorem 5.1.** Fix p. The following are equivalent:
- (a) there are a split torus T over Q and Γ ⊆ T(Q)_f with d(T,Γ) = 2 and dim Γ̄ = 1;
- (b) there are positive rationals a, b, c, e, all p-adic units, such that the matrix M = [[log_p a, log_p b], [log_p c, log_p e]] has rank 1, Q-linearly independent rows, and Q-linearly independent columns. That is, the logarithmic p-adic four exponentials conjecture fails for rational p-adic units.

*Proof of (b) ⇒ (a).*
- Let Γ ⊆ G_m²(Q) be generated by γ₁ = (a, c) and γ₂ = (b, e). The columns of M are Q-independent, so γ₁ and γ₂ are independent modulo torsion. M is the log matrix, so by R1-Prop 3, dim Γ̄ = rank M = 1.
- If d ≤ 1, then ncr(𝒜_Γ) ≤ 1 by R1-Thm 2. So either 𝒜_Γ maps Γ_Q into one rational line, which makes the rows of M Q-dependent, or a nonzero x ∈ Γ_Q is killed by all of 𝒜_Γ, which makes the columns Q-dependent. Both are excluded, so d = 2.

*Proof of (a) ⇒ (b).*
- By R1-Thm 2 and the full-subspace property (F′), there are rational changes of basis and a 2×2 compression 𝒜₂ with ncr 2. Its λ-evaluation M₂ has rank ≤ dim Γ̄ = 1, and rank ≥ 1 by R1-Thm 4.
- For a split torus with rational points, the entries of M₂ are Q-combinations of log_p of rational p-adic units. Scaling rows by integers makes each entry a single log_p of a rational p-adic unit, and changes neither the rank nor the independence of rows and columns.
- A rational dependence among rows or columns of M₂ would lift to every A_k, because λ is injective (R1-Prop 3). That would create a zero block of size 1×2 or 2×1, contradicting ncr(𝒜₂) = 2. ∎

So exact attainment of the factor 2 in R1-Thm 4 is already open in its smallest case, unconditionally. It is equivalent to a case of the p-adic four exponentials conjecture. For general d = 2δ > 0, attainment contradicts Dasgupta's p-adic structural rank conjecture (Conj. 4.4). That conjecture gives dim Γ̄ = cr(𝒜_Γ), and then Theorem A gives d ≤ 2cr − s₂(cr) < 2δ.

## 6. Abelian varieties: d as a noncommutative rank (PROVED)

**Setting.** A is an abelian variety over Q and Γ ⊆ A(Q) is finitely generated (A(Q_p)_f = A(Q_p)). Assume A_{Q̄} is isogenous to Π_{i} A_i^{n_i}, with A_i simple, pairwise non-isogenous, End_{Q̄}(A_i) = Z, and dim A_i = g_i. Fix an isogeny ψ defined over a number field L ⊂ Q̄.
- Put V_i = Q-span in A_i(Q̄) ⊗ Q of all coordinates of ψ(γ), γ ∈ Γ, with basis v_{i1}, …, v_{iρ_i}.
- Write the i-th block of ψ(γ) ⊗ 1 as Σ_k A_{ik}(γ) ⊗ v_{ik}, with A_{ik} ∈ Hom(Γ_Q, Q^{n_i}).
- The **inflated space** 𝒜′_Γ ⊆ Hom(Γ_Q, ⊕_i Q^{n_i} ⊗ Q^{g_i}) is spanned by the maps x ↦ (A_{ik}x) ⊗ e_j placed in block i, for 1 ≤ j ≤ g_i.

**Theorem 6.1.**
- (a) d(A, Γ) = ncr(𝒜′_Γ).
- (b) dim Γ̄ = rank_{C_p} of 𝒜′_Γ specialised at x_{ikj} = ℓ_{ikj}, the j-th coordinate of log_{A_i}(v_{ik}) in a fixed basis of Lie A_{i,F} (F/Q_p finite, containing the completion of L). Hence dim Γ̄ ≤ cr(𝒜′_Γ).
- (c) d is computable from A and generators of Γ.

*Proof of (a).*
- R1-Thm 1 gives d over Q = d over Q̄. d over Q̄ is unchanged under ψ: subgroups correspond with the same dimension, and ranks agree up to finite index, as in Poonen 4.1(iii).
- Connected subgroups of Π A_i^{n_i} are abelian subvarieties B. Since Hom(A_i, A_j) = 0 for i ≠ j, B = Π B_i with B_i ⊆ A_i^{n_i}. Since End A_i = Z, B_i = M_i(A_i^{w_i}) for an integer matrix M_i whose column space is a rational subspace W_i ⊆ Q^{n_i}, and dim B_i = g_i dim W_i.
- B_i(Q̄) ⊗ Q = W_i ⊗ V_i inside Q^{n_i} ⊗ V_i. Hence a multiple of γ lies in B iff A_{ik}x ∈ W_i for all i, k, where x is the class of γ. So rk(Γ ∩ B) = dim U_W with U_W = {x : A_{ik}x ∈ W_i ∀ i,k}.
- Therefore d = min_W [Σ_i g_i dim W_i + dim Γ_Q − dim U_W].
- Also 𝒜′U = ⊕_i (Σ_k A_{ik}U) ⊗ Q^{g_i}, so ncr(𝒜′) = min_U [dim Γ_Q − dim U + Σ_i g_i dim Σ_k A_{ik}U].
- The two minima agree: given U, take W_i = Σ_k A_{ik}U, so that U ⊆ U_W; given W, take U = U_W, so that Σ_k A_{ik}U_W ⊆ W_i.

*Proof of (b).*
- dim Γ̄ is the Q_p-dimension of the span of log Γ (Poonen §1.3). It is unchanged by passing to F and by the Lie-algebra isomorphism dψ.
- log is a homomorphism on A_i(F), so the (i, a, j) coordinate of log ψ(γ) is Σ_k (A_{ik}x)_a ℓ_{ikj}. That is the specialised matrix applied to x.

*Proof of (c).*
- The isogeny decomposition over Q̄ is effective by the Masser–Wüstholz isogeny estimates.
- The relation lattice of finitely many points, which gives the V_i and the A_{ik}, is effective by Masser's bound for linear relations on commutative algebraic groups.
- ncr is computable (Ivanyos–Qiao–Subrahmanyam). ∎

For A = E^n with E non-CM, g = 1 and 𝒜′_Γ = 𝒜_Γ is the same kind of space as for tori, with V = E(Q) ⊗ Q in place of the multiplicative group.

## 7. Unconditional statements for E^n (PROVED)

**Theorem 7.1.** Let E/Q be an elliptic curve without CM, with Mordell–Weil rank ρ.
- (a) If ρ ≥ 3 and k = ⌊(ρ−1)/2⌋, there is a finitely generated Γ ⊆ E^m(Q), with m = C(2k+1,k), such that d(E^m, Γ) = C(2k+1,k) and dim Γ̄ = C(2k,k) for every prime p. For ρ = 3 this gives d = 3 and dim Γ̄ = 2, so Poonen's Question 3.3 fails for abelian varieties. An example is E = 5077a1: y² + y = x³ − 7x + 6, of rank 3. It has no CM because its conductor 5077 is prime, so it has multiplicative reduction and non-integral j.
- (b) If ρ ≤ 1, then dim Γ̄ = d for every Γ ⊆ E^n(Q).
- (c) If ρ = 2, then dim Γ̄ = d for every Γ ⊆ E^n(Q), unless log_E(P₁)/log_E(P₂) is an irrational algebraic number, where P₁, P₂ is a basis of E(Q) ⊗ Q.

*Proof.*
- *Injectivity.* ker(log_E) on E(Q_p) is the torsion. So λ: E(Q) ⊗ Q → Q_p, P ↦ log_E P, is injective, and in particular λ ≠ 0 when ρ ≥ 1.
- *(a), construction.* Choose independent P₁, …, P_{2k+1} ∈ E(Q). Let A_i be the matrix of e_i∧ : Λ^kQ^{2k+1} → Λ^{k+1}Q^{2k+1}. Let Γ be generated by the points whose a-th coordinate is Σ_i (A_i)_{a,col} P_i, one for each column.
- *(a), d.* By Theorem 6.1(a), d = ncr(span A_i) = C(2k+1,k). This is Derksen–Makam, or §2 of the repository note ExteriorPowersRefutePoonenQuestionThreeThree.
- *(a), dim Γ̄.* By 6.1(b), dim Γ̄ = rank(v∧) with v = (log_E P_i)_i ≠ 0. For any nonzero v, v∧ on Λ^k has kernel v∧Λ^{k−1}, so its rank is C(2k+1,k) − C(2k,k−1) = C(2k,k).
- *(b).* 𝒜 is spanned by one matrix A₁ (or is 0). So cr = ncr = rank A₁, and the specialisation λ(P₁)A₁ has the same rank.
- *(c).* 𝒜 is a pencil, and pencils have ncr = cr: each Kronecker block has equal commutative and noncommutative rank, and both ranks are additive and invariant under extension to Q̄.
  - The rank of λ₁A₁ + λ₂A₂ is below cr only when (λ₁ : λ₂) is a common zero of the cr-minors. Such zeros are roots of a nonzero rational binary form, hence algebraic.
  - λ₁/λ₂ ∉ Q by injectivity. So only irrational algebraic ratios can lower the rank. ∎

*Remark.* Theorem 7.1(a) with the largest known Mordell–Weil ranks gives ratios d/dim Γ̄ up to (2k+1)/(k+1) for the corresponding k. If ranks over Q are unbounded, the ratio approaches 2, as for tori. We have not certified that any specific high-rank record curve has no CM, so we state only the ρ = 3 example.

## 8. What a full answer for abelian varieties needs (CONDITIONAL)

Both hypotheses concern E non-CM over Q and the Q-space Λ_p^E = λ(E(Q) ⊗ Q) ⊂ Q_p.

- **[pWM_E(c)]** (p-adic Waldschmidt–Masser for elliptic logarithms, constant c ∈ (0, 1/2]). If M ∈ M_s(Λ_p^E) has rank < c·s, then there are P, Q ∈ GL_s(Q) such that PMQ has a zero block of size m′×n′ with m′ + n′ > s.
- **[pS_E]** (weak p-adic elliptic Schanuel). If P₁, …, P_ρ ∈ E(Q) are independent, then log_E P₁, …, log_E P_ρ are algebraically independent over Q̄.

**Theorem 8.1.** Let Γ ⊆ E^n(Q).
- (a) Under [pWM_E(c)], dim Γ̄ ≥ ⌈c·d⌉.
- (b) Under [pS_E], dim Γ̄ = cr(𝒜_Γ). Hence d ≤ 2 dim Γ̄ − s₂(dim Γ̄), d ≤ f(dim Γ̄), and ratio 2 is never attained.

*Proof.*
- (a) This is the proof of R1-Thm 4, word for word, with λ = log_E. λ is injective (Theorem 7.1), so a structural zero block of the evaluation lifts to every A_k, which contradicts ncr of the full s×s compression.
- (b) Algebraic independence makes the specialisation generic, so dim Γ̄ = cr. Then apply Theorems 6.1(a), A and 2.3. ∎

*Status of the inputs, as far as we know.*
- The complex analogue of (a) follows from Waldschmidt's linear subgroup theorem, but with elliptic factors weighted differently, so the complex constant for elliptic logarithms is not 1/2.
- The p-adic analytic subgroup theorem in Wüstholz's generality is not available to us. We do not claim that any c > 0 is proved p-adically for non-CM curves.
- [pS_E] is open. It is not covered by [LG], which concerns logarithms of algebraic numbers only.
- So the lower half of Poonen's question for abelian varieties stays OPEN. Its exact transcendence input is [pWM_E(1/2)]. The upper half, d ≤ f(dim Γ̄), is CONDITIONAL on [pS_E].

## 9. Leopoldt and Gross–Kuz'min (PROVED, negative)

**Proposition 9.1.** Let K be a number field with unit rank r, and let 𝒜 be the matrix space of O_K^× in Res_{K/Q} G_m. Then cr(𝒜) = ncr(𝒜) = r.

*Proof.*
- ncr = d = r by R1-Thm 2 and Poonen Prop. 5.2(c).
- Specialise the variables at x_k = log|c_k|_∞, where the c_k form a basis of V. This gives the archimedean regulator matrix (log|σ u_j|), of rank r by Dirichlet. So cr ≥ r, and cr ≤ ncr. ∎

So the gap between commutative and noncommutative rank, which drives Theorems A and 4.1, is absent for unit groups. The unconditional Leopoldt bound stays at p-adic rank ≥ ⌈r/2⌉ (R1-Cor 4.1, Waldschmidt). It is not improved here. The same applies to the Gross–Kuz'min matrices, whose archimedean counterparts also have full rank.

The repository note SignedRayGenerators does not use the Leopoldt defect in its proofs: its infinite defect comes from local unit ranks. We found no consequence there.

## What is new relative to the sources

1. Theorem A: the recursion f(r) ≤ r + f(⌊r/2⌋) and the bound ncr ≤ 2cr − s₂(cr). Derksen–Makam had only ncr < 2cr.
2. The exact values f(4) = 6, f(6) = 10, f(7) = 11, and the structure lemma for rank-2/ncr-3 spaces proved without the Atkinson classification.
3. Theorem 3.1: the unconditional ⌈d/2⌉ bound for all commutative linear groups (round-one open question 3), and Corollary 3.2 beyond linear groups.
4. Theorem 4.1: under [LG], the exact profile max d = f(dim Γ̄) of Poonen's question for linear groups, with exact small values.
5. Theorem 5.1: exact attainment of the factor 2 for tori is equivalent, in its first case, to a case of the p-adic four exponentials conjecture.
6. Theorem 6.1: d = ncr for abelian varieties with End = Z factors, the specialisation formula for dim Γ̄, and computability of d.
7. Theorem 7.1: unconditional counterexamples to Poonen's Q3.3 for abelian varieties (5077a1: 3 versus 2), and the unconditional positive cases ρ ≤ 1 and (essentially) ρ = 2.
8. Theorem 8.1: the precise transcendence inputs for the abelian case.
9. Proposition 9.1: an explanation of why noncommutative-rank methods cannot improve the Leopoldt half-rank bound.

## Enumeration-only data

These are sanity checks, not proofs. The program is check.cpp in this folder (`g++ -O2 -std=c++17`, runs in under one second). It works modulo 2^61−1, computing cr by random substitution and ncr as the blow-up rank divided by d = n − 1 (Derksen–Makam regularity). cr12 and cr21 are taken at a random pair (B, A).

| space | size | cr | ncr | 2cr − s₂(cr) | cr12 | cr21 |
|---|---|---|---|---|---|---|
| skew₃ = e_i∧ on F³ | 3×3 | 2 | 3 | 3 | 1 | 1 |
| e_i∧ : Λ²F⁵ → Λ³F⁵ | 10×10 | 6 | 10 | 10 | 3 | 3 |
| e_i∧ : Λ³F⁷ → Λ⁴F⁷ | 35×35 | 20 | 35 | 38 | 10 | 10 |
| e_i∧ : F⁴ → Λ²F⁴ | 6×4 | 3 | 4 | 4 | 1 | 2 |
| e_i∧ : Λ²F⁶ → Λ³F⁶ | 20×15 | 10 | 15 | 18 | 4 | 6 |
| skew₃ ⊕ skew₃ | 6×6 | 4 | 6 | 7 | 2 | 2 |
| (Λ²F⁵ case) ⊕ skew₃ | 13×13 | 8 | 13 | 15 | 4 | 4 |

All rows satisfy cr12 + cr21 ≤ cr (Lemma 1.2(a)). The bound of Theorem A is attained at cr = 2, 3 and 6.

## Open questions

1. Determine f(5) ∈ {7, 8} and f(8) ∈ {13, 14}. More generally, determine lim sup (2r − f(r))/(r/log r). The exterior family gives 2r − f(r) ≤ r/(k+1) at r = C(2k,k), and Theorem A gives 2r − f(r) ≥ s₂(r).
2. Is f(r) = r + f(⌊r/2⌋) for infinitely many r? It holds at r = 1, 2, 3, 6, 7 and fails at r = 4.
3. Unconditionally, is there a torus and Γ with d = 2·dim Γ̄ > 0? By Theorem 5.1 the first case is the rational p-adic four exponentials problem.
4. Prove [pWM_E(c)] for some c > 0, i.e. a p-adic linear subgroup theorem for powers of a non-CM elliptic curve. With c = 1/2 this would give the exact analogue of R1-Thm 4 for E^n.
5. Extend Theorem 6.1 to CM factors and to factors with quaternion or totally real multiplication. There d becomes a noncommutative rank of a space of D-linear maps, D = End⁰(A_i).
6. Gross–Kuz'min and Leopoldt: is there any unconditional improvement of the half-rank bound for unit rank r = 2? This needs input beyond Waldschmidt–Masser, by Proposition 9.1.
