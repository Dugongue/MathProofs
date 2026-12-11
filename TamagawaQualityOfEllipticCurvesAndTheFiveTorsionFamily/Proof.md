# Proofs

Notation. For E/Q, N is the conductor, Δ the minimal discriminant, c_p the Tamagawa number at p, τ = ∏ c_p, and q_τ = log τ · log log N / log N. We use θ(y) = Σ_{p ≤ y} log p, π(y) = #{p ≤ y}, and ω(n) for the number of prime factors of n.

Standard facts used (Silverman, *Arithmetic of elliptic curves* VII.5 and *Advanced topics* IV.9, cited by name):

- (F1) If a Weierstrass model over Z_p has p | Δ and p ∤ c₄, then it is minimal at p and the reduction is multiplicative. This holds for every p, including 2 and 3.
- (F2) For multiplicative reduction the conductor exponent is 1. The reduction is split exactly when the two tangent lines at the node of the reduced cubic are defined over F_p. For split reduction of type I_n, c_p = n = v_p(Δ).

## 1. The family

Tate normal form with b = c = t:

  E_t: y² + (1 − t)xy − ty = x³ − tx², a₁ = 1 − t, a₂ = −t, a₃ = −t, a₄ = a₆ = 0.

The point (0, 0) has order 5 (classical; Kubert).

**Invariants.** b₂ = a₁² + 4a₂ = t² − 6t + 1, b₄ = a₁a₃ = t² − t, b₆ = a₃² = t², b₈ = a₂a₃² = −t³.

c₄ = b₂² − 24b₄ = t⁴ − 12t³ + 38t² − 12t + 1 − 24t² + 24t = t⁴ − 12t³ + 14t² + 12t + 1.

Δ = −b₂²b₈ − 8b₄³ − 27b₆² + 9b₂b₄b₆. Term by term:
- −b₂²b₈ = t³(t² − 6t + 1)²;
- −8b₄³ = −8t³(t − 1)³;
- −27b₆² = −27t⁴;
- 9b₂b₄b₆ = 9t³(t − 1)(t² − 6t + 1).

Divide by t³ and expand:
- (t² − 6t + 1)² = t⁴ − 12t³ + 38t² − 12t + 1;
- −8(t − 1)³ = −8t³ + 24t² − 24t + 8;
- −27t;
- 9(t − 1)(t² − 6t + 1) = 9t³ − 63t² + 63t − 9.

The sum is t⁴ − 11t³ − t² = t²(t² − 11t − 1). Hence Δ(E_t) = t⁵(t² − 11t − 1).

**Homogenisation.** Put t = A/B and change variables x = X/B², y = Y/B³. Multiplying by B⁶ gives an integral model

  E_{A,B}: Y² + (B − A)XY − AB²Y = X³ − ABX²,

with u = 1/B, so

- Δ(A, B) = B¹²Δ(A/B) = A⁵B⁵G(A, B), where G(A, B) = A² − 11AB − B²;
- c₄(A, B) = A⁴ − 12A³B + 14A²B² + 12AB³ + B⁴.

**Lemma 1.1 (resultant).** Modulo G(t) = t² − 11t − 1:
- t² ≡ 11t + 1;
- t³ ≡ 122t + 11;
- t⁴ ≡ 1353t + 122.

Hence c₄(t) ≡ (1353 − 1464 + 154 + 12)t + (122 − 132 + 14 + 1) = 55t + 5 = 5(11t + 1) ≡ 5t². Both polynomials are monic. Res(c₄, G) = ∏_{G(θ)=0} 5θ² = 25(θ₁θ₂)² = 25.

**Lemma 1.2.** G(A, B) ≡ (A − 3B)² (mod 5).

Proof: x² − x − 1 ≡ (x − 3)² mod 5, and −11 ≡ −1 mod 5. ∎

## 2. Theorem 1

Let A, B be coprime squarefree integers with AB ≠ 0, G(A, B) ≠ 0 and A ≢ 3B (mod 5).

**(a) Primes p | A.** Then p ∤ B. c₄ ≡ B⁴ ≢ 0 and G ≡ −B² ≢ 0 (mod p), so v_p(Δ) = 5v_p(A) = 5. By (F1) the reduction is multiplicative with v_p(Δ_min) = 5. The reduced equation is Y² + BXY = X³. The node is at the origin, with tangent cone Y(Y + BX): two distinct F_p-rational lines, including for p = 2. So the reduction is split I₅ and c_p = 5 by (F2).

**(b) Primes p | B.** This is symmetric. The reduced equation is Y² − AXY = X³, with tangent cone Y(Y − AX). Again split I₅ and c_p = 5.

**(c) Primes p | G(A, B).**
- p ∤ AB: if p | B, then G ≡ A² forces p | A, contradicting coprimality; and p | A is excluded the same way.
- p ≠ 5, by Lemma 1.2 and the hypothesis A ≢ 3B.
- If p | c₄(A, B) as well, then t ≡ A/B is a common root of c₄(t) and G(t) mod p, so p | Res = 25, which is impossible.

So p ∤ c₄, and by (F1) the reduction is multiplicative, with conductor exponent 1.

**(d) Other primes.** p ∤ Δ(A, B), so the reduction is good.

Hence E_{A,B} is semistable and N = rad(A·B·G(A, B)). Also τ ≥ ∏_{p | AB} c_p = 5^{ω(AB)}, using c_p ≥ 1 at the primes dividing G. ∎

## 3. Theorem 2

**Lemma 3.1 (balanced split).** List the primes p ≤ y in decreasing order. Assign each one to whichever of A, B currently has the smaller logarithm. At the end, |log A − log B| ≤ log y.

Proof: by induction the difference never exceeds the largest element assigned so far. Adding x to the smaller side turns a difference D ≤ M into |D − x| ≤ max(D, x) ≤ M. ∎

Let y ≥ 5. Split the primes p ≤ y as in Lemma 3.1. A and B are coprime and squarefree, and 5 divides exactly one of them, so A ≢ 3B (mod 5):
- if 5 | A, then A ≡ 0 and 3B ≢ 0;
- if 5 | B, then 3B ≡ 0 and A ≢ 0.

G(A, B) ≠ 0 because G has no rational root (its discriminant is 125).

By Theorem 1:
- log τ ≥ π(y) log 5;
- N ≤ AB·|G(A, B)| ≤ AB·13·max(A, B)²;
- log AB = θ(y), and 2 log max(A, B) ≤ θ(y) + log y.

So log N ≤ 2θ(y) + log y + log 13.

The function x ↦ log log x / log x decreases for x > e^e. Replacing N by this upper bound therefore lowers q_τ, and

  q_τ(E_{A,B}) ≥ π(y) log 5 · log(2θ(y) + log y + log 13) / (2θ(y) + log y + log 13).

By the prime number theorem, θ(y) ∼ y and π(y) ∼ y/log y. The right side tends to (log 5)/2. So limsup q_τ ≥ (log 5)/2 ≈ 0.80472. Every E_{A,B} has a rational 5-torsion point. ∎

**Remark (comparison).** The earlier lower bound log 2 used E_D: y² = x³ − D²x, with type I₀* and c_p = 4 at p | D, and conductor about D². Each bad prime there costs conductor exponent 2 for a factor 4, which gives log 4 / 2 = log 2. Here each prime of AB costs exponent 1 for a factor 5. The price is the free factor G(A, B), of size about max(A, B)², and the balanced split keeps that price at θ(y).

## 4. Theorem 3

The upper bound log c(E) ≤ (log 6 + o(1)) log N / log log N given statement 8 is Theorem 3 of TamagawaProductsOfEllipticCurvesUnderAnnouncedSzpiro. We rechecked its linear programme:

- Maximise Σ log c_p subject to Σ v_p(Δ) log p ≤ (6 + o(1)) log N.
- c_p ≤ v_p(Δ) at split multiplicative primes, and c_p ≤ 4 otherwise. The conductor exponent is ≥ 1 at every bad prime, and ≥ 2 at additive primes.
- The Lagrange solution n_p = 6 log y / log p changes the count of primes only by o(π(y)) (the integral ∫₀¹ log(1/u) y^u du/u is O(y/(log y)²)).

So the optimum is log 6, reached by I₆ at almost all primes up to y.

Pasten's conjecture, as quoted by de Weger, is τ ≪ N^{((7/3) log 3 + ε)/log log N}. Since log 6 < (7/3) log 3, it follows. ∎

## 5. Theorem 4: the ceiling of family constructions

**Setting.** A *binary family* of weight κ ∈ ½Z_{>0} is a pair of binary forms c₄, c₆ ∈ Q[A, B] of degrees 4κ, 6κ, with non-constant j. Write

  Δ = (c₄³ − c₆²)/1728 = A^{n₁} B^{n₂} G(A, B), with G(1, 0)·G(0, 1) ≠ 0,

and assume c₄(1, 0)·c₄(0, 1) ≠ 0, so that the axes carry multiplicative fibres. Let X → P¹ be the relatively minimal elliptic surface of y² = x³ − 27c₄(t, 1)x − 54c₆(t, 1), and χ = χ(O_X).

- At t = 0, v(c₄) = 0 and v(Δ) = n₁, so the fibre is I_{n₁}.
- At t = ∞, put s = 1/t:
  - if κ ∈ Z, the coefficients c₄(1, s), c₆(1, s) give the fibre I_{n₂};
  - if κ ∈ ½ + Z, the minimal model at s = 0 is c₄' = s²c₄(1, s), c₆' = s³c₆(1, s), Δ' = s⁶Δ(1, s), which gives I_{n₂}*.

Set ε_∞ = 0 or 1 accordingly. For every other singular fibre F_θ, let e_θ be its Euler number, m_θ its number of components, and f_θ = e_θ − (m_θ − 1). Then f_θ = 1 for I_m and f_θ = 2 for every additive type (II: 2 − 0; III: 3 − 1; IV: 4 − 2; I_m*: (m + 6) − (m + 4); IV*: 8 − 6; III*: 9 − 7; II*: 10 − 8). Put S = Σ_θ f_θ.

**Facts on elliptic surfaces over P¹ with non-constant j** (cited by name):
- Euler number: Σ_v e_v = 12χ.
- b₁ = 0, p_g = χ − 1, b₂ = 12χ − 2, so h^{1,1} = b₂ − 2p_g = 10χ.
- Lefschetz (1,1): ρ ≤ h^{1,1}.
- Shioda–Tate: ρ = 2 + Σ_v (m_v − 1) + rank MW.

**Lemma 5.1.** S ≥ 2κ' and n₁ + n₂ ≤ 12κ' − S, where κ' := χ − ε_∞/2. If the binary family is minimal at every finite point, κ' = κ. In general κ' ≤ κ.

Proof:
- Euler: n₁ + n₂ + 6ε_∞ + Σ_θ e_θ = 12χ.
- Shioda–Tate with ρ ≤ 10χ: (n₁ − 1) + (n₂ − 1) + 5ε_∞ + Σ_θ (m_θ − 1) ≤ 10χ − 2.

Subtracting gives 2 + ε_∞ + S ≥ 2χ + 2, that is, S ≥ 2χ − ε_∞ = 2κ'. Also n₁ + n₂ = 12χ − 6ε_∞ − Σe_θ ≤ 12κ' − S, since e_θ ≥ f_θ. ∎

**Definition (formal ratio).** Specialise at coprime (A, B) with A·B = ∏_{p ≤ y} p, split as in Lemma 3.1, with both axis fibres split multiplicative over Q. Then:
- log τ ≥ (π(y)/2)(log n₁ + log n₂)(1 + o(1)), since a balanced split puts half the primes on each side up to o(π(y));
- log N ≤ θ(y)(1 + S/2)(1 + o(1)) + O(1), provided the remaining factors contribute radicals no larger than their sizes raised to f_θ (always true at p ≥ 5, where the conductor exponent is ≤ 2).

So the construction gives

  liminf q_τ ≥ ρ := (log n₁ + log n₂)/(2 + S),

with equality in the generic case, when the radical of the free factor has the size of the factor. For X₁(5): n₁ = n₂ = 5, S = 2, κ = 1, and ρ = (log 5)/2, as in Theorem 2.

**Proposition 5.2.** ρ ≤ F(κ') := max{log(n₁n₂) : n₁ + n₂ ≤ 10κ'} / (2 + 2κ'). Moreover:
- F(½) = log 6/3 ≈ 0.597;
- F(1) = log 25/4 ≈ 0.8047;
- F(3/2) = log 56/5 ≈ 0.8051;
- F(2) = log 100/6 ≈ 0.7675;
- F(5/2) = log 156/7 ≈ 0.721;
- for κ' ≥ 3, ρ ≤ 2 log(5κ')/(2 + 2κ') ≤ 2 log 15/8 ≈ 0.677.

Hence ρ ≤ log 56/5 for every binary family. If κ' ∈ Z, then ρ ≤ (log 5)/2.

Proof: by Lemma 5.1, increasing S by one lowers the budget for n₁ + n₂ by one and raises the denominator, so the maximum is at S = 2κ'. For real n with n₁ + n₂ ≤ 10κ', log(n₁n₂) ≤ 2 log(5κ'). The function g(κ) = log(5κ)/(1 + κ) has g' < 0 once log(5κ) > 1 + 1/κ, which holds for κ ≥ 1. The listed integer maxima are direct: 2·3, 5·5, 7·8, 10·10, 12·13. ∎

**Unbalanced splits.** With a fraction α of log(AB) on A:

  R(α) = (α log n₁ + (1 − α) log n₂) / (1 + S·max(α, 1 − α)).

This is linear-fractional on [0, ½] and on [½, 1], so its maximum is at α ∈ {0, ½, 1}. The value α = ½ is ρ.

**Single axis (α = 1, B = 1).** The fibre at ∞ is arbitrary and costs nothing. Euler and Shioda–Tate give 1 + f_∞ + S ≥ 2χ + 2 (with f_∞ = 0 for a smooth fibre), so S ≥ 2χ − 1, and n₁ ≤ 10χ − 1. The ratio is log n₁/(1 + S):
- χ ≥ 2: at most log 19/4 ≈ 0.736.
- χ = 1: here ρ = 10 exactly, so S = 3 + r − f_∞.
  - S = 1 forces f_∞ = 2 and r = 0, an extremal rational surface with configuration {I_{n₁}, I_m, additive}. By the Miranda–Persson list of the 16 extremal rational elliptic surfaces (cited by name, not opened), the candidates are I₁*I₄I₁, IV*I₃I₁, III*I₂I₁, II*I₁I₁ and I₄*I₁I₁, so n₁ ≤ 4 and the ratio is ≤ log 4/2 = log 2.
  - S ≥ 2 gives at most log 9/3 ≈ 0.732.

**Frey-cube example.** Weight 3/2: y² = x(x − A³)(x + B³), with Δ = 16A⁶B⁶(A³ + B³)², n₁ = n₂ = 6 and S = 3. Its formal ratio is 2 log 6/5 ≈ 0.717. Splitness at p | AB needs (B/p) = 1 and (−A/p) = 1, which a single global twist cannot arrange cheaply. So even this value is not obviously reached.

**What would beat (log 5)/2 among families.** Only κ' = 3/2 with (n₁, n₂) = (7, 8) and S = 3. Indeed, at κ' = 3/2 the bound log(n₁n₂)/5 > (log 5)/2 forces n₁n₂ > 5^{5/2} ≈ 55.9, so n₁n₂ ≥ 56 with n₁ + n₂ ≤ 15; every other κ' gives F(κ') ≤ (log 5)/2. This would be an extremal elliptic K3 surface with fibres I₇, I₈* and further fibres of total Euler number 3 and total f equal to 3 (root lattice A₆ ⊕ D₁₂), defined over Q with the I₇ split and the axis I₈ split after untwisting. We have not checked whether it exists. Even if it does, the gain is 0.8051 − 0.8047.

**Status of the heuristic.** Lemma 5.1 and Proposition 5.2 are theorems about surfaces. The statement "family constructions cannot exceed log 56/5" additionally assumes that the free factor's radical is comparable to its size along the specialisation, as abc-type heuristics predict. Three independent smooth axes would need a family over a two-dimensional base. Restricting to lines then gives surfaces whose fibre configurations must move with the line, so they cannot be extremal (rigid) when only one other fibre is present. This costs at least one unit of S. We have not completed that count, and record it only as a remark: Theorem 4 covers one-parameter families only.
