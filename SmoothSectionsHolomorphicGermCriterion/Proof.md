# Smooth and real-analytic solutions in one complex variable: the holomorphic-germ criterion

Informal written proof. Not independently audited.

## 0. Setting

C^∞(C) and C^ω(C) are the rings of smooth and of real-analytic complex-valued functions on C = R², with the constant z (the identity function). A *system* is P₁, …, P_s ∈ K[z, u₁, …, u_m], K = Q̄ ∩ C. Put V := {(z, u) : P(z, u) = 0} ⊂ C × C^m and f(z, u) = z. A solution in a ring R of functions is a section s(z) = (z, u(z)) of f with coordinates in R.

Fix, as in the package `ContinuousComplexFunctionsOneVariable` (cited below as [C0]): a finite set B ⊂ C over whose complement f is locally trivial (Thom–Mather, using a Whitney stratification 𝒮 of a compactification in which V and every V_b, b ∈ B, are unions of strata, and B containing all critical values of f on strata); a base point x₀ ∉ B; disjoint arcs α_b from x₀ to points q_b close to b; transports τ_b : π₀(V_{x₀}) → π₀(V_{q_b}). For b ∈ B let e_b be the unit vector with q_b = b + r_b e_b, and ρ_b = {b + r e_b : 0 < r ≤ r_b} the end segment of α_b. Over ρ_b, f is a trivial fibration, so π₀(V|_{ρ_b}) = π₀(V_{q_b}); write [x] for the class of a point x ∈ V|_{ρ_b}.

**Definition.** Ψ_b ⊆ π₀(V_{q_b}) is the set of classes [h(b + r e_b)] (r small) where h ranges over holomorphic section germs of f at b, i.e. convergent power series solutions u(z) ∈ C{z − b}^m.

**(HG)** There is c ∈ π₀(V_{x₀}) with τ_b(c) ∈ Ψ_b for every b ∈ B.

## 1. Separation of branches along a ray (Łojasiewicz)

**Lemma 1.1.** Fix b and R > 0. For 0 < r ≤ r_b and distinct classes κ ≠ κ′ ∈ π₀(V|_{ρ_b}) let d_{κκ′}(R, r) be the distance between κ ∩ V_{b+re_b} ∩ B̄_R and κ′ ∩ V_{b+re_b} ∩ B̄_R (B̄_R the closed ball of radius R in C^m; +∞ if one is empty). There are L ∈ N and functions c(R) > 0 with d_{κκ′}(R, r) ≥ c(R) r^L for all R, all κ ≠ κ′, all small r (depending on R).

*Proof.* Distinct path components of the trivial fibration V|_{ρ_b} are disjoint closed subsets of it, so in each fibre the two compact sets are disjoint and d(R, r) > 0. d is semialgebraic in (R, r). For fixed R, r ↦ d(R, r) is semialgebraic and positive on (0, r_b], so it has a Puiseux expansion a(R) r^{λ(R)} + … at 0 with λ(R) ∈ Q (or is +∞ near 0). The exponent λ(R) is a semialgebraic (definable) function of R with values in Q, hence takes finitely many values. Take L > max λ. ∎

**Corollary 1.2.** Let h, g be continuous maps (0, r₀] → C^m with (b + re_b, h(r)) ∈ V, bounded, and |h(r) − g(r)| = O(r^{N}) with N > L. Then for all small r, the point g(r) is strictly closer to the fibre of [h] than to the fibre of any other class, intersected with a ball containing both. If g is itself a section along the ray (g(r) ∈ V), then [g] = [h].

## 2. The local theorem

**Theorem 2.1.** Let s be a C^∞ section of f on a neighbourhood of b. Then there is a holomorphic section germ h at b with h(b) = s(b) and [h] = [s] in π₀(V|_{ρ_b}) (comparing small r). In particular [s] ∈ Ψ_b.

*Proof.* Write ζ = z − b, ω = z̄ − b̄. The Taylor map at b is a ring homomorphism T : C^∞_b → C[[x − Re b, y − Im b]] = C[[ζ, ω]] (the substitution x − Re b = (ζ + ω)/2, y − Im b = (ζ − ω)/2i is a C-algebra isomorphism of power series rings), and T(z) = b + ζ. Hence U := T(u) satisfies P(b + ζ, U(ζ, ω)) = 0 in C[[ζ, ω]].

P(b + ζ, Y) is a polynomial, so Artin's approximation theorem (M. Artin, Invent. Math. 5 (1968)) gives, for every N, a convergent Ũ ∈ C{ζ, ω}^m with P(b + ζ, Ũ) = 0 and Ũ ≡ U mod (ζ, ω)^N. Take N > L of Lemma 1.1 (with R larger than |s(b)| + 1).

(i) s̃(ζ) := Ũ(ζ, ζ̄) is a real-analytic section near b, and s − s̃ = O(|ζ|^N) because both have Taylor series congruent mod (ζ, ω)^N. Corollary 1.2 along ρ_b gives [s̃] = [s].

(ii) Ũ converges on a polydisc |ζ|, |ω| < ε. For t ∈ [0, 1], s_t(ζ) := Ũ(ζ, t ζ̄) is a section on |ζ| < ε, and P(b + ζ, s_t(ζ)) = 0 by substitution into the convergent identity. For fixed ζ = r e_b, t ↦ s_t(ζ) is a path in the fibre V_{b+re_b}. So [s_0] = [s_1] = [s̃] = [s].

(iii) h := s₀, h(ζ) = Ũ(ζ, 0), is holomorphic, and h(b) = Ũ(0, 0) = s(b). ∎

**Corollary 2.2 (local equivalences).** At any b ∈ C (atypical or not) the following are equivalent: a C^∞ section germ exists; a C^ω germ exists; a holomorphic germ exists; P(b + t, Y) = 0 has a solution in C[[t]]^m; it has one in Q̄⟨t⟩^m (algebraic power series) when b ∈ Q̄. Moreover the sets of classes in π₀(V|_{ρ_b}) reached by C^∞, C^ω and holomorphic germs coincide.

*Proof.* Theorem 2.1 and its proof (the real-analytic germ s̃ of step (i)); formal ⇒ convergent is Artin (1968); for Q̄: Q̄((t)) is an elementary substructure of C((t)) in the language of valued fields with a constant for t (Ax–Kochen–Ershov: both are henselian with residue characteristic 0, value group Z, and Q̄ ≼ C), so a C[[t]]-solution gives a Q̄[[t]]-solution, and Artin's 1969 theorem for henselisations gives an algebraic one. ∎

## 3. Necessity

**Theorem 3.1.** If the system is solvable in C^∞(C) (a fortiori in C^ω(C) or O(C)), then (HG) holds.

*Proof.* Let s be a smooth section, c the class of s(x₀). Along α_b, s is a path, so [s on ρ_b] = τ_b(c). Theorem 2.1 at b gives τ_b(c) ∈ Ψ_b. ∎

Compared with the continuous criterion of [C0] (Theorem 2 there), the local condition "some Milnor-monodromy-fixed component" is replaced by "some holomorphic germ". Ψ_b is contained in the continuous set Φ_b of [C0], usually strictly: for a^m b^n = z (m, n ≥ 2 coprime) Φ_0 ≠ ∅ but Ψ_0 = ∅, since a formal solution would need m·ord a + n·ord b = 1.

## 4. Ψ_b is computable

**Theorem 4.1.** Given the system and b ∈ B (an algebraic number), the set Ψ_b ⊆ π₀(V_{q_b}) is computable. Hence (HG) is decidable.

*Proof.* The classes κ ∈ π₀(V|_{ρ_b}) are semialgebraic sets defined over the real algebraic numbers and are computable (Collins). Fix κ. Run two searches in parallel.

*Yes-search.* Enumerate m-tuples y of algebraic power series over Q̄, presented by minimal polynomials over Q̄(t) plus a finite initial jet that singles out an unramified branch (checked by Newton–Puiseux). Test P(b + t, y) = 0 exactly (zero test for algebraic functions is decidable). For a solution, the germ z ↦ y(z − b) is a branch of an algebraic curve, its trace on ρ_b is semialgebraic, and its class is computable; stop with "κ ∈ Ψ_b" if it is κ. If κ ∈ Ψ_b, Corollary 2.2 and its proof (applied to a holomorphic germ h in κ: by Corollary 1.2 every germ with the same N-jet, N > L, is in κ; the set of N-jets of formal solutions with class κ is a nonempty semialgebraic set defined over Q̄ ∩ R (it is a semialgebraic subset of the constructible set of N-jets of formal solutions; by Greenberg's theorem that set is the image of a jet scheme, hence constructible over Q̄), so it contains a Q̄-point, which by AKE transfer and Artin 1969 is the N-jet of an algebraic solution) show the search terminates.

*No-search.* For M = 1, 2, …: decide (Tarski–Seidenberg) whether there exists a polynomial y(t) ∈ C[t]^m of degree < M with P(b + t, y(t)) ≡ 0 mod t^M and with κ ∈ near(y), where near(y) is the set of classes κ′ such that, for all sufficiently small r > 0, the distance from y(re_b) to κ′ ∩ V_{b+re_b} ∩ B̄_R is ≤ the distance to every other class (R := |y(0)| + 1). This is a first-order sentence over the reals. Stop with "κ ∉ Ψ_b" when the answer is no.

Termination when κ ∉ Ψ_b: by Greenberg's theorem (Publ. Math. IHÉS 31 (1966)) there is β(N) such that every solution mod t^{β(N)} agrees mod t^N with a true formal solution, hence (Artin) with a convergent one h, whose class is ≠ κ. With N > L, |y(r e_b) − h(r e_b)| = O(r^N), so by Corollary 1.2 near(y) = {[h]} ∌ κ for every such y. So M = β(N) answers no. Only the existence of β is used, not a bound for it. Conversely, if κ ∈ Ψ_b, the truncations of a holomorphic germ in κ show the no-search never stops, so the answer is never wrong. ∎

Finally, the transports τ_b and the components of V_{x₀} are computable as in [C0, §5]; so (HG) is decidable.

## 5. Sufficiency when the generic part is smooth

Call the system *generically smooth* if f restricted to V ∩ f^{-1}(C ∖ B) is a submersion of complex manifolds (in particular V has no singular points over C ∖ B). After enlarging B by the finitely many critical values (algebraic Sard; computable by elimination) this is decidable: it fails iff V has a singular point or a critical point of f over infinitely many z, i.e. iff Sing(V) ∪ Crit(f) has a component dominating C.

**Theorem 5.1.** For a generically smooth system, solvable in C^∞(C) ⇔ (HG). Hence H10 over C^∞(C) restricted to generically smooth systems is decidable, and the smooth solutions may be taken holomorphic near B.

*Proof.* ⇒ is Theorem 3.1. ⇐: Let c be as in (HG). For each b choose a holomorphic germ h_b with [h_b] = τ_b(c), defined on a closed disc D̄_b of radius r_b′ (shrink r_b to r_b′ and move q_b radially along h_b; the classes are unchanged). Over C ∖ B, f : V° := V ∩ f^{-1}(C ∖ B) → C ∖ B is a submersion and a locally trivial fibration; by the Thom–Mather isotopy lemma applied to the compactification, the trivialisations are smooth on the open stratum V°, so V° → C ∖ B is a smooth fibre bundle. Now follow [C0, §4, Sufficiency] with Y := C ∖ ∪_b D_b^½ (D_b^½ the open disc of half radius), L := annuli ∪ arcs: the section over L built there consists of h_b on the annuli and of paths over the arcs, which can be chosen smooth (V° is a manifold); the homotopy-lifting extension over Y produces a continuous section s_Y of the smooth bundle V°|_Y, equal to h_b on the annuli. A continuous section of a smooth fibre bundle that is smooth on a neighbourhood of a closed set A is homotopic rel a smaller neighbourhood of A to a smooth section (Whitney approximation in a tubular neighbourhood of the image, fibrewise). Applying this with A = the annuli and gluing with h_b on D̄_b^½ gives a C^∞ section on C. ∎

## 6. Real-analytic solutions

**Proposition 6.1.** If the system is solvable in C^ω(C), there is a horizontal irreducible component W ⊆ V (over C, hence defined over Q̄ and computable) such that the system defining W satisfies (HG). The latter condition is decidable.

*Proof.* C^ω(C) is an integral domain (identity theorem), so the kernel of Q̄[z, u] → C^ω(C), u ↦ s, is a prime containing I(V); the Zariski closure of the image of a real-analytic section s is irreducible and contained in a component W of V_C, which dominates C since f∘s = id. So s is a smooth section of W; apply Theorem 3.1 to W. Decidability: Theorem 4.1 for each of the finitely many components. ∎

Also, by Corollary 2.2, all local obstructions for C^ω are the holomorphic ones; the bump system of `RealAnalyticVersusSmoothOneComplexVariable` (components W₁, W₂, each with no germ at one of 0, 1) shows that the component condition in Proposition 6.1 is exactly what separates C^ω from C^∞ in that example.

## 7. What is missing for an unconditional general statement

**Lemma R (stratified smoothing; not proved here).** Over a closed region Y ⊂ C ∖ B, a continuous section of f that is smooth on a neighbourhood of a closed set A is homotopic rel a neighbourhood of A to a C^∞ section.

With Lemma R the proof of Theorem 5.1 goes through verbatim for every system, so H10 over C^∞(C) with constant z would be decidable, with criterion (HG). The difficulty is that a continuous section may have to pass through lower strata (for example between two components of the fibre meeting along a stratum), and C^∞ sections cannot be averaged inside a singular variety.

**Transition lemma (proved; the main tool towards Lemma R).** Let X, Y be strata over C ∖ B with X ⊂ closure(Y). There is a proper Zariski-closed subset Bad ⊂ X such that for each x₀ ∈ X ∖ Bad and each local piece of Y ∩ V_{f(x₀)} adjacent to x₀, there are a neighbourhood N of x₀ in X and a smooth map Ψ : N × [0, 1) → V with f(Ψ(x, τ)) = f(x), Ψ(x, 0) = x and Ψ(x, τ) ∈ Y in the given piece for τ > 0. Consequently, for a smooth section σ of X with values in N and a smooth χ ≥ 0, z ↦ Ψ(σ(z), χ(z)) is a smooth section lying in X where χ = 0 and in Y where χ > 0.

*Proof.* Let ν : Ỹ → Ȳ be the normalisation and X′ ⊆ ν^{-1}(X). Choose Bad as the image of: the singular locus of Ỹ, the ramification locus of X′ → X (finite and dominant on the relevant components, hence generically étale in characteristic 0), the points of X′ lying on other components of ν^{-1}(X) or of H := ν^{-1}(Ȳ ∖ Y), and the critical points of f∘ν on X′. Near a point y′ ∈ ν^{-1}(x₀) outside these sets, Ỹ is a manifold M, X′ is a submanifold mapped biholomorphically onto a neighbourhood of x₀ in X, H ∩ M = X′, and f∘ν is a submersion on M (its restriction to X′ is f). Choose local coordinates (z, ξ, t) on M with f∘ν = z and X′ = {t = 0}, and set Ψ(x, τ) := ν(x̂, τ e) where x̂ ∈ X′ is the lift of x and e is a fixed unit vector in the t-coordinates. Points of Y near x₀ in the fibre come from such branches y′ (ν is finite and surjective), and the fibre of M over z minus X′ is connected, so every local piece is realised by some branch. ∎

What Lemma R further needs is a general-position argument: put the given continuous section in a pattern where the base is cut by curves into regions, each mapped into one stratum, with crossings realised by the transition lemma along curves avoiding Bad (a real-codimension-2 condition, so generic along curves). This is not written out here.

## 8. Weakest steps

1. The smooth triviality of V° in Theorem 5.1 uses the isotopy lemma for the proper compactified map; standard.
2. Lemma 1.1 uses that the Puiseux exponent of a semialgebraic family is a definable function with finitely many values (o-minimality); standard but stated without a reference.
3. In Theorem 4.1 the set of N-jets of formal solutions is constructible over Q̄ (Greenberg); used only to place a Q̄-point in it.
4. Lemma R is open; everything stated for general systems is necessity or decidability of the criterion, not sufficiency.

## 9. References

- M. Artin, On the solutions of analytic equations, Invent. Math. 5 (1968) 277–291; Algebraic approximation of structures over complete local rings, Publ. Math. IHÉS 36 (1969).
- M. Greenberg, Rational points in Henselian discrete valuation rings, Publ. Math. IHÉS 31 (1966).
- J. Ax, S. Kochen (1965), Yu. Ershov (1965): model theory of henselian valued fields.
- G. Rond, Artin approximation, J. Singularities 17 (2018) (survey).
- S. Łojasiewicz; M. Coste, An introduction to o-minimal geometry (semialgebraic Puiseux and definable choice).
- Thom–Mather isotopy lemmas; G. Collins (cylindrical algebraic decomposition); A. Tarski, A. Seidenberg.
- Earlier packages of this repository: `ContinuousComplexFunctionsOneVariable` (continuous criterion, cited as [C0]), `SmoothEntireFunctionsOneComplexVariable`, `RealAnalyticVersusSmoothOneComplexVariable`.
