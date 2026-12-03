# Arithmetic, GRH and Hilbert's tenth problem: crossovers with AIRR records

**Summary.** We read twelve arithmetic records from the AIRR archive (airr.science), plus one companion record, and combined them with recent results: the formalized proof of RH and of GRH for Dirichlet L-functions, and the claimed Diophantine definition of ℤ in ℚ. Five consequences are written up here.
- **F1.** Assuming RH, Shunia's open endpoint c = 1 for rough abundant numbers is settled. There are infinitely many squarefree abundant n with least prime factor P⁻(n) > √(log n). We also give a matching upper bound, so the extremal second-order term is (log n)^{−1/4} up to iterated-logarithm factors.
- **F2.** Assuming RH, Suzuki's localized Weil operator is strictly positive at every support, and its bottom eigenvalue decays faster than any power of the support.
- **F4 (sketch).** This isolates where GRH for Dedekind zeta functions enters Koiran's "Hilbert's Nullstellensatz is in AM" argument: only through a non-abelian Galois action on geometric components. Consequences:
  - tensor isomorphism over ℂ with a connected stabilizer is in AM unconditionally (sketch);
  - an explicit S₅ example shows that Dirichlet-only prime counting cannot certify all instances (proved).
- **F3 and F5.** Short remarks: three bounds that become unconditional, and a universality observation for independence polynomials.

**Status:** Written proofs and one sketch, not independently audited.

---

## Dependencies and conventions

- **RH and Dirichlet GRH.** These are the theorems formalized in Lean 4 in the repository lsernau/grh-lean on GitHub (a compact rewrite of the proof by Alpöge et al.). It covers ζ(s) and all Dirichlet L-functions. It does not cover Dedekind, Hecke or Artin L-functions of non-abelian fields. Results below that use RH or Dirichlet GRH are stated "assuming RH" or "assuming Dirichlet GRH", and they become unconditional to the extent that this formalization is accepted.
- **ℤ Diophantine in ℚ.** Claimed by Bhargava–Burungale, arXiv:2611.16130. It is used only in F5, as an assumption.
- **Classical inputs:**
  - Littlewood (1914): ψ(x) − x = Ω±(√x log log log x);
  - Schoenfeld (1976): explicit bounds under RH;
  - Koiran (1996): Hilbert's Nullstellensatz is in AM under GRH;
  - Lagarias–Odlyzko (1977): effective Chebotarev;
  - Krick–Pardo–Sombra: arithmetic Nullstellensatz;
  - Lang–Weil, in Cafure–Matera's explicit form (2006);
  - Lang's theorem on torsors over finite fields;
  - Bach (1990): explicit bounds on least nonresidues under GRH;
  - Montgomery–Vaughan (1977): character sums under GRH;
  - Suzuki: localized Weil quadratic form and its representing operator;
  - Shunia, arXiv:2611.34242: abundance queries and factoring;
  - Sun's Legendre-symbol determinant conjecture and the proof by Le Lan–Liu, arXiv:2611.33667;
  - Morgan (2012): Galois groups of chromatic polynomials.
- **AIRR records** are cited by ID; each is at `https://airr.science/papers/<ID>/`. We treat them as unrefereed preprints and checked by hand every statement we use.

---

## F1. Rough abundant numbers at the endpoint c = 1

Source: AIRR record ARR-2026-1ZVBB45HG78WNVDH, Theorem 3(b), case Θ = 1/2. We re-derived that case independently. The setting is Shunia's question (arXiv:2611.34242, Theorem 5.2): abundant n with P⁻(n) ≥ c√(log n) occur for every c < 1, only finitely often for c > 1, and c = 1 was left open.

**Theorem F1.** Write P⁻(n) for the least prime factor of n, and L(t) = log log log t.
1. Assume RH. There are infinitely many squarefree abundant n with P⁻(n) ≥ √(log n)·(1 + c·L(log n)/(log n)^{1/4}), for an absolute c > 0. In particular P⁻(n) > √(log n) infinitely often.
2. Assume RH. Every sufficiently large abundant n satisfies P⁻(n) ≤ √(log n)·(1 + C(log log n)³/(log n)^{1/4}).
3. Unconditionally, (2) holds with error term O(exp(−c√(log log n))).

Parts (2) and (3) are not in the AIRR record.

**Proof.**

*Notation.* Let M(x) = ∏_{p≤x}(1 − 1/p)^{−1}, write log M(x) = log log x + γ + R(x), and let E(x) = θ(x) − x.

*Step 1: R in terms of E.* Partial summation gives Σ_{p≤x} 1/p = log log x + B₁ + E(x)/(x log x) − I(x), where I(x) = ∫_x^∞ E(t)(1 + log t)/(t² log² t) dt. Under RH, ψ₁(x) − x²/2 = O(x^{3/2}). Integrating by parts against the decreasing weight, and treating the −√t term of θ − ψ the same way, gives I(x) = O(x^{−1/2}/log x). Prime powers contribute O(1/(x log x)). Hence R(x) = E(x)/(x log x) + O(1/(√x log x)).

*Step 2: negative oscillation.* By Littlewood, ψ(x) − x = Ω₋(√x L(x)). Since θ(x) = ψ(x) − √x + O(x^{1/3}), also E(x) = Ω₋(√x L(x)). Note that the bias −√x, which helps E, contributes about +1/(√y log y) to R through I(y). This is inside the O-term and is beaten because L → ∞. So R(y) < −c₁L(y)/(√y log y) for arbitrarily large y.

*Step 3: construction for (1).* Fix such a y.
- Let w* be the least prime with ∏_{y<p≤w*}(1 + 1/p) > 2. It exists because Σ 1/p diverges.
- Let n = ∏_{y<p≤w*} p. Then n is squarefree and abundant, with P⁻(n) > y.
- Since ∏(1 + 1/p) = ∏(1 − 1/p²)/∏(1 − 1/p) and the product just before w* is at most 2, we get log log w* ≤ log 2 + log log y + R(y) − R(w*) + O(1/(y log y)).
- Under RH, |R(w*)| ≪ log w*/√w* = O(log y/y). Hence w* ≤ y²(1 − c₁L/(2√y)).
- Under RH, θ(w*) ≤ w* + O(y log² y). So log n = θ(w*) − θ(y) ≤ y²(1 − c₂L/√y).

Inverting, with √y ≍ (log n)^{1/4}, gives (1).

*Step 4: upper bound (2).* Let n be abundant, y = P⁻(n), k = ω(n), and let q₁ < … < q_k be the k smallest primes ≥ y.
- Then σ(n)/n < ∏_{p|n} p/(p − 1) ≤ ∏_{j≤k} q_j/(q_j − 1).
- Also log n ≥ θ(q_k) − θ(y⁻).
- Abundance forces log log q_k − log log y + R(q_k) − R(y⁻) > log 2.
- Under RH, |R(x)| ≪ log x/√x, which gives q_k ≥ y²(1 − C(log y)³/√y) and then log n ≥ y²(1 − C′(log y)³/√y).

For (3), replace the RH error terms with the de la Vallée Poussin error exp(−c√(log x)). ∎

**Numerical check (C++).** For the 2150 primes y with 50 < y < 1.9·10⁴ we built n(y) = ∏_{y<p≤w*} p. The normalized excess (log n − y²)/y^{3/2} lies in [0.67, 4.02] and is close to 2 for large y. This is exactly the bias term predicted in Step 2: w* ≈ y²(1 + 2/√y). The witnesses in (1) therefore exist only at Skewes-type heights, and none was exhibited.

**Rating:** PROVED assuming RH; confidence 85%. **Novelty caveat:** whether this is new depends on Shunia's preprint really leaving c = 1 open, which we have not checked against the original.

---

## F2. Strict positivity of the localized Weil operator at every support

Source context: AIRR record ARR-2026-7XT7AB8WJP9QPTGT, which certifies λ_{0.72} ≥ 5.890·10⁻¹⁷ for Suzuki's operator A_a on L²(−a, a). Let λ_a = min spec(A_a).

**Theorem F2.** Assume RH. Then:
1. λ_a > 0 for every a > 0;
2. λ_a is nonincreasing in a;
3. λ_a = O_N(a^{−N}) for every N.

**Proof.**

*(1).*
- *Discrete spectrum.* The principal part is the interval logarithmic Laplacian, which is diagonal in the Legendre basis with eigenvalues H_n → ∞. Adding the nonnegative potential −½ log(1 − x²) gives compact resolvent by form comparison. The remainder is bounded. So the spectrum of A_a is discrete and λ_a is attained at some v ≠ 0 in the form domain.
- *Weil's formula.* For v ∈ C_c^∞(−a, a), Weil's explicit formula in Suzuki's normalization gives Q_W(v) = Σ_ρ |V(γ_ρ)|², where V is the Fourier transform of v and ρ = ½ + iγ_ρ. Under RH every γ_ρ is real, so every term is nonnegative.
- *Extension to the eigenfunction.* Approximate v in form norm by smooth v_k. Then V_k → V uniformly, and Fatou's lemma gives Q_W(v) ≥ Σ_ρ |V(γ_ρ)|².
- *Strictness.* V ≢ 0 is entire of exponential type ≤ a, so it has O(T) zeros in |z| ≤ T. The zeta zeros number about (T/2π) log T up to height T, so V cannot vanish at all of them. Hence λ_a > 0.

*(2).* Extension by zero is an isometry from L²(−a′, a′) into L²(−a, a) for a′ ≤ a, and it preserves Q_W.

*(3).* Take v(x) = φ(x/a)/√a with φ ∈ C_c^∞(−1, 1). Then Q_W(v) = Σ_ρ a|Φ(aγ_ρ)|² ≤ C_N a^{1−2N} Σ_ρ |γ_ρ|^{−2N}. The sum converges because |γ_ρ| > 14. ∎

**Rating:** PROVED assuming RH, and assuming Suzuki's identification of A_a with the closed Weil form, which we did not re-derive. Confidence 80%. Novelty low, and probably known to specialists. Under RH, the qualitative content of the 0.72 certificate follows for all supports; the certificate's contribution is the explicit constant, which is unconditional.

---

## F4 (SKETCH). Where Dedekind GRH enters Koiran's argument

**Setting.** An instance is a system f₁, …, f_m ∈ ℤ[x₁, …, x_n] of degree ≤ d and bit size s, with variety V. Koiran shows that deciding V(ℂ) ≠ ∅ is in AM assuming GRH for Dedekind zeta functions. Whether tensor isomorphism over ℂ (TI_ℂ) lies in AM ∩ coAM is listed as open in the literature; via Koiran it is in AM under that same hypothesis. The formalized GRH covers Dirichlet L-functions only, so we ask which part of Koiran's argument really needs more.

**Theorem F4 (sketch).**
- **(a) Unconditional.** Consider the promise problem with YES = "V has a ℚ-irreducible component W that is geometrically irreducible" and NO = "V(ℂ) = ∅". It lies in AM.
- **(b) Assuming Dirichlet GRH.** The same holds with YES = "some geometric component of V has an abelian field of definition".
- **(c) Corollary.** Consider the promise problem with YES = {T ≅ T′ over ℂ, and the stabilizer of T in GL_n³ is connected} and NO = {T ≇ T′ over ℂ}. It lies in AM unconditionally. NO instances carry no promise.

**Proof sketch.**
- *NO case.* The arithmetic Nullstellensatz (Krick–Pardo–Sombra) gives a nonzero integer a in the ideal, with log|a| ≤ s·d^{O(n)}. Then V(F_p) = ∅ for every p ∤ a.
- *YES case for (a).* Let W have degree δ ≤ dⁿ and dimension r. For p outside a bad set B, the reduction W_p is geometrically irreducible with the same degree and dimension. Explicit Lang–Weil then gives W_p(F_p) ≠ ∅ once p exceeds a fixed polynomial in δ, and so V(F_p) ≠ ∅.
- *Protocol.* Choose x = 2^{poly(s)} with π(x) much larger than log|a| + log N_B + poly(δ), where N_B is the product of the bad primes.
  - Arthur samples a random prime p ≤ x.
  - Merlin sends a point of V(F_p), and Arthur checks it.
  - Completeness is ≥ 3/4 and soundness ≤ 1/4. Only the prime number theorem is used.
- *(b).* Primes splitting completely in the abelian field of definition L give residue field F_p. The Dedekind zeta function of L factors into Dirichlet L-functions. So the GRH form of Lagarias–Odlyzko gives π_split(x) = π(x)/[L:ℚ] + O(√x(log d_L/[L:ℚ] + log x)), and x = 2^{poly(s)} suffices.
- *(c).* If T ≅ T′, the transporter variety {(A, B, C, u) : (A, B, C)·T = T′, u·det A·det B·det C = 1} is defined over ℚ and isomorphic over ℚ̄ to Stab(T). A connected stabilizer makes it geometrically irreducible, so (a) applies.

**Gap.** What is missing is a single-exponential bound log N_B ≤ s·d^{O(n²)} on the primes where geometric irreducibility of W fails mod p. The intended route:
1. A generic rational projection W → A^{r+1}, birational onto an absolutely irreducible hypersurface g = 0 of single-exponential height (arithmetic Bézout).
2. Ruppert's criterion, with Zannier/Kaltofen-type reductions: g stays absolutely irreducible mod p except for p dividing an explicit nonzero integer.
3. The explicit Lang–Weil bound of Cafure–Matera.
4. Lifting points away from the exceptional locus of the inverse map.

Each step is standard, but the chain is not written out.

**No-go (proved): Dirichlet-only counting cannot certify all instances.**
- *Polynomial version.* Let F = x⁵ − x − 1, whose Galois group is S₅. There is no abelian field L and class σ ∈ Gal(L/ℚ) such that every unramified p with Frob_p(L) = σ makes F have a root mod p.
  - The fibre over σ in Gal(F·L/ℚ) projects onto a coset of a normal subgroup N ⊴ S₅ with abelian quotient, so N = A₅ or N = S₅.
  - A₅ contains 5-cycles and S₅ ∖ A₅ contains (12)(345). Both have no fixed point, so both cosets contain elements that fix no root.
- *Tensor version.* Let T_F be the structure tensor of ℚ[x]/(F) and ⟨5⟩ the unit tensor. Then T_F ≅ ⟨5⟩ over ℂ.
  - For unital commutative associative algebras, isotopy implies isomorphism. So over F_p, T_F ≅ ⟨5⟩ holds if and only if F splits completely mod p.
  - No coset of A₅ or S₅ consists of the identity alone, so no Dirichlet-describable set of primes certifies this YES instance.
  - The stabilizer of ⟨5⟩ is a torus extended by S₅, so it is disconnected. This is exactly the case that F4 leaves to Dedekind GRH.

**Rating:** SKETCH, confidence 65%; the no-go is PROVED. Novelty unknown: part (a) may be folklore.

---

## F3 (short remark). Bounds that become unconditional

Assuming Dirichlet GRH (as formalized):
- the least quadratic nonresidue mod p is ≤ 2 log² p (Bach), so a deterministic polynomial-time nonresidue algorithm exists. This improves the deterministic L_p[1/2] bound in the Google Research Cogentic preprint of 25 November 2026, whose certificate companion is ARR-2026-4RHFZFBVBA886AX3;
- max_x |Σ_{n≤x} χ(n)| ≪ √q log log q (Montgomery–Vaughan), which is optimal up to the constant. This improves the explicit Pólya–Vinogradov envelopes of ARR-2026-2A0R3J362Z9JZTYY by a factor ≍ log q/log log q;
- h_p log ε_p = √p·L(1, χ_p) lies between c√p/log log p and C√p·log log p (Littlewood). This bounds the size of the Legendre-symbol determinants of ARR-2026-5PYF357CCN84DRP8.

**Rating:** PROVED (classical results plus the assumption). No novelty claimed.

## F5 (short remark). Rational zeros of independence polynomials with shared activities

Assume ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv:2611.16130), so that Hilbert's tenth problem over ℚ is undecidable.

An instance is a graph whose vertices are labelled by variables t_i or rational constants, with Z_G(t) = Σ_{I independent} ∏_{v∈I} w_v. Under this assumption, deciding whether some t ∈ ℚ^k gives Z_G(t) = 0 is Σ⁰₁-complete, even on cographs.

**Proof.**
- *Gadgets.* Disjoint union multiplies Z; a join gives Z_G + Z_H − 1; a vertex with weight w gives 1 + w.
- *Monomials.* Each monomial c·z^e is realized as a disjoint union of atoms with weights t_i and c − 1, where z_i = 1 + t_i.
- *Sum.* Joining J monomial gadgets with one extra atom of weight J − 1 gives Z = P(1 + t) exactly, for any polynomial P.
- *Size.* The construction is linear in the sparse size of P, with exponents in unary.

So the problem is many-one equivalent to Hilbert's tenth problem over ℚ. ∎

**Rating:** PROVED under the assumption, confidence 95%. Low value: this is a universality triviality. It is included because the univariate chromatic results below cannot give any undecidability.

---

## Triage of the records read

| ID | Topic | What we checked | Assessment |
|---|---|---|---|
| ARR-2026-1WPSHPZVX29N9SBD | Constants in the endgame of the formalized GRH proof (linear window, sharp ratio, exponent) | Proof of Theorem 1 read; internally consistent | Constant improvements inside a proof that already concludes GRH. Does not extend its scope to Dedekind or Hecke L-functions. |
| ARR-2026-7XT7AB8WJP9QPTGT | Localized Weil positivity at support 0.72 | Framework and nested-core monotonicity checked; the interval computation was not re-run | Qualitative statement implied by RH (F2); the explicit constant is the contribution. |
| ARR-2026-0Y9HAB5A1R9KMARG | Pythapotent pairs; rank zero by 2-descent | Birational map Ψ checked (reduces to q² = 3m⁴ + n⁴); all 12 non-torsion 2-descent cosets checked by hand (mod p for δ = ±2, 2-adically for δ = ±p, ±2p) | Correct. Elementary. |
| ARR-2026-4FT4TT8KA780M9CP | Repeated entries in Pascal's triangle | Spot checks pass (r_k → 1/e; the m = 2 identity (v)₄ = (v² − 3v + 1)² − 1) | Correct where checked. The classification of adjacent collisions C(n, k) = C(n−1, k+1) by Fibonacci products appears in Lind (1968) and Singmaster (1975), which might usefully be cited. |
| ARR-2026-5PYF357CCN84DRP8 | Certificates for Le Lan–Liu's Legendre-determinant theorem | — | A verification companion; no new theorem. |
| ARR-2026-4RHFZFBVBA886AX3, ARR-2026-2J6J7BBBKX9V5R3K, ARR-2026-5WM59DHC7V9J3R1D | Certificates for the Cogentic factoring, QNR and discrete-log preprints | — | Verification companions covering arithmetic side lemmas, not the main theorems. |
| ARR-2026-1VGQE23X9580FBXC | Constants for a deterministic discrete-log algorithm | "Minimal degree 4w − 2" checked: the number of sign changes on the integer grid is 4w − 2 | The degree statement is correct and follows from sign-change counting. The underlying algorithm is conditional on a hypothesis we did not examine. |
| ARR-2026-1ZVBB45HG78WNVDH | Abundance-oracle factorization; endpoint c = 1 | RH case re-derived (F1); constant spot checks pass | Correct in the RH case. Part (a) uses θ(t) = t heuristically. |
| ARR-2026-5BA59T60N79C1TZK | Kriepke's shift-invariant Boolean maps | Recurrence structure only | Not assessed in depth (outside arithmetic). |
| ARR-2026-2A0R3J362Z9JZTYY | Pillai sums, Pólya–Vinogradov, continued fractions, Selberg sieve | C_k(M) → √(M² + 4M) checked (Lagrange value of [M; 1, M, 1, …]) | Correct where checked. Superseded asymptotically under GRH (F3). |
| ARR-2026-6EKG8GSSR38XZBPH | Chromatic Galois realization (star–clique graphs), Morgan's Problem 2 | C++: disc(u⁴ − u³ − 7u² + 2u + 9) = 163² and disc(u⁵ − 10u³ + 5u² + 10u − 3) = 6625². By hand: the quintic is irreducible mod 2 and factors as [1, 1, 3] mod 3, so its Galois group is A₅ | Likely correct. Related work by Cameron–Morgan ("Algebraic properties of chromatic roots", Electron. J. Combin. 2017) on algebraic integers as chromatic roots is not cited and seems relevant. |
| ARR-2026-63A0BQ2WPB8Y7B0N | Path–clique graphs realize every monic integer polynomial up to an integral affine change | Theorem 2.1 continuant recursion checked by hand; realization step matches the classical Schwarz normal form for Hurwitz-stable polynomials | Correct in outline (75%). Same remark on Cameron–Morgan. |
| ARR-2026-40S2JAQBBB8GJTN5, ARR-2026-438PTRJA439VSRTW, ARR-2026-7WNWKBJVQ28KZAKA | Undecidable determinant and channel optimizations via linear-system games | Abstracts only | Reductions from known hardness, as the abstracts state. Not related to Hilbert's tenth problem. |

## No-gos

1. The constant improvements to the formalized GRH proof do not reach Dedekind zeta functions. Koiran-type results still need GRH for non-abelian number fields.
2. Elementary prime counting (distinct prime factors of ∏ f(m)) and unconditional effective Chebotarev both need primes with exponentially many bits. Neither gives an unconditional AM protocol for the Nullstellensatz.
3. Dirichlet-only Frobenius conditions cannot certify all Nullstellensatz instances, nor all tensor-isomorphism instances (the S₅ example in F4).
4. Univariate chromatic universality gives nothing undecidable, since univariate root questions are decidable.
5. The rank-zero elliptic family of ARR-2026-0Y9HAB5A1R9KMARG gave no route to Hilbert's tenth problem over ℚ or to rational-point decision problems.
6. Dirichlet GRH gives no known improvement to deterministic integer factoring; only the nonresidue side improves.
7. Rational points in convex semialgebraic sets (for example, rational sum-of-squares certificates of fixed degree) are decidable, by recursion on the rational part of the affine hull of faces. So a Diophantine definition of ℤ in ℚ cannot make them undecidable.

## Open questions

1. Close the gap in F4: a single-exponential bound on the primes where geometric irreducibility fails mod p.
2. Is tensor isomorphism over ℂ in AM assuming only Dirichlet GRH, through a mechanism other than counting primes with F_p-points?
3. In F1, can the iterated-logarithm factors be removed? What is the exact order of lim sup (P⁻(n)/√(log n) − 1)(log n)^{1/4} over abundant n?
4. Give a quantitative lower bound for λ_a in F2 as a function of a, assuming RH.
5. Does the formalized proof strategy for Dirichlet GRH extend to Dedekind zeta functions of non-abelian fields?
