# Proofs: three-term exponential equations, radical defect, and the exponential thresholds

Notation as in the companion package VariableExponentFermatAndPillaiEquationsUnderAnnouncedAbc:
K_n = tower(3, 12n + 90) = 2^(2^(2^(12n+90))), ε_n = 1/(n+1); AbcInequalityRationals.lean gives, for coprime positive
a + b = c, c ≤ K_n rad(abc)^(1+ε_n); AbcInequalityFields.lean (SharpInequalityAllDegrees) gives, over every number field
F of degree d and x ∉ {0,1}, h(x) ≤ (1+ε_n)(ρ(x) + log|D_F|/d) + C(d, n) with C(d, n) explicit (read in Proof.md of the
companion package, §0).

## 1. The class

Fix a finite set S of primes and non-zero integers c₁, c₂, c₃; enlarge S to contain every prime dividing c₁c₂c₃ and put
R_S = Π_{p ∈ S} p. A **monomial three-term equation** over S is

  (E)  c₁ u₁ x₁^{q₁} + c₂ u₂ x₂^{q₂} + c₃ u₃ x₃^{q₃} = 0,

with unknowns: S-units u_i ∈ Z (u_i = ± Π_{p∈S} p^{e_{i,p}}, e_{i,p} ≥ 0, so the exponent vectors e_i ∈ N^S are unknowns),
integers x_i coprime to S and pairwise coprime, and exponents q_i ≥ 1. A term is **active** in a solution if |x_i| ≥ 2.
The **radical defect** of a solution is σ = Σ_{i active} 1/q_i.

Every term of the form c·(integer)^q can be brought into this shape by moving the S-part of the base into u (the S-unit
then has exponents divisible by q, a Presburger constraint), so the class contains all three-term equations whose terms
are fixed constants times products of fixed-prime powers with variable exponents times one variable power each.

Let g = gcd of the three terms. A prime ℓ ∉ S dividing two terms divides two of the x_i, impossible; so g is an S-unit.
The **projective size** is M' = max_i |T_i|/g, where T_i is the i-th term.

## 2. Theorem A: the hyperbolic part is bounded (CONDITIONAL on AbcInequalityRationals)

Let a solution of (E) have every active exponent ≥ 2 and σ < 1. Then σ ≤ 1/2 (one active term), ≤ 5/6 (two), ≤ 41/42
(three), and correspondingly

  M' ≤ K_1⁴ · R_S⁶,   M' ≤ (K_5 R_S^(7/6))^36,   M' ≤ (K_41 R_S^(43/42))^1764.

*Proof.* Rearrange T₁ + T₂ + T₃ = 0 as A + B = C with positive terms and divide by g: the triple is coprime. Since x_i is
coprime to g, x_i^{q_i} divides T_i/g, so |x_i|^{q_i} ≤ M'. The radical of the product of the reduced terms divides
R_S · Π|x_i| ≤ R_S · M'^σ (inactive terms contribute 1). The announced inequality gives M' ≤ K_n (R_S M'^σ)^(1+ε_n). With
σ ≤ θ and n least with θ(n+2)/(n+1) < 1 (θ = 1/2: n = 1, exponent 1 − 3/4 = 1/4; θ = 5/6: n = 5, 1/36; θ = 41/42:
n = 41, 1/1764) solve for M'. The values of σ: one active term 1/q ≤ 1/2; two active with σ < 1 means (q₁,q₂) ≠ (2,2),
max 1/2 + 1/3; three active hyperbolic, max 1/2 + 1/3 + 1/7. ∎

**Corollary A.1 (solution sets are Presburger).** The set of solutions of (E) with σ < 1 and all active exponents ≥ 2 is
effectively a finite union of families of the following form: the active bases and their exponents fixed; each
inactive base ±1 with exponent free subject to a parity condition; the S-unit exponent vectors e_i = e_i⁰ + f with one
common vector f ∈ Z^S subject to e_i ≥ 0 (common scaling of all terms by an S-unit). Each family is Presburger-definable
in (e₁, e₂, e₃, q₁, q₂, q₃) together with the finitely many base values.

*Proof.* By Theorem A the reduced triple (T_i/g) ranges over a finite computable set; for each, the active x_i and q_i
are read off (finitely many factorisations as x^q); then T_i = g·(T_i/g) with g an S-unit, and u_i = T_i/(c_i x_i^{q_i}).
Inactive bases ±1 contribute ±1 according to the parity of q_i. ∎

**Examples (all CONDITIONAL, explicit).** 2^a + 3^b = x^q (q ≥ 2): one active term, R_S = 6, so x^q ≤ K_1⁴·6⁶.
Generalised Ramanujan–Nagell with variable exponent, 2^n + D = x^q: x^q ≤ K_1⁴·(2 rad D)⁶. Pillai and Fermat–Catalan are
the cases S = primes(k) resp. S = primes(abc) treated in the companion package. Individual equations of these shapes
are often solved unconditionally; the point is the uniform class.

## 3. Theorem B: the exact residue

**Theorem B.** A solution of (E) not covered by Theorem A has one of exactly four patterns:

- (L) an active term with exponent 1 (a free linear cofactor);
- (C) exactly two active terms, both with exponent 2 (an S-unit plus two squares);
- (Sph) three active terms with spherical signature: (2,2,r), (2,3,3), (2,3,4), (2,3,5) up to order;
- (Euc) three active terms with Euclidean signature (3,3,3), (2,4,4), (2,3,6) up to order.

For a single equation (E) restricted to active exponents ≥ 2: the solvability question is decidable relative to the
Euclidean set EUC of the companion package (Theorem 4.1 there), CONDITIONAL on AbcInequalityRationals; pattern (C) and
(Sph) are decided unconditionally; pattern (Euc) is ≤_T D₂(Q).

*Proof.* Enumerate active sets: none active is an S-unit equation (σ = 0, covered by A or directly by Baker); one active
with q ≥ 2 has σ ≤ 1/2; two active have σ ≥ 1 iff both exponents are 2; three active have σ ≥ 1 iff the signature is
spherical or Euclidean; an exponent 1 gives σ ≥ 1. Decidability: for (C), (Sph), (Euc) the S-units u_i matter only
modulo q_i-th powers (absorb the rest into x_i, which then is no longer coprime to S; equivalently replace c_i by c_i·v_i
for v_i in the finite set S-units mod q_i-th powers, and drop the coprimality to S of x_i). This leaves finitely many
coefficient triples. (C) is then c₁v₁w² + c₂v₂x² + c₃v₃y² = 0 with w an S-unit: S-integral points on finitely many
affine conics, decidable (Hasse–Minkowski, then the S-integral points of a genus-0 curve with at most two points at
infinity: finite or a finitely generated torus orbit, effectively); this step is a sketch. (Sph) is Beukers' theorem for
each coefficient triple. (Euc) is EUC, which reduces to explicit genus-one curves (companion package, 4.1(ii)). ∎

**Proposition D (invisibility).** For every solution in patterns (L), (C), (Sph), (Euc), the inequality obtained from
the announced abc in the proof of Theorem A is M' ≤ K_n (R_S M'^σ)^(1+ε_n) with σ ≥ 1, which imposes no bound on M'.
Moreover each of (L), (C), (Sph) contains equations with infinitely many solutions of unbounded M' (x₃ = c₁u₁ + c₂u₂x₂²;
x² − y² = 2^n·w for odd w; the Pythagorean (2,2,2)), so no height bound of any kind exists there, and (Euc) contains
infinite families whenever the relevant curve has positive rank. Decidability in these patterns, when it holds, comes
from structure (conics, parametrisations, Mordell–Weil), not from abc.

*Proof.* Immediate from σ ≥ 1 and the examples. ∎

## 4. Theorem C: systems (CONDITIONAL on AbcInequalityRationals)

A finite system of monomial three-term equations (E_1), ..., (E_s), each restricted to its hyperbolic solutions
(active exponents ≥ 2, σ < 1; a Presburger side condition, since {q : Σ 1/q_i < 1} is upward closed in N³ and so a
finite union of translated orthants), together with arbitrary Presburger constraints linking all unknowns (bases,
exponents, S-unit exponent vectors, across equations), is decidable, and its solution set is computable as a
Presburger-definable set.

*Proof.* By Corollary A.1 each restricted equation has a computable Presburger solution set in its own unknowns; a
conjunction of Presburger sets with further Presburger constraints is Presburger, and Presburger arithmetic is
decidable. ∎

Remark. The restriction matters. Equations in patterns (Sph) or (Euc) have infinite, non-Presburger solution sets
(polynomial parametrisations, Mordell–Weil groups), and systems in which such equations share unknowns are ordinary
Diophantine systems; nothing here decides them. So the exact statement is: hyperbolic three-term monomial relations
are inert — they never add undecidability to a Presburger context — while the residue patterns are where multiplication
(and so undecidability, via DPRM) can enter.

## 5. Theorem E: number fields and Pell coordinates (CONDITIONAL on AbcInequalityFields)

Let F have degree d, S a finite set of primes of O_F containing those dividing c₁c₂c₃, u_i ∈ O_{F,S}^× (units of infinite
order allowed), x_i ∈ O_F with ideals pairwise coprime and coprime to S, and a solution of (E) with active (non-unit)
exponents q_i satisfying σ ≤ 41/42. Then t = −T₁/T₃ satisfies

  h(t) ≤ 1764 · [ (43/42)(log 2 + ρ_S + log|D_F|/d) + C(d, 41) ],  ρ_S = (1/d)Σ_{𝔭∈S} log N𝔭.

*Proof.* As in the companion package, Theorem 3.1: ρ(t) ≤ ρ_S + (1/d)Σ log N(x_i), and at 𝔭 | x₃ (𝔭 ∉ S),
v_𝔭(t) = −q₃v_𝔭(x₃), so (q₃/d) log N(x₃) ≤ h(t); similarly x₁ via h(1/t) and x₂ via 1 − t = −T₂/T₃ and h(1−t) ≤ h(t) + log 2.
Hence ρ(t) ≤ ρ_S + σ(h(t) + log 2); insert into the announced inequality with n = 41. ∎

**Corollary E.1 (power values of Pell coordinates).** Let γ = m + √d', d' = m² − 1, and X_n, Y_n the Pell coordinates,
γ^n = X_n + Y_n√d'. For fixed c and S, the equations X_n = c·u·x^q and Y_n = c·u·x^q (u an S-unit, x coprime to S,
q ≥ 2) have only finitely many n with |x| ≥ 2, all with n ≤ B/(2h(γ)) for the explicit B of Theorem E in F = Q(√d').

*Proof.* X_n = c u x^q is γ^{2n} + 1 − 2c u γ^n x^q = 0 and Y_n = c u x^q is γ^{2n} − 1 − 2√d' c u γ^n x^q = 0: three terms
in F, two of them units, one active term, σ = 1/q ≤ 1/2. Then t = −γ^{2n} (up to the sign convention) has
h(t) = 2n·h(γ) ≤ B. ∎

Status: KNOWN unconditionally in effective form (perfect powers in binary recurrences: Pethő; Shorey–Stewart), so abc
adds only an explicit bound. The additive shifts X_n + k = x^q (k ≠ 0) are four-term relations in F and are not reached.

**Remark E.2 (polynomial coefficients).** A coefficient P(n) polynomial in the indices has ρ-contribution O(log(2+|n|)),
while the unit parts have height linear in n; so three-term polynomial-exponential relations P₁(n)γ₁^{n₁} + P₂(n)γ₂^{n₂}
+ P₃(n)γ₃^{n₃} = 0 are hyperbolic in the abc sense, and abc bounds the indices in every direction where the γ's are
multiplicatively independent. This is already within reach of Baker's method, so again abc adds explicitness only.

## 6. The exponential thresholds of the repository

ν_exp is the least number of integer unknowns in which the fixed-base Pell-exponential language of
PellExponentialLinksOverPolynomialRings (Theorem B there) is undecidable; it bounds the least undecidable fibre
dimension μ of Pell-torus systems over k[z]. Known in the repository: ν_exp ≥ 3 conditional on the announced Siegel
statement (PellToriFibreDimensionTwoDecidable), ν_exp ≤ 9 conditional on Sun's preprint.

**Proposition F (effect of abc on ν_exp).** (i) The announced abc does not change either bound. (ii) The first open cell
above fibre dimension 2, two-index divisibility u_m | v_n with the quotient as third unknown
(DivisibilityBetweenRecurrenceTermsUnderAnnouncedSubspace), consists of relations of pattern (L) or of four-term
relations in the compositum of the Pell fields, so Proposition D applies: abc gives no information. (iii) Positive
effect: enlarging the Pell-exponential language by power-value links "X_n = c·u·x^q", "Y_n = c·u·x^q" (x, q new unknowns)
does not change decidability in any fibre dimension: each such link forces n into an explicit finite set or the power to
be trivial (Corollary E.1), so it eliminates an index rather than adding one. The same holds for links of Pillai type
between a Pell coordinate and a power with a fixed difference only when the difference is 0 (k ≠ 0 is four-term).

*Proof.* (i) follows from (ii) and the fact that the lower bound 3 and upper bound 9 do not use abc. (ii): in
Q(√d₁, √d₂), Y_m(d₁)·w = Y_n(d₂) expands to w(γ₁^m − γ₁^{−m}) = λ(γ₂^n − γ₂^{−n}) with λ fixed: four unit terms with a
common free cofactor w; as a three-term relation over Z (w·Y_m = Y_n) the cofactor w enters with exponent 1, pattern
(L). (iii) Corollary E.1 and substitution of the finitely many index values. ∎

**Consistency.** The explicit announced constant creates no tension with any undecidability result of the project or of
DPRM: undecidable exponential Diophantine systems necessarily use relations outside the hyperbolic monomial class
(Theorem C), in particular additions with free linear terms (pattern (L)).

## 7. Self-check

- Coprimality: (E) requires the x_i pairwise coprime and coprime to S; this is what makes g an S-unit and gives
  |x_i|^{q_i} ≤ M'. Without it, common factors outside S would have to be bounded separately. Checked.
- Uniformity: Theorem A's bound does not depend on the exponents or on the S-unit exponent vectors; that is what makes
  them unknowns. Checked.
- Number-field version: finiteness is for ratios t, not tuples (units of infinite order), as in the companion
  package. Checked.
- Weakest step: Theorem B's pattern (C) decision (S-integral points on conics with coprimality conditions) is a sketch,
  and Corollary A.1's description of the S-unit scaling families assumes the reduced triple determines the active data
  up to the finitely many ways of writing an integer as x^q, which is immediate. Proposition F(ii) uses the description
  of the open cell from the divisibility package.
