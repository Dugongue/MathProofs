# Proofs: the logical form of the corona problem in the ball and the polydisc

Notation. Ω is a bounded complete Reinhardt domain containing 0. The cases of interest are the ball B_n and the polydisc D^n; we also use products Ω × D. H^∞ = H^∞(Ω) with the sup norm. For N ≥ 1 and rational δ ∈ (0, 1), the *data space* is

  D_{N,δ}(Ω) = {f ∈ (H^∞)^N : ‖f_j‖ ≤ 1, Σ_j |f_j(z)| ≥ δ for all z ∈ Ω}.

A *solution* of f is g ∈ (H^∞)^N with Σ f_j g_j = 1, and m(f) ∈ [0, ∞] is the infimum of max_j ‖g_j‖ over solutions. Write

* Corona(Ω): m(f) < ∞ for every f in every D_{N,δ};
* BC(Ω; N, δ, C): m(f) ≤ C for all f ∈ D_{N,δ}; BC(Ω): for all N, δ there is C with BC(Ω; N, δ, C).

The infimum defining m(f) is attained when finite, by normal families.

**Theorem 0 (Gelfand, classical).** Corona(Ω) holds iff Ω is dense in the maximal ideal space M(H^∞(Ω)).

*Proof.* If Ω is not dense, some m ∈ M has a basic neighbourhood {φ : |φ(h_i) − m(h_i)| < ε, i ≤ N} disjoint from Ω. Then f_i = (h_i − m(h_i))/(2 max ‖h_i‖ + 1) are corona data (at each z ∈ Ω some |f_i(z)| is bounded below) lying in the proper ideal m, so they have no solution. Conversely, data without a solution generate a proper ideal, contained in some m ∈ M with m(f_j) = 0 for all j. If Ω were dense, m would be a limit of point evaluations z_α with f_j(z_α) → 0, contradicting Σ|f_j| ≥ δ. ∎

---

## 1. Coding and the Π¹₁ upper bound

Code f ∈ H^∞(Ω) by its Taylor coefficients (a_α) at 0. The Taylor series converges to f on Ω because Ω is a complete Reinhardt domain. Let H_C = {f : ‖f‖ ≤ C}. With the topology of locally uniform convergence, H_C is compact and metrisable (Montel), and in coefficients this is the product topology. Cauchy estimates give computable bounds |a_α| ≤ C c_α (for D^n, c_α = 1; for B_n, c_α = (|α|^{|α|}/α^α)^{1/2}). So H_C is a closed subset of the computably compact space K_C = ∏_α D̄(0, C c_α). It is effectively closed: ‖f‖ ≤ C iff |f(p)| ≤ C for all points p of Ω with coordinates in ℚ(i), and each f(p) is computable from the code with explicit tail bounds, because p lies in rΩ̄ for some r < 1.

Similarly D_{N,δ} is an effectively closed subset of K_1^N (Σ|f_j(p)| ≥ δ at all rational p, then everywhere by continuity). The relation Z = {(f, g) : Σ f_j(p) g_j(p) = 1 for all rational p} is effectively closed. Put E_C = {f ∈ D_{N,δ} : m(f) ≤ C}, the projection of Z ∩ (D_{N,δ} × H_C^N), a compact set.

**Theorem 1.** Corona(Ω) is equivalent to the Π¹₁ sentence

  ∀N ∀δ ∀f ∈ K_1^N [ f ∈ D_{N,δ} → ∃C ∈ ℕ (f ∈ E_C) ],

where "f ∈ D_{N,δ}" is Π⁰₁ in f and "f ∈ E_C" is Π⁰₁ in (f, C). Equivalently, Corona(Ω) says that the uniformly effectively-G_δ sets D_{N,δ} ∖ ⋃_C E_C of *bad data* are empty. For each computable datum f, solvability is Σ⁰₂.

*Proof.* "f ∈ E_C" says that the Π⁰₁(f) class {g ∈ H_C^N : (f, g) ∈ Z} in a computably compact space is nonempty. That is Π⁰₁(f), by König's lemma in its effective form: emptiness of a Π⁰₁ class in a computably compact space is witnessed at a finite stage. The other clauses are as stated. ∎

**Corollary 1.1 (absoluteness).** The truth value of Corona(Ω) is the same in all transitive models of ZF containing the same reals, and in particular it cannot be changed by forcing. (Π¹₁ sentences are absolute by Mostowski absoluteness; Shoenfield's theorem would even cover Π¹₂.)

## 2. Bounded corona is arithmetical

**Lemma 2.1.** H_C^N is computably overt: "a basic open box V meets H_C^N" is c.e., uniformly in C.

*Proof.* For f ∈ H_C, the functions (1 − ε) f(rz) with r < 1, ε > 0 are holomorphic on a neighbourhood of Ω̄. Their Taylor polynomials converge to them uniformly on Ω̄, because Ω is complete Reinhardt. So polynomials with rational coefficients and sup norm < C on Ω̄ are dense in H_C for the local uniform topology. The sup norm of such a polynomial on Ω̄ is computable, so "‖P‖ < C" is c.e. A box V meets H_C^N iff it contains such a tuple of polynomials, since V is open. ∎

**Theorem 2.** For each (N, δ, C), BC(Ω; N, δ, C) is a Π⁰₂ sentence, uniformly in the parameters. Hence BC(Ω) is a Π⁰₃ sentence.

*Proof.* Enumerate the rational points p_1, p_2, … of Ω. Let Z^{(m)} = {(f, g) : |Σ_j f_j(p_i) g_j(p_i) − 1| < 1/m for i ≤ m}, an open set that is c.e. uniformly in m (each f(p_i) is approximated within computable error on basic boxes, by the Cauchy tail bounds). Let Z̄^{(m)} be the same set with ≤.

Claim: ∀f ∈ D ∃g ∈ H_C^N (f, g) ∈ Z ⟺ ∀m ∀f ∈ D ∃g ∈ H_C^N (f, g) ∈ Z^{(m)}. (⇒) is clear. (⇐): fix f and choose g_m with (f, g_m) ∈ Z^{(m)}. By compactness a subsequence converges to some g. For each m₀ and all m ≥ m₀ we have (f, g_m) ∈ Z̄^{(m₀)}, a closed set, so (f, g) ∈ Z̄^{(m₀)} for every m₀. Hence (f, g) ∈ Z.

For fixed m, let O_m = {f : ∃g ∈ H_C^N, (f, g) ∈ Z^{(m)}}. O_m is the union of the basic boxes U such that U × V ⊆ Z^{(m)} for some basic V meeting H_C^N. Containment U × V ⊆ Z^{(m)} is c.e. (interval arithmetic), and "V meets H_C^N" is c.e. by Lemma 2.1. So O_m is c.e. open. The statement D ⊆ O_m holds iff K_1^N ⊆ O_m ∪ (K_1^N ∖ D), the union of two c.e. open sets. By computable compactness of K_1^N this is Σ⁰₁. So BC(Ω; N, δ, C) ⟺ ∀m (Σ⁰₁), which is Π⁰₂. Finally BC(Ω) ⟺ ∀N, δ ∃C (Π⁰₂), which is Π⁰₃. ∎

So the qualitative corona problem is Π¹₁ as written, and the corona problem with bounds is Π⁰₃, the same level as Schanuel's Conjecture.

## 3. Product amplification: qualitative corona one dimension up gives bounds

**Theorem 3.** For every bounded complete Reinhardt domain Ω ⊆ ℂ^n: Corona(Ω × D) ⇒ BC(Ω).

*Ingredients (classical, one variable; see J. Garnett, Bounded Analytic Functions).* Let (w_k) be an interpolating sequence in D, for example w_k = 1 − 2^{−k}, with Blaschke product B.
(I1) P. Beurling's theorem: there are φ_k ∈ H^∞(D) with φ_k(w_j) = δ_{jk} and Σ_k |φ_k(w)| ≤ M for all w ∈ D.
(I2) For every ρ ∈ (0, 1) there is η(ρ) > 0 such that |B(w)| ≥ η(ρ) whenever the pseudo-hyperbolic distance from w to every w_k is at least ρ.
(I3) Schwarz–Pick: if h ∈ H^∞(D) has ‖h‖ ≤ L, then |h(w) − h(w′)| ≤ 2L·ρ(w, w′).

*Proof.* First, Corona(Ω × D) ⇒ Corona(Ω): extend data on Ω constantly in w, solve on Ω × D, and restrict to w = 0. So m(f) < ∞ on every D_{N,δ}(Ω). Suppose BC(Ω) fails for some (N, δ). Then there are f^{(k)} ∈ D_{N,δ}(Ω) with m(f^{(k)}) ≥ k.

Define F_j(z, w) = Σ_k f_j^{(k)}(z) φ_k(w). By (I1) the series converges absolutely, with |F_j| ≤ M, and locally uniformly by Vitali's theorem. So F_j ∈ H^∞(Ω × D) and F_j(z, w_k) = f_j^{(k)}(z).

Corona condition for the N + 1 functions (F_1, …, F_N, B). Put ρ = min(1/2, δ/(4NM)). If w is at pseudo-hyperbolic distance ≥ ρ from all w_k, then |B(w)| ≥ η(ρ) by (I2). Otherwise ρ(w, w_k) < ρ for some k. By (I3) applied to w ↦ F_j(z, w), Σ_j |F_j(z, w)| ≥ Σ_j |f_j^{(k)}(z)| − 2NMρ ≥ δ/2. So Σ_j |F_j| + |B| ≥ min(δ/2, η(ρ)) on Ω × D. After dividing by max(M, 1), the tuple is corona data on Ω × D.

By Corona(Ω × D) there is a bounded solution (G_1, …, G_{N+1}): Σ_j F_j G_j + B G_{N+1} = 1, up to the fixed scaling. Restrict to w = w_k, where B vanishes: Σ_j f_j^{(k)}(z) G_j(z, w_k) = 1 (up to the fixed scaling). So m(f^{(k)}) ≤ max(M, 1)·max_j ‖G_j‖ for every k, contradicting m(f^{(k)}) ≥ k. ∎

**Corollary 3.1 (the polydisc ladder).** BC(D^{n+1}) ⇒ Corona(D^{n+1}) ⇒ BC(D^n) ⇒ Corona(D^n). Consequently

  (∀n Corona(D^n)) ⟺ (∀n BC(D^n)),

and the right side is a single Π⁰₃ sentence (Theorem 2 is uniform in n). So the full polydisc corona problem, over all dimensions, is arithmetical, although each single qualitative statement Corona(D^n) is a priori only Π¹₁.

**Corollary 3.2 (balls).** Corona(B_n × D) ⇒ BC(B_n). So the family of statements Corona(B_n × D^m), over all n, m, is equivalent to a Π⁰₃ sentence. Whether Corona(B_{n+1}) implies BC(B_n) is open. The slices {w = w_k} of the ball are balls of radius √(1 − |w_k|²), and the gluing estimate (I3) fails near the boundary sphere, where the slice through w_k does not reach.

## 4. Small proved cases and monotonicity

**Proposition 4.1 (monotonicity).** For m ≤ n: Corona(D^n) ⇒ Corona(D^m) and Corona(B_n) ⇒ Corona(B_m), with the same bounds.

*Proof.* Extend data on the smaller domain to be independent of the extra variables. This is legitimate for the ball, since (z′, z″) ∈ B_n implies z′ ∈ B_m. Then restrict a solution to the slice z″ = 0. ∎

**Proposition 4.2 (data through the disc).** If f_j = h_j ∘ Φ with Φ : Ω → D holomorphic and Φ(Ω) dense in D, and f ∈ D_{N,δ}, then m(f) ≤ C_Car(N, δ), Carleson's bound in the disc. Examples: data depending only on z_1, on ⟨z, ζ⟩ for the ball (|ζ| = 1), or on z_1 z_2 ⋯ z_n for the polydisc.

*Proof.* Σ|h_j| ≥ δ on the dense set Φ(Ω), hence on D by continuity. Carleson's corona theorem with bounds gives solutions k_j on D, and g_j = k_j ∘ Φ. ∎

**Proposition 4.3 (data continuous to the boundary).** If f ∈ D_{N,δ} has f_j ∈ A(Ω) (continuous on Ω̄), then f has a solution in A(Ω).

*Proof.* For the ball and polydisc, A(Ω) is the uniform closure of the polynomials on the convex, hence polynomially convex, set Ω̄. So its maximal ideal space is Ω̄. By continuity Σ|f_j| ≥ δ on Ω̄, so the f_j have no common zero in the maximal ideal space and generate A(Ω). ∎

(Proposition 4.3 gives no uniform bound. Proposition 4.2 does.)

## 5. Compiler verdict

The Σ¹₁ compiler needs a witness space that is not compact: a Baire-space quantifier coded into entire functions without growth control. The corona witness g lives in a norm ball of H^∞, which is compact for local uniform convergence (Montel). This is the compactness cap of package CoupledProductPrincipleForAnalyticCompleteness (Theorem C) and the effectively compact case of GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo (Theorem 1). Hence for fixed data, solvability is Σ⁰₂ (Theorem 1), and with a fixed bound it is Π⁰₁. The only feature beyond arithmetic is non-uniformity of the bounds over data. Theorem 3 removes it whenever corona is known one product dimension up. So the problem has no genuine Σ¹₁ or Π¹₁ core in the polydisc family, and there is nothing for the compiler to encode. The step "deploy geometry" reduces to the analysis itself: the Carleson measure and ∂̄ estimates that give bounds, or a construction of bad data.
