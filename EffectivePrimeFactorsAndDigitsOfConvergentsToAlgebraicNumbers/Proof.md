# Proofs

α is a real algebraic number of degree d ≥ 2 (the interesting case is d ≥ 3), f ∈ Z[X] its primitive minimal polynomial,
‖f‖₁ the sum of the absolute values of its coefficients, p_k/q_k (k ≥ 0) the convergents: gcd(p_k, q_k) = 1, q_k ≥ 1,
|α − p_k/q_k| < 1/(q_k q_{k+1}) ≤ 1/q_k². For a finite set S of primes, [N]_S = ∏_{ℓ∈S} ℓ^{v_ℓ(N)} and |N|_S := ∏_{ℓ∈S} |N|_ℓ = 1/[N]_S.

## 0. The announced statements

**`EffectiveRidout.lean`** (ridoutWith_explicit): for all d ≥ 2, t ≥ 0, every f ∈ Z[X] of degree d irreducible over Q,
every real root α, every finite set S of primes, every x ≠ 0, y > 0 coprime with
C(d,t)·(1 + log‖f‖₁ + Σ_{ℓ∈S} log ℓ) ≤ log y:

  y^{−2−1/(t+1)} < |α − x/y| · ∏_{ℓ∈S} |x|_ℓ |y|_ℓ,

with C(d,t) = ridoutExplicit(d,t) = 2^{A^{16000}}, A = (d+t+2)^{(2d+4)^{24(t+1)²+2}} + 2 (Lean's ^ is right associative).

**`EffectiveSubspace.lean`**: as recalled in the companion package EffectiveMahlerFractionalPartsAndIdealWaring, §0
(number field K, points and forms in K^r, all places of K, exponent r + 1/(t+1) on the relative height, explicit
singleBound, conclusion: a hyperplane through x of height ≤ 4^r (r+1)²(1 + h(L))).

## 1. Theorem 1

Apply the Ridout statement with x = p_k ≠ 0, y = q_k. Since |α − p_k/q_k| < q_k^{−2},

  q_k^{−2−1/(t+1)} < q_k^{−2} · |p_k|_S |q_k|_S = q_k^{−2} / ([p_k]_S [q_k]_S),

i.e. [p_k]_S [q_k]_S < q_k^{1/(t+1)}, whenever log q_k ≥ C(d,t)(1 + log‖f‖₁ + Σ_{ℓ∈S} log ℓ). ∎

## 2. Corollary 2

Let B ≥ 2 and S = {primes ≤ B}; Σ_{ℓ∈S} log ℓ = θ(B) < 1.01624 B (Rosser–Schoenfeld).

*P(q_k).* Take t = 0. If 1.017 B ≤ log q_k / C(d,0) − 1 − log‖f‖₁, the hypothesis of Theorem 1 holds, so
[p_k]_S [q_k]_S < q_k. If every prime factor of q_k were ≤ B then [q_k]_S = q_k and [p_k]_S < 1, impossible since p_k ≠ 0.
Hence P(q_k) > B. Taking B maximal gives P(q_k) > (log q_k / C(d,0) − 1 − log‖f‖₁)/1.017 (when the right side is ≥ 2).

*P(|p_k|).* Take t = 1: [p_k]_S [q_k]_S < q_k^{1/2}. If |p_k| were B-smooth, |p_k| < q_k^{1/2}; but
|p_k| ≥ |α| q_k − 1/q_k ≥ |α| q_k / 2 for q_k ≥ 2/|α|, and |α| q_k / 2 ≥ q_k^{1/2} for q_k ≥ 4/|α|². ∎

## 3. Theorem 3

### 3.1 The claim proved by induction

Fix b ≥ 2, an integer e ≥ 1 with gcd(e, b) = 1, and a constant C₀ ≥ 1. Let 𝒫(h, D) be the set of coprime pairs (p, q),
q ≥ 1, with |qα − p| < C₀/q and e q = Σ_{j=1}^{h} c_j b^{n_j}, 0 ≤ n_1 < … < n_h, c_j ∈ Z, 1 ≤ |c_j| ≤ D.

**Claim.** For every h ≥ 1 and D ≥ 1 there is a computable Q(h, D) with q ≤ Q(h, D) for all (p, q) ∈ 𝒫(h, D). We may and do
take Q nondecreasing in h and D, and set Q(0, D) = 0 (no pair, since eq ≥ 1).

*Applications.* L(q, b) ≤ K means q = Σ_{j ≤ h} D_j b^{n_j}, h ≤ K, digits 1 ≤ D_j ≤ b − 1: use e = 1. DC(q, b) = s gives
(b − 1) q = −d_0 + Σ_{i=1}^{s} (d_{i−1} − d_i) b^{c_i} + d_s b^{n+1} (Bugeaud–Nguyen §2), at most s + 2 nonzero terms with
coefficients bounded by b − 1: use e = b − 1, coprime to b. Convergents have C₀ = 1. For |p_k|: (q_k, p_k) satisfies
|p_k · (1/α) − q_k| < 1/(|α| q_k) ≤ C₀/|p_k| with C₀ = 2 + 2/|α|² (as |p_k| ≤ (|α|+1) q_k), so apply the claim to 1/α.
Hence L(q_k, b), DC(q_k, b), L(|p_k|, b), DC(|p_k|, b) all exceed K once q_k > max_{h ≤ K+2} Q(h, b − 1) (for the
corresponding α, e).

### 3.2 Merging

If two consecutive exponents satisfy n_{j+1} − n_j ≤ G, then c_{j+1} b^{n_{j+1}} + c_j b^{n_j} = c' b^{n_j} with
|c'| ≤ D(b^G + 1). If c' ≠ 0 the pair lies in 𝒫(h − 1, D(b^G + 1)); if c' = 0 it lies in 𝒫(h − 2, D) (or the sum is
empty, impossible). So such pairs have q ≤ Q(h − 1, D(b^G + 1)).

### 3.3 The inductive step

Fix h, D and assume the claim for h − 1 (all D'). Let (p, q) ∈ 𝒫(h, D).

*Step 1 (dominant top term).* Let G₀ = ⌈log_b(2hD)⌉ + 1. If n_h − n_{h−1} ≤ G₀ (h ≥ 2), merge (§3.2). Otherwise
Σ_{j<h} |c_j| b^{n_j} ≤ hD b^{n_{h−1}} ≤ b^{n_h}/2, so b^{n_h}/2 ≤ e q ≤ hD b^{n_h} (also true for h = 1).

*Step 2 (the subspace set-up).* Let K ⊂ C be the Galois closure of Q(α), d_K = [K:Q], r = h + 1, and
x = (p, b^{n_h}, …, b^{n_1}) ∈ Q^r ⊂ K^r. For every infinite place w of K choose an embedding σ_w of K in C defining w;
since K is normal, σ_w(K) = K, so there is a unique L_w ∈ K^r with σ_w(L_w) = (−e, c_h α, …, c_1 α). Then, x being
rational, |L_w(x)|_w = |Σ c_j α b^{n_j} − e p| = e |qα − p| < e C₀ / q. The list of forms is {L_w} ∪ {X_0, …, X_r−1};
at w use (L_w, X_1, …, X_h) (independent: the X_0-coefficient of L_w is −e ≠ 0); at the places v | b (the set T) use the
coordinate forms. h(L) ≤ h(α) + log(eD) + log 2 (all L_w are Galois conjugate).

*Step 3 (hle).* x has integer coordinates and b^{n_j} is a unit outside T, so max_j |x_j|_v = 1 for finite v ∉ T and the
relative height is H(x) = ∏_{v ∈ T ∪ ∞} max_j |x_j|_v^{m_v}. By the product formula, ∏_{v∈T∪∞} |b^{n_j}|_v^{m_v} = 1; finite
|p|_v ≤ 1. Therefore the left side of (hle) is at most (e C₀/q)^{d_K} · H(x)^{−r}. Upper bound: H(x) ≤ max(|p|, b^{n_h})^{d_K}
≤ (c q)^{d_K} with c = |α| + C₀ + 2e (Step 1 gives b^{n_h} ≤ 2eq). Hence LHS ≤ (e C₀ c)^{d_K} H(x)^{−r−1} ≤ H(x)^{−r−1/2}
as soon as H(x) ≥ (e C₀ c)^{2 d_K}: (hle) holds with t = 1.

*Step 4 (height lower bound).* Let ℓ | b. If n_1 = 0, the coordinate x_r = 1 forces max_j |x_j|_v = 1 at v | ℓ. If n_1 ≥ 1
and ℓ | p, then ℓ | Σ c_j b^{n_j} = e q, and ℓ ∤ e, so ℓ | q, contradicting gcd(p, q) = 1. So all finite max-norms are 1
and H(x) = max(|p|, b^{n_h})^{d_K} ≥ (eq/(hD))^{d_K}; the absolute height satisfies h(x) ≥ log(eq/(hD)).

*Step 5 (conclusion of the subspace statement).* If q is larger than an explicit bound (from Step 3 and from (hlt) via
Step 4), the statement gives τ ∈ K^r ∖ {0} with τ·x = 0 and h(τ) ≤ 4^r (r+1)²(1 + h(L)) =: η. The candidates τ (up to
scaling) form a computable finite set (Northcott, K fixed). For a nonzero β ∈ K of height h(β), |β| ≥ e^{−d_K h(β)} under
the fixed embedding, and ratios of coordinates of τ have height ≤ 2η.

*Step 6 (τ₀ = 0).* Σ_j τ_j b^{n_j} = 0. Let j* be the largest index with τ_{j*} ≠ 0; j* is not the only nonzero index.
Then |τ_{j*}| b^{n_{j*}} ≤ h · max_j |τ_j| · b^{n_{j*−1}}, so n_{j*} − n_{j*−1} ≤ G₁ := log_b(h) + 2 d_K η / log b. Merge (§3.2).

*Step 7 (τ₀ ≠ 0).* p = −Σ_j (τ_j/τ_0) b^{n_j}, hence with γ_j := c_j α + e τ_j/τ_0 ∈ K:
|Σ_j γ_j b^{n_j}| = e |qα − p| < e C₀ / q. Not all γ_j vanish (otherwise eqα = ep and α ∈ Q). Let j* be the largest index
with γ_{j*} ≠ 0; h(γ_j) ≤ η' := h(α) + log(2eD) + 2η, so |γ_{j*}| ≥ e^{−d_K η'} and |γ_j| ≤ e^{d_K η'}.
If j* = 1: b^{n_1} < e C₀ e^{d_K η'} / q < 1 once q > e C₀ e^{d_K η'}, impossible. If j* ≥ 2:
|γ_{j*}| b^{n_{j*}} ≤ (h e^{d_K η'} + e C₀) b^{n_{j*−1}}, so n_{j*} − n_{j*−1} ≤ G₂ := log_b(h e^{2 d_K η'} + e C₀ e^{d_K η'}). Merge.

All cases end with q bounded by an explicit expression or by Q(h − 1, D(b^{max(G₀,G₁,G₂)} + 1)). This defines Q(h, D) and
completes the induction. For h = 1 the merging cases do not occur (Step 1 needs no merge; in Step 6 j* would be the only
nonzero index, impossible; in Step 7 j* = 1), so Q(1, D) is explicit. ∎

## 4. Self-check

- Theorem 1 is a direct specialisation; the only care points are x = p_k ≠ 0 and that the Lean product ∏ |x|_ℓ |y|_ℓ is
  1/([x]_S [y]_S).
- Theorem 3 uses rational points with Galois-twisted forms, so the subspace statement over K applies with every
  archimedean place contributing a small form. This is the standard way to derive Roth-type statements from a subspace
  theorem formulated over K (for h = 1 it is Roth's theorem with S-unit denominators).
- η depends on h and D through h(L) and r only; G₁, G₂ are explicit; the recursion depth is ≤ h. The resulting Q(K) is an
  explicit but extremely fast-growing function, so the effective rate L(q_k, b) → ∞ is extremely slow.
- Nothing here addresses Bugeaud–Nguyen's questions (C) and (D).
