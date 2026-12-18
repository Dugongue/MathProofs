# GRH fails in the Selberg class in every real degree above 80/19

## Headline

For every real d > 80/19 ≈ 4.21, in particular for the integer degrees 5, 6, 7, 8 and 9, and for every β ∈ (1/2, 1/2 + 1/d), there is an entire F ∈ S of degree d (real completely multiplicative coefficients with |a(n)| ≤ 1, one gamma factor Γ(ds/2), root number +1) with a simple real zero within 1/log P of β. Up to height T ≤ q_F^c it also has at least (T/π) log P − 1 nonreal zeros there, a positive proportion of all its zeros up to that height. Here P = q_F^{κ'/2} with κ' ∈ (1/4, 1/2). If RH holds for ζ, the same is true in every real degree d > 4. The same family refutes the conductor-aspect Lindelöf bound in S. On the barrier side, two results hold for every polynomial Euler product in S. Zeros never lie to the right of the abscissa of uniform convergence, so Bohr's almost-periodicity mechanism for producing ≫ T zeros never applies. And N_F(σ, T) ≪ T^{1−η} for σ > max(1/2, 1 − 1/(2d)).

## Results

| No. | Statement | Status |
|---|---|---|
| 1 | Theorem 1. For real d > 80/19 and β ∈ (1/2, 1/2 + 1/d): a family F_M ∈ S of degree d, conductor d^d M², with F_M(s) = 1 − P^{β−s} + O((1+\|t\|)M^{−c₁}) on \|σ − β\| ≤ η₀, \|t\| ≤ M^{c₂}. Hence there is a simple real zero near β and a nonreal zero in every disc of radius 1/log P around β + 2πij/log P, 0 < \|j\| ≤ M^{c₂}(log P)/(2π) | PROVED (from earlier inputs, see §1) |
| 2 | Corollary 2. GRH fails in S in every real degree d > 80/19, including the integer degrees 5–9 (before: d > 9, and d = 25). The real parts of off-line zeros in degree d fill (1/2, 1/2 + 1/d) ∪ R_d | PROVED |
| 3 | Corollary 3. Under RH for ζ, GRH fails in S in every real degree d > 4. Under the prime hypothesis P(θ) it fails in every real degree d > max(3, 2/(1−θ)) | CONDITIONAL (RH for ζ; P(θ)) |
| 4 | Corollary 4. In the family of Theorem 1, a fixed positive proportion of the zeros with \|t\| ≤ q_F^{c} lie off the critical line, on one arithmetic progression of spacing 2π/log P. So the empirical pair correlation of zeros up to height q^c has a lattice component | PROVED |
| 5 | Theorem 5. Conductor-aspect Lindelöf fails in S in every real degree d > 80/19: max_{\|t\| ≤ C√(log q_F)} \|F(1/2+it)\| ≥ q_F^{c(d)} along the family of Theorem 1 | PROVED |
| 6 | Theorem 6 (Bohr barrier). For a polynomial Euler product in S, max(σ_u, 1/2) = max(σ_a, 1/2) = max(σ_P, 1/2), where σ_P is the abscissa of Σ_p \|a(p)\|p^{−σ}. F has no zeros with real part > max(σ_u, 1/2) | PROVED |
| 7 | Theorem 7 (density barrier). For a polynomial Euler product of degree d in S, N_F(σ, T) ≪ T^{1−η(σ)} for every σ > max(1/2, 1 − 1/(2d)) | PROVED |
| 8 | Proposition 8 (sharpness for the sampling method). Every F built by the L²-sampling method with weight exponent α is zero-free for σ > 1/2 + α, and α < 1/d is forced. So the real-part range (1/2, 1/2 + 1/d) of Theorem 1 is exactly what the method can reach | PROVED (statement about the method) |
| 9 | Infinitely many off-line zeros for one F; N_F(σ,T) ≫ T; Lindelöf in the t-aspect; real zeros tending to 1 in fixed degree; GRH in degrees 2, 3, 4 and (2, 80/19] | OPEN (barriers in 6–8) |

Conventions. s = σ + it. S, S#, degree d_F, conductor q_F and the axioms are as in the repository note SelbergClassCounterexampleCrossings (DegreeSpectrumOfTheExtendedSelbergClass.md, "Notation"); that note is an unrefereed repository note, and so is its companion GRHFailsInEveryDegreeAboveNine.md. A *polynomial Euler product* means F(s) = Π_p Π_{j=1}^m (1 − α_j(p)p^{−s})^{−1} with |α_j(p)| ≤ 1 and m fixed. Then |a(n)| ≤ d_m(n), the m-fold divisor function, and 1/F = Σ μ_F(n)n^{−s} with μ_F multiplicative, μ_F(p^k) = (−1)^k e_k(α_1(p), …, α_m(p)), so |μ_F(n)| ≤ d_m(n). Constants C, c depend on the fixed parameters and never on M or T.

---

## 1. Planting a coherent block in the L²-sampling construction (Theorem 1)

### 1.0 Inputs

From the repository note SelbergClassCounterexampleCrossings (DegreeSpectrumOfTheExtendedSelbergClass.md), which re-derives and sharpens Shaibat, "Real degrees in the Selberg class" (Hexagon 2612.03803, unrefereed December 2026 preprint), we use the following.

- Notation. D = d/2, g_t(x) = exp(−πt(x/M)^{1/D}), f_t = g_t − t^{−D}g_{1/t}, Y = √M, J_X = [X, 2X), ℓ(x) = 1 + max(0, log x), dyadic scales 𝒵.
- The transform T. T is an isometric involution of L²(dx) with Tg_t = t^{−D}g_{1/t}, so Tf_t = −f_t. It is self-adjoint, being a real isometric involution.
- Lemma 1.2. Let b be supported in J_Z, u = Tb and v = (XZ/M²)^{1/d}. Then ‖xu′‖_{2,X} ≤ Cv‖b‖₂, sup_{J_X}|u| ≤ CX^{−1/2}v‖b‖₂ and ‖u‖_{2,X} ≤ C min(1,v)‖b‖₂.
- Lemma 1.3 (trace). Σ_{n∈[X,2X]}|u(n)|² ≤ 2‖u‖²_{2,X} + 2‖u‖_{2,X}‖u′‖_{2,X}. Combined with Lemma 1.2 this gives Σ_{n∈[X,2X]}|u(n)|² ≤ C(1 + v/X)‖b‖₂².
- §2 (Theorem 2). Fix parameters with ρ ∈ (2/d, 19/40), h = 1 − ρ, 1/(2d) < α < min(1/d, h/2) and δ ∈ (0, min(1/4, h/2)). The space is ℋ = L²(dm), dm = x^{2α}ℓ(x)^{−4}dx + Σ_n n^{2α}ν(n)δ_n. The cells are I ⊂ J_X (X ≥ Y) of length H ≍ X^h, and 𝒫_I is the set of primes > Y in I. B is cell-averaging over 𝒫_I, the operator E is defined as in §1.3 there, and ‖B‖ ≤ C, ‖Be_p‖ ≤ Cp^{α−h/2}/ℓ(p).
- Lemma 2.1 (cell mass), Proposition 2.2 (‖E‖ = o(1), ‖ev₁E‖ ≤ CM^{−2α}ℓ(M)², and the part of E landing on atoms ≥ Y has norm ≤ CM^{−2α}ℓ(M)²), and Lemma 2.3 (composite functional).
- §1.5: if Σ_n a(n)f_t(n) = 0 for all t > 0 and |a(n)| ≤ 1, then Λ(s) := (Mπ^{−D})^sΓ(Ds)F(s) = Σ_n a(n)G_s(n) is entire of order ≤ 1 and Λ(s) = Λ(1−s). Here
  G_s(x) := ∫₁^∞ g_t(x)(t^{Ds} + t^{D(1−s)}) dt/t.

Also: the prime number theorem, the Brun–Titchmarsh inequality, Stirling's formula. Write A(s) := (Mπ^{−D})^sΓ(Ds). The Mellin identity ∫₀^∞ g_u(x)u^{Ds}du/u = A(s)x^{−s} (0 < σ) gives, for 0 < σ < 1,

  (1.1) K_s(x) := ∫₀^∞ g_u(x)(u^{Ds} + u^{D(1−s)}) du/u = A(s)x^{−s} + A(1−s)x^{s−1}.

### 1.1 Parameters

Fix real d > 80/19 and β ∈ (1/2, 1/2 + 1/d). Put δ_β := β − 1/2. Choose, in this order:

- α with max(1/(2d), δ_β) < α < 1/d, and ρ ∈ (2/d, 19/40). Then α < 1/d < 19/80 < h/2. All requirements of §2 of DegreeSpectrumOfTheExtendedSelbergClass.md hold.
- η₀ > 0 with η₀ < δ_β/4, η₀ < (α − δ_β)/4 and η₀ < (ρ − α)/4.
- ε₁ > 0 with ε₁ < 2(α − δ_β) − 8η₀. Put κ := 1 − β − ε₁. Then β − 2α < κ < 1 − β, since 2β − 1 < 2α.
- κ' ∈ (1/4, 1/2), and P := M^{κ'}, so P² > Y > 2P for M large.

**Seeds.** Let 𝒮 be the set of the first N := ⌊P^{1−ε₁}⌋ = ⌊P^{β+κ}⌋ primes greater than P. By the prime number theorem, 𝒮 ⊂ (P, P + P^{1−ε₁/2}] for M large. Put a(q) := −P^{−κ} for q ∈ 𝒮. Then

  (1.2) Σ_{q∈𝒮} a(q)q^{−s} = −P^{−κ}N P^{−s}(1 + O(|s|P^{−ε₁/2})) = −P^{β−s} + O((1+|t|)P^{−ε₁/2} + P^{−1+ε₁}·P^{β−σ}).

**Weights.** ν is completely multiplicative with ν(p) = ℓ(p)^{−3} for p ∈ 𝒮 ∪ {p > Y} and ν(p) = 0 otherwise. The atoms of ℋ are now the integers with ν(n) > 0: the atom 1, the seeds (which lie below Y), and integers ≥ P² > Y whose prime factors lie in 𝒮 ∪ (Y, ∞). Put

  η² := Σ_{q∈𝒮} |a(q)|²/(q^{2α}ν(q)) ≤ N P^{−2κ−2α}ℓ(2P)³ = P^{β−κ−2α}ℓ(2P)³ → 0,

since κ > β − 2α.

**E at the seeds.** For the seed atoms we use the rule of DegreeSpectrumOfTheExtendedSelbergClass.md used below Y: (Eb)(q) := −u(q), u = Tb_c. B vanishes there.

### 1.2 The modified estimates

**Lemma 1.4 (cell mass with seeds).** Lemma 2.1 of DegreeSpectrumOfTheExtendedSelbergClass.md holds verbatim for the new ν: N_I ≍ H/ℓ(X), Σ_{n∈I}ν(n) ≤ CHℓ(X)^{−4} and m(I) ≤ CX^{2α}Hℓ(X)^{−4}.

*Proof.* Seeds are < Y ≤ X, so they never count in N_I. The composite cases go through as in that proof. In the case "largest prime factor p ≥ X^{1−δ}, cofactor q ≤ 2X^δ", Brun–Titchmarsh counts all primes in an interval of length H/q, seeds included, and the factor Σ_{q>1}ν(q)/q = Π_{p∈𝒮∪(Y,∞)}(1 − ν(p)/p)^{−1} − 1 is still o(1), because Σ_{q∈𝒮}ν(q)/q ≤ N/P = P^{−ε₁} → 0. The case "all prime factors < X^{1−δ}" uses only ν(k) ≤ ℓ(k)^{−3} for every k. This still holds, because ν(p) ≤ ℓ(p)^{−3} for every p and ℓ is submultiplicative. ∎

**Lemma 1.5 (seed functionals).** Let ev^a_𝒮(b) := Σ_{q∈𝒮} a(q)b_q. Then:
(a) |ev^a_𝒮(b)| ≤ η‖b‖_ℋ;
(b) ‖ev^a_𝒮E‖ ≤ C P^{(β−κ)/2+α} M^{−2α} ℓ(M)³ → 0;
(c) the part of E landing on the seed atoms has norm ≤ C(P/M)^{2α}ℓ(M)³ → 0.
Hence ‖E‖ = o(1) still holds.

*Proof.* (a) is Cauchy–Schwarz with the atom weights q^{2α}ν(q).

(b) Here ev^a_𝒮E b = P^{−κ}Σ_{q∈𝒮}u(q). Split b_c into dyadic pieces b_Z, with ‖b_Z‖₂ ≤ Z^{−α}ℓ(2Z)²‖b‖_ℋ. Put v = (PZ/M²)^{1/d}. By Lemma 1.2, Σ_𝒮|u| ≤ N sup_{J_P}|u| ≤ CNP^{−1/2}v‖b_Z‖₂. By Lemma 1.3 and Cauchy–Schwarz, Σ_𝒮|u| ≤ (N Σ_{n∈[P,2P]}|u(n)|²)^{1/2} ≤ CN^{1/2}(1 + v/P)^{1/2}‖b_Z‖₂. Let Z_* be the scale where v = (P/N)^{1/2}. Below Z_*, use the first bound: its Z-exponent is 1/d − α > 0. Above Z_*, use the second: its exponents are −α and 1/(2d) − α, both < 0. Both sums are geometric with logarithmic factors, so

  ‖ev^a_𝒮E‖ ≤ CP^{−κ}N^{1/2}Z_*^{−α}ℓ³,  Z_* = M²P^{−1}(P/N)^{d/2}.

Since N/P ≤ 1, this is ≤ CP^{−κ+(β+κ)/2+α}M^{−2α}ℓ³.

(c) The output on the seeds has squared norm Σ_𝒮 q^{2α}ν(q)|u(q)|² ≤ (2P)^{2α} Σ_Z Z^{−2α}ℓ⁴ min(NP^{−1}v², C(1 + v/P)) ‖b‖². The same splitting, now at v = (P/N)^{1/2}, gives ≤ CP^{2α}Z_*^{−2α}ℓ⁶ = CP^{4α}M^{−4α}(N/P)^{αd}ℓ⁶ ≤ C(P/M)^{4α}ℓ⁶. ∎

Since κ > β − 2α, the exponent in (b) satisfies κ'((β−κ)/2 + α) − 2α < κ'·2α − 2α < 0. So ‖ev^a_𝒮E‖ ≤ M^{−c}.

**Lemma 1.6 (composites).** Let L_c(b) := Σ_{Ω(n)≥2, ν(n)>0} a_c(n)b_n, where a_c is completely multiplicative with a_c(q) = a(q) on 𝒮, a_c(p) = c_p for p > Y, and 0 at all other primes. For ‖c‖_*, ‖c′‖_* ≤ r ≤ 1/2 and η ≤ 1/2:

  ‖L_c‖_{ℋ*} ≤ C(r + η)²,  ‖L_c − L_{c′}‖_{ℋ*} ≤ C(r + η)‖c − c′‖_*.

*Proof.* This is Lemma 2.3 of DegreeSpectrumOfTheExtendedSelbergClass.md. At level Ω(n) = k, the dual norm squared is bounded by the sum over ordered k-tuples of the products of |a_c(p)|²/(p^{2α}ν(p)), that is, by (η² + ‖c‖_*²)^k. Telescoping gives the Lipschitz bound. ∎

### 1.3 Fixed point and functional equation

Let 𝒦 := (I − E)^{−1}B : 𝒫 → ℋ, Λ₀^c := ev₁ + ev^a_𝒮 + L_c, and Φ(c) := −Λ₀^c 𝒦 ∈ 𝒫*. B vanishes at 1 and at the seeds, so (ev₁ + ev^a_𝒮)𝒦 = (ev₁ + ev^a_𝒮)E𝒦. Hence

  ‖Φ(c)‖_* ≤ 2‖B‖(‖ev₁E‖ + ‖ev^a_𝒮E‖) + 2‖B‖C(r + η)²,  Lip(Φ) ≤ 2‖B‖C(r + η).

Fix r with 2‖B‖C·2r ≤ 1/4 and 8‖B‖Cr ≤ 1/2. Then take M large, so that η ≤ r and the first term is ≤ r/2. Φ is then a contraction of the r-ball, and has a fixed point c.

As in DegreeSpectrumOfTheExtendedSelbergClass.md, |c_p| ≤ ‖Λ₀^c(I−E)^{−1}‖‖Be_p‖ ≤ Cp^{α−h/2}/ℓ(p) ≤ 1 for M large. Define a := a_c. It is completely multiplicative and real, with |a(n)| ≤ 1. Its nonzero values are a(1) = 1, a(q) = −P^{−κ} on 𝒮, and values at atoms ≥ P² > Y.

Let Ψ(b) := Σ_{ν(n)>0} a(n)b_n. Ψ is bounded on ℋ by Lemma 1.6 and (a). By the fixed-point property, Σ_p c_p(Sb)_p = −Λ₀^c𝒦Sb for every b ∈ ℋ. Therefore

  (1.3) Ψ(b) = Λ₀^c(b − 𝒦Sb) = Λ₀^c (I − E)^{−1} R(b),  R(b) := (I − E)b − BSb.

For b = ιf_t, the identity R(ιf_t) = 0 holds: at atoms ≥ Y and on the continuous part this is (1.4) of DegreeSpectrumOfTheExtendedSelbergClass.md. At a seed q, (Eιf_t)(q) = −(Tf_t)(q) = f_t(q), and B vanishes there. The point values are identified by the local-uniform-convergence argument (iv) there. So Σ_n a(n)f_t(n) = 0 for all t > 0. By §1.5 there, F(s) := Σ a(n)n^{−s} is entire, and Λ(s) = A(s)F(s) = Λ(1 − s). Consequently F ∈ S with degree d, conductor d^d M², ω = 1, a single gamma factor Γ(ds/2), and an Euler product of polynomial type with roots a(p) ∈ [−1, 1].

### 1.4 The zero

**Proposition 1.7.** Uniformly on 𝔅 := {|σ − β| ≤ η₀, |t| ≤ M^{c₂}}, for suitable c₁, c₂ > 0,

  F(s) = 1 − P^{β−s} + O((1 + |t|)M^{−c₁}).

*Proof.* Let s ∈ 𝔅. Then 1/2 < σ < 1/2 + α − 3η₀.

*Step 1: ιG_s ∈ ℋ.* Near x = 0, G_s(x) = A(s)x^{−s} + O(1). ∫₀ x^{2α−2σ}dx < ∞ because σ < α + 1/2. At ∞, G_s decays like exp(−cx^{1/D}). So (1.3) applies to b = ιG_s, and Λ(s) = Σ a(n)G_s(n) = Ψ(ιG_s).

*Step 2: R_s := R(ιG_s).* Truncate G_s to ∪_{|j|≤k}J_{2^jY} to get b_k. Then b_k → ιG_s in ℋ, so Eb_k → EιG_s. Also u_k := Tb_k converges locally uniformly to V_s := ∫₁^∞ t^{−D}g_{1/t}(t^{Ds} + t^{D(1−s)})dt/t, by two facts:
- by Lemma 1.2, sup_{J_X}|T(b_{k+1} − b_k)| ≤ CX^{−1/2}(XZ/M²)^{1/d}‖G_s 1_{J_Z}‖₂, with ‖G_s 1_{J_Z}‖₂ ≍ |A(s)|Z^{1/2−σ} as Z → 0 and exponentially small as Z → ∞. The exponent 1/d + 1/2 − σ is positive, so this is summable;
- for φ ∈ C_c^∞(0,∞), ⟨Tb_k, φ⟩ = ⟨b_k, Tφ⟩ → ∫G_sTφ = ⟨V_s, φ⟩ (Fubini and Tg_t = t^{−D}g_{1/t}).

By (1.1), G_s + V_s = K_s. Hence:
- R_s = K_s on the continuous part below Y and at the atoms 1 and q ∈ 𝒮;
- R_s(x) = K_s(x) − K̄_I at every point (continuous or atomic) of a cell I, where K̄_I is the mean of K_s over 𝒫_I. Indeed (I−E)ιG_s = G_s + u − ū_I and BSιG_s = Ḡ_I there.

*Step 3: norms.* Since |K_s′(x)| ≤ |s||A(s)|x^{−σ−1} + |1−s||A(1−s)|x^{σ−2} and H ≤ X^{1−ρ},

  ‖R_s‖ ≤ C|A(s)|[Y^{α+1/2−σ} + P^{(β+κ)/2+α−σ} + 1 + (1+|t|)Y^{α+1/2−σ−ρ}] + C|A(1−s)|(1+|t|)Y^{α+σ−1/2},

and the part of R_s on atoms ≥ Y is ≤ C(1+|t|)(|A(s)|Y^{α+1/2−σ−ρ} + |A(1−s)|Y^{α+σ−1/2−ρ}). Here the logarithmic factors are absorbed, and the integral ∫₀^Y x^{2α−2σ}dx ≤ CY^{2α+1−2σ} uses 2α + 1 − 2σ ≥ 6η₀ > 0. By Stirling, |A(1−s)/A(s)| ≤ CM^{1−2σ}.

*Step 4: assembling.* By (1.3), Λ(s) = Λ₀^c(R_s) + Λ₀^c E(I − E)^{−1}R_s. Three pieces follow.
- The atoms 1 and 𝒮 contribute A(s)(1 + Σ_𝒮 a(q)q^{−s}) + A(1−s)(1 + Σ_𝒮 a(q)q^{s−1}).
- L_c(R_s) involves only atoms ≥ Y.
- Λ₀^cE splits as (ev₁ + ev^a_𝒮)E + L_c E_{≥Y}. Its norm is ≤ CM^{−2α}ℓ² + CP^{(β−κ)/2+α}M^{−2α}ℓ³ by Proposition 2.2 there and Lemma 1.5(b).

Divide by A(s). With P ≤ M^{1/2}, Y = M^{1/2} and σ ∈ [β − η₀, β + η₀], the exponents of M in the error terms are as follows; each is negative by the choices in §1.1.
- A(1−s)-main: M^{1−2σ}P^{β+σ−1} gives 1 − 2σ + κ'(β + σ − 1) ≤ −δ_β + 3η₀ < 0.
- L_c on cells: (α + 1/2 − σ − ρ)/2 < 0. For the dual part, 3/4 − 3σ/2 + (α − ρ)/2 < 0.
- Seed functional times the continuous part: κ'((β−κ)/2 + α) − 2α + (α + 1/2 − σ)/2 ≤ −α + ε₁/4 + (α − δ_β + η₀)/2 < 0.
- Seed functional times the seed atoms: κ'(β + 2α − σ) − 2α ≤ κ'(2α + η₀) − 2α < 0.
- Seed functional times the dual continuous part: 3/4 − 3σ/2 + α/2 + κ'((β−κ)/2 + α) − 2α ≤ −3δ_β/2 − α/2 + 2η₀ + ε₁/4 < 0.
- Atom-1 functional: −2α + (α + 1/2 − σ)/2 < 0.

Every term carries at most one factor (1 + |t|). So Λ(s)/A(s) = 1 + Σ_𝒮 a(q)q^{−s} + O((1 + |t|)M^{−c₁}). Inserting (1.2), with P^{−ε₁/2} = M^{−κ'ε₁/2}, gives the claim with c₂ < min(c₁, κ'ε₁/2)/2. ∎

**Theorem 1 (PROVED).** Let d > 80/19 be real and β ∈ (1/2, 1/2 + 1/d). For every large M there is an entire F_M ∈ S as in §1.3 such that, for every integer j with |j| ≤ M^{c₂}(log P)/(2π), the disc |s − β − 2πij/log P| < 1/log P contains exactly one zero of F_M, and that zero is simple. The zero for j = 0 is real. The zeros for ±j are complex conjugates, and they are nonreal for j ≠ 0.

*Proof.* Put W = (s − s_j)log P with s_j = β + 2πij/log P. Then 1 − P^{β−s} = 1 − e^{−W}, which has modulus ≥ 3 − e on |W| = 1 and a single simple zero in |W| < 1. The error in Proposition 1.7 is ≤ CM^{c₂−c₁} → 0. Rouché's theorem gives the zero. The coefficients are real, so conjugate discs carry conjugate zeros. ∎

### 1.5 Corollaries

**Corollary 2 (PROVED).** GRH (Selberg's conjecture that all nontrivial zeros of every F ∈ S lie on σ = 1/2) fails in every real degree d > 80/19, in particular in the integer degrees 5, 6, 7, 8, 9. For d > 9, combining with Theorem 1 of GRHFailsInEveryDegreeAboveNine.md (zeros at every β ∈ R_d), the off-line real parts realised in degree d include (1/2, 1/2 + 1/d) ∪ R_d. The interval (1/2, 1/2 + 1/(2d)] is not covered there.

**Corollary 3 (CONDITIONAL).** Assume the prime hypothesis P(θ): π(x + x^θ) − π(x) ≫ x^θ/log x. Then Theorem 1 holds for every real d > max(3, 2/(1−θ)) and every β ∈ (1/2, 1/2 + min(1/d, (1 − 2/d)/2)). Under RH for ζ (which gives P(θ) for all θ > 1/2), GRH fails in S in every real degree d > 4.

*Proof.* The prime input enters only through Lemma 1.4, exactly as in Theorem 3 of DegreeSpectrumOfTheExtendedSelbergClass.md. §1.1 needs α ∈ (max(1/(2d), δ_β), min(1/d, h/2)) with h > θ and ρ = 1 − h > 2/d. The seeds use only the prime number theorem. ∎

**Corollary 4 (PROVED).** Let F = F_M be as in Theorem 1 and 3 ≤ T ≤ M^{c₂}. The number of nonreal zeros with |t| ≤ T and |σ − β| < 1/log P is ≥ (T/π)log P − 1. The total number of zeros with |t| ≤ T is N_F(T) = (T/π)log(q_F T^d) + O(T) (Riemann–von Mangoldt formula for S). Since log P = (κ'/2)log(M²) and log(q_F T^d) ≤ (2 + dc₂)log M + O(1), a proportion ≥ κ'/(2 + dc₂) + o(1) of all zeros up to height T lies off the line. These zeros lie in discs around the points of one arithmetic progression of step 2π/log P. So the normalised pair-correlation measure of the zeros up to height M^{c₂} has an atom of mass ≫ 1 at the lattice spacing. Montgomery's pair-correlation law therefore cannot hold uniformly in q_F over S in the range T ≤ q_F^{c}.

Remark (orthogonality). For F_M, Σ_p |a(p)|²/p ≤ NP^{−2κ−1} + Σ_{p>Y}p^{2α−h−1} = O(1). So, as in Proposition 7 of GRHFailsInEveryDegreeAboveNine.md, these counterexamples violate Selberg's Conjecture A. Whether GRH and orthogonality are independent stays open.

---

## 2. Lindelöf in the conductor aspect (Theorem 5)

**Theorem 5 (PROVED).** Let d > 80/19 and β ∈ (1/2, 1/2 + 1/d), and let F_M be as in Theorem 1. There are c, C > 0 such that, for M large,

  max_{|t| ≤ C√(log q_{F_M})} |F_M(1/2 + it)| ≥ q_{F_M}^{c}.

Consequently, no bound |F(1/2 + it)| ≤ C_{ε,d}(q_F(|t| + 2))^ε holds uniformly over the members of S of degree d. Under GRH, such a bound holds uniformly for automorphic L-functions with Ramanujan bounds (the standard Borel–Carathéodory argument).

*Proof.* Put σ₁ := β − η₀ and σ₂ := 1/2 + α + η₀.
- By Proposition 1.7, |F(σ₁)| ≥ P^{η₀} − 2.
- On σ = σ₂, Cauchy–Schwarz gives Σ_n|a(n)|n^{−σ₂} ≤ ‖Ψ‖_{ℋ*}(Σ_n n^{2α−2σ₂}ν(n))^{1/2} ≤ C₂, uniformly in M, since ‖Ψ‖ ≤ 1 + η + C(r+η)² and 2σ₂ − 2α > 1.

Let G(s) := F(s)e^{(s−σ₁)²}. F has finite order, so G is bounded on the strip 1/2 ≤ σ ≤ σ₂. By Hadamard's three-lines theorem with θ := (σ₁ − 1/2)/(σ₂ − 1/2) < 1,

  P^{η₀}/2 ≤ |G(σ₁)| ≤ (sup_t|G(1/2+it)|)^{1−θ}(C₂e^{(σ₂−σ₁)²})^θ.

So some t satisfies |F(1/2+it)|e^{(σ₁−1/2)²−t²} ≥ cP^{η₀/(1−θ)}. The convexity bound |F(1/2+it)| ≤ C(q_F(|t|+2)^d)^{1/4+ε} (Phragmén–Lindelöf) forces t² ≤ C log q_F. Finally P = q_F^{κ'/2}/C. ∎

---

## 3. Where off-line zeros cannot go (Theorems 6, 7; Proposition 8)

**Theorem 6 (PROVED).** Let F ∈ S have a polynomial Euler product. Let σ_u and σ_a be the abscissae of uniform and of absolute convergence of Σa(n)n^{−s}, and σ_P := inf{σ : Σ_p|a(p)|p^{−σ} < ∞}. Then

  max(σ_u, 1/2) = max(σ_a, 1/2) = max(σ_P, 1/2),

and F(s) ≠ 0 for σ > max(σ_u, 1/2). In particular every zero ρ with Re ρ > 1/2 satisfies Re ρ ≤ σ_u.

*Proof.* σ_u ≤ σ_a always holds.

σ_a ≤ max(σ_P, 1/2): for σ > max(σ_P, 1/2),
  Σ|a(n)|n^{−σ} = Π_p(1 + |a(p)|p^{−σ} + Σ_{k≥2}|a(p^k)|p^{−kσ}) ≤ exp(Σ_p|a(p)|p^{−σ} + Σ_pΣ_{k≥2}d_m(p^k)p^{−kσ}) < ∞.

σ_P ≤ max(σ_u, 1/2): let σ' > max(σ_u, 1/2). The partial sums S_N(s) = Σ_{n≤N}a(n)n^{−s} converge uniformly on σ = σ', so sup_N sup_t|S_N(σ'+it)| =: B < ∞. By Kronecker's theorem (the numbers log p are linearly independent over ℚ), for every Dirichlet polynomial sup_t|Σ_{n≤N}b_n n^{−it}| = sup_{z∈𝕋^{π(N)}}|Σ_{n≤N}b_n z^{α(n)}|, where z^{α(n)} = Π_p z_p^{v_p(n)}. So |Σ_{n≤N}a(n)n^{−σ'}z^{α(n)}| ≤ B on the torus.

Fix a finite set 𝒜 of primes and integrate over the coordinates z_p with p ∉ 𝒜 (Haar measure). This keeps the 𝒜-smooth terms, and the bound B. Let N → ∞. The 𝒜-smooth part converges absolutely, so |Π_{p∈𝒜}F_p(p^{−σ'}z_p)| ≤ B for all z ∈ 𝕋^𝒜, with F_p(X) = Π_j(1 − α_j(p)X)^{−1}.

The function f_p(z) := log F_p(p^{−σ'}z) = Σ_k b(p^k)p^{−kσ'}z^k is holomorphic on |z| < p^{σ'}, which contains the closed unit disc. h_p := Re f_p has mean 0 on |z| = 1, and its first Fourier coefficient is (1/2π)∫h_p(e^{iφ})e^{−iφ}dφ = b(p)p^{−σ'}/2. Hence

  |a(p)|p^{−σ'}/2 ≤ (1/2π)∫|h_p| = (1/π)∫h_p^+ ≤ 2 max h_p.

Choosing each z_p to maximise h_p (the torus is a product) gives Σ_{p∈𝒜}|a(p)|p^{−σ'} ≤ 4 Σ_{p∈𝒜} max h_p ≤ 4 log B. Since 𝒜 is arbitrary, σ_P ≤ σ'.

Zero-freeness: for σ > max(σ_P, 1/2), log F = Σ_p Σ_k b(p^k)p^{−ks} converges absolutely, so F ≠ 0 (Proposition 5(a) of GRHFailsInEveryDegreeAboveNine.md). ∎

Consequence. Bohr's mechanism needs a zero inside the half-plane of uniform convergence. There F is uniformly almost periodic, and every zero there recurs along a relatively dense set of translates, which gives ≫ T zeros. By Theorem 6 this mechanism never applies to a polynomial Euler product in S. This includes all of Henriksson's, Gu-type and constructions in SelbergClassCounterexampleCrossings and those of Theorem 1. Bohr's theorem σ_u = σ_b (the abscissa of boundedness) lets one state Theorem 6 equivalently with "F bounded on σ > σ₁" in place of uniform convergence.

**Theorem 7 (PROVED).** Let F ∈ S have a polynomial Euler product and degree d ≥ 1. For every σ₀ > max(1/2, 1 − 1/(2d)) there is η > 0 with N_F(σ₀, T) := #{ρ : F(ρ) = 0, Re ρ ≥ σ₀, |Im ρ| ≤ T} ≪_{F,σ₀} T^{1−η}.

*Proof.* Let T be large, t ∈ [T, 2T] and σ ≥ σ₀ − δ, with δ > 0 so small that σ₀ − δ still exceeds the threshold.

*Approximation.* Put x := T^{d+ε₀}. Then

  F(s) = Σ a(n)e^{−n/x}n^{−s} − (1/2πi)∫_{(−σ−B)}F(s+w)Γ(w)x^w dw − Σ_{1≤k<σ+B}(−1)^kF(s−k)x^{−k}/k! − Res_{w=1−s},

with B > 0 large and non-integral. On Re(s+w) = −B, the functional equation and Stirling give |F(s+w)| ≪ (1+|t+Im w|)^{d(1/2+B)}. Similarly |F(s−k)| ≪ T^{d(k−σ+1/2)+1} by convexity. The residue at the pole of F is ≪ e^{−T}. So F(s) = D_x(s) + O(T^{−ε₀/2}) once B is large, where D_x(s) := Σa(n)e^{−n/x}n^{−s}.

*Mollifier.* Let M_X(s) := Σ_{m≤X}μ_F(m)m^{−s} with X := T^{ε₁}, ε₁ < ε₀/4. Then |M_X| ≤ X^{1−σ+ε}, and D_xM_X − 1 = Σ_n c(n)n^{−s}, where:
- c(n) = Σ_{m|n, m≤X}μ_F(m)a(n/m)(e^{−n/(mx)} − 1) ≪ d_{2m}(n)n/x for n ≤ X, using Σ_{m|n}μ_F(m)a(n/m) = [n = 1];
- |c(n)| ≤ d_{2m}(n)e^{−n/(Xx)} for n > X.
By the Montgomery–Vaughan mean value theorem, ∫_T^{2T}|Σc(n)n^{−σ−it}|²dt = Σ(T + O(n))|c(n)|²n^{−2σ} ≪ T^{1+ε}(X^{1−2σ} + x^{−1}) + (Xx)^{2−2σ+ε}. Since σ > 1 − 1/(2d) + small, (Xx)^{2−2σ} ≤ T^{1−η₁} for ε₀, ε₁ small. With h := FM_X,

  (1/T)∫_T^{2T}|h(σ₀−δ+it) − 1|²dt ≪ T^{−η₂}.

*Littlewood's lemma* (Titchmarsh, The Theory of the Riemann Zeta-Function, §9.9), applied to h on [σ₀ − δ, 3] × [T, 2T]:
- by Jensen's inequality, ∫_T^{2T}log|h(σ₀−δ+it)|dt ≤ (T/2)log((1/T)∫|h|²) ≪ T^{1−η₂/2};
- on σ = 3, h − 1 = Σ_{n>X}c′(n)n^{−s} with Σ|c′(n)|n^{−3} ≤ 1/2, so ∫log|h(3+it)|dt = O(1), integrating each n^{−it} term;
- the horizontal sides contribute O(log T), by the standard argument of Titchmarsh §9.4, since |h| ≤ T^{O(1)}.
So ∫_{σ₀−δ}^{3}N_h(σ; T, 2T)dσ ≪ T^{1−η₂/2}. Zeros of F are zeros of h, so N_F(σ₀; T, 2T) ≤ δ^{−1}T^{1−η₂/2}. Summing over dyadic T, and applying the same argument to \overline{F(\bar s)} for negative heights, gives the claim. ∎

Remark. The standard smoothed approximate functional equation of length (q_F T^d)^{1/2}, in place of length T^{d+ε}, improves the threshold to 1 − 1/d, as in Potter's mean-value theorem. We do not need this. The point is the comparison: the ℓ_λ constructions of GRHFailsInEveryDegreeAboveNine.md reach real parts up to 1 − 2/d − O(d^{−2}), and positive density is impossible beyond 1 − 1/(2d).

**Corollary 7.1 (PROVED).** If F ∈ S has a polynomial Euler product and satisfies the Lindelöf hypothesis |F(1/2 + it)| ≪_ε |t|^ε, then N_F(σ, T) = o(T) for every σ > 1/2. So any member of S with N_F(σ, T) ≫ T for some σ > 1/2 (problem Q2 of GRHFailsInEveryDegreeAboveNine.md) violates Lindelöf in the t-aspect, and its positive-density zeros lie in 1/2 < σ ≤ 1 − 1/(2d).

*Proof.* Under Lindelöf (with convexity in σ), shifting the contour in the approximation step only to Re(s+w) = 1/2 gives F(s) = D_x(s) + O(x^{1/2−σ}T^ε) with x = T^{ε₀}. The mean-value step then works for every σ₀ > 1/2. ∎

**Proposition 8 (PROVED; a statement about the method).** Let F be produced by the L²-sampling method of DegreeSpectrumOfTheExtendedSelbergClass.md §2 with weight exponent α, with or without the seeds of §1. Then Σ_n|a(n)|n^{−σ} < ∞ for σ > 1/2 + α (Cauchy–Schwarz against the dual weights, as in the proof of Theorem 5). So F has no zeros in σ > 1/2 + α. The method requires α < 1/d (Proposition 4(iii) there). So its off-line zeros satisfy 1/2 < Re ρ < 1/2 + 1/d. Theorem 1 realises every real part in this range, so the range is sharp for the method. Its degree threshold is that of the underlying construction: 80/19 unconditionally, 4 under RH, max(3, 2/(1−θ)) under P(θ), and never below 3.

---

## 4. What is new relative to the sources

- Theorem 1: new. Henriksson (Hexagon 2612.03876) has degree 25. GRHFailsInEveryDegreeAboveNine.md has real d > 9, and its method is provably stuck at 9 (its Proposition 8). The new idea is a *diluted* coherent block: N = P^{β+κ} seed primes with coefficient −P^{−κ}, κ ∈ (β − 2α, 1 − β). Its dual norm in the L²-sampling space tends to 0, so all products of seeds are absorbed by the contraction. Pure ±1 blocks cannot be absorbed there: their k-fold products cost exp(P^{2δ_β+2α}). Two further ingredients are new: the identity Λ(s) = Λ₀(I − E)^{−1}R_s, whose remainder R_s is built from the Mellin kernel K_s and its cell oscillations, and the resulting control polynomial in |t|.
- Corollary 2: GRH failure in the integer degrees 5–9 (open in SelbergClassCounterexampleCrossings, which asked for 7–9) and in all real d > 80/19. Corollary 3: RH for ζ implies that GRH fails in S above degree 4.
- Corollary 4: a positive proportion of zeros off the line up to height q^c, and a lattice component in the pair correlation. SelbergClassCounterexampleCrossings had positive proportion only for |t| ≤ 2.
- Theorem 5: new. First Lindelöf-type violation in S (conductor aspect).
- Theorem 6: new as stated for S. It is a Bohr-type equality of abscissae for polynomial Euler products, with the zero-free consequence; the Kronecker-plus-harmonic-coefficient argument is elementary.
- Theorem 7 and Corollary 7.1: Bohr–Landau method transplanted to polynomial Euler products in S. The method is classical; it is used here as a barrier against problem Q2 of SelbergClassCounterexampleCrossings.
- Proposition 8: new. It gives the exact real-part range of the L²-sampling method.

## 5. Enumeration-only data

Program feas.cpp in this folder (g++ -O2 -std=c++17, under one second). For d ∈ {4.22, 4.5, 5, 6, 7, 8, 9, 9.5, 12, 25} and 39 equally spaced β ∈ (1/2, 1/2 + 1/d), it searches a grid of (α, κ, κ') and checks every exponent inequality of Proposition 1.7 and Lemma 1.5 at σ = β − η₀, β, β + η₀. All 390 grid points are feasible. This only checks the hand computation in §1.1 and §1.4; it is not used in any proof.

## 6. Open questions

- Q1. GRH in degrees 2, 3, 4 and in (2, 80/19] \ ℕ. The L²-sampling method cannot go below 3 (Proposition 8), and under RH for ζ it reaches every d > 4. Integer degree 4 is the first case where a new idea is needed even conditionally.
- Q2. Is there one F ∈ S with infinitely many zeros in σ > 1/2? By Theorems 6 and 7, such zeros must lie left of σ_u, and in positive density only left of 1 − 1/(2d). In all known constructions, the coefficients above the conductor are forced by the functional equation; seeds above q_F cannot be diluted enough (the analogue of §1.1 forces β < 1/2 + α − 2/d < 1/2).
- Q3. Lindelöf in the t-aspect: does some F ∈ S have μ_F(1/2) > 0? By Corollary 7.1, a positive answer to Q2 at positive density would give one.
- Q4. Siegel-type zeros. Is there, in fixed degree d, a sequence F ∈ S with real zeros β_F → 1? Known constructions give β ≤ 1 − 2/d − O(d^{−2}) (ℓ_λ method) and β < 1/2 + 1/d (L² method).
- Q5. Can the threshold 1 − 1/(2d) of Theorem 7 be lowered to 1 − 2/d? That would show that the ℓ_λ constructions are extremal for positive density.
