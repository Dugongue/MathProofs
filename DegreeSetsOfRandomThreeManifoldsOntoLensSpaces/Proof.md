# Degree sets of random 3-manifolds onto lens spaces: proofs

Throughout, manifolds are closed, connected and oriented. For maps f : M → N, D(M, N) is the set of degrees. p is an odd prime.

## 0. The random model

Dunfield–Thurston random Heegaard splittings: fix g ≥ 2 and a finite symmetric generating set of the mapping class group Mod(Σ_g); let φ be the product of L independent uniform generators, and M = H_g ∪_φ H_g. "Random 3-manifold" below means this model, with probabilities taken in the iterated limit L → ∞, then g → ∞. We write lim P for lim_{g→∞} lim_{L→∞} P.

Inputs used (all cited):

- (DT) Dunfield–Thurston, *Finite covers of random 3-manifolds*, Invent. Math. 166 (2006), Cor. 8.5: lim P(b₁(M) > 0) = 0.
- (SW) Sawin–Wood, *Finite quotients of 3-manifold groups* (arXiv 2203.01140), Prop. 9.3: for a finite abelian p-group G with a nondegenerate symmetric pairing λ : G × G → Q/Z,

  lim P( (H₁(M)_p, λ_M) ≅ (G, λ) ) = η_p / ( |G| · |Aut(G, λ)| ),  η_p = ∏_{j≥1} (1 + p^{−j})^{−1},

  where H₁(M)_p is the p-primary torsion and λ_M the torsion linking pairing.
- (CKLPW) Clancy–Kaplan–Leake–Payne–Wood, *On a Cohen–Lenstra heuristic for Jacobians of random graphs*, J. Algebraic Combin. 42 (2015), Thm. 2: for A Haar-random in Sym_n(Z_p) and cokernel pairing ⟨x, y⟩ = yᵀA⁻¹x,

  lim_{n→∞} P( (coker A, ⟨,⟩) ≅ (G, λ) ) = ∏_{i≥1} (1 − p^{1−2i}) / ( |G| · |Aut(G, λ)| ).

By Euler's identity ∏_{j≥1}(1 + x^j) = ∏_{i≥1}(1 − x^{2i−1})^{−1}, the two constants agree, η_p = ∏(1 − p^{1−2i}). So the 3-manifold measure ν_p of (SW) **equals** the n → ∞ limit of the symmetric-matrix cokernel measure. Both are probability measures on a countable set, and the convergence in (SW) is pointwise; by Scheffé's lemma it is convergence in total variation, so lim P(E) = ν_p(E) for every event E determined by (H₁(M)_p, λ_M). The same holds for the matrix model.

## 1. Degree sets onto lens spaces (known; proof included)

**Proposition 1.** Let r ∈ (Z/p)^× be defined by λ_{L(p,q)}(γ, γ) = r/p for a generator γ of H₁(L(p,q)) (r = ±q^{±1}, depending on conventions). For any M,

D(M, L(p,q)) = { d ∈ Z : d·r ≡ p·λ_M(x, x) (mod p) for some x ∈ H₁(M) with p x = 0 }.

This is the Hayat-Legrand–Wang–Zieschang criterion (Pacific J. Math. 176 (1996); survey by Wang–Zieschang), written with x ranging over the p-torsion. Proof:

- *Necessity.* Let f have degree d. Let g ∈ H²(L(p,q); Z) ≅ Z/p be a generator and put y = f*g ∈ H²(M; Z), so p y = 0. The cohomological linking form is natural under pull-back up to the degree: λ_M(f*α, f*β) = ⟨f*α ∪ f*β̃, [M]⟩ = d·λ_L(α, β), where β = δβ̃ with β̃ ∈ H¹(·; Q/Z). Poincaré duality is an isometry onto the homological linking form. So d·r/p ≡ λ_M(x, x) mod 1 with x = PD(y), and p x = 0.
- *Sufficiency.* Given x with p x = 0, the Bockstein H¹(M; Z/p) → H²(M; Z)[p] is onto. So y = PD⁻¹(x) is β(φ) for some φ : H₁(M) → Z/p. The infinite lens space with its standard cell structure is a K(Z/p, 1) whose 3-skeleton is L(p,q). By cellular approximation φ is induced by a map f : M → L(p,q), and f*g = y. By necessity, deg f ≡ d₀ (mod p), where d₀ r ≡ pλ_M(x, x). Pinch a 3-ball, M → M ∨ S³, and map S³ to L(p,q) by the covering S³ → L(p,q) after a self-map of S³ of degree k. This changes the degree by pk and keeps φ. So every d ≡ d₀ (mod p) occurs. ∎

**The form that matters.** Put V = H₁(M)[p] and q_M(x) = p·λ_M(x, x) ∈ Z/p. Write the p-primary part, for p odd, in Jordan form: (H₁(M)_p, λ_M) = ⊕_{k≥1} (Z/p^k)^{n_k} with λ = p^{−k}·U_k on the k-th block, U_k unimodular symmetric. For x = p^{k−1}u and y = p^{k−1}v in the k-th block, λ(x, y) = p^{k−2} uᵀU_k v. This is integral when k ≥ 2. Blocks are orthogonal. Hence:

**Lemma 2.** q_M is a quadratic form on the F_p-space V. Its nondegenerate part is the exponent-1 block, of rank n₁ = n₁(M) with Gram matrix U₁ mod p, and it vanishes on the rest of V.

**Corollary 3.** For p odd:
- n₁ = 0: D(M, L(p,q)) = pZ;
- n₁ = 1 with U₁ = (u): D = pZ ∪ { d : χ(d) = χ(r u) }, where χ is the Legendre symbol;
- n₁ ≥ 2: D = Z, because a nondegenerate form of rank ≥ 2 over F_p represents every element.

In particular 1 ∈ D(M, L(p,q)) iff n₁ ≥ 2, or n₁ = 1 and r u is a square.

(Example of the p-torsion restriction: H₁ = Z/p³ with λ = u/p³. The element pγ has self-linking u/p but order p². The only p-torsion is p²Z/p³, with self-linking 0, so D = pZ.)

## 2. The limiting statistics

Let x = 1/p and use the Rogers–Ramanujan functions

G(x) = Σ_{n≥0} x^{n²}/(x;x)_n = ∏_{n≥0} 1/((1 − x^{5n+1})(1 − x^{5n+4})),
H(x) = Σ_{n≥0} x^{n²+n}/(x;x)_n = ∏_{n≥0} 1/((1 − x^{5n+2})(1 − x^{5n+3})),

with (x;x)_n = ∏_{i=1}^n (1 − x^i).

**Theorem 4.** For p odd and any q prime to p, for the random 3-manifold M:
1. lim P( D(M, L(p,q)) = pZ ) = η_p · H(1/p);
2. lim P( D(M, L(p,q)) = Z ) = 1 − η_p · G(1/p);
3. for each sign ε = ±1, lim P( D(M, L(p,q)) = pZ ∪ {d : χ(d) = ε} ) = ½ η_p ( G(1/p) − H(1/p) );
4. for every d prime to p, lim P( d ∈ D(M, L(p,q)) ) = 1 − ½ η_p ( G(1/p) + H(1/p) ). In particular this is the limiting probability that M admits a degree-one map onto L(p,q). It does not depend on q.

*Proof.* By Section 0 it suffices to compute the n → ∞ limits for A Haar-random in Sym_n(Z_p), with the cokernel pairing A⁻¹. All events here depend only on n₁ and the square class of U₁, which are functions of (coker A, A⁻¹).

*Step 1: corank.* Ā = A mod p is uniform in Sym_n(F_p). By MacWilliams' count, the number of symmetric n×n matrices of rank r over F_p is ∏_{i=1}^{⌊r/2⌋} p^{2i}/(p^{2i} − 1) · ∏_{i=0}^{r−1} (p^{n−i} − 1). Put r = n − c and let n → ∞:

P(corank Ā = c) → α_c = η_p · p^{−c(c+1)/2} / (x;x)_c.

This uses ∏_{k≥1}(1 − x^k)/∏_{i≥1}(1 − x^{2i}) = ∏(1 − x^{2i−1}) = η_p. Euler's identity Σ_c x^{c(c+1)/2}/(x;x)_c = ∏(1 + x^j) gives Σ α_c = 1. The finite-n probabilities are bounded by C p^{−c(c+1)/2} uniformly in n, so limits and sums over c may be exchanged.

*Step 2: reduction.* Choose P ∈ GL_n(Z_p), depending only on Ā, with PᵀĀP = diag(Ū, 0) and Ū invertible of size n − c. Then PᵀAP = [[U, B],[Bᵀ, C]] with B ≡ 0 and C ≡ 0 mod p. Conditionally on Ā, the entries of B and C are independent and Haar on pZ_p, because the Haar measure on Sym_n(Z_p) is the product of Haar measures on the entries and P only permutes and recombines them by a measure-preserving affine map. The Schur complement S = C − BᵀU⁻¹B is therefore Haar on p·Sym_c(Z_p), i.e. S = pA′ with A′ Haar in Sym_c(Z_p). Block elimination is a congruence, so (coker A, A⁻¹) ≅ (coker pA′, (pA′)⁻¹).

*Step 3: the exponent-1 block.* Diagonalise A′ mod p in the same way: A′ ≅ U′ ⊕ pA″ with U′ unimodular of rank ρ = rank(A′ mod p). Then coker(pA′) = (Z/p)^ρ ⊕ coker(p²A″), and the pairing on the first summand is U′⁻¹/p. So n₁ = ρ and U₁ = U′⁻¹. Given corank c, A′ mod p is uniform in Sym_c(F_p).

*Step 4: counting.*
- P(n₁ = 0 | c) = p^{−c(c+1)/2}, the probability that A′ ≡ 0.
- P(n₁ = 1 | c) = (p^c − 1)/p^{c(c+1)/2}, since the rank-one symmetric matrices are the t·vvᵀ, and there are p^c − 1 of them.

Hence

P(n₁ = 0) = η_p Σ_c x^{c(c+1)}/(x;x)_c = η_p H(x),
P(n₁ = 1) = η_p Σ_{c≥1} x^{c²}(1 − x^c)/(x;x)_c = η_p (G(x) − H(x)),
P(n₁ ≥ 2) = 1 − η_p G(x).

*Step 5: the square class.* Fix a non-square unit ε. Then A ↦ εA preserves Haar measure, preserves n₁, and multiplies U′ (hence U₁) by ε^{±1}. So, given n₁ = 1, the two square classes of u are equally likely.

Corollary 3 now gives 1–3. For 4: if d is prime to p, then d ∈ D iff n₁ ≥ 2, or n₁ = 1 and χ(d) = χ(ru). Given n₁ = 1, the latter has conditional probability ½ by Step 5. So the probability is (1 − η_pG) + ½η_p(G − H). ∎

**Sanity checks.**
- The three probabilities in 1–3 sum to η_p(H + (G − H)) + 1 − η_pG = 1.
- As p → ∞: η_p = 1 − x + O(x³), H = 1 + O(x²), G = 1 + x + O(x²). So P(D = pZ) = 1 − x + O(x²), P(n₁ = 1) = x + O(x²), and P(D = Z) = O(x³). The last matches the requirement that the corank be ≥ 2, of probability ≍ p^{−3}.

## 3. Targets with Betti number or larger p-rank

**Proposition 5.** If f : M → N has degree d ≠ 0 then:
- (a) f_* : H₁(M; Q) → H₁(N; Q) is onto, so b₁(M) ≥ b₁(N);
- (b) if p ∤ d, then f* restricted to the p-primary torsion of H²(N) is injective, and its image is an orthogonal summand of (H²(M)_p, λ_M) isometric to (H²(N)_p, d·λ_N).

*Proof.* (a) Over Q, the umkehr map gives f_* ∘ f^! = d·id, where f^! = PD ∘ f* ∘ PD⁻¹.
(b) Naturality: λ_M(f*α, f*β) = d·λ_N(α, β). If f*α = 0 then dλ_N(α, ·) = 0, so α = 0, as d is a p-adic unit and λ_N is nondegenerate. A nondegenerate subform of a finite form splits off orthogonally. ∎

**Corollary 6.**
- (i) For every N with b₁(N) ≥ 1: lim P( D(M, N) = {0} ) = 1.
- (ii) If dim H₁(N; F_p) = k ≥ 1, then

  lim sup P( D(M, N) contains a degree prime to p ) ≤ Σ_{c≥k} α_c = η_p Σ_{c≥k} p^{−c(c+1)/2}/(x;x)_c ≤ C · p^{−k(k+1)/2}.

*Proof.* (i): (DT) and Proposition 5(a). (ii): Proposition 5(b) forces dim H₁(M; F_p) ≥ k, i.e. corank ≥ c with c ≥ k in the matrix model. Then Step 1. ∎

## 4. Complexity remarks

- Given M by a Heegaard gluing word (or the symplectic matrix of φ), H₁(M) and λ_M are computable in polynomial time: H₁ is the cokernel of a g×g block, and λ_M is given by a rational symmetric matrix built from the blocks; Smith normal form does the rest. Corollary 3 then decides "d ∈ D(M, L(p,q))" in polynomial time, even with p in binary. So, unlike the 4- and 6-dimensional cases, the lens-space degree problem is in P in the worst case. The random model contributes only the statistics of Theorem 4.
- For any fixed N with b₁(N) ≥ 1, the procedure "compute b₁(M); if it is 0, answer D(M, N) = {0}, otherwise abstain" is an errorless polynomial-time generic algorithm for the question "is D(M, N) ≠ {0}?" under the random model. Its abstention probability tends to 0 by (DT). We make no claim about the decidability of the general nonzero-degree problem between 3-manifolds.

## 5. Adversarial self-check

- *Order of limits.* (SW) is stated for L → ∞ then g → ∞. We used only that iterated limit. Total-variation convergence needs only pointwise convergence to a probability measure (Scheffé). The limit measure has total mass one, because it equals the CKLPW limit, which is a probability measure.
- *Which linking form.* The cohomological and homological torsion linking forms are isometric via Poincaré duality. The sign convention for λ changes r to −r and λ_M to −λ_M simultaneously, so Theorem 4 is unaffected.
- *p-torsion restriction.* Necessity used only p·f*g = 0, which is forced. A literal reading of "some torsion x with x·x = dq/p" without the order condition would be wrong (Section 1 example).
- *p = 2* is excluded. Jordan splittings at 2 are not diagonal, and Lemma 2 fails as stated.
- **Weakest step:** the identification, in Section 0, of the Sawin–Wood limit with the symmetric-matrix limit. It rests on the two cited formulas having identical shape and constant, which we checked: SW's constant is ∏(1 + p^{−j})^{−1}, CKLPW's is ∏(1 − p^{1−2i}), and these are equal. A misread normalisation in either source would change the numbers but not the structure of Theorem 4.
