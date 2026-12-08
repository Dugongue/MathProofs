# Differentiable germ problems in the plane: proofs

Written proof, not independently audited.

## 0. Setting and notation

A system is P = (P₁,…,P_s), P_σ ∈ Z[x₁,…,x_n, y₁,…,y_m]; V = {P = 0} ⊂ Rⁿ × R^m. A C^k germ solution is a C^k map F on a neighbourhood of 0 with P(x, F(x)) ≡ 0. m = (x₁,…,x_n) is the maximal ideal of R[[x]]. For a C^k germ F, T_kF denotes its Taylor polynomial of order k at 0. Sol(𝒞) is the set of systems solvable in germs of class 𝒞.

Two elementary facts are used throughout.

**Fact 0.1.** If g ∈ R[x] and g(x) = o(|x|^k) as x → 0, then g ∈ m^{k+1}. *Proof.* If g_d is the lowest non-zero homogeneous part with d ≤ k, choose u with g_d(u) ≠ 0; then g(tu)/t^d → g_d(u) ≠ 0, contradicting g(tu) = o(t^k). ∎

**Fact 0.2 (removable point; `HomogeneousGermProblemsInThePlane`, Lemma 0.3).** If f is continuous near 0, C^k off 0, and every ∂^αf with |α| ≤ k has a limit at 0, then f is C^k near 0.

## 1. The regularity threshold (any n)

**Input (strong Artin approximation, used as cited).** Let K be a field and f ∈ K[[x₁,…,x_n]][y₁,…,y_m]^s. There is β = β_f: N → N such that for every c ∈ N and every ŷ ∈ K[[x]]^m with f(x, ŷ) ∈ m^{β(c)}, there is y ∈ K[[x]]^m with f(x, y) = 0 and y − ŷ ∈ m^c. (M. Artin 1969 for the henselisation of a localised polynomial ring; Pfister–Popescu 1975 for complete local rings; statement as in G. Rond, *Artin approximation*, Section on strong approximation.)

**Input (Artin 1968, used as cited).** A system of analytic equations over R{x} with a formal solution ŷ has, for every c, a convergent solution y ≡ ŷ mod m^c. (Artin 1969: same with algebraic power series for polynomial systems.)

**Theorem 1.** Let P be a system, β = β_P over K = R. If P has a C^k germ solution F with k + 1 ≥ β(c), then P has a real-analytic (indeed Nash) germ solution G with T_{c−1}G = T_{c−1}F. In particular, with K_P := max(β(1) − 1, 0): a C^{K_P} germ solution implies an analytic one with the same value at 0.

*Proof.* Let T := T_kF, a polynomial map. Since F − T = o(|x|^k), and P is Lipschitz in y on a compact neighbourhood of (0, F(0)) uniformly in x near 0,
  P(x, T(x)) = P(x, T(x)) − P(x, F(x)) = O(|F(x) − T(x)|) = o(|x|^k).
By Fact 0.1, P(x, T) ∈ m^{k+1} ⊂ m^{β(c)}. Strong approximation with ŷ = T gives a formal solution ŷ' ≡ T mod m^c. Artin's theorems give a convergent (and an algebraic) solution G ≡ ŷ' ≡ T mod m^c. A convergent power series defines a real-analytic germ, and T_{c−1}G = T_{c−1}T = T_{c−1}F. ∎

**Corollary 2.**
1. For germs at 0 ∈ Rⁿ, every n: Sol(C^∞) = Sol(C^ω) = ⋂_{k<∞} Sol(C^k).
2. Put ord(P) := sup{k : P ∈ Sol(C^k)} ∈ {−1, 0, 1, …} ∪ {∞}. Then either ord(P) = ∞, or ord(P) < K_P.
3. ord(P) = ∞ is decidable (it is C^∞ solvability, `RealFunctionRingsDimensionDichotomy` Theorem 7).

*Proof.* (1) ⊂ is trivial. If P ∈ Sol(C^k) for all k, take k = K_P in Theorem 1. (2) If ord(P) ≥ K_P then P ∈ Sol(C^{K_P}), so P is analytically solvable and ord(P) = ∞. (3) By (1). ∎

*Remark.* For n ≥ 3 and each fixed finite k, "ord(P) ≥ k" is undecidable (Theorem 8 of the dichotomy folder). So no computable bound on K_P can be uniform in a way that decides a fixed k; Corollary 2 does not decide finite k in any dimension.

**Proposition 3 (strict chain).** For every k ≥ 0 the system y³ = x₁^{3k+1} (one unknown, any n ≥ 1) is C^k- but not C^{k+1}-solvable.

*Proof.* y ↦ y³ is a bijection of R, so the only solution is F = x₁^{k+1/3} (real cube root of x₁^{3k+1}). Its k-th x₁-derivative is a non-zero multiple of x₁^{1/3}, continuous; the (k+1)-st is a multiple of x₁^{−2/3}, unbounded. All other partial derivatives vanish. ∎

## 2. A decidable necessary condition in the plane

From now on n = 2 and 1 ≤ k < ∞. Write R[x]_{≤k}^m for polynomial maps of degree ≤ k (a real vector space of dimension m·(k+1)(k+2)/2, with coordinates the coefficients).

**Definition.** P satisfies A_k if there are T ∈ R[x]_{≤k}^m and a continuous germ solution F with F − T = o(|x|^k).

**Lemma 4.0.** C^k-solvable ⇒ A_k. *Proof.* Take T = T_kF. ∎

**Theorem 4.** A_k is decidable.

*Proof.* We run the argument of `ContinuousGermProblemsInThePlane` (Lemma 1.1, Lemma 2.1, Theorem A) with extra parameters. For t = (T, ε, r) ∈ R^N × R × R put

  X(T, ε, r) := {(θ, y) ∈ S¹ × R^m : (rθ, y) ∈ V, |y − T(rθ)| ≤ ε r^k},

empty if ε ≤ 0 or r ≤ 0. This is a semialgebraic family over Q of compact sets (V is closed). Let S' be the set of t for which τ: X(t) → S¹ has a continuous section.

*Step 1: S' is semialgebraic and computable.* Exactly Lemma 2.1 of the cited package: Lemma 1.1 there (circle-valued triviality, from Coste's triviality theorem for families of functions) applies to any semialgebraic family of compact sets over a parameter space of any dimension; on each piece of the computed partition the section question is decided at one real algebraic point by Theorem 2 of the dichotomy folder.

*Step 2: characterisation.* A_k holds iff

  (★) ∃T [ (0, T(0)) ∈ V ∧ ∃ε₀ > 0 ∀ε ∈ (0, ε₀) ∃η > 0 ∀r ∈ (0, η): (T, ε, r) ∈ S' ].

⇒: let F, T witness A_k. Then F(0) = T(0) and (0, T(0)) ∈ V. Given ε > 0 pick η with |F(x) − T(x)| ≤ ε|x|^k for |x| < η; then θ ↦ (θ, F(rθ)) is a section of X(T, ε, r) for r < η.

⇐: fix T as in (★). The proof of ⇐ in Theorem A of the cited package applies verbatim to the two-parameter family (ε, r) ↦ X(T, ε, r): Lemma 1.1 on a cell band W = {0 < ε < ε₁, 0 < r < ξ(ε)} adjacent to {r = 0}; W meets S' by (★); along the path γ(t) = (ε(t), r(t)) with ε(t), r(t) → 0 the section over γ(1) is transported to sections s_t of X(T, γ(t)) jointly continuous in (t, θ). Define F(x) := y-component of s_{r⁻¹(|x|)}(x/|x|) for x ≠ 0 and F(0) := T(0). Then (x, F(x)) ∈ V, F is continuous off 0, and |F(x) − T(x)| ≤ ε(r⁻¹(|x|))·|x|^k with ε(r⁻¹(|x|)) → 0. So F − T = o(|x|^k); in particular F is continuous at 0, and (0, F(0)) ∈ V because V is closed.

*Step 3.* (★) is a first-order sentence over Q once S' is computed; Tarski–Seidenberg decides it. ∎

*Remark.* The only change from the C⁰ case is the tube radius ε r^k instead of ε, and the parameters T; both keep the family semialgebraic.

**Proposition 5 (strictness).**
1. y² = x₁² + x₂² is C⁰-solvable and fails A₁.
2. For k ≥ 1, with c := k + 2, N := 3k + 5 and D := (x₂ − x₁²)² + x₁^{2c}, the system y·D = x₁^N satisfies A_k (with T = 0) and has no C^k germ solution.

*Proof.* (1) F = |x| is a solution. Any continuous solution is ±|x| near 0 (connectedness of the punctured disc). If F − T = o(|x|) with T = a + L·x, then a = 0 and |x| ∓ L·x = o(|x|), false along a ray where L·x ≤ 0.

(2) D > 0 off 0 (D = 0 forces x₁ = 0, then x₂ = 0). So any solution equals f := x₁^N/D off 0. Since D ≥ x₁^{2c}, |f| ≤ |x₁|^{N−2c} = |x₁|^{k+1}, so f extends continuously by 0 and f = o(|x|^k): A_k holds with T = 0. Suppose F is a C^k solution; then F = f off 0 and ∂_{x₂}^kF is bounded near 0. Put u := x₂ − x₁², a := |x₁|^c, φ(v) := 1/(1 + v²). Along x₁ = t fixed, f = t^N a^{−2} φ(u/a), so ∂_{x₂}^k f = t^N a^{−2−k} φ^{(k)}(u/a). φ is not a polynomial, so φ^{(k)}(v₀) ≠ 0 for some v₀. At the points (t, t² + |t|^c v₀) → 0,
  |∂_{x₂}^k f| = |φ^{(k)}(v₀)|·|t|^{N − c(k+2)} = |φ^{(k)}(v₀)|·|t|^{3k+5−(k+2)²},
and 3k + 5 − (k + 2)² = −(k² + k − 1) < 0 for k ≥ 1. This is unbounded. ∎

The system in (2) has finite generic fibres, so its C^k solvability is also decided by the rigid-germ theorem; the point is that A_k alone does not decide it.

## 3. A decidable sufficient condition in the plane

Write c, d for cos θ, sin θ. For T ∈ R[x]_{≤k}^m put

  R_σ(r, c, d, w) := P_σ(rc, rd, T(rc, rd) + r^k w) ∈ R[r, c, d, w], w ∈ R^m.

**Definition.** P satisfies N_k if there are T ∈ R[x]_{≤k}^m and integers e_σ ≥ 0 such that, for every σ:
- (i) R_σ = r^{e_σ} R̃_σ with R̃_σ ∈ R[r, c, d, w];
- (ii) R̃_σ(0, c, d, 0) = 0 for all (c, d) ∈ S¹;
- (iii) the s × m matrix M(c, d) := ∂_w R̃(0, c, d, 0) has rank s for every (c, d) ∈ S¹.

**Theorem 6.** N_k implies the existence of a C^k germ solution, which is moreover C^{k,1} near 0 and real-analytic off 0. N_k is decidable.

*Proof. Sufficiency.* Put Φ(r, θ, v) := R̃(r, cos θ, sin θ, M(θ)ᵀv) for v ∈ R^s. Φ is real-analytic on R × (R/2πZ) × R^s, Φ(0, θ, 0) = 0 by (ii), and ∂_vΦ(0, θ, 0) = M(θ)M(θ)ᵀ is invertible by (iii). By the implicit function theorem at each (0, θ₀, 0), uniqueness of the implicit solution near v = 0, and compactness of the circle, there are δ > 0 and a real-analytic v(r, θ) on (−δ, δ) × S¹ with v(0, θ) = 0 and Φ(r, θ, v(r, θ)) = 0. Put w := Mᵀv. Then w is analytic and w(0, θ) = 0, so w = r·w₁ with w₁ analytic on (−δ, δ) × S¹.

Define F(x) := T(x) + |x|^{k+1} w₁(|x|, x/|x|) for 0 < |x| < δ, F(0) := T(0). For x = rθ, P_σ(x, F(x)) = R_σ(r, c, d, w(r, θ)) = r^{e_σ}Φ_σ(r, θ, v(r, θ)) = 0. At x = 0 the equation holds by continuity.

Regularity: G(x) := |x|^{k+1} w₁(|x|, x/|x|) is real-analytic off 0. In polar coordinates ∂_{x₁} = c ∂_r − (d/r)∂_θ and ∂_{x₂} = d ∂_r + (c/r)∂_θ. Applying j of these to r^{k+1}a(r, θ) with a analytic on [0, δ) × S¹ gives a sum of terms r^{k+1−j'}b(r, θ) with j' ≤ j and b analytic on [0, δ) × S¹. Hence ∂^αG = O(|x|^{k+1−|α|}) on |x| ≤ δ/2 for |α| ≤ k + 1. For |α| ≤ k these tend to 0, so G is C^k with vanishing derivatives at 0 (Fact 0.2), and the derivatives of order k are Lipschitz since those of order k + 1 are bounded off 0. So F = T + G is C^{k,1}.

*Decidability.* deg_r R_σ ≤ deg P_σ·k, so e_σ ranges over a finite set. For each choice of (e_σ), conditions (i)–(iii) are a first-order formula in the coefficients of T: (i) says that the coefficients of r^j, j < e_σ, in R_σ (polynomials in T, c, d, w) vanish identically, i.e. finitely many polynomial equations in T; (ii) and (iii) quantify over (c, d) with c² + d² = 1, and (iii) says some s × s minor is non-zero. The existence of T is one more block of quantifiers. Tarski–Seidenberg decides it. ∎

*Remarks.*
- N_k ⇒ (C^k-solvable) ⇒ A_k, so N_k ⇒ A_k. N_k needs s ≤ m and a submersive rescaled limit; its relation to the weighted homogeneous and rigid classes is not analysed here.
- Sanity check with y² = x₁² + x₂², k = 1: T = a + L·x forces a = 0 and R = r²((L·θ + w)² − 1), e = 2, R̃(0, θ, 0) = (L·θ)² − 1, which cannot vanish for all θ. Consistent with Proposition 5(1).

## 4. Where the general case is stuck

A C^k germ solution is T + r^k w(r, θ) with (r∂_r)^a ∂_θ^b w → 0 for a + b ≤ k (equivalently, in log-polar coordinates s = log r, all (s, θ)-derivatives of w of order ≤ k tend to 0 as s → −∞), and w solves R(r, θ, w) = 0. A_k keeps only w → 0. The C⁰ argument transports one section along a band of parameters by a topological trivialisation, which destroys derivatives. N_k replaces the trivialisation by the implicit function theorem at the limit r = 0, which needs submersivity there.

The general case needs a trivialisation of the rescaled family that preserves C^k sections with derivative bounds uniform as r → 0. The obstacles are already visible in the plane away from 0. Half-branches of the discriminant emanate from 0 and force transverse one-variable C^k conditions along them, as in y³ = x₂⁴, where every solution is C¹ but not C² along the whole x₁-axis. Positive-dimensional fibres allow the section to move between strata. A uniform version of the Bierstone–Campesato / Fefferman–Luli semialgebraic-section theorems for non-convex pointwise constraints would be one route.

## 5. Inputs

- Strong Artin approximation for R[[x₁,…,x_n]] (Artin 1969; Pfister–Popescu 1975; statement as in Rond's survey, arXiv:1506.04717). Used as cited.
- Artin 1968 (analytic approximation) and Artin 1969 (algebraic approximation). Used as cited.
- `ContinuousGermProblemsInThePlane`: Lemma 1.1, Lemma 2.1, Theorem A (with Coste's triviality theorem for families of functions).
- `RealFunctionRingsDimensionDichotomy`: Theorem 2 (continuous sections over curves), Theorem 7 (C^∞ germs), Theorem 8 (C^k germs, n ≥ 3).
- Implicit function theorem (real-analytic, with compact parameter set); Tarski–Seidenberg.

## 6. Weakest steps

1. Theorem 1 relies on the exact form of strong approximation (existence of β for every system over R[[x]]). We did not reread the original papers.
2. Theorem 4 relies on the parameter version of Lemma 2.1 of the C⁰ package. The parameters T enter the family polynomially, and Lemma 1.1 there is stated for any parameter space, so no new argument is needed. It inherits that package's weakest step (Coste's theorem over the real algebraic numbers, for computability).
3. In Theorem 6, the gluing of local implicit solutions over the circle uses the uniqueness part of the implicit function theorem near v = 0 on overlaps. This is standard.
