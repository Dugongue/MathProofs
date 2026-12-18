# Random integral conics have an integral zero with probability at least of order log H / H

## Headline

For a random polynomial f(x, y) of degree at most 2 with integer coefficients uniform in [−H, H], the probability of an integral zero is at least (c₂/4 − o(1)) log H / H, where c₂ ≈ 3.83 is an explicit integral. Zeros of height at most H^{1/4} alone have probability (c₂/4 + o(1)) log H / H, and zeros of height at most H have probability at most (9 log H + 10)/H. Elliptic, parabolic, split and degenerate conics together contribute at most H^{−1+ε}. So the bound Pr ≍ 1/H proved for degree d ≥ 3 in the repository note IntegralZerosOfRandomPlaneCurves fails at d = 2. All of the excess comes from hyperbolas with irrational asymptotes, the Pell case (iii) of Theorem A, Step 6, in the repository note QuadraticSystemsInThreeUnknownsAreDecidable.

Honest ranking: this does not belong in the top 20. It is a clean, fully proved sharpness statement for one of our results, with an exact constant, and would sit around the 40–50 range at best. Targets (A) and (C) produced no theorem; what blocks them is recorded under the open questions.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Small-height law: for 1 ≤ B ≤ H^{1/4}, Pr(∃ integral zero with max(\|x\|,\|y\|) ≤ B) = (c₂ log B + O(1))/H, with c₂ = ∫₀^{2π} φ(cos θ, sin θ) dθ | PROVED |
| 2 | Uniform upper bound: Pr(∃ integral zero with max(\|x\|,\|y\|) ≤ B) ≤ (9 log B + 10)/H for 1 ≤ B ≤ H | PROVED |
| 3 | Degree 2 breaks the 1/H law: Pr(f has an integral zero) ≥ (c₂/4 − o(1)) log H / H, so the restriction d ≥ 3 in IntegralZerosOfRandomPlaneCurves is necessary | PROVED |
| 4 | Elliptic conics (D = b² − 4ac < 0): Pr(integral zero and D < 0) ≪_ε H^{−1+ε} | PROVED |
| 5 | Split, parabolic and degenerate leading part (D a square ≥ 0): Pr(D is a square) ≪ (log H)²/H | PROVED |
| 6 | Hence Pr(integral zero) = Pr(integral zero and D > 0 a non-square) + O_ε(H^{−1+ε}), and Pr(integral zero) → 0 | PROVED (the limit 0 uses the cited theorem of Bhargava–Cremona–Fisher–Jones–Keating) |
| 7 | Conjecture: Pr(integral zero) = (log H)^{−θ+o(1)} for some θ > 0 (heuristic in §7). In particular Pr / (log H / H) → ∞ | OPEN |

## Setting and notation

H ≥ 2 is an integer and H → ∞. The polynomial is f = a x² + b x y + c y² + d x + e y + g, with (a, b, c, d, e, g) uniform in [−H, H]⁶ ∩ Z⁶. Its leading part is Q = a x² + b x y + c y², with D = b² − 4ac. For P = (x, y) ∈ Z² write |P| = max(|x|, |y|), and let E_P be the event f(P) = 0.

**The density φ.** For (u, v) ∈ R² \ {0}, φ(u, v) is the value at 0 of the (continuous) density of T_{(u,v)} = u²A + uvB′ + v²C, where A, B′, C are independent and uniform on [−1, 1]. It is homogeneous of degree −2. On the boundary ∂ of the square [−1, 1]², write u = (u₁, u₂) with |u₁| = 1 (the other case is symmetric). Then T_u = A + u₂R with R = u₁B′ + u₂C. Since A has density ½ on [−1, 1], the density of T_u is φ_u(s) = ½ Pr(|s − u₂R| ≤ 1). Two facts follow (both used below):

- (Φ1) If |u₂| ≤ 1/4, then |u₂R| ≤ 1/2, so φ_u(s) = ½ for |s| ≤ 1/2.
- (Φ2) If |u₂| ≥ 1/4, then R has density ≤ ½ (it contains u₁B′ with |u₁| = 1), so u₂R has density ≤ 2. Hence φ_u is 2-Lipschitz.

So φ is bounded and of bounded variation on ∂, and

  c₂ := ∫_∂ φ(u) ds = ∫₀^{2π} φ(cos θ, sin θ) dθ.

The two integrals agree because φ is homogeneous of degree −2. Integrating φ over {1 ≤ |P| ≤ B}, in sup-norm shells or in polar coordinates, gives log B times either integral; on ∂ the outward normal n satisfies u·n = 1. Numerically c₂ ≈ 3.83 (see the enumeration data).

## 1. Theorem 1 (small-height law)

**Theorem 1.** For 1 ≤ B ≤ H^{1/4},

  Pr(∃ P ∈ Z², |P| ≤ B, f(P) = 0) = (c₂ log B + O(1)) / H,

with an absolute implied constant. In particular, with B = ⌊H^{1/4}⌋, the probability is (c₂/4 + o(1)) log H / H.

*Proof.* **Step 1 (exact reduction).** For fixed (a, b, c, d, e), the equation f(P) = 0 determines g = −L_P, where L_P = Q(P) + dx + ey. This value is admissible if and only if |L_P| ≤ H. So Pr(E_P) = p_P / (2H + 1), where p_P = Pr_{a,b,c,d,e}(|L_P| ≤ H). For P = 0 this gives Pr(E_0) = 1/(2H + 1).

**Step 2 (passage to continuous coefficients).** Let P ≠ 0, assume |x| = |P| = β ≥ |y| (the other case is symmetric), and suppose β ≤ H^{1/2}. Fix (b, c, d, e) and put m = bxy + cy² + dx + ey. The number of integers a ∈ [−H, H] with |ax² + m| ≤ H equals the Lebesgue measure of that set of real a, up to an error of at most 2. Dividing by 2H + 1 gives an error of O(1/H) in p_P. The resulting function of m is Lipschitz with constant O(1/(β²H)). Replacing the discrete uniform variables b, c, d, e by continuous uniform ones on [−H, H] moves m by at most O(β²) in a coupling. Rescaling the coefficients by H then shows

  p_P = Pr(|S_P| ≤ 1) + O(1/H),  where S_P = x²A + xyB′ + y²C + xD′ + yE′,

with A, B′, C, D′, E′ independent and uniform on [−1, 1].

**Step 3 (local density).** Write u = P/β ∈ ∂ and W = u₁D′ + u₂E′, so |W| ≤ 2. Then S_P = β²T_u + βW. Conditioning on W,

  Pr(|S_P| ≤ 1) = E_W ∫ φ_u(s) ds over the interval of length 2/β² centred at −W/β.

That interval lies within 3/β of 0. If |u₂| ≤ 1/4 and β ≥ 6, then (Φ1) makes the integrand constant, equal to φ_u(0). Otherwise (Φ2) bounds the variation by 2 · 3/β. In both cases

  Pr(|S_P| ≤ 1) = 2φ_u(0)/β² + O(β^{−3}) = 2φ(P) + O(β^{−3}),

using homogeneity of degree −2.

**Step 4 (sum over shells).** The shell |P| = β consists of 8β points P = βu, with u spaced 1/β along ∂ (total length 8). Since φ|_∂ is bounded and of bounded variation, the Riemann sum gives Σ_{|P|=β} φ(P) = β^{−2}(β c₂ + O(1)). Summing Steps 2 and 3 over 1 ≤ β ≤ B gives

  Σ_{1≤|P|≤B} p_P = Σ_β [2c₂/β + O(β^{−2})] + O(Σ_β β^{−2}) + O(B²/H) = 2c₂ log B + O(1) + O(B²/H).

For B ≤ H^{1/2} this is 2c₂ log B + O(1). Adding P = 0 and dividing by 2H + 1:

  M₁(B) := Σ_{|P|≤B} Pr(E_P) = (c₂ log B + O(1)) / H.  (1.1)

**Step 5 (pairs).** Let P ≠ P′. If their x-coordinates differ, fix every coefficient except (d, g). The two equations g + x_P d = r_P and g + x_{P′} d = r_{P′} have at most one solution. If the x-coordinates agree, use (e, g) instead. Hence Pr(E_P ∩ E_{P′}) ≤ (2H + 1)^{−2}. For B ≤ H^{1/4} there are at most (2B + 1)⁴ ≤ 81H ordered pairs, so

  M₂(B) := Σ_{P≠P′} Pr(E_P ∩ E_{P′}) ≤ 81H/(2H + 1)² ≤ 21/H.

**Step 6.** By the Bonferroni inequalities, M₁ − M₂ ≤ Pr(∪ E_P) ≤ M₁. ∎

## 2. Theorem 2 (uniform upper bound up to height H)

**Theorem 2.** For 1 ≤ B ≤ H,

  Pr(∃ P, |P| ≤ B, f(P) = 0) ≤ (9 log B + 10)/H.

*Proof.* Let P ≠ 0 with |x| = β ≥ |y|. Fix (b, c, e) and put m = bxy + cy² + ey. A solution needs |ax² + dx + m| ≤ H. Write w = ax + d. Then |xw + m| ≤ H allows at most 2H/β + 1 values of w. For each w, the pair (a, d) satisfies d ≡ w (mod β) and |d| ≤ H, so there are at most 2H/β + 1 pairs. Once (a, d) is chosen, g is determined. For β ≤ H this gives

  Pr(E_P) ≤ (2H/β + 1)²/(2H + 1)³ ≤ 9H²/(β²(2H + 1)³) ≤ 9/(8Hβ²).

Now take the union bound: 1/(2H + 1) + Σ_{β≤B} 8β · 9/(8Hβ²) ≤ (1 + 9(1 + log B))/H. ∎

## 3. Theorem 3 (degree two breaks the 1/H law)

**Theorem 3.** Pr(f has an integral zero) ≥ (c₂/4 − o(1)) log H / H. In particular the main theorem of IntegralZerosOfRandomPlaneCurves (for fixed d ≥ 3, the probability of an integral zero is ≍_d 1/H) fails at d = 2. The reason is visible in the proof. Pr(E_P) is of size 1/(H|P|^d), so the sum over P converges exactly when d ≥ 3; at d = 2 it diverges logarithmically, and the pair estimate of Step 5 shows the events are nearly disjoint.

*Proof.* Immediate from Theorem 1 with B = ⌊H^{1/4}⌋, and c₂ > 0 (φ ≥ 0, and φ = ½ near the axes by (Φ1)). ∎

## 4. Theorem 4 (elliptic conics contribute at most H^{−1+ε})

**Theorem 4.** For every ε > 0, Pr(D < 0 and f has an integral zero) ≪_ε H^{−1+ε}.

*Proof.* Assume D < 0, and replace f by −f if necessary so that Q is positive definite. Its Gram matrix M = [[a, b/2], [b/2, c]] has det M = |D|/4 and λ_max ≤ a + c ≤ 2H, so λ_min ≥ |D|/(8H). At a zero P with |P| = β ≥ 1,

  λ_min β² ≤ Q(P) = −dx − ey − g ≤ 3Hβ,

so β ≤ 24H²/|D|. Zeros with β ≤ H are covered by Theorem 2, which contributes O(log H / H).

Now fix Q and a dyadic range β ∈ [B, 2B] with H ≤ B ≤ 24H²/|D|. Every candidate P lies in the ellipse {Q ≤ 6HB}. That ellipse has area 12πHB/|D|^{1/2} and perimeter ≪ (HB/λ_min)^{1/2} ≪ H B^{1/2}/|D|^{1/2} ≤ HB/|D|^{1/2}. The unit squares centred at its lattice points are disjoint and lie in its 1-neighbourhood, so it contains ≪ HB/|D|^{1/2} + 1 lattice points.

For one such P with |x| = β > H, fix e. Then dx + g takes the prescribed value for at most 2 pairs (d, g): two solutions satisfy |x||d − d′| = |g − g′| ≤ 2H, so |d − d′| ≤ 1. Hence Pr_{d,e,g}(E_P) ≤ 2/(2H + 1)². Summing over P and over the dyadic B,

  Pr(∃ zero with |P| ≥ H | Q) ≪ (H · H²/|D|^{3/2} + log H)/H² = H/|D|^{3/2} + log H/H².

Finally, for k ≥ 1, #{(a, b, c) ∈ [−H, H]³: 4ac − b² = k} ≤ Σ_{|b|≤H} 2τ(b² + k) ≪_ε H^{1+ε}, since b² + k ≤ 5H². So Pr(D = −k) ≪_ε H^{−2+ε}. Averaging over Q,

  Σ_k Pr(D = −k) H/k^{3/2} ≪_ε H^{−1+ε} ζ(3/2). ∎

*Remark.* A finer count would give O(1/H). The continuous model gives Pr(E_P, D < 0) ≈ H^{−1}|P|^{−5/2}, which is summable; Theorem 4 does not need this.

## 5. Theorem 5 (square discriminant is rare)

**Theorem 5.** Pr(D is a square, including 0) ≪ (log H)²/H.

*Proof.* If D is a square, Q factors over Q, and by Gauss's lemma Q = (αx + βy)(γx + δy) with integer coefficients. Then a = αγ and c = βδ. If ac ≠ 0, the choice of (a, c), divisors α | a and β | c, and signs determines (γ, δ) and hence b. That gives at most Σ_{a,c} 4τ(|a|)τ(|c|) ≪ (H log H)² forms. If ac = 0, there are at most 2(2H + 1)² forms. Divide by (2H + 1)³. ∎

## 6. Theorem 6 (where the mass sits)

**Theorem 6.** Pr(integral zero) = Pr(integral zero and D > 0 a non-square) + O_ε(H^{−1+ε}). Moreover Pr(integral zero) → 0.

*Proof.* The first statement is Theorems 4 and 5. For the second: an integral zero of f gives a nontrivial integral zero of the ternary form F = aX² + bXY + cY² + dXZ + eYZ + gZ², whose six coefficients are independent and uniform in the box. Bhargava, Cremona, Fisher, Jones and Keating ("What is the probability that a random integral quadratic form in n variables has an integral zero?", IMRN 2016, arXiv 1502.05992) show that this probability tends to 0 for n ≤ 3. This step is cited; we did not re-derive it for the box model. ∎

**Interpretation.** By Theorem A, Step 6(iii), of QuadraticSystemsInThreeUnknownsAreDecidable, a nondegenerate conic with D > 0 a non-square has, after completing the square, its integral points in finitely many orbits of the norm-one unit group of an order in Q(√D). Its smallest integral point can have height as large as exp(O(H)). This is the only class in which integral zeros can lie far beyond the polynomial range. Theorems 1–5 show that every other class contributes H^{−1+o(1)}.

## 7. Conjecture 7 and heuristic (OPEN)

**Conjecture 7.** Pr(integral zero) = (log H)^{−θ+o(1)} for some θ > 0. In particular Pr / (log H / H) → ∞.

*Heuristic.* In the continuous model the expected number of integral zeros with |P| ∈ [T, 2T] is ≈ c/H for every T. For |P| ≤ H^{1/2} this is proved in Step 4; beyond that it is not. For a Pell-type conic with unit ε = e^R, an orbit puts about log 2 / R points into each dyadic range, and the typical R is ≈ D^{1/2} ≍ H. Matching the two counts suggests that the probability of a zero is of the same order as the probability of everywhere local integral solubility, modulo a class-group factor. The local factor decays like a power of log H, as for isotropy of ternary forms.

*What a proof needs.* One needs equidistribution of the Pell orbits ε^k·α (mod 2aD) for typical D ≍ H². Alternatively, one needs a count of pairs (f, P) with |P| ∈ [T, 2T] for T ≥ H^{1/2}; there the box condition on (d, e, g) sees each line {dx + ey = m} at most once, and Step 2 breaks down. The input that is unconditionally available is elementary: #{D ≤ X: ε_D ≤ X^K} ≪_K X^{1/2+o(1)}, by counting solutions of u² − Dv² = ±4 with u ≤ 2X^K. So almost all regulators exceed K log D, but this alone does not separate orbits at the required scale.

## What is new relative to the sources

- Theorems 1–3. The closest known result is our own IntegralZerosOfRandomPlaneCurves (degree ≥ 3, ≍ 1/H). Poonen–Voloch ("Random Diophantine equations") treat local solubility and the Hasse principle in high degree or many variables, not integral points on affine conics. We know of no published asymptotic for small-height integral zeros of random affine conics, but we searched only lightly.
- Theorems 4–5. These are elementary counting. The closest known statement is the folklore count of reducible binary quadratic forms (≍ H² log H). Theorem 4 is new as stated, as far as we know.
- Theorem 6. It combines Bhargava–Cremona–Fisher–Jones–Keating (the ternary isotropy probability tends to 0) with the above. The new part is locating the mass in the class with non-square D > 0.
- Targets (A) and (C) gave no new theorem. Effective representation by ternary forms under GRH is already known for the named cases. Ono–Soundararajan (1997) treat Ramanujan's form x² + y² + 10z² under GRH. Lemke Oliver (2014) proves, under GRH, that the remaining candidate regular ternary forms of Jagy–Kaplansky–Schiemann are regular. Rouse (2014) gives the 451 theorem under GRH. The unconditional effective versions are blocked by Siegel's ineffective lower bound for L(1, χ), which no input from our repository notes touches. Our one-value-pairing classification (repository note OneValueIntegralPairings) concerns decision complexity of edge-labelled bilinear systems. We found no implication from it for genus or spinor-genus behaviour of the associated lattices.

## Enumeration-only data

Program: conic_mc.cpp (C++, g++ -O2 -std=c++17; Monte Carlo, fixed seed). It samples f, searches |P| ≤ B, and estimates c₂ by Monte Carlo on the density at 0 (δ = 5·10⁻³).

| H | B | samples | Pr | H·Pr | zeros: D<0 / D square / D>0 non-square |
|---|---|---|---|---|---|
| 10³ | 5 | 2·10⁶ | 7.88·10⁻³ | 7.88 | 4177 / 76 / 11512 |
| 10³ | 30 | 2·10⁵ | 1.43·10⁻² | 14.26 | 570 / 19 / 2262 |
| 10⁵ | 5 | 2·10⁶ | 8.1·10⁻⁵ | 8.10 | 50 / 0 / 112 |

- From B = 5 to B = 30, H·Pr increases by 6.37 over Δ log B = 1.79, giving slope 3.56. This agrees with c₂ ≈ 3.83 up to sampling error.
- H·Pr at fixed B is stable from H = 10³ to 10⁵, consistent with Theorem 1.
- The share of elliptic zeros falls as B grows, consistent with Theorem 4 and the remark after it.
- Monte Carlo estimate: c₂ ≈ 3.83.

## Open questions

1. (Conjecture 7) Determine the order of Pr(f has an integral zero) for random affine conics. Is it (log H)^{−θ+o(1)}, and what is θ? Is it at least ≫ (log H)^{1+δ}/H?
2. Is Pr(D < 0 and integral zero) ~ c/H, with an explicit c?
3. The three-variable analogue: a random polynomial of degree ≤ 2 in three variables (an affine quadric surface). By the Siegel mass formula and strong approximation for Spin, integral points there should obey a local-global principle up to spinor obstructions, and the probability should be a product of local densities. Prove it, with an explicit Euler product.
4. (Target A) Give an unconditional effective bound N₀(q) such that, for a positive-definite ternary quadratic polynomial q, every n > N₀ that is locally represented and not in a spinor-exceptional class is represented by q. The obstruction is the Siegel zero. Even an effective version for the one form x² + y² + 10z² is open.

## Credits

- C. L. Siegel; F. Grunewald and D. Segal; A. Baker and J. Coates; D. Poulakis (inputs to QuadraticSystemsInThreeUnknownsAreDecidable).
- M. Bhargava, J. E. Cremona, T. Fisher, N. G. Jones and J. P. Keating (isotropy probability of random integral quadratic forms, arXiv 1502.05992).
- B. Poonen and J. F. Voloch (random Diophantine equations).
- W. Duke and R. Schulze-Pillot (representation of integers by ternary forms, Invent. Math. 1990).
- K. Ono and K. Soundararajan (Ramanujan's ternary form, Invent. Math. 1997).
- R. J. Lemke Oliver (regular ternary forms under GRH, 2014).
- J. Rouse (quadratic forms representing all odd integers, 2014).
- W. C. Jagy, I. Kaplansky and A. Schiemann (candidate regular ternary forms).
- C. F. Gauss (Gauss's lemma; three squares).
- C. L. Siegel (class number lower bound).
