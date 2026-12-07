# Fewer sign conditions in the product count for Sun's universal system

Informal written proofs. Not independently audited. Everything is conditional on the same source as before:
Z.-W. Sun, *On Hilbert's tenth problem over the integers with few unknowns*, arXiv:2609.01594v3, §8, system (S),
equations (8.10)–(8.25). Only Sun's statement is used (x ∈ W_{a*} iff (S) has a solution in positive integers),
not his proof. The transcription of (S), the sign chase (Lemma 1.1) and the product count (50 products, 35
quadrics) are those of the package `MultiplicativeComplexityThresholds`, §1.1–§1.3; notation follows it.

## 0. Setting

H_n: a linear system over Z plus n constraints l·l' = l'' with integer affine l's. Q_k: k integer polynomials of
degree ≤ 2. The previous bounds were: H_n undecidable for n ≥ 107 = 50 + 3·19, Q_k for k ≥ 54 = 35 + 19, and the
CP² extension problem with s relative 6-cells for s ≥ 40. The 19 is the number of unknowns whose positivity has
to be imposed by hand:

 c, D_0, ℓ, μ, α, Δ, λ, ε, φ, F, i, j, o, k, w, r, L, η, s,

each at cost 3 products (u − 1 = a² + b² + c² + c) or 1 quadric. The other 28 unknowns are positive on every
integer solution in which these 19 are positive (Lemma 1.1 of the earlier package; D' up to sign).

The occurrences used below (from the transcription): b = x + ε, B = κb², Q = 1 + L_B − λ with L_B = λB,
c_2 = c², W_* = (1 + 2c_2)(d_0 + K_0u) + q(u + c_2) with index data q = 2z, K_0 = q^h, κ = 32q^{4h+1}, h, u, d_0 > 0;

 (8.13) Q − (1 + 2c_2)(D_0 + K_0ℓ) − B(ℓ + c_2) = K_0 − W_* + (W_* + μ)(B − q),
 (8.19) X_c = 2iC, Y_0 = DX_c, F² = Y_0² − X_c² + 1,
 (8.20) G = A + F(F − A), H_J = 2R + 1 + jC,
 (8.21) J_GH = GH_J, I² = J_GH² − H_J² + 1, I = D + oF,
 (8.23) D = bw + J_AC − 2C + r(4A − 5),
 (8.24b) η = L² − J_AC² + 4J_AC K_p,
 (8.25) (4L − 2η − 3)L = N_2 s.

The unknowns i, X_c, Y_0 occur nowhere except (8.19); L and s occur nowhere except (8.24b), (8.25); η occurs only
in (8.24b), (8.25).

## 1. λ > 0 is a consequence

**Lemma 1.** On every integer solution of (S) in which the other 18 listed unknowns are positive, λ ≥ 1.

*Proof.* ε ≥ 1 gives b ≥ 1 and B = κb² ≥ κ > q + 1. c_2 = c² ≥ 1 and W_* > 0. By (8.13),

 Q = (1 + 2c_2)(D_0 + K_0ℓ) + B(ℓ + c_2) + K_0 + W_*(B − q − 1) + μ(B − q),

and every term on the right is positive (D_0, ℓ, μ ≥ 1), so Q > Bℓ ≥ B. But Q = 1 + λ(B − 1). If λ ≤ 0 then
Q ≤ 1 < B. Hence λ ≥ 1. □

The rest of the chase of Lemma 1.1 then runs unchanged (it used λ > 0 only for L_B, Q, e = zλ + D_0 and
Q − 1 + (1 − q)λ = λ(B − q), all of which now follow). **Saving: 3 products, 1 quadric.**

## 2. i needs no condition at all

**Lemma 2.** Suppose all listed unknowns except i are positive on an integer solution of (S) (with λ as in
Lemma 1). Then i ≠ 0, and replacing (i, X_c, Y_0) by (−i, −X_c, −Y_0) when i < 0 gives a solution with i > 0 and
all other unknowns unchanged.

*Proof.* The substitution preserves (8.19), the only equation containing i, X_c or Y_0, since X_c and Y_0 enter
it as X_c = 2iC, Y_0 = DX_c and through their squares. So it suffices to show i ≠ 0. The chase of Lemma 1.1, steps
1–8, does not use i and gives C ≥ 1, A ≥ 3 and D = bw + (A − 2)C + r(4A − 5) ≥ 1. If i = 0 then X_c = Y_0 = 0 and
F² = 1, so F = 1 (F ≥ 1 is imposed). Then G = A + 1·(1 − A) = 1, J_GH = H_J and I² = H_J² − H_J² + 1 = 1. But
I = D + oF = D + o ≥ 2. Contradiction. □

After the flip, step 9 of the chase applies (|i| ≥ 1 gives F² ≥ 4(A² − 1) + 1 ≥ A²). **Saving: 3 products,
1 quadric.**

## 3. The three conditions on L, η, s cost two

**Lemma 3.** On integer solutions of (S),

 (L ≥ 1, η ≥ 1, s ≥ 1) ⟺ (L ≥ 2 and (η − 1)(2L − 2 − η) ≥ 0).

*Proof.* (⇒) N_2 > 0, L > 0 and s > 0 give 4L − 2η − 3 > 0. This is an odd integer, so 4L − 2η − 3 ≥ 1, i.e.
η ≤ 2L − 2. With η ≥ 1 this forces 2L − 2 ≥ 1, so L ≥ 2, and both factors of the product are ≥ 0.
(⇐) L ≥ 2 gives 2L − 2 ≥ 2 > 1. If η < 1 the first factor is negative and the second positive; if η > 2L − 2
the first is positive and the second negative; either way the product is negative. So 1 ≤ η ≤ 2L − 2, hence
4L − 2η − 3 ≥ 1, and N_2 s = (4L − 2η − 3)L > 0 gives s ≥ 1. □

None of L, η, s is used elsewhere in the chase. Cost of the right side: in products, one product
t = (η − 1)(2L − 2 − η), t ≥ 0 (3), L − 2 ≥ 0 (3): 7 instead of 9. In quadrics,
(η − 1)(2L − 2 − η) = a² + b² + c² + c is one quadratic equation and L − 2 = a'² + b'² + c'² + c' another: 2 instead
of 3. **Saving: 2 products, 1 quadric.**

Remark (the general pattern). Two conditions u ≥ 0, v ≥ 0 cost τ_+ + 1 instead of 2τ_+ whenever u + v > 0 holds
on the relevant solutions for free (here u + v = 2L − 3 > 0 once L ≥ 2 is imposed, a condition already paid for).
Without such a free sum the product trick costs 2τ_+ + 1 and does not help. In (S) the pair (η − 1, 2L − 2 − η) is
the only two-sided bound among the listed conditions that I found; the pairs (w − 1, r − 1) through (8.23) and
(w − 1, k − 1) through V = R(w + k) have no free positive sum (the sum is positive only if D > 0, resp. A > 0, and
those are themselves derived from w, r, resp. w, k).

## 4. The new counts

**Theorem A.** Conditional on (S) exactly as before:
(a) H_n is undecidable for every n ≥ **99** = 50 + 3·15 + 4 (15 plain positivity conditions, one interval);
(b) Q_k is undecidable for every k ≥ **51** = 35 + 16 (52 with the input confined to one right-hand side);
(c) extension into CP² with s relative 6-cells is undecidable for s ≥ **39**.

*Proof.* (a) Remaining conditions: c, D_0, ℓ, μ, α, Δ, ε, φ, F, j, o, k, w, r (14 at 3 products), L ≥ 2 (3), and
the interval (4): 50 + 42 + 3 + 4 = 99. A solution of the new instance gives, by Lemmas 1–3 and Lemma 1.1, a
solution of (S) in positive integers (after the sign flips of D' and i); conversely a positive solution of (S)
is a solution of the instance with suitable squares. (b) 35 + 14 + 2 = 51. (c) The earlier count 54 − 13 − 1 = 40
substituted, in the cubic system, the 13 conditions μ, α, Δ, i, j, o, k, w, r, s, D_0, ℓ, η for free and paid one
cubic equation for each of c, λ, ε, F, L, φ. Lemma 1 removes the equation for λ. Lemmas 2 and 3 give nothing there: i, η
and s were already substituted for free. So 40 − 1 = 39. □

The published route (Mishchenko–Treier's form of Jones's system, 109 / 241 products, 68 / 112 quadrics) is not
re-examined here.

## 5. Positivity in the straight-line model

Lemma 0.5 of the earlier package shows the cost τ_+ of one positivity condition satisfies 2 ≤ τ_+ ≤ 3. In the
restricted model of its Lemma 0.4 (the constraint is an affine combination of products of affine forms in its own
variables, no auxiliary equations), the answer is 3:

**Proposition B.** Let Λ ⊂ Z^m be a lattice coset and P(y) = μ_0 + λ·y + μ_1 l_1(y)l_1'(y) + μ_2 l_2(y)l_2'(y) with
rational affine l's and coefficients. Then P(Λ) ∩ Z ≠ N.

*Proof.* Let q be the quadratic part. Each product l·l' has quadratic part ((ℓ + ℓ')/2)² − ((ℓ − ℓ')/2)², so q has
positive index ≤ 2. If q(v) < 0 for some rational v, take a multiple v ∈ Λ − Λ; then P(y_0 + tv) → −∞. So q is
positive semidefinite. Its kernel K is rational; for v ∈ K ∩ (Λ − Λ), P(y_0 + tv) = P(y_0) + t(λ·v) (the cross
term vanishes since v ∈ ker q), so λ·v = 0 or P is unbounded below. Hence P factors through the projection to
Q^m/K, where it is a positive definite quadratic polynomial of rank r ≤ 2 on a lattice coset. For r = 0 the image
is a point; for r = 1 it has O(√X) elements up to X; for r = 2, after completing the square it is an affine image
n ↦ (n − c)/M of a set of values of a positive definite binary integral form, which has O(X/√log X) elements up to
X (Bernays–Landau, quoted). In every case the image has density zero, while it would have to contain N. □

So τ_+ = 2, if it holds at all, needs auxiliary equations that are not definitions (genuine fibres over u). The
proof of Lemma 0.5(b) of the earlier package handles one product in full generality; two products in full
generality remain open.

## 6. Sources

- Z.-W. Sun, arXiv:2609.01594v3, §8 (statement used, proof not audited).
- Earlier package `MultiplicativeComplexityThresholds` (transcription of (S), Lemma 1.1, product count, the cubic
  count for CP²).
- P. Bernays (1912) and E. Landau (1908) on the density of integers represented by a binary quadratic form: quoted.
- Gauss–Legendre three-square theorem for u = a² + b² + c² + c: quoted.
