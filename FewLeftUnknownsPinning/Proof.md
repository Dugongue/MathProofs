# Few left unknowns in integer bilinear systems: pinning, periodicity, and the cost of the Sun–Xie architecture

Informal written proofs, not independently audited. The target (five left unknowns) is NOT reached; this note records lemmas, exchange rates and failed routes.

**Headline.** BLIN_5 is **not** reached. Free linear unknowns and free divisibility do not lower the threshold under the only available architecture (Sun–Xie, Hexagon 2612.00568): every variant costs **6** left unknowns, which is the known conditional bound. What is new here: an exact frame-free encoding lemma (form pinning, the "Pell frame"), a line-periodicity no-go lemma that prices every square, sign and Lucas condition at one or more left unknowns, the exact boundary with Lipshitz's decidable fragment, a strengthened r = 3 barrier (ternary forms representing ±1), and a cost audit of Sun–Xie that names the one role which would have to be merged to reach 5.

Notation. BLIN_r: given integer p×N matrices A_1..A_r and c ∈ Z^p, decide ∃x ∈ Z^r ∃y ∈ Z^N with M(x)y = c, M(x) = Σ x_i A_i. PolyLin_n: given A(z) ∈ Z[z_1..z_n]^{p×ℓ}, b(z) ∈ Z[z]^p, decide ∃z ∈ Z^n ∃u ∈ Z^ℓ with A(z)u = b(z). "Left" = occurs in coefficients, "right" = occurs linearly.

Status labels: PROVED-informal / CONDITIONAL on <named result> / OPEN / KILLED.

---

## 1. The exact expressible class

**Lemma 1.1 (polynomial-linear systems).** PolyLin_{n} ≤_m BLIN_{n+1} and BLIN_r ≤_m PolyLin_r.
- PROVED-informal. **Prior art:** this is Theorem 1 of `MathProofs/ThirtyProblemsGrind/worker1/P7_BilinearLinearEliminationAndSNF.md` and the "Open" remark of `ManinThresholdCompanions/FewLeftUnknowns.md`. Not claimed as new. Proof: anchor x_0w_1 = 1, monomial chains x_0 v_{j,μ} − x_i v_{j,μ−e_i} = 0 for every right unknown u_j, then each row x_0(Σ m_{qjμ}v_{j,μ} − Σ b_{qν}w_ν) = 0.

Consequently, with n+1 left unknowns one gets for free, in n "nonlinear" unknowns z: polynomial equations, polynomial divisibilities D(z) | E(z), gcd-divisibilities gcd(D_1(z),...,D_m(z)) | E(z), and any linear system with polynomial coefficients. By Heger/Smith, for fixed z the system A(z)u = b(z) is solvable iff it is solvable over Q and over every Z_ℓ: **for fixed left values, solvability is purely local and blind to the archimedean place.** Everything below uses this.

**Lemma 1.2 (where the Lipshitz fragment ends).** If in a BLIN_r instance every right unknown occurs in at most one row, the instance is decidable, for every r.
- PROVED-informal, given Lipshitz (existential theory of (Z,+,|) decidable; L. Lipshitz, *The Diophantine problem for addition and divisibility*, Trans. AMS 235 (1978) 271–283; quoted, not reread).
- Proof. Rows with disjoint right unknowns are independent. Row q, Σ_j L_{qj}(x)y_j = c_q with L_{qj} linear forms, is solvable iff gcd_j L_{qj}(x) | c_q (with 0 | c meaning c = 0). And gcd(L_1,..,L_m) | e iff ∃t_1..t_m (e = t_1+...+t_m ∧ L_i | t_i ∀i): the t_i realise any element of Σ L_i Z. This is an existential (Z,+,|)-formula in x, t. ∎
- So **every encoding leaves the decidable fragment exactly by sharing a right unknown between two rows with different left coefficients.** That sharing is what manufactures products: x_0w = x_iw' with w' = x_j forces w = x_ix_j. Pure linear divisibility (Lipshitz) is respected: all undecidability must come from such chains.

---

## 2. The no-go: line periodicity

**Lemma 2.1 (lines see only periodic sets).** Fix a PolyLin instance (A(z), b(z)) in n unknowns and an affine line z = z_0 + kv (k ∈ Z). The set S = {k ∈ Z : ∃u A(z_0+kv)u = b(z_0+kv)} differs by a finite set from a periodic subset of Z. The same holds for BLIN_r instances (take PolyLin_r with homogeneous linear A).

PROVED-informal. *Proof.* Write A(k), b(k) ∈ Z[k]. Let ρ be the rank of A over Q(k). If ρ = 0, S = {k : b(k) = 0}, all of Z or finite. The set Ex of k with rank A(k) < ρ is finite. If b is not in the column space of A over Q(k), some (ρ+1)-minor of [A|b] is a nonzero polynomial vanishing at every k ∈ S \ Ex: S is finite. Otherwise, for k ∉ Ex, Heger's criterion (Lemma A.1 of FewLeftUnknowns.md) says k ∈ S iff g(k) := gcd_i m_i(k) divides h_l(k) for all l, where the m_i are the ρ-minors of A and the h_l the ρ-minors of [A|b] through the column b. If all h_l ≡ 0, then S ⊇ Z \ Ex. Otherwise write m_i = D m_i', h_l = H h_l' with D, H ∈ Z[k] and the m_i' (resp. h_l') without common factor in Q[k]. A Bezout identity in Z[k] gives E, E' ≠ 0 with g'(k) := gcd m_i'(k) | E and e(k) := gcd h_l'(k) | E' for every integer k. Let C = gcd(D,H), D = CD_1, H = CH_1; Bezout again gives gcd(D_1(k),H_1(k)) | R ≠ 0. For k ∉ Ex, D(k) ≠ 0, so C(k) ≠ 0 and the criterion is D_1(k)g'(k) | H_1(k)e(k). It forces D_1(k) | RE'. If deg D_1 ≥ 1 this leaves finitely many k. If D_1 = d is constant, the criterion compares ℓ-adic valuations bounded by v_ℓ(dEE') for the finitely many ℓ | dEE' (other primes impose nothing), and v_ℓ(f(k)) ≥ m depends only on k mod ℓ^m for a polynomial f. So it depends only on k mod Q = Π ℓ^{v_ℓ(dEE')+1}. ∎

**Corollary 2.2 (prices).** None of the following sets T ⊆ Z is PolyLin_1, so imposing z ∈ T on a left unknown costs at least one further left unknown:
- the squares; the nonnegative integers (a finite modification of a periodic set containing all large positive integers contains all large negative ones); any infinite set of density zero, in particular Lucas values {u_n(A)}, Pell coordinates, powers of a fixed integer.
- PROVED-informal (from 2.1: a periodic set containing infinitely many points of a residue class contains the whole class; squares, Lucas values etc. occupy a class without filling it).

Reading: in the BLIN currency, divisibility is free but **every global (non-local) condition — square, sign, Lucas/Pell membership — needs its own nonlinear coordinate**. Quotients and gcd conditions are free; roots are not. This is the structural reason the HTP relation-combining unknown cannot be dropped (§4).

---

## 3. Removing the frame: form pinning

The frame x_0w_1 = 1 supplies constants. It can be replaced by any fixed form taking the value ±1.

**Lemma 3.1 (form pinning).** Let G ∈ Z[x_1..x_n] be a form of degree k ≥ 1 and K a positive multiple of 2k. Let A(x) ∈ Z[x]^{p×ℓ} have column j homogeneous of degree a_j ≥ 1, and let every entry of b(x) be homogeneous of degree K. Then
  ∃x ∈ Z^n [G(x) = ±1 ∧ ∃u ∈ Z^ℓ A(x)u = b(x)]
reduces to BLIN_n (same n, no anchor).

PROVED-informal. *Construction.* Bases: a unit e and each u_j. For e, right unknowns v^e_μ for all monomials μ of degree 1..K−1; for u_j, v^j_μ for degrees 1..a_j−1. Rows:
1. *Proportionality:* for each base β, each monomial ν of degree d−1 (1 ≤ d below the top degree of β) and all i,i': x_{i'}v^β_{x_iν} − x_iv^β_{x_{i'}ν} = 0 (v^β indexed by the monomial, so x_iν and x_{i'}ν' name the same unknown when equal).
2. *Pin:* write G^{K/k} = Σ_i x_iΓ_i with Γ_i forms of degree K−1; the row Σ_i x_i(Γ_i evaluated on v^e) = 1.
3. *System:* row q is Σ_j Σ_i x_i(A_{qj,i} on v^j) − Σ_i x_i(b_{q,i} on v^e) = 0, after writing A_{qj} = Σ_i x_iA_{qj,i}, b_q = Σ_i x_ib_{q,i} (for a_j = 1 use x_iu_j directly).

*Soundness.* Over Q the 2×2 minors force, by induction on degree, v^β_μ = c_β μ(x) for one rational c_β per base (at each degree the vector (v_{x_iν})_i is a multiple of x; comparing the two factorisations of x_ix_jρ shows the multipliers are themselves proportional to x, down to degree 0). No row links two different degrees, so the constant is per base and per degree; only the top degree of each base (K−1 for e, a_j−1 for u_j) is used below, and the lower-degree unknowns may be omitted. The pin gives c_e G(x)^{K/k} = 1. Integrality of v^e_μ = μ(x)/G^{K/k} for all μ of degree K−1 gives G^{K/k} | g^{K−1}, g = gcd(x); but g^K | G^{K/k}; so g = 1, G = ±1 and c_e = G^{K/k} = 1 (K/k even). With g = 1 each c_j is an integer (degree a_j − 1 ≥ 1 monomials have gcd 1). Row q becomes Σ_j A_{qj}(x)c_j = b_q(x). *Completeness:* v^e_μ = μ(x), v^j_μ = u_jμ(x). ∎

**Corollary 3.2 (forms representing ±1).** FormRep(n) := {forms G in n variables with G(x) = ±1 solvable} reduces to BLIN_n. PROVED-informal (ℓ = p = 0).

**Corollary 3.3 (the Pell frame).** Let Δ = A_0² − 1 with A_0 ≥ 2 (so Y² − ΔU² = −1 has no integer solution: Δ ≡ 3 mod 4 or 8 | Δ). Let Σ(Y,U,z_1..z_m) be a PolyLin system whose polynomial data is invariant under (Y,U) ↦ (−Y,−U) (every monomial has even total degree in Y,U). Then ∃(Y,U,z)[Y² − ΔU² = 1 ∧ Σ] reduces to BLIN_{m+2}.
PROVED-informal. *Proof.* Use left unknowns Y, U, z̃_1..z̃_m with z_i = z̃_i/Y (Y ≠ 0 since Y² = 1+ΔU²). Impose Y | z̃_i as the homogeneous row Y^K·w_i = Y^{K−1}z̃_i. Substituting z = z̃/Y and multiplying by an even power of Y turns every datum into a polynomial in (Y,U,z̃) whose monomials all have even degree; multiply monomials by powers of G = Y² − ΔU² (= 1 on solutions) to make each column, and all of b, homogeneous of one even degree (b to degree K). Apply Lemma 3.1 with this G; the case G = −1 is empty. ∎

**Exchange rate.** The frame costs 0 when the encoding already carries a fixed-discriminant Pell pair as two left unknowns and depends on it evenly. It costs 1 otherwise.

**Corollary 3.4 (r = 3 barrier, strengthened).** BLIN_3 contains FormRep(3): decide whether a ternary form G(x,y,z) takes the value ±1. This contains integer points on affine plane curves (take G = z^d + zP^h(z,x,y)², d = 2deg P + 1, P^h the homogenisation. G = z(z^{d−1} + P^h²) = ±1 forces z = ±1; z = 1 gives 1 + P(x,y)² = ±1, i.e. P(x,y) = 0; z = −1 gives −1 − P^h(−1,x,y)² = ±1, i.e. P(−x,−y) = 0. So G represents ±1 iff P has an integer zero). It also contains integral points on the affine surfaces G = 1 for ternary cubic forms. I know of no algorithm for those.
- PROVED-informal (reductions). Decidability status of FormRep(3) for cubic G: OPEN (no algorithm known to me; not literature-checked).
- Sanity check at n = 2: Lemma 3.1 puts "∃ Pell point (Y,U) with homogeneous conditions" into BLIN_2, which is decidable (Theorem A of FewLeftUnknowns.md). Consistent: one exponential sequence with no free integer stays decidable.

**Proposition 3.5 (nonzero is cheaper than in HTP).** z ≠ 0 ⟺ ∃u ∈ Z: z | (2u−1)(3u−1). So in BLIN, z ≠ 0 costs one left unknown (u), against two in HTP (Tung: z = (2x+1)(3y+1)).
PROVED-informal. (2u−1)(3u−1) has no integer root, so z = 0 fails. For z = 2^a3^bm, gcd(m,6) = 1: solve 3u ≡ 1 mod 2^a, 2u ≡ 1 mod 3^b, 2u ≡ 1 mod m, and combine by CRT.
- Applied to Sun 2017, Theorem 1.1(ii) (10 unknowns, one of them ≠ 0): frame + 10 + 1 = **12**. No gain over BLIN_12. Recorded as an exchange rate only.

---

## 4. Cost audit of the Sun–Xie architecture (target BLIN_5)

Source: Z.-W. Sun and J. Xie, *On Hilbert's tenth problem with 4 or 5 unknowns*, Hexagon 2612.00568v1. From a text extraction of the PDF I read §§1–3 and parts of §§4, 8, 9 (Lemma 3.1, Corollary 3.1, Theorem 4.1 statement, Lemma 8.1, Proposition 8.1, Lemmas 9.2–9.5, the proofs of Propositions 9.3–9.4 and Theorem 1.1). I did not verify the proof.

Roles of the five integer witnesses (h, x, ξ, v, t), from the end of the proof of Proposition 9.3: "Apply the unsigned form of Lemma 9.1 with parameters (a, h, x, ξ, v) and the same two monic roots Y, W. It adds one unrestricted integer t." "All side conditions used here are divisibilities."

| role | HTP coordinate | root certified by t | BLIN cost |
|---|---|---|---|
| slow Pell point (R,H) = (T_s,D_s) via Y² = 1+ΔU², U = V(a)h (Lemma 9.4) | h | Y | 2 (Y,U left: Pell frame) or 1 + certificate |
| fast Lucas X = 2x+1 = u_n(2T_0), companion W (Lemma 9.5: W² = F_0² + (F_0T_0)² − F_0²X²; the square of W/F_0 is forced integral) | x | W | 2 (X,W) or 1 + certificate |
| residual / signed choice ξ, with E = XΣV_iB_i − ξB entering T_0 | ξ | — | 1 (enters T_0, hence the W-equation, nonlinearly) |
| sign of the terminal quantity: A ≥ 0 iff ∃v,r: N | r²+1, N = 1+4(4A+2)U²(2v+1)² (Prop. 8.1), with r = X reused (the "appended test N | X²+1") | v | — | 1 (v is inside the divisor N) |
| certificate of Y, W, all divisibilities (rank-four norm, Lemma 9.2) | t | — | 1 if used |
| anchor | — | — | 1, or 0 with the Pell frame |

Variants, all PROVED-informal as encodings and CONDITIONAL on Sun–Xie Theorem 1.1:
1. frame + h, x, ξ, v, t = **6** (this is SunXieBilinearCrossovers).
2. Pell frame (Y, U) + x, ξ, v + t certifying W only = **6**.
3. Pell frame (Y, U) + X, W + ξ (or E) + v, no certificate = **6**.

**Why 5 is not reached (KILLED as a route: "free divisibility saves the relation-combining unknown").** In HTP, the single unknown t pays at once for the divisibilities *and* the two square roots Y, W. In BLIN the divisibilities become free, but by Corollary 2.2 the roots do not. Each still needs a nonlinear coordinate, which is either t or the root itself. BLIN also lacks constants, and the anchor or Pell frame takes the coordinate that free divisibility saved. Net change: zero. Variant 3 is still informative: with both Pell pairs left, no certificate and no sign machinery for roots is needed, and only the four roles slow, fast, residual and sign remain, costing 2+2+1+1.

**What would give BLIN_5 (OPEN, precise).** Merge two of the four roles into one left unknown, keeping the Pell frame. The candidates, each killed below as unprovable with present tools:
- *sign without v:* choose q in Prop. 8.1 from existing coordinates (q = Y, U or X). The forward direction then needs an index s (or n) in a prescribed progression for which 1 + 4(4A+2)U²q² is odd with all prime factors ≡ 1 mod 4 and coprime to a given P. That is prime-factor control along Pell/Lucas sequences, which is open. The coefficient 4A+2 is never a square, so the sum-of-two-squares shape cannot be forced algebraically. KILLED (no proof).
- *residual carried by the slow pair:* E is chosen after the slow data and depends on X; ξ = (XZ_0 − E)/B is a free quotient, so E itself is the essential coordinate. It enters T_0 polynomially, hence quadratically in the W-equation. KILLED (ξ cannot be a right unknown; Lemma 2.1 forbids replacing the W-root by local conditions).
- *fast pair as frame:* the fast discriminant T_0² − 1 is not fixed, and Lemma 3.1 needs a form with constant coefficients. Degrees cannot be linked without one. KILLED.

---

## 5. Other killed or failed routes

- **K-Lip (Lipshitz, real quadratic rings).** Existential (O_K,+,|) is undecidable for real quadratic K (Lipshitz, Trans. AMS 241 (1978); abstract-level only, via search). In BLIN, α | β in Z[√d] is bilinear when α's coordinates are left unknowns, so each O_K variable in a divisor costs 2 and dividends are free. This is a sub-case of PolyLin with 2 integer coordinates per ring variable, so it gives nothing below Lemma 1.1. KILLED (subsumed; no count below 12 without a few-variable version of Lipshitz's theorem, which I did not find).
- **K-sq (squares from divisibility).** "f(z) is a square" for a non-square f cannot be imposed with zero extra left unknowns (Corollary 2.2 on any line where f is a non-square polynomial with infinitely many square values). KILLED.
- **K-sign (sign from local data).** For fixed left values, solvability is local and ignores the archimedean place (§1), so signs need a global coordinate. Also Corollary 2.2. KILLED as a zero-cost gadget. The cheapest sign test found costs 1 (v) when a free global coordinate (X) can be reused as r (Sun–Xie Prop. 8.1, CONDITIONAL on their Lemma 8.1, which uses Cao–Huang arithmetic purity; quoted).
- **K-Sun2017.** With Prop. 3.5 (≠0 at cost 1) or Prop. 8.1 (sign at cost 2 without a reusable coordinate), Sun 2017 gives frame + 10 + 1 = 12, or frame + 9 + 2 = 12. No gain.

---

## 6. Exchange rates (BLIN left unknowns)

| gadget | BLIN cost | HTP cost (comparison) |
|---|---|---|
| anchor (constants) | 1; 0 with Pell frame (Cor. 3.3) | 0 |
| polynomial equation in left unknowns | 0 | 0 |
| divisibility D(z) \| E(z), gcd-divisibility, quotient used linearly later | 0 | ≥1 each, merged into one with squares by relation combining |
| z ≠ 0 | 1 (Prop. 3.5) | 2 (Tung), or absorbed |
| A ≥ 0 | 1 (v) if a free global coordinate can be reused as r; else 2 | 3 (three squares + triangular), or 1 (Sun–Xie v) |
| T is a square | 1 (the root); never 0 (Cor. 2.2) | 1, or shared certificate |
| Pell pair, fixed Δ | 2, and it can serve as the anchor | 1 + shared certificate |
| Lucas pair, variable base | 2, or 1 + certificate | 1 + shared certificate |
| certificate for any number of roots | 1 (the HTP certificate works verbatim as a polynomial equation) | 1 |

Rule of thumb: BLIN_{k+1} ≥ HTP(k) always (Lemma 1.1). BLIN beats HTP only for a representation with **no roots**, built from coordinates and divisibilities alone. Then HTP needs k+1 (Cor. 3.1 of Sun–Xie) while BLIN needs k, or k+1 with the anchor. With the Pell frame, a root-free representation whose slow pair has fixed discriminant gives BLIN_k.

---

## 7. What r = 4 and r = 3 would need (OPEN, exact reformulations)

- **r = 5 (target).** An r.e.-complete family in PolyLin_4, or by Cor. 3.3 one of the form ∃(Y,U) Pell (fixed Δ) ∃z_1,z_2,z_3: even PolyLin system. In the Sun–Xie currency this means merging two of {slow (2), fast (2), residual (1), sign (1)} (§4).
- **r = 4.** An r.e.-complete family of the form ∃s ∈ Z ∃z_1,z_2 ∈ Z: polynomial divisibility/linear conditions on (T_s, D_s, z_1, z_2), with (T_s,D_s) the Pell orbit for a fixed Δ (Cor. 3.3), or any PolyLin_3 family. Equivalently, one fixed-base exponential, two free integers, and free divisibility.
- **r = 3.** Undecidability needs an r.e.-complete family of the form ∃s ∃z: divisibility/linear conditions on (T_s, D_s, z), or of 2-variable polynomial gcd-divisibility systems (PolyLin_2). By Lemma 2.1 the set is periodic along every line, so all complexity must come from the interaction of the exponential index s with z. Decidability would need an algorithm for integer points on plane curves and for ternary forms representing ±1 (Cor. 3.4), beyond current Diophantine technology. At r = 2 the analogous "one exponential, no free integer" class is decidable (Theorem A).

---

## 8. Weakest steps

- Lemma 2.1: none serious. It is the univariate form of Theorem A's argument (Heger + Bezout); the only care point is the exceptional set, handled.
- Lemma 3.1: the proportionality induction over Q with zero coordinates allowed. Checked: each step uses only x ≠ 0, and integrality uses gcd(x) = 1, derived from the pin.
- §4 (the audit): **the weakest step of this report.** The roles of h, x, ξ, v, t, Y, W are read from a lossy text extraction of a 65-page unaudited preprint. The verdict "6 in every variant" uses only the coarse structure (two roots, all side conditions divisibilities, v inside the divisor N, ξ inside T_0), which the quoted lines state. Whether h enters only through (R,H), which variant 2 needs for evenness, was not checked. Variant 2 is not claimed as a result, since it gives no improvement anyway.
- Cor. 3.4: the claim "no algorithm known" for ternary cubic forms representing 1 is my belief, not literature-checked.

## 9. Prior-art check

- This repository (names matching *Unknown*, *Bilinear*, *Sun*, *Divisib*, *Frame*, *Pell*): relevant hits are `ManinThresholdCompanions/FewLeftUnknowns.md`, `SunXieBilinearCrossovers/PROOF.md`, `BilinearDiophantineUndecidability/PROOF.md`, `ThirtyProblemsGrind/worker1/P7_BilinearLinearEliminationAndSNF.md` (has Lemma 1.1 and the SNF form; its m = 2 argument skips the Pell case, which Theorem A of FewLeftUnknowns handles). None contains Lemma 1.2, Lemma 2.1, Lemma 3.1 or its corollaries, Prop. 3.5's cost comparison, or the §4 audit.
- Literature: Sun 2017 (arXiv 1704.03504, read: Theorem 1.1, Lemmas 4.2–4.6, Theorem 3.1); Sun 2026 (arXiv 2609.01594, statement only); Sun–Xie 2612.00568 (partly read); Lipshitz 1978 decidability (quoted) and real-quadratic undecidability (search summary only). A web search for "unknowns occurring linearly" in HTP found no results on this question.