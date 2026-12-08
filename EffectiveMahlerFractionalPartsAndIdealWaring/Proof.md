# Proofs

Notation. ‖x‖ is the distance from x to the nearest integer, {x} the fractional part, rad(n) the product of the
distinct primes dividing n. tower(0, x) = x, tower(h+1, x) = 2^tower(h, x). Throughout, p > q ≥ 2 are coprime integers,
N ≥ 1, m is the integer nearest to (p/q)^N (m ≥ 1 because (p/q)^N > 1), δ = ‖(p/q)^N‖ = |(p/q)^N − m| and
r = p^N − m q^N, so |r| = q^N δ. Since (p/q)^N is not an integer, r ≠ 0. Also m ≤ (p/q)^N + 1/2 ≤ 1.5 (p/q)^N.

## 0. The announced statements used, read exactly

**`AbcInequalityRationals.lean`** (Statement = AbcStatement.AbcInequality): for every n ∈ N, for all natural numbers
a, b > 0 with gcd(a, b) = 1 and c = a + b,

  c ≤ tower(3, 12n + 90) · rad(abc)^{1 + 1/(n+1)}.

**`EffectiveSubspace.lean`** (Statement = exists_hyperplane_of_singleBound). For a number field K, r ≥ 2, a list of
R linear forms L_1, …, L_R ∈ K^r, a finite set T of finite places, and choices fI(w, ·), fF(v, ·) of r linearly
independent forms at each infinite place w and each v ∈ T: if x ∈ K^r ∖ {0} satisfies

  (hle) ∏_w ∏_i (|L_{fI(w,i)}(x)|_w / max_j |x_j|_w)^{m_w} · ∏_{v∈T} ∏_i |L_{fF(v,i)}(x)|_v / max_j |x_j|_v
        ≤ exp(−(r + 1/(t+1)) [K:Q] h(x)),

  (hlt) h(x) > singleBound(r, R, [K:Q], t) · (1 + h(L) + log|D_K| + Σ_{v∈T} log Nv),

then there is y ∈ K^r ∖ {0} with y·x = 0 and h(y) ≤ 4^r (r+1)² (1 + h(L)). Here h is the absolute logarithmic
(projective) height computed from max-norms at all places, h(L) = max_i h(1, L_i), and

  singleBound(r, R, d, t) = 2^{ (16(r+R+1))^{3r+70} · (d+1)^7 (t+1)^6 (⌊log₂((d+1)(t+1))⌋ + 1)^7 }.

## 1. Theorem 1 (from the announced abc inequality)

**Theorem 1.** For every n ≥ 0 and N ≥ 1, with ε = 1/(n+1) and K_n = tower(3, 12n+90),

  ‖(p/q)^N‖ ≥ p^{−εN} / (1.5 · rad(pq) · K_n).

*Proof.* Case r > 0: m q^N + r = p^N. Let g = gcd(m q^N, r). Any common divisor of m q^N and r divides p^N, so g | p^N,
hence gcd(g, q) = 1 and g | m. Put a = m q^N / g, b = r / g, c = p^N / g: positive, a + b = c, and gcd(a, b) = 1. Then

  rad(abc) ≤ rad(q) · (m/g) · (|r|/g) · rad(p) = rad(pq) · m |r| / g²,

because a = (m/g) q^N, b = r/g, c = p^N/g and rad(x) ≤ x for every integer x ≥ 1. The abc inequality gives

  p^N / g ≤ K_n (rad(pq) m |r| / g²)^{1+ε} ≤ K_n (rad(pq) m |r|)^{1+ε} / g,   hence   p^N ≤ K_n (rad(pq) m |r|)^{1+ε}.

Case r < 0: p^N + |r| = m q^N. Now g = gcd(p^N, |r|) divides m q^N, hence (coprimality of p, q) g | m. Put
a = p^N/g, b = |r|/g, c = m q^N/g; the same radical bound holds and c ≥ p^N/g, so again p^N ≤ K_n (rad(pq) m |r|)^{1+ε}.

In both cases, since 1/(1+ε) ≥ 1 − ε and K_n^{1/(1+ε)} ≤ K_n,

  |r| ≥ p^{N(1−ε)} / (K_n · rad(pq) · m) ≥ p^{N(1−ε)} / (K_n · rad(pq) · 1.5 (p/q)^N) = q^N p^{−εN} / (1.5 rad(pq) K_n).

Dividing by q^N gives the claim. ∎

**Proposition 6 (S-unit form).** The same proof with (p^N, q^N) replaced by any coprime u > v ≥ 2 whose primes lie in
S gives ‖u/v‖ ≥ u^{−ε} / (1.5 · ∏_{ℓ∈S} ℓ · K_n): the only inputs were m ≤ 1.5 u/v, coprimality, and that the
primes of u and v lie in S.

## 2. Theorem 2 (from the announced subspace statement, dimension two over Q)

**Theorem 2.** Let t ≥ 0 and SB_t = singleBound(2, 3, 1, t). If ‖(p/q)^N‖ ≤ ¼ p^{−N/(t+1)}, then
N log q ≤ SB_t (1 + log rad(pq)) + log 1.5.

*Proof.* Let g = gcd(p^N, m q^N) = gcd(p^N, m) (coprimality of p, q), and x = (x₁, x₂) = (p^N/g, m q^N/g), a
primitive integer vector, so h(x) = log H with H = max(|x₁|, |x₂|). Apply the statement with K = Q (one real place,
m_∞ = 1, D = 1), r = 2, R = 3, forms L₁ = (1, −1), L₂ = (0, 1), L₃ = (1, 0), T = {primes dividing pq}; at ∞ use
(L₁, L₂), at every v ∈ T use (L₃, L₂). Each pair is linearly independent. h(L) = 0 since every h(1, L_i) = 0.

Left side of (hle). Finite max-norms are 1 (x primitive). At ∞: |x₁ − x₂| |x₂| / H² ≤ (q^N δ / g) / H. For ℓ | q:
|x₁|_ℓ = 1 and ∏_{ℓ|q} |x₂|_ℓ ≤ ∏_{ℓ|q} |q^N|_ℓ = q^{−N}. For ℓ | p: |x₁|_ℓ |x₂|_ℓ ≤ |x₁|_ℓ and
∏_{ℓ|p} |p^N/g|_ℓ = g/p^N (g is a divisor of p^N). Altogether

  LHS ≤ (q^N δ / g) H^{−1} · q^{−N} · g p^{−N} = δ / (H p^N).

Since m q^N ≤ p^N + q^N/2 < 2p^N, H ≤ 2p^N/g ≤ 2p^N. With θ = 1/(t+1), (hle) reads LHS ≤ H^{−2−θ}; it suffices that
δ ≤ p^N H^{−1−θ}, and p^N H^{−1−θ} ≥ p^N (2p^N)^{−1−θ} = 2^{−1−θ} p^{−θN} ≥ ¼ p^{−θN}. So the hypothesis gives (hle).

If (hlt) also held, the statement would give y ≠ 0 with y·x = 0 and h(y) ≤ 4²·3²·1 = 144; in dimension two, x is
then proportional to (y₂, −y₁), so h(x) = h(y) ≤ 144 < SB_t ≤ SB_t (1 + log rad(pq)), contradicting (hlt). Hence (hlt)
fails: h(x) ≤ SB_t (1 + log rad(pq)) (here Σ_{v∈T} log Nv = log rad(pq)). Finally g ≤ m ≤ 1.5 (p/q)^N, so
H ≥ p^N/g ≥ q^N/1.5 and h(x) ≥ N log q − log 1.5. ∎

Size of SB_3: r = 2, R = 3, d = 1, t = 3 gives exponent 96^76 · 2^7 · 4^6 · 4^7 = 96^76 · 2^33 ≈ 2^{533.4}, so
SB_3 ≈ 2^(2^533.4).

## 3. The ideal Waring formula

**Lemma 3.** If ‖(3/2)^k‖ ≥ (3/4)^k then 2^k{(3/2)^k} + ⌊(3/2)^k⌋ ≤ 2^k.

*Proof.* For every real x, {x} ≤ 1 − ‖x‖ (if {x} ≤ 1/2 then {x} = ‖x‖ ≤ 1/2 ≤ 1 − ‖x‖; otherwise {x} = 1 − ‖x‖).
Hence 2^k{(3/2)^k} + ⌊(3/2)^k⌋ ≤ 2^k − 2^k ‖(3/2)^k‖ + (3/2)^k ≤ 2^k − 2^k(3/4)^k + (3/2)^k = 2^k. ∎

**Classical input (cited).** For k ≥ 6, if 2^k{(3/2)^k} + ⌊(3/2)^k⌋ ≤ 2^k then g(k) = 2^k + ⌊(3/2)^k⌋ − 2 (Dickson and
Pillai 1936, completed by Rubugunday 1942 and Niven 1944); k = 4, 5 are known separately (Balasubramanian–Deshouillers–
Dress 1986; Chen 1964); the inequality holds for all k ≤ 471 600 000 (Kubina–Wunderlich 1990).

**Corollary 4.** Take p = 3, q = 2, n = 3 (ε = 1/4, the least n with 3^{−ε} > 3/4) in Theorem 1:
‖(3/2)^k‖ ≥ 3^{−k/4} / (9 K_3), K_3 = tower(3, 126). This is ≥ (3/4)^k as soon as (4 · 3^{−5/4})^k ≥ 9 K_3, i.e. for
k ≥ k₀ := ⌈(log 9 + 2^(2^126) log 2) / log(4 · 3^{−5/4})⌉. Numerically log(4 · 3^{−5/4}) = 0.013035…, so
k₀ ≈ 53.2 · 2^(2^126) < 2^(2^126 + 6). By Lemma 3 and the classical input, the ideal formula holds for all k ≥ k₀ and
for all k ≤ 471 600 000; the open window is 471 600 000 < k < k₀. ∎

(For n ≥ 4 the factor 3^{−ε} improves but K_n grows by a full tower step; n = 3 is optimal within the statement.)

**Corollary 5.** With Theorem 2, t = 3: if k > (SB_3 (1 + log 6) + log 1.5)/log 2 then ‖(3/2)^k‖ > ¼ · 3^{−k/4}, and
¼ · 3^{−k/4} ≥ (3/4)^k once (4 · 3^{−5/4})^k ≥ 4, i.e. k ≥ 107. So the window is 471 600 000 < k ≤ 4.03 · SB_3 <
2^(2^534). This route is independent of the abc statement but its window is much longer than in Corollary 4
(2^(2^534) against 2^(2^126 + 6)). ∎

## 4. Remark 7: why the announced Ridout statement is not the right tool

`EffectiveRidout.lean` asserts, for f ∈ Z[X] of degree d ≥ 2 irreducible over Q, a real root α, a finite set S of
primes and coprime x, y with log y ≥ C(d,t)(1 + log‖f‖₁ + Σ_{ℓ∈S} log ℓ):
y^{−2−ε} < |α − x/y| · ∏_{ℓ∈S} |x|_ℓ |y|_ℓ. In Mahler's problem the number approximated is the integer m, which varies
with N, so no fixed α of degree ≥ 2 is available. Mahler's original argument is the two-dimensional subspace
inequality with the rational form x₁ − x₂, which is exactly what §2 uses. The Ridout statement does give, by the same
computation with y = b^N, ‖b^N α‖ > b^{−εN} effectively for algebraic irrational α of degree ≥ 2 (explicit threshold
log b^N ≥ C(d,t)(1 + log‖f‖₁ + log rad b), after reducing x/b^N and using Liouville to keep the reduced denominator
large).

## 5. Self-check

- Quantifiers: Theorem 1 holds for every N ≥ 1 with no threshold, because the abc statement has none; the constant is
  explicit.
- Coprimality: checked in both sign cases; g divides m in both.
- Theorem 2: x is primitive, so finite max-norms are 1 and h(x) = log max|x_i|; (hle) uses exactly the normalisation
  of the Lean statement (exponent r + 1/(t+1) on the height, places outside T contribute no factor).
- Nothing here addresses k in the window; the ideal Waring theorem is not proved, only reduced to an explicitly bounded
  finite check.
