# Proofs

Notation. 𝒬_n: integer polynomials in n variables whose coefficient of y^m is divisible by the multinomial coefficient binom(|m|; m). Realisation theorem (packages PolynomialMappingDegreeSets, Theorem C, made unconditional in UnconditionalAndChiralDegreeSets): for every Q ∈ 𝒬_n, D_Q := {0} ∪ Q(Z^n) ∪ −Q(Z^n) is D(M, N) for closed oriented 8-manifolds. Since D_Q is a fixed set of integers, "decidable" means recursive.

## 1. Two parameters (using `AllDegrees.Siegel`)

Claim. Given Q ∈ Z[y_1, y_2] and d ∈ Z, one can decide whether Q(y) = d or Q(y) = −d has an integer solution.

Proof. Treat F = Q − d (and Q + d). Factor F over Q, then each Q-irreducible factor over Q̄.
(a) A Q-irreducible factor that is not geometrically irreducible: its rational points lie in the intersection of two distinct conjugate components, a finite set computable by resultants and Bézout. Check each point.
(b) Geometrically irreducible factor G of type (g, n) (geometric genus g, n places at infinity of the function field; both computable). If 2g + n > 2, `AllDegrees.Siegel` with K = Q, S = ∅, δ = deg G, H = max log of coefficients gives log|y_j| ≤ δ^(2^420)(H + fieldTerm Q), fieldTerm Q = 1; search the box.
(c) If 2g + n ≤ 2 then g = 0 and n ∈ {1, 2} (an affine curve has n ≥ 1). Integral points on such curves are decided by the classical algorithms (Poulakis–Voskos; Alvanos–Bilu–Poulakis: polynomial parametrisation for n = 1, Pell-type orbit for n = 2).
(d) Constant factors / F ≡ const are trivial.
For n = 1 parameter the question is root finding. ∎

Status: PROVED using announced `AllDegrees.Siegel`. This is the specialisation of D_2(Z) decidability (TwoUnknownEquationsAndMordellWeilRanks, row 7) to value sets; the bound is polynomial in |d| for fixed Q.

## 2. Three cubes

Q = y_1³ + y_2³ + y_3³: the only monomials are y_i³ with multinomial coefficient binom(3; 3,0,0) = 1, so Q ∈ 𝒬_3. Q(−y) = −Q(y) and Q(0) = 0, so D_Q = Q(Z³) = S_3. By the realisation theorem S_3 is a mapping degree set of closed oriented 8-manifolds. Membership of k in D_Q is solvability of x³ + y³ + z³ = k, the sums-of-three-cubes problem; S_3 avoids ±4 mod 9 and is conjectured (Heath-Brown) to be everything else, but recursiveness is open. ∎

## 3. Three parameters, other degrees

deg ≤ 2: integral points on affine quadrics are decidable (Siegel 1972; Grunewald–Segal), so D_Q is recursive.
deg ≥ 4 with smooth leading-form curve: ThreeUnknownEquationsDecidableOutsideDegreeThree, Result 2.3 (using `LogarithmicHeights.Special`, with curve pieces finished by `AllDegrees.Siegel`): Q(Z³) is recursive; hence so is D_Q = Q(Z³) ∪ −Q(Z³). (Finitely many critical values d where the fibre is singular are allowed to be decided non-uniformly; recursiveness of the set is unaffected.) Degree 3 contains S_3: open.

## 4. A non-recursive degree set with 12 parameters

Sun (Sci. China Math. 2021, arXiv 1704.03504): for every c.e. A ⊆ N there is P ∈ Z[a, z_1..z_11] with a ∈ A ⟺ ∃z ∈ Z^11 P(a, z) = 0, for a ∈ N. Let K be the halting set, p_k the k-th prime, A = {p_k² : k ∈ K} (c.e.). Put
  Q_0(x, z) = x² (1 − P(x², z)²),   Q = c·Q_0, c = (deg Q_0)!.
Q ∈ 𝒬_12, since every multinomial coefficient of a monomial of degree ≤ deg Q_0 divides c.

Values of Q_0: if P(x², z) = 0 then Q_0 = x² ∈ A (x² ∈ N, so Sun applies). If P = ±1 or x = 0, Q_0 = 0. If |P| ≥ 2 and x ≠ 0, Q_0 = −x²(P² − 1) < 0. So D_{Q_0} = {0} ∪ ±A ∪ ±J with J = {x²(P² − 1) : |P| ≥ 2, x ≠ 0}.

Test set. For a prime p, p² ∉ J: x²(P² − 1) = p² forces x² ∈ {1, p²}; x² = p² gives P² = 2, impossible; x² = 1 gives P² − p² = 1, impossible for p ≥ 1. Also p² ∉ −A. Hence p² ∈ D_{Q_0} ⟺ p² ∈ A ⟺ k ∈ K for p = p_k. Since cp² ∈ D_Q ⟺ p² ∈ D_{Q_0}, the degree set D_Q is not recursive. ∎

Status: PROVED, unconditional given Sun's theorem and the realisation theorem. With 9 integer unknowns (Sun, arXiv 2609.01594, unchecked) the count is 10; with 5 integer witnesses (Sun–Xie, Hexagon 2612.00568, Theorem 1.1, unaudited) it is 6.

## 5. The ladder

ν_deg ≥ 3 by §1 (using `AllDegrees.Siegel`), ν_deg ≤ 12 by §4. Raising the lower bound to 4 requires, by §2, deciding sums of three cubes; by §3 a witness for ν_deg = 3 must have degree 3 or a singular leading-form curve (under the announced statements).

Self-check. Quantifiers: §1 is uniform in (Q, d); §4 uses a fixed Q. Integral, not rational, points throughout (S = ∅), so no rank oracle enters. The Siegel statement requires geometric irreducibility of the mapped polynomial; handled by (a)/(b). The announced bound is used only over K = Q.
