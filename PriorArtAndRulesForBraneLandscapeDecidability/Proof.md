# Decidability of chiral spectra of intersecting D6-brane models on a fixed orientifold: rules, prior art, and what is decidable

Status: written proof, not independently audited. Every statement carries a label: PROVED (full proof here), PROVED IN [ref], KNOWN (standard physics input, cited), OPEN, KILLED.

## 1. Setting and decision problems

### 1.1 Orientifold lattice data

Type IIA on a compact 6-manifold X with anti-holomorphic involution σ and orientifold projection Ω σ (−1)^{F_L}. D6-branes wrap 3-cycles; O6-planes wrap the fixed locus of σ. Following [GBHLW, §2.1], choose a symplectic basis of the relevant lattice of 3-cycles, α_I even and β_I odd under σ, with α_I∘β_J = δ_IJ, α∘α = β∘β = 0, I = 0, …, r−1. Write

 Π_a = X_a·α + Y_a·β,  Π_a′ := σ_*Π_a = X_a·α − Y_a·β,  Π_O6 = ½ L·α,

with X_a, Y_a ∈ ℤ^r (on a "split" lattice, see 1.3) and L ∈ ℤ^r fixed by the geometry. Intersection numbers:

 I_ab = X_a·Y_b − X_b·Y_a, I_ab′ = −(X_a·Y_b + X_b·Y_a), I_aa′ = −2 X_a·Y_a, I_{a,O6} = −½ L·Y_a.

### 1.2 Consistency conditions and chiral spectrum (KNOWN)

- RR tadpole [AFIRU, BKL, CSU, BKLS]: Σ_a N_a (Π_a + Π_a′) = 4 Π_O6, i.e. **Σ_a N_a X_a = L**.
- Chiral spectrum of ∏_a U(N_a) [BKLS Table "tcs"; GBHLW Table 1; CSU Table 1], positive multiplicity = left-handed (global convention):
 (N_a, N̄_b): I_ab; (N_a, N_b): I_ab′; Sym_a: ½(I_aa′ − I_{a,O6}); Anti_a: ½(I_aa′ + I_{a,O6}).
- Green–Schwarz mechanism [AFIRU, mixed U(1) anomalies; IMR]: U(1)_a couples to the odd RR 2-forms with coefficient N_a Y_a; the combination Σ_a x_a U(1)_a stays massless iff Σ_a x_a N_a Y_a = 0. At most r abelian factors become massive.
- K-theory [Uranga]: for every σ-invariant probe brane p with symplectic gauge group, Σ_a N_a Π_a∘Π_p ∈ 2ℤ.
- Supersymmetry: Y_a·F(U) = 0 and X_a·U > 0 for all a, with U the complex-structure moduli common to all stacks [GBHLW §2.1; BCLS].

**Lemma 1.1 (PROVED; also in [CSU, footnote to eq. aaprime] and [BKLS]).** Given the tadpole, the Sym/Anti multiplicities in the table are forced by cancellation of the cubic SU(N_a) anomaly for every N_a.
Proof. Pairing the tadpole with Π_a gives Σ_b N_b (I_ab + I_ab′) = 4 I_{a,O6} (the b = a term is N_a I_aa′). The SU(N_a)³ anomaly of the spectrum is Σ_{b≠a} N_b(I_ab + I_ab′) + (N_a − 4)#Anti_a + (N_a + 4)#Sym_a = 4I_{a,O6} − N_a I_aa′ + N_a(#A + #S) + 4(#S − #A). Vanishing for all N_a forces #A + #S = I_aa′ and #S − #A = −I_{a,O6}. ∎

### 1.3 The two toroidal geometries (KNOWN; exact conventions)

**(T) T⁶/ΩR, non-supersymmetric** [BGKL, BKL, AFIRU, IMR]. T⁶ = ∏T²_i, tilt b_i ∈ {0, ½}. Factorizable brane: (n_a^i, m_a^i) coprime on each torus; m̃^i := m^i + b_i n^i. [Π_a] = ⊗_i (n_a^i [a_i] + m̃_a^i [b_i]).
- I_ab = ∏_i (n_a^i m_b^i − m_a^i n_b^i); image (n, m̃) ↦ (n, −m̃) (raw labels: (n, −m) untilted, (n, −m−n) tilted); I_ab′ = −∏_i (n_a^i m̃_b^i + m̃_a^i n_b^i) [IMR, sector D_a–ΩR D_b].
- Π_O6 = 8 [a_1][a_2][a_3] (tilt-independent in the m̃-basis) [BCLS, torus example; BKL, section on B- and F-flux].
- Tadpole [BKL, tadpole subsection; IMR, orientifold section]: Σ_a N_a n_a^1 n_a^2 n_a^3 = 16, Σ_a N_a n_a^i m̃_a^j m̃_a^k = 0 ({i,j,k} = {1,2,3}).
- I_{a,O6} = −8 m̃_a^1 m̃_a^2 m̃_a^3, I_aa′ = −8 ∏_i n_a^i m̃_a^i; hence #Anti_a = −4 m̃¹m̃²m̃³(n¹n²n³ + 1), #Sym_a = −4 m̃¹m̃²m̃³(n¹n²n³ − 1) (agrees with the fixed-point count of [IMR, sector D_a–ΩR D_a]).
- K-theory [BKLS, toroidal example], in the present labelling: Σ_a N_a m̃_a^i n_a^j n_a^k ∈ 2ℤ (three conditions).
- Massless U(1): Σ_a x_a N_a m̃¹m̃²m̃³ = 0 and Σ_a x_a N_a m̃^i n^j n^k = 0 [IMR, U(1) anomaly section].
- Non-chiral sector: the NS scalars at an intersection with angles ϑ_i have α′M² = ½(−ϑ₁+ϑ₂+ϑ₃), … , 1 − ½Σϑ_i [AFIRU, mass table of NS states]; tachyon-freedom is a set of strict inequalities in the real moduli. NSNS tadpoles are not cancelled in these models [BKL, introduction; CSU, introduction].
- On H₃(T⁶,ℤ) ≅ Λ³ℤ⁶ ≅ ℤ²⁰ (untilted), σ fixes a_i and negates b_i; monomials with an even (odd) number of b's span H⁺ (H⁻), each of rank 10, both isotropic, and the pairing H⁺ × H⁻ → ℤ is unimodular (a monomial pairs only with its complement, which has the opposite parity of b's). So the untilted T⁶/ΩR lattice is split with r = 10. Factorizable classes lie in ℤ²⊗ℤ²⊗ℤ² ≅ ℤ⁸, where the form is ω⊗ω⊗ω.

**(Z) T⁶/(ℤ₂×ℤ₂) orientifold, without discrete torsion** [CSU; BCLS, ℤ₂×ℤ₂ example; GBHLW; DT §2]. θ = (−,−,+), ω = (+,−,−); (h^{2,1}, h^{1,1}) = (3, 51); bulk 3-cycles form the 8-dimensional untwisted lattice (r = 4) with the same intersection formula as on T⁶ after the normalisation π^o = ½π^B [BCLS, ℤ₂×ℤ₂ example].
- Π_O6 = 4∏[a^i] − Σ_{i≠j≠k} 4^{1−b_j−b_k}[a^i][b^j][b^k].
- Tadpole (stack N_a ↦ U(N_a)): Σ_a N_a n¹n²n³ = 8; Σ_a N_a n^i m̃^j m̃^k = −2^{3−2b_j−2b_k} [BCLS eq. tadorb]. In [CSU] stacks carry U(N_a/2) and all right-hand sides are doubled; [DT] write P = n¹n²n³, Q = −n¹m²m³, R = −m¹n²m³, S = −m¹m²n³ and ΣP = ΣQ = ΣR = ΣS = T = 8.
- K-theory [Marchesano–Shiu, quoted in BCLS; tilted form in GBHLW]: Σ_a N_a m¹m²m³ ∈ 2ℤ, Σ_a N_a n^i n^j m^k ∈ 2ℤ (untilted). (The version printed in [DT, K-theory equation in §2.1] omits the factor N_a.) By [Maiden–Shiu–Stefanski, cited in BKLS] the probe conditions are complete for this orientifold.
- SUSY: m̃¹m̃²m̃³ − Σ_{cyc} m̃^i n^j n^k (u^j u^k)^{−1} = 0 and n¹n²n³ − Σ_{cyc} n^i m̃^j m̃^k u^j u^k > 0, u^i = R₂^i/R₁^i [BCLS, torus example]; equivalently 1/P + j/Q + k/R + l/S = 0, P + Q/j + R/k + S/l > 0 with (j,k,l) ∈ ℝ³_{>0} free [DT §2.1].
- Typographical note: [CSU] define m̃ = m − ½n in §3B and m̃ = m + ½n in their App. A; the image (n, −m−n) requires m̃ = m + ½n.

### 1.4 Decision problems

Fix the geometry (lattice, σ, L, tilts) and a class 𝒞 of allowed branes (all integral classes; or factorizable coprime wrappings; or supersymmetric ones).

- **FULL(𝒞).** Input: K, ranks N_1, …, N_K ≥ 1, and integers (I_ab)_{a<b}, (I_ab′)_{a≠b}, (#Sym_a, #Anti_a)_a. Question: are there Π_1, …, Π_K ∈ 𝒞 realising exactly these net chiral multiplicities and satisfying the RR tadpole (optionally K-theory)?
- **VIS(𝒞).** As FULL for the visible stacks only; any number of further (hidden) stacks may be added; variant VIS⁰ requires no chiral matter between visible and hidden stacks.
- **LOW(𝒞).** Input: net chiral multiplicities of representations of the low-energy group ∏SU(N_a) × (prescribed massless abelian combinations, e.g. hypercharge). Representations of the brane-level group that restrict to the same low-energy representation are merged, so the data are signed sums of intersection numbers (e.g. I_ab + I_ab′ when N_b = 1 and U(1)_b is massive).
- **SUSY versions**: 𝒞 = supersymmetric branes for some common value of the moduli.

## 2. Results

### 2.1 Complete chiral data are a complete bilinear pattern

**Lemma 2.1 (PROVED).** On an orientifold, the data of FULL determine the integer matrix M_ab := X_a·Y_b for all a, b, and conversely.
Proof. For a ≠ b: X_a·Y_b = ½(I_ab − I_ab′), X_b·Y_a = −½(I_ab + I_ab′). For a = b: Lemma 1.1 gives I_aa′ = #S_a + #A_a = −2M_aa. (I_{a,O6} = −½ L·Y_a = −½ Σ_b N_b M_ba is then forced.) Conversely the table expresses all multiplicities through M. ∎

So the orientifold image turns the chirality data into the complete K × K matrix of a fixed non-degenerate pairing ℤ^r × ℤ^r → ℤ between even and odd parts. This is the structural reason behind Theorems 2.2–2.4.

### 2.2 General integral classes: FULL is decidable

Call the lattice *split* if it is H⁺ ⊕ H⁻ with H^± ≅ ℤ^r isotropic and unimodularly paired (untilted T⁶/ΩR, r = 10; bulk lattice of untilted T⁶/(ℤ₂×ℤ₂), r = 4; by §1.3).

**Theorem 2.2 (PROVED).** On a split orientifold lattice, with 𝒞 = all integral classes (anti-branes included; K-theory not imposed), FULL is decidable (by a finite lattice computation; in polynomial time when rank Λ_M < r, see below).

Proof. Let x_I := (X_a^I)_{a=1..K} and y_I := (Y_a^I)_a ∈ ℤ^K (I = 0..r−1). By Lemma 2.1 the problem is: do there exist x_I, y_I ∈ ℤ^K with
 (i) M = Σ_I x_I y_Iᵀ, (ii) x_I·N = L_I for all I?
For fixed x's, (i) is solvable in the y's iff every column of M lies in W := span_ℤ(x_0, …, x_{r−1}) (column b of M equals Σ_I (y_I)_b x_I). Let φ(w) := w·N and let Λ_M ⊆ ℤ^K be the column lattice of M. Hence the problem is equivalent to:
 (∗) there are a lattice W ⊆ ℤ^K with Λ_M ⊆ W and rank W ≤ r, and a surjection π: ℤ^r ↠ W with φ∘π = L (π(e_I) = x_I).
Claim: for a lattice W of rank d ≤ r, such π exists iff content(φ|_W) = gcd(L), where content(ψ) := gcd of the values of ψ (= 0 iff ψ = 0). Indeed, write φ|_W = c·ψ with ψ ∈ W* primitive (c = content). Since π is surjective, π*: W* → (ℤ^r)* is injective with saturated image, so π*ψ is primitive and L = π*φ = c·π*ψ has gcd c. Conversely, if c = gcd(L) > 0, choose a basis of W whose first dual vector is ψ, extend the primitive vector L/c ∈ ℤ^r to a matrix in GL_r(ℤ) having L/c as first row, and let π be given by its first d rows; then π is surjective and φ∘π = c·(first row) = L. If c = 0 = L take π with image W arbitrary.
Now let s = rank Λ_M and c_M = content(φ|_{Λ_M}). If s > r, (∗) fails. If s < r: every W ⊇ Λ_M has content dividing c_M and divisible by gcd(N) = content(φ); every d > 0 with gcd(N) | d | c_M is the content of Λ_M + ℤw for any w with φ(w) = d (rank ≤ s + 1 ≤ r). So for s < r, FULL is solvable iff [L = 0 and c_M = 0] or [L ≠ 0 and gcd(N) | gcd(L) | c_M]. If s = r: W lies between Λ_M and its saturation (Λ_M ⊗ ℚ) ∩ ℤ^K, a finite set of lattices; check the content condition on each. All steps are Hermite/Smith normal form computations; the case s = r enumerates the finitely many over-lattices of index dividing [S : Λ_M]. ∎

**Corollary 2.3 (PROVED).** Without orientifold (type IIA on T⁶ as in [AFIRU], tadpole Σ_a N_a Π_a = 0, data = all I_ab), realisability by integral classes holds iff Σ_a N_a I_ab = 0 for every b and rank(I_ab) ≤ 20.
Proof. Necessity: pair the tadpole with Π_b; the Gram matrix of K vectors in a rank-20 lattice has rank ≤ 20. Sufficiency: the map ℤ^K → ℤ^K/ℤN₀ (N₀ = N/gcd(N)) is onto a free module on which the alternating form A = (I_ab) descends (since A·N = 0); put it in symplectic normal form (radical of rank K−1−2t and blocks d_i·[[0,1],[−1,0]], t ≤ 10), send the radical to 0 and e_i ↦ d_i a_i, f_i ↦ b_i in a symplectic basis of H₃(T⁶,ℤ). The images Π_a satisfy Σ N_a Π_a = 0. ∎

**Theorem 2.4 (PROVED).** Same hypotheses as Theorem 2.2. (a) VIS (hidden stacks arbitrary, visible–hidden chiral matter allowed and not prescribed) is decidable: it holds iff rank(M_VV) ≤ r. (b) VIS⁰ (no visible–hidden chiral matter) is decidable.
Proof. (a) The aggregated visible–hidden matter is not data; the tadpole remainder Δ := L − Σ_{a∈V} N_a X_a is cancelled by one hidden stack with N = 1, X = Δ, Y = 0. So only M_VV = X_Vᵀ Y_V with inner dimension ≤ r is required; by Smith normal form M = U D V this exists iff rank M_VV ≤ r. (b) I_ah = I_ah′ = 0 for all a ∈ V, h ∈ H is X_a·Y_h = X_h·Y_a = 0. Summing over hidden stacks, Δ·Y_a = 0, i.e. L·Y_a = Σ_{b∈V} N_b M_ba; conversely, under this condition the single hidden stack (Δ, 0) works. Adjoin the known vector X_0 := L with prescribed pairings X_0·Y_a = Σ_b N_b M_ba: the problem becomes "find x_I ∈ ℤ^{|V|} such that the vectors (x_I, L_I) ∈ ℤ^{|V|+1} span a lattice containing the columns of [M_VV; (Σ_b N_b M_ba)_a]", with no further constraint — the same lattice question as in the proof of Theorem 2.2 with φ replaced by the last-coordinate functional; decidable by the same argument. ∎

**Consequence.** With unrestricted integral classes, no version whose data are *complete* brane-level (UV) chiral multiplicities is undecidable on these split lattices. A Σ⁰₁-hardness proof must use data that genuinely forget pairings. Candidates:
- partial spectra, which are Σ⁰₁-complete for b₃ ≥ 6 (§3, item 0);
- low-energy merging (§2.6);
- a restricted brane class such as factorizable branes, where the rank-one condition is nonlinear (§3).
The congruence refinements (tilts, K-theory) are settled in the maximal-rank case by the companion result quoted in §3.

### 2.3 Supersymmetry on T⁶/ΩR is trivial

**Theorem 2.5 (PROVED).** On T⁶/ΩR (any tilts, flat metric), every tadpole-cancelling configuration of supersymmetric D6-branes (calibrated by Re Ω, multiplicities N_a > 0, factorizable or not) has every brane parallel to the O6-plane. All chiral multiplicities vanish.
Proof. In orthonormal coordinates Ω = dz₁∧dz₂∧dz₃. Both Re Ω and ξ := dx₁∧dx₂∧dx₃ are closed σ-invariant forms of comass 1 restricting to the volume form on the O6-planes (the x-planes). Supersymmetry means vol(Π_a) = ∫_{Π_a} Re Ω. Pairing the tadpole with Re Ω and with ξ (σ_* preserves both integrals) gives
 Σ_a N_a vol(Π_a) = 2 vol(O6) = Σ_a N_a ∫_{Π_a} ξ ≤ Σ_a N_a vol(Π_a).
Equality forces each Π_a to be calibrated by ξ, i.e. tangent to the x-planes; all such classes are multiples of [a_1][a_2][a_3], whose mutual, image and O6 intersections vanish. ∎
(Physical form of this statement: [BCLS, torus example], "the tension of the branes in the perpendicular y-directions cannot be compensated".) Hence the supersymmetric side of any decidability dichotomy must be posed on T⁶/(ℤ₂×ℤ₂) (or another orientifold with O6-planes in several directions), not on T⁶/ΩR.

### 2.4 Douglas–Taylor finiteness is effective

**Theorem 2.6 (PROVED IN [DT, §2.4], effectivity PROVED here).** On untilted T⁶/(ℤ₂×ℤ₂) with total tadpole T, the set of supersymmetric, tadpole-cancelling configurations of bulk factorizable branes (for some common moduli) is finite, and all wrapping numbers are bounded by an explicit polynomial in T. Hence SUSY versions of FULL, VIS, LOW on (Z) are decidable.
Proof of effectivity. DT's steps: (a) branes of types B and C (at most two nonzero tadpoles, all nonnegative) have all windings ≤ T and number ≤ 4T. (b) Using the symmetry group of the problem to order the moduli 1 ≤ j ≤ k ≤ l and the inequality 1/x + 1/y + 1/z > 3/(x+y+z), the positive contributions satisfy Σ₊P ≤ 6T and Σ₊Q ≤ 6T [DT §2.4] (explicit). (c) For the two remaining tadpoles DT write R = −a_iν_i, S = b_iν_i for branes with negative R and R = a′_iμ_i, S = −b′_iμ_i for branes with negative S, where a, b, a′, b′ are integers bounded by B = poly(T) after (b), and supersymmetry gives max_i b′_i/a′_i < λ < min_i b_i/a_i for λ = l/k. DT conclude by contradiction from an infinite family; explicitly: the open interval has rational endpoints with numerators and denominators ≤ B, so it contains λ = p/q with p, q ≤ 2B (the mediant of its endpoints). Then b_i − λa_i = (qb_i − pa_i)/q ≥ 1/(2B) and λa′_i − b′_i ≥ 1/(2B), and DT's identity Σ_i(b_i − λa_i)ν_i + Σ_i(λa′_i − b′_i)μ_i = T(λ + 1) [DT §2.4] gives ν_i, μ_i ≤ 2B(2B + 1)T. Finally, existence of common moduli for a finite candidate set is feasibility of finitely many linear equations and strict linear inequalities in (j, k, l) ∈ ℝ³_{>0}, decidable by rational linear programming; K-theory is a parity check. ∎
Supporting computation in the literature: [Loges–Shiu 2206.03506] use moduli-independent "bootstrapped" bounds and obtain an exact count of all such vacua (including tilted tori), e.g. the extreme two-stack family at T = 8 ends at (x, y) = (88, 80), T₋⁰ = 792 [their App. A]. Only DT's asymptotic counting estimates are stated by DT as not definitively proven, not finiteness.

### 2.5 Congruences that any construction must respect (PROVED, elementary)

On untilted T⁶/ΩR: (n_a m_b − m_a n_b) ≡ (n_a m_b + m_a n_b) mod 2 on each torus, so I_ab ≡ I_ab′ (mod 2); I_aa′, I_{a,O6} ∈ 8ℤ and #Sym_a, #Anti_a ∈ 4ℤ. These are the arithmetic roots of the even-generation obstruction of [BGKL], lifted by tilting [BKL §3.2]. Any reduction to the untilted torus must produce input spectra satisfying them.

### 2.6 Where undecidability can live: low-energy merging (structural remark)

(N_a, N_b) and (N_a, N̄_b) differ under SU(N_b) for N_b ≥ 3. For N_b = 1, and for N_b = 2 (pseudoreal), they merge at low energy when U(1)_b is massive and does not enter the observed abelian charges; then only I_ab + I_ab′ = −2X_b·Y_a is seen, and X_a·Y_b is lost. With hypercharge Q_Y = Σ q_a Q_a observed, the low-energy data are sums of entries of M over brane-level representations with equal (SU(N) content, Q_Y): the pattern of M becomes partial and two-term signed sums appear, exactly the shape of a two-term bilinear system with ±1 coefficients. This is the physically natural carrier of a Σ⁰₁-hardness proof for general classes. [Status of the hardness itself: see §3.]

## 3. Synthesis with the companion results

This section collects the physicist-facing statements of the companion packages together with §2:
- (G) *ChiralSpectrumUndecidabilityOnEveryCompactification*;
- (S) *SupersymmetricBraneSpectraAreDecidable*;
- (R) *RigidityOfIntersectingBraneSpectraOnTheTorus*.

0. **Partial spectra are undecidable; full spectra are not** (G). On every compact orientifold whose 3-cycle lattice has b₃ ≥ 6 (for a Calabi–Yau threefold, h^{2,1} ≥ 2), allow D6-branes on arbitrary integral 3-cycles with exact RR tadpole and K-theory. Prescribe the multiplicities I_ab and I_ab′ for a listed set of pairs of stacks and leave the other pairs open, with one further unlisted filler stack. Realisability of such a partial spectrum is Σ⁰₁-complete (G, Theorem D, PROVED). This covers untilted T⁶/ΩR (b₃ = 20) and the bulk lattice of T⁶/(ℤ₂×ℤ₂) (b₃ = 8).
   - With every pair listed, the problem is decidable. On every orientifold lattice this holds when the spectrum has maximal rank b₃/2, including glued lattices, K-theory, O6 data and rational positivity (G, Theorem A). It holds in all cases for b₃ ≤ 4 (G, Theorems B and C), and on split lattices without K-theory or positivity in all ranks (Theorem 2.2 here).
   - Making every stack a genuine brane (calibration positivity) in the hardness proof is CONDITIONAL on an orbit-density statement for irrational moduli (G, Remark 5.7).
   - Partial spectra at b₃ = 4 are OPEN; the lattice threshold is: decidable at b₃ = 2, open at 4, Σ⁰₁-complete from 6.

### 3.1 Physicist-facing statements

1. **Supersymmetric models are a finite, computable list** (S; finiteness proved in [DT]). On untilted T⁶/(ℤ₂×ℤ₂) with O6 charge T, every supersymmetric tadpole-cancelling configuration of bulk factorizable branes has all wrapping numbers, ranks and charges bounded by 326592·T_max⁷ (S, effective form of [DT]). The common moduli exist iff a linear program is feasible (S). So "does a given chiral spectrum arise from SUSY branes?" is decidable. For the physical T = 8 it is a finite table. With T given in unary as part of the input it is in NP; NP-hardness is OPEN.
2. **There is no supersymmetric chiral model on T⁶/ΩR** (Theorem 2.5; also S for factorizable branes). Every SUSY configuration has all branes on top of the O6 direction.
3. **For arbitrary 3-cycles, every brane-level chiral spectrum question is decidable** (Theorems 2.2, 2.4). This covers the full spectrum, and also a visible sector with a free hidden sector, with or without visible–hidden matter. The reason is that the orientifold image makes the chiral data a complete matrix of pairings between the even and odd parts of the lattice, X_a·Y_b.
4. **For factorizable branes the full spectrum is rigid** (R). The data are a complete Gram matrix of the intersection form on the branes, their images and the O6-plane. Every solution then splits into a bounded "hub" plus private parts in one totally isotropic subspace. On T⁶/ΩR the problem decouples into three single-torus systems linked only by the four tadpole sums and the K-theory parities. If every stack lies in a triangle of pairs with I_ab·I_ab′ ≠ 0, all wrapping numbers are bounded by max(|I_ab| + |I_ab′|), so the instance is decidable. Infinite solution families need vanishing multiplicities. Decidability in general is OPEN; rigidity does not exclude universality, since a bounded hub of cubic equations can still be universal.
5. **Bounded wrapping numbers: NP-complete** (S). On untilted T⁶/ΩR, with factorizable branes of wrapping numbers in {−1, 0, 1}, anti-branes allowed and ranks in binary, realisability is NP-complete. The hard instances have zero chiral spectrum, and the hardness sits in the tadpole (subset sum), not in the intersection numbers. Strong NP-hardness is OPEN.
6. **Low-energy (hypercharge) spectra** (R). At most four abelian factors acquire a Green–Schwarz mass on these orientifolds. Merging of two brane-level sectors therefore requires equal charges under all massless U(1)s, which is non-generic. If the observed group is ∏SU(N_a) × U(1)_Y with Y given, all data depend on the U(1) stacks only through sums over equal-hypercharge classes. Every bulk class is a sum of exactly m primitive factorizable classes for every m ≥ 16. So in this model factorizable branes are as flexible as arbitrary bulk classes (transfer theorem, R). This is the remaining route to an undecidability theorem with *complete* low-energy data on a fixed torus orientifold. Status: OPEN.
7. **Tachyon-free non-SUSY models** (S). Realisability is in Σ⁰₁: real-algebraic conditions in three moduli. In a box it is in NP and NP-hard. Unbounded hardness is OPEN.
8. **Few stacks** (S). SUSY is decidable for every number k of stacks. Non-SUSY factorizable with k = 1 is decidable, and a box with fixed k is in P. General classes are decidable for every k (Theorem 2.2). The least k with undecidability exists only where information is lost, and it is OPEN.

### 3.2 Dichotomy table (fixed geometry: untilted T⁶/ΩR or T⁶/(ℤ₂×ℤ₂), bulk branes)

| Brane class | Data | No SUSY | SUSY |
|---|---|---|---|
| arbitrary integral classes | full brane-level spectrum | decidable (Thm 2.2) | T⁶/ΩR: only zero spectrum (Thm 2.5); T⁶/(ℤ₂×ℤ₂): decidable |
| arbitrary integral classes | visible sector, hidden free | decidable (Thm 2.4) | decidable |
| arbitrary integral classes (+ tadpole, K-theory) | partial spectrum (some pairs open), b₃ ≥ 6 | **Σ⁰₁-complete** (G, Thm D) | (Z), factorizable SUSY branes: decidable (finite, S) |
| arbitrary integral classes | full spectrum of maximal rank, any orientifold lattice | decidable (G, Thm A) | — |
| arbitrary classes + tilts / K-theory | full spectrum | OPEN (expected decidable) | decidable |
| factorizable | full spectrum | OPEN; decidable under the triangle condition (R) | decidable, bound 326592·T⁷ (S) |
| factorizable, windings in a box, binary ranks | full spectrum | NP-complete (S) | finite (S) |
| factorizable or arbitrary bulk (equivalent, R) | low-energy ∏SU(N) × U(1)_Y spectrum | OPEN: only remaining route to Σ⁰₁-hardness | decidable |
| tachyon-free non-SUSY | full spectrum | in Σ⁰₁; NP-complete in a box (S) | n/a |

**Verdict on the target theorem.** The intended headline was "Σ⁰₁-complete without supersymmetry, decidable with it, on one fixed compactification".
- **What holds.** It holds in the *partial-spectrum* form. On T⁶/(ℤ₂×ℤ₂), partial spectra are Σ⁰₁-complete for non-supersymmetric branes on arbitrary bulk classes (G). For supersymmetric bulk factorizable branes they are decidable, because the configurations form a finite, explicitly bounded set (S, [DT]).
- **Caveats.** The two sides use different brane classes: arbitrary classes against factorizable SLags. Making the hardness side consist of genuine branes is conditional (G, Remark 5.7). The undecidability lives entirely in the unlisted pairs, and the construction is elementary (lattice gadgets plus DPRM).
- **What does not hold.** For complete brane-level chiral data the headline is false with arbitrary cycles (Theorems 2.2, 2.4; G, Theorems A–C). It is open for factorizable branes, where the data are rigid (R).
- **T⁶/ΩR.** The supersymmetric half is degenerate there (Theorem 2.5).

## 4. Prior art and novelty

No published work found proves undecidability, Σ⁰₁-hardness or Turing-universality of any brane-spectrum or tadpole-realisability problem, on a fixed compactification or across geometries. Closest results, as stated by their authors:

- Halverson, Long, Sung, *On algorithmic universality in F-theory compactifications*, arXiv:1706.02299. "Algorithmic universality" there means deriving universal (high-probability) features of an ensemble from its construction algorithm ("it may be possible to derive universality from a precise construction algorithm, rather than from the constructed ensemble"); results: 4/3 × 2.96 × 10⁷⁵⁵ toric F-theory bases, non-Higgsable clusters with probability above 1 − 1.01 × 10⁻⁷⁵⁵. No computability content.
- Cvetič, García-Etxebarria, Halverson, arXiv:1009.5386: instanton zero-mode conditions across type IIB/F-theory compactifications are Diophantine; they state a *Non-computability Conjecture* (some physical property defines a non-recursive set of Diophantine equations as the geometry varies). Conjecture, varying geometry.
- Halverson, Plesser, Ruehle, Tian, arXiv:1911.07835: several classes of Diophantine equations arising in string theory (quadratic, certain cubic) are decidable; "propagation of decidability" across topological transitions. Positive results.
- Halverson, Ruehle, arXiv:1809.08279: finding vacua and near-vacua is NP-hard/co-NP-hard; cites the conjecture above for undecidability.
- Denef, Douglas, arXiv:hep-th/0602072: the Bousso–Polchinski small-cosmological-constant problem is NP-complete; undecidability mentioned only through manifold recognition.
- Douglas, Taylor, arXiv:hep-th/0606109: finiteness of supersymmetric intersecting brane models on T⁶/(ℤ₂×ℤ₂); enumeration with fixed gauge group is polynomial in T.
- Rej, arXiv:0909.1869 (essay) and arXiv:1212.3912: decomposing the gauge-group rank is NP-complete (subset sum).
- Loges, Shiu, arXiv:2112.08391, arXiv:2206.03506; Halverson, Nelson, Ruehle, arXiv:1903.11616: search and exact counting on T⁶/(ℤ₂×ℤ₂); Hilbert's tenth problem mentioned only as motivation.
- Undecidability elsewhere in physics: Cubitt, Pérez-García, Wolf (spectral gap, arXiv:1502.04573); holographic transfer, arXiv:2601.22761; expository, Tachikawa arXiv:2203.16689. Not brane spectra.

Verdict. The decidability results of §2 (Theorems 2.2–2.5) appear to be new as stated; they are elementary. They show that the naive form of the target ("undecidable for general cycles with the full spectrum prescribed, by DPRM") is false on split orientifold lattices, because the orientifold image turns chirality data into a complete bilinear pattern. The physical premise that supersymmetric configurations are finite and non-supersymmetric ones are not is known [DT; Kumar–Wells hep-th/0604203; Loges–Shiu].

## 5. Scope

- Only the chiral spectrum is treated (net multiplicities); non-chiral matter, Yukawa couplings and masses are ignored.
- No moduli stabilisation; in non-supersymmetric models the NSNS tadpoles are uncancelled and the background is not a solution beyond the RR sector; open-string tachyons at intersections depend on moduli (angle inequalities) and are not imposed unless stated.
- "Fixed compactification" means fixed (X, σ, L, tilts, lattice of allowed classes). The brane class 𝒞 is part of the problem; results differ sharply between all integral classes (§2.2), factorizable branes, and supersymmetric branes.
- K-theory: imposed only where stated; for T⁶/ΩR the factorizable-probe conditions are used and their completeness is not established in the sources read.
- Toroidal orbifolds: only bulk (untwisted) cycles; fractional branes and exceptional cycles are not considered.
- Elementary results: Lemma 1.1 (known), Lemma 2.1, Theorems 2.2–2.5 are short lattice or calibration arguments.

## References

[AFIRU] Aldazabal, Franco, Ibáñez, Rabadán, Uranga, hep-th/0011073; hep-ph/0011132.
[BGKL] Blumenhagen, Görlich, Körs, Lüst, hep-th/0007024.
[BKL] Blumenhagen, Körs, Lüst, hep-th/0012156.
[IMR] Ibáñez, Marchesano, Rabadán, hep-th/0105155.
[CSU] Cvetič, Shiu, Uranga, hep-th/0107143, hep-th/0107166.
[Uranga] Uranga, hep-th/0011048.
[Marchesano–Shiu] hep-th/0409132. [Maiden–Shiu–Stefanski] hep-th/0602038.
[BCLS] Blumenhagen, Cvetič, Langacker, Shiu, hep-th/0502005.
[BKLS] Blumenhagen, Körs, Lüst, Stieberger, hep-th/0610327.
[BGHLW] Blumenhagen, Gmeiner, Honecker, Lüst, Weigand, hep-th/0411173. [GBHLW] Gmeiner, Blumenhagen, Honecker, Lüst, Weigand, hep-th/0510170.
[DT] Douglas, Taylor, hep-th/0606109. [Kumar–Wells] hep-th/0604203.
[Loges–Shiu] 2112.08391, 2206.03506. [HNR] Halverson, Nelson, Ruehle, 1903.11616.
[DD] Denef, Douglas, hep-th/0602072. [BP] Bousso, Polchinski, hep-th/0004134.
[HLS] Halverson, Long, Sung, 1706.02299. [HR] Halverson, Ruehle, 1809.08279. [HPRT] Halverson, Plesser, Ruehle, Tian, 1911.07835. [CGH] Cvetič, García-Etxebarria, Halverson, 1009.5386.
[Rej] 0909.1869, 1212.3912.
