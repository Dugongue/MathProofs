# Smooth functions on singular real curves: proofs

**Status: written proof, not independently audited.**

## 0. Setting and notation

X ⊂ R^N is a real algebraic curve over the real algebraic numbers, and a ∈ X. Near a, X is a finite union of *half-branches*: Nash arcs h with a ∈ h̄ and h̄ ∩ h̄′ = {a} for h ≠ h′. The *real branches* B at a are injective Nash (Puiseux) parametrisations γ_B: (−δ, δ) → X with γ_B(0) = a. Each consists of two half-branches. On a half-branch h with parameter τ ≥ 0 (after reflecting τ if needed), |γ_h(τ) − a| ≍ τ^{p_h} for some integer p_h ≥ 1.

C^k(X), 0 ≤ k ≤ ∞, is the ring of restrictions to X of C^k functions on R^N. X is closed, so global, neighbourhood and local definitions agree (partitions of unity). A system P(x, y) = 0 with coefficients in Z[x₁, …, x_N] is *C^k-solvable* on X if it has a solution y ∈ C^k(X)^m.

From the folder `RealFunctionRingsDimensionDichotomy` (§3.4) we use:

**Lemma 3.3 (conductor).** The restriction map R[[x − a]] → ∏_B R[[τ]], F ↦ (F∘γ_B)_B, has an image containing ∏_B τ^c R[[τ]] for some c = c_a. Modulo this ideal the image is a linear subspace W_a ⊂ ∏_B R[τ]/(τ^c), the image of the polynomials. The same holds for convergent and algebraic series.

This is the classical fact that the conductor of a reduced one-dimensional complete local ring in its normalisation is non-zero. The normalisation here is ∏_B R[[τ]].

## 1. Flat extension (Theorem A)

**Theorem A.** Let (X, a) ⊂ R^N be a germ of a closed semialgebraic set of dimension 1. Let e: X → R be such that, for every half-branch h, e∘γ_h is C^∞ on [0, δ) and flat at 0. Then e is the restriction of a C^∞ germ E at a that is flat at a.

No hypothesis on tangency, multiplicity or the number of half-branches is made. Cusps, tacnodes and tangent branches of space curves are all included.

We use one fact about semialgebraic growth repeatedly.

**(G)** Let S be a semialgebraic set with a ∈ S̄ and g: S → R semialgebraic. Suppose that for every small r > 0 the function g is bounded on S ∩ {|x − a| = r}. Then there are C, K with |g(x)| ≤ C|x − a|^{−K} near a. Likewise, a semialgebraic function of r > 0 that is positive near 0 is ≥ c r^{K} near 0.

*Proof.* M(r) := sup over S ∩ {|x − a| = r} of |g| is a semialgebraic function of one variable. It is finite near 0, so it has a Puiseux expansion at 0⁺. The second statement is proved the same way. ∎

**Step 1 (separation).** For h ≠ h′ the function q ↦ dist(q, h′) on h is semialgebraic and positive near a. By (G) and the curve selection lemma there are c₁ > 0 and Q₁ with dist(q, h′) ≥ c₁|q − a|^{Q₁} for q ∈ h near a.

**Step 2 (reach).** Fix h. Let F_h be the set of x near a, x ∉ h̄, where the nearest point of h̄ to x is either not unique, or equal to a, or a focal point of h. Here "focal" means the Hessian of |x − ·|² along h degenerates there. Put δ_h(r) := inf{dist(x, h) : x ∈ F_h, |x − a| = r}.

This is positive for small r. Indeed, if dist(x, h) is small compared with r = |x − a|, every nearest point p satisfies |p − a| ∈ [r/2, 2r]. The arc h ∩ {r/2 ≤ |p − a| ≤ 2r} is a compact embedded C² arc, which has positive reach. Points of h closer to a are at distance ≥ r/2 from x.

By (G), δ_h(r) ≥ c₂ r^{Q₀}. Fix Q > max(Q₀, Q₁, 1) and put

  H_h := {x : 0 < |x − a| < r₀, dist(x, h) < (c/2)|x − a|^Q},  with c := min(c₁, c₂) small.

On H_h the nearest-point map π_h: H_h → h is single-valued and Nash, by the implicit function theorem away from focal points. Moreover:

- the horns H_h are pairwise disjoint near a;
- X ∩ H_h = h near a.

Both follow from Step 1 by the triangle inequality. If x ∈ H_h ∩ H_{h′} and p = π_h(x), then |p − a| ≍ |x − a| and dist(p, h′) < c|x − a|^Q, which contradicts Step 1 for Q > Q₁.

**Step 3 (polynomial bounds).** Put σ_h := γ_h^{−1}∘π_h: H_h → (0, δ). This is the parameter of the nearest point. It is Nash on H_h. Fix a slightly larger horn H′_h, built with c in place of c/2, on which the same holds. Every partial derivative of σ_h is semialgebraic and continuous on H′_h, hence bounded on the compact sets H̄_h ∩ {|x − a| = r}. By (G):

  |∂^α σ_h(x)| ≤ C_α |x − a|^{−K_α}  on H_h.

Also |γ_h(τ) − a| ≥ c₃ τ^{p_h} gives

  σ_h(x) ≤ C |π_h(x) − a|^{1/p_h} ≤ C′ |x − a|^{1/p_h}.

**Step 4 (cut-off).** Let χ ∈ C^∞(R) with χ = 1 on (−∞, 1/16] and χ = 0 on [1/4, ∞). Put

  χ_h(x) := χ( |x − π_h(x)|² / ((c/2)² |x − a|^{2Q}) )  on H_h,  and χ_h := 0 elsewhere off a.

The ratio inside χ is < 1 on H_h, equals 1 on the lateral boundary, and is Nash on H_h. So χ_h is C^∞ on the punctured ball and vanishes near ∂H_h. By (G), its derivatives are O(|x − a|^{−K}). Also χ_h = 1 on h, and supp χ_h ⊂ H_h.

**Step 5 (assembly).** Put e_h := e∘γ_h, which is C^∞ on [0, δ) and flat at 0. Define

  E(x) := Σ_h χ_h(x) · e_h(σ_h(x))  for 0 < |x − a| < r₀,  and E(a) := 0.

By Faà di Bruno, ∂^α(e_h∘σ_h) is a finite sum of terms e_h^{(j)}(σ_h) · ∏ ∂^{β_i}σ_h with j ≤ |α|. Flatness gives |e_h^{(j)}(τ)| ≤ C_{j,M} τ^M for every M. With Step 3:

  |∂^α(e_h∘σ_h)(x)| ≤ C_{α,M} |x − a|^{M/p_h − K}  for every M.

So every derivative of E on the punctured ball is O(|x − a|^M) for every M. A function that is C^∞ off a, continuous at a, and has every derivative tending to 0 at a is C^∞ at a with all derivatives 0 there. This follows by induction on the order, using the mean value theorem along segments; the punctured ball is path-connected by segments avoiding a when N ≥ 2, and for N = 1 the statement is the one-variable lemma.

On X: a point q ∈ h near a lies in H_h only, where χ_h = 1 and σ_h(q) = γ_h^{−1}(q). So E(q) = e(q). Also E(a) = 0 = e(a), by flatness. ∎

*Remark.* Tangency enters only through the exponents Q₁ (contact order) and p_h (Puiseux multiplicity). Flatness absorbs every polynomial loss. This is exactly why finite k needs divided differences (a bound o(|x − a|^{k−j}) does not absorb polynomial losses), while k = ∞ does not.

## 2. C^∞(X) = ∩_k C^k(X) (Theorem B)

**Theorem B.** Let X ⊂ R^N be a real algebraic curve and f: X → R. The following are equivalent:

1. f ∈ C^∞(X);
2. f ∈ C^k(X) for every k;
3. near every point a, every f∘γ_B is C^∞ on (−δ, δ), and the joint jets ((f∘γ_B) mod τ^{c_a})_B lie in W_a; and f is C^∞ along X away from its singular points.

*Proof.*
- (1)⇒(2) is trivial.
- (2)⇒(3). For each k, f = F_k|_X with F_k ∈ C^k. Since γ_B is analytic, f∘γ_B = F_k∘γ_B is C^k for every k, hence C^∞. For k + 1 ≥ c_a, the k-th Taylor polynomial of F_k at a satisfies T_k∘γ_B ≡ f∘γ_B mod τ^{k+1}, so the joint jets mod τ^{c_a} lie in W_a.
- (3)⇒(1). Fix a singular point a. By Lemma 3.3 there is a formal series T ∈ R[[x − a]] with T∘γ_B = (Taylor series of f∘γ_B) for all B. Indeed, pick an element of the image congruent mod the conductor to the jets, then correct by an element of ∏_B τ^{c}R[[τ]], which lies in the image. By Borel's theorem there is F₀ ∈ C^∞ with Taylor series T at a. Then e := f − F₀|_X has e∘γ_B C^∞ and flat at 0 on every branch. Theorem A gives E with E|_X = e near a, so f = (F₀ + E)|_X near a. At non-singular points f extends locally through a Nash tubular retraction. Global: partition of unity. ∎

So the C^∞ restriction criterion at any singular point, tangent branches included, is a pure jet condition: branchwise smoothness plus finitely many linear conditions on jets of order < c_a. This contrasts with finite k (folders `DifferentiableFunctionsOnPlaneCurveSingularities`, `DifferentiableFunctionsOnSpaceCurves`), where divided differences across branches are needed.

**Example.** X: y(y − x²)(y + x²) = 0 in R².
- The values (0, 0, x³) on the three branches are C¹ but not C², and not C^∞. A polynomial vanishing on y = 0 and on y = x² is y(y − x²)S. Its value on y = −x² is 2x⁴S(x, −x²), which has order ≥ 4. So the τ-jets (0, 0, x³) mod x⁴ are not in W_0.
- The values (0, 0, e^{−1/x²}) are C^∞, by Theorem A.

## 3. H10: C^∞ against C^k (Theorem C)

**Theorem C.** For every real algebraic curve X ⊂ R^N over the real algebraic numbers and every system P, the following are equivalent:

1. P is C^∞-solvable on X;
2. P is C^k-solvable on X for every k;
3. P is C^k-solvable on X for some k ≥ k₀(P, X).

The threshold k₀ is computable from (P, X).

This rests on the component framework of `RealFunctionRingsDimensionDichotomy` Theorem 4 and its companion `RealFunctionRingsOneVariable` (Lemma 6.1 and the one-sided jet sets J^k_±). Its necessity step is Artin approximation over R⟨τ⟩, and its no-search step is Greenberg's strong approximation. Theorem A supplies the flat extension, which was only sketched there.

*Proof.*
- (1)⇒(2) is trivial, and (2)⇒(3) too.
- (3)⇒(1). Theorem 4 there decides C^∞-solvability by the tests Crit_K. For a choice of components, Crit_K asks for polynomial jets of order < K along all branches, in the sets J^{K−1}_± of the chosen components, two-sided per branch, with joint jets mod τ^{c_a} in W_a, and Nash-linking data at non-singular vertices of the same order. Greenberg's theorem gives K₀ such that Crit_{K₀} for some component choice implies a C^∞ solution.

  Let f be a C^k solution with k ≥ K₀ − 1 and k + 1 ≥ max_a c_a. On each branch, f∘γ_B is a C^k section of the pulled-back family over (−δ, δ), entering some components on the two halves. Its Taylor polynomial of order k is two-sided and lies in J^k_± of those components. Writing f = F|_X, the joint jets mod τ^{c_a} are those of the Taylor polynomial of F, hence in W_a. At non-singular vertices the same holds with the local coordinate. So Crit_{k+1} holds, hence Crit_{K₀} holds, and P is C^∞-solvable.

  Put k₀ := max(K₀ − 1, max_a c_a).
- *Computability of a valid threshold.* If P is C^∞-solvable, any k₀ works. Otherwise some C^k fails. Run the C^k decision procedures (decidable for every curve in R^N, `DifferentiableFunctionsOnSpaceCurves` Theorem 3) for k = 1, 2, … until one reports "no". The first such k is a valid threshold. Which case holds is decided by Theorem 4. ∎

*Corollary.* H10(C^∞(X)) is decidable for every real algebraic curve X ⊂ R^N, at the written-proof level of the framework above, with the flat-extension step now proved in full.

## 4. C^ω against C^∞ (Theorem D)

**Theorem D (germs coincide).** Let a ∈ X. A system P is solvable in C^∞ germs of X at a iff it is solvable in C^ω germs, iff in Nash germs, iff in formal branch series with joint jets in W_a.

*Proof.* Let f be a C^∞ germ solution. Its branch Taylor series f̂_B solve P formally, with joint jets mod τ^{c_a} in W_a. Artin's approximation theorem over R⟨τ⟩, applied to each branch separately, gives Nash solutions g_B with g_B ≡ f̂_B mod τ^{c_a}. So their joint jets lie in W_a. By Lemma 3.4 of the dichotomy folder (the conductor argument), the family (g_B) is the restriction of a Nash germ. Nash ⇒ C^ω ⇒ C^∞ is trivial, and formal ⇒ Nash is the same argument. ∎

**Proposition D′ (global difference).** On X = R the system

  y z = 0,  y u = −x − 1 + v²,  z u′ = x − 1 + v′²

is C^∞-solvable but not C^ω-solvable (nor Nash-solvable).

*Proof.*
- *Not C^ω.* C^ω(R) is a domain, so y ≡ 0 or z ≡ 0. If y ≡ 0, then v(−2)² = −1, which is impossible. If z ≡ 0, then v′(2)² = −1, which is impossible.
- *C^∞ solution.*
  - Take y := e^{−1/x²} for x < 0 and y := 0 for x ≥ 0, and z(x) := y(−x). Then yz = 0.
  - Choose v ∈ C^∞ with v² = x + 1 on x > −1/2. Put u := (−x − 1 + v²)/y on x < 0 and u := 0 on x ≥ −1/2. These agree on the overlap, since the numerator vanishes there, and u is smooth because y ≠ 0 on x < 0.
  - Symmetrically, choose v′ with v′² = 1 − x on x < 1/2, and put u′ := (x − 1 + v′²)/z on x > 0 and u′ := 0 on x ≤ 1/2. ∎

So at the level of germs the analytic and smooth problems on a singular curve have the same solvable systems (Theorem D). The global gap comes entirely from gluing along arcs with flat functions, which C^∞(X) allows and C^ω(X) does not. Tangent branches add nothing to this gap.

## 5. Open

- An explicit (e.g. primitive-recursive) bound for k₀(P, X) in terms of P and X, which would need effective Greenberg constants over R⟨τ⟩.
- Theorem A for closed subanalytic or o-minimal 1-dimensional sets. The proof uses only (G), curve selection and reach estimates, so polynomially bounded o-minimal structures should work verbatim. Not checked.
- C^k germs at 0 ∈ R² with positive-dimensional fibres (unchanged).

## References

- H. Whitney, Analytic extensions of differentiable functions defined in closed sets, Trans. AMS 36 (1934).
- É. Borel's lemma on realising formal power series.
- M. Artin, On the solutions of analytic equations, Invent. Math. 5 (1968); Algebraic approximation of structures over complete local rings, Publ. IHÉS 36 (1969).
- M. J. Greenberg, Rational points in Henselian discrete valuation rings, Publ. IHÉS 31 (1966).
- J. Bochnak, M. Coste, M.-F. Roy, Real Algebraic Geometry (curve selection, Puiseux growth, Łojasiewicz inequality).
- E. Bierstone, P. Milman, W. Pawłucki, Differentiable functions defined in closed sets. A problem of Whitney, Invent. Math. 151 (2003), arXiv:math/0111213.
- S. Izumi, Restrictions of smooth functions to a closed subset, Ann. Inst. Fourier 54 (2004), arXiv:math/0312226.
