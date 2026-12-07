# Hilbert's tenth problem for rings of real functions on real algebraic sets: a dimension dichotomy

Informal written proof, checked once by its author, not independently audited. Priority not established; no literature search beyond the two companion folders (§9).

Companion folders of this repository: `RealFunctionRingsHilbertTenth` (undecidability on Rⁿ, n ≥ 2) and `RealFunctionRingsOneVariable` (decidability on R, sketch on S¹). This folder generalises both from Rⁿ and R to arbitrary real algebraic (and many semialgebraic) sets X, and adds results on germs.

## 0. Status of the claims

Classes: 𝒞 ∈ {C⁰, C^k (1 ≤ k < ∞), C^∞, C^ω, N (Nash)}. Constants: Z[x₁,…,x_N] restricted to X. Q^rc = field of real algebraic numbers. Definitions of the rings 𝒞(X) are in §1.

| # | Claim | Status |
|---|---|---|
| T1 | X ⊂ R^N locally closed semialgebraic (any real parameters), dim X ≥ 2. For **every** ring R of continuous real functions on X that contains N_nb(X) (restrictions of Nash functions on open semialgebraic neighbourhoods in which X is closed), H10(R) is undecidable. One computable family Σ_w works for all such R at once. | PROVED-informal. Rests on: a finitely presented group with unsolvable word problem; the sandwich lemma of `RealFunctionRingsHilbertTenth` §2.2; semialgebraic Tietze; Efroymson's approximation theorem (cited). |
| T1′ | Same, for X any semialgebraic set of dim ≥ 2 whose Zariski closure is defined over Q^rc (in particular any real algebraic set defined over Q), and every ring R with N(R^N)\|_X ⊂ R ⊂ C⁰(X). All witnesses are global Nash functions on R^N. | PROVED-informal (same inputs) |
| C1 | Hence H10(𝒞(X)) is undecidable for all five classes and **every** reasonable definition of 𝒞(X) (global restrictions, neighbourhood restrictions, sheaf of local restrictions, intrinsic on manifolds), whenever dim X ≥ 2 and X is defined over Q^rc. Includes Sⁿ, tori Tⁿ (n ≥ 2), open semialgebraic U ⊂ Rⁿ (n ≥ 2), the upper half plane, the open disc. | PROVED-informal (from T1, T1′) |
| T2 | X semialgebraic of dim ≤ 1 defined over Q^rc: H10(C⁰(X)) is decidable (finite constraint problem on a graph). | PROVED-informal. Rests on Hardt triviality, curve selection, Tarski–Seidenberg (cited), as in `RealFunctionRingsOneVariable`. |
| T3 | X real algebraic over Q^rc, dim ≤ 1, **nonsingular**: H10(𝒞(X)) decidable for all five classes; C^ω- and Nash-solvability coincide. | PROVED-informal, CONDITIONAL on the same cited theorems as `RealFunctionRingsOneVariable` Thms B–D (Artin, Greenberg, Hironaka, Efroymson, Nash tubular neighbourhoods). Includes a proof of that folder's §10 (circle) beyond sketch level. |
| T4 | X real algebraic over Q^rc, dim ≤ 1, **arbitrary singularities**: H10(C^∞(X)) decidable. | PROVED-informal at sketch level (flat-extension Lemma 3.5 is sketched); CONDITIONAL as T3. |
| T5 | X real algebraic over Q^rc, dim ≤ 1, all singular points **ordinary** (smooth branches with pairwise distinct tangents): H10(C^k(X)) decidable, 1 ≤ k < ∞. | PROVED-informal (cone extension, Lemma 3.6) |
| T6 | X real algebraic over Q^rc, dim ≤ 1, arbitrary singularities: H10 decidable for the **sheaf** rings C^ω_loc(X), N_loc(X) (functions that are locally restrictions of analytic, resp. Nash, germs); the two have the same solvable systems. | PROVED-informal at sketch level; CONDITIONAL as T3 |
| T6′ | C^ω_loc(X) = C^ω_nb(X) for curves. | CONDITIONAL on coherence of 1-dimensional real-analytic sets (sketched in §3.7) and Cartan's Theorem B (cited). |
| O1 | C^k (1 ≤ k < ∞) on curves with non-ordinary singular points (cusp, tacnode, …) | OPEN |
| O2 | N_nb(X) = N_loc(X) for singular curves (a Nash Theorem-B-type extension statement) | OPEN; so H10(N_nb(X)) for singular curves is OPEN |
| G1 | Germs at 0 ∈ Rⁿ, any n: solvability in C^ω germs, Nash germs, C^∞ germs and formal power series coincide and is decidable. | CONDITIONAL on Artin approximation (1968, 1969) and strong approximation for R[[x]] (Pfister–Popescu 1975), all QUOTED, not read. |
| G2 | Germs at 0 ∈ Rⁿ, n ≥ 3, of class C^k, 0 ≤ k < ∞: undecidable. | PROVED-informal (new: homogeneous cone construction, §5.2). This refutes the guess that conic structure makes germ problems decidable. |
| G3 | Germs at 0 ∈ R, classes C⁰, C^k: decidable. | PROVED-informal (local forms of the one-variable Thms A, B) |
| G4 | Germs at 0 ∈ R², classes C⁰, C^k | OPEN; the open-target/divisibility method provably encodes nothing there (§5.3). |
| L | Localisation lemma: "r > 0 ⇒ g(F) > 0" is positive-existentially expressible up to boundary slack. | PROVED-informal; not needed for T1 (§2.8). |
| B | Check of the two companion folders | No error found (§8). |

So the dichotomy "undecidable iff dim X ≥ 2" is **proved for the undecidable side in full**, and **for the decidable side for C⁰ (all curves), C^∞ (all algebraic curves), all classes on nonsingular curves, C^k at ordinary singularities, and the sheaf versions of C^ω and Nash**. The remaining gaps are O1 and O2.

---

## 1. Rings of functions on X

Let X ⊂ R^N be semialgebraic. For a class 𝒞 we use the following rings of real functions on X.

- **(D1) global restrictions** 𝒞_gl(X) := {F|_X : F ∈ 𝒞(R^N)}.
- **(D2) neighbourhood restrictions** 𝒞_nb(X) := {F|_X : F ∈ 𝒞(W), W ⊂ R^N open, X ⊂ W closed in W}. For 𝒞 = N, W is required to be semialgebraic. (Such W exist iff X is locally closed; then W₀ := R^N ∖ (cl X ∖ X) works.)
- **(D3) sheaf of local restrictions** 𝒞_loc(X): functions f such that every point of X has a neighbourhood U in R^N and F ∈ 𝒞(U) with F = f on X ∩ U.
- **(D4) intrinsic**, when X is a 𝒞-submanifold: the 𝒞-functions on the manifold X.

Elementary relations.
- D1 ⊂ D2 ⊂ D3 always. D2 is a ring: intersect the neighbourhoods.
- For C⁰, C^k, C^∞ and X closed: D1 = D2 = D3 (smooth partitions of unity and cut-offs). For C⁰ all equal C⁰(X) (Tietze).
- For X a closed nonsingular real algebraic set (a closed Nash submanifold) and every class: D2 = D3 = D4, via a Nash tubular retraction ρ: U → X (BCR §8.9): f ↦ f∘ρ.
- For C^ω and X closed nonsingular, D1 = D2 by Cartan's Theorem B for the coherent ideal sheaf of a submanifold (QUOTED). For N and singular or non-compact X the relation between D1 and D2 is not settled here; T1′ makes it irrelevant for the undecidable side.

**The problem.** For a ring R of real functions on X containing Z[x]|_X, H10(R) asks: given P₁,…,P_s ∈ Z[x₁,…,x_N, y₁,…,y_m], are there f ∈ R^m with P_j(x, f(x)) = 0 for all x ∈ X and all j? Equivalently: does V := {(x, y) ∈ X × R^m : P(x, y) = 0} have a section of class R over X?

---

## 2. The undecidable side

### 2.1 Fixed data (from `RealFunctionRingsHilbertTenth` §2)

- G₀ = ⟨a₁,…,a_k | r₁,…,r_l⟩ finitely presented with unsolvable word problem; P ⊂ R⁵ its presentation complex, rationally triangulated.
- Compact polyhedral neighbourhoods N₁ ⊂ int N₂ of P, both retracting onto P; g ∈ Z[y₁,…,y₅]; Y₀ := the component of {g > 0} containing N₁. **Sandwich:** N₁ ⊂ Y₀ ⊂ int N₂, so a loop in N₁ is null-homotopic in Y₀ iff its class in G₀ is trivial.
- η₀ > 0 rational with the closed η₀-neighbourhood of P inside N₁. For each word w, the edge loop ℓ_w: S¹ → P and a trigonometric polynomial T_w with rational coefficients, computable from w, with sup|T_w − ℓ_w| < η₀/2.

### 2.2 Local geometry at a top-dimensional point

**Lemma 2.1.** Let X ⊂ R^N be locally closed semialgebraic of dimension d ≥ 2. There are:
- a point q₁ and ρ > 0 such that X ∩ B(q₁, ρ) = M ∩ B(q₁, ρ) for a connected d-dimensional Nash submanifold M;
- a rational affine subspace L of codimension d − 2, given by rational affine forms l₁,…,l_{d−2}, with M ⋔ L, such that Σ := M ∩ L ∩ B(q₁, ρ) is the graph of a Nash map h over an open subset of the tangent plane T := T_{q₁}Σ, containing the disc of radius ρ/2;
- a rational point p′ and a rational number e > 0 (we write e = ε²) such that, with r₀(x) := |x − p′|² − ε²:
  - D := X ∩ L ∩ {r₀ ≤ 0} is a closed 2-disc contained in Σ, with boundary C := X ∩ L ∩ {r₀ = 0}, a smooth circle;
  - for ε₁ slightly larger than ε, E := X ∩ L ∩ {|x − p′| ≤ ε₁} is a closed 2-disc in Σ, and the sets E ∩ {|x − p′| = a}, for a in a neighbourhood [ε₋, ε₁] of ε, are concentric smooth circles;
  - B̄(p′, ε₁) ⊂ B(q₁, ρ/2).

*Proof.*
1. *A good point.* The set of points where X is locally a d-dimensional Nash manifold is non-empty. Take a semialgebraic stratification with the frontier condition (BCR §9.1); a point of a d-dimensional stratum has a neighbourhood meeting no other stratum, since strata whose closure contains it would have dimension > d. Call it q.
2. *The slice.* Transversality of a codimension-(d−2) linear subspace to T_qM is an open condition, so a rational direction L₀ can be chosen. Translate it by a rational point close to q; by stability of transverse intersections, L ∩ M is a surface near q. Pick q₁ on it, and shrink ρ so that Σ is a graph with |Dh| ≤ κ, |D²h| ≤ K on the disc of radius ρ (κ, ρ small).
3. *Convexity.* Write points of Σ as q₁ + v + h(v), v ∈ T, h(0) = 0, Dh(0) = 0. Take p′ rational in L (rational points are dense in L) with |p′ − q₁| < δ, and write p′ − q₁ = α + β, α ∈ T, β ⊥ T. The function s²(v) := |q₁ + v + h(v) − p′|² has Hessian
   2(I + DhᵀDh) + 2 Σ_k (h_k(v) − β_k) D²h_k,
   which is positive definite on |v| < ρ once (κρ + δ)K < 1/2. So s² is strictly convex there.
4. *The discs.* s²(v) ≥ |v − α|², so {s ≤ a} ⊂ {|v − α| ≤ a}, which lies inside |v| < ρ/2 when δ + a < ρ/2. The minimum of s is at most s(α) ≤ (κ + 1)δ. For (κ+1)δ < ε < ε₁ < ρ/2 − δ, the sublevel sets {s ≤ a}, a ∈ [ε, ε₁], are compact convex sets with non-empty interior. Their boundaries are smooth circles, since a strictly convex function has non-zero gradient off its minimum. Rays from the minimum point meet each level circle exactly once and transversally (s² is strictly increasing along each ray), which gives the concentric structure and a semialgebraic homeomorphism of E with a round disc in which s is a function of the radius.
5. *No other points.* Since B̄(p′, ε₁) ⊂ B(q₁, ρ/2) and X ∩ L ∩ B(q₁, ρ) = Σ, every point of X ∩ L at distance ≤ ε₁ from p′ lies in the graph Σ. ∎

The constants q₁, ρ, L, p′, ε², ε₋, ε₁ depend only on X. They are fixed once; only their existence matters for the reduction.

### 2.3 Polynomial loop data on C

**Lemma 2.2.** There is a computable map w ↦ P_w ∈ Q[x₁,…,x_N]⁵ such that, for a fixed homeomorphism θ: C → S¹, sup_C |P_w − ℓ_w∘θ| < η₀. Consequently P_w|_C is null-homotopic in Y₀ iff w = 1 in G₀.

*Proof.*
- Choose rational linear functions u = (u₁, u₂) close to an orthonormal coordinate system of T. Then u restricted to E is injective (it is a small perturbation of the graph chart v). Choose c ∈ Q² inside u(int D). Put ζ := u − c, viewed as complex valued, and θ := ζ/|ζ| on C. Since u(C) is a Jordan curve around c, θ has degree ±1 and is a homeomorphism up to homotopy. Fix rationals 0 < m₁ < |ζ| < m₂ on C.
- Write T_w(φ) = Σ_{j ≤ J} (a_j cos jφ + b_j sin jφ). On C, cos jθ + i sin jθ = ζ^j |ζ|^{−j}. Approximate t^{−j/2} on [m₁², m₂²] by a polynomial R_j(t) with explicit error. For example, use the binomial series of t₀^{−j/2}(1 + s)^{−j/2} at t₀ = (m₁² + m₂²)/2. There |s| ≤ q := (m₂² − m₁²)/(m₂² + m₁²) < 1, and the tail is bounded by Cauchy estimates on a circle of radius q′ ∈ (q, 1). Choose the errors so that Σ_j (|a_j| + |b_j|) m₂^j sup|R_j(t) − t^{−j/2}| < η₀/2.
- Put P_w := Σ_j Re((a_j − i b_j) ζ^j) R_j(|ζ|²), rounded to rational coefficients within the remaining error budget. On C this is within η₀/2 of T_w∘θ, hence within η₀ of ℓ_w∘θ.
- The straight-line homotopy from P_w|_C to ℓ_w∘θ stays in N₁. A degree ±1 self-map of S¹ is homotopic to a homeomorphism, so ℓ_w∘θ is freely homotopic to ℓ_w or to ℓ_w^{−1}. By the sandwich lemma, null-homotopy in Y₀ ⟺ w = 1. ∎

Only the fixed rationals m₁, m₂ and the coefficients of u, c enter the computation. In particular the reduction is computable even when X has transcendental parameters.

### 2.4 The system

Let D_w ∈ Z_{>0} clear the denominators of P_w, and put P̃_w := D_w P_w. Scale r₀ and the l_i to integer coefficients; we keep their names. Let ν := (ν₀, ν₁, …, ν_{d−2}) := (r₀, l₁, …, l_{d−2}). The system Σ_w^X, in the unknowns F = (F₁,…,F₅), H, Q_{i,a} (0 ≤ i ≤ d−2, 1 ≤ a ≤ 5), is:

  g(F)·H² = 1,
  D_w F_a − P̃_{w,a}(x) = Σ_i ν_i(x) Q_{i,a}  (a = 1,…,5).

It has coefficients in Z[x], and w ↦ Σ_w^X is computable.

### 2.5 Theorem 1 (undecidability, neighbourhood witnesses)

**Theorem 1.** Let X ⊂ R^N be locally closed semialgebraic with dim X ≥ 2, and let R be any ring of continuous real functions on X with N_nb(X) ⊂ R. Then Σ_w^X is solvable in R iff w = 1 in G₀. Hence H10(R) is undecidable.

*(⇒) Only continuity is used.*
1. g(F) > 0 on X, so F(X) ⊂ {g > 0}.
2. On C, ν = 0, so F = P_w on C, and P_w(C) ⊂ N₁ ⊂ Y₀.
3. F(D) is connected, lies in {g > 0} and meets Y₀, so F(D) ⊂ Y₀.
4. F|_D null-homotopes P_w|_C in Y₀. By Lemma 2.2, w = 1.

The disc D lies in X, so no hypothesis on the global topology of X, on its other components, or on its singularities is needed.

*(⇐) Assume w = 1. We build a Nash solution in N_nb(X).*

**Step 1 (model on the disc E).** P_w maps C into the open set Y₀. Shrinking ε₋ < ε < ε₊ < ε₁, P_w maps the annulus A₀ := E ∩ {ε₋ ≤ |x − p′| ≤ ε₊} into Y₀. Define G_E: E → Y₀:
- G_E := P_w on A₀;
- on the outer annulus E ∩ {|x − p′| ≥ ε₊}: G_E := P_w∘(radial retraction onto the circle |x − p′| = ε₊), radial in the model of Lemma 2.1(4);
- on the inner disc E ∩ {|x − p′| ≤ ε₋}: a null-homotopy of the loop P_w on its boundary circle. This loop is homotopic through A₀ to P_w|_C, which is null since w = 1.

*Semialgebraic choice.* In the model (a round disc, semialgebraic chart), the inner disc is |z| ≤ 1 with boundary loop γ semialgebraic. Define f₀(z) := γ(z/|z|) for 1/2 ≤ |z| ≤ 1, and any continuous null-homotopy on |z| ≤ 1/2. Let δ := dist(f₀(disc), ∁Y₀) > 0, and let p be a polynomial map with |p − f₀| < δ/2 on the disc (Weierstrass). Put f := p on |z| ≤ 1/2, f := (1−t)p + t f₀ with t = 4|z| − 2 on 1/2 ≤ |z| ≤ 3/4, and f := f₀ on 3/4 ≤ |z| ≤ 1. Then f is continuous, semialgebraic, maps into Y₀ and equals γ on the boundary. So G_E is continuous, semialgebraic, and G_E(E) is a compact subset of Y₀.

**Step 2 (spread over X).** Choose rational linear u′ such that (u′, l)|_M is a Nash local diffeomorphism near E, with coordinates (v, λ), λ := (l₁,…,l_{d−2})|_M, and Σ = {λ = 0}. On a closed semialgebraic tube 𝒯 = {(v, λ) : v ∈ E, |λ| ≤ τ₀} ⊂ M ⊂ X, let pr(v, λ) := (v, 0) ∈ E.
- Extend pr: 𝒯 → E to a continuous semialgebraic map ψ: X → E. To do so, use the model of E as a convex disc in R², extend into R² by semialgebraic Tietze (BCR Prop. 2.6.9; 𝒯 is closed in X), and compose with the nearest-point retraction onto the disc.
- Put G♯ := G_E∘ψ: X → Y₀. It is continuous and semialgebraic, its image is compact in Y₀, and on 𝒯 ∩ {v ∈ A₀} we have G♯(v, λ) = P_w(v, 0).

**Step 3 (divisibility witness).** On 𝒯_A := 𝒯 ∩ {v ∈ A₀} write φ(v, λ) := P_w(x(v,λ)). Then
  G♯ − P_w = φ(v, 0) − φ(v, λ) = −Σ_{j} λ_j δ_j(v, λ),
with δ_j(v, λ) := [φ(v, λ_{<j}, λ_j, 0) − φ(v, λ_{<j}, 0, 0)]/λ_j, extended by ∂_{λ_j}φ at λ_j = 0 (telescoping difference quotients). Each δ_j is continuous, because φ is C¹. It is also semialgebraic: it agrees with a semialgebraic function on a dense semialgebraic set, so its graph is the closure of a semialgebraic graph. Let χ: X → [0, 1] be continuous semialgebraic, equal to 1 near C, with support in the interior of 𝒯_A (relative to X). Since ν ≠ 0 on X ∖ C, we may define the continuous semialgebraic vector d = (d₀, …, d_{d−2}) on X by
  d := χ·(0, −δ₁, …, −δ_{d−2}) + (1 − χ)·(G♯ − P_w) ν/|ν|².
Then ν·d = G♯ − P_w on X.

**Step 4 (approximate).** Let τ(x) := dist(G♯(x), ∁Y₀)/(2(1 + |ν(x)|)). It is continuous, semialgebraic and positive; indeed τ ≥ c/(2(1 + |ν|)) with c > 0, since G♯(X) is compact in Y₀.
- Let W := R^N ∖ (cl X ∖ X), an open semialgebraic set in which X is closed.
- Extend d and τ to W: d̃ by semialgebraic Tietze, and τ̃ := max(τ_ext, dist(·, X)), which is positive on W.
- By Efroymson's theorem (BCR §8.8; continuous semialgebraic maps on a Nash manifold are approximable by Nash maps within any positive continuous semialgebraic tolerance), there is a Nash d′: W → R^{(d−1)×5} with |d′ − d̃| < τ̃.
- Put F̃ := P_w + ν·d′ on W. On X: |F̃ − G♯| ≤ |ν|·|d′ − d| < dist(G♯, ∁Y₀)/2, so F̃(X) ⊂ Y₀.
- W′ := {x ∈ W : g(F̃(x)) > 0} is open semialgebraic, contains X, and X is closed in it. Put H̃ := g(F̃)^{−1/2} (Nash on W′) and Q̃ := D_w d′.
- The restrictions to X satisfy Σ_w^X and lie in N_nb(X) ⊂ R. ∎

### 2.6 Theorem 1′ (global Nash witnesses)

**Theorem 1′.** Let X ⊂ R^N be semialgebraic with dim X ≥ 2, and suppose its Zariski closure is defined over Q^rc (e.g. X a real algebraic set defined over Q). Then there is a computable family Σ_w^{X,′} such that, for every ring R of continuous functions on X with N(R^N)|_X ⊂ R, Σ_w^{X,′} is solvable in R iff w = 1. In particular H10(R) is undecidable for every such R.

*Extra input: rational equations of X near q₁.*

**Lemma 2.3.** Under the hypothesis, the point q₁ of Lemma 2.1 can be chosen so that there are f₁,…,f_{N−d} ∈ Z[x], vanishing on all of X, with df₁,…,df_{N−d} independent at q₁, and Z(f) ∩ B(q₁, ρ) = X ∩ B(q₁, ρ).

*Proof.*
1. Let X′ be the Zariski closure, defined over Q^rc, of dimension d. Let Y be its Q-Zariski closure, i.e. the zero set of I(X′) ∩ Q[x]. Over C, Y is the union of the Gal(Q̄/Q)-conjugates of the components of X′_C, so dim Y = d and Y is reduced.
2. The set X ∩ (Sing Y ∪ {points where distinct d-dimensional components of Y meet}) has dimension < d. So there is a point q₁ ∈ X, as in Lemma 2.1, lying in the regular locus of Y.
3. Q-generators of I(Y) have Jacobian rank N − d at q₁. Choose N − d of them with independent differentials. Their common real zero set near q₁ is a d-manifold containing X near q₁. By invariance of domain, the two coincide on a small ball. ∎

*The system.* Put ν′ := (r₀, l₁,…,l_{d−2}, f₁,…,f_{N−d}) and let Σ_w^{X,′} be Σ_w^X with ν replaced by ν′ (N − 1 multipliers per component). On X the f-terms vanish, so (⇒) is unchanged. The new point is that the **ambient** zero set Z_amb(ν′) ⊂ R^N is exactly C: the sphere {r₀ = 0} lies in B(q₁, ρ/2), where Z(f) ∩ L = Σ. Moreover ν′ is a submersion along C.

*(⇐) ambiently.*
1. Let π_C be the nearest-point retraction onto C (Nash on a neighbourhood) and Φ := (π_C, ν′). At c ∈ C, dΦ is injective: dν′ has kernel T_cC, on which dπ_C is the identity. So Φ is a Nash diffeomorphism from a closed tube 𝒯′ onto C × B̄^{N−1}_η, for small η.
2. Put G := P_w∘π_C on 𝒯′. In the coordinates (c, ν′), G − P_w = P_w(c) − P_w(Φ^{−1}(c, ν′)) vanishes at ν′ = 0. Telescoping difference quotients give continuous semialgebraic δ with G − P_w = ν′·δ on 𝒯′.
3. E ∩ 𝒯′ is the annulus Φ^{−1}(C × [−η, η] × 0), because inside E only r₀ varies. Build G_E on E as in Step 1, but with G_E := P_w∘π_C on that annulus. Then G_E and P_w∘π_C agree on E ∩ 𝒯′.
4. The map ρ_A: E ∪ 𝒯′ → E, equal to the identity on E and to Φ^{−1}(c, ν₀′, 0, …, 0) on 𝒯′, is a continuous semialgebraic retraction. It satisfies G_E∘ρ_A = P_w∘π_C on 𝒯′. Extend ρ_A to ρ̃: R^N → E (semialgebraic Tietze into the convex model, then nearest-point retraction) and put G̃ := G_E∘ρ̃.
   - G̃ is defined on **all of R^N**, continuous and semialgebraic, and G̃(R^N) = G_E(E) is compact in Y₀.
   - G̃ = P_w∘π_C on 𝒯′.
5. As in Step 3, d̃₀ := χ δ + (1 − χ)(G̃ − P_w) ν′/|ν′|² is continuous semialgebraic on R^N, because Z_amb(ν′) = C. It satisfies ν′·d̃₀ = G̃ − P_w.
6. Efroymson on R^N with tolerance dist(G̃, ∁Y₀)/(2(1 + |ν′|)) gives Nash d′ on R^N. Then F̃ := P_w + ν′·d′ maps **R^N** into Y₀, so H̃ := g(F̃)^{−1/2} and Q̃ := D_w d′ are Nash on R^N.
7. The restrictions solve Σ_w^{X,′} and lie in N(R^N)|_X ⊂ R. ∎

*When X = U is open in R^n* (d = N = n), no f's are needed and Z_amb(r₀, l) is already the circle C. So Theorem 1′ holds for every open semialgebraic U ⊂ Rⁿ, n ≥ 2, with arbitrary real parameters.

### 2.7 Corollaries

**Corollary 2.4.** For each class 𝒞 and each definition D1–D4 (where defined), H10(𝒞(X)) is undecidable when:
- X is a real algebraic set of dimension ≥ 2 defined over Q^rc (singular or not, compact or not, reducible or not). All of D1–D3 contain N(R^N)|_X; for nonsingular X so does D4.
- X = Sⁿ (n ≥ 2), Tⁿ = (S¹)ⁿ ⊂ R^{2n} (n ≥ 2), or any compact nonsingular real algebraic set of dimension ≥ 2 defined over Q^rc.
- X = U ⊂ Rⁿ open semialgebraic, n ≥ 2 (the open disc, the upper half plane, …), for D1, D2 and the intrinsic rings 𝒞(U), with arbitrary real parameters.
- X is locally closed semialgebraic of dimension ≥ 2 with arbitrary real parameters, for D2, D3, D4 and C⁰ (Theorem 1). For D1 with C⁰, C^k, C^∞ and X closed, D1 = D2.

### 2.8 Remarks; the anticipated obstacles

- *Other components of X ∩ sphere, global topology of X, singular points elsewhere.* None of these is an obstacle. The sphere is chosen inside a ball where X is a manifold, so the prescribed zero set is exactly C. The forced target condition g(F) > 0 is global, but the w = 1 solution factors through the disc E (via ψ, resp. ρ̃), so no extension problem over the rest of X arises. No localisation of the target condition is needed.
- *Coherence, Theorem B, extension of Nash functions.* Not needed: in T1′ every witness is a global Nash function on R^N. The worry that for singular X the C^ω and Nash cases would need coherence is **killed** for the undecidable side.
- **Localisation lemma (proved, unused).** Let u = g(F) with F ∈ 𝒞_nb(X) and r ∈ Z[x]. (a) If uH² = r + K² for some H, K, then r(x) > 0 ⇒ u(x) > 0. (b) If u > 0 on {r ≥ 0}, then there are H, K ∈ 𝒞_nb(X) with uH² = r + K².
  *Proof of (b).* Put A := {r ≥ 0} and B := {u < 0}. Then A is closed, cl B ⊂ {u ≤ 0} is disjoint from A, and on B, r < 0. Let φ_B := 1 on {u ≥ 0} and min(1, r/(2u)) on B; this is continuous, since r/(2u) → +∞ as u → 0⁻ with r < 0. Let φ_A > r/u be a positive continuous extension of 1 + r/u from A, and λ: X → [0,1] Urysohn with λ = 1 on A and λ = 0 on cl B. Then φ := (1−λ)φ_B + λφ_A > 0 satisfies φ > r/u on A and φ < r/u on B. These are open conditions with a positive continuous slack, so an approximation H of √φ (Whitney for C^ω; Efroymson for N when u is Nash) satisfies uH² − r > 0 on X. Put K := (uH² − r)^{1/2}, which is in 𝒞_nb(X) because uH² − r is positive on a neighbourhood of X. ∎

---

## 3. The decidable side (dim X ≤ 1)

Throughout, X ⊂ R^N is semialgebraic, defined over Q^rc, of dimension ≤ 1. A finite X is trivial: any choice of values is the restriction of a polynomial, so solvability means every fibre is non-empty, which Tarski decides. For T3–T6 we assume X is a real algebraic set (more generally, X open in the real points of its Zariski closure, e.g. open intervals), so that sections do not have to extend analytically past endpoints.

### 3.1 Graph structures

**Lemma 3.1.** Given V ⊂ X × R^m semialgebraic, there are:
- a finite set A ⊂ X (vertices) containing the isolated points of X, the points where X is not a 1-manifold, and any prescribed finite set;
- the finitely many components e of X ∖ A (arcs), each with a semialgebraic homeomorphism γ_e: (0,1) → e which is a Nash diffeomorphism and, on e, a coordinate x_{j(e)} with x_{j(e)}∘γ_e strictly monotone;
- Hardt trivialisations V_e ≅ e × F_e compatible with a Nash stratification of V.

Each arc has two ends; an end converges to a vertex or is *free* (it goes to infinity or to a point of cl X ∖ X). Such a structure with real algebraic parameters is found by a terminating search with first-order checks, as in `RealFunctionRingsOneVariable` Lemma 3.2.

*Proof.* Triangulate (after a semialgebraic compactification x ↦ x/√(1+|x|²)) compatibly with X and the singular set (BCR §9.2). Refine so that on each open arc, for each j, either dx_j|_e ≡ 0 or dx_j|_e never vanishes; at every point of a 1-dimensional Nash curve some dx_j|_e ≠ 0. Apply Hardt over X (BCR Thm 9.3.2) and refine A by its finite exceptional set. ∎

For an arc-end ι of e at a vertex a and a component C of V_e, put Cl_ι(C) := the set of limit points in V_a of C over the end ι.

### 3.2 Continuous functions: Theorem 2

**Theorem 2.** V has a continuous section over X iff there are a component C_e of V_e for every arc e and a point p_a ∈ V_a for every vertex a, such that p_a ∈ Cl_ι(C_e) for every arc-end ι of every e at a. If so, there is a continuous semialgebraic section. H10(C⁰(X)) is decidable.

*Proof.*
- *Necessity.* The graph of a section over e is connected, so it lies in one C_e. Put p_a := (a, f(a)); along each end at a, (x, f(x)) → p_a.
- *Sufficiency.* This is `RealFunctionRingsOneVariable` Theorem A, Steps 1–3, applied over each arc via γ_e:
  - curve selection and monotonicity give an end germ of C_e converging to p_a;
  - path-connectedness of the fibre in the trivialisation joins the two end germs, and a free end needs no germ;
  - put f(a) := p_a. Continuity at a vertex holds because only finitely many arc-ends meet there, each converging to p_a. Isolated vertices only need p_a ∈ V_a.
- *Decidability.* For each of the finitely many choices of components, "∩_ι Cl_ι(C_{e(ι)}) ≠ ∅ at every vertex" is a first-order sentence with algebraic parameters. Run through all choices. ∎

The base is now a graph, so the one-variable chain criterion becomes a finite constraint satisfaction problem. A loop arc (both ends at one vertex) and the cyclic chain on S¹ are included.

### 3.3 Nonsingular curves: Theorem 3

Let X be a nonsingular real algebraic set of dimension 1 over Q^rc. Its components are finitely many: isolated points (0-dimensional components) and closed connected Nash curves K, each compact (≃ S¹) or not (≃ R). The rings D2 = D3 = D4 agree (§1).

**Theorem 3.** For each of the five classes, H10(𝒞(X)) is decidable. Moreover a system has a C^ω solution iff it has a Nash solution.

*Proof for C^k and C^∞.* Use a graph structure (Lemma 3.1) with arcs Nash-parametrised by coordinates, and at each vertex a a local Nash coordinate t (a coordinate function with dt|_K ≠ 0 at a). Two arc-ends meet at each non-isolated vertex.
- `RealFunctionRingsOneVariable` Theorems B and C are local in the base: one-sided jets at the vertices, flexibility (Lemmas 5.2–5.4) over the arcs. They transfer verbatim. Over an arc, pull V back by the Nash diffeomorphism γ_e; strata and the submersion condition pull back to the same structures. At a vertex, use the coordinate t.
- In Theorem C, the coefficients become the Nash germs x(t). Artin's approximation theorem and Greenberg's strong approximation theorem hold for systems over the Henselian ring R⟨t⟩ of algebraic power series. The "polynomial" divisibility step becomes divisibility in R⟨t⟩.
- The criterion is a chain condition around the graph, now possibly cyclic. It is decided by the same searches.

*Proof for C^ω and Nash.*
1. *Resolution tree.* Let V_X := {(x, y) : x ∈ X, P(x, y) = 0}, real algebraic over Q^rc. Build its resolution tree as in `RealFunctionRingsOneVariable` §7. The leaves are smooth M_i with regular maps φ_i := pr_x∘σ_i: M_i → X.
2. Each component K of X is open and closed in X, so φ_i^{−1}(K) is open and closed in M_i. Let M_i^{K,°} := {p ∈ φ_i^{−1}(K) : dφ_i(p) ≠ 0}, where dφ_i(p): T_pM_i → T_{φ_i(p)}K.
3. *Analytic ⇒ continuous section of a leaf.* Let f be an analytic section over K. The Q^rc-polynomials vanishing on its graph form a prime ideal, since O(K) is a domain. Descend in the tree to a leaf whose component contains the graph and whose singular locus does not. Lift through σ_i: off a discrete set the lift is clear; at the remaining points, use the valuative criterion of properness for the DVR R{t} (t a local analytic coordinate on K). Since φ_i∘f̃ = id_K, dφ_i ≠ 0 along f̃, so f̃(K) ⊂ M_i^{K,°}.
4. *Continuous ⇒ Nash.* By Theorem 2 a continuous section of φ_i: M_i^{K,°} → K can be taken semialgebraic. Lemma 3.2 below turns it into a Nash section s′, and σ_i∘s′ is a Nash section of V over K.
5. Components are independent, and isolated points only need non-empty fibres. Decide (iii) for each K by Theorem 2. ∎

**Lemma 3.2 (Nash correction over a curve).** Let M be a Nash manifold, K a connected 1-dimensional Nash manifold and φ: M → K a Nash submersion. If φ has a continuous semialgebraic section s, it has a Nash section s′. Moreover, if s is Nash near a finite set B and h is a Nash map with |h − s| small enough which agrees with s to order c at each b ∈ B, then the s′ built below agrees with s to order c at each b ∈ B.

*Proof.*
1. Let ρ: U → M be a Nash tubular retraction. Let τ be a Nash unit tangent field on K: the unit tangent vectors form a 2-sheeted Nash cover, and a continuous section of it is a component, hence Nash.
2. Put v(q) := (dφ_q)* τ(φ(q)) / |(dφ_q)* τ(φ(q))|², a Nash field on M with dφ(v) = τ∘φ.
3. For q ∈ M, the map λ ↦ φ(ρ(q + λ v(q))) ∈ K has derivative τ(φ(q)) ≠ 0 at λ = 0. Choose continuous semialgebraic κ, κ′ > 0 on M such that this map is a diffeomorphism from (−κ(q), κ(q)) onto a set containing the κ′(q)-neighbourhood of φ(q) in K. For x within κ′(q) of φ(q), let λ(x, q) be the unique solution of φ(ρ(q + λ v(q))) = x with |λ| < κ(q). It is semialgebraic and analytic (implicit function theorem), hence Nash.
4. By Efroymson take h Nash, so close to s that q(x) := ρ(h(x)) is defined and x lies within κ′(q(x)) of φ(q(x)). Put s′(x) := Θ(x, h(x)) := ρ(q + λ(x, q) v(q)) with q = ρ(h(x)). Then φ∘s′ = id.
5. If q = σ(x) for a section σ, then λ = 0 and Θ(x, σ(x)) = σ(x). Since Θ is Nash, agreement of h with s to order c at b gives agreement of s′ with s to order c at b. ∎

This also settles `RealFunctionRingsOneVariable` Prop G (the circle), and its extension to every nonsingular real algebraic curve, at the level of the rest of that folder. No global coordinate or angle function on K is needed.

### 3.4 Local rings at a singular point

Let a be a singular point of the real algebraic curve X. Its *real branches* are the germs of analytic arcs γ_B: (−δ, δ) → X, γ_B(0) = a, injective, one for each component of the real normalisation over a with 1-dimensional real trace. Each γ_B has algebraic (Nash) coordinates. Its two halves τ > 0 and τ < 0 are the half-branches, i.e. the arc-ends at a.

**Lemma 3.3 (conductor).** Let O ∈ {R[[x − a]], R{x − a}, R⟨x − a⟩} (formal, analytic, Nash germs). The restriction map O → ∏_B O_B, F ↦ (F∘γ_B)_B (with O_B = R[[τ]], R{τ}, R⟨τ⟩ respectively) has an image containing ∏_B τ^c O_B for some c = c_a. Modulo this ideal the image equals the image of the polynomials, a linear subspace W_a ⊂ ∏_B R[τ]/(τ^c), the same for all three O. W_a and c_a are computable from X.

*Proof sketch.* The image is O/I, with I the ideal of germs vanishing on X near a. It is a reduced one-dimensional local ring whose normalisation is ∏_B O_B. Its minimal primes are the real branches: a component with only a as real point would not be in the vanishing ideal of the real set. The normalisation is finite, so the conductor is non-zero and contains a power of the product of the uniformisers. The three rings have the same completion data. Polynomials are dense modulo any power of the maximal ideal, so they fill the image modulo the conductor. Computability: Puiseux parametrisations of the branches and the conductor of a plane-or-space curve singularity are effective (normalisation algorithms). ∎

**Lemma 3.4 (local characterisation, C^ω_loc and N_loc).** A function f on X near a is the restriction of an analytic (resp. Nash) germ at a iff every f∘γ_B is analytic (resp. Nash) in τ and the joint jets ((f∘γ_B) mod τ^{c_a})_B lie in W_a. In particular the values at τ = 0 agree.

*Proof.* (⇒) is clear. (⇐): subtract a polynomial realising the jets; the difference lies in the conductor, which is contained in the image. ∎

**Lemma 3.5 (flat extension, C^∞; sketch).** If e is a function on X near a such that every e∘γ_B is C^∞ and flat at τ = 0, then e is the restriction of a C^∞ germ flat at a.

*Sketch.*
1. Distinct half-branches h, h′ separate at a polynomial rate: dist(h(t), h′) ≥ c|x − a|^{Q′} (Łojasiewicz). Let 𝒽_h := {x : dist(x, h) < c|x − a|^Q} with Q > Q′; these horns are disjoint near a.
2. Let π_h be the nearest-point projection to h on 𝒽_h, and χ_h := χ(dist(x, h)²/(c²|x − a|^{2Q})) a cut-off. Both are smooth off a with all derivatives O(|x − a|^{−K}).
3. e∘γ_B is flat in τ, and |x − a| ≍ |τ|^{p} on the branch. So e∘π_h and all its derivatives are O(|x − a|^∞) on 𝒽_h.
4. E := Σ_h χ_h·(e∘π_h) is smooth off a, with all derivatives O(|x − a|^∞), hence C^∞ and flat at a. It restricts to e. ∎

**Lemma 3.6 (cone extension, C^k at ordinary points).** Suppose all branches at a are smooth (γ_B′(0) ≠ 0) with pairwise distinct tangent lines. Let f be a function on X near a with each f|_B of class C^k (in τ). Then f is the restriction of a C^k germ iff there is a polynomial T of degree ≤ k with k-jet(f∘γ_B) = k-jet(T∘γ_B) for all B.

*Proof.*
- (⇒) Take T to be the Taylor polynomial of an extension.
- (⇐) Let e_B := (f − T)|_B, which is C^k on B with zero k-jet at a, and let proj_B be a Nash retraction onto B near a. Then e_B∘proj_B is C^k with |∂^α(e_B∘proj_B)| = o(|x − a|^{k−|α|}).
- Let χ_B be smooth off a, homogeneous of degree 0 about a near a, equal to 1 on a thin cone around the tangent of B, with pairwise disjoint supports (the tangents are distinct). Then |∂^β χ_B| ≤ C|x − a|^{−|β|}.
- F := T + Σ_B χ_B·(e_B∘proj_B) is C^k off a and F − T has derivatives o(|x − a|^{k−|α|}). So F is C^k at a with Taylor polynomial T, and F|_B = T + e_B = f. ∎

Global statements follow from the local ones by partitions of unity (C^k, C^∞) or by definition (sheaf rings).

### 3.5 C^∞ on arbitrary algebraic curves: Theorem 4

For a component C of V over a half-branch arc of B, and for a Nash germ g(τ) on (−δ, δ) with P(γ_B(τ), g(τ)) ≡ 0, say g *enters* C on that half.

**Theorem 4.** V has a C^∞ section over X iff there are components C_e for all arcs such that:
- at every nonsingular vertex, consecutive components are Nash-linked (`RealFunctionRingsOneVariable` §6);
- at every singular vertex a, there are Nash germs g_B (one per branch, solving the system along B and entering the components of both halves of B) whose joint jets mod τ^{c_a} lie in W_a ⊗ R^m;
- at isolated points, fibres are non-empty.
This is decidable.

*Proof.*
- *Necessity.* f = F|_X with F ∈ C^∞. The Taylor series of f∘γ_B are formal solutions with joint jets in W_a (Lemma 3.3). Artin approximation over R⟨τ⟩ gives algebraic g_B agreeing with them to order max(c_a, N + 1), where N is the constant of Lemma 6.1 of the companion. So the g_B enter the same components and have the same jets mod τ^{c_a}.
- *Sufficiency.* The joint formal series lie in the image of R[[x − a]] (jets in W_a, conductor in the image). By Borel there is a C^∞ F₀ with F₀∘γ_B ≡ g_B formally. By Lemma 3.5 the flat differences extend. So the section defined near a by the g_B is in C^∞(X). Join the germs over the arcs by flexibility, Lemma 5.4 of the companion via γ_e.
- *Decidability.* Yes-search: certificates for the g_B as in the companion; the conditions are first-order. No-search: for each K test the first-order condition Crit_K: there are polynomial jets of order < K along all half-branches, in the companion's J^{K−1}_± sets of the chosen components, two-sided per branch, with joint jets mod τ^{c_a} in W_a. If Crit_K holds for K ≥ K₀ (Greenberg's constants for the systems over R⟨τ⟩, n ≥ max(c_a, N + 1)), Greenberg yields algebraic g_B with the same low jets, so the criterion holds. If the criterion holds, every Crit_K holds. Then search the finitely many component choices. ∎

### 3.6 C^k at ordinary singular points: Theorem 5

**Theorem 5.** Let all singular points of X be ordinary (smooth branches, pairwise distinct tangents). Then V has a C^k section (1 ≤ k < ∞) iff there are components C_e such that:
- at nonsingular vertices, the one-sided k-jet sets intersect (companion Theorem B);
- at each singular vertex a, there is T ∈ (R[x]_{≤k})^m such that for every half-branch h, the one-sided k-jet of T∘γ_h lies in J^k_+(C_h).
It is decidable.

*Proof.* Necessity: T is the Taylor polynomial of an extension. Sufficiency: companion Lemma 5.1 gives half-sections with these jets; on each branch the two halves join C^k. Lemma 3.6 shows the result is in C^k(X) near a. Join over the arcs by companion Lemma 5.4. The conditions are first-order in the coefficients of T. ∎

### 3.7 C^ω and Nash sheaf rings on arbitrary algebraic curves: Theorem 6

Let ν: X̃ → X be the real normalisation restricted to the 1-dimensional part: X̃ is the set of real points of the normalisation of the Zariski closure, a nonsingular real algebraic curve. Let B := ν^{−1}(Sing X) ∩ X̃, finite. Let Ṽ := {(t, y) : t ∈ X̃, P(ν(t), y) = 0}, with resolution leaves φ_i: M_i → X̃ and M_i^{°} := {dφ_i ≠ 0}.

**Theorem 6.** The following are equivalent, and decidable:
(i) V has a section in C^ω_loc(X);
(ii) V has a section in N_loc(X);
(iii) for each component K of X̃ there are a leaf i_K and a continuous section s_K of φ_{i_K} over K with values in M°_{i_K}, and for each b ∈ B ∩ K a jet j_b of a Nash section germ of φ_{i_K} at s_K(b), such that for every singular a the jets (pr_y∘σ_{i}∘j_b)_{b ∈ ν^{−1}(a)}, truncated mod τ^{c_a}, lie in W_a ⊗ R^m; and fibres over isolated points of X are non-empty.

*Proof sketch.*
- *(i) ⇒ (iii).* f∘ν is analytic on X̃ (Lemma 3.4). Lift it componentwise through the leaves as in Theorem 3, and read off the jets at B.
- *(iii) ⇒ (ii).*
  - φ_i is a submersion at p_b := s_K(b), so locally it is a product, and every section germ through p_b lies in the same components as s_K on both sides. Hence a Nash section germ σ_b with jet j_b exists, and s_K can be modified near b to equal σ_b (companion Theorem A, Step 2).
  - **Jet-interpolating approximation (Lemma 3.7).** If s is continuous semialgebraic, Nash near the finite set B, and τ > 0 is semialgebraic, there is a Nash h with |h − s| < τ agreeing with s to order c at B. Proof: let Π be a polynomial map interpolating the jets of s at B up to order 2c′ ≥ c + 1 (Hermite interpolation on a nonsingular curve). Then e := s − Π = O(|x − b|^{2c′+1}) near each b. With h_B := ∏_b |x − b|^{2c′}, e/h_B is continuous semialgebraic. Efroymson gives Nash k with |k − e/h_B| < τ/(1 + h_B). Put h := Π + h_B k. Then |h − s| = h_B|k − e/h_B| < τ, and h − s is Nash near b and O(|x − b|^{2c′}), so the jets agree up to order 2c′ − 1 ≥ c.
  - Lemma 3.2 then gives a Nash section s′ with the same jets at B.
  - f := pr_y∘σ_i∘s′ is Nash on X̃, takes equal values over each a, and has jets in W_a. By Lemma 3.4 it descends to a section in N_loc(X).
- *(ii) ⇒ (i)* is trivial.
- *Decidability.* The leaves, B, c_a and W_a are computable. For each discrete choice (leaves, components, which prescribed points), (iii) is a first-order condition on the points p_b and the jets j_b: the set of jets of Nash section germs of a Nash submersion at p is semialgebraic. The continuous-section part is Theorem 2 with the points b added as vertices and p_b prescribed. ∎

*Coherence (for T6′).* Let a ∈ X and J the ideal sheaf generated near a by generators of I_a (germs vanishing on X at a). J is reduced at a, and the non-reduced locus of a coherent ideal is analytic, so J is reduced near a. Let b ≠ a be a real point near a. Every irreducible component W of the complex germ Z(J) at a that passes through b is either conjugation-invariant with a 1-dimensional real trace (a complexified real branch) or meets its conjugate only at a. In the latter case it has no real point b ≠ a. So near b, Z(J) is the complexification of the smooth real curve germ X_b. J_b, being radical, is then its ideal, i.e. J_b = I_{X,b}. Hence the ideal sheaf of X is coherent. Cartan's Theorem B on an open neighbourhood gives C^ω_loc(X) = C^ω_nb(X). (Coherence of real-analytic curves is believed to be classical; we did not locate a reference.)

*Nash (O2).* The analogous identification N_loc(X) = N_nb(X) for singular curves needs a global extension theorem for Nash functions. We could not supply one, so H10(N_nb(X)) on singular curves is left OPEN, although Theorem 6 decides N_loc.

### 3.8 What remains open on curves

- **O1: C^k at non-ordinary singular points** (cusps, tacnodes, tangent branches). Lemma 3.6 fails. For the tacnode y(y − x²) = 0, a C^k extension of (f₁ on y = 0, f₂ on y = x²) needs Whitney-type conditions on f₂ − f₁ with loss of derivatives (roughly, divisibility by x² in a C^k sense with weights). These are not finite-jet conditions. We expect decidability via Puiseux exponents of semialgebraic witnesses, but this is not proved. Linear analogues are treated by Bierstone–Campesato (arXiv 2610.07210).
- **O2: Nash neighbourhood rings on singular curves** (above).

---

## 4. The dichotomy theorem

**Theorem (dimension dichotomy).** Let X ⊂ R^N be a real algebraic set defined over Q^rc (e.g. over Q). Let H10(𝒞(X)) denote solvability of polynomial systems with coefficients in Z[x]|_X in the ring 𝒞(X).

1. If dim X ≥ 2, then for every class 𝒞 ∈ {C⁰, C^k, C^∞, C^ω, N} and every definition D1–D4, indeed for every ring of continuous functions on X containing the restrictions of global Nash functions, H10 is undecidable. A single computable family of systems witnesses this for all these rings simultaneously. *(PROVED-informal.)*
2. If dim X ≤ 1, H10(𝒞(X)) is decidable for:
   - C⁰ (any X; Theorem 2);
   - all five classes when X is nonsingular (Theorem 3);
   - C^∞ (any X; Theorem 4, sketch);
   - C^k when all singular points are ordinary (Theorem 5);
   - C^ω_loc = C^ω_nb (conditional on Theorem B, Theorem 6/T6′) and N_loc (Theorem 6, sketch).
   OPEN: C^k at non-ordinary singular points; N_nb on singular curves.

Corollaries: Sⁿ and Tⁿ are undecidable for n ≥ 2 and decidable for n ≤ 1 (S¹ = T¹ is nonsingular). The same holds for open semialgebraic subsets of Rⁿ: n ≥ 2 undecidable; n = 1 (finite unions of open intervals) decidable for all five classes, by Theorem 3 with free ends, or directly by a rational Nash diffeomorphism of an interval onto R.

---

## 5. Germs

Rings of germs at 0 ∈ Rⁿ, constants Z[x]: a system is solvable if it has germ solutions, i.e. solutions on some neighbourhood of 0.

### 5.1 C^ω, Nash, C^∞ germs (G1)

**Theorem 7.** For every n, the following are equivalent for a system P(x, y) = 0 over Z[x]: solvable in R[[x]]; in R{x}; in R⟨x⟩; in C^∞ germs. Solvability is decidable.

*Proof.*
- C^∞ germ ⇒ formal: take Taylor series.
- Formal ⇒ convergent (Artin 1968) and ⇒ algebraic (Artin 1969). Nash ⇒ C^ω ⇒ C^∞ trivially.
- Decision.
  - *Yes:* enumerate Nash germ certificates (a polynomial R(x, w) with a simple root w₀ at 0, plus a polynomial truncation) and verify P(x, g(x)) = 0 near 0 by Tarski.
  - *No:* by strong approximation for R[[x₁,…,xₙ]] (Pfister–Popescu 1975), there is β such that a solution mod m^β implies a true solution. So non-solvability is witnessed by some d with no solution mod m^d. That is a first-order statement in finitely many real unknowns (the coefficients of the truncations).
- Status: CONDITIONAL on the three quoted theorems. None of these papers, nor Becker–Denef–Lipshitz–van den Dries ("Ultraproducts and approximation in local rings I"), was read for this folder. ∎

*Sanity check.* For the family of §5.2 the lowest homogeneous parts of a formal solution would be a homogeneous **polynomial** solution of the continuous problem in a fixed degree. That is a degree-bounded question, consistent with Theorem 7 and with Theorem 8 below.

### 5.2 C^k germs, n ≥ 3, are undecidable (G2)

**Theorem 8.** For each 0 ≤ k < ∞ and n ≥ 3, solvability of polynomial systems over Z[x] in germs at 0 of C^k functions on Rⁿ is undecidable.

*Construction (n = 3; for n > 3 compose with, resp. restrict to, a coordinate projection).*
1. *Homogeneous target.* Take g, N₁, N₂ of §2.1 in R⁵ and put g_h(y′, y₆) := y₆^E g(y′/y₆) with E ≥ deg g, a homogeneous polynomial on R⁶. Let Y₀^h be the component of {g_h > 0} containing the cone over N₁ × {1}. As in the sandwich lemma, g_h < 0 on the cone over the shell (B ∖ int N₂) × {1}. The frontier in R⁶ ∖ 0 of cone(int N₂ × {1}) is cone(∂N₂ × {1}), because int N₂ is bounded. So Y₀^h ⊂ cone(int N₂ × {1}) ≃ int N₂. Hence a loop in cone(N₁ × {1}) is null in Y₀^h iff its chart image is trivial in G₀.
2. *Homogeneous loop data on a cone.* Let Z := {x₃² = x₁² + x₂²}. With T_w = Σ_{j ≤ J}(a_j cos jφ + b_j sin jφ) and M even, M ≥ max(J, k + 3), put
   P′_w(x) := Σ_j Re((a_j − i b_j)(x₁ + i x₂)^j) x₃^{M−j},  P_{w,6} := x₃^M,
   a homogeneous map P_w: R³ → R⁶ of degree M with rational coefficients; D_w ∈ Z_{>0} clears its denominators and P̃_w := D_w P_w.
   - On the upper circle {x₃ = r, x₁² + x₂² = r²}: P_w = r^M (T_w(φ), 1).
   - On the lower circle {x₃ = −r}: P_w = r^M (T_w(φ + π), 1), since M is even.
3. *The system Γ_w* (L := k + 1):
   g_h(F)·H² = (x₁² + x₂² + x₃²)^{(EM + 2L)/2},
   D_w F − P̃_w = (x₃² − x₁² − x₂²)·Q.

*(⇒), any continuous germ solution on B_δ.* Fix 0 < r < δ/2 and let D_r := {x₃ = r, x₁² + x₂² ≤ r²}, a disc in B_δ ∖ {0}.
1. The right side of the first equation is positive on D_r, so F(D_r) ⊂ {g_h > 0}.
2. On ∂D_r ⊂ Z, F = P_w = r^M(T_w, 1) ∈ cone(N₁ × {1}).
3. By connectedness F(D_r) ⊂ Y₀^h, so the loop T_w is null in N₂. Hence w = 1.

*(⇐), w = 1.*
1. Let Φ: S² → Y₀^h be smooth, equal to P_w/|x|^M on a band around the two circles Z ∩ S² (where this lies in Y₀^h, by openness), and arbitrary inside the two caps and the equatorial band. The extension exists because both boundary loops are null (w = 1) and hence homotopic to each other. Smoothness: Whitney approximation relative to the band.
2. Put F := |x|^M Φ(x/|x|). It is homogeneous of degree M and smooth off 0, hence C^{M−1} ⊃ C^k at 0 (derivatives of order j are homogeneous of degree M − j > 0). Moreover F = P_w on a conic neighbourhood of Z.
3. Q := (D_w F − P̃_w)/(x₃² − x₁² − x₂²) off that neighbourhood, and 0 on it. It is homogeneous of degree M − 2 and smooth off 0, hence C^{M−3} ⊃ C^k.
4. g_h(F) = |x|^{EM} g_h(Φ) with g_h(Φ) > 0. So H := |x|^L/√(g_h(Φ(x/|x|))) is homogeneous of degree L, hence C^{L−1} = C^k, and g_h(F)H² = |x|^{EM+2L}.
5. At 0 everything vanishes and both equations hold.

w ↦ Γ_w is computable for fixed k. ∎

*Why this does not contradict "conic structure".* A germ solution only has to exist on some ball. The discs D_r avoid the apex, and Z ∖ {0} has circle links. The target condition is forced on the punctured ball only (the right side vanishes at 0), and the apex of the homogeneous target is allowed as F(0). The loops are prescribed at every scale by homogeneity. C^∞ germs escape because homogeneous non-polynomial maps are not C^∞ at 0.

### 5.3 n = 1 and n = 2 (G3, G4)

- **n = 1.** Germ versions of `RealFunctionRingsOneVariable` Theorems A and B: one point, two sides, components over (0, ε) and (−ε, 0), closure (C⁰) or k-jet (C^k) conditions. They are first-order, so decidable (PROVED-informal). C^∞ and C^ω germs are covered by Theorem 7.
- **n = 2, C⁰ and C^k.** OPEN. *Method no-go:* an algebraic curve germ at 0 ∈ R² is a cone over finitely many points, so it contains no loop avoiding 0, and divisibility constraints (T2) prescribe values only on finitely many arcs through 0. The target condition (T1) holds either at 0 too (then everything contracts to F(0)) or only off 0 (then the cone extension F = |x|^M Φ(x/|x|) always exists). Every instance built from (T1)/(T2) is therefore decided by a path-component test. Whether other constraint shapes encode a word problem in two-variable germs is not known.

---

## 6. Inputs (all cited, numbers not rechecked)

- Novikov–Boone (unsolvable word problem).
- Bochnak–Coste–Roy, *Real Algebraic Geometry*: semialgebraic Tietze (Prop. 2.6.9), stratification (§9.1), triangulation (§9.2), Hardt triviality (Thm 9.3.2), Efroymson approximation (§8.8), Nash tubular neighbourhoods (§8.9).
- Tarski–Seidenberg; curve selection; monotonicity.
- For T3–T6, as in `RealFunctionRingsOneVariable`: Artin approximation (1969), Greenberg strong approximation (1966), Hironaka resolution / algorithmic resolution.
- For T6′: Cartan's Theorem B for coherent real-analytic sheaves.
- For G1: Artin (1968), Artin (1969), Pfister–Popescu (1975).

## 7. Routes examined and set aside

- **Localising the target condition** (only near the chosen point) by an implication lemma or an x-dependent target Y′ ⊂ R⁵ × R^N. This works (§2.8 lemma) but is unnecessary: the w = 1 solution factors through a disc.
- **Ambient circle data with only (r₀, l)**: the ambient zero set is an (N − d + 1)-sphere on which polynomial data need not lie in Y₀. For neighbourhood witnesses this is harmless (Theorem 1 uses Tietze on X). For global witnesses it is repaired by adding rational equations f of X (Theorem 1′).
- **Cylinder instead of sphere** (|u − c|² = ε², making the loop round): the zero set acquires far-away components. Replaced by the sphere plus Lemma 2.2's explicit polynomial normalisation.
- **Germs via homogeneous loop data of degree 0**: impossible (no continuous limit at 0). Replaced by degree-M data plus a homogeneous target with apex excluded (§5.2).

## 8. Check of the companion folders

Both were read in full. **No error was found.** Remarks:
- `RealFunctionRingsHilbertTenth` §5 lists n = 1 as OPEN; that is superseded by `RealFunctionRingsOneVariable`, not an error.
- `RealFunctionRingsOneVariable` §10 (circle) is a sketch. Theorem 3 here supplies the missing correction step (Lemma 3.2) for any nonsingular curve, without an angle function.
- `RealFunctionRingsOneVariable` Theorem D: the lift in (i) ⇒ (iii) uses the valuative criterion for R{t}. This is fine because properness gives existence and uniqueness for any DVR, and real-valuedness follows from uniqueness under conjugation. We note this as the step most worth a second reading there.

## 9. Relation to earlier work

- The two companion folders (Rⁿ, n ≥ 2 undecidable; R decidable). Here: arbitrary sets X, all definitions of the rings, germs.
- `HilbertTenthSandwichFunctionRings` (same repository) proves a sandwich theorem for rings of **complex-valued** functions with two constants having a local continuous section over an open subset of C². It does not apply to real-valued rings with real constants, whose image in C² has empty interior. The real sandwich here (every ring between N(R^N)|_X and C⁰(X)) is the real analogue for sources of dimension ≥ 2.
- Linear problems on curves (Bierstone–Campesato arXiv 2610.07210; Fefferman–Luli; Jiang–Luli) are cited in `RealFunctionRingsOneVariable`; they concern linear equations. Not re-read here.
- No statement of Theorems 1, 1′, 2–6, 8 was found, but no new literature search was made.

## 10. Weakest steps

1. **Theorem 8 (C^k germs, n ≥ 3)**: new, short, and checked once. The steps most worth re-checking are the frontier claim for the homogeneous target and the C^k regularity of the homogeneous witnesses (in particular H).
2. **Theorems 4 and 6** are sketches (flat extension Lemma 3.5; conductor computability; first-order description of section jets).
3. **Lemma 2.3** (rational local equations from a Q^rc-defined Zariski closure): standard Galois-closure argument, written in condensed form.
4. Citations: exact BCR numbers; Pfister–Popescu for R[[x]] with real coefficients; Greenberg over R⟨t⟩ with Nash coefficients.

## 11. Open questions

- O1 and O2 (§3.8): C^k at cusps and tacnodes; Nash neighbourhood rings on singular curves.
- G4: C⁰ and C^k germs at 0 ∈ R².
- Uniformity in X: is the map (defining equations of X, system) ↦ answer computable for dim X ≤ 1? The proofs give an algorithm uniform in the system for each fixed X; uniformity in X seems to follow from the same searches but is not checked.
- Complexity on curves (as in the companion: only ∃R-hardness is known).
- Mixed problems: a 1-dimensional X with an additional non-algebraic constant (e.g. e^x).
