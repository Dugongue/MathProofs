# Hilbert's tenth problem for rings of real functions of one variable

Informal written proof, checked once by hand, not independently audited. Priority not established (see §11).

## 0. Status of the claims

Throughout, R is one of N(ℝ) (Nash), C^ω(ℝ), C^∞(ℝ), C^k(ℝ) (1 ≤ k < ∞), C(ℝ). The problem H10(R): given P₁,…,P_s ∈ ℤ[x, y₁,…,y_m], decide whether there are f₁,…,f_m ∈ R with P_j(x, f(x)) ≡ 0 for all j.

| Claim | Status |
|---|---|
| **Thm A.** H10(C(ℝ)) is decidable. A continuous solution exists iff a finite chain criterion (§4) holds, iff a continuous semialgebraic solution exists. | PROVED-informal. Rests on Hardt triviality, curve selection, the monotonicity theorem, Tarski–Seidenberg (all cited). |
| **Thm B.** For every 1 ≤ k < ∞, H10(C^k(ℝ)) is decidable, by a chain criterion with one-sided k-jets at finitely many points (§5). If a C^k solution exists, a semialgebraic C^k one exists. | PROVED-informal. Adds: a Puiseux lemma with one parameter (proved here, Lemma 5.3), a flexibility lemma over good intervals (Lemma 5.4), Whitney approximation, a semialgebraic stratification (cited). |
| **Thm C.** H10(C^∞(ℝ)) is decidable. A C^∞ solution exists iff the chain criterion holds with *Nash germs* at the finitely many exceptional points. There is K₀ = K₀(P) such that C^∞-solvable ⟺ C^{K₀}-solvable. | PROVED-informal, CONDITIONAL on Artin's approximation theorem and Greenberg's strong approximation theorem for the Henselian DVR of real algebraic power series (cited). |
| **Thm D.** H10(C^ω(ℝ)) = H10(N(ℝ)) (same solvable systems) and it is decidable. | PROVED-informal, CONDITIONAL on Hironaka's resolution of singularities over ℚ, Efroymson's Nash approximation theorem, Nash tubular neighbourhoods (cited). |
| **Prop E.** The five problems are pairwise different: C ⊋ C¹ ⊋ ⋯ ⊋ C^k ⊋ C^{k+1} ⊋ ⋯ ⊋ C^∞ ⊋ C^ω = N as sets of solvable systems. | PROVED-informal (explicit examples, §8) |
| **Prop F.** Each of the five problems is hard for the existential theory of the reals. | PROVED-informal (constants, §9). Upper complexity bounds: OPEN (our algorithms use unbounded searches). |
| **Prop G.** The same decidability holds for functions on the circle S¹ = {x₁² + x₂² = 1}, constants x₁, x₂. | PROVED-informal at sketch level (§10) |
| Semialgebraic witnesses: for k < ∞, a C^k solution implies a semialgebraic C^k one; for k = ∞ this fails (a C^∞-solvable system with no Nash solution). | PROVED-informal (Cor 5.6, Ex 8.2) |

Together with the folder `RealFunctionRingsHilbertTenth` of this repository (undecidable for every n ≥ 2 and each of the five rings), this shows that the threshold n ≥ 2 there is sharp for all five rings.

---

## 1. Reformulation

Let V = {P₁ = ⋯ = P_s = 0} ⊂ ℝ^{1+m} and π: V → ℝ, π(x, y) = x. A tuple f ∈ R^m solves the system iff its graph lies in V, i.e. iff f is a **section of class R** of π. So H10(R) asks whether a real algebraic set defined over ℚ admits an R-section over the whole x-line. Most arguments below work for an arbitrary semialgebraic set S ⊂ ℝ^{1+m} in place of V. When closedness matters this is said.

Notation. For J ⊂ ℝ write S_J = S ∩ π⁻¹(J) and S_x = fibre over x, viewed in ℝ^m. A *component* of S_J means a connected component; components of semialgebraic sets are finitely many and semialgebraic.

## 2. Cited tools

- (H) **Hardt triviality with compatible subsets** (Bochnak–Coste–Roy, *Real Algebraic Geometry*, Thm 9.3.2). Given semialgebraic S ⊂ ℝ^{1+m} and finitely many semialgebraic subsets S_α ⊂ S, there is a finite set A ⊂ ℝ such that over each component J of ℝ ∖ A there are a semialgebraic set F_J and a semialgebraic homeomorphism h_J: J × F_J → S_J with π∘h_J = pr₁ and h_J(J × F_{J,α}) = S_α ∩ S_J for subsets F_{J,α} ⊂ F_J.
- (CS) **Curve selection** (BCR 2.5.5); (M) **monotonicity** of one-variable semialgebraic functions; **Puiseux** expansions of one-variable semialgebraic germs.
- (T) **Tarski–Seidenberg**: the first-order theory of (ℝ, +, ·, <) is decidable, and a sentence with parameters existentially quantified holds over ℝ iff it holds over the real algebraic numbers.
- (CC) Connected components of a semialgebraic set given by a formula with real algebraic parameters are computable (Basu–Pollack–Roy, *Algorithms in Real Algebraic Geometry*, roadmap algorithms).
- (St) Every real algebraic set V has a finite partition into connected Nash submanifolds S_α, each relatively open in the zero set of polynomials Q_α whose Jacobian has rank codim S_α at every point of S_α (iterate "regular points / singular locus", BCR §3.3 and §9.1).
- (Ł) **Łojasiewicz-type growth**: a semialgebraic function δ > 0 on (a, a+ε) satisfies δ(x) ≥ c(x−a)^N near a for some c > 0, N ∈ ℕ. This follows from Puiseux.
- (E) **Efroymson's approximation**: continuous semialgebraic maps from a Nash manifold are approximable by Nash maps in the semialgebraic C⁰ fine topology (BCR §8.8). (NT) **Nash tubular neighbourhoods**: a Nash submanifold M ⊂ ℝ^N has an open semialgebraic neighbourhood U with a Nash retraction ρ: U → M (BCR §8.9).
- (W) Whitney approximation of continuous maps into a C^∞ manifold by C^∞ maps, relative to a closed set where the map is already smooth.
- (Ar) **Artin approximation** (1969): formal power series solutions of polynomial systems over ℝ[x] are approximated to any order by algebraic power series solutions. (Gr) **Greenberg's strong approximation** (Publ. IHÉS 31, 1966): for a polynomial system over a Henselian DVR (here the ring ℝ⟨x−a⟩ of real algebraic power series) there are N₀, c such that for n ≥ N₀ any solution modulo (x−a)^{cn} agrees modulo (x−a)^n with a true solution.
- (Res) **Hironaka**: a reduced ℚ-variety Y has a projective birational morphism σ: Ỹ → Y with Ỹ smooth over ℚ, σ an isomorphism over the regular locus of Y.

## 3. Good partitions

**Definition 3.1.** A *good partition* for S consists of: points a₁ < ⋯ < a_r (r ≥ 0) with intervals I₀ = (−∞, a₁), I_i = (a_i, a_{i+1}), I_r = (a_r, ∞) (I₀ = ℝ if r = 0); a partition of S into strata S_α as in (St); and trivialisations h_j: I_j × F_j → S_{I_j} as in (H) compatible with the strata; such that over every I_j each S_α ∩ S_{I_j} is a Nash manifold of dimension ≥ 1 on which x has nowhere-vanishing differential.

**Lemma 3.2.** For V real algebraic, good partitions exist. A good partition with real algebraic parameters can be found by a terminating search, and the components of every V_{I_j} can then be computed.
*Proof.* Take strata by (St); add to A the x-values of 0-dimensional strata and the critical values of x on each stratum (finite, by semialgebraic Sard); apply (H) with the strata as compatible subsets and add its finite set. For the search, enumerate formula shapes for (A, strata, h_j) with parameters. Being a certificate is first-order: the Jacobian-rank and relative-openness conditions, the non-vanishing of dx on strata, and "h_j is a fibre-preserving homeomorphism compatible with strata" are all first-order statements. By (T), a certificate with real algebraic parameters exists and each candidate is checked. Components follow from (CC). ∎

The decision procedures below all start by computing a good partition and the components C of each V_{I_j}. A component C of V_{I_j} is h_j(I_j × F_c) for a component F_c of F_j. It is closed in V_{I_j}, and each fibre C_x is closed in ℝ^m.

---

## 4. Continuous sections

**Theorem A.** Let S be semialgebraic with a good partition (strata are not needed here). S has a continuous section over ℝ iff there are components C_j of S_{I_j} (j = 0,…,r) and points p_i ∈ S_{a_i} with p_i ∈ cl(C_{i−1}) ∩ cl(C_i) (i = 1,…,r). In that case S has a continuous semialgebraic section.

*Necessity holds for any finite A and any partition of each S_{I_j} into relatively clopen pieces in place of components.* Let f be a continuous section. Its graph over I_j is connected, so it lies in one piece C_j. The point p_i := (a_i, f(a_i)) ∈ S is the limit of (x, f(x)) as x → a_i from either side, so p_i ∈ cl(C_{i−1}) ∩ cl(C_i).

*Sufficiency.* Step 1 (end germs). Let p ∈ S_a ∩ cl(C), with C a component over (a, b). By (CS) there is a continuous semialgebraic γ: [0,1) → ℝ^{1+m} with γ(0) = p and γ((0,1)) ⊂ C. The function t ↦ x(γ(t)) is semialgebraic, > a for t > 0 and tends to a. By (M) it is strictly monotone on some (0, ε), and it must be increasing there: if it were decreasing, its values near 0 would stay above x(γ(ε/2)) > a, contradicting the limit. Inverting it gives a continuous semialgebraic section σ of C over (a, a+δ) with σ(x) → p as x → a. Left ends are symmetric.
Step 2 (joining inside a component). Write σ(x) = h(x, u(x)) with u = pr₂∘h⁻¹∘σ continuous in F_c. Likewise the germ at the right end is h(x, v(x)). F_c is a connected semialgebraic set, hence semialgebraically path-connected. Pick x′ < x″ in the interval and a semialgebraic path in F_c from u(x′) to v(x″), parametrised over [x′, x″]. Then x ↦ h(x, ·) of the concatenated path is a continuous semialgebraic section of C with the two prescribed end germs. For unbounded intervals one end is free: keep u constant beyond x′. If r = 0, any constant path in a nonempty F_c works.
Step 3. Concatenate over all intervals, with value p_i at a_i. ∎

**Decidability.** Compute a good partition and the components (Lemma 3.2). Each condition cl(C) ∩ cl(C′) ∩ π⁻¹(a_i) ≠ ∅ is a first-order sentence, decided by (T). Existence of a chain is a path problem in a finite graph. ∎

(Alternatively, as two semi-decisions with no goodness certificate: existence is witnessed by a semialgebraic section, checked by (T). Non-existence is witnessed by any finite A and clopen pieces admitting no chain, also checked by (T). Necessity holds for these, and the good partition supplies such a witness when no section exists.)

---

## 5. C^k sections, 1 ≤ k < ∞

### 5.1 One-sided jets

Fix a point a and a component C of V over (a, b). For a jet j = (j₀,…,j_k) ∈ (ℝ^m)^{k+1} let T_j(x) = Σ_{l ≤ k} j_l (x−a)^l / l!. Let J^k_+(C) be the set of k-jets at a of maps h: [a, a+ε) → ℝ^m, C^k up to a, with h(x) ∈ C_x for x ∈ (a, a+ε) (*right half-sections*). Define J^k_−(C) for a component on the left symmetrically.

**Lemma 5.1.** J^k_+(C) = { j : dist(T_j(x), C_x) = o((x−a)^k) as x → a⁺ }. In particular it is semialgebraic, defined by a first-order formula. Every j ∈ J^k_+(C) is the jet of a semialgebraic half-section that is Nash on (a, a+ε).
*Proof.* ⊂: by Taylor's formula with Peano remainder, h(x) − T_j(x) = o((x−a)^k), and h(x) ∈ C_x. ⊃: C_x is closed, so choose semialgebraically a nearest point y(x) ∈ C_x to T_j(x). After shrinking, y is Nash on (a, a+ε). The difference y − T_j is semialgebraic and o((x−a)^k), so its Puiseux series Σ c_l (x−a)^{l/q} has lowest exponent e > k (or vanishes). Writing it as an analytic function of s = (x−a)^{1/q}, each x-derivative of order l ≤ k is O(s^{qe − lq}) → 0. So y is C^k up to a with jet j. ∎

### 5.2 Flexibility over a good interval

From now on, fix a good partition of V. Let J = I_j, h = h_j.

**Lemma 5.2 (inside one stratum).** Let S be a stratum over J, with x|S a submersion. Let s: [α, β] → S (α < β in J) be a continuous section which is C^∞ near α and near β. Then there is a C^∞ section s′ of S over [α, β] equal to s near α and β.
*Proof.* Let ξ = ∇_S x / |∇_S x|², a smooth vector field on S with dx(ξ) = 1, with local flow Θ. By (W) take a smooth h̃: [α, β] → S uniformly close to s and equal to s near the ends. Put s′(x) := Θ_{x − x(h̃(x))}(h̃(x)). This is defined because the time is small and h̃([α,β]) is compact. It is smooth and satisfies x(s′(x)) = x, and s′ = s where h̃ = s. ∎

**Lemma 5.3 (Puiseux with one parameter).** Let K₀ ⊂ ℝ be an open interval and G: K₀ × (0, ε) → ℝ^m continuous, semialgebraic and bounded. There are an integer q ≥ 1 and a finite set B ⊂ K₀ such that for every compact interval K ⊂ K₀ ∖ B there are δ > 0 and a real-analytic Γ: K × (−δ, δ) → ℝ^m with Γ(x, τ) = G(x, τ^q) for 0 < τ < δ.
*Proof.* Work coordinatewise; g = G_l is semialgebraic, so its graph (2-dimensional) lies in a hypersurface Q(x, t, w) = 0 with Q squarefree and without factors free of w, Q = Σ_{ν ≤ d} q_ν(x,t) w^ν, q_d ≢ 0. Let Δ = q_d · disc_w(Q) ≢ 0 (char 0). Write Δ = t^e Δ₁ and q_d = t^{e′} q′_d with Δ₁(x, 0) ≢ 0 and q′_d(x,0) ≢ 0. Let B be the finite set of real zeros of Δ₁(x,0)·q′_d(x,0). For compact K ⊂ K₀ ∖ B choose a convex complex neighbourhood K_ℂ of K and δ₀ > 0 with Δ₁ q′_d ≠ 0 on K_ℂ × {|t| < δ₀}. Over K_ℂ × {0 < |t| < δ₀} the d roots of Q are distinct and finite, so they form an unramified d-sheeted cover. Its fundamental group is ℤ; with q = d! the pull-back under t = τ^q is trivial, and the roots become holomorphic functions w_ν(x, τ). By the Cauchy bound and the form of q_d, |w_ν| ≤ C|τ|^{−M}, so each w_ν is meromorphic in τ at 0 with Laurent coefficients holomorphic in x. On the connected set K × (0, δ₀^{1/q}) the continuous function g(x, τ^q) is a root, and the roots are distinct, so it equals one fixed w_ν. It is bounded as τ → 0⁺, so for each real x the negative Laurent coefficients vanish. Being holomorphic in x, they vanish on K_ℂ. Hence w_ν is holomorphic near τ = 0. It is real on real arguments, so it is real-analytic. Take the lcm of the q's over coordinates. ∎

**Lemma 5.4 (flexibility).** Let C be a component of V_J. Let σ₁ be a section of C over (α, α+η), σ₂ a section of C over (β−η, β) (α < β in J; α may be −∞ or β may be +∞, with the corresponding germ absent). Assume both are Nash and each lies in a single stratum. Then there is a C^∞ section of C over (α, β) equal to σ₁ near α and σ₂ near β.
*Proof.* By Theorem A, Step 2, there is a continuous semialgebraic section s of C over (α, β) equal to σ₁, σ₂ near the ends. Let b₁ < ⋯ < b_l be the finitely many points where s is not Nash or changes stratum (the sets {x : s(x) ∈ S_α} are semialgebraic). Beyond the last b_l (when β = ∞) s is Nash in one stratum, so nothing is needed at infinity. Between consecutive b's, Lemma 5.2 applies on compact subintervals. It remains to repair s near one point b, with s Nash in stratum S₋ on (b−η, b), Nash in S₊ on (b, b+η), s(b) ∈ stratum T.

Write s(x) = h(x, u(x)) with u continuous. Put G₋(x, t) := h(x, u(b − t)) and G₊(x, t) := h(x, u(b + t)) for x near b and t ∈ (0, η). Compatibility of h with the strata gives G₋(x, t) ∈ S₋ and G₊(x, t) ∈ S₊ for t > 0, and G_±(x, t) → σ_*(x) := h(x, u(b)) ∈ T as t → 0. Apply Lemma 5.3 to G₋ and G₊ and choose a compact interval K ⊂ (b−η, b+η) avoiding both exceptional sets, with analytic Γ_± on K × (−δ, δ). Then σ_* = Γ_±(·, 0) is a Nash section of T over K. Fix x₁ < x₂ interior to K and 0 < τ₀ < δ. Define the new section:
- left of x₁ − κ: join s to Γ₋(·, τ₀) inside S₋ by Lemma 5.2. Both are sections in S₋; they are joined by the continuous section x ↦ h(x, u(ψ(x))), where ψ < b moves from x to b − τ₀^q, and Γ₋(x, τ₀) = h(x, u(b − τ₀^q));
- on [x₁ − κ, x₁]: x ↦ Γ₋(x, μ(x)) with μ smooth, μ = τ₀ near x₁ − κ, μ = 0 near x₁, 0 ≤ μ ≤ τ₀;
- on [x₁, x₂]: σ_*;
- symmetrically on the right with Γ₊ and S₊.
Each piece is C^∞ (Γ_± is analytic up to τ = 0), the pieces agree near the junctions, and all values lie in V_x and in C. ∎

### 5.3 The theorem

**Theorem B.** Let 1 ≤ k < ∞. V has a C^k section iff there are components C_j of V_{I_j} with J^k_−(C_{i−1}) ∩ J^k_+(C_i) ≠ ∅ at a_i for every i (jets at a_i).

*Necessity (any finite A, any clopen pieces).* A C^k section f lies in one piece C_j over I_j. Its k-jet at a_i is the jet of its restrictions to both sides.
*Sufficiency.* Choose j_i in the intersection. Lemma 5.1 gives semialgebraic half-sections y_i^± with jet j_i, Nash on the open side, in C_{i−1} on the left and C_i on the right. Shrinking, each lies in one stratum. Put f = y_i^− left of a_i and y_i^+ right of a_i near a_i. This is C^k at a_i, because both one-sided derivatives up to order k exist, are continuous up to a_i and agree. Over each I_i join y_i^+ to y_{i+1}^− by Lemma 5.4 (only one germ on I₀, I_r; none if r = 0). ∎

**Decidability.** Compute the good partition and components; each J^k_−(C) ∩ J^k_+(C′) ≠ ∅ is first-order (Lemma 5.1); then do the finite graph search. ∎

**Corollary 5.6 (semialgebraic witnesses, k < ∞).** If V has a C^k section, it has a semialgebraic C^k section.
*Sketch.* Run the construction semialgebraically. In Lemma 5.4 take μ semialgebraic and C^k. Replace Lemma 5.2 by: blend s with an Efroymson approximation using a semialgebraic C^k cut-off near the ends, retract by a Nash retraction ρ onto the stratum, and correct along fibres by the Nash implicit-function correction of Lemma 7.3 instead of a flow. Status: PROVED-informal at sketch level.

---

## 6. C^∞ sections

**Lemma 6.1 (finite jets decide components).** Let a be a point and p ∈ V_a. There is N such that: if f, g are sections near a on the right with f(x), g(x) → p and |f(x) − g(x)| ≤ K(x−a)^c with c > N, and f(x) ∈ C_x for a component C over (a, b), then g(x) ∈ C_x for x near a. The same holds on the left.
*Proof.* For components C ≠ C′ over (a, b), δ_{C,C′}(x) := dist(C_x ∩ B̄(p,1), C′_x ∩ B̄(p,1)) is semialgebraic and positive: these are disjoint compact sets, and δ := 1 if one is empty. By (Ł), δ_{C,C′}(x) ≥ c′(x−a)^N for all pairs. For small x−a, g(x) ∈ V_x ∩ B(p,1) lies in some C″_x. If C″ ≠ C, then K(x−a)^c ≥ |f(x) − g(x)| ≥ δ_{C,C″}(x) ≥ c′(x−a)^N, which is impossible for small x−a. ∎

Call a pair (C₋, C₊) (components on the left and right of a) *Nash-linked at a* if there is a Nash germ g at a with P(x, g(x)) ≡ 0 and g(x) ∈ C₋ for x < a, g(x) ∈ C₊ for x > a near a.

**Theorem C.** V has a C^∞ section iff there is a chain C₀,…,C_r with (C_{i−1}, C_i) Nash-linked at a_i for all i. Moreover there is K₀ such that this holds iff V has a C^{K₀} section.

*Necessity.* Let f be a C^∞ section, C_j the components it lies in. At a = a_i the Taylor series f̂ satisfies P(x, f̂) = 0 formally. By (Ar) there is an algebraic power series g, which converges and is a Nash germ, with g ≡ f̂ mod (x−a)^c for c > N (Lemma 6.1). By Taylor's formula f − g = O(|x−a|^c) on both sides, so Lemma 6.1 shows g enters C_{i−1} and C_i.
*Sufficiency.* A Nash germ is C^∞ at a_i and Nash on each side, lying in one stratum on each side after shrinking. Join consecutive germs by Lemma 5.4.
*The K₀ statement.* Let N be as in Lemma 6.1 for all a_i, and let (N₀, c) be Greenberg's constants for the system over ℝ⟨x − a_i⟩ (all i). Take n = max(N₀, N+1) and K₀ = cn − 1. A C^{K₀} section gives (Theorem B) jets j ∈ J^{K₀}_−(C_{i−1}) ∩ J^{K₀}_+(C_i), realised by half-sections h_±. Then P(x, T_j(x)) = o(|x−a|^{K₀}), and as it is a polynomial it is divisible by (x−a)^{K₀+1} = (x−a)^{cn}. By (Gr) there is an algebraic solution ȳ ≡ T_j mod (x−a)^n. Then |h_± − ȳ| = O(|x−a|^n) with n > N, so ȳ links (C_{i−1}, C_i) by Lemma 6.1. ∎

**Decidability.** After computing the good partition and components, decide for each pair at each a_i whether it is Nash-linked, by running two searches in parallel.
- *Yes-search.* Enumerate certificates g = T(x) + (x−a)^d w(x), coordinatewise, where w is the unique solution near w₀ of R(x, w) = 0 with ∂R/∂w(a, w₀) ≠ 0. Such a w is analytic (implicit function theorem) and its graph is first-order definable. Check by (T) that P(x, g) = 0 near a and that g enters C₋, C₊. Every Nash germ has such a certificate: take R from the minimal polynomial of the coordinate after substituting y = T_d + (x−a)^d w with d beyond the contact order of the branch with the other branches, so that the branch becomes a simple root.
- *No-search.* Enumerate K and test J^K_−(C₋) ∩ J^K_+(C₊) = ∅ (first-order). By the K₀ argument this succeeds when the pair is not Nash-linked.
Then do the finite graph search. ∎

---

## 7. Real-analytic and Nash sections

**Theorem D.** V has a C^ω section iff V has a Nash section. Both are decidable.

Build a finite tree of reduced closed ℚ-subschemes of 𝔸^{1+m}. The root is V(P)_red. The children of a node Y: for each ℚ-irreducible component Y_i of Y, a *leaf* (Ỹ_i, σ_i) given by (Res), and a node Sing(Y_i)_red. The tree is finite since dimension drops. For a leaf put M_i := Ỹ_i(ℝ). This is a smooth real algebraic set, via the standard semialgebraic embedding of projective space, and the regular function φ_i := x∘σ_i is defined on it. Put M_i° := {p ∈ M_i : d(φ_i|M_i)(p) ≠ 0}, an open semialgebraic Nash submanifold.

**Proposition 7.1.** The following are equivalent: (i) V has a C^ω section; (ii) V has a Nash section; (iii) for some leaf, φ_i: M_i° → ℝ has a continuous section.

*(i) ⇒ (iii).* Let f be analytic. The polynomials vanishing on its graph form a prime ideal (analytic functions on ℝ form a domain), so the graph lies in some Y_i. If it lies in Sing(Y_i), descend into that node; this stops by dimension. So for some node, graph(f) ⊂ Y_i(ℝ) and graph(f) ⊄ Sing(Y_i). Then D := f⁻¹(Sing Y_i) is discrete (analytic identity theorem). On ℝ ∖ D the lift f̃ := σ_i⁻¹∘(id, f) is analytic. At each b ∈ D the germ of (id, f) is an ℝ{t}-point of Y_i whose generic point lies in the regular locus. Since σ_i is proper and an isomorphism there, the valuative criterion of properness for the DVR ℝ{t} gives a unique ℝ{t}-point of Ỹ_i lifting it. So f̃ extends analytically across b, real-valued. Hence f̃: ℝ → M_i is analytic with φ_i∘f̃ = id. Differentiating, dφ_i(f̃′(x)) = 1, so f̃ takes values in M_i°. In particular it is a continuous section.

*(iii) ⇒ (ii).* By Theorem A (applied to the semialgebraic set {(φ_i(p), p) : p ∈ M_i°}), there is a continuous semialgebraic section s of φ_i on M_i°. Lemma 7.3 turns it into a Nash section s′. Then σ_i∘s′ is a Nash map ℝ → V(P) with x-coordinate the identity, i.e. a Nash section of V.
*(ii) ⇒ (i)* is trivial. ∎

**Lemma 7.3 (continuous ⇒ Nash for Nash submersions over ℝ).** Let M ⊂ ℝ^N be a Nash submanifold and φ: M → ℝ a Nash submersion. If φ has a continuous semialgebraic section s, it has a Nash section.
*Proof.* Let ρ: U → M be a Nash retraction (NT) and v := ∇_M φ / |∇_M φ|², a Nash vector field with dφ(v) = 1. Extend φ and v to U by composing with ρ. Let g(x, q, λ) := φ(ρ(q + λ v(q))) − x. Then ∂g/∂λ(x, q, 0) = 1. The set of (q, λ) where q + λv(q) ∈ U and ∂g/∂λ > 1/2 is open semialgebraic and contains M × {0}. So there is a continuous semialgebraic τ > 0 on M with [−τ(q), τ(q)] inside it (take τ ≤ the distance from (q,0) to the complement). On D := {(x, q) : |φ(q) − x| < τ(q)/2}, the equation g = 0 has exactly one root λ(x, q) ∈ (−τ(q), τ(q)), because g is increasing in λ with slope > 1/2. This root is semialgebraic and, by the implicit function theorem, analytic, hence Nash. By (E) choose a Nash map h: ℝ → ℝ^N so close to s (semialgebraic positive tolerance, from continuity at h = s) that h(x) ∈ U and (x, ρ(h(x))) ∈ D for every x. Then s′(x) := ρ(q + λ(x, q) v(q)) with q = ρ(h(x)) is Nash and satisfies φ(s′(x)) = x. ∎

**Decidability.** (a) The tree is computable. Primary decomposition, radicals and singular loci over ℚ are computable. A resolution of each Y_i can be found by enumerating candidate projective morphisms and verifying smoothness and isomorphism over the regular locus by Gröbner-basis computations; (Res) guarantees termination. Alternatively, cite algorithmic resolution in characteristic zero (Villamayor; Bierstone–Milman). (b) For each leaf, decide (iii) with the algorithm of Theorem A. ∎

*Remark.* Strata do not appear here. The rigidity of analytic sections (an analytic section cannot switch from one sheet to another at a crossing, Ex 8.2) is entirely absorbed by the resolution: on the smooth model, analytic sections are exactly continuous sections of a submersion, up to Lemma 7.3.

---

## 8. Examples, sanity checks, kill tests

**8.1 C^k versus C^{k+1}** (k ≥ 0). y³ = x^{3k+1}. The real cube root is the unique real solution, y = x^k·x^{1/3}, which is C^k and not C^{k+1}. In the criterion: A = {0}, one component on each side; J^k_± contain the zero jet, while J^{k+1}_+ is empty.

**8.2 C^∞ versus C^ω.** Unknowns f, g, a, b: f·g = 0, f − 1 = (x+1)a, g − 1 = (x−1)b. C^∞: f a smooth function equal to 1 near −1 and 0 on [0, ∞), g a smooth function equal to 0 on (−∞, 0] and 1 near 1; then a = (f−1)/(x+1) and b = (g−1)/(x−1) are smooth (Hadamard). C^ω: fg ≡ 0 forces f ≡ 0 or g ≡ 0, contradicting f(−1) = g(1) = 1. In the criteria: over (−1, 1) the fibre is a cross {fg = 0} (after eliminating a, b). It is connected (Theorem C allows the switch through the origin by Lemma 5.4), but in Theorem D both resolution leaves lack sections (each branch's real locus misses one of x = ±1). The same example shows that semialgebraic C^∞ witnesses (= Nash) fail to exist in general.

**8.3 Proposition E** follows from 8.1 (all k ≥ 0) and 8.2, together with Theorem D (C^ω = N).

**8.4 Kill test (a tempting example that is wrong).** "f·g = 0, f + g = x separates C⁰ from C¹" is false: f = x, g = 0 is a polynomial solution. A correct separation of C⁰ from C¹ is y³ = x (8.1, k = 0), or f² = x², f = h² (forces f = |x|).

**8.5 Counts.** f² = x²: the criterion of Theorem A gives four chains through the origin (x, −x, |x|, −|x|). Theorem B with k ≥ 1 keeps two (the one-sided 1-jets are (0, ±1) and must match), as does Theorem D. These agree with direct inspection.

**8.6 No wild Diophantine sets.** In every ring the criterion depends only on semialgebraic data (components, closures, one-sided jets, Nash germs). For C, C^k (k < ∞), N and C^ω, some solution is semialgebraic (Theorem A, Cor 5.6, Theorem D), so no system solvable in these rings can force a non-semialgebraic zero set Z(f) on all its solutions. For C^∞ solvability is still decided by semialgebraic data, though the witness built in Lemma 5.4 is not semialgebraic. This rules out encoding ℤ or periodic structure with the constant x alone.

**8.7 Infinity.** Theorems A–D impose no condition at ±∞ beyond the choice of a component over I₀ and I_r. This is correct because every component over an unbounded interval carries a section, constant in the trivialisation. For Theorem D, analytic sections may oscillate at infinity (infinitely many visits to Sing), and the lift through a resolution handles this (Prop 7.1).

---

## 9. Complexity

**Prop F.** For each of the five rings, H10(R) is hard for the existential theory of the reals (∃ℝ). A system without x is solvable in R iff it has a real solution: use constant functions, and conversely evaluate a solution at 0. Upper bound: the algorithms above use unbounded searches (certificates for Hardt, Nash germs, Greenberg's K₀), so no complexity bound is claimed. An elementary-recursive bound via effective cylindrical decomposition seems plausible but is OPEN.

## 10. The circle and other curves (sketch)

For S¹ = {x₁² + x₂² = 1}, constants x₁, x₂: a solution is a section over S¹ of V ⊂ S¹ × ℝ^m. Apply (H) over S¹. It gives finitely many points (take at least one) and open arcs over which V is trivial. Theorems A–C hold verbatim with a *cyclic* chain C₁, …, C_r. Nontrivial monodromy of the family is recorded automatically by the closure and jet relations at the chosen points. Theorem D holds with φ_i: M_i° → S¹. The correction in Lemma 7.3 is done with an angle-valued difference near the diagonal, and Efroymson's theorem applies on the compact Nash manifold S¹. So H10 is decidable over S¹ for all five rings, and the same argument applies to any compact nonsingular real algebraic curve. Status: PROVED-informal at sketch level.

## 11. Relation to earlier work (only what was read)

- Fefferman–Kollár, *Continuous linear combinations of polynomials* (arXiv 1103.0964; first pages and contents read). They treat continuous solutions of a **linear** equation Σ φ_i f_i = φ with polynomial or analytic f_i on ℝⁿ, by the Glaeser–Michael method and algebraic geometry. The contents include computing a continuous solution of linear equations.
- Fefferman–Luli, *C^m semialgebraic sections over the plane* (arXiv 2101.06334; introduction read). They consider semialgebraic bundles whose fibres are affine translates of submodules of jet spaces, and show for the plane that a C^m section implies a semialgebraic C^m section. These are linear problems.
- Bierstone–Campesato, *C^m solutions of semialgebraic equations on curves* (arXiv 2610.07210; first four pages read). For **linear** systems A(x)·F(x) = B(x) on 1-dimensional semialgebraic X with a multiplicativity hypothesis, a C^m Whitney-field solution implies a semialgebraic one. They note the hypothesis is needed (f′ = 1/(1+x²)).
- Jiang–Luli, *Semialgebraic C^m solutions to a univariate system of linear inequalities with Nash forcing* (arXiv 2610.22772; first two pages read). For univariate **linear inequalities**, C^m solvability is characterised by finitely many linear differential inequalities, with semialgebraic solutions.

Contrast, stated accurately: the works above concern **linear** equations or inequalities, with semialgebraic or analytic coefficients, in any dimension or in one dimension. Here the equations are arbitrary polynomial systems, so the fibres are arbitrary real algebraic sets, and the coefficients lie in ℤ[x]. For such nonlinear systems, the companion folder `RealFunctionRingsHilbertTenth` shows undecidability from two variables on. This folder shows decidability in one variable. Corollary 5.6 is a nonlinear one-variable analogue of the "semialgebraic witness" phenomenon for finite k, and Ex 8.2 shows it fails for k = ∞ (nonlinear). We did not find a statement of Theorems A–D in the literature, but the search was light (two web queries plus the four papers above).

## 12. Weakest steps

1. **Lemma 5.4 / 5.3** (smooth flexibility across strata inside a good interval). This is the step that separates C^∞ from C^ω. It is written in full here but was checked once.
2. **Decidability bookkeeping.** Lemma 3.2 relies on the claim that every ingredient of a good partition is first-order checkable, and Theorem D on the claim that resolutions can be verified by Gröbner computations. Both are routine in principle but not written out to the last formula.
3. **Theorem C** uses Greenberg's theorem for the Henselian DVR ℝ⟨x−a⟩ with a polynomial system over ℝ[x]. This is cited and was not rechecked against the original hypotheses. Necessity alone needs only Artin approximation.
4. Corollary 5.6 and §10 are sketches.

## 13. Open questions

- Complexity of H10(R) for each ring: is it in the polynomial hierarchy over ℝ (∃∀ℝ-type classes), or elementary?
- A direct, resolution-free description of the analytic criterion (Theorem D) in terms of the good partition, e.g. via arcs at strata crossings.
- Rings on non-compact or singular curves, and the ring of C^∞ functions flat at prescribed points. Mixed signatures, e.g. some unknowns analytic and others smooth.
- Sources of dimension 1 with more structure: H10 for real-analytic functions on ℝ with the constants x and e^x. This is outside the present method because e^x is not algebraic.
