# Map degrees to CP² from random definite 4-manifolds: proofs

## 0. Set-up

For a closed oriented 4-manifold M with intersection form Q_M on H²(M)/torsion:
- homotopy classes of maps M → CP² correspond to H²(M);
- the class x has degree Q_M(x) = ⟨x², [M]⟩.

So D(M, CP²) = Q_M(H²(M)), and the number of homotopy classes of degree d is r_M(d) = #{x : Q_M(x) = d}, counting torsion classes with multiplicity |Tors H²|. This is classical; a companion package on maps to CP² proves it. All statements below are about the form, so take M simply connected.

**The random model.** Fix the rank m. Let gen be one of the two genera of positive definite unimodular lattices of rank m:
- the odd genus I_m, for every m;
- the even genus II_m, for m ≡ 0 mod 8.

The Siegel mass measure μ on the isometry classes in gen is μ(L) = |O(L)|^{−1} / mass(gen), with mass(gen) = Σ_{L ∈ gen} |O(L)|^{−1}.

By Freedman, each L is the form of a closed simply connected topological 4-manifold M(L, ks), unique up to homeomorphism given the Kirby–Siebenmann invariant ks ∈ Z/2:
- for odd L, both values of ks occur;
- for even L, ks ≡ σ/8 (mod 2).

A **random definite topological 4-manifold** is M(L, ks) with L ~ μ and, for odd L, ks uniform and independent. Negative definite forms are the same up to the sign of the degree.

**Encoding.** For complexity statements, L is given by the Gram matrix of a canonical basis of its class (for instance the lexicographically least Minkowski-reduced Gram matrix), and d is given in binary.

**Siegel's theorem** (definite case; Siegel 1935, see e.g. Kitaoka, *Arithmetic of quadratic forms*, Ch. 6). Let T be a positive definite n×n integral symmetric matrix with n + 2 ≤ m. Then

E_μ[ r(L, T) ] = α_∞(T) · ∏_p α_p(T),  α_∞(T) = π^{n(2m−n+1)/4} / ∏_{i=0}^{n−1} Γ((m−i)/2) · det(T)^{(m−n−1)/2},

where r(L, T) = #{A ∈ L^n : AᵀA = T} and α_p are the local densities of representing T by L ⊗ Z_p.

## 1. Exact first moment in the even genus (known)

For L ∈ II_m the theta series Σ_n r_L(2n) qⁿ is a modular form of weight m/2 for SL₂(Z). By Siegel–Weil, its μ-average is the Eisenstein series E_{m/2}. Hence:

**Proposition 1.** For a random closed topological even definite 4-manifold of rank m, the expected number of homotopy classes of maps M → CP² of degree 2n is

E[ r_M(2n) ] = −(m / B_{m/2}) · σ_{m/2−1}(n),

where B_k is the Bernoulli number. (Example: m = 8, the E₈ manifold, gives 240 σ₃(n).)

## 2. The cutoff at m/(2πe)

**Theorem 2.** Let ε > 0 and let M be a random definite topological 4-manifold of rank m, from either genus. In the even genus, d is restricted to even values.
- (a) P( D(M, CP²) ∩ [1, (1 − ε) m/(2πe)] ≠ ∅ ) → 0 as m → ∞. In words: no positive degree below (1 − ε) m/(2πe) occurs.
- (b) sup_{d ≥ (1+ε) m/(2πe)} P( d ∉ D(M, CP²) ) → 0 as m → ∞.

More precisely, P(d ∉ D) ≤ 2/E[r_M(d)] + C(2^{−m/2} + √m/d).

**Known part.** For the even genus with even d, and for the odd genus with m even and d odd, Sardari (*The Siegel variance formula for quadratic forms*, arXiv 1904.08041, Thm. 1.1) proves this with a window of width O(log m) around m/(2πe) and tails exponentially small in the distance to the window. We include the elementary proof of (a) and (b) for all parities, at the ε-scale.

*Proof of (a): first moment.* For L in gen, ∏_p α_p(d) is bounded by an absolute constant once m ≥ 7, uniformly in d (see the local estimate below). So

E[r(d)] ≤ C π^{m/2} d^{m/2 − 1} / Γ(m/2),

and

log E[r(d)] = (m/2) log(2πe·d/m) + O(log m).

Summing over 1 ≤ d ≤ K = (1 − ε)m/(2πe) gives Σ_d E[r(d)] ≤ C K (1 − ε)^{m/2} m^{O(1)} → 0. Apply Markov's inequality to Σ_{d≤K} r(d).

*Proof of (b): second moment.* Write X = r_L(d). Then E[X²] = Σ_t E[ #{(x, y) : x·x = y·y = d, x·y = t} ].
- For |t| = d, Cauchy–Schwarz in a definite lattice forces y = ±x. These terms contribute 2E[X].
- For |t| < d, T_t = [[d, t], [t, d]] is positive definite, and Siegel's theorem with n = 2 applies (m ≥ 4).

*Archimedean part.* α_∞(T_t) = π^{m − 1/2} / (Γ(m/2) Γ((m−1)/2)) · (d² − t²)^{(m−3)/2}. The summand is unimodal in t, so

Σ_{|t|<d} (d² − t²)^{(m−3)/2} ≤ ∫_{−d}^{d} (d² − t²)^{(m−3)/2} dt + d^{m−3} = d^{m−2} √π Γ((m−1)/2)/Γ(m/2) · (1 + O(√m/d)).

Hence Σ_{|t|<d} α_∞(T_t) ≤ α_∞(d)² (1 + O(√m/d)), with α_∞(d) = π^{m/2} d^{m/2−1}/Γ(m/2).

*Local part.* Expand α_p as a sum over denominators p^j of normalised Gauss sums attached to symmetric S mod p^j. For a binary target, write a primitive S of rank 1 mod p as diag(u, p^a w) with 1 ≤ a ≤ j. There are O(p^{3j−a}) such S for a given a. The normalised Gauss sum of S ⊗ I_m has modulus at most p^{−mj/2} · p^{−m(j−a)/2}. Summing over a, the dominant case a = j gives O(j p^{2j − mj/2}) in total. Rank-2 S contribute at most p^{−mj} each, and there are at most p^{3j} of them. These bounds do not depend on T. So α_p(T) = 1 + O(p^{2 − m/2}) uniformly in T, and similarly α_p(d) = 1 + O(p^{1 − m/2}); the same shape holds at p = 2. Therefore ∏_p α_p(T_t) = 1 + O(2^{−m/2}) and ∏_p α_p(d) = 1 + O(2^{−m/2}), uniformly once m ≥ 9.

Combining:

E[X²] ≤ 2E[X] + E[X]² (1 + O(2^{−m/2}) + O(√m/d)),

so Var(X)/E[X]² ≤ 2/E[X] + O(2^{−m/2} + √m/d). For d ≥ (1+ε) m/(2πe), log E[X] ≥ (m/2) log(1 + ε) − O(log m) → ∞, and all three terms tend to 0 uniformly in such d. Chebyshev's inequality gives P(X = 0) ≤ Var(X)/E[X]². ∎

## 3. Smooth versus topological, on average

**Theorem 3.**
- (a) P(M is smoothable) = 1/(2 · 2^m m! · mass(I_m)) in the odd genus, and 0 in the even genus (m ≥ 8). Since log mass(I_m) ~ (m²/4) log m (mass formula; Conway–Sloane, *Sphere packings*, Ch. 16), P(smoothable) ≤ exp(−(¼ − o(1)) m² log m).
- (b) If M is smooth then D(M, CP²) = Z_{≥0} for m ≥ 4. A random topological M has D(M, CP²) ∩ [1, (1−ε)m/(2πe)] = ∅ with probability → 1. So on the whole range 1 ≤ d ≤ (1−ε)m/(2πe), the smooth answer ("yes") and the generic topological answer ("no") disagree.

*Proof.* (a) Donaldson's theorem (J. Differential Geom. 26 (1987)): a smooth closed oriented definite 4-manifold has diagonal form ±I_m. In the odd genus, μ(I_m) = (2^m m!)^{−1}/mass(I_m), and only ks = 0 can be smooth; #m CP² realises (I_m, 0). The even genus contains no diagonal lattice. (b) Lagrange's four-square theorem, and Theorem 2(a). ∎

So, by Siegel mass, a random definite topological 4-manifold is non-smoothable with probability 1 − exp(−Ω(m² log m)). Its degree set misses an initial segment of length ≈ m/(2πe), which no smooth definite manifold misses. By contrast, closed indefinite forms are determined by rank, signature and type (Serre). The degree set is then Z, Z ∖ (4Z + 2) (for ⟨1⟩ ⊕ ⟨−1⟩) or 2Z, whatever the distribution. Average and worst case coincide there, and both are in P.

## 4. Degree sets between random and fixed definite manifolds

**Theorem 4.** Let N be a closed oriented simply connected 4-manifold with positive definite form Q_N of rank n. Let M be random of rank m → ∞, with n fixed. Then P( D(M, N) ∩ [1, (1−ε) m/(2πe)] ≠ ∅ ) → 0.

*Proof.* If f : M → N has degree d ≠ 0 then A = f* : H²(N) → H²(M) satisfies Aᵀ Q_M A = d Q_N, since f*α ∪ f*β evaluates to d times α ∪ β. So d ∈ D(M, N) implies r(L_M, d Q_N) > 0. Siegel's theorem with T = dQ_N, det T = dⁿ, gives

log E[r(L, dQ_N)] = (nm/2) log(2πe·d/m) + O_n(log m).

The local densities are bounded uniformly for m ≥ 2n + 5, by the Gauss-sum estimate of Section 2. Sum over d ≤ (1−ε)m/(2πe) and apply Markov. ∎

**Conjecture 4′.** Conversely, P(d ∈ D(M, N)) → 1 uniformly for d ≥ (1+ε) m/(2πe). Duan–Wang's realisation criterion for simply connected targets reduces this to concentration of r(L, dQ_N). The second-moment argument of Section 2 needs the Siegel averages for 2n×2n Gram matrices, including degenerate configurations whose column spans overlap. The archimedean main term matches, but we have not controlled the overlapping terms.

## 5. Average-case complexity

The decision problem is CP²-DEG: given (L, d) in the encoding of Section 0, is d ∈ D(M(L), CP²)? In the worst case it is in NP for topological definite forms, and NP-hardness is open (companion package).

**Theorem 5.** Let τ_m = m/(2πe). The algorithm "answer yes iff d = 0 or d ≥ τ_m" runs in linear time and ignores L. Under L ~ μ, for each fixed d:
- it errs with probability δ_m(d) → 0 whenever |d − τ_m| ≥ ε τ_m;
- by Sardari's theorem, for the parities he covers, it errs with probability exponentially small in t whenever |d − τ_m| ≥ C log m + t.

Consequently, for any distribution of (m, d) that gives vanishing mass to the window |d − τ_m| < ε τ_m, CP²-DEG is **coarsely decidable** in linear time: the error tends to 0. For the covered parities this extends to any distribution giving vanishing mass to a window of width O(log m).

The proof is Theorem 2.

**What is not proved.**
- *Errorless heuristics.* An errorless "yes" must exhibit x with Q_L(x) = d, a vector of exact norm d in a random unimodular lattice. An errorless "no" below τ_m must certify that the lattice has no short vectors. Neither is known to be possible in polynomial time on a set of μ-measure → 1. We claim no hardness. Both tasks are lattice problems near the Minkowski–Hlawka radius, and analogy is not evidence.
- *Inside the window,* the answer is a genuinely random event; its limiting law (presumably Poisson, as for Rogers' random lattices) is not proved here.
- *Sampling.* We do not know a polynomial-time sampler for μ. So "DistNP" membership of (CP²-DEG, μ) is not established.

## 6. Adversarial self-check

- *Siegel's theorem* is used only for n = 1, 2 and n fixed, with m ≥ n + 2, where the definite form is valid with constant 1. Degenerate pairs (y = ±x) are counted separately.
- *Local uniformity* is the delicate point. The Gauss-sum bound counts primitive symmetric S mod p^j by rank mod p, and bounds each normalised sum independently of T. The resulting O(p^{2−m/2}) is summable over p and tends to 0 as m → ∞. At p = 2 the Gauss sums carry an extra bounded factor; the conclusion is unchanged.
- *Parity.* In II_m only even d occur. In I_m all d ≥ 0 are locally represented for m ≥ 4, because I_m ⊗ Z_p ≅ Z_p^m.
- *Smoothability.* Donaldson's theorem applies to all smooth closed definite 4-manifolds, not only simply connected ones. For the even genus, smooth closed definite even forms must be 0 (diagonal and even forces rank 0).
- **Weakest step:** the uniform bound on the local densities in Section 2. It is standard in shape but written here only as a sketch. Sardari's theorem covers the main parity cases independently.
