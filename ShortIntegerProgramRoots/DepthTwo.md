# Part 4. Computed divisors, high degree, depth two

**Status.** Informal proofs written out in full and checked by hand by the author only. Nothing here is machine-checked. No open separation is claimed.

## 0. Conventions

Inputs are x ∈ {0,1}^n. A THR gate is [w·x ≥ t] with w ∈ Z^n, t ∈ Z of n^{O(1)} bits. A MAJ gate is a THR gate with |w_i|, |t| ≤ n^{O(1)}. THR∘THR means a THR top gate over K bottom THR gates; MAJ∘MAJ, THR∘MAJ, MAJ∘THR are the obvious variants. The top gate reads only bottom gates; this costs nothing, since x_i = [x_i ≥ 1] is a gate. A negative top weight v_l·g_l is rewritten as v_l + |v_l|·(1 − g_l), and 1 − g_l = [−w_l·x ≥ −t_l + 1] is again a gate of the same weight. So we may assume v_l ≥ 0 whenever that helps.

*Spread input* with base B = 2^b: X = Σ_{i<n} x_i B^i. *Binary input*: x = Σ x_i 2^i. Both are linear forms in the bits with n^{O(1)}-bit coefficients. This is used in §2.

Lemma 6 of BoundedIntegerOperations (evaluation by one division by Y − X) and the CRT coding are used as in that file.

## 1. The single-linear-form normal form of THR∘THR

**Theorem 1.** (a) Let f = [Σ_{l≤K} v_l g_l ≥ θ] with g_l = [w_l·x ≥ t_l], and let R > ‖w_l‖₁ + |t_l| for all l. Let d_1,…,d_K be pairwise coprime integers with d_l ≥ 2R, and D = ∏d_l. Then there are α ∈ [0,D)^n and β ∈ [0,D) such that for all x and l

 g_l(x) = [ (α·x + β) mod d_l ≥ R ],

so f(x) = [Σ_l v_l·[(α·x+β) mod d_l ≥ R] ≥ θ].

(b) Conversely, let d_l ≥ 1 be arbitrary (not necessarily coprime), 0 ≤ t_l ≤ d_l, α ∈ Z^n, β ∈ Z. Then f(x) = [Σ_l v_l·[(α·x+β) mod d_l ≥ t_l] ≥ θ] is a THR∘THR circuit with at most 2(n+2)K bottom gates. The bottom weights are < max d_l and the top weights are ±v_l.

(c) Floor-sum form. For 0 ≤ t ≤ d, [z mod d ≥ t] = ⌊(z + d − t)/d⌋ − ⌊z/d⌋. Hence

 f(x) = [F(α·x + β) ≥ θ], F(z) = Σ_l v_l (⌊(z + d_l − t_l)/d_l⌋ − ⌊z/d_l⌋).

*Proof.* (a) By the CRT, choose α_i ≡ w_{l,i} and β ≡ R − t_l modulo d_l, for every l. Then α·x + β ≡ w_l·x − t_l + R (mod d_l). The right side lies in (0, 2R) ⊆ [0, d_l), so it equals the residue. It is ≥ R iff w_l·x ≥ t_l.

(b) The residue depends only on α mod d_l and β mod d_l. Let α' = α mod d_l (componentwise), β' = β mod d_l and L' = α'·x + β'. Then 0 ≤ L' ≤ (n+1)(d_l − 1), and

 [L' mod d_l ≥ t_l] = Σ_{k=0}^{n} ([L' ≥ k d_l + t_l] − [L' ≥ (k+1) d_l]),

because the intervals [kd_l + t_l, (k+1)d_l) are disjoint and L' lies in at most one of them. Each bracket is a THR gate with weights α'_i < d_l. Multiply by v_l and sum.

(c) Write z = qd + r with 0 ≤ r < d. Then ⌊(z + d − t)/d⌋ = q + ⌊(r + d − t)/d⌋, and 0 ≤ r + d − t < 2d. ∎

**Corollary 1 (parameter dictionary).** Up to polynomial size, with n preserved and K ↦ K in one direction and K ↦ 2(n+2)K in the other:
- THR∘THR: moduli d_l and amplitudes v_l of n^{O(1)} bits;
- THR∘MAJ: d_l ≤ n^{O(1)};
- MAJ∘THR: v_l ≤ n^{O(1)};
- MAJ∘MAJ: both polynomially bounded.

In (a), MAJ bottom gates allow d_l to be the first K primes ≥ 2R, which are polynomial.

**Corollary 2 (the first open root problem, in its cleanest form).** SAT for polynomial-size THR∘THR has a nontrivial algorithm if and only if the following does, with the same n and polynomially related K:

> **CRT-profile subset sum.** Given integers α_1,…,α_n, β, pairwise coprime moduli d_1,…,d_K, one R with d_l ≥ 2R, integer weights v_l and θ: is there I ⊆ [n] with Σ_l v_l·[(β + Σ_{i∈I} α_i) mod d_l ≥ R] ≥ θ?

Equivalently: does some subset sum z satisfy F(z) ≥ θ, where F is a sum of K square waves ⌊(z+d_l−R)/d_l⌋ − ⌊z/d_l⌋ with coprime periods? With an AND top gate, this asks for a subset sum lying in a "Chinese-remainder box" ∏_l [R, d_l) ⊆ Z/D. As an integer program it is a 0/1 ILP; with a THR top it is a maximum feasible subsystem. In CRT coordinates Z/D ≅ ∏ Z/d_l it is literally the original circuit. So **the integer coding adds no structure beyond a change of coordinates.** This is the precise sense in which "integer tools" act on THR∘THR.

Not found in a quick literature search (one web query plus the papers listed in §8). The construction is elementary, so we claim no novelty.

## 2. Linear-floor programs: division depth = threshold depth, exactly

A *linear-floor (LF) program* is a straight-line program over the bits (or over binary or spread input, which are linear forms in the bits). It uses +, −, multiplication by an integer constant, and ⌊·/d⌋ for a positive integer constant d. All constants have n^{O(1)} bits. Its *floor depth* is the largest number of floors on a path, and f is the number of floors. Let THR_j denote polynomial-size threshold circuits of depth j; depth-0 gates are the input bits.

**Theorem 2.** Let P be an LF program with f floors and floor depth j.
(a) Its value is V(x) = c₀ + Σ_g c_g·g(x), an integer combination of the gates of a depth-j threshold circuit with at most (f+1)^j (n+1) gates (inputs included) and weights of n^{O(1)} bits.
(b) Consequently [P(x) ≥ 0] ∈ THR_{j+1}. If P is {0,1}-valued, then P ∈ SUM∘THR_j: an exact integer combination of depth-j gates.
(c) Conversely, every depth-j threshold circuit is an LF program of floor depth j computing its output bit exactly.
(d) So SIGN(LF_1) = THR∘THR and BOOL(LF_1) = SUM∘THR with integer coefficients. More generally SIGN(LF_j) = THR_{j+1} and BOOL(LF_j) = SUM∘THR_j.

*Proof.* (a) We go by induction along the program, keeping a representation u = c₀ + Σ_{g∈G} c_g g for every value. The operations +, − and multiplication by a constant act on representations and add no gates. For a floor ⌊u/d⌋, write c_g = d q_g + r_g and c₀ = d q₀ + r₀ with 0 ≤ r < d. Put u' = r₀ + Σ r_g g. Then 0 ≤ u' ≤ (d−1)(1 + |supp u|), and

 ⌊u/d⌋ = q₀ + Σ q_g g + ⌊u'/d⌋, ⌊u'/d⌋ = Σ_{k=1}^{|supp u|} [Σ r_g g ≥ kd − r₀].

The new gates read gates of depth ≤ (floor depth of u), and their weights r_g < d. Let N_i be the number of gates after all floors of floor depth ≤ i, with N_0 = n. A floor at floor depth i+1 adds at most N_i gates, so N_{i+1} ≤ N_i + f·(N_i + 1), and N_j ≤ (f+1)^j(n+1).

(b) [c₀ + Σc_g g ≥ 0] is one THR gate on top. If V ∈ {0,1}, then V itself is the combination.

(c) Let g = [V ≥ t] where V is a combination of lower gates and |V − t| < M. Then g = ⌊(V − t + M)/M⌋.

(d) "⊇" for SIGN(LF_1): apply (c) to the bottom layer of a THR∘THR circuit; the top is a sign test. The rest follows from (a)–(c). ∎

**Corollary 3 (known lower bounds, translated; f counts floors only).**
- Kane–Williams 2016: Andreev's function (linear time) is not computed by THR∘THR with o(n^{3/2}/log³n) gates, even on a 1/2+ε fraction of inputs. So every sign-test LF program of floor depth 1 computing it needs f = Ω(n^{1/2}/log³n) floors.
- Tamaki 2016: some L ∈ E^NP has no depth-2 SYM/THR circuits with O(n²/log^c n) gates. So it needs f ≥ n/log^{c+O(1)} n floors at floor depth 1.
- Williams 2018 (Theorem 1.1 there): for unbounded ℓ, some function in NTIME[n^{ℓ(n)}] is not a {0,1}-valued LF program of floor depth 1 and polynomial size. For every k, some function in NP is not one with n^{k−2} floors.
- Algorithms: Tamaki's deterministic #SAT counts the accepted inputs of sign-test LF programs of floor depth 1 with f ≤ n/log^{b'} n floors faster than 2^n by a super-polynomial factor. This is a nontrivial SUM algorithm in program language.
- Hajnal et al. 1993 (IP ∉ MAJ∘MAJ) and its consequence IP ∉ MAJ∘THR (via MAJ∘THR = MAJ∘MAJ, Goldmann–Håstad–Razborov) translate via Corollary 1 into: inner product is not a CRT-profile function with polynomial amplitudes v_l. (Cited from memory, not re-read.)

*Remark for Part 3.* An LF program on binary input x < 2^n is a degree-1 bracket polynomial. By Theorem 2, f brackets at nesting depth j give a depth-j threshold circuit over the bits with ≤ (f+1)^j(n+1) gates. Products of two computed quantities are what leave this class; see Theorem 4.

## 3. One computed divisor: THR∘MAJ in 17 operations, nine per layer

**Lemma A (rounded-up readout; a variant of BoundedIntegerOperations Lemma 5).** Let d_1,…,d_K be pairwise coprime, D = ∏d_k, a_k ≥ 0, m > 2C·Σa_k, and d_k > mCK. Put J = Σ_k ⌈a_k d_k/m⌉·D/d_k. If N ≡ c_k (mod d_k) with 0 ≤ c_k ≤ C, then

 Σ_k a_k c_k = ⌊N·(mJ)/D⌋ mod m.

*Proof.* Let R = Σ c_k⌈a_kd_k/m⌉D/d_k. Then NJ ≡ R (mod d_k) for each k, so NJ ≡ R (mod D). Write ⌈a_kd_k/m⌉ = a_kd_k/m + φ_k with 0 ≤ φ_k < 1. Then R/D = Σc_ka_k/m + Σc_kφ_k/d_k < 1/2 + 1/m ≤ 1, so R = NJ mod D. Next, mR/D = Σa_kc_k + mΣc_kφ_k/d_k, and the last term is < mCK/min d_k < 1. So Σa_kc_k = ⌊mR/D⌋. Finally ⌊mR/D⌋ = ⌊(mNJ mod mD)/D⌋ = ⌊mNJ/D⌋ mod m, and Σa_kc_k ≤ CΣa_k < m. ∎

This costs 5 operations (× mJ, ÷ D, then mod m = ÷, ×, −), against 7 for Lemma 5.

**Theorem 3.** Let f be a THR∘MAJ circuit with K bottom gates [w_l·x ≥ t_l], ‖w_l‖₁ + |t_l| < R ≤ n^{O(1)}, and top weights v_l ≥ 0 of n^{O(1)} bits. On spread input X, f is computed by a program of **17 operations**, exactly one of them a division by a non-constant quantity, of the form Y − L(X). All constants have n^{O(1)} bits. More generally, a depth-d circuit THR∘MAJ∘⋯∘MAJ costs **9d − 1** operations with d − 1 computed divisors: 9 per layer, against 14 in BoundedIntegerOperations.

*Proof (d = 2).* Let p_1 < … < p_K be primes > 2R. Choose e with d_l := p_l^e > mK, where m > 2Σv_l, and let D = ∏d_l.

1. By Theorem 1(a) taken modulo the d_l, there are α ∈ [0,D)^n and β with L := α·x + β ≡ s_l := w_l·x − t_l + R (mod d_l), where s_l ∈ [0, 2R). Take B > (n+1)D and A = Σ_i α_i B^{n−1−i}. Then X·A has base-B digits Σ_{i−i'=k−n+1} x_iα_{i'} < nD < B, and the digit at n−1 is α·x. So L = (⌊XA/B^{n−1}⌋ mod B) + β: **6 ops**, and 0 ≤ L ≤ (n+1)D.

2. Let Γ₀ be the Lagrange interpolant of s ↦ [s ≥ R] on {0,…,2R−1}. Its denominators are products of integers < 2R < p_l, hence units mod d_l. Let Γ have coefficients in [0,D), congruent to those of Γ₀ mod every d_l, with Δ = 2R − 1. Take Y > (Δ+1)·D·((n+1)D)^Δ + 2((n+1)D)^{Δ+1} + (n+1)D with **D | Y**, and G = Σγ_iY^i. By BoundedIntegerOperations Lemma 6, T := ⌊G·⌊Y^{Δ+1}/(Y − L)⌋/Y^Δ⌋ = Γ(L) + Y·H with H ∈ N. Hence T ≡ Γ(L) ≡ Γ₀(s_l) = g_l(x) (mod d_l). The final "mod Y" of Lemma 6 is unnecessary because D | Y: **4 ops** (Y − L, ÷, ×G, ÷Y^Δ). This is the only computed divisor.

3. Lemma A with C = 1, a_l = v_l: S = Σv_lg_l = ⌊T·mJ/D⌋ mod m: **5 ops**.

4. Output [S ≥ θ] = ⌊(S + M − θ)/M⌋ with M > Σv_l + |θ|: **2 ops**.

The total is 17. For depth d, each lower layer adds step 2 (4 ops) and a Lemma-A readout into the next CRT code (5 ops). Before the next evaluation that readout uses a_k = Σ_l A_{lk}ε_l as in BoundedIntegerOperations. The total is 6 + 4(d−1) + 5(d−2) + 5 + 2 = 9d − 1. ∎

By Goldmann–Håstad–Razborov (THR ⊆ MAJ∘MAJ; cited from memory), THR∘THR ⊆ THR∘MAJ∘MAJ costs 26 operations with two computed divisors. By Chattopadhyay–Mande (arXiv 1705.02397, abstract read), THR∘THR ⊄ THR∘MAJ at polynomial size. So the proof of Theorem 3 does not extend to THR∘THR: a large-weight bottom layer would need Γ of exponential degree. Whether the class of §4 contains THR∘THR is open (see §4).

## 4. Products, and the exact class of one computed divisor

**Theorem 4 (inner product in five operations).** Arrange 2n input bits on spread input with B = 2^b ≥ 4, B > 2n: x_i at B^i and y_i at B^{2n−1−i}. Then

 IP(x,y) = ⌊X²/(2B^{2n−1})⌋ mod 2,

which is 5 operations (×, ÷, ÷, ×, −). All divisors are constants and there is one squaring.

*Proof.* X = X_x + B^nX_y with X_y = Σy_iB^{n−1−i}. The digits of X² are sums ≤ 2n < B, so there are no carries. Digit 2n−1 receives nothing from X_x² (positions ≤ 2n−2) and nothing from B^{2n}X_y² (positions ≥ 2n). From 2B^nX_xX_y it receives 2Σx_iy_i (i = j). So ⌊X²/B^{2n−1}⌋ = 2·#{i: x_iy_i = 1} + B·(…). Divide by 2 and use 4 | B. ∎

Since IP ∉ MAJ∘MAJ (Hajnal–Maass–Pudlák–Szegedy–Turán 1993) and IP ∉ MAJ∘THR (from the same result with MAJ∘THR = MAJ∘MAJ, Goldmann–Håstad–Razborov; both from memory), and IP ∈ THR∘THR is open, **no dictionary between program size and threshold depth can count divisions only.** One product of two computed quantities already reaches the frontier.

**Definition.** MPTF_Δ is the class of functions x ↦ [P(α·x + β) mod E ≥ t], with P ∈ Z[X] of degree ≤ Δ, α·x + β ≥ 0, and all constants of n^{O(1)} bits: a modular threshold of a polynomial in one linear form.

**Theorem 5.** (a) *One computed divisor = MPTF.* Consider programs of the shape "L = affine digit readout of X; T = ⌊G·⌊Y^{Δ+1}/(Y−L)⌋/Y^Δ⌋; output [T mod E ≥ t]". When (Y, G, max L) satisfy the hypothesis of BoundedIntegerOperations Lemma 6, these compute exactly MPTF_Δ, in 15 operations.
(b) THR∘MAJ with bottom weight sum < R ⊆ MPTF_{2R−1}.
(c) IP ∈ MPTF_2 \ THR∘MAJ, so the inclusion is strict.
(d) MPTF_1 ⊆ THR∘THR with 2n + 4 bottom gates.

*Proof.* (a) Write G = Σγ_iY^i. Under the Lemma 6 hypothesis, G·⌊Y^{Δ+1}/(Y−L)⌋ = Σ_{i,j}γ_iL^jY^{i+Δ−j} has base-Y digits < Y. So T = Σ_{i≥j}γ_iL^jY^{i−j} is an integer polynomial in L of degree ≤ Δ. Conversely, for a given P reduce its coefficients mod E, take Y ≡ 0 mod E, and T ≡ P(L) (mod E). Count: 6 + 4 + 3 (mod E) + 2 (compare) = 15.
(b) In the proof of Theorem 3, [S ≥ θ] ⟺ (mJ·T mod mD) ≥ θD, and mJ·T ≡ mJ·Γ(L) (mod mD) since D | Y. So f = [(mJ·Γ)(L) mod mD ≥ θD], with deg Γ = 2R − 1.
(c) As in Theorem 4: X² mod 4B^{2n−1} = (lower part < B^{2n−1}) + (δ_{2n−1} mod 4)·B^{2n−1}, so IP = [X² mod 4B^{2n−1} ≥ 2B^{2n−1}]. IP has sign rank 2^{Ω(n)} (Forster) and is not in polynomial-size THR∘MAJ (Forster et al.; restated in the Chattopadhyay–Mande abstract).
(d) Theorem 1(b) with K = 1, applied to the linear polynomial reduced mod E. ∎

So the degree of the single polynomial plays the role of the bottom weight (Δ = 2R − 1). The degree is also forced in this encoding: the leading coefficient of Γ₀ is ±C(2R−2, R−1)/(2R−1)!, a unit mod p > 2R. The one-computed-divisor class sits strictly above THR∘MAJ and contains IP at degree 2. Its containment in THR∘THR is unknown; it would put IP in THR∘THR, which is open.

## 5. Attacks with integer tools

**Killed: Coppersmith on the near-constant divisor Y − N'.** In the Lemma 6 regime, Y^{Δ+1} = (Y−L)·Q + L^{Δ+1} with 0 ≤ L^{Δ+1} < Y − L, for **every** admissible L. So "Y − N'(x) nearly divides a fixed number" holds identically and carries no information about roots. All root information is in Γ(L) mod D, i.e. in the residue thresholds of Corollary 2. Separately, Coppersmith's univariate bound |root| < D^{1/Δ} is far below the range (n+1)D of L once Δ ≥ 2.

**Killed: product structure of the root set under CRT.** x ↦ (L mod d_l)_l is affine on Z^n, but {0,1}^n is not a coset, and after Theorem 1 the root set is a threshold of K halfspaces. Meet-in-the-middle gives nothing beyond the dominance formulation below.

**Theorem 6 (few bottom gates, arbitrary weights, arbitrary top).** Let f = g(T_1(x),…,T_K(x)), where T_l are LTFs with n^{O(1)}-bit weights and g: {0,1}^K → {0,1} is any polynomial-time function. #SAT(f) can be computed deterministically in time

 2^K · 2^{n/2} · C(⌈n/2⌉ + 1 + K, K) · poly(n).

For K ≤ n/10 this is O(2^{0.99n}·poly(n)).

*Proof.* Split x = (y,z) into halves of sizes ⌈n/2⌉ and ⌊n/2⌋, and write T_l = [u_l·y + u'_l·z ≥ t_l]. Every x has exactly one pattern σ = (T_l(x))_l, so #SAT = Σ_{σ: g(σ)=1} c_σ. Here c_σ counts the pairs with u'_l·z ≥ t_l − u_l·y when σ_l = 1 and −u'_l·z ≥ −(t_l − u_l·y − 1) when σ_l = 0. So c_σ is a bichromatic dominance count: red points a(y) ∈ Z^K, blue points b(z) ∈ Z^K, count pairs with a ≤ b coordinatewise.

For M points this takes T(M,K) ≤ 2cM·C(log₂M + K, K) by Bentley's divide and conquer. Split at the median of the last coordinate, breaking ties red-before-blue so that equality counts. Cross pairs (red low, blue high) need only K−1 coordinates, so T(M,K) ≤ 2T(M/2,K) + T(M,K−1) + cM, with T(M,0) ≤ cM (product of the two counts). The function φ(h,K) = 2c·C(h+K,K) − c solves φ(h,K) = φ(h−1,K) + φ(h,K−1) + c, with φ(0,K) = φ(h,0) = c.

With M = 2^{⌈n/2⌉+1}, the exponent is n/2 + K + log₂C(n/2+K+1, K). At K = n/10 this is (0.5 + 0.1 + 0.6·H(1/6))n + O(log n) = 0.99n + O(log n), with H(1/6) = 0.650. ∎

*Prior art and value.* Impagliazzo–Paturi–Schneider 2013 handle cn wires. Impagliazzo–Lovett–Paturi–Schneider handle 0/1 ILP with cn constraints (AND top, any c). Tamaki 2016 handles o(n²/polylog) gates with savings 2^{(n²/m)^{Ω(1)}}. Theorem 6 gives exponential savings for linearly many gates with any top function, but only up to n/10 gates. It is elementary and probably folklore. **It yields no new lower bound:** the class is not closed under the poly-size compositions the Williams transfer needs, and Kane–Williams and Tamaki already give stronger lower bounds for such sizes.

## 6. Fine-grained equivalences (no ETH/SETH)

1. THR∘THR-SAT with K bottom gates ≡ CRT-profile subset sum with K moduli (Theorem 1). Both directions keep n; the backward direction maps K to 2(n+2)K.
2. **K = 1 already contains Subset Sum.** For a target T, take d > Σα_i + T, β = d − 1 − T, t = d − 1. Then [(α·x + β) mod d ≥ d−1] ⟺ α·x = T. Conversely, any constant K is solved in 2^{n/2}·n^{O(K)} by Theorem 6. Beating 2^{n/2} at K = 1 would beat Horowitz–Sahni for worst-case Subset Sum, which is open, but "nontrivial" only asks for 2^n/n^{ω(1)}.
3. Max-LIN2 (m equations of any arity, "at least θ satisfied") reduces to MAJ∘MAJ-SAT with ≤ (n+2)m bottom gates: [a·x ≡ b mod 2] = [(a·x + b + 1) mod 2 ≥ 1], then Theorem 1(b) with d = 2. Max-SAT with m clauses is MAJ∘MAJ with m bottom gates. 0/1 ILP with K constraints is AND∘THR ⊆ THR∘THR. So a nontrivial MAJ∘MAJ-SAT algorithm gives nontrivial algorithms for threshold Max-LIN2 and Max-SAT with polynomially many constraints of unbounded width. We know of none (this is not a theorem).
4. MPTF_2-SAT on **binary** input (α = (1,2,…,2^{n−1})) contains bounded quadratic congruence ∃z < 2^n: z² ≡ a (mod b) (Manders–Adleman, NP-complete): take E = b and an interval of length 1 shifted to the top. This is Part 2's one-division problem. The bad case is ω(b) ≥ 2n: then the CRT meet-in-the-middle over root signs costs 2^{ω/2} ≥ 2^n. Left to Part 2.
5. THR∘MAJ_R-SAT ≤ MPTF_{2R−1}-SAT ≤ ROOT(15) on spread input, by Theorems 3 and 5.

## 7. What is not proved; the obstruction

- No nontrivial SAT or gap algorithm for polynomial-size THR∘THR, MAJ∘MAJ or MPTF_2. No new lower bound.
- No converse for Theorem 3 beyond the exact shape of Theorem 5(a). A general O(1)-operation program with one computed divisor and free products is not classified.
- Whether 9 operations per layer is optimal is unknown. Theorem 4 shows that no lower bound on operations can come from counting divisions alone.
- **Exact obstruction.** After Theorem 1 and meet-in-the-middle, THR∘THR-SAT is exactly the following: given N = 2^{n/2} red and N blue points in Z^K, find a pair with Σ_l v_l[a_l ≤ b_l] ≥ θ ("weighted partial dominance"). Here K is polynomial and the points are subset sums of n/2 fixed vectors. Subquadratic algorithms are known only for AND tops with K = O(log N) (vector domination; ILPS), for gate counts n²/polylog (Tamaki), and here for K ≤ n/10 with any top. Nothing is known at K ≥ n with a THR or MAJ top. The integer language does not help, because Theorem 1 is a bijective change of coordinates. Its one genuinely new object is MPTF: a single polynomial of one linear form, reduced mod E. It already contains IP at degree 2, beyond every sign-rank method, so a root algorithm for MPTF_2 is itself a frontier problem.

## 8. Sources

Read in full or at theorem level:
- Tamaki, ECCC TR16-100 (Theorems 1.1 and 1.2 and §4 read).
- Kane–Williams, arXiv 1511.07860 (abstract and introduction).
- Impagliazzo–Paturi–Schneider, arXiv 1212.4548 (abstract and the reduction to vector domination).
- Williams, arXiv 1802.09121 (abstract and Theorem 1.1 restatement).

Abstract only: Alman–Chan–Williams, arXiv 1608.04355; Chattopadhyay–Mande, arXiv 1705.02397 (the source for "GHR: MAJ∘MAJ = MAJ∘THR" and "THR∘THR ⊄ THR∘MAJ"); hexagon 2612.00225 (no THR∘THR content); hexagonmath search "threshold" (nothing on THR∘THR).

From memory, not re-read: Hajnal et al. 1993; Forster et al. 2001; Goldmann–Håstad–Razborov 1992 (THR ⊆ MAJ∘MAJ); Bentley's dominance recursion; Manders–Adleman 1978; Impagliazzo–Lovett–Paturi–Schneider (0/1 ILP).

## Weakest steps

1. The lower-bound inputs used in Theorem 5(c) and Corollary 3 (IP ∉ THR∘MAJ, IP ∉ MAJ∘MAJ/MAJ∘THR, GHR) are cited from memory or from abstracts.
2. Theorem 2(a): the gate count (f+1)^j(n+1) relies on each floor adding at most |supp u| gates. This was checked, but only by hand.
3. Novelty: Theorems 1, 2 and 6 are elementary and plausibly folklore. Only the program-language forms (Theorems 3–5, the per-layer count 9, and the MPTF class with IP at degree 2) are claimed as ours.
