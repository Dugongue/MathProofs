# Degrees of the extended Selberg class are {0,1} ∪ [2,∞)

## Headline

The set of degrees of the extended Selberg class S# is exactly {0, 1} ∪ [2, ∞): every real d > 2 is the degree of an entire element of S# with real coefficients, one gamma factor Γ(ds/2), root number +1 and any sufficiently large conductor (Theorem 1). Together with Kaczorowski–Perelli's theorems for (0,1) and (1,2), this settles the degree question for S#. The degree conjecture therefore fails in S# at every non-integer d > 2. The threshold 2 of the method is exactly the boundary of the known exclusions. For the Selberg class S itself, the threshold of Shaibat's construction falls from 60/13 ≈ 4.615 to 80/19 ≈ 4.211 (Theorem 2). Under RH it falls to 4. No refinement of the prime input can take the method below 3 (Theorem 3, Proposition 4).

## Results

| # | Statement | Status |
|---|---|---|
| 0 | Check of Shaibat's construction (Hexagon 2612.03803): no gap found; two simplifications | PROVED (verification) |
| 1 | Deg(S#) = {0,1} ∪ [2,∞). Every real d > 2 occurs with Γ(ds/2), ω = 1, real coefficients, conductor d^d M² for every large M | PROVED |
| 2 | S contains entire elements of every real degree d > 80/19, with real completely multiplicative coefficients and conductor d^d M² for every large M | PROVED (for the one input taken from 2612.03803, see §0) |
| 3 | If all intervals [x, x+x^θ] contain ≫ x^θ/log x primes, every d > max(3, 2/(1−θ)) occurs in S. Under RH every d > 4 occurs | CONDITIONAL (prime hypothesis P(θ); RH) |
| 4 | Barrier: the constraint set of the method is nonempty iff d > max(3, 2/(1−θ)) for S, and iff d > 2 for S# | PROVED (about the method) |
| 5 | Invariants: for each d as in 1–2, every conductor q ≥ q₀(d) and every ξ = −1 + iθ (θ ∈ ℝ) occurs. Deg(S) ⊇ {0} ∪ ℕ ∪ (80/19, ∞) | PROVED |
| 6 | Real-degree primitivity criterion: Gu's oscillatory bound for products holds for every real d > (3+√5)/2. A non-integer degree in (2,3) forces primitivity; one in (3,4) forces "primitive or L(s+iθ,χ)·primitive" | PROVED |
| 7 | A necessary condition from the standard twist: if F ∈ S has degree d > 1 and Euler exponent θ_F < 1/(2d), then Σ_p |a_F(p)| p^{−σ} = ∞ for every σ < (d+1)/(2d). The constructions meet this condition with room to spare | PROVED (from Kaczorowski–Perelli's standard-twist theorem) |
| 8 | Primitivity of the real-degree elements of S; unique factorisation; degrees of S in (2, 80/19] \ ℕ; small conductors | OPEN |

Notation used throughout. For c > 0 let dμ_c(r) = r^{c−1} dr on (0,∞) and e_t(r) = exp(−π t r²). Fix d > 2 and write D = d/2. For a parameter M > 1 put Y = √M and, for x, t > 0,

  g_t(x) = exp(−π t (x/M)^{1/D}),  f_t(x) = g_t(x) − t^{−D} g_{1/t}(x).

For X > 0 let J_X = [X, 2X), and write ‖·‖_{2,X} for the L²(dx)-norm on J_X; ‖·‖₂ is the L²(dx)-norm on (0,∞). Let ℓ(x) = 1 + max(0, log x). Dyadic scales are 𝒵 = {2^j Y : j ∈ ℤ}.

The classes. S# (Kaczorowski–Perelli) consists of the Dirichlet series F(s) = Σ a(n) n^{−s}, not identically zero, that satisfy three conditions. The series converges absolutely for Re s > 1. Some (s−1)^m F(s) is entire of finite order. There is a functional equation Λ(s) = ω \overline{Λ(1−s̄)}, where Λ(s) = Q^s ∏_{j=1}^r Γ(λ_j s + μ_j) F(s), Q > 0, λ_j > 0, Re μ_j ≥ 0 and |ω| = 1. The class S adds four conditions: a(1) = 1, a(n) ≪_ε n^ε, and log F(s) = Σ b(n) n^{−s} supported on prime powers with b(n) ≪ n^θ for some θ < 1/2. The degree is d_F = 2Σλ_j, the conductor q_F = (2π)^{d_F} Q² ∏ λ_j^{2λ_j}, and ξ_F = 2Σ(μ_j − 1/2). All three are invariants (Kaczorowski–Perelli, "On the structure of the Selberg class, II: invariants and conjectures", J. reine angew. Math. 524 (2000)). For the degree, the invariance also follows from |F(1−σ+it)|/|F(σ+it)| ≍ |t|^{d_F(σ−1/2)} (Stirling).

Known exclusions used: S#_d = ∅ for 0 < d < 1 (Conrey–Ghosh, Internat. Math. Res. Notices 1993, for S; Kaczorowski–Perelli, "On the structure of the Selberg class, I: 0 ≤ d ≤ 1", Acta Math. 182 (1999), for S#), and S#_d = ∅ for 1 < d < 2 (Kaczorowski–Perelli, "On the structure of the Selberg class, VII: 1 < d < 2", Ann. of Math. 173 (2011)). A search of the arXiv listing of Kaczorowski–Perelli found no exclusion of any degree above 2.

---

### 0. Check of the source construction (Shaibat, "Real degrees in the Selberg class", Hexagon 2612.03803, unrefereed December 2026 preprint)

That paper calls its main theorem "proposed". We re-derived every step: the Gaussian isometry and its density argument, Lemma 2 (derivative and point values), the trace inequality, Lemma 3 (mass of a cell), Proposition 4 (‖E‖ = o(1) and E f_t = f_t − B S f_t), Lemma 5 (composite terms), the fixed point, and the completion and degree argument. We found no gap. The one delicate point is the identification of point values in Proposition 4: the operator is defined on L²-classes, but the identity is needed at individual integers. The local uniform convergence argument given there is correct. Section 1 below reproduces it in the form we use.

Two remarks change the outcome.

- (a) Lemma 3 uses the Guth–Maynard asymptotic for primes in all intervals of length x^{17/30+ε} ("New large value estimates for Dirichlet polynomials", Ann. of Math. 203 (2026), Cor. 1.3). The argument only uses a **lower bound of the right order**, N_I ≫ H/log X. The upper bounds it needs (also after division by q ≤ 2X^δ) follow from the Brun–Titchmarsh inequality π(x+y) − π(x) ≤ 2y/log y (Montgomery–Vaughan, Mathematika 20 (1973)). The lower bound holds for h ≥ 0.525 by Baker–Harman–Pintz ("The difference between consecutive primes, II", Proc. London Math. Soc. 83 (2001)): π(x) − π(x − x^{0.525}) ≥ (9/100) x^{0.525}/log x for large x. This moves the threshold from 60/13 to 80/19 (Theorem 2).
- (b) The restriction ρ > 1/3 in display (params) of that paper is never used.

A consistency check that the construction passes is Proposition 7. Kaczorowski–Perelli's standard twist forces β ≤ (d−1)/(2d) for the decay exponent of the prime coefficients. The construction gives β = h/2 − α < 1/2 − 3/(2d), which satisfies this.

---

### 1. Theorem 1 (PROVED). The degree spectrum of S#

**Theorem 1.** Let d > 2 be real. There is M₀(d) such that for every real M ≥ M₀ there exists F(s) = Σ a(n) n^{−s} ∈ S# with the following properties:

- a(1) = 1 and a(n) = 0 for 1 < n < √M;
- a(n) ∈ ℝ, and a(n) ≪ n^κ for every κ > max(0, 3/(2d) − 1/2) (so a(n) → 0 when d > 3);
- F is entire, and Λ(s) = (Mπ^{−d/2})^s Γ(ds/2) F(s) is entire and satisfies Λ(s) = Λ(1−s).

In particular d_F = d, q_F = d^d M², ξ_F = −1 and ω = 1.

**Corollary 1.1.** {d_F : F ∈ S#} = {0, 1} ∪ [2, ∞).

*Proof of the corollary.* Degrees are ≥ 0. Degree 0 occurs (F = 1), and every integer k ≥ 1 occurs (ζ^k). Non-integer d > 2 occurs by Theorem 1. The intervals (0,1) and (1,2) are excluded by the theorems of Conrey–Ghosh and Kaczorowski–Perelli cited above. ∎

**Parameters.** Fix ρ ∈ (2/d, 1), put h = 1 − ρ ∈ (0, 1 − 2/d), and fix α ∈ (1/(2d), 1/d). All constants C below depend only on d, ρ, α, never on M, X, Z or t.

#### 1.1 The transform

For c > 0, on the real span of {e_t : t > 0} put T_c e_t = t^{−c/2} e_{1/t}. Since

  ⟨e_t, e_u⟩_{L²(μ_c)} = Γ(c/2) / (2π^{c/2}(t+u)^{c/2}) = ⟨t^{−c/2}e_{1/t}, u^{−c/2}e_{1/u}⟩_{L²(μ_c)},

T_c is well defined and isometric on the span, and T_c² = id there. The span is dense in L²(μ) for μ = μ_c, and also for μ = μ_d + μ_{d+2}. To see this, suppose b ⊥ e_n for all integers n ≥ 1. Then b e_1 dμ is a finite signed measure. Its image under r ↦ y = e^{−πr²} ∈ (0,1) has ∫ y^k = 0 for all k ≥ 0, so it vanishes, and since the map is a homeomorphism, b = 0 a.e. Thus T_c extends to an isometric involution of L²(μ_c). (Concretely, T_c is the Hankel transform (T_c B)(r) = 2π r^{1−c/2} ∫₀^∞ B(p) J_{c/2−1}(2πrp) p^{c/2} dp, the radial Fourier transform in "dimension c". The construction does not need this formula.)

On Gaussians, (T_c e_t)'(r) = −2πr · t^{−(c+2)/2} e_{1/t}(r) = −2πr (T_{c+2} e_t)(r). For B ∈ L²(μ_d + μ_{d+2}), approximate B by Gaussian combinations B_k in that space. Then T_d B_k → T_d B and T_{d+2} B_k → T_{d+2} B in L² of every compact subinterval of (0,∞). Testing against C_c^∞ functions gives, in the weak sense and hence for a locally absolutely continuous representative,

  (1.1)  (T_d B)'(r) = −2πr (T_{d+2} B)(r).

In the variable x = M r^d, write B(r) = b(Mr^d) and define (Tb)(Mr^d) = (T_d B)(r). Since dx = Md · dμ_d, T is an isometric involution of L²(dx). Because e_t(r) = g_t(Mr^d), we get T g_t = t^{−D} g_{1/t}, and therefore

  (1.2)  T f_t = −f_t.

**Lemma 1.2** (Shaibat, Lemma 2). Let b ∈ L²(dx) be supported in J_Z, let X > 0 and v = (XZ/M²)^{1/d}. Then u = Tb has a locally absolutely continuous representative with

  ‖x u'‖_{2,X} ≤ C v ‖b‖₂,  sup_{J_X} |u| ≤ C X^{−1/2} v ‖b‖₂,  ‖u‖_{2,X} ≤ C min(1, v) ‖b‖₂.

*Proof.* We have x d/dx = (r/d) d/dr. By (1.1),

  ‖xu'‖²_{2,X} = (4π²M/d) ∫_{Mr^d ∈ J_X} r² |T_{d+2}B|² dμ_{d+2}.

On that region r² ≤ (2X/M)^{2/d}. By isometry in dimension d+2,

  ‖T_{d+2}B‖²_{μ_{d+2}} = ∫ |B|² r² dμ_d ≤ (2Z/M)^{2/d} ‖b‖₂²/(Md).

Multiplying the two gives the first bound. For W = 2^j X with j ≥ 0, Cauchy–Schwarz gives ∫_{J_W} |u'| ≤ (2W)^{−1/2} ‖xu'‖_{2,W} ≤ C X^{−1/2} v 2^{j(1/d−1/2)} ‖b‖₂. This is summable in j because d > 2. Hence u has a limit at ∞, which must be 0 since u ∈ L². Integrating from ∞ gives the sup bound. The L²-bound follows from the sup bound and from ‖u‖₂ = ‖b‖₂. ∎

**Lemma 1.3** (trace). Let J be an interval of length λ > 0 and u absolutely continuous on J. Then sup_J |u|² ≤ λ^{−1}‖u‖²_{L²(J)} + 2‖u‖_{L²(J)}‖u'‖_{L²(J)}. Consequently, for X ≥ 1,

  Σ_{n ∈ ℤ ∩ [X,2X]} |u(n)|² ≤ 2‖u‖²_{L²[X,2X]} + 2‖u‖_{L²[X,2X]} ‖u'‖_{L²[X,2X]}.

*Proof.* Choose x₀ ∈ J with |u(x₀)|² ≤ λ^{−1}‖u‖²_{L²(J)} and integrate (|u|²)' = 2Re(ū u') from x₀. For the sum, apply the first inequality on the intervals [n−1/2, n+1/2] ∩ [X,2X]. These have length ≥ 1/2 and disjoint interiors. Then use Cauchy–Schwarz over n. ∎

#### 1.2 The sample space

Let A = {1} ∪ {n ∈ ℤ : n ≥ Y}. Define

  ℋ = L²((0,∞), x^{2α}dx) ⊕ ℓ²(A, n^{2α}).

A vector b = (b_c, b_a) has a continuous component and independent atomic coordinates. A continuous function f with finite norms is identified with ιf = (f, f|_A). Let 𝒫 = ℓ²({n ≥ Y}, n^{2α}), let S : ℋ → 𝒫 restrict the atomic part to n ≥ Y (so ‖S‖ ≤ 1), and let ev : ℋ → ℝ be the coordinate at the atom 1 (‖ev‖ = 1). Each f_t lies in ℋ, because f_t is bounded near 0 and decays like exp(−c x^{1/D}).

**Cells.** For X ∈ 𝒵 with X ≥ Y, divide J_X into ⌈X^ρ⌉ equal half-open intervals ("cells") of length H = H_X, so X^h/2 ≤ H ≤ X^h. Take M large enough that X^h ≥ 8 for X ≥ Y. Then every cell I contains N_I integers with 3H/4 ≤ N_I ≤ 5H/4, and the total mass satisfies m(I) := ∫_I x^{2α}dx + Σ_{n∈I} n^{2α} ≤ 3(2X)^{2α} H.

For s ∈ 𝒫 let s̄_I = N_I^{−1} Σ_{n∈I} s_n. Let Bs ∈ ℋ have both components equal to s̄_I on each cell I, and be zero on (0,Y) and at the atom 1. By Cauchy–Schwarz,

  ‖Bs‖²_ℋ = Σ_I m(I)|s̄_I|² ≤ Σ_I (m(I)/N_I) Σ_{n∈I}|s_n|² ≤ C‖s‖²_𝒫,

and for the unit vector e_n with n ∈ I,

  (1.3)  ‖B e_n‖_ℋ = m(I)^{1/2}/N_I ≤ C X^{α} H^{−1/2} ≤ C n^{α−h/2}.

#### 1.3 The error operator

Let b ∈ ℋ have continuous part supported in finitely many J_Z (Z ∈ 𝒵), and let u = T b_c be the continuous representative. Define Eb ∈ ℋ as follows:

- continuous part: −u(x) for 0 < x < Y, and ū_I − u(x) for x ∈ I;
- atomic part: −u(1) at the atom 1, and ū_I − u(n) at the atoms n ∈ I.

Here ū_I = N_I^{−1} Σ_{n∈I} u(n). The atoms of b play no role.

**Proposition 1.4** (Shaibat, Proposition 4, adapted). ‖Eb‖_ℋ ≤ ε(M)‖b‖_ℋ with ε(M) = C(M^{−α} + M^{−2α}) → 0. Hence E extends to a bounded operator on ℋ with ‖E‖ ≤ ε(M). Moreover, for every t > 0,

  (1.4)  E ιf_t = ιf_t − B S ιf_t.

*Proof.* Write b_Z for the restriction of b_c to J_Z. Then ‖b_Z‖₂ ≤ Z^{−α}‖b‖_ℋ. Let E_{X,Z} be the part of E b_Z on J_X (both components, excluding the atom 1), and E_{1,Z} the atom-1 coordinate. Then ‖Eb‖ ≤ (Σ_{X,Z}‖E_{X,Z}‖ + Σ_Z‖E_{1,Z}‖)‖b‖_ℋ, with operator norms taken from (b_Z, ‖·‖₂-weighted as above). Throughout, v = (XZ/M²)^{1/d}.

(i) *Below Y.* For X < Y the output is −u on J_X with weight ≤ (2X)^{2α}. By Lemma 1.2, ‖E_{X,Z}‖ ≤ C X^α Z^{−α} min(1, v). The two bounds meet at Z₀ = M²/X. Below Z₀ the Z-exponent is 1/d − α > 0, and above it the exponent is −α < 0. So Σ_Z ≤ C X^α Z₀^{−α} = C X^{2α} M^{−2α}, and Σ_{X<Y} ≤ C Y^{2α}M^{−2α} = C M^{−α}.

(ii) *The atom 1.* Put v₁ = (Z/M²)^{1/d}. Lemma 1.2 with X = 1 gives |u(1)| ≤ C v₁‖b_Z‖₂. Lemma 1.3 on [1,2], together with Lemma 1.2, gives |u(1)|² ≤ ‖b_Z‖₂² + C v₁‖b_Z‖₂², so |u(1)| ≤ C(1+v₁)^{1/2}‖b_Z‖₂. Thus ‖E_{1,Z}‖ ≤ C Z^{−α} min(v₁, (1+v₁)^{1/2}). Below Z = M² the Z-exponent is 1/d − α > 0. Above it the exponent is 1/(2d) − α < 0, and this is where α > 1/(2d) is used. So Σ_Z ≤ C M^{−2α}.

(iii) *At or above Y.* Let X ≥ Y and let I be a cell of J_X. For x, y ∈ Ī, |u(x) − u(y)| ≤ H^{1/2}‖u'‖_{L²(I)}, so each output value on I (continuous or atomic) has modulus ≤ H^{1/2}‖u'‖_{L²(I)}. Hence

  ‖E_{X,Z} b_Z‖² ≤ Σ_I m(I) H ‖u'‖²_{L²(I)} ≤ C X^{2α} H² X^{−2}‖xu'‖²_{2,X} ≤ C X^{2α−2ρ} v²‖b_Z‖₂².

Alternatively, bound the two terms separately. The means contribute Σ_I m(I)|ū_I|² ≤ C X^{2α}Σ_{n∈[X,2X]}|u(n)|². The values −u contribute ≤ (2X)^{2α}(‖u‖²_{2,X} + Σ_n|u(n)|²). By Lemma 1.3 and Lemma 1.2, Σ_n |u(n)|² ≤ C(1 + v/X)‖b_Z‖₂². Therefore

  (1.5)  ‖E_{X,Z}‖ ≤ C X^α Z^{−α} min{X^{−ρ}v, 1 + (v/X)^{1/2}}.

Let Z_* = M² X^{dρ−1}, the scale at which v = X^ρ. For Z ≤ Z_* use the first bound. Its Z-exponent is 1/d − α > 0, so the sum is ≤ C X^α Z_*^{−α}. For Z > Z_* use the second bound. Here v/X = X^{ρ−1}(Z/Z_*)^{1/d} ≤ (Z/Z_*)^{1/d}, and both Z-exponents −α and 1/(2d) − α are negative, so the sum is again ≤ C X^α Z_*^{−α}. Hence Σ_Z‖E_{X,Z}‖ ≤ C M^{−2α} X^{−α(dρ−2)}. Since dρ > 2, summing over X ∈ 𝒵, X ≥ Y, gives ≤ C M^{−2α}.

(iv) *Identification (1.4).* Let b_k = ι f_t with the continuous part truncated to ∪_{|j|≤k} J_{2^jY}. Then b_k → ιf_t in ℋ, so E b_k → E ιf_t. In radial coordinates the truncations converge in L²(μ_d + μ_{d+2}), because f_t is bounded at 0 and decays like exp(−cr²). By the two isometries and (1.1), T b_k and (T b_k)' converge in L² of every compact subinterval of (0,∞). By Lemma 1.3, T b_k → T f_t = −f_t locally uniformly, using (1.2). Every cell contains finitely many integers. Hence each coordinate of E b_k, continuous on compact subsets and atomic, converges to the corresponding coordinate of ιf_t − B S ιf_t (with u = −f_t, the cell value is −ū_I + f_t). Limits in ℋ and pointwise limits agree. ∎

#### 1.4 Construction of the coefficients

Take M with ε(M) ≤ 1/2 and put 𝒦 = (I − E)^{−1}B : 𝒫 → ℋ, so ‖𝒦‖ ≤ 2‖B‖. By (1.4), (I−E)ιf_t = B S ιf_t, so 𝒦 S ιf_t = ιf_t. The functional ev∘𝒦 is bounded on 𝒫, so by the Riesz representation there is a sequence c = (c_n)_{n≥Y} with Σ_n |c_n|² n^{−2α} < ∞ and ev 𝒦 s = −Σ_n c_n s_n, the series converging absolutely for each s ∈ 𝒫. Since B vanishes at the atom 1, ev 𝒦 = ev E 𝒦. By (1.3),

  |c_n| = |ev E 𝒦 e_n| ≤ ε(M) · 2 · C n^{α−h/2}.

Set a(1) = 1, a(n) = c_n for n ≥ Y, and a(n) = 0 otherwise. Then for every t > 0,

  (1.6)  Σ_{n≥1} a(n) f_t(n) = f_t(1) + Σ_{n≥Y} c_n f_t(n) = f_t(1) − ev 𝒦 S ιf_t = f_t(1) − f_t(1) = 0.

All objects are real, so a(n) ∈ ℝ. Choosing ρ close to 2/d and α close to 1/(2d) makes α − h/2 as close as desired to 3/(2d) − 1/2, which gives the coefficient bound. By Cauchy–Schwarz, Σ|a(n)| n^{−σ} ≤ C(Σ_n n^{2α−2σ})^{1/2} < ∞ for σ > α + 1/2, and α + 1/2 < 1.

#### 1.5 Functional equation and degree

Put Θ(t) = Σ a(n) g_t(n). Identity (1.6) says Θ(t) = t^{−D}Θ(1/t). For t ≥ 1 and n ≥ 1,

  t(n/M)^{1/D} ≥ (t/2)(1/M)^{1/D} + (1/2)(n/M)^{1/D},

so Θ(t) = O_M(e^{−κt}) with κ = π M^{−1/D}/2 (a(n) grows at most polynomially). For σ > 1, the integrals ∫₀^∞ g_t(n) t^{Dσ} dt/t = (Mπ^{−D})^σ Γ(Dσ) n^{−σ} justify integrating term by term:

  (Mπ^{−D})^s Γ(Ds) F(s) = ∫₀^∞ Θ(t) t^{Ds} dt/t = ∫₁^∞ Θ(t)(t^{Ds} + t^{D(1−s)}) dt/t.

The right side is entire, of order ≤ 1 (bounded by C_M κ^{−D(R+1)}Γ(D(R+1)) on |s| ≤ R), and invariant under s ↦ 1−s. Since 1/Γ is entire of order 1, F is entire of finite order. The degree is 2D = d. The conductor is (2π)^d (Mπ^{−D})² D^{2D} = d^d M², ξ = 2(0 − 1/2) = −1, and ω = 1 because Θ is real. ∎

**Remark 1.5** (exactness of the threshold 2). The method uses d > 2 twice. Lemma 1.2 integrates from ∞ (exponent 1/d − 1/2 < 0). The scale sum in (iii) needs dρ > 2 with ρ ≤ 1. At d = 2 both fail, and both fail only logarithmically. Hecke's theory of Dirichlet series for the groups G(λ) gives degree-2 elements of S# for all conductors ≥ 4. Kaczorowski–Perelli ("Forbidden conductors of L-functions and continued fractions of particular form", arXiv) show that smaller degree-2 conductors are restricted. So the large-conductor flexibility of Theorem 1 is the analogue in degree d > 2 of Hecke's λ ≥ 2 phenomenon, and the boundary 2 is sharp for S# by KP VII.

---

### 2. Theorem 2 (PROVED). Real degrees in S above 80/19

**Theorem 2.** Let d > 80/19 be real. There is M₀(d) such that for every real M ≥ M₀ there is an entire F ∈ S with the following properties:

- a(n) real and completely multiplicative, with a(p) = 0 for p ≤ √M and |a(p)| ≤ C p^{−β} for some β = β(d) > 0;
- Λ(s) = (Mπ^{−d/2})^s Γ(ds/2) F(s) = Λ(1−s), entire.

So d_F = d, q_F = d^d M², ξ_F = −1 and ω = 1.

**Parameters.** Choose ρ ∈ (2/d, 19/40), which is possible since 2/d < 19/40. Put h = 1 − ρ > 21/40. Choose α with 1/(2d) < α < min(1/d, h/2), which is possible since 1/(2d) < 19/160 < 21/80 < h/2. Choose δ ∈ (0, 1/4) with δ < h/2.

**Space.** Let ν be completely multiplicative with ν(p) = 1_{p>Y} ℓ(p)^{−3}. Let

  dm = x^{2α}ℓ(x)^{−4}dx + Σ_{n≥1} n^{2α}ν(n)δ_n,  ℋ = L²(dm),

with continuous and atomic components treated as in 1.2 (atoms of positive mass: 1, and the integers all of whose prime factors exceed Y). Let 𝒫 = ℓ²(primes p > Y; p^{2α}ν(p)) and let S be restriction to these primes. Cells are as in 1.2. In each cell, 𝒫_I is the set of primes p > Y in I and N_I = #𝒫_I. B assigns the mean N_I^{−1}Σ_{p∈𝒫_I} s_p on I.

**Lemma 2.1** (cell mass; replaces Shaibat's Lemma 3). For M large, uniformly over cells I ⊂ J_X (X ≥ Y):

  N_I ≍ H/ℓ(X),  Σ_{n∈I} ν(n) ≤ C H ℓ(X)^{−4},  m(I) ≤ C X^{2α} H ℓ(X)^{−4}.

*Proof.* Lower bound for N_I: split I into ⌊H/X^{0.525}⌋ ≥ 1 consecutive intervals of length (2X)^{0.525} or less, each of the form [y − y^{0.525}, y]. By Baker–Harman–Pintz each contains ≥ (9/100) y^{0.525}/log y primes. Upper bound: Brun–Titchmarsh. Primes contribute ≤ N_I ℓ(X)^{−3} to Σν.

Composites n = qp ∈ I with q > 1 and p ≥ X^{1−δ}: here q ≤ 2X^δ, and p lies in an interval of length y = H/q ≥ X^{h−δ}/4. By Brun–Titchmarsh there are ≤ 2y/log y ≤ C H/(q ℓ(X)) choices, using h − δ > h/2. Since ν(qp) ≤ ν(q) ℓ(X)^{−3}, the contribution is ≤ C H ℓ(X)^{−4} Σ_{q>1} ν(q)/q. This last sum is ∏_{p>Y}(1 − ν(p)/p)^{−1} − 1 = o(1).

Composites whose prime factors are all < X^{1−δ}: multiply the prime factors until the product r first exceeds X^{δ/2}. Then r < X^{1−δ/2}, and s = n/r > X^{δ/2}. Since ℓ(ab) ≤ ℓ(a)ℓ(b), complete multiplicativity gives ν(k) ≤ ℓ(k)^{−3}, so ν(n) ≤ ℓ(r)^{−3}ℓ(s)^{−3} ≤ C ℓ(X)^{−6}. At most H + 1 integers lie in I. The bound for m(I) follows by adding the continuous mass. ∎

Consequently, as in 1.2, ‖B‖ ≤ C and ‖B e_p‖ = m(I)^{1/2}/N_I ≤ C p^{α−h/2}/ℓ(p).

**Proposition 2.2.** E, defined by the formula of 1.3 with means over 𝒫_I, satisfies ‖E‖ = o(1) and ‖ev E‖ = o(1) as M → ∞, and E ιf_t = ιf_t − B S ιf_t.

*Proof.* Repeat the proof of Proposition 1.4 with three changes. First, the input bound is ‖b_Z‖₂ ≤ Z^{−α}ℓ(2Z)²‖b‖_ℋ. Second, the means satisfy Σ_I m(I)|ū_I|² ≤ C X^{2α}ℓ(X)^{−3}Σ_{p∈J_X}|u(p)|² ≤ C X^{2α}Σ_n|u(n)|². Third, the atomic weights are n^{2α}ν(n) ≤ (2X)^{2α}. The logarithmic factors ℓ(2Z)² are absorbed because every Z-sum in (i)–(iii) is geometric with a strictly nonzero exponent, and ℓ(2^{j+1}Z_*) ≤ (1+j)ℓ(2Z_*). The resulting bounds are C M^{−α}ℓ(M)², C M^{−2α}ℓ(M)² (atom 1) and C M^{−2α}ℓ(M)² Σ_{X≥Y} X^{−α(dρ−2)}ℓ(X)². Part (iv) is unchanged. ∎

**Lemma 2.3** (Shaibat, Lemma 5). Identify 𝒫* with sequences c = (c_p)_{p>Y} with ‖c‖_*² = Σ |c_p|²/(p^{2α}ν(p)). Let a_c be the completely multiplicative extension (a_c(p) = 0 for p ≤ Y), and let L_c(b) = Σ_{Ω(n)≥2, ν(n)>0} a_c(n) b(n) (atomic coordinates). For ‖c‖_*, ‖c'‖_* ≤ r ≤ 1/2,

  ‖L_c‖_{ℋ*} ≤ C r²,  ‖L_c − L_{c'}‖_{ℋ*} ≤ C r ‖c − c'‖_*.

*Proof.* At level Ω(n) = k, each n gives ∏_j |c_{p_j}|²/(p_j^{2α}ν(p_j)) for its prime factors. Summing over all ordered k-tuples bounds the dual norm squared at level k by ‖c‖_*^{2k}. For the difference, telescope the product: there are k terms, each bounded by r^{k−1}‖c−c'‖_*. Sum over k ≥ 2. ∎

**Fixed point and conclusion.** Put Φ(c) = −(ev + L_c)𝒦 with 𝒦 = (I−E)^{−1}B. Then ‖Φ(c)‖_* ≤ ‖ev E‖‖𝒦‖ + C r² and ‖Φ(c) − Φ(c')‖_* ≤ C r‖c − c'‖_*. Fix r with Cr ≤ 1/2, then M with ‖ev E‖‖𝒦‖ ≤ r/2. The contraction principle gives c = Φ(c). Pairing with S ιf_t, and using 𝒦 S ιf_t = ιf_t,

  Σ_{p>Y} c_p f_t(p) = −f_t(1) − L_c(f_t),

that is, Σ_n a_c(n) f_t(n) = 0 for all t > 0. Moreover |c_p| = |Φ(c)e_p| ≤ C p^{α−h/2}/ℓ(p), and α < h/2. Enlarging M gives |c_p| ≤ 1 for all p, so |a(n)| ≤ 1. The logarithm of F has coefficients c_p^k/k, so θ = 0. Section 1.5 then applies verbatim. β = h/2 − α > 0. ∎

---

### 3. Theorem 3 (CONDITIONAL). Better prime input

Hypothesis P(θ): there are c, x₀ > 0 with π(x + x^θ) − π(x) ≥ c x^θ/log x for all x ≥ x₀.

**Theorem 3.** Assume P(θ). Then the conclusion of Theorem 2 holds for every real d > max(3, 2/(1−θ)). Under the Riemann hypothesis for ζ, it holds for every d > 4.

*Proof.* In §2 the prime input enters only through the lower bound in Lemma 2.1, which needs h > θ (split the cell into intervals of length x^θ). The other constraints are ρ > 2/d, 1/(2d) < α < 1/d, and α ≤ h/2. The last is needed for |c_p| ≤ C p^{α−h/2}/ℓ(p) ≤ 1; equality is allowed because of the factor 1/ℓ(p). These are simultaneously satisfiable iff 2/d < min(1−θ, 1−1/d), i.e. iff d > 2/(1−θ) and d > 3. Under RH, π(x+y) − π(x) = y/log x + O(√x log x), which gives P(θ) for every θ > 1/2 and hence every d > 4. ∎

(Neither RH nor P(θ) for θ < 0.525 is assumed anywhere else in this report.)

### 4. Proposition 4 (PROVED). The barrier of the method

**Proposition 4.** The constraints used by the sampling construction are:

- (i) dρ > 2 (summability over output scales);
- (ii) h = 1 − ρ > θ (prime count, for S) or h ≥ 0 (integer samples, for S#);
- (iii) 1/(2d) < α < 1/d (input below the split; trace above the split and at the atom 1);
- (iv) α ≤ h/2 (Ramanujan bound for completely multiplicative coefficients).

For S, (i)–(iv) are satisfiable iff d > max(3, 2/(1−θ)). For S#, where (iv) is not needed, (i)–(iii) are satisfiable iff d > 2. In particular, no improvement of the prime input lets this construction reach any non-integer degree below 3 in S.

*Proof.* Elementary, as in the proof of Theorem 3. For S#: ρ ∈ (2/d, 1) is nonempty iff d > 2, and (iii) is always nonempty. ∎

Enumeration-only checks of the thresholds 60/13, 80/19, 4 and 3 are listed below.

### 5. Corollary 5 (PROVED). Invariants realised

**Corollary 5.** Let d > 80/19 (for S) or d > 2 (for S#) be non-integer.

1. There is q₀(d) such that every q ≥ q₀(d) is the conductor of an element of degree d (q = d^d M²).
2. For every θ ∈ ℝ there is such an element with ξ_F = −1 + iθ and H-invariants H_F(n) = 2B_n(iθ/2)/D^{n−1} (B_n the Bernoulli polynomials). Take F_τ(s) = F(s + iτ) with τ = θ/d. Its coefficients a(n)n^{−iτ} keep the Euler product and the Ramanujan bound, its completion is Q^s Γ(Ds + iDτ)F(s+iτ), and its root number is Q^{−2iτ}.
3. {d_F : F ∈ S} ⊇ {0} ∪ ℕ ∪ (80/19, ∞), and {d_F : F ∈ S} ∩ ((0,1) ∪ (1,2)) = ∅. The undecided part is [2, 80/19] \ {2, 3, 4}.

*Proof.* Items 1 and 2 are direct computations from Theorems 1 and 2. For item 3, integers come from ζ^k and the exclusions are those cited. ∎

Whether every pair (d, q) ∈ ((80/19,∞) \ ℕ) × (0,∞) occurs is open. The construction needs M large, and the degree-2 analogue (forbidden conductors below 4) suggests that small conductors are constrained.

### 6. Proposition 6 (PROVED). Primitivity in real degree

**Proposition 6.** (a) Let d > (3+√5)/2 be real, λ > 0, β ∈ ℝ, ψ ∈ C_c^∞((1,2)) nonnegative and nonzero, and φ_X(x) = ψ(x/X) cos(λx^{2/d} − β). If F ∈ S has degree d and F = GH with G, H ∈ S nonconstant, then Σ_n a_F(n) φ_X(n) ≪_{F,λ,β,ψ} X^{1 − 1/(2d(d−1))}. Hence, if Σ a_F(n)φ_X(n) ≫ X^{1−τ} along a sequence X → ∞ with τ < 1/(2d(d−1)), then F is primitive.

(b) If F ∈ S has non-integer degree d ∈ (2,3), F is primitive. If F ∈ S has non-integer degree d ∈ (3,4), then F is primitive or F = L(s+iθ, χ)·G with χ a primitive Dirichlet character, θ ∈ ℝ, and G primitive of degree d−1 ∈ (2,3).

*Proof.* (a) This is Gu's proposition in Section 3 ("An oscillatory sum detecting primitivity") of "Counterexamples to Selberg's orthogonality conjectures" (Zenodo 25302608, unrefereed December 2026 preprint), stated there for integers d ≥ 7. Its proof uses integrality in one place only: each factor has degree ≤ d − 1. For real d this still holds, because nonconstant elements of S have degree ≥ 1 (Conrey–Ghosh) and degrees add.

The remaining requirements of that proof hold for real d under the stated condition. It takes σ = 1 − (1/d + 1/(d−1))/2, which must exceed 1/2; this holds iff d² − 3d + 1 > 0, i.e. d > (3+√5)/2. It needs (d−1)/2 < b < 1/(2(1−σ)) = d(d−1)/(2d−1), an interval that is nonempty for every d. The mean-square iteration needs exponent (2σ−1)(b − h_G/2) > 0, which holds since h_G ≤ d−1 < 2b. The stationary-phase bound for the Mellin transform of φ_X uses only the phase λx^{2/d}. The final exponent is σ + 1/d = 1 − 1/(2d(d−1)).

(b) Factor degrees lie in {1} ∪ [2,∞) by the exclusions cited. For d ∈ (2,3): a split d = 1 + (d−1) has d−1 ∈ (1,2), which is impossible, and two factors of degree ≥ 2 give ≥ 4. For d ∈ (3,4): the only possible split is 1 + (d−1) with d−1 ∈ (2,3). Degree-1 elements of S are L(s+iθ,χ) (Kaczorowski–Perelli I). The cofactor G has non-integer degree in (2,3), so it is primitive by the first part. ∎

### 7. Proposition 7 (PROVED). A prime-mass condition from the standard twist

**Proposition 7.** Let F ∈ S have degree d > 1 and Euler exponent θ_F < 1/(2d), i.e. b_F(p^k) ≪ p^{kθ_F}. Then Σ_p |a_F(p)| p^{−σ} = ∞ for every σ < (d+1)/(2d). In particular, if a_F is completely multiplicative with |a_F(p)| ≤ C p^{−β}, then β ≤ (d−1)/(2d).

*Proof.* By Kaczorowski–Perelli's theory of the standard twist ("On the structure of the Selberg class, VI: non-linear twists", Acta Arith. 116 (2005); "The standard twist of L-functions revisited", arXiv), F(s, α) = Σ a(n) n^{−s} e(−n^{1/d}α) has a simple pole at s₀ = (d+1)/(2d) − iθ/d whenever a(n_α) ≠ 0, with n_α = q_F d^{−d} α^d. Take α with n_α = 1, so a(1) = 1. Then Σ|a(n)| n^{−σ} = ∞ for σ < (d+1)/(2d). On the other hand, Σ|a(n)| n^{−σ} ≤ exp(Σ_{p,k} |b(p^k)| p^{−kσ}). The terms with k ≥ 2 converge for σ > θ_F + 1/2, and θ_F + 1/2 < (d+1)/(2d). Hence Σ_p |b(p)| p^{−σ} = ∞ for σ ∈ (θ_F + 1/2, (d+1)/(2d)), and b(p) = a(p). For smaller σ divergence follows a fortiori. For the second claim, Σ_p p^{−β−σ} < ∞ for σ > 1 − β, so 1 − β ≥ (d+1)/(2d). ∎

The constructions of Theorems 2 and 3 have β = h/2 − α < (1 − 2/d)/2 − 1/(2d) = 1/2 − 3/(2d) < (d−1)/(2d). So they satisfy this necessary condition. This is an independent check of Shaibat's construction against a known theorem.

### 8. What remains open (precisely)

- **Q1.** Does S contain an element of non-integer degree d ∈ (2, 80/19]? By Proposition 4, the sampling method cannot go below 3 in S, even with perfect knowledge of primes in short intervals. The obstruction is the pair "α > 1/(2d)" (the integer-trace and atom-1 estimates) and "α ≤ h/2" (Ramanujan) against dρ > 2. In (2,3) every such element would be primitive (Proposition 6(b)).
- **Q2.** Are the elements of Theorem 2 primitive for d ∈ (80/19, ∞) \ ℕ? Proposition 6(a) reduces this to a lower bound X^{1−τ} for Σ a(n)φ_X(n). Gu obtains such a bound by prescribing a Fourier-invariant function V ≈ x^{−τ}cos θ(x) in the interpolation. In the Hilbert space ℋ of §2, V is not a bounded functional: it would need V ∈ L²(x^{−2α}ℓ⁴dx), but α < 1/d < 1/2 − τ. A different norm at the sampling step is needed.
- **Q3.** Unique factorisation into primitives in S. Gu's disproof of the orthogonality conjectures removes the known proof of unique factorisation (Conrey–Ghosh, Prop. 4.4). Our attempt was to build primitive F, G, H, K of degree d with FG = HK, by giving F and G completely multiplicative coefficients α_p, β_p and letting H and K exchange them on a set T of alternate primes. This leads to a coupled linear system whose cyclic iteration operator has norm ≍ 1 rather than < 1. It is not proved.
- **Q4.** For d > 2 non-integer, which conductors q ∈ (0, q₀(d)) occur in S#? Is there a forbidden-conductor phenomenon like Kaczorowski–Perelli's in degree 2?
- **Q5.** Does S# contain elements of non-integer degree with a(n) ≪ n^ε for d ∈ (2,3]? Theorem 1 gives a(n) ≪ n^{3/(2d)−1/2+ε} there.

## What is new relative to the sources

- 0: First independent line-by-line check of 2612.03803. It finds no gap, shows the Guth–Maynard input can be replaced by Baker–Harman–Pintz plus Brun–Titchmarsh, and passes the standard-twist consistency test.
- 1: New. The sources contain no statement about S#, and 2612.03803 covers only d > 60/13. The integer-sample version needs no prime input, no Euler product and no contraction, and reaches the exact boundary d = 2. This answers the degree conjecture for S# completely, negatively, for every non-integer d > 2.
- 2: New threshold, 80/19 instead of 60/13.
- 3: New. Explicit conditional thresholds: 4 under RH, max(3, 2/(1−θ)) under P(θ).
- 4: New. Exact barrier of the method: 3 for S, 2 for S#.
- 5: New bookkeeping of the invariants (conductor ranges, ξ, H-invariants) realised in non-integer degree.
- 6: Extension of Gu's primitivity criterion from integer d ≥ 7 to real d > 2.618, plus the elementary degree-gap primitivity statements.
- 7: Standard consequence of Kaczorowski–Perelli, stated and used here as a consistency check. Not claimed as a major novelty.

## Enumeration-only data

Program: checks.cpp in this folder (g++ -O2 -std=c++17; runs in under one second).

- The Hankel transform in dimensions c = 2.3, 4.6 and 5.5 (quadrature) satisfies T_c e_t = t^{−c/2} e_{1/t} with maximal error 6.4·10⁻¹⁰, and (T_c e_t)' = −2πr T_{c+2} e_t with maximal error 1.6·10⁻⁷ (t ∈ {0.7, 1.9}, r ∈ {0.3, 0.8, 1.4}).
- Bisection on the feasibility of the constraints (i)–(iv) of Proposition 4 gives these thresholds: θ = 17/30 → 4.6155 (= 60/13); θ = 0.525 → 4.2106 (= 80/19); θ = 1/2⁺ → 4.0001; θ = 0.4 → 3.3334; θ = 0.2 → 3.0000 (the barrier 3, not 2/(1−θ) = 2.5).
- At d = 4.25 and θ = 0.525, a feasible choice is ρ = 0.4706, α = 0.1765. Margins: dρ − 2 = 4·10⁻⁵, h − θ = 0.0044, h/2 − α = 0.088, α − 1/(2d) = 0.059, 1/d − α = 0.059.
