# C^k functions on real algebraic space curves: a fibre-jet criterion and decidability of Hilbert's tenth problem

Status: written proof, not independently audited.

Throughout, 0 ≤ k < ∞ is fixed and N ≥ 2. Q^rc is the field of real algebraic numbers. For a closed set X ⊂ R^N, C^k(X) is the ring of restrictions to X of C^k functions on R^N. For closed X this equals the ring of functions that are locally restrictions of C^k germs (partition of unity). H10(R) asks whether a polynomial system P(z, w) = 0 with integer coefficients has a solution w ∈ R^m. The coordinates z = (z_1, …, z_N) serve as constants.

## 0. Results

- **Theorem 1 (fibre-jet criterion).** At a point a of a real algebraic curve X ⊂ R^N, write coordinates (x, y) ∈ R × R^{N−1} with the hyperplane {x = 0} meeting the tangent cone of X at a only in a. A function g on X that is Puiseux on each half-branch is a C^k restriction near a if and only if two things exist:
  - a polynomial T of degree ≤ k with T(a) = g(a);
  - for each half-branch m, Puiseux coefficients c_{m,β}(x) (β ∈ N^{N−1}, |β| ≤ k, with c_{m,0} = g_m) such that the fibre polynomials Φ_m := Σ c_{m,β}(x)(y − ψ_m(x))^β satisfy (A) ∂_y^β(Φ_m − T) = o(|x|^{k−|β|}) at the branch point, and (B) ∂_y^β(Φ_m − Φ_l) = o(|ψ_m − ψ_l|^{k−|β|}) at the point of branch l, for any two half-branches on the same side.

  For a function that is not Puiseux, the necessity direction still holds, with arbitrary coefficient functions.
- **Theorem 2 (germs).** For every point a of a real algebraic curve X ⊂ R^N over Q^rc, H10 for the ring of C^k germs on X at a is decidable. Every solvable system has a solution that is semialgebraic on each half-branch.
- **Theorem 3 (global).** For every real algebraic curve X ⊂ R^N over Q^rc and every 1 ≤ k < ∞, H10(C^k(X)) is decidable.

Together with the earlier results for C⁰, C^∞, C^ω and Nash rings (folder `RealFunctionRingsDimensionDichotomy`), this closes the C^k column of the dimension dichotomy on the decidable side, for every real algebraic curve in every R^N.

The previous step, `DifferentiableFunctionsOnPlaneCurveSingularities`, built interpolants from the values of g alone, with nodes on a line. In R^{N−1} the nodes need not be poised, and planar projection does not preserve C², as shown in §6 there. The criterion here sidesteps both problems: the transverse jets are unknowns, and the conditions on them are pointwise in x. Smoothness in x comes for free from Puiseux expansions, and semialgebraic choice supplies Puiseux unknowns. The proof also re-proves the planar theorem without the node-set lemma.

## 1. Set-up

Let a = 0 ∈ X = Z(f_1, …, f_s), with the f_i ∈ Q^rc[z], and X of dimension ≤ 1 near 0. The tangent cone of X at 0 is a finite union of half-lines. So for a generic rational linear form, after a rational linear change of coordinates, the coordinate x satisfies: there are ε, C₀ > 0 with

  X ∩ {|z| < ε} ⊂ {|y| ≤ C₀|x|}.   (1.1)

This change preserves C^k(R^N) and the polynomials of degree ≤ k.

**Half-branches.** The set X ∩ {0 < σx < ε, |y| < ε} (σ = ±1) is a finite union of semialgebraic arcs ending at 0. On each arc, x is semialgebraic and non-zero, hence strictly monotone near 0. So, after shrinking ε, each arc is the graph of a semialgebraic map ψ_m: (0 < σx < ε) → R^{N−1}, for m = 1, …, r_σ. The maps are pairwise distinct at every x (distinct arcs are disjoint), and every point of X near 0 with x ≠ 0 lies on exactly one of them. In t := |x|, each ψ_m is a vector of convergent Puiseux series with all exponents ≥ 1 by (1.1). Hence

  |ψ_m^{(c)}(x)| ≤ C t^{1−c}  (c ≥ 0).   (1.2)

Write P_m(x) := (x, ψ_m(x)). For m ≠ l on the same side, let λ_{ml} := ord_t |ψ_m − ψ_l| ∈ Q, λ_{ml} ≥ 1. Then c t^{λ_{ml}} ≤ |ψ_m − ψ_l| ≤ C t^{λ_{ml}}.

**Puiseux functions.** A function h of x on a side is *Puiseux* if it is a convergent Puiseux series in t for small t. If h is Puiseux and h = o(t^ρ), then its smallest exponent exceeds ρ, so |h^{(e)}| ≤ C t^{s−e} for some s > ρ and all e ≤ k + 1. Semialgebraic functions of one variable are Puiseux near 0 (after shrinking ε). Sums, products and quotients by non-vanishing Puiseux functions are Puiseux.

**Fibre polynomials.** Given functions c_{m,β}(x) ∈ R (or R^m) for |β| ≤ k, put

  Φ_m(x, y) := Σ_{|β|≤k} c_{m,β}(x) (y − ψ_m(x))^β.

So ∂_y^βΦ_m(P_m(x)) = β! c_{m,β}(x). The conditions of Theorem 1, for a polynomial T of degree ≤ k, are:

  (A) ∂_y^β(Φ_m − T)(P_m(x)) = o(t^{k−|β|}) for all m and |β| ≤ k;
  (B) ∂_y^β(Φ_m − Φ_l)(P_l(x)) = o(|ψ_m(x) − ψ_l(x)|^{k−|β|}) for all m ≠ l on the same side and |β| ≤ k,

as σx → 0⁺, on each side σ.

**Theorem 1.** Let g be a function on X near 0, with g_m(x) := g(P_m(x)).
- (⇒) If g = F|_X with F ∈ C^k(R^N), then T := (Taylor polynomial of F of order k at 0) and c_{m,β} := ∂_y^βF(P_m)/β! satisfy T(0) = g(0), c_{m,0} = g_m, (A) and (B).
- (⇐) If there are T of degree ≤ k with T(0) = g(0) and **Puiseux** c_{m,β} with c_{m,0} = g_m satisfying (A) and (B), then g = F|_X near 0 for some F ∈ C^k(R^N).

Vector-valued g are treated componentwise.

## 2. Necessity

Put G := F − T. It is C^k and its k-jet at 0 vanishes, so ∂^γG(z) = o(|z|^{k−|γ|}) for |γ| ≤ k.

*(A).* ∂_y^β(Φ_m − T)(P_m) = ∂_y^βF(P_m) − ∂_y^βT(P_m) = ∂_y^βG(P_m) = o(|P_m|^{k−|β|}) = o(t^{k−|β|}), since |P_m| ≤ (1 + C₀)t.

*(B).* Fix x and put u := ψ_m(x), v := ψ_l(x) and Δ := v − u. The polynomial ∂_y^βΦ_m(x, ·) is the Taylor polynomial of order k − |β| of y ↦ ∂_y^βF(x, y) at u. By Taylor's formula with integral remainder (valid for C^{k−|β|} functions, k − |β| ≥ 0):

  ∂_y^βF(x, v) − ∂_y^βΦ_m(x, v) = Σ_{|γ|=k−|β|} (k−|β|)/γ! · Δ^γ ∫_0^1 (1−θ)^{k−|β|−1} [∂_y^{β+γ}F(x, u + θΔ) − ∂_y^{β+γ}F(x, u)] dθ

for k − |β| ≥ 1, and the left side equals ∂_y^βF(x, v) − ∂_y^βF(x, u) when |β| = k. The segment lies in the ball of radius (1 + C₀)t about 0. Let ω be the modulus of continuity of the order-k derivatives of F on that ball, with ω(r) → 0 as r → 0. Then the right side is ≤ C ω(Ct)|Δ|^{k−|β|}. Since ∂_y^βΦ_l(P_l) = ∂_y^βF(P_l), this is (B). ∎

## 3. Sufficiency

Put g̃ := g − T|_X and Ψ_m := Φ_m − T. Then Ψ_m(P_m) = g̃(P_m), and (A), (B) hold for Ψ in place of Φ with T = 0. (B) is unchanged because Ψ_m − Ψ_l = Φ_m − Φ_l. We construct a C^k Whitney field on A := X ∩ B̄_ρ, ρ small, vanishing at 0 with order-0 part g̃. Whitney's extension theorem then gives O ∈ C^k(R^N) with O|_A = g̃, and F := T + O.

Fix a side σ and let Γ := {σx > 0, |y| ≤ 2C₀σx}, a convex cone containing the half-branches.

**Lemma 3.1 (flatness).** There is s > k such that |∂^γΨ_m(x, y)| ≤ C t^{s−|γ|} on Γ ∩ {t < ε′}, for all m and all |γ| ≤ k + 1.

*Proof.* Expand Ψ_m = Σ_β d_β(x)(y − ψ_m(x))^β. Here d_β = ∂_y^βΨ_m(P_m)/β! is Puiseux, because the c's and ψ_m are Puiseux and T is a polynomial. By (A), d_β = o(t^{k−|β|}), so |d_β^{(e)}| ≤ C t^{s_β−e} with s_β > k − |β|.

Each factor y_j − ψ_{m,j}(x) has the following bounds on Γ:
- it is O(t);
- ∂_{y_j} of it is 1, and every further derivative of that vanishes;
- ∂_x^c of it is O(t^{1−c}), by (1.2).

By Leibniz, ∂^γ of d_β(x)(y − ψ_m)^β is O(t^{s_β+|β|−|γ|}). Put s := min_β(s_β + |β|) > k. ∎

**The field.** For P = P_m(x) ∈ A with x ≠ 0, let J_P be the Taylor polynomial of order k of Ψ_m at P, in all N variables. Let J_0 := 0. Then J_P(P) = Ψ_m(P_m) = g̃(P) and J_0(0) = 0 = g̃(0). Put Φ_α(P) := ∂^αJ_P(P). We must show

  R_α(P, Q) := ∂^α(J_Q − J_P)(Q) = o(|P − Q|^{k−|α|}) uniformly as |P − Q| → 0 in A.   (3.1)

Let d := |P − Q|, t := |x_P|, u := |x_Q| and M := max(t, u). By Lemma 3.1, |Φ_α(P)| ≤ C t^{s−|α|}.

**Case A: |x_Q − x_P| > t/2** (this includes P = 0, Q = 0, and points on opposite sides). Then M ≤ 3|x_Q − x_P| ≤ 3d. Expanding J_P about P,

  |R_α| ≤ |Φ_α(Q)| + Σ_{|β|≤k−|α|} |Φ_{α+β}(P)| d^{|β|}/β! ≤ C M^{s−|α|},

so |R_α|/d^{k−|α|} ≤ C M^{s−k} → 0.

**Case B: |x_Q − x_P| ≤ t/2.** Then P and Q are on the same side, t/2 ≤ u ≤ 3t/2, and d ≤ Ct by (1.1). The segment [P, Q] lies in the convex set Γ ∩ {t/2 ≤ |x| ≤ 3t/2}. Let P ∈ branch m and Q ∈ branch l, and split

  R_α = ∂^α(J_Q − T_QΨ_m)(Q) + ∂^α(T_QΨ_m − T_PΨ_m)(Q),

where T_Q is the Taylor polynomial of order k at Q.

*Second term.* By Taylor's theorem for ∂^αΨ_m along [P, Q] and Lemma 3.1 at order k + 1, it is ≤ C d^{k+1−|α|} t^{s−k−1} ≤ C d^{k−|α|} t^{s−k}.

*First term.* It equals ∂^α(Ψ_l − Ψ_m)(Q) = −∂^α(Φ_m − Φ_l)(Q). It vanishes if l = m. Let l ≠ m and λ := λ_{ml}.

- *Distance.* c t^λ ≤ |ψ_m(x_Q) − ψ_l(x_Q)| ≤ |ψ_m(x_Q) − ψ_m(x_P)| + |P − Q| ≤ C|x_Q − x_P| + d ≤ Cd. So d ≥ c t^λ.
- *Expansion.* Write Φ_m − Φ_l = Σ_{|β′|≤k} e_{β′}(x)(y − ψ_l(x))^{β′}, with e_{β′} = ∂_y^{β′}(Φ_m − Φ_l)(P_l)/β′! Puiseux. By (B), e_{β′} = o(t^{λ(k−|β′|)}), so |e_{β′}^{(c)}| ≤ C t^{s_{β′}−c} with s_{β′} > λ(k − |β′|).
- *Evaluation at Q.* Q = P_l(x_Q) lies on branch l, so every undifferentiated factor y_j − ψ_{l,j}(x) vanishes at Q. A Leibniz term of ∂^α(e_{β′}(y − ψ_l)^{β′}) at Q is therefore non-zero only if each of the |β′| factors receives at least one derivative. In particular |β′| ≤ |α|. If a′ x-derivatives go to e_{β′}, the term is at most
  C t^{s_{β′}−a′} · t^{|β′|−(|α|−a′)} = C t^{s_{β′}+|β′|−|α|}.
- *Comparison.* Since d^{k−|α|} ≥ c t^{λ(k−|α|)}, the ratio to d^{k−|α|} is at most C t^{η} with
  η = s_{β′} + |β′| − |α| − λ(k − |α|) = (s_{β′} − λ(k − |β′|)) + (λ − 1)(|α| − |β′|) > 0,
  because s_{β′} > λ(k − |β′|), λ ≥ 1 and |β′| ≤ |α|.

So in Case B, |R_α|/d^{k−|α|} ≤ C(t^{s−k} + t^{η_min}) with η_min > 0.

**Uniformity.** Let d → 0.
- In Case A the bound C M^{s−k} → 0.
- In Case B with t → 0 the bound → 0.
- In Case B with t ≥ t₀ > 0: if P and Q lie on different half-branches, then d ≥ c(t₀) > 0, so this does not occur in the limit. If they lie on the same half-branch, the first term vanishes and the second is ≤ C d t₀^{s−k−1} → 0.

Hence (3.1) holds, (Φ_α) is a C^k Whitney field on the compact set A, and Whitney's extension theorem finishes the proof. ∎

**Remarks.**
1. k = 0: (A) reduces to g_m → g(0), i.e. continuity. At a smooth point (one branch per side, two sides), (A) says that the transverse jets match T, and the C^k-ness of g along the branch is then automatic from Puiseux. This is the usual jet condition.
2. Plane curves (N = 2): Theorem 1 gives a second proof of the divided-difference criterion of `DifferentiableFunctionsOnPlaneCurveSingularities` for decidability purposes, without node sets or the ultrametric lemma. The divided-difference form is more explicit; the fibre-jet form generalises.
3. The example of §6 of that folder: X = (x, 0, 0) ∪ (x, x², 0) ∪ (x, 0, x²) with g = z. Take T = z and Φ_m = z for all m (c_{m,0} = z-coordinate of P_m, c_{m,e_z} = 1, others 0). Then (A) and (B) hold identically. The planar push-forward fails because one transverse variable cannot carry the jet (0, 1) in the z-direction.
4. Example where the transverse dimension matters. Let X ⊂ R³ be the union of the four curves (x, 0, 0), (x, x², 0), (x, 0, x²), (x, x², x²). Let g = 0 on the first three and g = x^p on the fourth. The four leading points (0, 0), (1, 0), (0, 1), (1, 1) of the cluster are not affinely interpolable, so the natural extension is |x|^{p−4}·yz, cut off to a conic neighbourhood of Γ. It vanishes on the first three and equals |x|^p on the fourth. For p = 4 it is the polynomial yz. For p > 4 its second derivatives are O(|x|^{p−4}) on Γ, so it is C². For 3 < p < 4 this particular extension is not C²; whether another one is, is decided by Theorem 1 (the answer is not needed here). The point is that the interpolating monomial is yz, of degree 2 in the transverse variables. No single transverse coordinate reproduces this.

## 4. Theorem 2 (germs)

**Theorem 2.** Let a be a point of a real algebraic curve X ⊂ R^N over Q^rc. There is an algorithm deciding, for P(z, w) ∈ Z[z, w_1, …, w_m], whether some C^k germ w at a of a map X → R^m (a restriction of a C^k germ on R^N) satisfies P(·, w) ≡ 0 on X near a. If one exists, one exists that is semialgebraic on each half-branch.

*Proof.*
1. *Data.* Compute a rational coordinate change achieving (1.1), then ε, C₀ and the half-branches ψ_m^σ, all semialgebraic over Q^rc (cylindrical decomposition). If there is no half-branch, a is isolated and the answer is whether P(a, w) = 0 has a real solution.
2. *The error functional.* Let V_z := {w : P(z, w) = 0}. Fix a side σ and x with 0 < σx < ε, and fix T ∈ (R[z]_{≤k})^m. The unknowns are:
   - values p_m ∈ V_{P_m(x)};
   - coefficients c_{m,β} ∈ R^m for 1 ≤ |β| ≤ k, with c_{m,0} := p_m.

   Let Λ(x; T, p, c) be the maximum, over components, of
   - |∂_y^β(Φ_m − T)(P_m)| / t^{k−|β|}, over all m and |β| ≤ k;
   - |∂_y^β(Φ_m − Φ_l)(P_l)| / |ψ_m − ψ_l|^{k−|β|}, over all m ≠ l and |β| ≤ k.

   Put μ_σ(x; T) := inf_{p,c} Λ ∈ [0, ∞].
3. *Criterion.* A solution germ exists iff there is T with P(a, T(a)) = 0 such that μ_σ(x; T) → 0 as σx → 0⁺ for each side σ.
   - *Necessity.* Let w = F|_X be a solution. Take T := Taylor polynomial of F, p_m := w(P_m), c_{m,β} := ∂_y^βF(P_m)/β!. Theorem 1 (⇒) gives Λ → 0, hence μ_σ → 0. Also T(a) = w(a) ∈ V_a.
   - *Sufficiency.* μ_σ is semialgebraic in x and tends to 0, so it is finite for small x. By semialgebraic choice there are semialgebraic (p(x), c(x)) with Λ(x; T, p(x), c(x)) ≤ μ_σ(x) + |x|. These are Puiseux after shrinking ε, and Λ → 0 is exactly (A) and (B). Define w := p_m(x) at P_m(x) and w(a) := T(a). Theorem 1 (⇐), applied componentwise, shows that w is a C^k germ. P(·, w) = 0 holds on X near a by construction.
4. *Decidability.* The criterion is the sentence

     ∃T [P(a, T(a)) = 0 ∧ ∀η > 0 ∃ε′ > 0 ∀σ ∀x (0 < σx < ε′ ⇒ ∃p ∃c (p_m ∈ V_{P_m(x)} ∀m ∧ Λ(x; T, p, c) ≤ η))].

   It is first-order over Q^rc. The number of half-branches per side and all data are computed. Tarski–Seidenberg decides it. ∎

## 5. Theorem 3 (global)

**Theorem 3.** For every real algebraic curve X ⊂ R^N over Q^rc and every 1 ≤ k < ∞, H10(C^k(X)) is decidable.

*Proof.* This is the proof of Theorem 3 of `DifferentiableFunctionsOnPlaneCurveSingularities`, with Theorem 2 above at each singular point. That proof runs in the framework of §3 of `RealFunctionRingsDimensionDichotomy`, which is already stated for X ⊂ R^N:
- the graph structure (Lemma 3.1 there: vertices, Nash arcs with monotone coordinates, Hardt trivialisations of V over arcs);
- the one-sided k-jet sets of `RealFunctionRingsOneVariable` (Lemma 5.1) at nonsingular vertices, using a Nash coordinate along the arc;
- the flexibility Lemma 5.4 there, joining semialgebraic germs in one stratum of a component over an arc by a C^∞ section.

At a nonsingular point, C^k germs on X are the C^k functions of a Nash arc parameter, because a nonsingular curve germ is a Nash submanifold with a Nash tubular retraction.

*Criterion.* V := {(z, w) : z ∈ X, P(z, w) = 0} has a C^k section over X iff there is a choice of components C_e, one for each arc, such that:
1. at nonsingular vertices, the one-sided k-jet sets of the adjacent components meet;
2. at each singular vertex a, the condition of Theorem 2 holds with V_{P_m(x)} replaced by the fibre of the component chosen on the arc containing the half-branch m;
3. isolated points have non-empty fibres.

*Necessity.* A section is continuous, so over each arc it lies in one component. Condition 2 follows from Theorem 1 (⇒) as in Theorem 2.

*Sufficiency.* At singular vertices, the near-minimiser construction of Theorem 2, run inside the chosen (closed) components, gives semialgebraic half-sections. After shrinking, each lies in a single stratum and is Nash, and together they form a C^k germ by Theorem 1 (⇐). At nonsingular vertices, use Lemma 5.1. Join over arcs by Lemma 5.4. The result is locally a C^k restriction everywhere, hence lies in C^k(X) by a partition of unity, X being closed.

*Decidability.* There are finitely many component choices, and each condition is a first-order sentence over Q^rc. ∎

## 6. Inputs

- H. Whitney, *Analytic extensions of differentiable functions defined in closed sets*, Trans. AMS 36 (1934): the extension theorem.
- Bochnak–Coste–Roy, *Real Algebraic Geometry*: Puiseux expansions of semialgebraic germs, semialgebraic choice, curve selection, Tarski–Seidenberg, Hardt triviality.
- The folders `DifferentiableFunctionsOnPlaneCurveSingularities` (Theorem 3 scaffold), `RealFunctionRingsDimensionDichotomy` (§3 graph framework in R^N) and `RealFunctionRingsOneVariable` (Lemmas 5.1, 5.4).
- Context, not used:
  - E. Bierstone, P. Milman, W. Pawłucki, *Higher-order tangents and Fefferman's paper on Whitney's extension problem*, Ann. of Math. 164 (2006): general criterion for subanalytic sets.
  - C. Fefferman, Ann. of Math. 164 (2006).
  - E. Bierstone, J.-B. Campesato, P. Milman, *C^m solutions of semialgebraic or definable equations*, arXiv:2010.13815: linear equations; C^r solvability implies definable C^m solvability.
  - E. Bierstone, J.-B. Campesato, arXiv:2610.07210: linear semialgebraic equations on plane curves.
  - B. Kocel-Cynk, W. Pawłucki, A. Valette, semialgebraic Whitney extension, Arch. Math. (2019).

  None of these treats nonlinear Hilbert-tenth-type systems on space curves or states a decidability result; this was checked by a web search only.

## 7. Weakest steps

1. Case B, first term: every Leibniz term at Q must differentiate each factor (y − ψ_l). This uses that Q lies exactly on branch l and that the expansion is about ψ_l, not ψ_m.
2. The Puiseux upgrade from o-bounds to derivative bounds on the unknowns. It holds because they are chosen semialgebraically. For arbitrary (non-Puiseux) data only necessity is claimed.
3. Theorem 3 inherits the written-proof status of the companion curve framework (graph structure, Lemmas 5.1 and 5.4).
