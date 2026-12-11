# Proofs: the sharp-constant tier law

Written proof, not independently audited.

## 0. Conventions

A set or function is *semialgebraic over ℚ* if it is definable in (ℝ, +, ·, <, 0, 1). R_alg denotes the real algebraic numbers. A real x is *computable* if there is an algorithm that outputs rationals q_k with |x − q_k| ≤ 2^{−k}. It is *left-c.e.* if x = sup of a computable sequence of rationals, and *right-c.e.* if −x is left-c.e.

## 1. Tier I

**Theorem 1.** Let X ⊆ ℝ^m be compact and semialgebraic over ℚ. Let f: X → ℝ ∪ {+∞} be lower semicontinuous, not identically +∞, with the graph of f on {f < ∞} semialgebraic over ℚ. Then c = min_X f exists, is real algebraic, and a polynomial P ∈ ℤ[t] with P(c) = 0, together with an isolating interval for c, is computable from the defining formulas.

*Proof.* A lower semicontinuous function on a compact set attains its infimum, and c < ∞ because f is not identically +∞. Let V = f(X) ∩ ℝ. It is the projection of the graph, hence semialgebraic over ℚ (Tarski–Seidenberg). A semialgebraic subset of ℝ defined over ℚ is a finite union of points and open intervals whose endpoints lie in R_alg ∪ {±∞}, because o-minimality of the real field makes every endpoint ℚ-definable, and every ℚ-definable real is algebraic. Since c = min V is such an endpoint or point, c ∈ R_alg.

For computability, let φ(e) be the formula defining V. Then c is the unique real satisfying

ψ(e) :≡ φ(e) ∧ ∀e′ (φ(e′) → e ≤ e′).

Quantifier elimination over ℚ, by an effective procedure such as cylindrical algebraic decomposition, turns ψ into a quantifier-free formula, a Boolean combination of sign conditions p_i(e) ⋈ 0 with p_i ∈ ℤ[e]. The solution set is the single point {c}, so c is a root of some p_i that is not identically zero. If every p_i vanished identically, the solution set would be ∅ or ℝ. Real root isolation for that p_i (Sturm sequences), tested against the sign conditions, outputs an isolating interval. ∎

**Corollary 1.** For every N ≥ 2, each of the following is real algebraic, with a computable defining polynomial:
(a) the minimal Coulomb energy E(N) = min Σ_{i<j} |x_i − x_j|^{−1} over (S²)^N;
(b) the minimal Riesz s-energy Σ |x_i − x_j|^{−s} for rational s > 0;
(c) the optimal Tammes value max_{config} min_{i<j} ⟨x_i, x_j⟩, as a cosine;
(d) max Π_{i<j} |x_i − x_j|. Hence the optimal logarithmic energy min Σ −log|x_i − x_j| equals −log of a real algebraic number.

In particular the value 58.85323061170244816… determined in Hexagon 2612.01219 is a real algebraic number.

*Proof.* X = (S²)^N is compact and semialgebraic over ℚ. For (a) and (b) with s = a/b, introduce r_ij > 0 with r_ij^{2b} = |x_i − x_j|^{2a}. Set f = Σ r_ij^{−1} on configurations with distinct points and f = +∞ on collisions. f is lower semicontinuous, because each term tends to +∞ at a collision, and its finite part has a semialgebraic graph: clear denominators in e·Π r_ij = Σ Π_{(k,l)≠(i,j)} r_kl. Apply Theorem 1. For (c), apply Theorem 1 to −min_{i<j}⟨x_i, x_j⟩, which is continuous and semialgebraic. For (d), apply it to −Π |x_i − x_j| = −Π r_ij. For log energy, min Σ −log r_ij = −log max Π r_ij. ∎

**Remark (instances).**
(i) K_G(d, n), defined below, is a tier-I constant. Fix n and normalize ‖A‖_{∞→1} = 1, a compact semialgebraic set of matrices. The vector value SDP_d(A) is a maximum over the compact set (S^{d−1})^{2n} of a polynomial, so it is continuous and semialgebraic in A.
(ii) For fixed dimension d, the incompatibility visibility η(k, n, d) of 2612.00398 is the optimum of a semialgebraic problem over a compact set: k POVMs with n outcomes on ℂ^d, a parent POVM, and visibility in [0, 1]. Its value is therefore algebraic. The universal value (1 + cos(π/9))/3, attained in dimension 8, is a root of 8(3v−1)³ − 6(3v−1) − 1, consistent with Theorem 1.
(iii) The rational critical exponents on compact semialgebraic domains in 2612.01248 are the exponent form of tier I. In the plane, the order of vanishing of a semialgebraic function germ at a point of a curve is rational, by Puiseux. In general, Łojasiewicz exponents are rational (Bochnak–Risler).

## 2. Tier II: the merging modulus for Grothendieck constants

For a real m×n matrix A, set

‖A‖_{∞→1} = max_{s∈{±1}^m, t∈{±1}^n} Σ a_ij s_i t_j,
SDP_d(A) = max_{u_i, v_j ∈ S^{d−1}} Σ a_ij ⟨u_i, v_j⟩,
K_G(d, N) = sup { SDP_d(A)/‖A‖_{∞→1} : A ≠ 0 of size at most N×N },
K_G(d) = sup_N K_G(d, N).

‖·‖_{∞→1} is a norm, so the quotient is defined for A ≠ 0.

**Lemma 2.1 (ball = sphere).** For any w_i, z_j in the closed unit ball B^d,
Σ a_ij ⟨w_i, z_j⟩ ≤ SDP_d(A).

*Proof.* The expression is linear in each w_i separately, so its maximum over B^d is attained on S^{d−1}, one index at a time. If the linear functional is zero, any unit vector attains it. The same applies to each z_j. ∎

**Theorem 2.** Let 0 < ε < 1/2. Let 𝒩 ⊆ S^{d−1} be an ε-net, meaning every point of S^{d−1} lies within Euclidean distance ε of 𝒩, and let N = |𝒩|. Then

(1 − 2ε)·K_G(d) ≤ K_G(d, N) ≤ K_G(d).

One can take N ≤ (1 + 2/ε)^d.

*Proof.* The right-hand inequality is trivial. Fix A ≠ 0 of size m×n, and unit vectors u_i, v_j attaining SDP_d(A). Let ν(x) ∈ 𝒩 be a point of the net with |x − ν(x)| ≤ ε. Then

Σ a_ij⟨u_i, v_j⟩ − Σ a_ij⟨ν(u_i), ν(v_j)⟩ = Σ a_ij⟨u_i − ν(u_i), v_j⟩ + Σ a_ij⟨ν(u_i), v_j − ν(v_j)⟩.

Each sum is ε times an expression of the form in Lemma 2.1, so each is at most ε·SDP_d(A). Hence

Σ a_ij⟨ν(u_i), ν(v_j)⟩ ≥ (1 − 2ε)·SDP_d(A). (★)

Now merge the sites. For k, l ∈ 𝒩, define the N×N matrix A′ by A′_{kl} = Σ{a_ij : ν(u_i) = k, ν(v_j) = l}. The left side of (★) equals Σ_{k,l} A′_{kl}⟨k, l⟩ ≤ SDP_d(A′).

Every sign pattern (s′_k, t′_l) for A′ pulls back to the pattern s_i = s′_{ν(u_i)}, t_j = t′_{ν(v_j)} for A, with the same value. So ‖A′‖_{∞→1} ≤ ‖A‖_{∞→1}.

If A′ = 0, then (★) gives (1 − 2ε)·SDP_d(A) ≤ 0, which forces SDP_d(A) = 0 and makes the claim for A trivial. Otherwise

(1 − 2ε)·SDP_d(A) ≤ SDP_d(A′) ≤ K_G(d, N)·‖A′‖_{∞→1} ≤ K_G(d, N)·‖A‖_{∞→1}.

Take the supremum over A. The standard volume argument gives the net-size bound: a maximal ε-separated set is an ε-net, and the disjoint balls of radius ε/2 around its points lie in the ball of radius 1 + ε/2. ∎

**Variants.**
(a) The complex constant K_G^ℂ(d), with vectors in ℂ^d and unimodular scalars in place of signs, satisfies the same proof with Re⟨·,·⟩ and an ε-net of the unit sphere of ℂ^d = ℝ^{2d}, so N ≤ (1+2/ε)^{2d}. Merging requires nets for both the scalars and the vectors. Use the vector net as above. On the scalar side, pull back the unimodular pattern in exactly the same way.
(b) The positive-semidefinite constant K_G⁺(d) uses PSD A, one family u_i, and Σ a_ij⟨u_i, u_j⟩. Lemma 2.1 is replaced by Cauchy–Schwarz for the PSD form, Σ a_ij⟨w_i, z_j⟩ ≤ (Σ a_ij⟨w_i, w_j⟩)^{1/2}(Σ a_ij⟨z_i, z_j⟩)^{1/2}, together with convexity of the quadratic form in each w_i, which puts its maximum over the ball on the sphere. The merged matrix A′ = PᵀAP, with P the 0/1 assignment matrix, is again PSD.

**Corollary 2.1 (computability).** K_G(d), K_G^ℂ(d) and K_G⁺(d) are computable reals.

*Proof.* Given k, put ε = 2^{−k−3} and N = ⌊(1 + 2/ε)^d⌋. Construct an explicit ε-net, for example from a fine rational grid on the cube projected to the sphere, and note that only N enters the inequality. By Theorem 1 and Remark (i), compute q with |q − K_G(d, N)| ≤ 2^{−k−3}. Since K_G(d) ≤ 2 (Krivine's bound K_G < 1.783 is enough), Theorem 2 gives 0 ≤ K_G(d) − K_G(d, N) ≤ 2ε·K_G(d)/(1−2ε) ≤ 2^{−k−1}. Hence |K_G(d) − q| ≤ 2^{−k}. ∎

So "K_G(d) < q" and "K_G(d) > q" are both Σ⁰₁. An upper bound K_G(d) < q has a finite certificate: K_G(d, N_ε) < (1−2ε)q, a statement of the first-order theory of the real field. A lower bound is certified by a single finite matrix.

**Corollary 2.2 (Werner threshold).** Let p_c be the largest p such that the two-qubit Werner state p|ψ⁻⟩⟨ψ⁻| + (1−p)𝟙/4 admits a local hidden-variable model for all projective measurements. Acín–Gisin–Toner proved p_c = 1/K_G(3). Hence p_c is computable. With the bounds 1.44063581809 < K_G(3) ≤ 1.4452157418528 claimed in Hexagon 2612.01243, 0.691938 ≤ p_c < 0.694138. (Arithmetic: 1/1.4452157418528 = 0.6919382…, and 1/1.44063581809 = 0.6941379….)

## 3. Constants without a rank bound

**Proposition 3 (incompatibility).** Fix k measurements and n outcomes. η(k, n, d) is the largest visibility η such that every k-tuple of n-outcome POVMs on ℂ^d, mixed with white noise at visibility η, is jointly measurable. It is nonincreasing in d, because any tuple on ℂ^d embeds into ℂ^{d+1} by adding a block. The dimension-free value η*(k, n) = inf_d η(k, n, d) is right-c.e. If η*(k, n) = η(k, n, d₀) for some d₀, it is algebraic.

*Proof.* Each η(k, n, d) is a tier-I constant by Remark (ii), so it is computable uniformly in d, and the infimum of a uniformly computable sequence is right-c.e. If the infimum is attained, it equals a tier-I value. ∎

For (k, n) = (3, 4), 2612.00398 shows that the infimum is attained at d = 8, with value (1 + cos(π/9))/3. Theorem 2 has no analogue here. A merging modulus would have to compress POVMs in large dimension into small dimension, and none is known. This is the open question in the README.

**Proposition 4 (tier III is one-sided, and every left-c.e. real occurs).** Let C = sup_n C_n with (C_n) uniformly computable. Then C is left-c.e., "C > q" is Σ⁰₁, "C ≤ q" is Π⁰₁, and "C ≥ q" ⇔ ∀j ∃n C_n > q − 2^{−j} is Π⁰₂. Conversely, every left-c.e. real α equals sup_n of a computable sequence of rationals, each of which is a tier-I constant over a one-point space. If α is not computable, no computable merging modulus can exist, because such a modulus would make α computable as in Corollary 2.1.

*Proof.* Each claim is immediate from the definitions, plus the standard fact that a left-c.e. real with a computable modulus of convergence is computable. ∎

## 4. Why the tier is the law

Theorems 1–2 and Propositions 3–4 give the following certificate table.

| Tier | Lower bound | Upper bound | Value |
|---|---|---|---|
| I | finite (real-closed-field sentence) | finite | algebraic |
| II | finite (one matrix, e.g. 2612.01243's 7984×7984) | finite (via the modulus) | computable |
| III | finite | Π⁰₁ only | left-c.e., can be noncomputable |

The 2612.01243 upper bounds for K_G(3) and K_G(4) are of the tier-II kind. They are produced by a second-variation argument, not by Theorem 2, but Theorem 2 guarantees that some finite certificate of every true upper bound K_G(d) < q exists.
