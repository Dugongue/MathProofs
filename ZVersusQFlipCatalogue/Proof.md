# Proofs for ZVersusQFlipCatalogue

Status: informal, not independently audited.

Notation. H10(R) is the solvability of finite systems of polynomial equations with integer coefficients over R. "D" means decidable, "U" undecidable. Bhargava–Burungale (arXiv 2611.16130, Theorem A and Corollary 1.2) is abbreviated BB: ℤ is a Diophantine subset of ℚ, so H10(ℚ) is undecidable (Σ⁰₁-complete).

---

## 1. Boxes: the compactness flip and why the rational side does not simplify

**Problem.** BoxH10(R): given f ∈ ℤ[x₁,…,x_n] and a rational β > 0, decide whether f has a zero x ∈ Rⁿ with |x_i| ≤ β for all i.

**Theorem A.**
(i) BoxH10(ℤ) is decidable (finite search over at most (2⌊β⌋+1)ⁿ points).
(ii) For every fixed rational β > 0, H10(ℚ) ≤_m BoxH10(ℚ) with box β, and BoxH10(ℚ) ≤_m H10(ℚ). The reductions are uniform in β. Hence BoxH10(ℚ) is undecidable, already for each fixed box.

*Proof.* (i) is clear.

(ii), the easy direction. |x| ≤ β ⇔ β² − x² ≥ 0 ⇔ β² − x² = a² + b² + c² + d² for some rationals a, b, c, d (Lagrange's four-square theorem over ℚ, since a nonnegative rational p/q equals pq/q², and pq is a sum of four integer squares). So a boxed instance becomes an unboxed system.

(ii), the main direction. Put c := β²/2. It is not the square of a rational, because √c = β/√2 and √2 is irrational. Define

  φ(A, B) := A / (c − B²),  A, B ∈ ℚ ∩ [−β, β].

The denominator never vanishes at rational B. φ is surjective onto ℚ: φ(0,0) = 0, and for x ≠ 0 choose a rational B with 0 < B < √c (in particular B < β) and 0 < c − B² ≤ β/|x|. This is possible because c − B² → 0⁺ as B → √c⁻ through rationals. Then A := x(c − B²) satisfies |A| ≤ β and φ(A, B) = x.

Given f, let d_i be its degree in x_i and set

  F(A, B) := ∏_i (c − B_i²)^{d_i} · f(A₁/(c − B₁²), …, A_n/(c − B_n²)) ∈ ℚ[A, B],

with denominators cleared. If (A, B) is a rational point of the box, then F(A, B) = 0 ⇔ f(φ(A₁,B₁), …) = 0, because each factor c − B_i² is nonzero. By surjectivity of φ, f has a rational zero ⇔ F has a rational zero in the box [−β, β]^{2n}. ∎

*Remarks.*
1. The justification often given for this example ("ℚ maps rationally into (−1, 1) via y ↦ 2y/(1+y²)") points the wrong way. That map sends ℚ *into* the box, which only reproves the easy direction. One needs a map *from* the box *onto* ℚ. Every such map defined by a rational function must have a pole in the closed box. The point is to put the pole at an irrational point (here √c), which the rationals approach but never reach. This is mechanism M4 (density of ℚ in ℝ) working inside M2.
2. A second proof: BB Corollary 1.2(5) says that no algorithm decides whether a smooth projective variety over ℚ has a rational point. A rational point of projective space can be scaled so that max |x_i| = 1, which is the box condition plus ∏(x_i² − 1) = 0.
3. Height instead of absolute value. If "bounded" means bounded height, the rational side is finite by Northcott and the problem is decidable. The preimages produced by φ have unbounded height. So the flip in Theorem A is an artefact of measuring size by the archimedean absolute value. The companion package on the compactness flip treats this systematically.

---

## 2. Piecewise-affine reachability: what is true in each dimension

**Problem.** PAM reachability: given a piecewise-affine map f with finitely many pieces, a start point x₀ and a target y, does f^n(x₀) = y for some n ≥ 0?

**Theorem B (unbounded integer PAMs in dimension one).** Let f : ℤ → ℤ be given by a partition of ℤ into finitely many intervals I_1,…,I_k (some unbounded) and rationals a_j, b_j with f(x) = a_j x + b_j on I_j ∩ ℤ, f(ℤ) ⊆ ℤ. Then reachability for f is decidable, uniformly in the data.

*Proof.* On an unbounded piece, consecutive integers x, x+1 give a_j = f(x+1) − f(x) ∈ ℤ, and then b_j ∈ ℤ. Choose N such that every bounded piece lies in [−N, N]. Then f(x) = a₊x + b₊ for x > N and f(x) = a₋x + b₋ for x < −N, with a_±, b_± ∈ ℤ. (If one piece is all of ℤ, take a₊ = a₋ and b₊ = b₋.) Put β := max(|b₊|, |b₋|, |a₋b₊ + b₋|, |a₊b₋ + b₊|), M := N + β, and K := M + 2β + |y| + |x₀| + 1.

*Step 1: the outer dynamics.* For x > M: if a₊ ≥ 1 then f(x) ≥ x − |b₊| > N, so f(x) stays on the right. If a₊ = 0 then f(x) = b₊. If a₊ ≤ −1 then f(x) ≤ −x + |b₊| < −N, so f(x) is on the left. The left side behaves symmetrically. For |x| > M with a ≠ 0 on its side, |f(x)| ≥ |x| − β.

*Step 2: the escape certificate.* Call a point x with |x| > K *escaping* if one of the following holds. Write s for the side of x and a_s, b_s for its data.
- a_s ≥ 2;
- a_s = 1 and b_s points outward (b₊ > 0 on the right, b₋ < 0 on the left);
- a_s ≤ −1, the other side s′ has a_{s′} ≤ −1, and the two-step map f²(x) = A x + B on side s (A = a₊a₋ ≥ 1, |B| ≤ β) has A ≥ 2, or A = 1 with B pointing outward.

If x is escaping, then along the orbit the absolute value is strictly increasing along the relevant subsequence (every step in the first two clauses, every second step in the third, since |Ax + B| ≥ 2|x| − β > |x|). Every intermediate point has absolute value at least the previous one minus β, which is more than K − β > |y|. So the orbit never again meets [−|y|, |y|], and in particular never hits y. In the remaining patterns the orbit from a point x with |x| > K does one of the following: (a_s = 0) it jumps to the constant b_s; (a_s = 1 with b_s = 0, or A = 1 with B = 0) it is a fixed point or a 2-cycle, detected as a repeated value; (a_s = 1 or A = 1 with inward drift) it reaches [−K, K] after at most |x| steps; (a_s ≤ −1 and a_{s′} ≥ 1) it moves in one step to the other side, where the same case analysis applies to the new point, which is either escaping, or inside [−K, K], or in one of the returning patterns.

*Step 3: the algorithm.* Iterate f from x₀. Stop with YES if y appears. Stop with NO if a value repeats (the orbit is then eventually periodic and has been seen in full), or if the current point is escaping. Termination: the points of [−K, K] are finitely many, so before a repeat the orbit visits [−K, K] at most 2K+1 times. Each excursion outside [−K, K] starts from a point of absolute value at most max_{|x|≤K}|f(x)|. It ends after finitely many steps by Step 2, either with an escape certificate or with a return. ∎

**What this shows about example (1).** The full PAM picture, with sources:

| setting | status | source |
|---|---|---|
| ℚ ∩ [0,1)², rational data, polyhedral pieces | U | Koiran–Cosnard–Garzon 1994, Thm 3.1, as quoted in Ghahremani–Kelmendi–Ouaknine, arXiv 2301.09752, intro (opened) |
| ℚ ∩ [0,1), rational data, interval pieces | **open**, even with 2 intervals | arXiv 2301.09752, intro (opened) |
| same, injective, 2 intervals | D | arXiv 2301.09752, Thm 1.1 (opened) |
| same, complete, 2 intervals | D | Bournez–Kurganskyy–Potapov, as quoted in arXiv 2301.09752 (opened) |
| ℤ ∩ any box, any dimension | D (finite) | trivial |
| ℤ, dimension 1, interval pieces, unbounded | D | Theorem B |
| ℤ, dimension 1, residue-class pieces (generalized Collatz) | U | Conway 1972 (not opened) |
| ℤ², polyhedral pieces, unbounded | U | two-counter Minsky machines: the zero tests are polyhedral pieces (classical) |
| purely affine maps, any dimension, over ℚ | D (orbit problem) | Kannan–Lipton, as quoted in arXiv 2301.09752 (opened) |

So "undecidable over ℚ for d = 1 or 2" is right for d = 2 and unsupported for d = 1, where the problem is a well-known open question. On the ℤ side, the box makes everything finite, and without the box ℤ² is already undecidable. The flip in (1) is the compactness flip (M2) and nothing more. In dimension one it is a comparison between a decidable problem (Theorem B) and an open one.

The congruence-piece row is the one place where divisibility (M3) makes ℤ *harder*. Residue classes mod m have no counterpart on ℚ, and they are what Conway's construction uses.

---

## 3. Rank-one matrix groups: equations over ℤ versus ℚ

**Lemma C.** Let K be an infinite field and G one of the following:
- the affine group Aff(K) = {(α β; 0 1)};
- the Borel subgroup B(K) of upper triangular matrices in GL₂(K);
- GL₂(K);
- and, if char K ≠ 2, also B₁(K) = B(K) ∩ SL₂(K) and SL₂(K).

Then (K, +, ·, 0, 1) is e-interpretable in G with two constants, by conjunctions of equations (no disjunctions, no inequations). Hence H10(K) ≤_m DP(G(K)), where DP denotes systems of equations with constants. For K = ℚ, DP(G(ℚ)) ≡_m H10(ℚ) is Σ⁰₁-complete.

*Proof.* Write u(a) = (1 a; 0 1). Fix δ ∈ K^× with δ ≠ 1, and in the SL₂ cases δ = t₀² with t₀² ≠ 1. Let d be diagonal with ratio of diagonal entries δ: d = diag(δ, 1) for Aff, B, GL₂, and d = diag(t₀, t₀⁻¹) for B₁, SL₂.
- Centraliser of u(1): a matrix commuting with u(1) = I + E₁₂ has the form (p q; 0 p) = p·u(q/p). So C_G(u(1)) = {λu(b)} ∩ G.
- U is definable: [d, λu(b)] = d λu(b) d⁻¹ (λu(b))⁻¹ = u(δb)u(−b) = u((δ−1)b). Since δ − 1 ≠ 0, U = {u(a)} = {[d, y] : y ∈ C_G(u(1))}.
- Torus: d has distinct eigenvalues, so C_G(d) = T is the diagonal subgroup of G. For h = diag(t₁, t₂) ∈ T, h u(a) h⁻¹ = u((t₁/t₂)a). The set of ratios is D = K^× for Aff, B, GL₂, and D = (K^×)² for B₁, SL₂.
- Multiplication: z = xy holds iff there exist h₁, h₂ ∈ T with

  h_i u(1) h_i⁻¹ = u(σ_i),  u(x) = u(σ₁)u(σ₂)⁻¹,  h_i u(y) h_i⁻¹ = u(w_i),  u(z) = u(w₁)u(w₂)⁻¹.

  *Soundness:* σ_i ∈ D, w_i = σ_i y, so z = (σ₁ − σ₂)y = xy.
  *Completeness:* we need x = σ₁ − σ₂ with σ_i ∈ D. For D = K^×, take σ₂ = a and σ₁ = x + a with a ∉ {0, −x}. For D = squares (char ≠ 2), use x = ((x+m²)/2m)² − ((x−m²)/2m)² with m ∈ K^×, m² ∉ {x, −x}, which excludes at most four values of m.

Membership in U, in T and in the centraliser are equations with the constants u(1) and d. Addition in K is multiplication in U. So every positive-existential sentence of the field is translated into a system of equations in G. The converse reduction for K = ℚ writes matrix entries as rational unknowns. Undecidability follows from BB. ∎

*The integer side.* Aff(ℤ) = ℤ ⋊ {±1} and B(ℤ), B₁(ℤ) are virtually ℤ. Finitely generated virtually abelian groups have decidable first-order theory (Ershov–Romanovskii–Noskov, as quoted in Kharlampovich–López–Myasnikov, arXiv 1903.10068, intro; opened). SL₂(ℤ) and GL₂(ℤ) are virtually free, so systems of equations with rational constraints are decidable (Dahmani–Guirardel; Diekert–Elder, arXiv 1701.03297, abstract opened: PSPACE). So every group in Lemma C gives a ℤ-D / ℚ-U flip.

*Where the proof breaks between ℤ and ℚ.* It needs D − D = K, i.e. every element is a difference of two dilation factors. Over ℤ[1/p] the dilation factors are the S-units ±p^k, and ±p^a ± p^b does not cover ℤ[1/p]. This is exactly the open cell: the Diophantine problem of BS(1,p), a subgroup of index 2 in Aff(ℤ[1/p]), is open. Kharlampovich–López–Myasnikov, arXiv 1903.10068 v3 abstract, withdraw the earlier claim for systems with constants ("this proof, unfortunately, has a gap") and keep quadratic and coefficient-free equations. Gray–Levine, arXiv 2607.24189, intro, say it "remains open in general". The general form of this law, for linear algebraic groups and intermediate rings, is the companion package UnitDilationLaw. Lemma C is included here only so that the catalogue entries are self-contained.

*Not covered by the higher-rank literature.* Bunina–Myasnikov–Plotkin (Chevalley groups) and Voronetsky (arXiv 2504.14364, intro, opened) need isotropic rank at least 2. Myasnikov–Sohrabi (GL_n, SL_n, T_n, UT_n) need n ≥ 3. In those higher-rank cases both ℤ and ℚ are undecidable, so there is no flip. The flip lives exactly in rank one, where the integral lattice is virtually free.

---

## 4. Reverse flips: what survives Bhargava–Burungale

**Proposition D (no reverse flip for full Diophantine problems).** Let M(R) be a structure that is positive-existentially interpretable in the ring R, uniformly for R ∈ {ℤ, ℚ}, and such that M(ℚ) pe-interprets M(ℤ) after relativising to the Diophantine definition of ℤ. Then the pe-theory of M(ℤ) many-one reduces to the pe-theory of M(ℚ). In particular H10(ℤ) ≤_m H10(ℚ). Every reverse flip ("ℚ decidable, ℤ undecidable") among problems of the form "pe-sentences of the ring" has collapsed.

*Proof.* By BB there is f ∈ ℤ[X, W₁,…,W_m] of degree at most 4 with ℤ = {q ∈ ℚ : ∃w f(q, w) = 0}. Replace each integer unknown x of a system over ℤ by a rational unknown together with fresh unknowns w_x and the equation f(x, w_x) = 0. ∎

Hence the reverse flips that remain are confined to **fragments that cannot absorb the BB definition**: linear problems, single equations of low degree, and bounded numbers of variables. The standard ones are:

| problem | ℤ | ℚ | mechanism | status |
|---|---|---|---|---|
| linear programming vs integer linear programming | NP-complete | P (Khachiyan) | convexity / M3 | classical, survives |
| ax² + by = c, binary input | NP-complete (Manders–Adleman 1978, not opened) | P (solve for y) | M3 (divisibility trivial over ℚ) | survives |
| H10 (systems) | U (MRDP) | U | — | was the main reverse candidate (ℚ open); collapsed by BB |
| Mazur's topology conjecture (would have made ℚ-Diophantine sets topologically tame) | — | refuted | — | BB, remark after Cor. 1.2 (opened): V(ℚ) projecting onto ℤ has infinitely many components |
| generalized Collatz / residue-class maps | U (Conway) | no counterpart | M3 makes ℤ harder | survives as a "ℤ harder" phenomenon, not a ℚ-decidable one |
| single quadratic equation, many variables | D (Siegel; not opened) | D (Hasse–Minkowski) | — | no flip |

---

## 5. Vetting arguments for outside examples (3) and (4)

**(3) (ℝ, +, <, ℤ) versus (ℝ, +, <, ℚ).** Both are decidable, so the claimed flip is false.
- (ℝ, <, +, ℤ) is decidable: Skolem, Weispfenning, Miller, Boigelot–Rassart–Wolper, as stated in Hieronymi, arXiv 1505.08055, first paragraph (opened).
- (ℝ, <, +, ℚ) is a *dense pair*. T = DOAG, the theory of divisible ordered abelian groups, is o-minimal, complete and model complete. So (ℚ, <, +) ≼ (ℝ, <, +), ℚ is dense in ℝ and ℚ ≠ ℝ. By van den Dries (Fund. Math. 157 (1998)) the theory T^d of dense pairs of models of an o-minimal T expanding ordered abelian groups is complete. That result is stated in Hieronymi–Nell, arXiv 1511.00130, §5 "Dense pairs" (opened); the original paper was not opened. T^d is recursively axiomatised (axioms of T for both sorts, the scheme "U ≼ the whole structure", density, properness). A complete recursively axiomatised theory is decidable.
- With multiplication both sides are undecidable: (ℝ, +, ·, ℤ) interprets arithmetic, and so does (ℝ, +, ·, ℚ), since ℤ is definable in the field ℚ (J. Robinson). So there is no flip in either signature.
- An extra data point: Hieronymi, arXiv 1505.08055, Theorem C (opened): ℝ as an ordered K-vector space with a predicate for ℤ is decidable iff K is a quadratic field.

**(4) arXiv 2611.06562.** The paper was opened. Its title is "Mortality Is Undecidable for 2 × 2 Integer Matrices" (Quartz, Shevchenko, De Sterck, Liu, November 2026). It contains nothing on loop termination, rescaling or fractional parts, so the attribution is wrong. For mortality itself, rational and integer entries are equivalent (its Appendix F: clear denominators), so mortality is not a flip. A genuine flip is contained in it, though:
- Line reachability on P¹(ℚ) under a finitely generated matrix semigroup is decidable when the generators lie in SL₂(ℤ) (Potapov–Semukhin, arXiv 1510.03227, Theorem 14; opened).
- It is undecidable for a fixed family of integer matrices of determinant ±p (arXiv 2611.06562, Theorem 3.2; unaudited preprint with a machine-checked companion).
- Projectively, the second family lives in PGL₂(ℤ[1/p]). This is M1: p becomes a unit, and the associated group acts on the p-adic tree. The paper's computing device is the p-adic valuation (a wrong step leaves a factor p in the denominator that nothing removes). That is M3 (denominators) making the ℚ-side *harder*, the one such case found.

Termination of linear loops (no fractional parts) is decidable over ℝ (Tiwari), ℚ and ℤ (Braverman) (not opened; standard). With fractional parts the loop is a piecewise-affine map, which is example (1) again.
