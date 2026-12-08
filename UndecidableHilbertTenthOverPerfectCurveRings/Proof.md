# Hilbert's tenth problem over perfect closures of affine curve rings

Status: written proof, not independently audited.

## Notation

p is an odd prime, q a power of p. U is a smooth geometrically integral affine curve over F_q, B = F_q[U] its
coordinate ring, K = Frac(B) (a global function field of genus g), S ≠ ∅ the set of places of K at infinity of U.
B_k = B^{1/p^k}, B^perf = ∪_k B_k, K^perf = ∪_k K^{1/p^k}. For a place P of K we use the same letter for its unique
extension to K^perf; valuations on K^perf take values in Z[1/p]. "Diophantine over R" means definable by a
positive-existential formula with parameters from R.

**Main Theorem.** There is a finite tuple c of elements of B^perf such that the positive-existential theory of
(B^perf; +, ·, 0, 1, c) is undecidable. In particular H10 with parameters over B^perf is undecidable. This covers
F_q[t]^perf (U = A^1).

**Corollary.** Let U be a smooth geometrically integral affine curve over F_p, p odd, with U(F_p) = ∅ and smooth
projective model of genus at least 2. Then the parameter-free Hilbert tenth problem H10_Z(F_p[U]) (integer coefficients,
solutions in F_p[U]) is undecidable.

*Proof of the Corollary.* By the theorem of the package "Pointless curves and perfect closures in Hilbert's tenth
problem" (Theorem 3 there), H10 over F_p[U]^perf with parameters from F_p[U]^perf is many-one reducible to H10_Z(F_p[U]).
The Main Theorem makes the former undecidable. ∎

Example: y² = N((x^p − x)² + 1), N a non-square mod p, genus p − 1 (Example 5 of that package).

## Inputs used as cited

(E) Eisenträger, *Integrality at a prime for global fields and the perfect closure of global fields of characteristic
p > 2*, Theorem 1.2: for a global field k of characteristic p > 2 and a prime 𝔭 of k^perf, {x ∈ k^perf : ord_𝔭 x ≥ 0}
is Diophantine over k^perf.

(D) Daans, *Decidability of polynomial equations over function fields in positive characteristic* (arXiv 2509.02290),
Lemma 4.2: for every g ≥ 0 there is a positive-existential ring formula ψ_g(x, y) such that for every field k of
characteristic p, every function field in one variable F/k of genus ≤ g and f, h ∈ F:
(i) if F ⊨ ψ_g(f, h) then f and h are algebraic over k, or f = h^{p^s} or h = f^{p^s} for some s ∈ N;
(ii) if f = h^{p^s} or h = f^{p^s} for some s ∈ N, then F ⊨ ψ_g(f, h).
In characteristic p ≥ 3 the formula reduces to a conjunction of equations h_j² = Φ_j(x, y) with Φ_j integer polynomials
(either F_j(x)F_j(y) = h_j² or (x − j)(y − j) = h_j²), so every witness is integral over Z[x, y].

(P) Pheidas (1987, Theorem 1, as cited in Daans, proof of Theorem 5.1): the positive-existential theory of
(N; 0, 1, +, |_p) is undecidable, where n |_p m iff m = p^s n for some s ∈ N.

## 1. The Frobenius-orbit relation on B^perf

**Lemma 1.** For f, h ∈ B^perf: B^perf ⊨ ψ_g(f, h) iff either f, h ∈ F_q and K^perf ⊨ ψ_g(f, h), or f, h are
non-constant and f = h^{p^s} for some s ∈ Z.

*Proof.* Each K^{1/p^m} is a function field in one variable over F_q of genus g (Frobenius makes it isomorphic to K), with
constant field F_q. If B^perf ⊨ ψ_g(f, h), the finitely many witnesses lie in some K^{1/p^m}, and (D)(i) applies there.
Conversely, if f = h^{p^s}, s ∈ Z, pick m with f, h ∈ K^{1/p^m}; (D)(ii) gives witnesses in K^{1/p^m}. They satisfy
monic equations over B^perf[f, h] ⊂ B^perf, and B^perf is integrally closed in K^perf (each B_k is integrally closed in
K^{1/p^k}), so they lie in B^perf. Non-constant f cannot be in the Frobenius orbit of a constant. ∎

## 2. A discrete Pell group

**Lemma 2 (choice of d).** There is d ∈ B such that: (a) d has a simple zero at some closed point Q of U; (b) one place
P_0 ∈ S splits in L = K(√d); (c) every other place of S does not split.

*Proof.* Choose g_0 ∈ B with a pole of exact order N at P_0 and no other pole (Riemann–Roch, N large). By Riemann–Roch for
N large, the restriction map from L((2N − 1)P_0 + Σ_{i≥1} P_i) to (B/Q²) ⊕ ⊕_{i≥1}(polar parts of order ≤ 1 at P_i) is
surjective. Choose h in it with h ≡ g_0² − π_Q mod Q² (π_Q a local uniformiser in B) and with a pole of exact order 1
at every P_i, i ≥ 1. Put d = g_0² − h ∈ B. At Q: d ≡ π_Q mod Q², a simple zero. At P_0: d/g_0² = 1 − h/g_0² ≡ 1 mod P_0,
a square in the completion (Hensel, p odd), so P_0 splits. At P_i: v(d) = −1 is odd, so P_i ramifies. ∎

Put R = B[√d] = B ⊕ B√d and G(d) = {(X, Y) ∈ B² : X² − dY² = 1}, a group under
(X_1, Y_1)(X_2, Y_2) = (X_1X_2 + dY_1Y_2, X_1Y_2 + X_2Y_1), identified with {X + Y√d} ⊂ R^×. Let
G_∞ = {(X, Y) ∈ (B^perf)² : X² − dY² = 1} ⊂ (L^perf)^×.

**Lemma 3.** G_∞ = {±1} × ε^Z for some ε of infinite order, with coordinates in some B_{k_0}.

*Proof.* Let P′, P″ be the places of L over P_0 and λ = ord_{P′}: (L^perf)^× → Z[1/p].

Injectivity mod ±1: η ∈ G_∞ is a unit of R ⊗ B^perf (inverse X − Y√d), so it has no zero or pole at finite places. At
P′, P″ we have λ(η) + ord_{P″}(η) = ord_{P_0}(ηη̄) = 0. At the other places of S there is one place above, fixed by
conjugation, so ord(η) = ord(η̄) and their sum is 0. Hence λ(η) = 0 forces a trivial divisor, so η is a constant of
L^perf, i.e. in F_q (L is geometrically integral since d has a simple zero), and η² = ηη̄ = 1 gives η = ±1.

Rank: by the S-unit theorem L has |S| + 1 places at infinity, K has |S|; the norm-one units of the order R have rank
(|S| + 1 − 1) − (|S| − 1) = 1 (orders have finite index in the full unit group). So G(d) = ±ε_0^Z with ε_0 of infinite order.

Discreteness: let π = √d, a uniformiser of L at the place over Q (ramified). For (X, Y) ∈ G(d), X² − 1 = dY² gives
X ≡ ±1 mod Q; replace ε_0 by −ε_0 if needed so that X_{ε_0} ≡ 1. Put c = ord_π(ε_0 − 1) ≥ 1. In a field of
characteristic p, ord_π((1 + x)^m − 1) = ord_π(x) for p ∤ m and (1 + x)^{p^e} − 1 = x^{p^e}; hence
ord_π(ε_0^j − 1) = p^{v_p(j)} c for j ≠ 0.
Now let η ∈ G_∞ ∩ B_k². Frobenius^k maps it to η′ = X′ + Y′ d^{(p^k−1)/2}√d with X′, Y′ ∈ B, i.e. to an element of G(d)
whose Y-coordinate is divisible by d^{(p^k−1)/2}. Then ord_π(Y′√d) ≥ p^k and, from X′² − 1 = dY′², ord_π(X′ ∓ 1) ≥ 2p^k
for the sign with X′ ≡ ±1. So η′ = ±ε_0^j with p^{v_p(j)} c ≥ p^k, i.e. v_p(j) ≥ k − log_p c. Since λ(η) = λ(η′)/p^k =
jλ(ε_0)/p^k, λ(G_∞) ⊂ λ(ε_0)p^{−⌈log_p c⌉}Z, a discrete non-trivial subgroup of Q. With injectivity mod ±1,
G_∞ = ±ε^Z. ∎

Normalise ε so that λ(ε) > 0 and X_ε ≡ 1 mod Q. Write ε^n = (x_n, y_n). Facts:

(F1) For η = ±ε^n: ord_Q(X ∓ 1) ≥ 1 for exactly the sign of η (X² − 1 = dY², and X ± 1 is a Q-unit for the other sign,
p odd). So "X − 1 ∈ 𝔔", with 𝔔 = Q·B^perf = {z : ord_Q z ≥ 1} (finitely generated), selects η ∈ ε^Z.

(F2) x_n is constant iff n = 0 (if X ∈ F_q then dY² ∈ F_q forces Y = 0). x_a = x_b iff a = ±b (x = (η + η^{−1})/2).
x_n^p = x_{pn} (2^p = 2 in F_p).

(F3) ord_Q(y_n) for n = p^e m, p ∤ m, n ≠ 0: since ord_π(η − 1) = min(ord_π(X − 1), 2ord_Q(Y) + 1) with the first even
and larger, ord_π(ε^n − 1) = 2 ord_Q(y_n) + 1. With c_1 = ord_π(ε − 1): ord_Q(y_n) = (p^e c_1 − 1)/2. So p ∤ n iff
ord_Q(y_n) = c_0 := (c_1 − 1)/2, and p | n, n ≠ 0 iff ord_Q(y_n) ≥ (pc_1 − 1)/2 > c_0; y_0 = 0.

## 3. Defining the arithmetic

All formulas below are positive-existential over B^perf with parameters (coefficients of d, ε, generators of the
finitely generated ideals used, and the parameters of (E)).

**(i) n ≠ 0.** Let J = {z ∈ B^perf : ord_Q z ≥ c′} with c′ ∈ Z[1/p], c_0 < c′ ≤ (pc_1 − 1)/2; J is finitely generated
(in B_k it is a power of the prime over Q, and this ideal generates J in every B_j, j ≥ k). Fix h ∈ B^perf with
ord_Q h = c_0. Then ord_Q(Y) ≤ c_0 ⟺ ∃a (aY − h ∈ J): if ord_Q Y ≥ c′ then aY ∈ J forces h ∈ J, false; if
ord_Q Y = c_0, pick a ∈ B^perf approximating the Q-unit h/Y modulo the needed precision (Chinese remainder in some B_k).
By (F3), NZ(η) :≡ ∃η_1 ∈ ε^Z [ord_Q(Y_{η_1}) ≤ c_0 ∧ ψ_g(X_η, X_{η_1})] holds for η = ε^n iff n ≠ 0: for n = p^e m,
p ∤ m, take η_1 = ε^m (x_n = x_m^{p^e}); for n = 0, X_η = 1 is constant and X_{η_1} is not (m ≠ 0), so Lemma 1 fails.

**(ii) b ≠ 0 in B^perf.** b ≠ 0 ⟺ ∃η ∈ ε^Z (NZ(η) ∧ b | Y_η). If b ≠ 0, b ∈ B_k with k ≥ k_0: R_k = B_k ⊕ B_k√d is
finite modulo b and ε is a unit of R_k, so ε^N ≡ 1 mod bR_k for some N ≥ 1, giving b | y_N. If b = 0, b | Y means Y = 0,
so η = 1 and NZ fails.

**(iii) Field formulas.** Every element of L^perf is (a + b√d)/e with a, b, e ∈ B^perf, e ≠ 0. A positive-existential
formula over L^perf with parameters becomes, after clearing denominators and splitting into the basis 1, √d, a
positive-existential formula over B^perf, using (ii) for e ≠ 0.

**(iv) n ≥ 0.** By (E) for the global field L and the prime P′, O_{P′} ∩ L^perf is Diophantine over L^perf, hence by (iii)
the set {η ∈ ε^Z : λ(η) ≥ 0} = {ε^n : n ≥ 0} is Diophantine over B^perf.

**Interpretation of (N; 0, 1, +, |_p).** Represent n ∈ N by ε^n, i.e. by (X, Y) with X² − dY² = 1, X − 1 ∈ 𝔔 and
(iv). Then: n = m ⟺ equal pairs; n = 0 ⟺ (X, Y) = (1, 0); n = 1 ⟺ (X, Y) = ε; n + m = k ⟺ ε^nε^m = ε^k
(polynomial group law); and

n |_p m ⟺ ψ_g(x_m, x_n) ∧ ∃k ≥ 0 (ε^m = ε^nε^k).

Check: n = m = 0: ψ_g(1, 1) holds by (D)(ii), and 0 |_p 0. Exactly one of n, m is 0: one argument constant and the other
not (F2), so Lemma 1 fails; and n |_p m fails. n, m ≥ 1: by Lemma 1 and (F2), ψ_g(x_m, x_n) iff x_m = x_{np^s} or
x_n = x_{mp^s} for some s ≥ 0, iff m = np^s or n = mp^s; with m ≥ n this is m = np^s.

Every positive-existential sentence of (N; 0, 1, +, |_p) is thus effectively translated into a positive-existential
sentence over B^perf with the fixed parameters, true iff the original is true. By (P) the Main Theorem follows. ∎

## 4. What remains open

- The field K^perf (e.g. F_q(t)^perf). Over the field the Pell conic has a non-discrete point group, and integrality at
  all finite places at once is not available; the argument needs the ring. Combined with the field version of the
  pointless-curve equivalence, undecidability over K^perf would make parameter-free H10 over F_p(X) undecidable for
  pointless X of genus ≥ 2.
- Characteristic 2: (E) is stated for p > 2 and the Pell normalisation uses 2 ∈ B^×.
- Pointless curves of genus 0 or 1 (the equivalence with the perfect closure fails there).
- Prior art: we did not find a treatment of H10 over perfect closures of rings of S-integers in function fields.
