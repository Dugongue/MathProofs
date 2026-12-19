# Arc–Floer rings: ℓ-adic and motivic fusion in every characteristic, F-purity, point counts, computability and hardness

**Status: Informal, for review.** Written proofs, not independently audited. Every external result is credited where it is used. The source paper (hexagon:2612.04158) and its companion (hexagon:2612.04147) describe their own AI-generated content as not yet verified. Wherever we use their theorems we say so, and we label the result PROVED MODULO.

## Summary

The multiplicative Arc–Floer theorem (Theorem A of hexagon:2612.04158) identifies the restricted fusion algebra AH(f) = Q·1 ⊕ ⊕_{m>0} H_c^{2md+•}(R_m; Q) of an isolated hypersurface singularity with the finite-slope pair-of-pants ring SH(f) of iterates of its Milnor monodromy. We cross this with motivic integration, positive characteristic and effectivity.

(1) The support property behind restricted fusion has a purely algebraic, non-archimedean proof that works in every characteristic. As a result, restricted fusion exists in ℓ-adic cohomology over every algebraically closed field and in Beilinson motives DM(k, Q) over every field. For f defined over a finitely generated ring, fusion agrees with the complex construction at almost all primes, order by order. Via Theorem A, the Floer rings of iterates therefore carry Galois actions whose Frobenius traces count points on contact loci.
(2) For f with multiplicity equal to the number of variables N, f mod p is F-pure at 0 exactly when the Frobenius Euler characteristic of ℓ-adic AH_N, divided by p^{N(N−1)}, is prime to p. For the cusp, fpt = lct holds exactly when the Frobenius trace on AH_6 is a p-adic unit.
(3) The point counts of all restricted contact loci have a rational generating function given by an explicit resolution formula. This holds in every characteristic when N ≤ 3, and at all good primes in general.
(4) The bigraded algebra AH(f), and hence SH(f), is computable order by order for f with algebraic coefficients.
(5) Computing even the dimensions of AH_e(f) at the first nonzero order is #P-hard. Through Theorem 10.3, the Floer cohomology of the e-th iterate computes Whitney numbers of graphic arrangements.
(6) Isomorphism of truncations is decidable over C and over R. Isomorphism of the full complex algebras is a Π⁰₁ question. Finite generation of the degree-zero Floer subalgebra is decidable for canonical singularities.
(7) K₀(Var) classes of contact loci are strictly finer than the Arc–Floer ring.
(8) Reduction mod p can break any naive specialization: for f = y² + x^p + x^{p+1}, AH_p drops from dimension p to dimension 1.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Fusion in every characteristic.** For every algebraically closed field k, the closure Z of the principal-parts family has special fibre Z₀ ⊆ R_m × R_ℓ (Lemma 1.1, non-archimedean proof). Hence the restricted fusion H_c(R_m) ⊗ H_c(R_ℓ) → H_c(R_{m+ℓ}) exists in ℓ-adic cohomology (ℓ ≠ char k), and as a morphism C_c(R_m) ⊗ C_c(R_ℓ) → C_c(R_{m+ℓ}) in DM(k, Q) for every field k. Lemma 1.1 is also an independent algebraic check of the support step (Lemma 2.1 / Lemma 5.1 Step 1) of hexagon:2612.04147. | PROVED (existence). Associativity and graded commutativity are PROVED in characteristic 0 and at almost all primes (row 2), OPEN at the remaining primes |
| 2 | **Comparison.** Let f be defined over a finitely generated ring A ⊂ C, and fix M. On a dense open U ⊂ Spec A[1/ℓ], the ℓ-adic algebra AH_{≤M}(f_s̄) ⊗ Q_ℓ is Frobenius-equivariantly isomorphic to AH_{≤M}(f) ⊗ Q_ℓ. With Theorem A, SH_m(f) ⊗ Q_ℓ (f over a number field F) carries a Gal(F̄/F)-action, unramified outside a finite set S_m, for which the pair-of-pants products are equivariant. Frobenius traces count F_q-points of R_m. | PROVED for AH; PROVED MODULO Theorem A for SH |
| 3 | **F-purity from AH_N.** Let f ∈ F_q[[x₁,…,x_N]] have multiplicity N. Then f is F-pure at 0 (⇔ fpt₀(f) = 1) ⇔ q^{−N(N−1)} Σ_j (−1)^j Tr(Frob_q ∣ AH^j_N(f)_ℓ) ≢ 0 mod p. For number-field f at good primes, the same holds with SH_N(f) ⊗ Q_ℓ. | PROVED (elementary); Floer form PROVED MODULO Theorem A |
| 4 | **Cusp.** For f = y² − x³ and p ≥ 5: fpt(f_p) = lct(f) = 5/6 ⇔ p^{−7}#R₆(F_p) ≢ 0 mod p ⇔ p^{−7}·Tr(Frob ∣ AH³₆) = a_p is a p-adic unit. | PROVED, using the published value of fpt(y² − x³) |
| 5 | **Point counts.** If f ∈ F_q[x] has an embedded log resolution over F_q, then Σ_m #R_m(F_q) q^{−Nm} T^m = Σ_I (q−1)^{|I|−1} #Ũ_{I,0}(F_q) ∏_{i∈I} q^{−ν_i}T^{N_i}/(1 − q^{−ν_i}T^{N_i}). This holds unconditionally for N ≤ 3 in every characteristic, and for reductions of characteristic-0 f at all primes outside a finite set. The Frobenius Euler series of ℓ-adic AH is the same rational function. | PROVED for N ≤ 3 and good primes; PROVED MODULO resolution in general |
| 6 | **Computability.** There is an algorithm that, on input f ∈ Q̄[x₁,…,x_N] and M, outputs dim AH^j_m(f) for all m ≤ M and the structure constants of AH_{≤M}(f) in a rational basis. Via Theorem A the same holds for the finite-slope pair-of-pants ring SH_{≤M}(f). | PROVED MODULO Lemma 5.1 of hexagon:2612.04147 (and Theorem A for SH) |
| 7 | **Hardness.** For a graph G with n vertices put f_a = x₀∏_{ij∈E(G)}(x_i − x_j) + Σ_i a_i x_i^{|E|+2}, with e = |E| + 1. Then dim AH^j_e(f_a) = b_{2e−2−j}(M(A_G)), the Whitney numbers of G. So computing dim AH^j_m(f) from an arithmetic formula for f is #P-hard. For generic a, f_a has an isolated critical point, and by Theorem 10.3 the same numbers are dim SH^j_e(f_a). | PROVED (arc side); PROVED MODULO Theorem 10.3 (Floer side) |
| 8 | **Isomorphism.** Isomorphism of truncations AH_{≤M}(f) ⊗ K ≅ AH_{≤M}(g) ⊗ K is decidable for K = C and K = R. Full bigraded isomorphism over C holds iff every truncation is isomorphic, so it is Π⁰₁. Over Q the truncated problem is a rational orbit problem. | PROVED (C, R); the Q case depends on a cited orbit algorithm, scope flagged |
| 9 | **Finite generation.** For isolated canonical singularities (N ≥ 3), whether SH⁰(f) is finitely generated is decidable. | PROVED MODULO Theorem 12.1 and Corollary 13.3 of hexagon:2612.04147 and §15.1 of hexagon:2612.04158 |
| 10 | **K₀ is finer than the ring.** For the simple elliptic family f_λ = x³ + y³ + z³ + λxyz, [R₃(f_λ)] = (1 + 7L + L² − [E_λ])L⁶. These classes are pairwise distinct for non-isogenous E_λ, even in K₀ of numerical motives, while the algebras AH(f_λ) ≅ SH(f_λ) are all isomorphic. | Classes: PROVED. Ring isomorphism: PROVED MODULO Theorem A and deformation invariance of finite-slope Floer rings |
| 11 | **Specialization breaks.** For p odd, f_p = y² + x^p + x^{p+1} ∈ F_p[x,y] has an isolated singularity with μ = p. Its characteristic-0 lift has μ = p − 1 and AH_p ≅ Q^p in degree p − 1, while ℓ-adic AH_p(f_p) ≅ Q_ℓ. | PROVED (OBSTRUCTION to naive specialization) |
| 12 | Conjectures: tame ℓ-adic Arc–Floer specialization; rationality of the bigraded Poincaré series; finite determination of AH(f); fpt = lct ⇔ a unit-root condition on Frobenius on the leading-fibre summand of AH. | CONJECTURE |

## Conventions

f : (A^N, 0) → (A¹, 0), N = d + 1 ≥ 2. V_m = (zk[z]/(z^{m+1}))^N, R_m = {γ ∈ V_m : f(γ) ≡ z^m mod z^{m+1}}, AH^j_m = H_c^{2md+j}(R_m). The restricted fusion product ⋆ and Theorem A are as in hexagon:2612.04147 (Theorem A, §§2, 4, 5) and hexagon:2612.04158 (Theorem A, Theorem 10.3). The principal-parts map for orders m₁ = m, m₂ = ℓ, n = m + ℓ, poles b₁ = 0, b₂ = L and scales λ₁, λ₂ is

  Ψ(c₁, c₂) = j^n_{u=0} [c₁(λ₁/(T − b₁)) + c₂(λ₂/(T − b₂))], u = 1/T,

with normalisation λ_i^{m_i} ∏_{j≠i}(b_i − b_j)^{m_j} = 1. This is the identity stated after (5.1) of hexagon:2612.04147. The text extraction we read garbles the exact phases of λ_i, but the support argument below uses only this normalisation. The algebraic family (5.1)–(5.2) of hexagon:2612.04147 takes b₂ = q^{−K} and λ_i equal to monomials in q times roots of unity, with K = lcm(m, ℓ):

  Z = closure in A¹ × W of {(q, w) : q ≠ 0, Ψ_q(w) ∈ R_n}, W = V_m × V_ℓ,

and Z₀ is its fibre over q = 0. The punctured part is identified with G_m × R_n via (q, w) ↦ (q, Ψ_q(w)).

---

## 1. Restricted fusion in every characteristic

### Lemma 1.1 (non-archimedean support lemma). PROVED.
Let k be an algebraically closed field of any characteristic and f ∈ k[x₁,…,x_N] with f(0) = 0. Then Z₀ ⊆ R_m × R_ℓ, set-theoretically.

*Proof.* Both sets are closed, so it suffices to treat closed points z₀ ∈ Z₀. Since z₀ lies in the closure of the punctured part, there is a discrete valuation ring R with a morphism Spec R → Z that sends the generic point into {q ≠ 0} and the closed point to z₀ (EGA II 7.1.9). Complete R and embed its fraction field into a complete, algebraically closed non-archimedean field K, with absolute value |·|, valuation ring O and residue field κ ⊇ k. Pulled back, q satisfies 0 < |q| < 1. Hence L = b₂ = q^{−K} has |L| > 1, and |λ₁| = |L|^{−ℓ/m} < 1 and |λ₂| = |L|^{−m/ℓ} < 1; only the inequalities matter. The point w = (c₁, c₂) has coefficients in O, and its reduction is z₀. We show that the reduction c̄_i lies in R_{m_i}(κ).

Put Y(T) = c₁(t₁) + c₂(t₂), t_i = λ_i/(T − b_i), and B(T) = T^m(T − L)^ℓ, which is monic of degree n. The hypothesis Ψ_q(w) ∈ R_n says f(Y) = u^n(1 + O(u)) at u = 1/T = 0. So G := B·f(Y) is a rational function on P¹ with poles only at T = 0 and T = L, and G(∞) = 1. Partial fractions give G = 1 + g₁(t₁) + g₂(t₂) with g_i ∈ K[t] and g_i(0) = 0.

Let A ⊂ P¹_K be the affinoid {|t₁| ≤ 1, |t₂| ≤ 1}, that is, |T| ≥ |λ₁| and |T − L| ≥ |λ₂|, together with ∞. It is P¹ minus two open discs, which are disjoint because |L| > max(|λ₁|, |λ₂|), and G is analytic on A. On A, every coefficient of c_i lies in O and |t_i| ≤ 1, so |Y| ≤ 1, and |f(Y)| ≤ 1 because f has coefficients in k.

On the boundary circle C₁ = {|t₁| = 1}, write T = λ₁/t₁. Then B = λ₁^m(−L)^ℓ t₁^{−m}(1 − λ₁/(Lt₁))^ℓ = t₁^{−m}(1 + O(ε)) by the normalisation, where ε := max(|λ₁/L|, |λ₂/L|) < 1. So |G| ≤ 1 on C₁, and likewise on C₂. By the maximum principle on A, the Mittag-Leffler decomposition is isometric (Fresnel–van der Put, *Rigid analytic geometry and its applications*, §2.2). So the Gauss norms satisfy ‖g_i‖ ≤ 1: every coefficient of g_i has absolute value ≤ 1.

On C₁ we have |t₂| = |λ₂|/|T − L| = |λ₂/L| ≤ ε. Hence |g₂(t₂)| ≤ ε and c₂(t₂) = O(ε), so f(Y) = f(c₁(t₁)) + O(ε), since f has integral coefficients. Therefore, in the sup norm on C₁,

  t₁^{−m} f(c₁(t₁)) = 1 + g₁(t₁) + O(ε).

The left side is a Laurent polynomial Σ_{k ≥ 1−m} a_k t₁^k, and g₁ has only positive powers. The sup norm on a circle of radius 1 is the maximum of the absolute values of the Laurent coefficients. Hence |a_k| ≤ ε for k < 0 and |a₀ − 1| ≤ ε. Reducing to κ gives f(c̄₁(t)) ≡ t^m mod t^{m+1}. By symmetry the same holds for c₂ (use C₂ and T = L + λ₂/t₂). ∎

*Remarks.* (i) The argument never divides by an integer and never uses Cauchy integrals, so it is characteristic-free. Over k = C it is a second, algebraic proof of the support step that hexagon:2612.04147 proves analytically (Lemma 2.1 and Lemma 5.1 Step 1). (ii) It needs exactly the normalisation λ_i^{m_i}∏_{j≠i}(b_i − b_j)^{m_j} = 1. Any other root of unity there gives the contact locus {f(γ) ≡ ζz^m}, which is isomorphic to R_m by source rotation.

### Lemma 1.2 (specialization in an A¹-invariant six-functor formalism). PROVED.
Let D be ℓ-adic constructible sheaves over an algebraically closed k (ℓ ≠ char k), or Beilinson motives DM_B(−, Q) over any field k (Cisinski–Déglise). Let π : Z → A¹ be of finite type with a trivialization Z|_{G_m} ≅ G_m × X over G_m. Put E = π_!1. Then restriction r₀ : Γ(A¹, E) → i₀^*E ≅ C_c(Z₀) is an isomorphism, and σ_Z := r₁ ∘ r₀^{−1} : C_c(Z₀) → C_c(X) is defined, functorially. Here C_c(Y) := (a_Y)_!1.

*Proof.* This is the proof of Lemma 4.1 of hexagon:2612.04147 with the mixed Hodge category replaced by D. Since j^*E ≅ p^*V with V = C_c(X), we have Γ(A¹, j_!j^*E) = V ⊗ Γ(A¹, j_!1). This vanishes, because Γ(A¹, 1) → Γ({0}, 1) is an isomorphism by homotopy invariance (p_*p^* ≅ id for p : A¹ → pt, valid in both settings). The localization triangle j_!j^* → id → i₀_*i₀^* then gives that r₀ is an isomorphism, and i₀^*E ≅ C_c(Z₀) by proper base change. ∎

### Theorem 1.3 (ℓ-adic and motivic restricted fusion). PROVED.
For every algebraically closed k and ℓ ≠ char k, the composite

  H_c(R_m) ⊗ H_c(R_ℓ) → H_c(R_m × R_ℓ) → H_c(Z₀) → H_c(R_{m+ℓ})

(Künneth, restriction along the closed embedding of Lemma 1.1, then σ_Z of Lemma 1.2) defines a bilinear product ⋆_ℓ. It adds contact order and the shifted degree. The same composite in DM_B(k, Q) defines C_c(R_m) ⊗ C_c(R_ℓ) → C_c(R_{m+ℓ}) for every field k, and realizes to ⋆_ℓ. For k = C, the Betti realization is the restricted fusion of hexagon:2612.04147, by its Lemma 5.1.

*Proof.* Existence follows from Lemmas 1.1 and 1.2. Over C, Lemma 5.1 of hexagon:2612.04147 identifies the same composite (in mixed Hodge complexes) with fusion. Artin comparison is compatible with the six operations. ∎

*What is not proved.* Associativity and graded commutativity are proved in hexagon:2612.04147 topologically (three-pole families and prisms in the complex parameter). We obtain them ℓ-adically in characteristic 0 and, by Theorem 1.4, at almost all primes. At the remaining primes they are OPEN. The natural route is a two-parameter version of Lemma 1.1 with nested non-archimedean scales.

### Theorem 1.4 (spreading out). PROVED.
Let A ⊂ C be a finitely generated Z-algebra, f ∈ A[x], and M ≥ 1. There is a dense open U ⊂ Spec A[1/ℓ] such that for every geometric point s̄ of U there are isomorphisms H_c(R_{m,s̄}, Q_ℓ) ≅ H_c(R_m(C), Q) ⊗ Q_ℓ for m ≤ M. These isomorphisms carry ⋆_ℓ to ⋆ for all orders with m + ℓ ≤ M and are equivariant for Frobenius when s̄ lies over a finite field.

*Proof.* Form R_m^U and the closure Z^U over U for each of the finitely many pairs (m, ℓ). By generic flatness, after shrinking U, both Z^U and Z^U ∩ {q = 0} are flat over U. Since q is a nonzerodivisor on Z^U (it is the closure of its punctured part), the local flatness criterion makes q a nonzerodivisor on every fibre. So each fibre of Z^U is the closure of its punctured part, and the fibre of Z^U is the Z of Lemma 1.1. By Deligne's generic base change (SGA 4½, *Th. finitude* 1.9), after shrinking U the complexes R(π)_!Q_ℓ of R_m^U → U, of Z^U₀ → U and of R_m^U ×_U R_ℓ^U → U are locally constant and commute with base change. All maps in Theorem 1.3 are built from six-functor operations that commute with base change, so they specialize compatibly. At the generic point, compare with C by Artin comparison. Frobenius equivariance holds because the family is defined over the residue field after adjoining the roots of unity in λ_i. Lemma 4.1 of hexagon:2612.04147 (evaluation at another root of unity gives the same specialization, a statement that holds verbatim in D) makes the result independent of that choice. ∎

### Corollary 1.5 (Galois actions on Floer rings of iterates). PROVED MODULO Theorem A.
Let f have coefficients in a number field F and an isolated critical point. For each m, SH_m(f) ⊗ Q_ℓ carries a continuous Gal(F̄/F)-action, unramified outside a finite set S_m of places, such that:
(a) the pair-of-pants product SH_m ⊗ SH_ℓ → SH_{m+ℓ} is equivariant;
(b) at 𝔭 ∉ S_m with residue field F_q, Σ_j (−1)^j Tr(Frob_𝔭 ∣ SH^j_m(f) ⊗ Q_ℓ) = #R_m(F_q), where (−1)^{2md+j} = (−1)^j;
(c) Frobenius weights at good primes induce the weight filtration of the mixed Hodge structure transported from AH(f) (Theorem 5.2 of hexagon:2612.04147). In particular a product vanishes whenever the weights of the target are disjoint from the sums of the weights of the sources.

*Proof.* Transport the actions of Theorem 1.4 through Theorem A of hexagon:2612.04158. Point (b) is the Grothendieck–Lefschetz trace formula. ∎

The Euler-characteristic shadow of (b) at q → 1 is the identity χ_c(R_m) = Λ(φ^m) of Denef–Loeser (*Lefschetz numbers of iterates of the monodromy and truncated arcs*, Topology 41 (2002)). Together with the Floer identity χ(HF(φ^m)) = Λ(φ^m), this is consistent with Theorem 10.3.

---

## 2. F-purity is read off Frobenius on AH_N

### Theorem 2.1. PROVED.
Let k be a finite field F_q of characteristic p, and let f ∈ k[[x₁,…,x_N]] have multiplicity e = N, with leading form g. Let H(g) ∈ k be the coefficient of (x₁⋯x_N)^{p−1} in g^{p−1}, the Hasse invariant. Then:
(a) R_N(f) = F × A^{N(N−1)}, where F = {g = 1} ⊂ A^N;
(b) #F(F_q) ≡ (−1)^{N+1} ∏_{i=0}^{r−1} H(g)^{p^i} mod p, where q = p^r;
(c) f is F-pure at 0 ⇔ H(g) ≠ 0 ⇔ fpt₀(f) = 1;
(d) consequently f is F-pure at 0 ⇔ q^{−N(N−1)} Σ_j (−1)^j Tr(Frob_q ∣ AH^j_N(f)_ℓ) ≢ 0 mod p.

*Proof.* (a) For γ ∈ V_N with linear part γ₁, f(γ) ≡ g(γ₁)z^N mod z^{N+1}, since ord γ ≥ 1 and f has order N. So R_N = {g(γ₁) = 1} with the higher coefficients free.
(b) The indicator of g(x) = 1 on F_q^N is 1 − (g(x) − 1)^{q−1}. Also Σ_{t∈F_q} t^k = −1 if k > 0 and (q − 1) | k, and 0 otherwise. Hence Σ_{x∈F_q^N} x^α ≡ (−1)^N if every α_i is a positive multiple of q − 1, and 0 otherwise. In (g − 1)^{q−1} = Σ_k C(q−1, k)(−1)^{q−1−k} g^k, the term g^k has degree Nk ≤ N(q−1). So the only monomial with all exponents ≥ q − 1 is (x₁⋯x_N)^{q−1}, coming from k = q − 1. Its coefficient in g^{q−1} = ∏_i (g^{p−1})^{(p^i)} (Frobenius twists of the coefficients) is ∏_i H(g)^{p^i}. Thus #F(F_q) = q^N − Σ_x (g(x) − 1)^{q−1} ≡ (−1)^{N+1}∏_i H(g)^{p^i}.
(c) By Fedder's criterion, f is F-pure at 0 iff f^{p−1} ∉ m^{[p]}. Every monomial of f^{p−1} has degree ≥ N(p−1). A monomial of degree > N(p−1) has some exponent ≥ p, and the only monomial of degree N(p−1) with all exponents ≤ p − 1 is (x₁⋯x_N)^{p−1}. Its coefficient in f^{p−1} equals its coefficient in g^{p−1}, because higher-order terms of f only produce degrees > N(p−1). Finally, fpt₀ = 1 iff ν(p) = p − 1 iff F-pure, since ν(p^e) ≤ p^{e−1}(ν(p) + 1) − 1.
(d) Grothendieck–Lefschetz gives Σ_k (−1)^k Tr(Frob ∣ H^k_c(R_N)) = #R_N(F_q) = q^{N(N−1)}#F(F_q). Combine with (b) and (c). ∎

*Floer form (PROVED MODULO Theorem A and Theorem 1.4).* For f over a number field with multiplicity N, at all primes 𝔭 outside a finite set, f mod 𝔭 is F-pure at 0 iff the Frobenius-at-𝔭 Euler characteristic of SH_N(f) ⊗ Q_ℓ, divided by N𝔭^{N(N−1)}, is a 𝔭-adic unit.

*Remarks.* No smoothness of the projective tangent cone is needed. If e > N, f is never F-pure (every monomial of f^{p−1} has degree > N(p−1)), matching lct ≤ N/e < 1. The repository package on algebraic complexity in characteristic p uses Fedder's criterion for det, per and similar polynomials. Those are not isolated, so Arc–Floer does not apply to them, and nothing there changes.

### Proposition 2.2 (the cusp). PROVED (using the published fpt formula).
Let f = y² − x³ and p ≥ 5. Then R₆ = F × A⁷ with F = {y² − x³ = 1} = E ∖ {∞}, where E : y² = x³ + 1. So p^{−7}#R₆(F_p) = p − a_p(E) ≡ −a_p mod p. By Mustață–Takagi–Watanabe (*F-thresholds and Bernstein–Sato polynomials*, Example 4.3), fpt(f_p) = 5/6 = lct(f) iff p ≡ 1 mod 3. Since E has j = 0, it is ordinary iff p ≡ 1 mod 3, i.e. iff a_p ≢ 0 mod p. Hence

  fpt(f_p) = lct(f) ⇔ p^{−7}·Tr(Frob_p ∣ AH³₆(f_p)_ℓ) = a_p(E) is a p-adic unit, where AH³₆(f_p)_ℓ ≅ H¹_c(F)(−7) because H_c^{12+j}(F × A⁷) = H_c^{j−2}(F).

*Proof of R₆ = F × A⁷.* Write a = ord x and b = ord y. Order 6 with no lower terms forces a ≥ 2 and b ≥ 3. Indeed, 2b < 3a requires 2b = 6; 3a < 2b requires a = 2; and 2b = 3a < 6 is impossible. The coefficient of z⁶ is then y₃² − x₂³, while x₃,…,x₆ and y₄,…,y₆ are free. ∎

### Conjecture 2.3. CONJECTURE.
Let f be quasi-homogeneous with an isolated singularity, weights w_i, weighted degree D, and lct(f) = Σw_i/D ≤ 1. Let F = {f = 1}, which is a summand of AH at order D after the usual normalisation. Then fpt(f_p) = lct(f) iff Frobenius on the middle compactly supported cohomology of F has a nonzero unit-root part. Theorem 2.1 is the case D = N with all weights 1 (where the trace criterion suffices), and Proposition 2.2 is the cusp. For f = x² + y⁵ the condition says p ≡ 1 mod 5, and this matches the known values of fpt for diagonal hypersurfaces (D. Hernández).

---

## 3. Point counts and Igusa zeta functions with angular component

### Theorem 3.1. PROVED (given an embedded log resolution over F_q).
Let f ∈ F_q[x₁,…,x_N] with f(0) = 0. Let h : Y → A^N_{F_q} be an embedded log resolution with exceptional and strict-transform components E_i, numerical data (N_i, ν_i) (f∘h has order N_i and the Jacobian has order ν_i − 1 along E_i), strata E_I°, and covers Ũ_I → E_I° given locally by u·w^{N_I} = 1, where f∘h = u∏_{i∈I}y_i^{N_i} and N_I = gcd_{i∈I} N_i. Put Ũ_{I,0} = Ũ_I ∩ h^{−1}(0). Then

  Σ_{m≥1} #R_m(F_q) q^{−Nm} T^m = Σ_{I≠∅} (q − 1)^{|I|−1} #Ũ_{I,0}(F_q) ∏_{i∈I} q^{−ν_i}T^{N_i} / (1 − q^{−ν_i}T^{N_i}).

*Proof.* The set S_m = {x ∈ (tO)^N : f(x) ≡ t^m mod t^{m+1}} ⊂ F_q[[t]]^N is a union of #R_m(F_q) cosets of t^{m+1}O^N, so μ(S_m) = q^{−N(m+1)}#R_m(F_q). Change variables along h; the K-analytic change of variables holds over K = F_q((t)) in every characteristic (Igusa, *An introduction to the theory of local zeta functions*, §7.4). Arcs contained in the exceptional locus have measure zero. Near a ∈ E_I°(F_q) ∩ h^{−1}(0), the cell {ord y_i = k_i, ac y_i = α_i (i ∈ I), y ≡ a mod t} has measure q^{−N}∏q^{−k_i} and Jacobian factor q^{−Σk_i(ν_i−1)}, and ac(f∘h) = ū(a)∏α_i^{N_i}. The number of α ∈ (F_q^×)^I with ū(a)∏α_i^{N_i} = 1 is (q − 1)^{|I|−1}·#{w ∈ F_q^× : ū(a)w^{N_I} = 1}. Both maps (α ↦ ∏α_i^{N_i} and w ↦ w^{N_I}) have image (F_q^×)^{gcd(N_I, q−1)}, and the fibres match. Summing over k with Σk_iN_i = m gives the formula. This is Denef's computation (Denef, *Report on Igusa's local zeta function*, Sém. Bourbaki 741) with the angular-component condition. It does not use tameness, since Ũ_I is only counted, never required to be étale. ∎

*Unconditional cases.* N = 2 in every characteristic (embedded resolution of curves on smooth surfaces). N = 3 in every characteristic (Cossart–Jannsen–Saito, embedded resolution of surfaces in regular threefolds, arXiv:0905.2191). Any N for the reduction of a characteristic-0 f at all primes where a fixed resolution has good reduction, a finite exclusion that is uniform in m. In general, PROVED MODULO resolution, as in Theorem 3 of the repository package ResolutionFallout (Igusa rationality over F_q((t)) modulo resolution). For f with coefficients in F_q (no t-dependence), the angular-component refinement is the formula above.

### Corollary 3.2. PROVED in the cases of Theorem 3.1.
Σ_m (Σ_j (−1)^j Tr(Frob_q ∣ AH^j_m(f)_ℓ)) q^{−Nm} T^m is the rational function of Theorem 3.1, by the trace formula. For characteristic-0 f and primes outside S_M (Theorem 1.4), the coefficients up to T^M are Frobenius Euler characteristics of SH_m(f) ⊗ Q_ℓ (PROVED MODULO Theorem A). The candidate poles q^{ν_i}T^{−N_i} come from one resolution and are the same at all good primes.

---

## 4. Computability of AH(f) and SH(f)

### Theorem 4.1. PROVED MODULO Lemma 5.1 of hexagon:2612.04147.
There is an algorithm which, given f ∈ Q̄[x₁,…,x_N] and M, outputs a rational basis of every AH^j_m(f) with m ≤ M and the structure constants of ⋆ in these bases. It needs no isolated-singularity hypothesis. If f has an isolated critical point, Theorem A turns the output into the finite-slope pair-of-pants ring SH_{≤M}(f).

*Proof.* (i) The equations of R_m are polynomials in the jet coefficients with coefficients in Q̄. The closure Z is computed by saturation with respect to q (Gröbner bases), and Z₀ by setting q = 0. (ii) Identify C^k = R^{2k}. All of R_m, R_m × R_ℓ, Z₀, R_n and Z|_{[0,1]} (q restricted to the real segment) are semialgebraic over the real algebraic numbers. (iii) Compactly supported cohomology of a semialgebraic set S equals the reduced cohomology of the pair (S̄*, S̄* ∖ S) in a semialgebraic one-point compactification. Effective semialgebraic triangulation compatible with finitely many semialgebraic subsets (cylindrical algebraic decomposition; Basu–Pollack–Roy, *Algorithms in real algebraic geometry*, Ch. 5 and 11) gives simplicial models. In those models, restrictions to closed subsets are simplicial maps, and the Künneth map is the Eilenberg–Zilber map on a product triangulation. (iv) σ_Z: since [0, 1] is compact, Γ([0,1], Rπ_!Q) = RΓ_c(Z|_{[0,1]}), so r₀ and r₁ are the restrictions H_c(Z|_{[0,1]}) → H_c(Z₀), H_c(Z₁). Both are computed on one triangulation compatible with Z₀, Z₁ and ∞, and Z₁ ≅ R_n through Ψ₁, a linear isomorphism. Lemma 5.1 of hexagon:2612.04147 says the composite is fusion. All linear algebra is over Q. ∎

*Complexity.* CAD makes the algorithm doubly exponential in the number Nm of jet variables. Section 5 gives a #P-hard lower bound already for the dimensions at the first nonzero order. We do not know whether the dimensions can be computed in single-exponential time.

---

## 5. Hardness

### Lemma 5.1 (isolatedness by generic high powers). PROVED.
Let g ∈ C[x₀,…,x_n] be homogeneous of degree e ≥ 2 and E > e. For a ∈ C^{n+1} outside a proper Zariski-closed set, f_a = g + Σ a_i x_i^E has an isolated critical point at 0, and its e-jet is g.

*Proof.* For S ⊆ {0,…,n}, consider critical points with x_i ≠ 0 exactly for i ∈ S. For i ∈ S they satisfy a_i = −∂_ig(x)/(E x_i^{E−1}) =: Φ_S(x)_i, a morphism Φ_S : (C^×)^S → C^S; for i ∉ S they satisfy ∂_ig(x) = 0. If Φ_S is not dominant, a_S outside the closure of its image gives no critical points in this stratum. If Φ_S is dominant, the fibres over a dense open subset of C^S are finite. Intersecting these dense opens over all S, the critical locus of f_a is finite, so 0 is isolated in it. ∎

### Theorem 5.2. PROVED (arc side); PROVED MODULO Theorem 10.3 of hexagon:2612.04158 (Floer side).
Let G be a graph on vertices 1,…,n with edge set E(G), and h = ∏_{ij∈E(G)}(x_i − x_j). Put g = x₀h, e = |E(G)| + 1, N = n + 1, and f_a = g + Σ_{i=0}^n a_i x_i^{e+1}. Then for every a:

  dim AH^j_e(f_a) = b_{2e−2−j}(M(A_G)),

where M(A_G) = C^n ∖ V(h) and Σ_k (−1)^k b_k q^{n−k} = χ_G(q) is the chromatic polynomial (Orlik–Solomon). So any algorithm computing (f, m, j) ↦ dim AH^j_m(f), with f given as an arithmetic formula, computes χ_G(3) after polynomially many calls, and the problem is #P-hard. For a outside a proper Zariski-closed set, f_a has an isolated critical point (Lemma 5.1), and dim SH^j_e(f_a) = b_{2e−2−j}(M(A_G)).

*Proof.* As in Theorem 2.1(a), R_e(f_a) = F_g × A^{N(e−1)} with F_g = {x₀h(x) = 1}. The map x ↦ (1/h(x), x) is an isomorphism C^n ∖ V(h) → F_g. Since M = M(A_G) is smooth of dimension n, Poincaré duality gives dim H_c^{2n−k}(M) = b_k(M). Now 2ed + j − 2N(e−1) = 2n − 2e + 2 + j (with d = n), so dim AH^j_e = dim H_c^{2n−(2e−2−j)}(M) = b_{2e−2−j}(M). The graphic arrangement has characteristic polynomial χ_G, and π(A_G, t) = Σ b_k t^k = (−t)^n χ_G(−1/t). Evaluating χ_G(3) counts proper 3-colourings, a #P-complete problem. The formula for f_a has size polynomial in |E(G)|. Theorem 10.3 gives the Floer statement for isolated f_a. Since AH_e depends only on the e-jet, the answer does not depend on a. ∎

*Encoding caveat.* With dense monomial input, h has exponentially many monomials, so the reduction above is polynomial only for formula or circuit input. For sparse input there is a randomized route: take h = x₁⋯x_n·h₀ with h₀ having random coefficients on a prescribed support. Then P^{n−1} ∖ V(h) is a torus hypersurface complement, whose Euler characteristic is ±(n−1)! times a normalized volume (Kouchnirenko), and lattice-polytope volume is #P-hard (Dyer–Frieze). The isolatedness step then needs a degree bound for the exceptional set of Lemma 5.1, which we did not write out.

---

## 6. Isomorphism and finite generation

### Theorem 6.1. PROVED.
(a) For K ∈ {C, R} and given f, g ∈ Q̄[x] and M, it is decidable whether AH_{≤M}(f) ⊗ K ≅ AH_{≤M}(g) ⊗ K as unital bigraded algebras. Here AH_{≤M} := AH/AH_{>M}, the quotient by the ideal of orders > M.
(b) AH(f) ⊗ C ≅ AH(g) ⊗ C as bigraded algebras iff AH_{≤M}(f) ⊗ C ≅ AH_{≤M}(g) ⊗ C for every M. Hence complex isomorphism of the full algebras is a Π⁰₁ property of (f, g).

*Proof.* (a) Theorem 4.1 gives the structure constants. An isomorphism is a tuple of invertible matrices, one for each (m, j) with m ≤ M, satisfying polynomial equations. Existence over C is decidable by the effective Nullstellensatz, and over R by Tarski–Seidenberg.
(b) Let X_M be the variety of bigraded isomorphisms of the truncations, with restriction maps ρ : X_{M+1} → X_M. Suppose every X_M is nonempty. For fixed M, the images ρ(X_{M'}) for M' ≥ M form a descending chain of nonempty constructible subsets. Over the uncountable algebraically closed field C, such a chain has nonempty intersection X_M^∞: a variety over C is not a countable union of proper closed subsets. Apply Noetherian induction to the closures. For x ∈ X_M^∞, the fibres ρ^{−1}(x) ∩ ρ(X_{M'}) are again a descending chain of nonempty constructible sets, so x lifts to X_{M+1}^∞. A compatible sequence gives a full isomorphism. ∎

*Over Q.* The truncated question asks whether a torsor under the linear algebraic group Aut(AH_{≤M}(f)) has a rational point. Decidability of rational orbit problems for linear algebraic groups is attributed to Grunewald–Segal (Ann. of Math. 112 (1980)); we did not re-check that their scope covers non-reductive automorphism groups. The compactness in (b) fails over Q, so full rational isomorphism is a priori only Σ¹₁. Since Z is Diophantine in Q (Bhargava–Burungale, arXiv:2611.16130), arbitrary Diophantine questions over Q are undecidable. Any decision procedure for the rational problem must therefore use the group structure.

### Theorem 6.2 (finite generation of the degree-zero Floer ring). PROVED MODULO Theorem 12.1 and Corollary 13.3 of hexagon:2612.04147 and §15.1 of hexagon:2612.04158.
There is an algorithm which, given f ∈ Q̄[x₁,…,x_N] (N ≥ 3) with an isolated critical point, decides whether f^{−1}(0) has a canonical singularity. If it does, the algorithm decides whether SH⁰(f) is finitely generated over Q.

*Proof.* Compute an embedded log resolution effectively (Bierstone–Milman and Villamayor give constructive algorithms). For an isolated normal Gorenstein singularity: canonical ⇔ klt ⇔ (A^N, f^{−1}(0)) plt near 0, by inversion of adjunction ⇔ a_i := ν_i − N_i > 0 for every exceptional E_i. This is checkable on the data. If canonical, compute E = d·max_i(ν_i/a_i) and M = 2E + 1 as in Theorem 12.1, and compute dim AH⁰_M(f) by Theorem 4.1. By Corollary 13.3 and §15.1, SH⁰(f) ≅ AH⁰(f) is finitely generated iff AH⁰_M(f) = 0. ∎

*Caveat.* The bound in Theorem 12.1 is read from a garbled text extraction as E = d·max(ν_i/a_i). The decidability statement only needs some computable bound in terms of resolution data, which the proof of Theorem 12.1 provides.

---

## 7. K₀ classes versus the ring

### Proposition 7.1. Classes PROVED; ring isomorphism PROVED MODULO Theorem A and deformation invariance.
Let f_λ = x³ + y³ + z³ + λxyz with λ³ ≠ −27, and let E_λ ⊂ P² be the elliptic curve f_λ = 0.
(a) R₃(f_λ) = F_λ × A⁶ with F_λ = S_λ ∖ E_λ, where S_λ = {f_λ = w³} ⊂ P³ is a smooth cubic surface. So [R₃(f_λ)] = (1 + 7L + L² − [E_λ])L⁶ in K₀(Var_C).
(b) If E_λ and E_λ' are not isogenous, then [R₃(f_λ)] ≠ [R₃(f_λ')] in K₀(Var_C), and even after applying the motivic measure K₀(Var_C) → K₀(Num_Q) (numerical motives).
(c) AH(f_λ) ≅ AH(f_λ') as bigraded Q-algebras for all λ, λ' with λ³, λ'³ ≠ −27.

*Proof.* (a) Proceed as in Theorem 2.1(a). S_λ is the cyclic triple cover of P² branched along the smooth cubic E_λ, so it is smooth. Its hyperplane section w = 0 is E_λ, and a smooth complex cubic surface has class 1 + 7L + L².
(b) The motivic measure to K₀(Chow_Q) (Gillet–Soulé, Guillén–Navarro Aznar), followed by the passage to numerical motives, sends [E] to 1 + [h¹(E)] + L. Numerical motives form a semisimple abelian category (Jannsen), so K₀(Num_Q) is free on simple objects, and tensoring with L permutes those simple objects. The motives h¹(E_λ) and h¹(E_λ') are non-isomorphic simple objects when the curves are not isogenous. So the difference of the classes is ([h¹(E_λ')] − [h¹(E_λ)])L⁶ ≠ 0.
(c) The polynomials f_λ are homogeneous with smooth projective tangent cones, so their Milnor fibrations (of any radius) form a smooth family over the connected parameter space. The Liouville domains and exact monodromies deform smoothly. Finite-slope fixed-point Floer cohomology and its pair-of-pants product are invariant under such deformations (Uljarević, arXiv:1404.2128; McLean, arXiv:1608.07541). Apply Theorem A. ∎

So the motivic class of a single contact locus already separates singularities that the Arc–Floer ring cannot. In the other direction, AH(f) together with its mixed Hodge structure determines only the Hodge–Deligne specialization of [R_m].

*Nilpotents.* Non-reducedness of K₀(Var_k) in characteristic 0 (repository package GrothendieckRingNotReduced) uses abelian varieties of dimension ≥ 4 over C. We do not know whether a nonzero nilpotent can arise as a difference [R_m(f)] − [R_m(f')] for isolated singularities f, f' with isomorphic Arc–Floer rings. The trick of Theorem 5.2 (g = x₀h gives F_g ≅ C^{N−1} ∖ V(h)) realizes complements of arbitrary homogeneous hypersurfaces. But abelian varieties of dimension ≥ 2 are never hypersurfaces, so it does not realize the nilpotent classes directly. OPEN.

*Non-A¹-invariant motives.* The construction of Lemma 1.2 needs A¹-invariance for constant coefficients (Γ(A¹, j_!1) = 0). In the non-A¹-invariant motivic spectra of Annala–Hoyois–Iwasa this step fails as stated. Through Park's equivalence with logarithmic motivic spectra (arXiv:2612.15717), we found no refinement of fusion beyond its A¹-localization. This is consistent with the splitting of K-theory of compact motivic spectra off SH (repository package KTheoryOfMotivicSpectraSplitsOffSH). This is a negative finding, not a theorem.

---

## 8. Characteristic p: specialization can break

### Proposition 8.1. PROVED (OBSTRUCTION).
Let p be odd, f̃ = y² + x^p + x^{p+1} ∈ Z[x, y], and f_p its reduction mod p.
(a) f_p has an isolated critical point at 0 over F̄_p with Milnor number p. Over C, f̃ is of type A_{p−1}, with μ = p − 1.
(b) R_p = {x₁^p = 1} × A^{(p−1)+(p+1)/2} in every characteristic. Over C this has p components, so AH_p(f̃) = AH^{p−1}_p(f̃) ≅ Q^p. Over F̄_p the equation x₁^p = 1 has the single solution x₁ = 1, so ℓ-adic AH_p(f_p) = AH^{p−1}_p(f_p) ≅ Q_ℓ.
(c) Over C, χ(AH_p(f̃)) = p = Λ(φ^p) for A_{p−1}, consistent with Denef–Loeser and Theorem 10.3.

*Proof.* (a) In characteristic p, ∂_x f_p = x^p and ∂_y f_p = 2y, and dim F̄_p[[x, y]]/(x^p, y) = p. (b) Write a = ord x and b = ord y. Order p is odd, so it cannot equal 2b. If pa < 2b, then a = 1, the coefficient of z^p is x₁^p, and b ≥ (p+1)/2. If 2b = pa, then a is even and the order is ≥ 2p. The free coordinates are x₂,…,x_p and y_b,…,y_p, so dim = (3p − 1)/2 and j = 2·dim − 2p = p − 1. (c) By Thom–Sebastiani, the monodromy eigenvalues on H¹ are −ζ_p^k for k = 1,…,p−1. Their p-th powers are −1, so Λ(φ^p) = 1 + (p − 1). ∎

Consequence: there is no specialization isomorphism AH(lift) ⊗ Q_ℓ ≅ AH_ℓ(reduction), even at orders m ≤ μ and even when the reduction keeps an isolated singularity. The mechanism is that the μ_p-torsor {x₁^p = 1} becomes radicial in characteristic p. Any ℓ-adic Arc–Floer statement in characteristic p must therefore involve the wild part of the monodromy. (Deligne's Milnor formula μ = rank Φ + Swan shows that the Milnor number jumps here exactly through the Swan conductor.)

### Conjecture 8.2 (tame specialization). CONJECTURE.
Let f̃ be defined over a complete DVR with residue characteristic p, with an isolated critical point on both fibres and equal Milnor numbers, so that the Swan conductor vanishes. Then AH_ℓ(f_p) ≅ AH(f̃) ⊗ Q_ℓ as bigraded algebras, compatibly with Lemma 1.2.

---

## 9. Remarks on the source

- Lemma 1.1 gives an independent algebraic proof of the support property used for restricted fusion (Lemma 2.1 and Lemma 5.1 Step 1 of hexagon:2612.04147). We found no problem with that step.
- The phases of λ₁, λ₂ in (2.2) of hexagon:2612.04158 and (5.1) of hexagon:2612.04147 are garbled in our text extraction. What is needed is λ_i^{m_i}∏_{j≠i}(b_i − b_j)^{m_j} = 1, which the companion states explicitly after (5.1). With e^{−πi/m} alone, this holds only for one parity of ℓ. A reader should check the phase against the PDF.
- Our results that use Theorem A, Theorem 10.3, Theorem 12.1 or Corollary 13.3 inherit the authors' own caveat that the AI-generated content is not yet verified.

## 10. Open questions

1. Associativity and graded commutativity of ℓ-adic fusion at the finitely many primes excluded by Theorem 1.4.
2. Is the bigraded Poincaré series Σ dim AH^j_m(f) S^j T^m rational? It is for f = xy and for the cusp (from the tables of hexagon:2612.04158 §15). The Euler-characteristic and Frobenius specializations are rational (Theorem 3.1, Denef–Loeser).
3. Finite determination: is AH(f) determined by AH_{≤M(f)}(f) for a computable M(f)? A positive answer would make complex isomorphism of full Arc–Floer rings decidable (Theorem 6.1(b)).
4. Are the dimensions of AH computable in single-exponential time?
5. Is it decidable, for fixed j, whether AH^j_m(f) ≠ 0 for some m? The question is Σ⁰₁ by Theorem 4.1.
6. Is there an ℓ-adic Arc–Floer theorem in characteristic p, with a Floer side replaced by a fixed-point theory of the tame monodromy acting on vanishing cycles? Proposition 8.1 shows that wild ramification must enter.
7. Conjecture 2.3 (fpt = lct via unit roots of Frobenius on the leading-fibre summand), beyond D = N and the cusp.
8. Can a nonzero nilpotent of K₀(Var_C) be a difference of classes of contact loci of singularities with isomorphic Arc–Floer rings?

## 11. Relation to earlier entries in this repository

- **ResolutionFallout** (Theorem 3, rationality of Igusa's zeta function over F_q((t)) modulo resolution). Theorem 3.1 here is the angular-component refinement for f ∈ F_q[x]. It is unconditional for N ≤ 3 and at good primes, and it gains an ℓ-adic and (via Theorem A) Floer interpretation. That entry's conditional status is unchanged for f with t-dependent coefficients.
- **ResolutionFallout, fourth pass (fpt = lct = 1 for det, per, …).** Those polynomials are not isolated, so Arc–Floer does not apply. Theorem 2.1 is the isolated-singularity analogue of the Fedder computation used there. No change.
- **GrothendieckRingNotReduced / GrothendieckRingNilradical.** Proposition 7.1 shows that classes of contact loci are finer than Arc–Floer rings. Whether nilpotents appear among such differences is open (question 8). No change to those entries.
- **LogCanonicalThresholdLimitsCharP.** Jet-theoretic thresholds in characteristic p are visible to ℓ-adic AH through the dimensions of R_m. Proposition 2.2 shows that F-thresholds need the Frobenius action, not just the Betti numbers. No change.
- **MotivicSpectraAreLogarithmicConsequencesIndex** (and its packages). Fusion lives in A¹-invariant theories (Lemma 1.2), and we found nothing new on the non-A¹ side. No change.
- **Decidability atlases** (for example LogicalFormOfDecidabilityQuestions and DecidabilityTablesForRingOperations). Theorem 6.1 adds a natural Π⁰₁ (over C) and a priori Σ¹₁ (over Q) isomorphism problem from symplectic topology.

## Credits

- hexagon:2612.04158, *The Arc-Floer Conjecture* (part of N. Budur's "Loops and mirrors" project). Theorem A, Theorem 10.3, §15. The paper states that its AI-generated content has not yet been verified.
- hexagon:2612.04147, N. Budur (contrib.), *Fusion product on compactly supported cohomology of arc contact loci*. Theorems A, B, D, G; Lemmas 4.1 and 5.1; Theorem 5.2; Theorem 12.1; Corollary 13.3. Same caveat.
- N. Budur, J. Fernández de Bobadilla, Q. T. Lê, H. D. Nguyen, *Cohomology of contact loci*, arXiv:1911.08213.
- J. Denef, F. Loeser, *Lefschetz numbers of iterates of the monodromy and truncated arcs*, Topology 41 (2002); *Motivic Igusa zeta functions*; J. Denef, *Report on Igusa's local zeta function*, Sém. Bourbaki 741.
- J.-I. Igusa, *An introduction to the theory of local zeta functions*.
- M. McLean, *Floer cohomology, multiplicity and the log canonical threshold*, arXiv:1608.07541. I. Uljarević, arXiv:1404.2128.
- P. Deligne, SGA 4½ (*Théorèmes de finitude*), SGA 7 (Milnor formula). D.-C. Cisinski, F. Déglise, *Triangulated categories of mixed motives*. EGA II, IV.
- J. Fresnel, M. van der Put, *Rigid analytic geometry and its applications*.
- R. Fedder (F-purity criterion). M. Mustață, S. Takagi, K.-i. Watanabe, *F-thresholds and Bernstein–Sato polynomials*. D. Hernández (F-invariants of diagonal hypersurfaces). B. Bhatt, A. Singh, *The F-pure threshold of a Calabi–Yau hypersurface*.
- V. Cossart, U. Jannsen, S. Saito, arXiv:0905.2191. E. Bierstone, P. Milman; O. Villamayor (constructive resolution).
- S. Basu, R. Pollack, M.-F. Roy, *Algorithms in real algebraic geometry*. P. Orlik, L. Solomon. A. Kouchnirenko. M. Dyer, A. Frieze.
- F. Grunewald, D. Segal, *Some general algorithms I, II*, Ann. of Math. 112 (1980).
- H. Gillet, C. Soulé; F. Guillén, V. Navarro Aznar (motivic measures); U. Jannsen (semisimplicity of numerical motives).
- M. Bhargava, A. Burungale, arXiv:2611.16130 (Z is Diophantine in Q).
- D. Park, *Motivic spectra are logarithmic*, arXiv:2612.15717.
