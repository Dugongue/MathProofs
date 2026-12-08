# Compact certificates for integral pencil isomorphism: proofs

Written proof, not independently audited.

## 0. Setting

A tensor of format 2 × n × n over Z is read in the bilinear-map model t : Z² × Zⁿ → Zⁿ. Its mode-1 slices M_1 = t(e_1, ·) and M_2 = t(e_2, ·) are integer n × n matrices, and its **pencil form** is the binary form F(x, y) := det(xM_1 + yM_2) of degree n. Isomorphism means (α, β, γ) ∈ GL_2(Z) × GL_n(Z) × GL_n(Z) with γ(t(x, y)) = t'(αx, βy).

**The class 𝒫_n.** Tensors whose pencil form F is irreducible over Q of degree n ≥ 3. Membership is decidable in polynomial time by factoring F over Q (Lenstra–Lenstra–Lovász). The set 𝒫_n is GL_2(Z) × GL_n(Z)²-invariant, because substitution and scaling preserve irreducibility. The case n = 2 is the non-square-discriminant cube case of the package CompactCertificatesForIntegralCubeIsomorphism.

s denotes the input bit length.

## 1. Normal form and isomorphisms

**Lemma 1.1.** Let t ∈ 𝒫_n. Then M_1 is invertible over Q, the matrix T := M_1^{-1}M_2 has irreducible characteristic polynomial, and K := Q[T] is a number field of degree n. Write θ for the class of T, U := Q + Qθ ⊂ K and L_1 := Z + Zθ. Then t is isomorphic over Z to

  t_{(θ, L_2, L_3)} : L_1 × L_2 → L_3,  (x, y) ↦ xy,

for full lattices L_2, L_3 ⊂ K with L_1L_2 ⊆ L_3. The data are computable in polynomial time.

*Proof.* Since F is irreducible of degree ≥ 2, y does not divide F, so F(1, 0) = det M_1 ≠ 0. Also det(s M_1 − M_2) = det(M_1)·χ_T(s) is F(s, −1) up to sign, which is irreducible of degree n.

Qⁿ is a module over the field Q[T] of dimension n over Q, so any v_0 ≠ 0 is cyclic. Put Φ_1(a + bθ) := ae_1 + be_2, Φ_2(ξ) := ξ(T)v_0, Φ_3(ξ) := M_1ξ(T)v_0. Then t(Φ_1(a + bθ), Φ_2ξ) = M_1(a + bT)ξ(T)v_0 = Φ_3((a + bθ)ξ). Set L_2 := Φ_2^{-1}(Zⁿ) and L_3 := Φ_3^{-1}(Zⁿ). ∎

**Lemma 1.2 (all isomorphisms).** The isomorphisms t_{(θ, L_2, L_3)} → t_{(θ', L'_2, L'_3)} over Z are exactly

  (α, β, γ) = (u·φ|_U, λφ, uλφ),

where φ : K → K' is a field isomorphism and u, λ ∈ K'^× satisfy

  uφ(L_1) = L'_1,  λφ(L_2) = L'_2,  uλφ(L_3) = L'_3.   (★)

*Proof.* Extend to Q-linear bijections a : U → U' and b, c : K → K' with c(xy) = a(x)b(y) for x ∈ U, y ∈ K.

- u := a(1) ≠ 0, so u ∈ K'^×, and c = u·b.
- Put τ := u^{-1}a(θ). Then b(θy) = τ·b(y), hence b(p(θ)y) = p(τ)b(y) for every polynomial p. Applying this to the minimal polynomial m of θ gives m(τ)b(y) = 0, so m(τ) = 0.
- Thus φ : θ ↦ τ is a field embedding K → K', bijective by degrees, and b = λφ with λ := b(1).
- a(1) = u and a(θ) = uφ(θ), so a = uφ on U, and c = uλφ.

The lattice conditions are (★). Conversely such triples are isomorphisms. ∎

**Lemma 1.3 (finitely many outer parts).** For each φ there are at most two u satisfying uφ(L_1) = L'_1, and they differ by sign. The admissible pairs (φ, u) are computable in polynomial time.

*Proof.* If u and u' both work, v := u'/u satisfies vL'_1 = L'_1. So v = a + bθ' and vθ' = c + dθ' with rational a, b, c, d, hence bθ'² + (a − d)θ' − c = 0. Since deg θ' = n ≥ 3, b = c = 0 and a = d, so v ∈ Q with vL'_1 = L'_1, which forces v = ±1.

Computation:
1. The embeddings φ correspond to the roots τ of m in K'. There are at most n of them, and they are found by factoring m over K' in polynomial time (Lenstra 1983; Landau 1985).
2. For each τ, the conditions u = p + qθ' and uτ = r + sθ' are 2n linear equations over Q in (p, q, r, s). The solution space has dimension ≤ 1 by the argument above.
3. Take the primitive integral solution and check that [[p, q], [r, s]] ∈ GL_2(Z). ∎

## 2. Compact representations in degree n

Let K' have degree n, with archimedean places v of local degree n_v ∈ {1, 2}, and Log x := (log|σ_v x|)_v. Write Log x = (log|Nx|/n)·𝟙 + r(x), where r(x) lies in the trace-zero hyperplane Σ n_v r_v = 0.

Fix the order O_* := Z[cθ'], where c ∈ Z clears the denominators of the minimal polynomial of θ'. Let D_* be its discriminant, of bit length poly(s).

**Lemma 2.1 (Minkowski step).** For every target vector (t_v) with Σ n_v t_v = ½ log D_*, there is ν ∈ O_* \ {0} with t_v − ½ log D_* ≤ log|σ_vν| ≤ t_v for all v, and 1 ≤ |Nν| ≤ √D_*.

*Proof.* The box {|x_v| ≤ e^{t_v}} has volume 2^{r_1}π^{r_2}√D_*. This is at least 2ⁿ·covol(O_*) = 2^{n−r_2}√D_*, so Minkowski's theorem gives ν. The lower bounds come from |Nν| ≥ 1. ∎

**Proposition 2.2 (existence).** Let λ ∈ K'^× with ‖r(λ)‖_∞ ≤ 2^k. Take t_j := (log D_*/2n)𝟙 + 2^{j−k}r(λ), and λ_j ∈ O_* from Lemma 2.1 (0 ≤ j ≤ k). Put ρ_j := λ_{j−1}²/λ_j for 1 ≤ j ≤ k, and ρ_{k+1} := λ_k/λ. Then

  λ = λ_0^{2^k} ∏_{j=1}^{k} ρ_j^{−2^{k−j}} ρ_{k+1}^{−1}.

All conjugates of λ_0 and of every ρ_j are bounded by D_*^{O(1)}, and those of ρ_{k+1} by D_*^{O(1)}|Nλ|^{−1/n}. Moreover ρ_j ∈ N(λ_j)^{-1}O_*, because N(x)/x ∈ Z[x] for x ∈ O_*. So all factors have polynomial bit length: coordinates are recovered from the conjugates by the inverse Vandermonde matrix of cθ', whose entries have polynomial bit length.

*Proof.* As in the quadratic case (companion package, Prop. 4.2). Since 2t_{j−1} − t_j = (log D_*/2n)𝟙, every |log|σ_vρ_j|| is ≤ log D_*. ∎

**Proposition 2.3 (verification).** Given an order O, fractional O-modules M and M', and the data of Prop. 2.2, one can decide deterministically in polynomial time whether λM = M'. The algorithm computes the ideal chain I_j = ρ_j^{-1}I_{j−1}² with I_0 = λ_0O, which satisfies I_j = λ_jO, and then compares ρ_{k+1}^{-1}I_kM with M'.

On honest data, λ_j ∈ O_K' ⊆ N_O^{-1}O, where N_O is any integer with N_O·O_K' ⊆ O. So the Hermite forms have index ≤ N_Oⁿ√D_* and the chain stays polynomial. The answer is correct for any data, as in the quadratic case. ∎

**Lemma 2.4 (short exponents exist).** Let W ⊆ O_K'^× have finite index e. Every coset λ^0W contains λ with log‖r(λ)‖_∞ ≤ poly(n, log D_*, log e).

*Proof.*
1. Log W ⊇ e·Log O_K'^×, so the covering radius of Log W is at most e·Σ‖b_i‖ for any basis (b_i) of the unit lattice Λ of O_K'.
2. Minkowski's second theorem gives successive minima of Λ with ∏μ_i ≤ γ_n·covol(Λ). Here covol(Λ) is a multiple of the regulator R_{K'} that is polynomial in n.
3. μ_1 ≥ m_n > 0 by a lower bound for the Mahler measure of non-torsion units: Blanksby–Montgomery give log M(u) ≥ 1/(52n log 6n).
4. R_{K'} ≤ hR ≤ √|D_{K'}|·(c log|D_{K'}|)^{n−1} (Landau; explicit forms by Louboutin), and |D_{K'}| ≤ D_*.
5. Hence Λ has a basis of length ≤ exp(poly(n, log D_*)), and the claim follows. ∎

## 3. Theorem C

**Theorem C.** Isomorphism over Z of tensors in 𝒫_n (n ≥ 3, n part of the input) is in NP, with compact certificates verifiable deterministically in polynomial time.

*Proof.* The verifier computes both normal forms (Lemma 1.1) and the admissible pairs (φ, u) (Lemma 1.3). The certificate names one pair and gives λ in the compact form of Prop. 2.2.

By (★), the admissible λ form λ^0W with W := O(L'_2)^× ∩ O(L'_3)^×. W contains the units ≡ 1 mod N·O_K', where N := ab for integers a, b with aO_K' ⊆ L'_i ⊆ b^{-1}O_K' (i = 2, 3). So e := [O_K'^× : W] ≤ Nⁿ. By Lemma 2.4 some admissible λ has k = poly(s).

The verifier checks λφL_2 = L'_2 and λ·(uφL_3) = L'_3 by Prop. 2.3. Both sides are explicit lattices: uφL_3 has polynomial size because u is explicit. The witness is (Φ'_1^{-1}uφΦ_1, Φ'_2^{-1}λφΦ_2, Φ'_3^{-1}uλφΦ_3), with the middle and last factor in compact form. ∎

**Proposition 3.1 (hardness).** Let O be an order containing a given primitive element θ, and I an invertible O-ideal. Then I is principal iff t_{(θ, I, I)} ≅ t_{(θ, O, O)}. So principal-ideal testing for such orders reduces to TI over Z on 𝒫_n by a Karp reduction (after a basis change making θ the second mode-1 basis vector).

*Proof.*
- If I = γO, then (id, 1, γ^{-1}) satisfies (★).
- Conversely, (★) gives λφ(I) = O. In particular O(φI) = O, so φ(O) = O and φ(I) is a principal O-ideal, hence I = φ^{-1}(φI) is principal.

The tensor lies in 𝒫_n because its pencil form is a nonzero multiple of the norm form on Z + Zθ, which is irreducible since θ is primitive of degree n. ∎

## 4. Remarks and limits

- The only feature beyond the cube case is the two-dimensional mode L_1 = Z + Zθ. It is not a lattice in K but pins φ down to at most n choices, and u to a sign (Lemma 1.3). The single multiplier λ must then satisfy two coupled lattice equations, which is why we need W = O(L'_2)^× ∩ O(L'_3)^× and cannot simply quote principal-ideal testing.
- Plain witnesses: for n = 2 they can be exponential (earlier package). For n ≥ 3 we did not prove an exponential lower bound. A coset λ^0W might contain small elements in some unit direction, so the cube argument does not transfer directly.
- Reducible pencil forms (repeated or several irreducible factors, singular pencils) are not covered. The algebra K becomes a product of fields or a non-reduced algebra, and the mode-1 constraint no longer pins φ to finitely many choices when a factor has degree ≤ 2.
