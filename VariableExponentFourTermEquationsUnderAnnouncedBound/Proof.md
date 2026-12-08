# Four-term equations with a variable common exponent: proofs

Throughout, F is a number field of degree d, h is the (projective, logarithmic) Weil height on P^{k}(F), and for a
vector x the height is that of the projective point [x]. "Effective" means: computable from the input (F given by a
minimal polynomial, c by coordinates in a power basis).

## 0. The announced statement, read exactly

`FourTermEquation.lean`, `Arithmetic.PlaneOctic.OffLines`: for every number field F, every N ≥ 7 with N ≠ 8, every
c ∈ F⁴ with all cᵢ ≠ 0 and every x ∈ F⁴ with

  (E)  c₁x₁^N + c₂x₂^N + c₃x₃^N + c₄x₄^N = 0,
  (NT) cᵢxᵢ^N + cⱼxⱼ^N ≠ 0 for all i ≠ j,

one has

  N · h(x) ≤ h(c⁻¹) + A₁ · Σ_{v ∈ Bad(c)} log Nv + A₂(d) · (1 + log|D_F|),

where c⁻¹ = (c₁⁻¹, …, c₄⁻¹), Bad(c) is the set of finite places v at which some cᵢ is not a unit, A₁ = ack(13, 28) and
A₂(d) = ack(13, d + 29). Call the right-hand side B(c, F). It does not depend on N.

Remarks on the reading.
1. Condition (NT) forbids at most one coordinate to vanish: if xᵢ = xⱼ = 0 for i ≠ j then cᵢxᵢ^N + cⱼxⱼ^N = 0. If exactly
   x₄ = 0, (E) is the three-term equation c₁x₁^N + c₂x₂^N + c₃x₃^N = 0 and (NT) says that no two of the three terms cancel
   and that x₁x₂x₃ ≠ 0. So the statement contains a uniform three-term (generalised Fermat) statement.
2. (NT) excludes exactly the lines on the diagonal surface: if cᵢxᵢ^N + cⱼxⱼ^N = 0 then by (E) the complementary pair also
   cancels, and these are the 3N² lines of the Fermat-type surface. Points on the lines exist in abundance over suitable
   fields (for example cᵢ = 1, cⱼ = −1, xᵢ = xⱼ, and similarly for the other pair), so the exclusion is necessary.
3. The height is projective, so it is invariant under x ↦ λx; (E) and (NT) are invariant under x ↦ λx as well. Whether
   the Lean height is normalised by d or not changes B by a factor d and is irrelevant for everything below.

## 1. Height-zero solutions

**Lemma 1 (unconditional).** Let x ∈ F⁴ \ {0}. Then h(x) = 0 iff x = λ·(ζ₁, …, ζ₄) with λ ∈ F^× and each ζᵢ a root of unity
in F or 0. For such x, (E) holds iff Σ cᵢζᵢ^N = 0 (sum over i with ζᵢ ≠ 0), and (NT) holds iff no two-term subsum of
Σ cᵢζᵢ^N vanishes and at most one ζᵢ is 0. Both conditions depend only on N modulo w = |μ(F)|, so the set of admissible N
for a given shape ζ is a union of residue classes mod w, computable by checking N = 0, …, w − 1.

*Proof.* Choose k with x_k ≠ 0 and scale so that x_k = 1. For each i, h(x) ≥ h(1 : xᵢ) = h(xᵢ), because the maximum of
the |x_j|_v over all j dominates max(1, |xᵢ|_v) at every place. So h(x) = 0 forces h(xᵢ) = 0, i.e. xᵢ = 0 or xᵢ a root
of unity (Kronecker). Conversely such vectors have height 0. Then cᵢxᵢ^N = λ^N cᵢζᵢ^N, and λ^N ≠ 0 factors out of (E) and
(NT). Since ζᵢ^w = 1, everything depends on N mod w. ∎

## 2. Positive-height solutions: a finite computable set

**Theorem 2 (CONDITIONAL on `FourTermEquation.lean`).** Fix F and c ∈ (F^×)⁴. The set

  Sol⁺(c) = {(N, [x]) : N ≥ 7, N ≠ 8, x satisfies (E) and (NT), h(x) > 0}

is finite, and an algorithm computes it from (F, c). Together with Lemma 1 this gives an algorithm that decides, for any
Boolean combination of congruence and size conditions on N, whether (E)+(NT) has a solution, and lists all solutions.

*Proof.* Let x be a solution with h(x) > 0, scaled so that some x_k = 1. By the proof of Lemma 1 some coordinate xᵢ is
neither 0 nor a root of unity, and h(x) ≥ h(xᵢ). Effective lower bounds for the height of an algebraic number of degree
≤ d that is not a root of unity are classical: h(α) ≥ η(d) > 0 with η(1) = log 2 and, for d ≥ 2, Voutier's
η(d) = (1/(4d))·(log log d / log d)³ in absolute normalisation (Dobrowolski's theorem gives the same shape with an
inexplicit constant; Voutier made it explicit). The announced bound gives N·η(d) ≤ N·h(x) ≤ B(c, F), so

  7 ≤ N ≤ B(c, F) / η(d).

For each such N the points [x] ∈ P³(F) with h(x) ≤ B(c, F)/N form a finite set (Northcott) that can be listed
effectively (enumerate the finitely many points of bounded height of P³(F), for instance via bounded coordinates in an
integral basis after clearing denominators). Test (E) and (NT) on each. ∎

The uniformity in N is the whole point: for a fixed N, finiteness of the non-trivial points of the surface (E) would
already be a Bombieri–Lang statement, but with N free one also needs N to be bounded, and the announced bound gives that
because B does not grow with N.

**Corollary 2′ (large exponents).** If N > B(c, F)/η(d), every solution of (E)+(NT) has height 0, i.e. is described by
Lemma 1. In particular, for N in that range, (E)+(NT) has a solution iff some shape ζ of roots of unity of F satisfies
Σ cᵢζᵢ^N = 0 with no vanishing two-term subsum.

## 3. Equal sums of like powers over Z

**Corollary 3 (CONDITIONAL on `FourTermEquation.lean`).** Consider x₁^N + x₂^N = x₃^N + x₄^N in integers, N ≥ 7, N ≠ 8.

(a) Non-triviality. With c = (1, 1, −1, −1), (NT) says x₁^N ≠ x₃^N, x₁^N ≠ x₄^N, x₂^N ≠ x₃^N, x₂^N ≠ x₄^N,
x₁^N ≠ −x₂^N, x₃^N ≠ −x₄^N. Given (E), the first four say {x₁^N, x₂^N} ≠ {x₃^N, x₄^N} as multisets (if x₁^N = x₃^N then
x₂^N = x₄^N by (E), and so on), and the last two exclude the solutions with both sides 0. This is the classical notion
of a non-trivial solution.

(b) Constants. Over Q, c and c⁻¹ have height 0, every cᵢ is a unit at every prime, and D_Q = 1. So B = A₂(1) =
ack(13, 30).

(c) No solutions with entries in {0, ±1}. By (NT) at most one entry is 0. If one entry is 0, say on the right, the
equation reads s₁ + s₂ = s₃ with sᵢ = ±1 (the N-th powers of the nonzero entries), impossible since s₁ + s₂ is even.
If all entries are ±1, put sᵢ = xᵢ^N ∈ {±1}; (NT) gives s₁ ≠ −s₂, so s₁ = s₂ = s, and s₃ ≠ s, s₄ ≠ s, so s₃ = s₄ = −s,
and (E) reads 2s = −2s, impossible.

(d) Hence for a primitive non-trivial solution, h(x) = log max|xᵢ| ≥ log 2, and N·log max|xᵢ| ≤ ack(13, 30). So
N ≤ ack(13, 30)/log 2 and max|xᵢ| ≤ exp(ack(13, 30)/N): the whole problem, for all N ≥ 7, N ≠ 8 at once, is a finite
search. ∎

Unconditionally nothing of this kind is known for any single N ≥ 5.

## 4. Three-term equations

**Corollary 4.** Fix F and a, b, c ∈ F^×. Every solution of ax^N + by^N + cz^N = 0 with N ≥ 7, N ≠ 8, xyz ≠ 0 and no
vanishing two-term subsum satisfies N·h(x : y : z) ≤ B((a, b, c, 1), F). Hence the set of such (N, [x:y:z]) of positive
height is finite and computable, and the height-zero ones are described by Lemma 1.

*Proof.* Apply the statement with c = (a, b, c, 1), x = (x, y, z, 0): (E) holds, and (NT) holds because a pair
involving the fourth coordinate is cᵢxᵢ^N ≠ 0 and the other pairs are the hypothesis. Then Theorem 2. ∎

This is the effective, field-uniform version of the familiar consequence of abc over number fields (asymptotic Fermat:
Browkin, Elkies), so we label it KNOWN-IMPLICATION in content; the announced statement supplies it directly, without
passing through `AbcInequalityFields.lean`.

## 5. Consistency checks

**Proposition 5.**
(a) N = 4: x₁⁴ + x₂⁴ = x₃⁴ + x₄⁴ has infinitely many primitive non-trivial integer solutions (Euler's two-parameter family;
59⁴ + 158⁴ = 133⁴ + 134⁴; Elkies' analysis of the Fermat quartic as an elliptic K3 surface). Their heights are unbounded,
so a bound N·h(x) ≤ B fails at N = 4. The statement excludes N = 4.
(b) N = 2, 3: the quadric and the cubic surface are rational over Q (e.g. the parametric solutions of x³ + y³ = z³ + w³),
so again infinitely many solutions of unbounded height. Excluded.
(c) N = 5, 6, 8: no non-trivial integer solution is known for N = 5, 6 and the surfaces are of general type, so a bound
is expected but not known; the statement makes no claim. For N = 8 we found no reason for the exclusion: the map
yᵢ = xᵢ² sends the octic surface to the quartic one, but the preimage of a rational or elliptic curve on the quartic is
a cover ramified over the coordinate planes and need not have genus ≤ 1. We leave it as a fidelity remark, not as a
tension.
(d) Height-zero solutions exist for every large N in suitable fields (for instance F = Q(ζ₃), c = (1, 1, 1, 1),
x = (1, ζ₃, ζ₃², 0), N ≢ 0 mod 3), and they are allowed by the statement because h(x) = 0. No contradiction.

## 6. Where this sits in the exponential Diophantine landscape

Exponential Diophantine equations with unknown exponents and unknown bases are undecidable (Davis, Putnam, Robinson;
Matiyasevich: already a single equation in the language with x^y). The equation (E) has unknown bases x₁, …, x₄ and one
common unknown exponent N; Theorem 2 makes this four-term family decidable (conditionally). What the statement does not
reach:
- five or more terms Σ_{i ≤ 5} cᵢxᵢ^N = 0 (hypersurfaces of P⁴; general type for N ≥ 6, no announced bound);
- independent exponents c₁x₁^{N₁} + … + c₄x₄^{N₄} = 0 (the three-term case with independent exponents is the
  Fermat–Catalan problem, reached through abc, not through this statement);
- coefficients that are themselves unknown, except through the explicit dependence of B on h(c⁻¹) and on the bad
  primes of c: if c ranges over S-units of bounded height the bound stays uniform, but if h(c) is free the bound is
  vacuous.

So the announced statement adds one decidable cell, "one common exponent, four diagonal terms, fixed coefficients", to the
map of exponential Diophantine problems; the neighbouring cells above remain open.

## Sources

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (`FourTermEquation.lean`).
- L. J. Lander, T. R. Parkin, J. L. Selfridge, A survey of equal sums of like powers, Math. Comp. 21 (1967).
- N. Elkies, On A⁴ + B⁴ + C⁴ = D⁴, Math. Comp. 51 (1988); L. Euler (quartic equal sums).
- E. Dobrowolski, On a question of Lehmer and the number of irreducible factors of a polynomial, Acta Arith. 34 (1979);
  P. Voutier, An effective lower bound for the height of algebraic numbers, Acta Arith. 74 (1996).
- J. Browkin, The abc-conjecture for algebraic numbers (2006); N. Elkies, ABC implies Mordell, IMRN 1991.
- M. Davis, H. Putnam, J. Robinson (1961); Y. Matiyasevich (1970).
