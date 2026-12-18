# The weak Schur sampling transition for random pure states, and Kronecker-law divergences

Status: informal, for review. Crossover of V. Nwabuisi, hexagon:2612.02414v2 (§6–7), with the repository folder KroneckerLawOfRandomMultipartiteStatesIsNearPlancherel. Conjecture 3′ (exact tripartite joint limit) is open.

Sources. V. Nwabuisi, "All character-table row sums and almost all Kronecker coefficients are in #P", hexagon:2612.02414v2 (cited as [N]). D. Ganz, "Relabeling three-way tables and counting Kronecker coefficients", hexagon:2612.02507 (cited as [G]). Round-one results on the Kronecker law are in the repository folder KroneckerLawOfRandomMultipartiteStatesIsNearPlancherel (cited as [KL1], theorem numbers as there).

## Headline

Take n copies of a Haar-random pure state on C^d ⊗ C^D and run weak Schur sampling on the first factor. Compare the outcome law with the one for the maximally mixed state. If d → ∞, D = o(d³) and n/D → τ, the total variation distance tends to 2Φ(τ/(2√2)) − 1. The log-likelihood ratio is asymptotically N(−τ²/4, τ²/2), with the content sum of the diagram as its only surviving coordinate. So the boundary between "a random state looks maximally mixed" and "it is recognisably pure" sits at n ≍ D, and the transition has the same lognormal shape as the critical long-row transition of [N] Theorem 6.5. For three parties of dimension d this puts the boundary at n ≍ d², which answers [KL1] open question 2 for each local diagram. For fixed d the distance tends to 1 at rate (log n/n)^{(d²−1)/2}.

Two side results. First, KL(K_n ‖ Pl_n^{⊗3}) = (1+o(1))/n², which settles [KL1] question 1 without the third-moment bound that question expected to need. Second, the deterministic version of [KL1] question 4 is false: for a balanced self-conjugate λ, n·TV(P_{λ,μ}, Pl) converges to |β||G|/√(2π), with β = 3(lim Σc²/n² − 1/2). For square shapes β = −1.

## New results

| # | Statement (short) | Status |
|---|---|---|
| 1 | Kerov-type CLT for Schur–Weyl measure at every dimension d = d(n): binom(n,2)^{1/2}(χ^λ(τ)/f_λ − 1/d) ⇒ N(0, 1 − d_∞^{−2}) | PROVED |
| 2 | One-party transition: TV(P^{(1)}_{n,d,D}, Q_{n,d}) → 2Φ(τ/(2√2)) − 1 if d → ∞, D = o(d³), n/D → τ ∈ (0,∞). Limit 0 if τ = 0 and 1 if τ = ∞. Lognormal limit of the likelihood ratio | PROVED |
| 3 | Multipartite consequence. For k = 3 with local dimension d, the law of the local diagrams of n copies of a Haar-random tripartite state is distinguishable from the maximally mixed law iff n/d² → ∞ in each single local diagram. The joint distance is ≥ 2Φ(τ/(2√2)) − 1 when n/d² → τ | PROVED (lower bound and single-diagram threshold); exact joint limit OPEN (Conjecture 3′) |
| 4 | Fixed d: 1 − TV(P_d, Q_d) ≤ C_{d,k}(log n/n)^{(d²−1)/2} for every k ≥ 2 | PROVED (uses the Keyl–Werner large-deviation bound) |
| 5 | KL(K_n^{(k)} ‖ Pl_n^{⊗k}) = (2^{k−3}+o(1)) n^{−2(k−2)}, so KL ~ 1/n² for k = 3 | PROVED |
| 6 | KL along [N] Theorem 6.5: KL(P_{λ,μ} ‖ Pl) → (−log(1−t²) − t²)/2 for t < 1 and → ∞ for t ≥ 1. Similarly χ² → (1−t²)^{−1}e^{−t²} − 1 | PROVED (from [N] Thm 6.5) |
| 7 | Balanced labels. For λ with λ₁, λ′₁ ≤ C√n and μ Plancherel, TV(P_{λ,μ},Pl) equals ½E_ν\|L_λ\| up to O(n^{−3/2}) in L¹(μ). Here L_λ is the part of the spectral expansion supported on the classes (2), (3), (2,2) | PROVED (uses the Féray–Śniady character bound) |
| 8 | Self-conjugate balanced λ: n·TV(P_{λ,μ},Pl) − \|β_λ\|\|X₃(μ)\|/√(2π) → 0 in L¹, with β_λ = n·χ^λ(3-cycle)/f_λ. So E n·TV → \|β\|/π: 1/π for squares, 1/(2π) for staircases. This refutes the guess in [KL1] question 4 | PROVED |

### Notation

- Q_{n,d}(λ) = f_λ s_λ(1^d)/d^n is the Schur–Weyl measure: the law of the diagram from weak Schur sampling of (I/d)^{⊗n}. It is supported on ℓ(λ) ≤ d.
- r_λ(σ) = χ^λ(σ)/f_λ.
- |σ| = n − #cycles(σ) is the transposition length.
- c(b) is the content of a box.
- N = binom(n,2).
- Φ is the standard normal distribution function.
- For a probability density L relative to a base law, TV = E[(1−L)_+], χ² = E L² − 1 and KL = E L log L.

Facts used throughout:

- (F1) E_{Q_{n,d}} r_λ(σ) = d^{−|σ|}. This holds because Σ_λ s_λ(1^d)χ^λ(σ) = p_{type σ}(1^d) = d^{#cyc σ}.
- (F2) For irreducible λ, r_λ(σ)r_λ(σ′) = E_h r_λ(σhσ′h^{−1}), with h uniform in S_n. The class sums act by scalars.
- (F3) Jucys–Murphy elements J_i = Σ_{a<i}(a i). The multiset of contents of λ is the spectrum of (J_1,…,J_n) on S^λ, so Σ_b c(b)^m = Σ_i r_λ(J_i^m) in the linear extension of r_λ to C[S_n]. In particular:
  - Σ_b c(b) = N r_λ(τ);
  - Σ_i J_i² = N·e + C₃, where C₃ is the sum of all 2binom(n,3) three-cycles, so Σ_b c(b)² = N + 2binom(n,3) r_λ(3-cycle).

### Theorem 1 (transposition CLT for Schur–Weyl measures, every d)

Let d = d(n) ∈ [1, ∞], with d = ∞ meaning Plancherel measure, and suppose d → d_∞ ∈ [1,∞]. Under Q_{n,d},

W_n := N^{1/2}(r_λ(τ) − 1/d) ⇒ N(0, 1 − d_∞^{−2}),

with convergence of all moments. Exactly, Var(Σ_b c(b)) = N(1 − d^{−2}).

*Proof.* By (F2) iterated, r_λ(τ)^m = E[r_λ(t_1⋯t_m)], where the t_i are independent uniform transpositions. By (F1), E_Q[r_λ(τ)^S] = E[d^{−|t_S|}] for each S ⊂ [m], where t_S is the ordered product over S. Hence

E_Q[(r − 1/d)^m] = E Σ_{S⊂[m]} (−1/d)^{m−|S|} d^{−|t_S|}.

Fix a realisation and form the overlap graph on [m], with i ~ j when t_i and t_j share a letter. Let K_1,…,K_r be its connected components. Their supports are disjoint, so the t_{S∩K_j} commute and the lengths add. The inner sum therefore factorises as Π_j κ(K_j), where κ(K) = Σ_{S⊂K}(−1/d)^{|K|−|S|}d^{−|t_S|}. Three cases matter:

- A singleton K gives d^{−1} − d^{−1} = 0.
- A pair with t_i = t_j gives 1 − 2d^{−2} + d^{−2} = 1 − d^{−2}.
- A pair sharing exactly one letter has t_it_j a 3-cycle, so it gives d^{−2} − d^{−2} = 0.

In general |κ(K)| ≤ 2^{|K|}.

So only configurations whose components all have size ≥ 2 contribute. For a fixed spanning tree on a block B, revealing transpositions in tree order shows that the probability all tree edges are overlaps is ≤ (4/n)^{|B|−1}. A transposition meets two given letters with probability ≤ 4/n. Hence a partition of [m] into blocks of size ≥ 2 with b blocks has probability ≤ C_m n^{−(m−b)}.

- If some block has size ≥ 3, then b ≤ (m−1)/2 and the contribution is O(n^{−(m+1)/2}).
- A perfect matching contributes only if every pair coincides. Each pair coincides with probability 1/N, the coincidences are independent across pairs up to a factor 1 + O(1/n), and each contributes 1 − d^{−2}.

Hence N^{m/2}E(r−1/d)^m → (m−1)!!(1 − d_∞^{−2})^{m/2} for m even and → 0 for m odd. The normal law is determined by its moments.

For the exact variance:

- E r(τ)² = E d^{−|t_1t_2|} = 1/N + (1 − 1/N)d^{−2}, since both overlapping and disjoint unequal pairs have length 2.
- Hence Var(Σc) = N² Var r = N(1 − d^{−2}). ∎

For d = ∞ this is Kerov's theorem for the transposition coordinate. For d = 1 both sides vanish.

### Theorem 2 (one-party transition)

Let ψ be Haar-random in C^d ⊗ C^D, and let P^{(1)} = P^{(1)}_{n,d,D} be the law of the diagram λ obtained by weak Schur sampling on the first factor of ψ^{⊗n}. Then:

(a) P^{(1)}(λ) = s_λ(1^d)s_λ(1^D)/binom(dD+n−1, n). The density relative to Q_{n,d} is

dP^{(1)}/dQ_{n,d}(λ) = F(λ)/E_Q F, where F(λ) = Π_{b∈λ}(1 + c(b)/D) and E_Q F = Π_{j<n}(1 + j/(dD)).

(b) Suppose n, d → ∞, D = D(n) with n/D → τ ∈ (0,∞), and n = o(d³). Under Q_{n,d},

log(F/E_Q F) ⇒ N(−σ²/2, σ²), σ² = τ²/2.

Consequently TV(P^{(1)}, Q_{n,d}) → 2Φ(τ/(2√2)) − 1 and lim inf KL(P^{(1)} ‖ Q_{n,d}) ≥ τ²/4.

(c) For fixed (d, D), TV(P^{(1)}_{n,d,D}, Q_{n,d}) is non-decreasing in n. Hence, if d → ∞ and D = o(d³):

- if n/D → 0, the distance tends to 0;
- if n/D → ∞, the distance tends to 1.

*Proof.*

(a) The average of (ψψ*)^{⊗n} is the normalised projector onto Sym^n(C^d⊗C^D). By Cauchy's identity, Sym^n(V⊗W) = ⊕_λ S_λV ⊗ S_λW, which gives P^{(1)}. By the hook-content formula, s_λ(1^D) = (f_λ/n!)D^n F(λ). Hence

P^{(1)}/Q = (dD)^n F(λ)/(n! binom(dD+n−1,n)) = F/Π_{j<n}(1 + j/(dD)).

As a check, F = Σ_σ r_λ(σ)D^{−|σ|} and (F1) give E_Q F = Σ_σ (dD)^{−|σ|} = Π_{j<n}(1+j/(dD)).

(b) Put x_b = c(b)/D and θ = dD.

*Fourth moment of contents.* By (F3) and (F1),

E_Q Σ_b c(b)⁴ = Σ_i Σ_{a,b′,c′,e<i} d^{−|(a i)(b′ i)(c′ i)(e i)|}.

Group the tuples by the number of distinct letters among a, b′, c′, e:

- four distinct letters: the product is a 5-cycle, of length 4;
- exactly three distinct letters: the product is never the identity. Write it as [(x₁ i)(x₂ i)][(x₃ i)(x₄ i)], where each bracket is the identity or a 3-cycle through i. Two 3-cycles A, B through i satisfy AB = e only when {x₁,x₂} = {x₃,x₄}, which leaves two distinct letters. So the length is ≥ 2;
- the remaining tuples contribute at most 7i² + i.

Hence E Σc⁴ ≤ n⁵/d⁴ + 2n⁴/d² + 3n³. Therefore

E Σc⁴/D⁴ = O(τ⁴(n/d⁴ + 1/d² + 1/n)) → 0.

In particular max_b |x_b| → 0 in probability, and |x_b| ≤ 1/2 for all b with probability → 1.

*Second moment of contents.* Exactly, E Σc² = N + 2binom(n,3)/d², by (F1), (F3) and E r(3-cycle) = d^{−2}. For the variance, write Σc² − N = 2binom(n,3) r(3-cycle) and use (F2). Then

Var Σc² = (2binom(n,3))²[E d^{−|c c′|} − d^{−4}],

where c is a fixed 3-cycle and c′ is a uniform 3-cycle. Classify c′ by the number of letters it shares with c:

- disjoint, or sharing one letter: |cc′| = 4, so there is no excess over d^{−4};
- sharing two letters (6(n−3) choices): |cc′| = 2;
- c′ = c: the length is 2;
- c′ = c^{−1}: the length is 0.

Hence Var Σc² ≤ 2binom(n,3)(1 + (6n+1)d^{−2}), and Var Σc²/D⁴ = O(n³/D⁴ + n⁴/(d²D⁴)) → 0.

*Expansion.* On the event max|x_b| ≤ 1/2 we have |Σ_b log(1+x_b) − Σx_b + Σx_b²/2| ≤ Σ|x_b|³. Cauchy–Schwarz over boxes and the expectation gives

E Σ|c|³/D³ ≤ (E Σc²)^{1/2}(E Σc⁴)^{1/2}/D³ = O(n^{−1/2}(1 + n/d²)^{3/2}).

This tends to 0 exactly because n = o(d³). Likewise

log E_Q F = Σ_{j<n} log(1+j/θ) = N/θ − (n−1)n(2n−1)/(12θ²) + O(n⁴/θ³),

and n⁴/θ³ = (n/D)³·n/d³ → 0.

Collecting terms, and using E Σc = N/d, so that the first-order means cancel:

log(F/E_QF) = (Σc − EΣc)/D − (Σc² − EΣc²)/(2D²) − [EΣc²/(2D²) − Σ_{j<n} j²/(2θ²)] + o_P(1).

- The second term tends to 0 in L².
- The bracket equals N/(2D²) − n(n−1)/(4d²D²) → τ²/4.
- The first term is (N^{1/2}/D)·W_n. By Theorem 1, with d_∞ = ∞, it converges to N(0, τ²/2).

So log(F/EF) ⇒ N(−τ²/4, τ²/2). Since x ↦ (1−x)_+ is bounded and continuous,

TV = E_Q(1 − F/EF)_+ → E(1 − e^{σG−σ²/2})_+ = Φ(σ/2) − Φ(−σ/2).

The KL bound follows from Fatou's lemma applied to the non-negative function x log x − x + 1.

(c) Let P^{(n+1)}_μ be the S_{n+1}-isotypic projector. On the λ-isotypic block of (C^d)^{⊗(n+1)}, any S_{n+1}-invariant state ω has the form A_λ ⊗ I_{S^λ}. The S_n-isotypic projector of the first n factors acts inside S^λ, so it returns μ ↗ λ with probability f_μ/f_λ. This is independent of ω. The n-copy outcome law is the image of the (n+1)-copy law under this fixed Markov kernel, for both E(ψψ*)^{⊗(n+1)} and (I/d)^{⊗(n+1)}. By the data-processing inequality, TV is non-decreasing in n.

For n/D → ∞, compare with n′ = ⌊τ′D⌋ ≤ n, which satisfies n′ = o(d³), and let τ′ → ∞. For n/D → 0, compare upward with n′ = ⌈τ′D⌉ and let τ′ → 0. ∎

Remark. The statistic driving the limit is Σ_b c(b) = N r_λ(τ). This is the content-sum estimator of Tr ρ² used in spectrum testing. The result is the exact average-case limit for Haar-random states, and the threshold n ≍ D is where the purity excess Tr ρ₁² − 1/d ≈ 1/D becomes visible.

### Corollary 3 (tripartite states)

Let k ≥ 2 and let P_d be the law of the k local diagrams of n copies of a Haar-random pure state in (C^d)^{⊗k} ([KL1] Theorem 2), and let Q_d = Q_{n,d}^{⊗k}. The marginal of P_d on one party is P^{(1)}_{n,d,d^{k−1}}.

For k = 3, put D = d², which is o(d³):

- if n/d² → τ ∈ (0,∞), then lim inf TV(P_d, Q_d) ≥ 2Φ(τ/(2√2)) − 1;
- if n/d² → ∞, then TV(P_d, Q_d) → 1 and so does the distance for each single local diagram;
- if n/d² → 0, each single local diagram is asymptotically indistinguishable.

For k = 2 the same holds with threshold n ≍ d. (The two diagrams are then equal, so P_d is the one-party law.) This answers [KL1] open question 2 at the level of local diagrams: the exponent α asked for there does not exist. In the regime between fixed d and d ≥ n⁴, the distance has a non-degenerate limit exactly on the scale n ≍ d^{k−1} for k ∈ {2, 3}.

*Proof.* Total variation does not increase under marginalisation, so the first two bullets follow from Theorem 2 with D = d². For k = 2 use D = d, which is o(d³). ∎

**Conjecture 3′ (OPEN).** For k = 3 and n/d² → τ, TV(P_d, Q_d) → 2Φ(√3·τ/(2√2)) − 1. That is, the three local log-likelihood ratios become independent.

Evidence. Exactly, dP_d/dQ_d = c_d Σ_{π∈S_n}Π_i r_{λ_i}(π), with c_d = Π_{j<n}(1+j/d³) ([KL1] Theorem 2(c)). Hence

E_{P_d}Π_i r_{λ_i}(σ_i) = E_{π,h} Π_i d^{|π|−|π h_iσ_ih_i^{−1}|},

with π drawn from the Ewens law of parameter d³ (weight ∝ d^{−3|π|}) and independent uniform h_i. So given π, the parties' character statistics are independent. The conditional mean shift of the content sum depends on π essentially through its number of 2-cycles, which concentrates around N/d³. What is missing is the connected-component moment estimate of Theorem 1 carried out with the 2-cycles of π as extra vertices.

### Theorem 4 (fixed local dimension)

Fix d ≥ 2 and k ≥ 2. Then 1 − TV(P_d, Q_d) ≤ C_{d,k}(log n/n)^{(d²−1)/2}. The same bound holds for the single-party law P^{(1)}_{n,d,D} for every fixed D ≥ d.

*Inputs.*

- (KW) The Keyl–Werner large-deviation bound, in the form of Christandl–Mitchison and Hayashi: for a density matrix ρ on C^d with sorted spectrum r, Tr(P_λρ^{⊗n}) ≤ (n+1)^{d(d−1)/2}exp(−n D(λ/n ‖ r)).
- (ZS) The induced-measure eigenvalue density of the reduced state of a Haar-random vector in C^d ⊗ C^D, D ≥ d, is ∝ Δ(x)² Π x_i^{D−d} on the simplex (Życzkowski–Sommers 2001).

*Proof.* Total variation does not increase under marginalisation, so it suffices to treat one party with D = d^{k−1}. Let u be the uniform vector, ε = (K log n/n)^{1/2}, and A = {λ : ‖λ/n − u‖_∞ ≤ ε}. Then 1 − TV = Σ min(P,Q) ≤ P(A) + Q(A^c).

- *The set A^c under Q.* Pinsker's inequality gives D(λ/n ‖ u) ≥ ε²/2 on A^c. There are at most (n+1)^d diagrams, so by (KW), Q(A^c) ≤ (n+1)^{d+d(d−1)/2}n^{−K/2}.
- *The set A under P.* P(A) = E_ψ Σ_{λ∈A} Tr P_λρ₁^{⊗n}.
  - On the event ‖spec ρ₁ − u‖_∞ > 2ε, every λ ∈ A has ‖λ/n − spec ρ₁‖_∞ > ε. So (KW) bounds this part by the same polynomial times n^{−K/2}.
  - The complementary event has probability ≤ C_{d,D}(4ε)^{d(d−1)}(4ε)^{d−1} by (ZS). Here |Δ| ≤ (4ε)^{d(d−1)/2} on the 2ε-box, the factor Π x_i^{D−d} is bounded, and the box has (d−1)-volume ≤ (4ε)^{d−1}.

Take K = 3d². ∎

Remark. For three parties the true exponent of 1 − TV is presumably larger than (d²−1)/2. It is governed by the joint density of the three marginal spectra near the maximally mixed point, which vanishes to an order set by the local growth of Kronecker coefficients near rectangular triples. For example, d = 2 gives bounded coefficients at the centre, with g((m,m)³) = [m even]. This is OPEN.

### Theorem 5 (Kullback–Leibler asymptotics of the Kronecker law)

For every k ≥ 3, KL(K_n^{(k)} ‖ Pl_n^{⊗k}) = (1/2 + o(1))χ² = (2^{k−3} + o(1))n^{−2(k−2)}. In particular KL(K_n ‖ Pl_n^{⊗3}) ~ n^{−2}.

*Proof.* Let x = R_n^{(k)} − 1 ≥ −1 and h(x) = (1+x)log(1+x) − x. Since E x = 0, KL = E h(x). Two elementary bounds:

- For x ≥ 0: x²/(2(1+x/3)) ≤ h(x) ≤ x²/2. The upper bound holds because (x²/2 − h)′ = x − log(1+x) ≥ 0. The lower bound is Bennett's inequality.
- For x = −y ∈ [−1, 0]: (1−y)log(1−y) + y = Σ_{m≥2} y^m/(m(m−1)), so x²/2 ≤ h(x) ≤ x²/2 + |x|³Σ_{m≥3}1/(m(m−1)) = x²/2 + |x|³/2.

Hence |h(x) − x²/2| ≤ x²·min(1, |x|). Put Y_n = n^{k−2}x. By [KL1] Theorem 1(b), Y_n converges in law with convergence of second moments, so Y_n² is uniformly integrable. Also min(1, |Y_n|n^{2−k}) → 0 in probability. Therefore

n^{2(k−2)}|KL − E x²/2| ≤ E[Y_n² min(1, |Y_n| n^{2−k})] → 0.

Finally E x² = χ² = Σ_{ρ≠1}|C_ρ|^{2−k} = (n²/2)^{2−k}(1+o(1)), by [KL1] Theorem 1(a). ∎

### Corollary 6 (information along the long-row transition of [N])

Under the hypotheses of [N] Theorem 6.5, with t = ab:

- for 0 < t < 1: KL(P_{λ,μ} ‖ Pl_n) → v(t)/2 and χ²(P_{λ,μ} ‖ Pl_n) → e^{v(t)} − 1 = e^{−t²}/(1−t²) − 1, where v(t) = −log(1−t²) − t²;
- for t ≥ 1: KL → ∞.

*Proof.* Let D_n be the density. [N] Theorem 6.5 gives D_n ⇒ L = e^{√v Z − v/2} together with convergence of second moments. Hence D_n² is uniformly integrable, and so is D_n log D_n, which is ≤ D_n² for D_n ≥ 1 and bounded otherwise. Then E D_n log D_n → E L log L = v/2 and E D_n² → E L² = e^v.

For t ≥ 1, [N] gives TV → 1. The Bretagnolle–Huber inequality TV ≤ (1 − e^{−KL})^{1/2} forces KL → ∞. ∎

So KL and χ² both blow up continuously as t ↑ 1, like −½log(1−t) and (1−t)^{−1}, while TV jumps to 1 only in the limit t ↑ 1. The same argument applies to [N] Proposition 6.7 with t = c.

### Theorem 7 (balanced labels: the three surviving classes)

Let C > 0 and let λ ⊢ n satisfy λ₁, λ′₁ ≤ C√n. Let μ, ν be independent Plancherel, and put X_ρ(μ) = |C_ρ|^{1/2}r_μ(ρ). Define

L_λ(μ,ν) = Σ_{ρ∈{(2),(3),(2,2)}} r_λ(ρ)X_ρ(μ)X_ρ(ν).

Then E_μ | TV(P_{λ,μ}, Pl_n) − ½E_ν|L_λ(μ,ν)| | ≤ C′n^{−3/2}, with C′ depending only on C.

*Input.*

- (FS) The Féray–Śniady bound, Ann. of Math. 2011: there is a universal a with |r_λ(π)| ≤ [a·max(ℓ(λ)/n, λ₁/n, |π|/n)]^{|π|}.

*Proof.* By [KL1] Lemma A, dP_{λ,μ}/dPl(ν) = R_n(λ,μ,ν) and R_n − 1 = Σ_{ρ≠1} r_λ(ρ)X_ρ(μ)X_ρ(ν). The products X_ρ(μ)X_ρ(ν) are orthonormal under Pl⊗Pl. The classes with |ρ| ≤ 2 are exactly (2), (3), (2,2). So the remainder E = R − 1 − L_λ satisfies

E_{μ,ν}E² = Σ_{|ρ|≥3} r_λ(ρ)².

The number of classes with |ρ| = m is ≤ Σ_{s≤2m}p(s) ≤ e^{C₁√m}. Split by m = |ρ|:

- 3 ≤ m ≤ √n: (FS) gives r² ≤ (aC)^{2m}n^{−m}. The total is O(n^{−3}).
- √n < m ≤ n/(2a): (FS) gives r² ≤ 4^{−m}. The total is e^{−Ω(√n)}.
- m > n/(2a): then s(ρ) ≥ m ≥ n/(2a). Orthogonality gives r_λ(ρ)² ≤ n!/(f_λ²|C_ρ|).
  - All hooks are ≤ 2C√n, so f_λ²/n! ≥ (4C²e)^{−n}.
  - |C_ρ| ≥ (n)_s/s^{s/2} ≥ (√n/e)^s, using z_ρ̄ ≤ s^{s/2} ([KL1] Lemma B).
  - So r² ≤ [(4C²e)^{2a}e/√n]^s. Summed over p(n) classes this is super-polynomially small.

Hence E_μ|TV − ½E_ν|L|| ≤ ½E|E| ≤ ½(E E²)^{1/2} = O(n^{−3/2}). ∎

### Theorem 8 (self-conjugate balanced labels; answer to [KL1] question 4)

In Theorem 7, assume moreover λ = λ′. Put

β_λ = n r_λ(3-cycle) = 3(Σ_b c(b)² − N)/((n−1)(n−2)).

Then

E_μ | n·TV(P_{λ,μ}, Pl_n) − |β_λ||X₃(μ)|/√(2π) | → 0.

Hence if β_λ → β, then n·TV(P_{λ,μ}, Pl_n) ⇒ |β||G|/√(2π) and E_μ[n·TV] → |β|/π. Examples:

- square λ = (m^m): β → −1, so E[n·TV] → 1/π;
- staircase λ = (m, m−1, …, 1): β → −1/2, so E[n·TV] → 1/(2π).

So n·TV → 0 holds iff Σ_b c(b)² = n²/2 + o(n²), which is the Plancherel value. The guess in [KL1] question 4, that self-conjugacy alone gives n·TV → 0, is false. It also fails trivially for non-random μ: for μ = (n), TV = 1 − Pl(λ).

*Proof.* Since λ = λ′, χ^λ(σ) = sgn(σ)χ^λ(σ), so r_λ vanishes on odd classes, in particular on (2). By (F2),

r(τ)² = 1/N + (2(n−2)/N)r(3-cycle) + (binom(n−2,2)/N)r((2,2)).

With r(τ) = 0 this gives r((2,2)) = −[1 + 2(n−2)r(3-cycle)]/binom(n−2,2). By (FS) with m = 2, |r(3-cycle)| ≤ (aC)²/n. So n·r((2,2)) = O(n^{−1}), and its term has L²(Pl⊗Pl) norm O(n^{−1}). Theorem 7 then gives

E_μ|n·TV − (n/2)|r_λ(3)||X₃(μ)|E_ν|X₃(ν)|| = O(n^{−1/2}).

Kerov's central limit theorem (Ivanov–Olshanski 2002) gives X₃ ⇒ N(0,1). Since E X₃² = 1, the family is uniformly integrable, so E_ν|X₃(ν)| → √(2/π). The formula for β is (F3).

*Square.* Σ_{i,j≤m}(j−i)² = m²(m²−1)/6 = n(n−1)/6, so β = −n(n−1)/((n−1)(n−2)) → −1.

*Staircase.* Σc² ~ ∫_{x+y≤m}(x−y)² dx dy = m⁴/12 with n ~ m²/2. So Σc²/n² → 1/3 and β → 3(1/3 − 1/2) = −1/2. ∎

Remark. In the language of [N] (90)–(92), Theorem 8 isolates the single surviving coordinate a₃ = β of the one-distinguished-coordinate expansion for balanced self-conjugate labels. The Mehler/Hermite main term (92) reduces to exp(βx₃ − β²/2) at first order in 1/n.

## What is new relative to the sources

- **Thm 1.** [N] Lemma 6.1 is the Plancherel case (d = ∞), proved by paired cycles. [G] has no probability. We add the Schur–Weyl version for every d(n), with exact variance N(1 − d^{−2}), by a connected-component moment argument.
- **Thm 2.** [N] §6.4 has a lognormal transition in a long-row model; [G] none. We add an exact lognormal transition for weak Schur sampling of random states at n ≍ D, with explicit TV limit and density formula F/EF.
- **Cor 3 / Conj 3′.** [KL1] treated only d ≥ n⁴. We locate the tripartite single-diagram threshold n ≍ d² and give a lower bound on the joint distance.
- **Thm 4.** Not in either source. We show that for fixed d the distance tends to 1 with an explicit rate.
- **Thm 5.** [KL1] gave KL bounds 8π^{−3}n^{−2} ≤ KL ≤ 2n^{−2}. We give the exact constant without third moments.
- **Cor 6.** [N] Theorem 6.5 gives TV only. We add KL and χ² limits and their blow-up at t = 1.
- **Thm 7–8.** [N] §7.1 gives O(n^{−2/3}) density norms for uniform-typical labels. We give the exact first order for balanced labels and refute the [KL1] question-4 guess.

## Errors or gaps found in the sources

- [N] §6.4, Theorem 6.5: the statement asserts total-variation convergence, but its proof treats t ≥ 1 by a finite-mode test only. That suffices for TV → 1. The remark that the transition is "an actual boundary of the tensor-product law" is correct in TV. In KL and χ², however, the blow-up is continuous (Corollary 6), so the boundary is a singularity of information rather than a jump. This is a clarification, not an error.
- [KL1] question 4 was posed with an incorrect expected answer; see Theorem 8.
- No error was found in [N] Lemma 6.4's two-row normalisation (n)₂r(2) = h(h−1) − 2(n−h). It was rechecked from Σc = binom(h,2) − (n−h) for a long first row over a self-conjugate core.

## Enumeration-only data

These are exact sums over all λ with ℓ(λ) ≤ d, in double precision (C++). The prediction is 2Φ(σ_n/2) − 1 with σ_n² = N(1−d^{−2})/D². They are sanity checks, not proofs.

| n | d | D | τ = n/D | TV(P^{(1)}, Q) | prediction |
|---|---|---|---|---|---|
| 40 | 8 | 20 | 2 | 0.4680 | 0.5115 |
| 64 | 8 | 32 | 2 | 0.4680 | 0.5136 |
| 72 | 12 | 36 | 2 | 0.4849 | 0.5159 |
| 100 | 10 | 50 | 2 | 0.4781 | 0.5161 |
| 60 | 20 | 30 | 2 | 0.4986 | 0.5163 |
| 60 | 30 | 30 | 2 | 0.5056 | 0.5166 |
| 80 | 30 | 40 | 2 | 0.5057 | 0.5175 |
| 100 | 10 | 100 | 1 | 0.2612 | 0.2737 |
| 100 | 10 | 25 | 4 | 0.7687 | 0.8385 |

The gap shrinks as d grows at fixed τ (0.043 at d = 8, 0.031 at d = 12, 0.018 at d = 20, 0.011 at d = 30). This is consistent with corrections of order n/d² + 1/d. The total Q-mass was 1 to six digits in every run. The limiting value at τ = 2 is 2Φ(1/√2) − 1 ≈ 0.5205.

## Open questions

1. Conjecture 3′: the joint tripartite limit 2Φ(√3τ/(2√2)) − 1. Also: does TV(P_d, Q_d) → 0 when n = o(d²)? This needs control of the correlation between parties, beyond the marginals.
2. The exponent of 1 − TV(P_d, Q_d) for fixed d and k = 3. It is governed by the local Duistermaat–Heckman density of the three marginal spectra at the maximally mixed point, equivalently by the growth of g(λ,μ,ν) near rectangular triples with d rows.
3. Extend Theorem 2 to k ≥ 4 (D = d^{k−1} ≫ d³). There the expansion in contents fails and the few-row Gaussian (GUE) regime of the Schur–Weyl measure takes over.
4. Theorem 8 for non-balanced self-conjugate λ, for example long hooks, where the Féray–Śniady bound is not small at |ρ| = 2.
5. A moment-polytope reading of [N] Corollary 6.6: does the edge curve φ(t) = t + 1/t give a new family of facets or of tight points for the Kronecker polytope at scale n^{1/2} inside the scale n^{3/4} rows?
