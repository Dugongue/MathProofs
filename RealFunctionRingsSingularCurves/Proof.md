# Hilbert's tenth problem for rings of real functions on singular real algebraic curves

Written proof, not independently audited.

This folder continues `RealFunctionRingsDimensionDichotomy` (below: "the dichotomy folder"). That folder proves undecidability of Hilbert's tenth problem (H10) for every ring of functions on a real algebraic set of dimension ≥ 2. On curves it proves decidability except in three cases:
- (O1) C^k at non-ordinary singular points;
- (O2) Nash rings defined by neighbourhood restrictions on singular curves;
- (G4) germs of C⁰/C^k functions at 0 ∈ R².

Here we settle O1 for k = 1 (every singularity) and close O2 using the literature. We also give an example showing why naive jet criteria fail at a cusp. O1 for k ≥ 2 and G4 remain open.

Notation and ring definitions (D1 global restrictions, D2 neighbourhood restrictions, D3 sheaf of local restrictions) are those of the dichotomy folder §1. X ⊂ R^N is a real algebraic set of dimension ≤ 1 defined over the real algebraic numbers Q^rc. The constants are Z[x₁,…,x_N]. A system P(x, y) = 0 (y ∈ R^m) defines V := {(x, y) : x ∈ X, P(x, y) = 0}, and a solution is a section of V over X of the given class. X is closed, so for C⁰, C^k and C^∞ the rings D1 = D2 = D3 coincide (partitions of unity). We write C^k(X) for this common ring.

## 0. Status

| # | Claim | Status |
|---|---|---|
| A | **C¹ restriction criterion at a curve point.** f ∈ C¹(X) near a iff (a) f is C¹ along each half-branch up to a, with derivatives coming from one linear form L₀, and (b) for each pair of half-branches with the same tangent half-line, the cross-branch divided difference tends to 0. | PROVED (classical Whitney extension; the criterion is a special case of Glaeser's C¹ theory, written out for curves) |
| B | For each cluster of half-branches, the set of (p, L₀) admitting half-sections that satisfy (a), (b) is first-order definable, and is realised by semialgebraic half-sections | PROVED |
| C | **H10(C¹(X)) is decidable for every real algebraic curve X over Q^rc, with arbitrary singularities.** If a C¹ solution exists, one exists that is semialgebraic near each singular point. | PROVED, on the same cited inputs as the dichotomy folder's Theorem 5 (graph structure, Hardt triviality, the one-variable flexibility lemma) |
| Ex | At the cusp y² = x³, the system f⁴ = x⁵, f·y = s² is C⁰-solvable and satisfies every "Taylor polynomial at the singular point" jet test, but is not C¹-solvable | PROVED |
| D | Real-analytic subsets of dimension ≤ 1 of an open set in R^N are coherent | PROVED (classical; also stated by Fernando–Ghiloni) |
| E | For a real algebraic curve X: N(R^N)\|_X = N_nb(X) = N_loc(X) and C^ω(R^N)\|_X = C^ω_nb(X) = C^ω_loc(X) | PROVED from D and cited theorems (Cartan's Theorem B; Coste–Ruiz–Shiota Nash extension for coherent Nash sets, as stated by Fernando–Ghiloni 2025) |
| E′ | Hence H10 for the Nash and the analytic rings on singular curves is decidable for **every** definition D1–D3, and all six rings have the same solvable systems | CONDITIONAL on the dichotomy folder's Theorem 6, which is written at sketch level there. This closes O2 relative to that theorem. |
| O1′ | C^k, 2 ≤ k < ∞, at non-ordinary singular points | OPEN (§7: the reduction and where it stops) |
| G4 | C⁰ / C^k germs at 0 ∈ R² | OPEN (§8) |

---

## 1. Half-branches and clusters

Let a ∈ X be a non-isolated point. Then X ∩ B(a, r₀), for small r₀, is {a} together with finitely many disjoint half-branches. A half-branch is a semialgebraic arc h with endpoint a, Nash on its interior. Each half-branch has a tangent half-line R₊e_h, |e_h| = 1, e_h ∈ (Q^rc)^N, given by e_h = lim (x − a)/|x − a| along h. This follows from Puiseux expansions.

**Graph form.** Put t := ⟨x − a, e_h⟩. For small r₀, t is strictly increasing along h, and h is parametrised as
  h(t) = a + t e_h + φ_h(t),  0 ≤ t < δ,  φ_h(t) ⊥ e_h,
with φ_h a convergent Puiseux series in t^{1/q} whose exponents are all > 1 (or φ_h ≡ 0). Hence:
- φ_h(t) = o(t) and φ_h′(t) = o(1);
- h is C¹ on [0, δ) with h′(0) = e_h;
- h is Nash on (0, δ), and |h′| ≤ 2 there.

A **cluster** is a maximal set of half-branches with the same tangent half-line. All members of a cluster G share the coordinate t = ⟨x − a, e_G⟩. For h ≠ h′ in G put d_{hh′}(t) := |h(t) − h′(t)|, which is > 0 for t > 0.

**Two inequalities.** (i) If h, h′ ∈ G and x = h(t), y = h′(t′), then
  |t − t′| ≤ |x − y| and d_{hh′}(t) ≤ |x − y| + |h′(t′) − h′(t)| ≤ 3|x − y|.
(ii) If h, h′ lie in different clusters, then |x − y| ≥ c(|x − a| + |y − a|) for some c > 0 and all x ∈ h, y ∈ h′ near a. Indeed (x − a)/|x − a| → e_h and (y − a)/|y − a| → e_{h′} ≠ e_h, so the angle between x − a and y − a is bounded below.

## 2. Theorem A: C¹ restrictions near a point of a curve

**Theorem A.** Let a ∈ X be non-isolated and f: X ∩ B(a, r₀) → R. Then f is the restriction of a C¹ function on a neighbourhood of a iff there is a linear form L₀ on R^N such that:
- (a) for each half-branch h, f_h(t) := f(h(t)) is C¹ on [0, δ), with f_h(0) = f(a) and f_h′(0) = L₀(e_h);
- (b) for each cluster G and h ≠ h′ in G:
  D_{hh′}(t) := [f_h(t) − f_{h′}(t) − L₀(h(t) − h′(t))] / d_{hh′}(t) → 0 as t → 0⁺.

Then L₀ = dF(a) for every C¹ extension F. The same holds for vector-valued f (componentwise).

*Proof of necessity.* Let F be C¹ with F|_X = f, and put L₀ := dF(a).
- (a): f_h = F∘h is C¹ on [0, δ) because h is, and f_h′(0) = dF(a)e_h.
- (b): by the mean value theorem and continuity of dF, F(y) − F(x) − dF(a)(y − x) = o(|y − x|) as x, y → a (strict differentiability). Apply this with x = h′(t), y = h(t).

*Proof of sufficiency.*

Step 1 (strict differentiability relative to X). Claim: R₀(x, y) := f(y) − f(x) − L₀(y − x) = o(|y − x|) as x, y → a in X. Cases:
- **Same half-branch.** For x = h(t′), y = h(t):
  R₀ = ∫_{t′}^{t} (f_h′(s) − L₀ h′(s)) ds.
  The integrand tends to L₀e_h − L₀e_h = 0, so |R₀| ≤ o(1)·|t − t′| ≤ o(1)·|x − y| by (i).
- **One point is a.** f_h(t) − f(a) − L₀(h(t) − a) = [f_h(t) − f_h(0) − t f_h′(0)] − L₀φ_h(t) = o(t) = o(|h(t) − a|).
- **Different clusters.** R₀(x, y) = R₀(a, y) − R₀(a, x) = o(|x − a| + |y − a|) = o(|x − y|) by (ii).
- **Same cluster, h ≠ h′,** with x = h′(t′), y = h(t):
  R₀(x, y) = [f_h(t) − f_{h′}(t) − L₀(h(t) − h′(t))] + R₀(h′(t′), h′(t)).
  The first bracket is o(d_{hh′}(t)) = o(|x − y|) by (b) and (i). The second is o(|t − t′|) = o(|x − y|) by the same-branch case.

Step 2 (a Whitney field). On the half-branch h, at x = h(t) with t > 0, let τ(x) := h′(t)/|h′(t)| be the unit tangent and D(x) := f_h′(t)/|h′(t)| the arc-length derivative. Define
  L(a) := L₀,  L(x) := L₀ + (D(x) − L₀τ(x))·⟨τ(x), ·⟩.
- L(x)τ(x) = D(x).
- L is continuous on X ∩ B(a, r₀): at a, because f_h′(t) → L₀e_h and h′(t) → e_h give D(x) − L₀τ(x) → 0.
- Whitney's C¹ condition f(y) − f(x) − L(x)(y − x) = o(|y − x|) holds uniformly on the compact set K := X ∩ B̄(a, r₁), for r₁ < r₀:
  - near a: it equals R₀(x, y) − (L(x) − L₀)(y − x), and both terms are o(|y − x|) by Step 1 and continuity of L at a;
  - on K ∖ B(a, ρ/2): this is a finite union of disjoint compact C¹ arcs on which f is C¹ and L is tangentially correct, and that gives the standard uniform estimate;
  - mixed pairs with |x − y| < η < ρ/2: either both points lie in B(a, ρ), or both lie in the arcs part.

Step 3. Whitney's extension theorem for C¹ (Whitney 1934) gives F ∈ C¹(R^N) with F = f and dF = L on K. ∎

*Remark.* This is the curve case of Glaeser's 1958 characterisation of C¹ restrictions by paratangent spaces. The point here is the explicit, finitely indexed form (a)+(b), which is what the decision procedure needs.

## 3. Lemma B: the cluster criterion is first-order

Fix a non-isolated vertex a and a section problem V. For each half-branch h at a, fix a component C_h of V over the arc-end h (as in the dichotomy folder, Lemma 3.1). Its fibre over h(t) is C_{h,t} ⊂ R^m. For a cluster G, a point p ∈ R^m and L₀ ∈ R^{m×N}, define for t ∈ (0, δ) and y = (y_h)_{h ∈ G} ∈ S_t := ∏_{h∈G} C_{h,t}:

  Φ(t, y) := Σ_{h∈G} |y_h − p − tL₀e_h| / t + Σ_{h≠h′∈G} |y_h − y_{h′} − L₀(h(t) − h′(t))| / d_{hh′}(t),
  μ(t) := inf_{y ∈ S_t} Φ(t, y)  (+∞ if S_t = ∅).

**Lemma B.** The following are equivalent:
- (1) There are half-sections y_h of C_h over (0, δ) (h ∈ G) such that (a) and (b) of Theorem A hold for (f_h) := (y_h), with f(a) = p and the form L₀.
- (2) μ(t) → 0 as t → 0⁺.

If they hold, the y_h can be taken semialgebraic and Nash on (0, δ). Condition (2) is a first-order formula in (p, L₀) with real algebraic parameters.

*Proof.*
- (1) ⇒ (2): μ(t) ≤ Φ(t, (y_h(t))). The first sum is o(1) by Taylor's formula for the C¹ functions y_h, and the second is o(1) by (b).
- (2) ⇒ (1):
  - By semialgebraic choice (BCR 2.4) pick a semialgebraic y*(t) ∈ S_t with Φ(t, y*(t)) < μ(t) + t. After shrinking δ, each y*_h is Nash on (0, δ).
  - Then r_h(t) := y*_h(t) − p − tL₀e_h is semialgebraic and o(t). Its Puiseux expansion has all exponents > 1, so r_h′(t) = o(1). Hence y*_h is C¹ on [0, δ) with value p and derivative L₀e_h at 0. That is (a).
  - (b) holds because the second sum of Φ tends to 0.
- *First-order.* h(t) is first-order definable: it is the unique point of the arc-end with ⟨x − a, e_G⟩ = t. So are C_{h,t} and d_{hh′}. Condition (2) reads ∀ε > 0 ∃δ > 0 ∀t ∈ (0, δ) ∃y ∈ S_t: Φ(t, y) < ε. ∎

The argument is the one-variable Lemma 5.1 of `RealFunctionRingsOneVariable` with a weighted distance. Weighting by d_{hh′} is what accommodates the loss of derivatives at tangential contact.

## 4. Theorem C: decidability of H10(C¹(X))

**Theorem C.** Let X be a real algebraic curve over Q^rc, with arbitrary singularities. Fix a graph structure (dichotomy folder, Lemma 3.1) whose vertex set contains Sing X. V has a C¹ section over X iff there are components C_e for all arcs such that:
1. at every nonsingular non-isolated vertex, the one-sided 1-jet sets of the two incident components intersect (`RealFunctionRingsOneVariable`, Theorem B with k = 1);
2. at every singular vertex a, there are p ∈ V_a and L₀ ∈ R^{m×N} such that, for every cluster G at a, μ_G(t) → 0 (Lemma B, with C_h the component of the arc containing the arc-end h);
3. at isolated points, the fibre is non-empty.

This is decidable.

*Proof.*
- *Necessity.* Let f ∈ C¹(X) be a section with extension F. Over each arc f lies in one component. At nonsingular vertices, see the companion. At a singular vertex a, take p := f(a) and L₀ := dF(a). By Theorem A (necessity), (y_h) := (f∘h) satisfies (a) and (b), so μ_G → 0 by Lemma B.
- *Sufficiency.*
  - At singular vertices, Lemma B gives semialgebraic half-sections y*_h, Nash on (0, δ) and inside one stratum after shrinking. Put f(a) := p.
  - At nonsingular vertices, the companion's Lemma 5.1 gives half-sections with a common 1-jet.
  - Join the germs along each arc by the flexibility lemma (`RealFunctionRingsOneVariable` Lemma 5.4, transported along the arc's Nash parametrisation). This gives C^∞ joins inside the arc's component.
  - The resulting f is a section of V over X. Near each singular vertex it satisfies (a) and (b), so it is locally a C¹ restriction by Theorem A. Near other points it is C¹ along a smooth curve, hence locally a C¹ restriction via a Nash tubular retraction.
  - X is closed, so a partition of unity gives a global C¹ extension.
- *Decidability.* The graph structure and components are computable (dichotomy folder, Lemma 3.1). There are finitely many choices of components, and for each choice conditions 1–3 are first-order sentences (Lemma B; companion Lemma 5.1). Decide them by Tarski–Seidenberg. ∎

**Corollary C′.** If V has a C¹ section, it has one that is semialgebraic near every singular point of X. Away from the vertices the joins of Lemma 5.4 are C^∞ but not necessarily semialgebraic; Cor 5.6 of the companion makes them semialgebraic at sketch level.

With the dichotomy folder's Theorems 2–5, the decidable side of the dimension dichotomy now covers C⁰, C¹, C^∞ on all curves, C^k at ordinary singularities, and all classes on nonsingular curves.

## 5. Example: why naive jet criteria fail at a cusp

Let X = {y² = x³} ⊂ R². It has one singular point 0, one cluster (e = (1, 0)) with half-branches h_±(t) = (t, ±t^{3/2}), and normalisation γ(τ) = (τ², τ³). Consider the system in unknowns f, s:

  f⁴ = x⁵,  f·y = s².

- **C⁰.** On X, |f| = x^{5/4}. Where y ≠ 0, f·y = s² ≥ 0 forces sign f = sign y. So f is forced: f = ±x^{5/4} on h_±, and f(0) = 0. Then s² = x^{5/4}|y| = x^{11/4}. The choice s = x^{11/8} is the restriction of max(x, 0)^{11/8} ∈ C¹(R²). So the system is C⁰-solvable, uniquely in f.
- **Jet tests pass.** With T = 0 we have f(x) − T(x) = O(|x|^{5/4}) = o(|x|). In the normalisation parameter, f∘γ(τ) = sign(τ)|τ|^{5/2}, which is C² with zero 2-jet, matching T∘γ to order 2. So every criterion of the form "the jets of f∘γ match T∘γ to order ≤ 2 for some polynomial T", or "f − T = o(|x − a|) on X", accepts this system. In particular the naive extension of the ordinary-point criterion (dichotomy folder, Lemma 3.6) accepts it.
- **Not C¹.** Condition (b) of Theorem A fails: D_{+−}(t) = (2t^{5/4} − 2L₀(0, 1)t^{3/2})/(2t^{3/2}) = t^{−1/4} − L₀(0, 1) → ∞. Directly: if F ∈ C¹(R²) extends f, then 2t^{5/4} = F(t, t^{3/2}) − F(t, −t^{3/2}) = 2t^{3/2} ∂_yF(t, ξ_t), so ∂_yF(t, ξ_t) = t^{−1/4} → ∞, contradicting continuity of ∂_yF at 0.

Theorem C decides this instance correctly ("no"). This example shows that, at tangential contact, the cross-branch divided differences carry information that no jet at the singular point sees.

## 6. Analytic and Nash rings on singular curves (closing O2)

**Proposition D (coherence of curves).** Let Ω ⊂ R^N be open and X ⊂ Ω a real-analytic subset of dimension ≤ 1. Then the ideal sheaf I_X of analytic germs vanishing on X is coherent.

*Proof.*
1. Fix a ∈ X. Let f₁,…,f_r, analytic on a neighbourhood U of a, generate I_{X,a} (R{x} is Noetherian). We show that they generate I_{X,b} for all b ∈ X near a. For b ∉ X there is nothing to check.
2. *Complexify.* The f_i extend holomorphically to a neighbourhood U_C of a in C^N. Let J be the ideal sheaf they generate (coherent by Oka) and Z := Z(J).
3. *J is radical near a.* R{x}/I_{X,a} is reduced, and A ⊗_R C is reduced for a reduced R-algebra A (C/R is separable). So J_a = I_{X,a}·C{x} is radical. The non-radical locus Supp(√J/J) is a closed analytic set (√J is coherent by Cartan–Oka) not containing a. Hence J_b is radical for b near a.
4. *Z ∩ R^N = X near a.* X is locally the zero set of analytic functions, and these lie in I_{X,a}.
5. *Components of Z at a.* Let W₁,…,W_s be the irreducible components of the germ Z_a, all of complex dimension ≤ 1. Shrink U_C so that each W_i is closed in U_C, smooth off a, and W_i ∩ W_j = {a} for i ≠ j.
   - If W_i ≠ W̄_i (complex conjugate), then W_i ∩ R^N ⊂ W_i ∩ W̄_i = {a}.
   - If W_i is 0-dimensional, it is {a}.
6. *Germs at real points b ≠ a.* Let b ∈ X, b ≠ a, near a. By step 4, b lies in exactly one W_i, and that W_i is conjugation-invariant and 1-dimensional. Near b, W_i is a connected Riemann surface with an antiholomorphic involution, so its fixed set W_i ∩ R^N is a real-analytic 1-manifold or discrete. It contains X_b, which is 1-dimensional (points of X near a other than a lie on its real branches). A holomorphic curve containing a real-analytic arc is, near b, the complexification of that arc. So Z_b = (X_b)^C.
7. *Conclusion.* J_b is radical, so by Rückert's Nullstellensatz J_b = I(Z_b), the ideal of holomorphic germs vanishing on (X_b)^C. Its real elements are exactly I_{X,b}. Finally (f)·C{x−b} ∩ R{x−b} = (f)·R{x−b}: if g = Σ h_i f_i with g and the f_i real, then g = Σ (Re h_i) f_i. Hence I_{X,b} = (f₁,…,f_r)_b. ∎

Fernando and Ghiloni (arXiv:2506.18347, Introduction) state that singular analytic curves are coherent. The proof above is included for completeness.

**Theorem E.** Let X ⊂ R^N be a real algebraic set of dimension ≤ 1. Then:
- every function on X that is locally the restriction of analytic germs is the restriction of an analytic function on R^N;
- every function on X that is locally the restriction of Nash germs is the restriction of a Nash function on R^N.

So N(R^N)|_X = N_nb(X) = N_loc(X) and C^ω(R^N)|_X = C^ω_nb(X) = C^ω_loc(X).

*Proof.*
- X is a coherent analytic set (Proposition D).
- Analytic case: Cartan's Theorem B on R^N gives surjectivity of O(R^N) → H⁰(X, O/I_X) (Cartan 1957; Theorem 1.2 of Fernando–Ghiloni).
- Nash case: X is a Nash subset of R^N (a zero set of polynomials) and is coherent as an analytic set, hence as a Nash set (Fernando–Ghiloni, Lemma 2.11). Coherent Nash sets have the Nash extension property (Coste–Ruiz–Shiota; stated as Theorem 2.14(B) and Theorem 1.6 of Fernando–Ghiloni): every local Nash function on X extends to a Nash function on R^N.
- A local Nash function in their sense (f|_{X∩U} extends to a Nash function on an open semialgebraic U ∋ a) is the same as an element of N_loc(X): a Nash germ is the germ of a Nash function on a small open ball.
- The chains of inclusions D1 ⊂ D2 ⊂ D3 then collapse. ∎

**Corollary E′.** For a real algebraic curve X over Q^rc, the six rings C^ω_{gl,nb,loc}(X) and N_{gl,nb,loc}(X) have the same solvable systems, and H10 is decidable for each. This follows from the dichotomy folder's Theorem 6 (decidability for the sheaf rings, written at sketch level there), whose conditional status E′ inherits. It closes that folder's O2, and makes its T6′ independent of the coherence sketch given there.

## 7. C^k, k ≥ 2, at non-ordinary singular points (O1′, open)

What the C¹ proof used, and where it stops for k ≥ 2:
- **Field data.** For C¹ the Whitney field near a is (f, L) with L → L₀. The free normal components can be frozen at L₀, which is why one constant form suffices. For C^k the field (F_α)_{|α|≤k} along a half-branch is determined by the k-jet at a and the top-order components, through the linear ODE d/dt F_α(h(t)) = Σ_i F_{α+e_i}(h(t)) h_i′(t), |α| < k. The top-order components are continuous and otherwise free.
- **Cross-branch conditions.** Whitney's remainders R_α(h(t), h′(t)) = o(d_{hh′}(t)^{k−|α|}) for h, h′ in one cluster. Same-branch remainders are automatic, by chord–arc comparability of Puiseux arcs.
- **The obstacle.** Lemma B replaces an arbitrary solution by a semialgebraic one, using a pointwise nearest-point choice. With k ≥ 2 the unknowns include the top-order field components, linked to the values by integration. A pointwise semialgebraic choice need not preserve those differential relations. A proof would need a semialgebraic-witness theorem for these mixed "values plus Whitney field" problems on one-dimensional bases. Aschenbrenner–Thamrongthanyalak prove a definable Whitney extension theorem for single definable functions, but that does not address the nonlinear section problem.
- **Expectation.** Decidable, by the same pattern: finitely many weighted cross-branch conditions per cluster, contact exponents rational, and the conditions first-order once semialgebraic witnesses are available. Not proved.

## 8. Germs at 0 ∈ R² (G4, open)

No claim. A possible route for C⁰: pull back along the polar blow-up [0, δ) × S¹ → B_δ, where a continuous germ section becomes a section over a half-open annulus that is constant (= p) on the boundary circle. Then reduce to a finite constraint problem over a collar cell structure, using the join structure of a regular neighbourhood of the boundary circle in a triangulation compatible with Hardt trivialisations. Every 2-cell of the collar has a free outer edge, so no null-homotopy obstruction (the source of undecidability in dimension ≥ 2) can arise. The missing step is control of the trivialisations at the boundary circle (the limit value p) inside each cell. A lemma of local-conic-structure type for semialgebraic sets over a two-dimensional base would supply it. We did not prove it.

## 9. Inputs and credits

- H. Whitney, *Analytic extensions of differentiable functions defined in closed sets*, Trans. AMS 36 (1934): C¹ extension theorem.
- G. Glaeser, *Étude de quelques algèbres tayloriennes*, J. Analyse Math. 6 (1958): C¹ restrictions via paratangent spaces (Theorem A is the curve case, written in a finite form).
- M. Aschenbrenner, A. Thamrongthanyalak, *Whitney's extension problem in o-minimal structures*, Rev. Mat. Iberoam. (2019): definable C¹ Whitney problem (context; not used).
- J. F. Fernando, R. Ghiloni, *A converse to Cartan's Theorem B: the extension property for real analytic and Nash sets*, arXiv:2506.18347 (2025): coherence of analytic curves (stated), Lemma 2.11, Theorems 1.2, 1.6 and 2.14.
- M. Coste, J. M. Ruiz, M. Shiota: *Separation, factorization and finite sheaves on Nash manifolds*, Compositio Math. (1996); *Global problems on Nash functions*, Rev. Mat. Complut. 17 (2004): the Nash extension property for coherent Nash sets (as cited by Fernando–Ghiloni; not re-read here).
- H. Cartan, Variétés analytiques réelles et variétés analytiques complexes, Bull. SMF 85 (1957): Theorem B for real-analytic coherent sheaves.
- Bochnak–Coste–Roy, *Real Algebraic Geometry*: semialgebraic choice, Puiseux, Hardt triviality.
- The companion folders `RealFunctionRingsOneVariable` (Lemmas 5.1, 5.4; Theorem B) and `RealFunctionRingsDimensionDichotomy` (Lemma 3.1; Theorems 2–6).

**Prior art.** A light web search found no statement of decidability of Hilbert's tenth problem over C¹ functions on singular real curves. Theorem A is classical in substance (Whitney, Glaeser). Theorem E is a direct consequence of the cited extension theorems, which already cover curves.

## 10. Weakest steps

1. Theorem C relies on the companion's flexibility lemma (5.4) and the graph structure (Lemma 3.1), both checked once there.
2. Theorem E′ inherits the sketch status of the dichotomy folder's Theorem 6.
3. The Coste–Ruiz–Shiota extension theorem is used via its statement in Fernando–Ghiloni, not from the original papers.
