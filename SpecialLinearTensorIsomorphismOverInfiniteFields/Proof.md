# Proofs

Notation. K a field, V = K^n, G = GL_n(K)³ acting on V ⊗ V ⊗ V by (g₁,g₂,g₃)·T = (g₁ ⊗ g₂ ⊗ g₃)T, S = SL_n(K)³. For g ∈ G put det g = (det g₁, det g₂, det g₃) and χ(g) = det g₁·det g₂·det g₃. Aut(T) is the stabiliser of T in G. Z_n(K) = {(a^n, b^n, c^n) : a, b, c ∈ K^*, abc = 1}.

**Lemma 0.** If T′ = g₀T, the transporters T → T′ form g₀·Aut(T), and TI_SL(T,T′) holds iff det g₀ ∈ det Aut(T)^{-1} = det Aut(T). The scalar torus {(aI, bI, cI) : abc = 1} lies in Aut(T), so Z_n(K) ⊆ det Aut(T).

Proof. g₀h ∈ S iff det h = (det g₀)^{-1}; det Aut(T) is a group. (aI)⊗(bI)⊗(cI) = abc·Id. ∎

## Result 1 (padding)

Let Ũ = V ⊕ K and T̃ = T viewed in Ũ ⊗ Ũ ⊗ Ũ (zero on the new coordinates). The map T ↦ T̃ is computable in linear time. Claim: TI(T,T′) ⟺ TI_SL(T̃, T̃′).

(⇒) If gT = T′, put g̃_i = g_i ⊕ (det g_i)^{-1}. Then det g̃_i = 1 and g̃T̃ = (gT)~ = T̃′.

(⇐) For a tensor R and mode i let U_i(R) be its mode-i support, the smallest subspace W with R ∈ (W in slot i) ⊗ (everything in the other slots); it is the image of the i-th flattening. Supports are equivariant: U_i(hR) = h_i U_i(R). Since T̃ = T, U_i(T̃) = U_i(T) ⊆ V. Let g̃ ∈ SL_{n+1}(K)³ with g̃T̃ = T̃′. Then g̃_i maps U_i(T) isomorphically onto U_i(T′) ⊆ V. Choose A_i ∈ GL(V) agreeing with g̃_i on U_i(T) (extend a basis of U_i(T) and of U_i(T′) to bases of V; dimensions agree). Since T lies in U₁(T) ⊗ U₂(T) ⊗ U₃(T), (A₁,A₂,A₃)T = (g̃₁,g̃₂,g̃₃)T̃ = T̃′ = T′. ∎

The same argument works for SL_a × SL_b × SL_c and for each of the five actions of CGQTZ Definition 1.2 on which the group acts through supports. Consequences: GI ≤ TI ≤ TI_SL; with CGQTZ Theorem 1.4 (G preserving a form reduces to GL), TI_O, TI_Sp ≤ TI ≤ TI_SL. Therefore the second half of OQ 1.9 ("are they equal?") is equivalent to the first.

## Result 2 (charge sequence)

Define Q_K = (K^*)³/Z_n(K) and π(x,y,z) = xyz. π kills Z_n(K) since (abc)^n = 1, so χ induces Q_K → K^*, surjective because (x,1,1) ↦ x. Its kernel is ker π / Z_n(K). Map ker π → (K^*/K^{*n})², (x, y, 1/(xy)) ↦ (x mod n-th powers, y mod n-th powers). It is surjective. Its kernel: x = a^n, y = b^n, then 1/(xy) = (1/(ab))^n, so the triple is (a^n, b^n, c^n) with c = 1/(ab) and abc = 1, i.e. lies in Z_n(K); conversely Z_n(K) is in the kernel. ∎

By Lemma 0 the actual obstruction for a given T is the image of det g₀ in (K^*)³/det Aut(T), a quotient of Q_K.

## Result 3 (algebraically closed K)

(a) K^{*n} = K^* (x^n − a has a root for every a, in every characteristic), so the Kummer term of Result 2 vanishes and ker π = Z_n(K) ⊆ det Aut(T). Hence det g₀ ∈ det Aut(T) iff χ(g₀) ∈ χ(Aut T): if χ(g₀) = χ(h) with h ∈ Aut(T), then det(g₀h^{-1}) ∈ ker π ⊆ det Aut(T).

(b) Aut(T) is the group of K-points of a Zariski-closed subgroup H ⊆ GL_n³. χ|_H : H → 𝔾_m is a morphism of algebraic groups, so its image is a closed subgroup of 𝔾_m, hence 𝔾_m or a finite subgroup μ_m. Over algebraically closed K the K-points of the image are the image of the K-points. So χ(Aut T) = K^* or a finite cyclic group.

(c) If χ(Aut T) = K^*, then by (a) every GL-transporter can be corrected into S: TI_SL(T,·) = TI(T,·).

(d) Degrees. Let f be a nonzero homogeneous SL³-invariant polynomial of degree k. The space P_k of such invariants is a finite-dimensional G-module on which S acts trivially, so the torus G/S ≅ 𝔾_m³ acts; over algebraically closed K it acts diagonalisably, by characters g ↦ (det g₁)^a (det g₂)^b (det g₃)^c. The element (tI, I, I) multiplies every degree-k polynomial by t^k (the action on functions is the inverse, which changes nothing below), and its determinant triple is (t^n, 1, 1), so t^{na} = t^k for all t ∈ K^*; K is infinite, so k = na, likewise k = nb = nc. Thus n | k and every f ∈ P_k satisfies f(gT) = χ(g)^{d} f(T) with d = k/n. If f(T) ≠ 0 and h ∈ Aut(T), then χ(h)^d = 1, so χ(Aut T) ⊆ μ_d, and χ(g₀)^d = f(T′)/f(T). ∎

## Result 4 (archimedean capacity)

Let ‖·‖ be the Hermitian (Frobenius) norm on ℂ^n ⊗ ℂ^n ⊗ ℂ^n and cap(T) = inf_{s ∈ SL_n(ℂ)³} ‖sT‖².

(a) Given g ∈ GL_n(ℂ)³ choose λ_i ∈ ℂ with λ_i^n = det g_i and put s_i = λ_i^{-1} g_i ∈ SL_n(ℂ). Then gT = λ₁λ₂λ₃·sT and SL·(gT) = λ₁λ₂λ₃·SL·T, so cap(gT) = |λ₁λ₂λ₃|²·cap(T) = |χ(g)|^{2/n}·cap(T).

(b) cap(T) = 0 iff 0 lies in the Euclidean closure of SL·T. By the Hilbert–Mumford criterion this happens iff 0 lies in the Zariski closure (a one-parameter subgroup drives T to 0 in the Euclidean topology; the converse inclusion of closures is trivial), iff every non-constant homogeneous invariant vanishes at T, i.e. iff T is not semistable.

(c) If T is semistable and T′ = g₀T, then |χ(g₀)| = (cap T′ / cap T)^{n/2}; by Result 3(d) applied over ℂ, |χ(h)| = 1 for h ∈ Aut(T), consistent with the independence of the choice of g₀.

(d) Position relative to the barrier theorems. Model S consists of isomorphism questions about structures built from copies of T, T′ and explicit data; cap(T′) is not such a question. Theorem M5 of TensorStructureQueriesSeeOnlyDeterminants concerns equivariant evaluations of degree < q over F_q, i.e. algebraic covariants. cap is a semialgebraic function of the real and imaginary parts of the coordinates (Tarski–Seidenberg), built with complex conjugation; it is neither. So no theorem in this repository bounds what it gives; what it gives is only |χ|. ∎

## Result 5 (Kempf–Ness transfer)

Facts used (Kempf–Ness 1979 over ℂ; Richardson–Slodowy 1990 for real reductive groups closed under transpose; statements used, theorem numbers not opened): for a reductive group H acting linearly and unitarily-compatibly on a space with K = H ∩ (unitary or orthogonal group), an orbit H·v is closed iff it contains a vector of minimal norm, and the minimal vectors of a closed orbit form one K-orbit.

Over ℂ take H = SL_n(ℂ)³ acting on ℂ^{n³}. Then H ∩ U(n³) = SU_n³ (image in GL(ℂ^{n³})): if g₁ ⊗ g₂ ⊗ g₃ is unitary then (g₁*g₁) ⊗ (g₂*g₂) ⊗ (g₃*g₃) = I, so each g_i*g_i = μ_i I with μ_i > 0, g_i = √μ_i u_i with u_i unitary; det g_i = 1 forces μ_i^{n/2}|det u_i| = 1, μ_i = 1, and then det u_i = 1. Over ℝ the same computation with transposes gives H ∩ O(n³) = SO_n(ℝ)³ for H = SL_n(ℝ)³.

Let T be polystable with minimal vector m, and let T′ be given.

TI_SL. If T′ ∈ H·T then H·T′ = H·T is closed and its minimal vectors are K·m, so every minimal vector m′ of H·T′ lies in K·m. Conversely if H·T′ is closed with a minimal vector m′ ∈ K·m ⊆ H·T, then T′ ∈ H·m′ = H·T.

TI over ℂ. GL_n(ℂ)³ = H·{(tI, I, I)}. If T′ = g₀T then by Result 4(a) H·T′ = t·H·T for some t ∈ ℂ^* (t = λ₁λ₂λ₃), closed, with minimal vectors t·SU³·m; so m′ = t·u·m, |t| = ‖m′‖/‖m‖, and m′/‖m′‖ = e^{iθ}u·m/‖m‖ with e^{iθ}u ∈ U_n³ (put the phase on the first factor). Conversely, if m′/‖m′‖ = w·m/‖m‖ with w ∈ U_n³, write w_i = e^{iφ_i}u_i with u_i ∈ SU_n (possible since det w_i ∈ S¹ has an n-th root on S¹); then m′ = r·e^{i(φ₁+φ₂+φ₃)}·u·m ∈ GL³·T with r = ‖m′‖/‖m‖, and T′ ∈ H·m′ ⊆ GL³·T.

TI over ℝ. Every g_i ∈ GL_n(ℝ) factors as g_i = |det g_i|^{1/n}·r_i·s_i with r_i = diag(sign det g_i, 1, …, 1) ∈ O_n(ℝ) and s_i ∈ SL_n(ℝ); so GL_n(ℝ)³ = ℝ_{>0}·O_n(ℝ)³·H (positive scalars act on tensors by a positive factor). Elements of O_n(ℝ)³ normalise H and preserve the norm, so the minimal vectors of H·(oT) are o·SO³·m. The argument of the complex case, with t real and the sign absorbed in O_n, gives TI_ℝ(T,T′) ⟺ m′/‖m′‖ ∈ O_n(ℝ)³·m/‖m‖.

Residual charge. Over ℂ the GL-transporters between unit minimal vectors form a coset of Stab_{U³}(m), and χ restricted to U_n³ takes values in S¹; TI_SL asks whether that coset meets SU³ (up to the scalar normalisation), a continuous phase question. Over ℝ, χ restricted to O_n(ℝ)³ is the sign triple product, and the charge lies in (ℤ/2)³ / (det of the stabiliser), a group of order at most 8.

This is a structural equivalence relative to an oracle returning an exact minimal vector. For rational T the minimal vectors solve the real-algebraic moment-map equations (each flattening Gram matrix equal to ‖m‖²/n · I), so they can be taken real algebraic, but no polynomial bound on their degree or height is known; Result 5 is therefore not a polynomial-time reduction. ∎

## Result 6 (p-adic capacities)

Let ℂ_p be the completion of an algebraic closure of ℚ_p, |·|_p its absolute value, ‖R‖_p the maximum of |coordinates|_p, and cap_p(T) = inf_{s ∈ SL_n(ℂ_p)³} ‖sT‖_p.

(a) As in Result 4(a), with λ_i ∈ ℂ_p, λ_i^n = det g_i: cap_p(gT) = |λ₁λ₂λ₃|_p cap_p(T) = |χ(g)|_p^{1/n} cap_p(T).

(b) If T is semistable, take a nonzero homogeneous invariant f of degree k with f(T) ≠ 0, scaled to have integer coefficients. The ultrametric inequality gives |f(x)|_p ≤ ‖x‖_p^k, so |f(T)|_p = |f(sT)|_p ≤ ‖sT‖_p^k for all s ∈ SL³, and cap_p(T) ≥ |f(T)|_p^{1/k} > 0.

(c) For T, T′ = g₀T over ℚ with T semistable: |χ(g₀)|_p = (cap_p T′ / cap_p T)^n, i.e. v_p(χ(g₀)) = n·log_p(cap_p T / cap_p T′), and |χ(g₀)|_∞ = (cap T′/cap T)^{n/2}. A nonzero rational number is determined up to sign by its p-adic valuations; so the geometric charge χ(g₀) is determined up to sign by local capacities. If T, T′ are p-integral and some integral invariant f has |f(T)|_p = |f(T′)|_p = 1, then cap_p(T) = cap_p(T′) = 1 and v_p(χ) = 0.

(d) Over a finite field every absolute value is trivial, so no analogue of cap or cap_p distinguishes charges. ∎

## Result 7 (decidability over ℚ)

Sarkisyan's theorem (Thm 4.1 of his 1982 paper; quoted as Theorem 4.3 of arXiv 2512.21182, opened) decides, for any explicitly given ℚ-group G with a representation and x, y ∈ ℚ^m, whether some g ∈ G(ℚ) maps x to y, and finds such g. Apply it with G = SL_n³ and with G = GL_n³ acting on ℚ^{n³}. ∎

## Result 8 (rigid core over ℚ)

By Lemma 0 with det Aut(T) = Z_n(ℚ): TI_SL ⟺ ∃ a, b with d₁a^n = 1, d₂b^n = 1, d₃(ab)^{-n} = 1 ⟺ d₁, d₂ ∈ ℚ^{*n} and d₁d₂d₃ = 1. Given g₀, testing whether a rational number is an n-th power is polynomial (reduce to lowest terms; integer n-th roots by Newton iteration; sign condition for even n). ∎
