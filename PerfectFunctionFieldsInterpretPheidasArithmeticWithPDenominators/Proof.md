# Perfect function fields interpret Pheidas arithmetic with p-power denominators

Status: written proof, not independently audited.

## Setting

p is an odd prime, K a global function field of characteristic p with constant field F_q and genus g, and
K^perf = ∪_m K_m, K_m = K^{1/p^m}, its perfect closure. Fix a place 𝔭 of K and an element t ∈ K that is a uniformiser
at 𝔭 (so t is transcendental over F_q). The place 𝔭 extends uniquely to K^perf; write v for the extended valuation,
normalised so that v(t) = 1. Its value group on K^perf is Z[1/p]. "Diophantine over K^perf" means positive-existentially
definable with finitely many parameters from K^perf.

L_Ph = {0, 1, +, |_p}, where n |_p m means m = p^s n for some s ∈ N. Two L_Ph-structures appear:

- N = (N; 0, 1, +, |_p), the structure of Pheidas;
- M = (Z[1/p]_{≥0}; 0, 1, +, |_p), the same symbols on the non-negative elements of Z[1/p] (still s ∈ N).

## Inputs used as cited

(E) Eisenträger, *Integrality at a prime for global fields and the perfect closure of global fields of characteristic
p > 2* (arXiv math/0310224), Theorem 1.2: for a global field k of characteristic p > 2 and a prime 𝔮 of k^perf, the set
{x ∈ k^perf : ord_𝔮 x ≥ 0} is Diophantine over k^perf. Let O = O_v ∩ K^perf denote this set.

(D) Daans, *Decidability of polynomial equations over function fields in positive characteristic* (arXiv 2509.02290),
Lemma 4.2: for every g ≥ 0 there is a positive-existential ring formula ψ_g(x, y) such that for every field k of
characteristic p, every function field in one variable F/k of genus at most g, and all f, h ∈ F:
(i) if F ⊨ ψ_g(f, h), then f and h are algebraic over k, or f = h^{p^s} or h = f^{p^s} for some s ∈ N;
(ii) if f = h^{p^s} or h = f^{p^s} for some s ∈ N, then F ⊨ ψ_g(f, h).

(P) Pheidas (Proc. AMS 1987), as cited in Daans, proof of Theorem 5.1: the positive-existential L_Ph-theory of N is
undecidable (Pheidas defines multiplication on positive integers existentially from + and |_p).

## 1. The Frobenius relation on K^perf

**Lemma 1.** For f, h ∈ K^perf: K^perf ⊨ ψ_g(f, h) iff either f, h are algebraic over F_q and some K_m containing them
satisfies ψ_g(f, h), or f = h^{p^s} for some s ∈ Z.

*Proof.* Each K_m is isomorphic to K through the p^m-th power map, which maps F_q onto F_q; so K_m is a function field in
one variable over F_q of genus g. If K^perf ⊨ ψ_g(f, h), the finitely many witnesses and f, h lie in some K_m, and
(D)(i) in K_m gives the first alternative or f = h^{p^s} or h = f^{p^s} with s ∈ N. Conversely, if f = h^{p^s} with
s ∈ Z, choose m with f, h ∈ K_m; (D)(ii) in K_m gives witnesses in K_m ⊂ K^perf. ∎

The p-power graph of Daans' Theorem 4.3 and Corollary 4.5 needs an element that is not a p-th power (Corollary 4.5 uses
the largest m such that t is a p^m-th power). In K^perf every element is a p-th power, and Lemma 1 alone only gives the
Frobenius orbit with s ∈ Z. The valuation ring repairs the sign of s.

**Theorem 2 (p-power graph).** Let z_0 = t^{−1} and

Θ(f, h) :≡ ∃u ( ψ_g(u, t) ∧ ψ_g(f, h) ∧ ψ_g(uf, th) ∧ ψ_g(u(f + 1), t(h + 1)) ∧ O(u z_0) ).

Then K^perf ⊨ Θ(f, h) iff f = h^{p^s} for some s ∈ N. In particular {(f, h) : ∃s ∈ N, f = h^{p^s}} is Diophantine over
K^perf.

*Proof.* (⇐) Take u = t^{p^s}. Then u = t^{p^s}, uf = (th)^{p^s} and u(f + 1) = t^{p^s}(h^{p^s} + 1) = (t(h + 1))^{p^s},
so the four ψ_g-atoms hold by Lemma 1, and v(u/t) = p^s − 1 ≥ 0.

(⇒) Since t is transcendental, Lemma 1 applied to ψ_g(u, t) gives u = t^{p^c} for some c ∈ Z. The atom O(u/t) says
p^c − 1 ≥ 0, so c ≥ 0. We show f = h^{p^c}.

Divisors. For x ∈ (K^perf)^× let div(x) be its divisor, a finite formal sum of places of K^perf with coefficients in
Z[1/p]. div is a homomorphism, and div(x) = 0 iff x is algebraic over F_q (x lies in some K_m, where a function without
zeros or poles is constant).

Case A: f and h both algebraic over F_q. If h = 0, then th = 0 is algebraic, so by Lemma 1 uf is algebraic, and since u
is transcendental, f = 0 = h^{p^c}. If h ≠ 0, th is transcendental, so ψ_g(uf, th) gives uf = (th)^{p^l} with l ∈ Z
(an algebraic element is never in the Frobenius orbit of a transcendental one). Taking v: p^c = p^l, so l = c, and then
f = h^{p^c}.

Case B: f, h not both algebraic. By Lemma 1, f = h^{p^k} for some k ∈ Z, and both are transcendental. Consider
ψ_g(uf, th). If uf and th are both algebraic, then h = λ/t and f = μ/u = μ t^{−p^c} with λ, μ constants, and
f = h^{p^k} = λ^{p^k} t^{−p^k}; comparing v gives k = c. Otherwise uf = (th)^{p^l} with l ∈ Z, hence

(p^c − p^l) div(t) = (p^l − p^k) div(h).  (1)

In the same way, since f + 1 = (h + 1)^{p^k}, either the pair u(f + 1), t(h + 1) is algebraic, which gives k = c as
before, or for some l′ ∈ Z

(p^c − p^{l′}) div(t) = (p^{l′} − p^k) div(h + 1).  (2)

If c = l in (1), then (p^l − p^k) div(h) = 0 with div(h) ≠ 0, so k = l = c. Likewise if c = l′ in (2). If c ≠ l and
c ≠ l′, then div(t) ≠ 0 forces p^l ≠ p^k and p^{l′} ≠ p^k, and (1), (2) give div(t) = α div(h) = β div(h + 1) with
α, β ∈ Q^×. Clearing denominators, a div(h) = b div(h + 1) for non-zero integers a, b, so h^a (h + 1)^{−b} = λ is
algebraic over F_q. Then h is a root of the non-zero polynomial X^a − λ(X + 1)^b (or its sign variants after clearing
negative exponents); the only degenerate case a = b, λ = 1 gives (h/(h + 1))^a = 1, again making h algebraic. Either way
h is algebraic, a contradiction. Hence k = c ≥ 0 and f = h^{p^c}. ∎

## 2. Exact interpretation of M

Let φ be a positive-existential L_Ph-sentence; without loss of generality φ = ∃n_1 … n_l χ with χ a conjunction of
unnested atoms. Following the pattern of Daans' Theorem 5.1, define φ* over K^perf by

φ* :≡ ∃x_1, y_1, …, x_l, y_l ( ⋀_i (x_i y_i = 1 ∧ O(x_i)) ∧ χ* ),

with χ* obtained by replacing

- n_i = n_j by O(x_i y_j) ∧ O(x_j y_i);
- n_i = 0 by O(y_i);
- n_i = 1 by O(x_i z_0) ∧ O(y_i t);
- n_i + n_j = n_k by O(x_i x_j y_k) ∧ O(x_k y_i y_j);
- n_i |_p n_j by ∃x̃, ỹ (Θ(x̃, x_i) ∧ x̃ỹ = 1 ∧ O(x̃ y_j) ∧ O(x_j ỹ)).

All parameters (t, z_0, those of O and the constants of ψ_g) are fixed, and φ ↦ φ* is effective.

**Theorem 3.** For every positive-existential L_Ph-sentence φ: K^perf ⊨ φ* iff M ⊨ φ.

*Proof.* (⇒) Given witnesses, put n_i = v(x_i) ∈ Z[1/p]_{≥0} (x_i ≠ 0 and O(x_i)). Each translated atom holds exactly
when the original atom holds for these values: O(x_i y_j) ∧ O(x_j y_i) iff v(x_i) = v(x_j); O(y_i) with O(x_i) iff
v(x_i) = 0; the "= 1" clause iff v(x_i) = v(t) = 1; the addition clause iff v(x_i) + v(x_j) = v(x_k); and in the
|_p clause, Theorem 2 gives x̃ = x_i^{p^s} with s ∈ N, so v(x_j) = v(x̃) = p^s v(x_i). Hence M ⊨ φ.

(⇐) Given n_i ∈ Z[1/p]_{≥0} with M ⊨ χ(n), take x_i = t^{n_i} ∈ K^perf and y_i = t^{−n_i}. Then v(x_i) = n_i, every
O-clause holds because O is exactly the valuation ring of v, and for n_j = p^s n_i (s ∈ N) take x̃ = x_i^{p^s} = x_j,
which satisfies Θ(x̃, x_i) by Theorem 2. ∎

**Corollary 4.** The positive-existential theory of M is many-one reducible to Hilbert's tenth problem with parameters
over K^perf. If it is undecidable, then H10 with parameters over K^perf is undecidable for every global function field K
of odd characteristic (in particular over F_q(t)^perf). Combined with the field case of the theorem on pointless curves
and perfect closures (package "Pointless curves and perfect closures in Hilbert's tenth problem", Theorem 4), it would
make the parameter-free problem H10_Z(F_p(X)) undecidable for every smooth projective curve X over F_p, p odd, with
X(F_p) = ∅ and genus at least 2.

## 3. What M is

**Proposition 5 (scaling).** For a positive-existential L_Ph-sentence φ let φ[1 := e] be φ with the constant 1 replaced
by a new variable e. Then

M ⊨ φ  iff  N ⊨ ∃e (1 |_p e ∧ φ[1 := e]),

i.e. iff φ[1 := p^K] holds in N for some K ∈ N.

*Proof.* The maps x ↦ p^K x preserve 0, +, and |_p in both directions on Z[1/p]_{≥0}. If M ⊨ φ, choose K so that p^K
clears the denominators of all witnesses; their images are natural numbers witnessing φ[1 := p^K]. Conversely, divide
witnesses of φ[1 := p^K] in N by p^K. ∎

So M differs from N exactly in that the unit 1 is only known up to a power of p, and

N ⊨ φ ⟹ M ⊨ φ  (inclusion).

The two theories differ: M ⊨ ∃n (p·n = 1) (n = 1/p), where p·n abbreviates an iterated sum. They also differ on
relations Pheidas-type arguments rely on. For example, in N the formula

E(x, y) :≡ x |_p y ∧ (x + 1) |_p (y + 1)

defines the diagonal y = x. In M it has the extra solutions

x = (p^r − 1) / (p^r (p^d − 1)),  y = p^{r+d} x = p^d (p^r − 1)/(p^d − 1),  for d | r, r ≥ 1

(for instance x = p^{−r}, y = p^r). *Proof:* y = p^s x and y + 1 = p^c(x + 1) give x(p^s − p^c) = p^c − 1. With x ≥ 0,
c = 0 forces x = 0 or s = 0, and c ≥ 1 forces s > c and x = (p^c − 1)/(p^c(p^{s−c} − 1)), which lies in Z[1/p] iff
(p^{s−c} − 1) | (p^c − 1), i.e. (s − c) | c. ∎

**Lemma 6 (integrality).** If x ∈ Z[1/p] and (p^m − 1)x ∈ Z for some m ≥ 1, then x ∈ Z. Consequently the formula

J(x) :≡ ∃y, c, c′ ( (p·x) |_p y ∧ 1 |_p c ∧ 1 |_p c′ ∧ y + c′ = x + c )

defines in M a subset of N, namely {p^f (p^{km} − 1)/(p^m − 1) : f ≥ 0, k ≥ 0, m ≥ 1}.

*Proof.* The denominator of x is a power of p and also divides p^m − 1, which is prime to p. For J: y = p^{m} x with
m ≥ 1, c = p^e, c′ = p^f, so x(p^m − 1) = p^e − p^f, an integer, and x ∈ Z; writing e = f + g, (p^m − 1) | p^f(p^g − 1)
forces m | g. Every such number satisfies J. ∎

Lemma 6 shows that pieces of N with periodic base-p expansions are positive-existentially definable in M, but not all
of N.

**Lemma 7 (exact multiplication by powers of p, p ≥ 5).** In M, and also in N, the formula

R(x, B, C) :≡ 1 |_p B ∧ x |_p C ∧ (x + 1) |_p (C + B) ∧ (x + 2) |_p (C + 2B)

defines {(x, p^b, x p^b) : b ∈ N}.

*Proof.* The triples (x, p^b, xp^b) satisfy R with the same exponent b in all three |_p-atoms. Conversely let B = p^b,
C = p^a x, C + B = p^c(x + 1), C + 2B = p^d(x + 2) with a, b, c, d ∈ N. If x = 0 then C = 0 = xB. Let x > 0. Then

x(p^a − p^c) = p^c − p^b,  x(p^a − p^d) = 2(p^d − p^b).

If a = c, the first equation gives b = a and C = xB; likewise if a = d. Otherwise both brackets on the left are non-zero.
Then c ≠ b and d ≠ b, and eliminating x gives

p^{a+c} + p^{c+d} + p^{a+b} + p^{b+d} = 2p^{a+d} + 2p^{b+c}.

For p ≥ 5 every exponent occurs on either side with total coefficient at most 4 < p, so base-p uniqueness makes the
multisets {a+c, c+d, a+b, b+d} and {a+d, a+d, b+c, b+c} equal. From a + c ∈ {a + d, b + c} we get c = d or a = b. If
a = b, then {c + d, 2a} = {a + d, a + c}, forcing c = a or d = a, both excluded. If c = d, then {2c, a + b} = {a + c, b + c},
and since 2c ≠ a + c, we get 2c = b + c, so b = c, which is excluded. ∎

So M positive-existentially defines x ↦ x(p^m − 1), the repunit multiples x(p^{km} − 1)/(p^m − 1), and divisibility
m | k between exponents of powers of p, exactly as N does. In both structures the remaining step is to link a number c
with its power p^c; in M that link would also define N as {c : ∃C, C = p^c}.

## 4. Status of the question

- The approach of Pheidas, Shlapentokh and Eisenträger needs two Diophantine inputs over a global function field: the
  p-power graph with s ∈ N and integrality at one prime. Over K^perf both are now available (Theorem 2 and (E)).
- The third ingredient, discreteness of the value group, fails: v(K^perf) = Z[1/p]. Theorem 3 shows that this is the
  only loss: the valuation method interprets exactly M, not N.
- Therefore undecidability of H10 with parameters over K^perf follows from either (a) undecidability of the
  positive-existential theory of M, for instance a positive-existential definition of N (or of multiplication) in M, or
  (b) a Diophantine subset D of K^perf with t^N ⊆ D and v(D) ⊆ Z.
- Heuristic for route (b) (not a theorem): local conditions at finitely many places do not see whether v(x) ∈ Z. By
  weak approximation in some K_m, an element x with v(x) = 1/p can be multiplied by a 𝔭-unit so as to meet any
  prescribed congruences at finitely many other places. A global condition is needed, as ψ_g supplies for Frobenius
  orbits.
- Characteristic 2 is not covered, because (E) is stated for p > 2. Daans' parameter-light valuation sandwich
  F_p(t) ∩ O_v ⊆ O ⊆ O_v would give only N ⊨ φ ⟹ K^perf ⊨ φ* ⟹ M ⊨ φ, the same gap.

We found no prior treatment of Hilbert's tenth problem over perfect closures of global function fields beyond
Eisenträger's integrality result.
