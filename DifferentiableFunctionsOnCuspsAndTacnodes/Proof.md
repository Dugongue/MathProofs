# C^k functions on plane curves with cusps and tacnodes: an exact trace criterion and decidability of Hilbert's tenth problem

Status: written proof, not independently audited.

Throughout, 1 ≤ k < ∞ is fixed. Q^rc denotes the field of real algebraic numbers. For a closed set X ⊂ R², C^k(X) is the ring of restrictions to X of C^k functions on R². For closed X this equals the ring of functions that are locally restrictions of C^k germs (partitions of unity). H10(R) asks whether a polynomial system P(x, y, w) = 0 with integer coefficients has a solution w ∈ R^m, the coordinates x, y serving as constants.

## 0. Results

A singular point a of a reduced plane curve is a **double point** if the curve has multiplicity 2 at a. These are the A_{n−1} points: nodes (n = 2), cusps y² = x³ and y² = x^{2l+1}, tacnodes y² = x⁴ and y(y − x²) = 0, and so on.

- **Theorem A (trace criterion at a double point).** Near a double point, a function on the curve that is semialgebraic on each half-branch is a C^k restriction iff its even part has a Taylor polynomial of order k and its odd part, divided by the half-width of the curve, has a Taylor polynomial of order k − 1. The necessity half holds for arbitrary functions.
- **Theorem B (germs).** At a double point a of a plane algebraic curve X over Q^rc, H10 for the ring of germs at a of C^k functions on X is decidable. Every solvable system has a solution that is semialgebraic on each half-branch.
- **Theorem C (global).** Let X ⊂ R² be a real algebraic curve over Q^rc each of whose singular points is ordinary (smooth branches, distinct tangents) or a double point. Then H10(C^k(X)) is decidable.

Theorem C covers the cusp {y² = x³} and the tacnode {y(y − x²) = 0}, named as open cases in the folder `RealFunctionRingsDimensionDichotomy` (problem O1), and every curve y² = p(x), p ∈ Q^rc[x]. Singular points of multiplicity ≥ 3 with tangential branches, such as the E₆ point y³ = x⁴, the D₄-type point y(y − x²)(y + x²) = 0 or y³ = x⁵, remain open.

## 1. Local normal form at a double point

Let a be a double point of the reduced plane curve X = {f = 0}, f ∈ Q^rc[x, y]. After a translation and a rational linear change of coordinates, a = 0 and the y-axis is not in the tangent cone. Then f(0, y) has order exactly 2. By Weierstrass preparation for Nash germs (algebraic power series),

  f = unit · (y² + b(x) y + c(x)) = unit · ((y − φ(x))² − D(x)),  φ := −b/2, D := b²/4 − c,

with φ, D Nash germs at 0. D ≢ 0 because f is reduced, and ord₀ D =: n ≥ 2 because a is singular. Write D(x) = x^n u(x) with u Nash and u(0) ≠ 0.

The map Ψ(x, y) := (x, y − φ(x)) is a Nash diffeomorphism near 0. It carries X to X′ := {Y² = D(x)} and induces an isomorphism of the rings of C^k germs on X and X′. So we may assume X = {y² = D(x)} near 0.

**Sides.** A *real side* is σ ∈ {+1, −1} with σ^n u(0) > 0. On a real side, for 0 < σx < ε, the points of X are (x, ±β(x)) with

  β(x) := |x|^ν √|u(x)|,  ν := n/2 ≥ 1.

These are the two half-branches h_σ^± over that side. If there is no real side, a is an isolated point of X. Put t := |x|. Then β ≍ t^ν, and β is a Puiseux series in t on each real side.

**Even and odd parts.** For a function g on X near 0 and a real side σ, write g_±(x) := g(x, ±β(x)) and

  g_e(x) := (g_+(x) + g_-(x))/2,  g_o(x) := (g_+(x) − g_-(x))/2.

Call g *Puiseux* if every g_± is given near 0 by a convergent Puiseux series in t. Every semialgebraic g_± is Puiseux (BCR, Puiseux theorem for semialgebraic germs of one variable). For Puiseux functions, ψ = o(t^r) implies ψ^{(j)} = o(t^{r−j}) for every j: differentiate the series termwise.

## 2. Theorem A

**Theorem A.** Let X = {y² = D(x)} near 0 as in §1, and let g be a function on X near 0.

(⇒) If g = F|_X with F ∈ C^k near 0, then there are polynomials P₀ of degree ≤ k and P₁ of degree ≤ k − 1 such that on every real side

  (i) g_e(x) = P₀(x) + o(|x|^k),  (ii) g_o(x)/β(x) = P₁(x) + o(|x|^{k−1}).

(⇐) If g is Puiseux, g is continuous at 0, and (i), (ii) hold with one pair (P₀, P₁) for all real sides, then g = F|_X near 0 for some F ∈ C^k(R²).

Vector-valued g are treated componentwise.

### Proof of (⇒)

1. Let T be the Taylor polynomial of F of order k at 0, and G := F − T. Then G ∈ C^k and ∂^αG(0) = 0 for |α| ≤ k.
2. For 0 ≤ j ≤ k, the function ∂_y^jG(·, 0) is C^{k−j} with vanishing (k−j)-jet at 0. Hence ∂_y^jG(x, 0) = o(|x|^{k−j}).
3. Taylor's formula in y with integral remainder gives

     G(x, y) = Σ_{j<k} y^j ∂_y^jG(x, 0)/j! + R(x, y),  |R(x, y)| ≤ |y|^k sup_{|y′|≤|y|} |∂_y^kG(x, y′)|/k!.

   As ∂_y^kG is continuous and vanishes at 0, R(x, ±β(x)) = o(t^{νk}).
4. *Even part.* G_e(x) = Σ_{j even} β^j ∂_y^jG(x, 0)/j! + R_e = Σ_{j even} o(t^{k + j(ν−1)}) + o(t^{νk}) = o(t^k), since ν ≥ 1.
5. *Odd part.* G_o(x) = Σ_{j odd} β^j ∂_y^jG(x, 0)/j! + R_o. The j = 1 term is o(t^{k+ν−1}), and the terms with j ≥ 3 are o(t^{k + j(ν−1)}) ⊂ o(t^{k+ν−1}). Moreover νk ≥ k + ν − 1, since (ν − 1)(k − 1) ≥ 0. Hence G_o = o(t^{k+ν−1}).
6. *Contribution of T.* On X, T(x, ±β) = Σ c_{ab} x^a (±β)^b. Its even part is Σ_{b even} c_{ab} x^a D^{b/2}, a Nash function of x; let P₀ be its Taylor polynomial of order k. Its odd part is β·Q(x) with Q := Σ_{b odd} c_{ab} x^a D^{(b−1)/2}, also Nash; let P₁ be the Taylor polynomial of Q of order k − 1. Then:
   - g_e = T_e + G_e = P₀ + o(t^k), which is (i);
   - g_o/β = Q + G_o/β = P₁ + o(t^{k−1}) + o(t^{k+ν−1}/t^ν) = P₁ + o(t^{k−1}), which is (ii).

   P₀ and P₁ do not depend on the side. ∎

### Proof of (⇐)

Put T(x, y) := P₀(x) + y P₁(x) and g̃ := g − T|_X. On each real side:
- g̃_e = g_e − P₀ = o(t^k);
- g̃_o = β·(g_o/β − P₁) = β·h, with h := g_o/β − P₁ = o(t^{k−1}).

Both are Puiseux, because β is. Write h_σ for h on side σ.

**Even part.** Let e(x) := g̃_e(x) on real sides and e := 0 elsewhere. On each real side, e is a convergent Puiseux series in t all of whose exponents exceed k. Termwise differentiation shows e ∈ C^k on the closed side with e^{(j)}(x) → 0 as x → 0 for j ≤ k. Glued across 0 (with 0 on non-real sides), e ∈ C^k(R). Put E(x, y) := e(x). E is C^k and restricts on X to g̃_e on both half-branches.

**Odd part.** Let s₀ > k − 1 be the smallest Puiseux exponent occurring in h, over the real sides (if h ≡ 0 there is nothing to do). Then

  |h^{(a)}(x)| ≤ C t^{s₀−a}  for 0 ≤ a ≤ k + 1, 0 < t < ε.   (2.1)

Let φ(x, y) := y h(x), defined and real-analytic on {x ≠ 0, x on a real side}. On X, φ(x, ±β) = ±β h = g̃_o on h^±. Define a field (Φ_α)_{|α|≤k} on the closed set A := X ∩ B̄_r by:
- Φ_α(P) := ∂^αφ(P) for P ≠ 0;
- Φ_α(0) := 0.

We show it is a Whitney field of class C^k. By Whitney's extension theorem it is then the k-jet field of some O ∈ C^k(R²), and O|_X = φ|_X = g̃_o (with sign) on the half-branches, and O(0) = 0.

Only derivatives with α = (a, b), b ≤ 1, are non-zero:
- ∂^{(a,0)}φ = y h^{(a)};
- ∂^{(a,1)}φ = h^{(a)}.

At P ∈ X with |x_P| = t, (2.1) gives

  |Φ_{(a,0)}(P)| ≤ C t^{ν+s₀−a},  |Φ_{(a,1)}(P)| ≤ C t^{s₀−a}.   (2.2)

Define the weights e(a, 0) := ν + s₀ − a and e(a, 1) := s₀ − a. For |γ| = a + b ≤ k, using s₀ > k − 1 and ν ≥ 1:

  κ_γ := e(γ) + |γ| − k > 0.   (2.3)

Indeed κ_{(a,0)} = ν + s₀ − k > ν − 1 ≥ 0 and κ_{(a,1)} = s₀ + 1 − k > 0. Since |γ| ≤ k, this gives e(γ) > 0 in particular. So every Φ_α is continuous on A, including at 0.

**Whitney remainders.** Let R_α(P, Q) := Φ_α(Q) − Σ_{|β|≤k−|α|} Φ_{α+β}(P)(Q − P)^β/β!. We need R_α(P, Q) = o(|P − Q|^{k−|α|}) uniformly as P, Q ∈ A, |P − Q| → 0. Away from 0 this holds because φ is smooth on a neighbourhood of X ∖ {0} and the two half-branches over a side are at distance ≥ c t^ν, so close pairs lie on one branch locally. It remains to show that |R_α(P, Q)|/|P − Q|^{k−|α|} ≤ C·(max(|x_P|, |x_Q|))^κ with κ := min_γ κ_γ ∧ 1 > 0. Let d := |P − Q|, t := |x_P|, u := |x_Q|.

*Case P = 0 or Q = 0.* These are special cases of Case 2 below, with the convention that the term involving the point 0 vanishes.

*Case 1: x_P ≠ 0 and |x_Q − x_P| ≤ t/2.* Then x_P and x_Q have the same sign, and the segment [P, Q] lies in {|x| ≥ t/2, |y| ≤ C t^ν}, where φ is analytic. Also d ≤ |x_Q − x_P| + |y_P| + |y_Q| ≤ C t. Taylor's formula for ∂^αφ along [P, Q] gives |R_α| ≤ C d^{k+1−|α|} sup_{[P,Q]} |D^{k+1}φ|. The only (k+1)-st derivatives are:
- y h^{(k+1)}, bounded by C t^{ν+s₀−k−1};
- h^{(k)}, bounded by C t^{s₀−k}.

Hence

  |R_α|/d^{k−|α|} ≤ C d (t^{ν+s₀−k−1} + t^{s₀−k}) ≤ C (t^{ν+s₀−k} + t^{s₀−k+1}),

and both exponents are positive.

*Case 2: |x_Q − x_P| > |x_P|/2.* Put M := max(t, u). Then:
- u ≤ t + |x_Q − x_P| < 3|x_Q − x_P|;
- t < 2|x_Q − x_P|;
- so M ≤ 3|x_Q − x_P| ≤ 3d, and d ≤ 2M + C M^ν ≤ C M.

Estimate the terms of R_α separately, using (2.2), u, t ≤ M and e(γ) > 0. The first term:

  |Φ_α(Q)|/d^{k−|α|} ≤ C M^{e(α)}·M^{−(k−|α|)} = C M^{κ_α}.

For the sum, with γ = α + β:

  |Φ_γ(P)| d^{|β|}/d^{k−|α|} = |Φ_γ(P)| d^{|γ|−k} ≤ C M^{e(γ)} M^{|γ|−k} = C M^{κ_γ},

using d ≍ M and |γ| ≤ k. All exponents are positive by (2.3).

So (Φ_α) is a Whitney field of class C^k on A. Let O be a C^k extension given by Whitney's theorem. Then F := T + E + O is C^k near 0. On h^± we have F = T + g̃_e ± β h = T + g̃ = g, and F(0) = P₀(0) = lim g_e = g(0). ∎

**Remarks.**
- n = 2 (a node) gives the known criterion at ordinary double points: equal k-jets along both branches.
- For the cusp y² = x³ (ν = 3/2), condition (ii) for k = 1 rejects f = ±x^{5/4} on the two half-branches, since x^{5/4}/x^{3/2} = x^{−1/4}. This is the example of `RealFunctionRingsSingularCurves` §5.
- In Puiseux language, for y² = x³: g is a C^k restriction iff the Puiseux exponents ≤ k of g_+ + g_- are integers and those ≤ k + 1/2 of g_+ − g_- lie in {3/2, 5/2, 7/2, …}.
- Without the Puiseux hypothesis, (⇐) can fail even in the smooth case: (i) and (ii) control values, not derivatives.

## 3. Theorem B (germs)

**Theorem B.** Let a be a double point of a plane real algebraic curve X over Q^rc. There is an algorithm deciding, for systems P(x, y, w) = 0 over Z, whether there is a C^k germ w at a on X (a germ of a map X → R^m that is the restriction of a C^k germ on R²) with P(·, w) ≡ 0 on X near a. If one exists, one exists that is semialgebraic on each half-branch.

*Proof.*
1. *Coordinates.* Compute the coordinates of §1. A rational linear change makes the y-axis non-tangent. On each real side σ, the two half-branches are graphs y = ψ_σ^±(x) of semialgebraic functions over Q^rc. The data of §1 on that side are β = (ψ⁺ − ψ⁻)/2 and φ = (ψ⁺ + ψ⁻)/2. The Nash change Ψ only enters the proof, not the criterion. If there is no real side, a is isolated, and the answer is "yes" iff P(a, w) = 0 has a real solution (Tarski–Seidenberg).
2. *The set W.* Let V := {(z, w) : z ∈ X, P(z, w) = 0}, which is closed. For x on side σ, let W_σ(x) := V_{h_σ^+(x)} × V_{h_σ^-(x)} ⊂ R^m × R^m. For P₀ ∈ (R[x]_{≤k})^m and P₁ ∈ (R[x]_{≤k−1})^m put

     Λ(x; p, q) := max( |(p + q)/2 − P₀(x)|/|x|^k, |(p − q)/(2β(x)) − P₁(x)|/|x|^{k−1} ),
     μ_σ(x) := inf { Λ(x; p, q) : (p, q) ∈ W_σ(x) }  (∈ [0, ∞]).

3. *Criterion.* A solution germ exists iff there are P₀, P₁ such that μ_σ(x) → 0 as σx → 0⁺ for every real side σ.
   - *Necessity.* Let w be a solution and F a C^k extension near a, transported by Ψ. Theorem A (⇒) gives P₀, P₁ with Λ(x; w(h_σ^+(x)), w(h_σ^-(x))) → 0. Since (w(h^+), w(h^-)) ∈ W_σ(x), we get μ_σ → 0.
   - *Sufficiency.* For 0 < σx < ε, W_σ(x) ≠ ∅ and closed, and Λ(x; ·) is continuous and coercive, because β(x) > 0. So the minimum is attained. By semialgebraic choice there are semialgebraic (p_σ(x), q_σ(x)) in the argmin set. Shrinking ε, they are continuous (indeed Nash) on 0 < σx < ε.
   - Define w on h_σ^± by p_σ, q_σ, and w(a) := P₀(0). Since Λ → 0, we get (p + q)/2 → P₀(0) and (p − q)/2 = β·O(1) → 0, so w is continuous at a. Also (a, P₀(0)) ∈ V because V is closed. Each component of w is Puiseux and satisfies (i), (ii) of Theorem A with (P₀, P₁).
   - So w is a C^k germ by Theorem A (⇐), and it solves the system.
4. *Decidability.* The criterion is the first-order sentence

     ∃ P₀, P₁ ∀ η > 0 ∃ ε > 0 ∀ σ ∀ x (0 < σx < ε ⇒ ∃ (p, q) ∈ W_σ(x): Λ(x; p, q) ≤ η),

   with σ ranging over the computed real sides, over Q^rc and with semialgebraic data. Tarski–Seidenberg decides it. ∎

## 4. Theorem C (global)

**Theorem C.** Let X ⊂ R² be a real algebraic curve over Q^rc whose singular points are ordinary or double points. For 1 ≤ k < ∞, H10(C^k(X)) is decidable.

*Proof.* Use the framework of Theorem 5 of `RealFunctionRingsDimensionDichotomy`:
- a graph structure on X with Nash arcs and vertices, including all singular points;
- components C_e of V over the arcs, finitely many choices;
- the one-sided jet sets J^k_±(C) of `RealFunctionRingsOneVariable` (Lemma 5.1);
- the flexibility Lemma 5.4 of that folder, which joins Nash germs lying in one stratum of a component over an arc by a C^∞ section.

**Criterion.** V has a C^k section over X iff there are components C_e such that:
1. at every nonsingular vertex, the one-sided k-jet sets of the two adjacent components intersect;
2. at every ordinary singular vertex, the condition of Theorem 5 there holds (a common Taylor polynomial T whose one-sided jets along the half-branches lie in J^k_+(C_h));
3. at every double point a, the condition of Theorem B holds with W_σ(x) replaced by C_σ^+(x) × C_σ^-(x), where C_σ^± are the chosen components on the arcs containing h_σ^±;
4. at isolated points, fibres are non-empty.

**Necessity.** A C^k section restricted to an arc is a connected section, so it lies in one component. Conditions 1 and 2 hold as in Theorem 5. Condition 3 follows from Theorem A (⇒), exactly as in Theorem B.

**Sufficiency.**
- At a double point, the argmin construction of Theorem B inside the closed sets C_σ^+(x) × C_σ^-(x) yields semialgebraic half-sections. They are Nash on 0 < σx < ε and, after shrinking, each lies in one stratum. By Theorem A they define a C^k germ on X at a.
- At ordinary and nonsingular vertices, use Lemma 5.1 and Lemma 3.6 as in Theorem 5.
- Join consecutive germs over each arc by Lemma 5.4.
- The resulting section is locally a C^k restriction at every point: along arcs by smoothness and a tubular retraction; at vertices by the local statements. It is globally in C^k(X) by a partition of unity, as X is closed.

**Decidability.** Every condition is first-order in finitely many real parameters (jets, P₀, P₁) over semialgebraic data computable from X and P. The choices of components are finitely many. ∎

**Corollaries.** H10(C^k(X)) is decidable for:
- the cusps y² = x^{2l+1} and the curves y² = p(x), p ∈ Q^rc[x];
- the tacnode y(y − x²) = 0, which is carried to (y − x²/2)² = x⁴/4 by a polynomial automorphism of R² that preserves C^k(R²) and the constants;
- every plane curve all of whose singular points are A_n points or ordinary.

## 5. What remains open

- **C^k at singular points of multiplicity ≥ 3 with tangential branches** (E₆: y³ = x⁴; y³ = x⁵; three mutually tangent smooth branches).
  - With three or more half-branches over a side, there is no single reflection exchanging them. The even/odd split must be replaced by the divided-difference (Newton) scheme across the branches y = ψ_i(x).
  - The expected criterion: the j-th divided difference of g over the branches, divided by the corresponding products of branch distances, has an order-(k − j) Taylor expansion. The sufficiency proof would need the analogue of the field φ = Σ_j ∏_{i<j}(y − ψ_i) h_j(x). The estimates of §2 then require control of ψ_i − ψ_l and of their derivatives, which holds (Puiseux), but the Case 2 bookkeeping was not completed.
- **Space curves** with double points of embedding dimension 3. The local Nash normal form is different.
- **Germs at 0 ∈ R² (C⁰, C^k) for systems with positive-dimensional generic fibres.** Not addressed here.

## 6. Inputs

- H. Whitney, *Analytic extensions of differentiable functions defined in closed sets*, Trans. AMS 36 (1934): the extension theorem for Whitney fields.
- Bochnak–Coste–Roy, *Real Algebraic Geometry*: Puiseux expansions of semialgebraic germs, semialgebraic choice, Nash functions, Tarski–Seidenberg, cylindrical decomposition.
- Weierstrass preparation for algebraic (Nash) power series.
- The folders `RealFunctionRingsDimensionDichotomy` (Theorem 5, Lemma 3.6, graph structure) and `RealFunctionRingsOneVariable` (Lemmas 5.1, 5.4).
- Context, not used: E. Bierstone and J.-B. Campesato, arXiv:2610.07210 (semialgebraic C^m solutions of linear systems on curves); C. Fefferman and G. K. Luli, arXiv:2101.06334.

## 7. Weakest steps

1. Case 2 of the Whitney estimate, especially the claim d ≍ M, and the uniformity of the remainder away from 0. These are written out above but checked once.
2. Theorem C inherits the written-proof status of Theorem 5 and Lemmas 5.1 and 5.4 of the companion folders.
3. The claim that every double point has the Nash normal form (y − φ)² = x^n u, with the half-branches graphs over x after a rational linear change. This is standard Weierstrass preparation, cited and not reproved.
