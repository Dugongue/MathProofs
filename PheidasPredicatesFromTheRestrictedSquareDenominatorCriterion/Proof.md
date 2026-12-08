# Pheidas predicates from the restricted square-denominator criterion: proofs

**Status: written proof, not independently audited.**

## 0. Setting and sources

K is a number field of degree n. Diophantine means parameter-free Diophantine over K. For b ∈ K and a prime 𝔭 of K, v_𝔭 is the normalised valuation. N_odd(x) = n^{−1} Σ log N𝔭 over the primes with v_𝔭(x) positive and odd. h is the absolute logarithmic Weil height and h_fin(b) = n^{−1} log N(𝔡_b), where 𝔡_b is the denominator ideal of b, so h_fin(b) = [L:ℚ]^{−1} Σ_P max(0, −v_P(b)) log NP in any finite extension L.

**BB** = M. Bhargava, A. Burungale, *A Diophantine definition of ℤ in ℚ*, arXiv 2611.16130v2. Read at source:

- Theorem A: ℤ is a Diophantine subset of ℚ.
- Lemma 2.2: for c ∈ ℚ^×, if (1 − c)(s⁴ − c²)(t⁴ − c²) = z² has a rational solution then c has a square denominator; conversely a solution exists if c has a square denominator and 0 < c < 1, v₂(c) ≥ 3, sqf(c) ≡ 7 (mod 8). Here sqf(c) is the signed squarefree integer in cℚ^{×2}, and "square denominator" means every negative valuation of c is even.

**PV** = H. Pasten, X. Vidaux, *On Hilbert's tenth problem for number fields*, arXiv 2611.24748v1. Read at source: a *Pheidas predicate* is a Diophantine Φ ⊆ K with (Ph1) every rational with square denominator lies in Φ, and (Ph2) for 𝔭 outside a finite set S and b ∈ Φ, v_𝔭(b) is not a negative odd integer. Their Theorem 3.1 obtains Φ from "Definition 3.1 and Proposition 3.14" of BB, which is the numbering of v1 (Burungale alone); v2 contains only the restricted converse above. Their §4–7: fix E/ℚ with 0 < rank E(ℚ) = rank E(K), m ≥ 1 with mE(K) ⊆ E(ℚ), Γ = mE(K), Γ′ = {R ∈ Γ \ {O} : x(R)y(R) ≠ 0}, λ = −x/y for a minimal Weierstrass model, A = {λ(U)/λ(V) : U, V ∈ Γ′} ⊆ ℚ^×. For squarefree G ∈ ℤ[T] they define

Θ(t): G(t) ≠ 0 ∧ ∃ α, β ∈ A: (α − G(t))²/G(t)³ ∈ Φ ∧ (β − t)²/α ∈ Φ.

Lemma 5.1: Θ(n) for n ∈ ℤ with G(n) ≠ 0. Lemma 6.1 and 6.2 use only (Ph2) and α, β ∈ ℚ. Lemma 6.2: if Θ(b) and σ(b) ≠ b for an embedding σ, then N_odd(G(b)) ≤ h(b − σ(b)) + O(1).

The earlier repository package *HilbertTenthOverNumberFieldsFromZDiophantineInQ* (Theorem 3.2 there) proves, assuming BB Theorem A: if some Diophantine X ⊆ K has ℤ \ X and X \ ℚ finite, then ℤ is Diophantine in K and H10(K) is Σ1-complete. We use this as step (f) ⇒ (a).

## 1. A twisted predicate from Lemma 2.2

Let Ψ(c) :⟺ ∃ s, t, z ∈ K: (1 − c)(s⁴ − c²)(t⁴ − c²) = z². Let

M₀ = {ε 2^a m : ε = ±1, a ∈ {0, 1}, m ∈ {1, 3, 5, 7}} (16 integers), Φ′(c) :⟺ ⋁_{μ ∈ M₀} Ψ(μc).

Φ′ is Diophantine (disjunction = product).

**Lemma 1.1 ((Ph2) for Φ′).** Let S₀ be the primes of K above 2, 3, 5, 7. If Φ′(c) holds in K and 𝔭 ∉ S₀, then v_𝔭(c) is not negative and odd. Also Φ′(0) holds.

*Proof.* Ψ(0) holds with s = t = z = 0. For c ≠ 0: the "only if" half of BB Lemma 2.2 holds verbatim over any number field (valuation argument; the earlier package, Proposition 4.1): if Ψ(μc) then v_𝔭(μc) is not negative odd for any 𝔭. For 𝔭 ∉ S₀, v_𝔭(μc) = v_𝔭(c). ∎

**Lemma 1.2 (parity normalisation).** Let r ∈ ℚ^×. There is μ ∈ M₀ such that μr > 0, v₂(μr) is even and sqf(μr) ≡ 7 (mod 8).

*Proof.* Write r = ±2^e u with u > 0 having odd numerator and denominator. Pick a ≡ e (mod 2), ε equal to the sign of r. Then μr = 2^{a+e} m u with a + e even, and sqf(μr) = sqf(m u′) where u′ is the odd integer u·(denominator of u)². For odd x > 0 one has sqf(x) ≡ x (mod 8), since x = sqf(x)·w² with w odd and w² ≡ 1 (mod 8). So sqf(μr) ≡ m u′ (mod 8). As u′ is odd, m ∈ {1, 3, 5, 7} can be chosen with m u′ ≡ 7. ∎

## 2. Elliptic approximation at the real place as well

**Lemma 2.1.** Let k ≠ 0 and M ≥ 2 be integers and ε > 0. There is α ∈ A with α − k ∈ Mℤ_p for every p | M and |α − k| < ε.

*Proof.* As in PV Lemma 4.1, fix a non-torsion P ∈ Γ′, for each p | M an open subgroup H_p ⊆ E(ℚ_p) of finite index on which λ is a formal-group parameter with λ(H_p) ⊆ Mℤ_p and xy ≠ 0 on H_p \ {O}, and s ≥ 1 divisible by every [E(ℚ_p) : H_p]. Put Q = [2s]P. Then Q is non-torsion, lies in every H_p, and lies in the identity component E(ℝ)⁰ ≅ ℝ/ℤ (the component group of E(ℝ) has order ≤ 2). A non-torsion point of a circle group generates a dense subgroup, so infinitely many j ≥ 1 have [j]Q in any neighbourhood of O.

The function λ is a smooth chart of the real Lie group E(ℝ) at O with λ(O) = 0, and multiplication by k has differential k at O. Hence λ([k]V)/λ(V) → k as V → O in E(ℝ), V ≠ O. Choose j with V = [j]Q so close to O that |λ([k]V)/λ(V) − k| < ε, avoiding the finitely many j for which V or [k]V has x = 0 (y = 0 cannot occur: V is non-torsion). Then V, U = [k]V ∈ Γ′, α = λ(U)/λ(V) ∈ A, |α − k| < ε, and for p | M the formal-group computation of PV, [k](z) = kz + z²F_k(z) with F_k ∈ ℤ[[z]], gives α − k = λ(V)F_k(λ(V)) ∈ Mℤ_p. ∎

## 3. Theorem A: Pasten–Vidaux runs on BB v2

Let Θ′ be Θ with Φ replaced by Φ′.

**Lemma 3.1 (integers satisfy Θ′).** If n ∈ ℤ, n ≠ 0 and G(n) ≠ 0, then Θ′(n) holds in K, with rational witnesses α, β.

*Proof.* Put g = G(n) ≠ 0 and N = 2.

First membership. Apply Lemma 2.1 with k = g, M = 2^N · 105 · g², and ε small (fixed below). Let μ ∈ M₀ be given by Lemma 1.2 for r = g; c₁ := μ(α − g)²/g³ = μg·((α − g)/g²)². We check the hypotheses of BB Lemma 2.2 for c₁ (or c₁ = 0, where Ψ holds trivially).
- Square denominator. For p ∤ M, v_p(c₁) = 2v_p(α − g) is even. For odd p | M, v_p(α − g) ≥ v_p(M) ≥ 2v_p(g), and v_p(α − g) ≥ 1 when p | 105; so v_p(c₁) = v_p(μ) + 2v_p(α − g) − 3v_p(g) ≥ 0.
- v₂: v₂(α − g) ≥ N + 2v₂(g), so v₂(c₁) ≥ 2N + v₂(g) + v₂(μ) ≥ 4.
- sqf(c₁) = sqf(μg) ≡ 7 (mod 8) and v₂(c₁) ≡ v₂(μg) is even, by Lemma 1.2; μg > 0 so c₁ > 0.
- c₁ < 1 once ε² < |g|³/|μ|.
So Ψ(μc₁) holds over ℚ, hence over K, and Φ′((α − g)²/g³).

Second membership. α = A/B in lowest terms, α ≠ 0. Apply Lemma 2.1 with k = n, M′ = 2^N · 105 · |AB|, and ε′ small; let μ′ be given by Lemma 1.2 for r = α; c₂ := μ′(β − n)²/α = μ′α·((β − n)/α)².
- For p ∤ M′, v_p(c₂) = 2v_p(β − n) is even. For odd p | M′, v_p(β − n) ≥ v_p(M′) ≥ v_p(A) + v_p(B), so v_p(c₂) ≥ v_p(μ′) + v_p(A) + 3v_p(B) ≥ 0.
- v₂(c₂) ≥ 2N + v₂(A) + 3v₂(B) + v₂(μ′) ≥ 4.
- sqf(c₂) = sqf(μ′α) ≡ 7 (mod 8), v₂(c₂) even, c₂ > 0, and c₂ < 1 once ε′² < |α|/|μ′|.
So Φ′((β − n)²/α). ∎

**Theorem A.** Let K be a number field. Assume BB (Theorem A and Lemma 2.2 of v2, as published), an elliptic curve E/ℚ with 0 < rank E(ℚ) = rank E(K), and, for one squarefree G ∈ ℤ[T], constants δ > 0, C with

(★) N_odd(G(b)) ≥ (2 + δ)h(b) − C for every b ∈ K \ ℚ with G(b) ≠ 0.

Then ℤ is Diophantine in K and H10(K) is Σ1-complete. In particular PV's Theorem 1.1 (abc over K, i.e. Vojta for the divisor of G with deg G ≥ 7, plus the rank condition) and its Corollary 1.2 for quadratic fields hold with BB v2 in place of BB v1.

*Proof.* Let X be the set defined by Θ′. By Lemma 3.1, ℤ \ X ⊆ {0} ∪ {roots of G}, finite. PV's Lemmas 6.1 and 6.2 use of the predicate only property (Ph2) and the rationality of the witnesses; Lemma 1.1 supplies (Ph2) with S = S₀, so they hold for Θ′ after adding 2, 3, 5, 7 to PV's exceptional set Σ. For b ∈ X \ ℚ choose σ with σ(b) ≠ b; then N_odd(G(b)) ≤ h(b − σ(b)) + O(1) ≤ 2h(b) + O(1). With (★), h(b) is bounded, and b has degree ≤ n, so X \ ℚ is finite by Northcott. Theorem 3.2 (f) ⇒ (a) of the earlier package, which uses BB Theorem A, gives the conclusion. Under Vojta's conjecture for the divisor of G, PV's Lemma 2.2 gives (d − 4 − ε)h(b) ≤ N_odd(G(b)) + O(1), which is (★) when d ≥ 7. ∎

What is not obtained: (Ph1) for *every* square-denominator rational. Only the two families of rationals used by Θ′ are reached. The archimedean and 2-adic conditions in Lemma 2.2 are met by approximation, not by a transformation of c.

## 4. Theorem B: totally real fields need only the finite part of the height

Let K be totally real. Let Θ″(t) be Θ′(t) together with the condition that 1 − (β − t)² is a sum of four squares in K, using the same witness β. By Siegel's theorem (every totally positive element of a number field is a sum of four squares; used as cited), for x ∈ K "x is a sum of four squares" ⟺ ρ(x) ≥ 0 for every real embedding ρ.

**Lemma 4.1.** Integers n ∉ {0} ∪ {roots of G} satisfy Θ″.

*Proof.* In Lemma 3.1 take also ε′ < 1. Then 1 − (β − n)² is a positive rational, a sum of four rational squares by Lagrange. ∎

**Lemma 4.2 (finite-height bound).** If Θ″(b) holds and σ(b) ≠ b for an embedding σ of K into the Galois closure L, then N_odd(G(b)) ≤ 2h_fin(b) + log 2 + O(1).

*Proof.* As in PV, (6.1) gives N_odd(G(b)) ≤ log P(b) + O(1), where P(b) is the product of the rational primes p ∉ Σ with some 𝔭 | p having v_𝔭(G(b)) positive odd, and Lemma 6.1 gives v_P(γ) ≥ 1 for γ := b − σ(b) ≠ 0 and every prime P of L above P(b) (these are unramified). Hence [L:ℚ] log P(b) = Σ_{P | P(b)} log NP ≤ Σ_{v_P(γ) > 0} v_P(γ) log NP. By the product formula the right side equals Σ_{v_P(γ) < 0} (−v_P(γ)) log NP + Σ_{w | ∞} log|γ|_w. L is totally real. At each real place w, |γ|_w = |ρ(b) − ρ′(b)| for two real embeddings ρ, ρ′ of K, and the four-squares condition gives |ρ(b) − β| ≤ 1 and |ρ′(b) − β| ≤ 1 because β ∈ ℚ. So each term is ≤ log 2. Since v_P(γ) ≥ min(v_P(b), v_P(σb)), the pole sum is ≤ [L:ℚ](h_fin(b) + h_fin(σ(b))) = 2[L:ℚ]h_fin(b). Divide by [L:ℚ]. ∎

**Theorem B.** Let K be totally real. Assume BB, an E/ℚ with 0 < rank E(ℚ) = rank E(K), and for one squarefree G ∈ ℤ[T] constants δ > 0, C with

(★_fin) N_odd(G(b)) ≥ (2 + δ)h_fin(b) − C for every b ∈ K \ ℚ with G(b) ≠ 0.

Then ℤ is Diophantine in K and H10(K) is Σ1-complete.

*Proof.* Let X be defined by Θ″. By Lemma 4.2 and (★_fin), h_fin(b) ≤ B₀ for every b ∈ X \ ℚ. For such b and real embeddings ρ, ρ′ of K with ρ(b) ≠ ρ′(b), the number d = ρ(b) − ρ′(b) is real algebraic of degree ≤ [L:ℚ], its finite height is ≤ 2B₀, and all its conjugates have absolute value ≤ 2 (they are of the same shape). By Northcott the set Δ of all such d is finite, and 0 ∉ Δ. Fix an integer m ≥ 2 with m·min|Δ| > max|Δ| (any m ≥ 2 if Δ = ∅). Put Y = {b : Θ″(b) ∧ Θ″(mb)}, Diophantine. Integers outside a finite set lie in Y. If b ∈ Y \ ℚ, pick ρ, ρ′ with d = ρ(b) − ρ′(b) ≠ 0. Then d ∈ Δ and, since mb ∈ X \ ℚ, md ∈ Δ, contradicting the choice of m. So Y ⊆ ℚ, and the earlier package's Theorem 3.2 (f) ⇒ (a) concludes. ∎

**Remarks.** (1) (★) implies (★_fin), since h ≥ h_fin. (2) (★_fin) holds trivially, with C = 0, at every b ∈ O_K \ ℤ. In PV's argument the irrational *integral* elements were the ones needing abc over K most directly; for totally real K they now cost nothing. (3) Degree d ≥ 7 is used only to deduce (★) from Vojta's conjecture; Theorems A and B are stated for any squarefree G.

## 5. Barrier: (★_fin) contains a power-type radical bound

**Proposition 5.1.** Let θ ∈ O_K with K = ℚ(θ), and let G ∈ ℤ[T] be squarefree with G(0) ≠ 0 and homogenisation G*(X, Z). Put F(z) = N_{K/ℚ}(G*(θ, z)) ∈ ℤ[z], of degree n·deg G. If (★_fin) holds for G, then rad F(z) ≥ c·z^{2+δ} for all large integers z, with c > 0.

*Proof.* Take b = θ/z ∉ ℚ. Then 𝔡_b = (z)·((z) + (θ))^{−1}, so N𝔡_b ≥ z^n/|N(θ)| and h_fin(b) ≥ log z − O(1). G(b) = G*(θ, z)/z^{deg G}, so a prime with v_𝔭(G(b)) > 0 divides G*(θ, z) ∈ O_K and lies above a prime p | F(z). Hence n·N_odd(G(b)) ≤ Σ_{𝔭 | G*(θ,z)} log N𝔭 ≤ Σ_{p | F(z)} n log p, so N_odd(G(b)) ≤ log rad F(z). Combine with (★_fin). ∎

So the route through (★_fin) needs, at the least, a lower bound rad F(z) ≫ z^{2+δ} for the values of one fixed integer polynomial of degree ≥ 2n. The abc conjecture gives rad F(z) ≫ z^{r−1−ε}, r the number of distinct roots (Langevin), which is ample. We know of no unconditional power lower bound for radicals of polynomial values; the unconditional radical bounds we know (Stewart–Yu type, for abc) are far weaker than any power of z. This is why the main question stays open along this route.

**Killed variant.** One may try to control the poles of b by a third membership Φ′(μ b δ²) with δ ∈ A. Lemma 2.1-type approximation makes it hold at integers, but (Ph2) only forbids negative odd valuations of bδ², and the rational square δ² can move an odd pole of b to an odd zero. This is the same failure as the rescaling route of the earlier package.

## 6. Summary of status

- Theorem A: PROVED, conditional exactly on BB (v2 as published), a rank-stable E/ℚ and (★). It replaces the reference to BB v1 in PV's Theorem 3.1.
- Theorem B: PROVED, conditional on BB, a rank-stable E/ℚ and (★_fin), for totally real K.
- Proposition 5.1: PROVED; it identifies what (★_fin) still requires.
- A Diophantine set between ℤ and ℚ in some K ≠ ℚ from BB alone: OPEN.

## References

- M. Bhargava, A. Burungale, A Diophantine definition of ℤ in ℚ, arXiv 2611.16130v2 (v1: A. Burungale).
- H. Pasten, X. Vidaux, On Hilbert's tenth problem for number fields, arXiv 2611.24748v1.
- C. L. Siegel, Darstellung total positiver Zahlen durch Quadrate, Math. Z. 11 (1921). Used as cited.
- M. Langevin, Cas d'égalité pour le théorème de Mason et applications de la conjecture abc, C. R. Acad. Sci. Paris 317 (1993). Used as cited.
- C. L. Stewart, K. Yu, On the abc conjecture II, Duke Math. J. 108 (2001). Used as cited.
- D. Zywina, Rank one elliptic curves and rank stability, arXiv 2505.16960.
- T. Pheidas, An effort to prove that the existential theory of ℚ is undecidable, Contemp. Math. 270 (2000).
