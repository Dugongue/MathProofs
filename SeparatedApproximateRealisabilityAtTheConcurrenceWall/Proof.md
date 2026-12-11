# Separated approximate realisability at the concurrence wall — proofs

Status: informal, not independently audited. Everything is over ℝ. Line-schemes and faithful realisations are as in BoundedDegreeConcurrenceUniversality §0.

## 0. Definitions

Represent points and lines of P²(ℝ) by unit vectors in ℝ³, up to sign.
- For points x, y: d(x, y) = ‖x × y‖ (the sine of the angle). The same formula is used for two lines.
- For a point x and a line ℓ: |⟨x, ℓ⟩| is the sine of the angular distance from x to ℓ.

All three quantities are invariant under the orthogonal group.

**Definition.** Let ε ≥ 0 and δ > 0. An **(ε, δ)-realisation** of S = (𝒫, ℒ, I) assigns unit vectors x_p and y_ℓ such that:
- |⟨x_p, y_ℓ⟩| ≤ ε for (p, ℓ) ∈ I;
- |⟨x_p, y_ℓ⟩| ≥ δ for (p, ℓ) ∉ I;
- d(x_p, x_q) ≥ δ for p ≠ q, and d(y_ℓ, y_m) ≥ δ for ℓ ≠ m.

A (0, δ)-realisation is a faithful realisation with all separations ≥ δ. Every faithful realisation is a (0, δ)-realisation for some δ > 0. The notion is self-dual.

## 1. Separation is necessary

**Proposition 1.1 (collapse).** Drop the separation requirements and keep only "≠" (non-incidences nonzero, points and lines distinct). Then every line-scheme has such an ε-realisation for every ε > 0.

*Proof.* Pick generic a_p, b_p, α_ℓ, β_ℓ, γ_ℓ ∈ ℝ. For t > 0 put x_p ∝ (t a_p, t b_p, 1) and y_ℓ ∝ (α_ℓ, β_ℓ, t γ_ℓ), normalised. Then
  ⟨x_p, y_ℓ⟩ = t(α_ℓ a_p + β_ℓ b_p + γ_ℓ)/(norms) = O(t),
uniformly in p and ℓ. For generic data no value vanishes and all points and lines are distinct. Take t small. ∎

So "approximate realisability" means nothing without a separation scale. Here that scale is δ.

## 2. Compactness and qualitative stability

Let Σ_δ(S) be the set of configurations of unit vectors satisfying the separation and non-incidence inequalities (≥ δ). It is compact. Let
  e(x, y) = max_{(p,ℓ) ∈ I} |⟨x_p, y_ℓ⟩|,
which is continuous.

**Theorem 2.1.** S has a (0, δ)-realisation iff it has an (ε, δ)-realisation for every ε > 0.

*Proof.* (⇐) The function e attains its infimum on the compact set Σ_δ(S), and that infimum is 0. ∎

**Theorem 2.2 (qualitative stability).** For every η > 0 there is ε₁ = ε₁(S, δ, η) > 0 such that every (ε₁, δ)-realisation lies within distance η (coordinatewise, up to signs) of a (0, δ)-realisation.

*Proof.* Otherwise there are (1/n, δ)-realisations at distance ≥ η from the compact set Z = Σ_δ ∩ {e = 0}. A limit point lies in Σ_δ, satisfies e = 0, so it lies in Z, but it is also at distance ≥ η from Z. ∎

## 3. Effective gap: doubly exponential ε suffices

**Theorem 3.1.** Let S have P points, L lines and |I| incidences. Let δ = 1/D with D ∈ ℕ, put N = 3(P + L), and let m be the number of constraints listed below. Suppose S has no (0, δ)-realisation. Then S has no (ε, δ)-realisation for any
  ε < ε₀ := |I|^{−1/2} · (2^{4 − N/2} · H̃ · 4^N)^{−N 2^N 4^N / 2},  where H̃ = max{2D², 2N + 2m}.
In particular ε₀ = 2^{−2^{O(N)}·O(log D + log m)}.

Status: proved modulo Jeronimo–Perrucci–Tsigaridas, arXiv 1112.0544, Theorem 1 (opened).

*Proof.* Σ_δ is the basic closed set in ℝ^N given by the following constraints, all with integer coefficients of absolute value ≤ 2D² and degree ≤ 4:
- ‖v‖² − 1 = 0 for each vector;
- D²‖x_p × x_q‖² − 1 ≥ 0 and D²‖y_ℓ × y_m‖² − 1 ≥ 0;
- D²⟨x_p, y_ℓ⟩² − 1 ≥ 0 for each non-incidence.

Let g = Σ_{(p,ℓ) ∈ I} ⟨x_p, y_ℓ⟩². It has degree 2 and coefficients in {1, 2}. Σ_δ is compact, so it has finitely many connected components, all compact. By hypothesis g has no zero on Σ_δ, so its minimum on each component is positive. Theorem 1 of arXiv 1112.0544 (with n = N, d = 4) bounds each such minimum below by (2^{4−N/2} H̃ 4^N)^{−N 2^N 4^N}. An (ε, δ)-realisation has g ≤ |I| ε². ∎

## 4. Below the wall: Lipschitz stability

**Lemma 4.1 (approximate meet).** Let ℓ, m be unit lines with d(ℓ, m) ≥ δ, and let x be a unit point with |⟨x, ℓ⟩|, |⟨x, m⟩| ≤ ε, where ε ≤ δ/6. Then x is within 6ε/δ of ±(ℓ × m)/‖ℓ × m‖. The dual statement (approximate join of two points) holds as well.

*Proof.* Use the orthonormal basis
- e₁ = ℓ;
- e₂ = (m − ⟨m, ℓ⟩ℓ)/‖ℓ × m‖;
- e₃ = ℓ × m/‖ℓ × m‖.

Then |⟨x, e₁⟩| ≤ ε and |⟨x, e₂⟩| ≤ (ε + ε)/δ. So the component r of x orthogonal to e₃ has ‖r‖ ≤ 3ε/δ, and ‖x ∓ e₃‖ ≤ ‖r‖ + (1 − √(1 − ‖r‖²)) ≤ 2‖r‖. ∎

**Proposition 4.2 (point-degree ≤ 2: linear stability).** Let every point of S lie on ≤ 2 lines, and let ε ≤ δ²/24. Then every (ε, δ)-realisation is within 6ε/δ of a (0, δ − 12ε/δ)-realisation.

*Proof.* Keep the lines. Move each point to the exact position its incidences determine:
- a point on two lines goes to their meet; it moves ≤ 6ε/δ by Lemma 4.1;
- a point on one line goes to its orthogonal projection onto that line, renormalised; it moves ≤ 2ε;
- a free point stays.

All incidences are now exact. For unit vectors ‖a × b − a′ × b′‖ ≤ ‖a − a′‖ + ‖b − b′‖. So:
- point separations drop by ≤ 12ε/δ;
- non-incidences drop by ≤ 6ε/δ;
- line separations are unchanged. ∎

**Proposition 4.3 (peelable configurations).** Suppose S has empty 3-core (the peelable stratum of TriplePointSlicewiseRealisability). Let its peeling order have depth s: every element, in reverse order, has ≤ 2 incidences with earlier elements, and s is the length of the longest dependency chain. Then every (ε, δ)-realisation with ε ≤ (δ/24)^{s+1} is within (24/δ)^s ε of a (0, δ/2)-realisation.

*Proof.* Re-place the elements in construction order. Each element is the exact join or meet of ≤ 2 already re-placed elements, or a projection, or stays put. Write e_i for the displacement at depth i. Lemma 4.1, applied with separations ≥ δ/2, gives e_{i+1} ≤ (12/δ)(e_i + ε) + e_i. So e_s ≤ (24/δ)^s ε. Separations and non-incidences drop by at most 2e_s ≤ δ/2. ∎

So below the wall an approximate realisation is always close to an exact one: linearly in ε at point-degree ≤ 2, and with a constant exponential in the depth for peelable schemes. Above the wall, §§3 and 6 show the only general bound is doubly exponential.

## 5. Above the wall: the gap problem is NP-complete

**GapReal_{Δ=3}.** The input is a line-scheme S with every point on exactly 3 lines and lines of ≤ 8 points, together with rationals ε, δ in binary.
- YES: S has a (0, δ)-realisation.
- NO: S has no (ε, δ/2)-realisation.

**Theorem 5.1.** GapReal_{Δ=3} is in NP.

*Proof.* The witness is a configuration with rational coordinates of b = O(log(1/ε) + log(1/δ) + log |S|) bits each. The verifier checks the (ε, 3δ/4) inequalities after normalisation. These are rational inequalities between squared quantities, so no square roots are needed.

On a YES instance, round an exact (0, δ)-realisation to precision 2^{−b}. All incidence values become ≤ ε, and all separations stay ≥ 3δ/4. On a NO instance, any accepted witness would be an (ε, δ/2)-realisation, which does not exist. ∎

**Theorem 5.2.** GapReal_{Δ=3} is NP-hard, already with ε, δ ≥ 1/poly(|S|).

Status: robust soundness is proved below, with explicit Lipschitz estimates and unoptimised absolute constants. Completeness is proved modulo the completeness half of DesarguesForcingAndTheConcurrenceWallAtThree, Thm A. That half is inherited from BoundedDegreeConcurrenceUniversality, Thm 1, which is unaudited.

**Reduction.** Let φ be a 3-CNF formula with n variables and clauses C. Let F_φ consist of:
- x_i² − x_i for each variable;
- ∏_{t=1}^{3} (1 − λ_t) for each clause, where λ_t = x_i for a positive literal and 1 − x_i for a negative one.

Written with subterms flattened, F_φ has coefficients in {0, ±1} and bounded-size equations. Then F_φ has a zero over ℝ iff φ is satisfiable, and every real zero is a satisfying 0/1 assignment. Output the dual of T_{F_φ} (source §2), with δ = 1/p(n) and ε = δ^c/(Cn) for absolute constants C, c and a polynomial p fixed in the completeness part.

**Completeness (φ satisfiable ⇒ (0, δ)-realisation).** Take a 0/1 solution ξ. The realisation of T_F is constructed in the source's Lemma 2.2 and the input's Thm 1 from finitely many parameters:
- the value parameters (a, τ);
- the node transformations γ_w;
- the relay parameters (X, Z₁, r);
- the Desargues parameters (O, P, Q, P′).

Each object's homogeneous coordinates are polynomials of degree ≤ D₀ (an absolute constant) in the parameters of a bounded number of gadgets. Each block of the value program has bounded size, and each relay or gadget depends on a bounded number of nodes. So each faithfulness condition, and each denominator, is a polynomial of degree ≤ 2D₀ in the parameters. The cited genericity lemmas say that none of them is identically zero. There are M = poly(n) of them.

By Schwartz–Zippel, some integer parameter vector with entries in {1, …, 4D₀M} makes all of them nonzero. Every coordinate is then an integer of absolute value ≤ poly(n), because it is a bounded-degree polynomial in boundedly many poly(n)-size integers. For integer vectors u, v with nonzero cross product or inner product, ‖u × v‖/(‖u‖‖v‖) ≥ 1/(‖u‖‖v‖) and |⟨u, v⟩|/(‖u‖‖v‖) ≥ 1/(‖u‖‖v‖). So the realisation is a (0, 1/p(n))-realisation for a polynomial p. Dualising preserves this.

**Robust soundness (an (ε, δ′)-realisation with δ′ = δ/2 ⇒ φ satisfiable).** Work with the line version T_F, which is equivalent by duality. Write δ for the separation δ′. C, c denote absolute constants that may change from line to line. Every gadget has bounded size, so every local estimate below costs a factor C δ^{−c}.

(a) *Approximate Desargues.* Take an (ε, δ)-realised gadget D(X, Y, Z) with ε ≤ δ^c/C. Replace each declared line OPP′, OQQ′, ORR′ by the exact join of o with p, q, r; by Lemma 4.1 this moves it ≤ 6ε/δ. Project p′, q′, r′ onto these joins. Recompute X̃, Ỹ, Z̃ as exact meets of exact joins. The corresponding lines stay ≥ δ/2 apart, so Lemma 4.1 applies at each step.

Lemma 1.1 of the source is an exact vector identity, so it applies to this exact configuration: X̃, Ỹ, Z̃ are collinear. Each realised point is within C ε δ^{−c} of its exact counterpart. Hence |det(x, y, z)| ≤ C ε δ^{−c}. Since d(x, y) ≥ δ, z is within C ε δ^{−c} of the join of x and y.

(b) *Virtual lines.* A chain on ≤ 5 points (wires and multiplication lines) applies (a) to consecutive triples that share two δ-separated points. So all the points are within C ε δ^{−c} of one exact line λ.

(c) *Frame values.* Project the points of a port onto λ. With unit representatives on λ, frame values are ratios of products of 2 × 2 brackets, each of absolute value in [δ/2, 1]. So every port value v satisfies |v|, |v|^{−1}, |v − 1| ≥ δ²/4. The value is C δ^{−c}-Lipschitz in the points. Anharmonic re-readings of one port are exact identities.

(d) *Relays.* The four rays through Z₁ are pairwise ≥ δ apart. If Z₁ were within ζ of h, each ray would be within ζ/δ + C ε δ^{−c} of h, which forces ζ ≥ δ²/C. In the same way Z₁ is ≥ δ²/C from r, and h, r are ≥ δ²/C apart. So the perspectivity h → r from Z₁ is C δ^{−c}-Lipschitz, and fv(G) = fv(H) + O(C ε δ^{−c}). Along a copy path the errors add up, so all copies of one program variable agree within C n ε δ^{−c}.

(e) *Multiplication lines.* After projecting onto λ, the identity γ = β·α of input Fact 0.3 holds exactly. So the realised values satisfy it within C ε δ^{−c}.

So the port values form an approximate solution of the value program Φ_{F_φ}: every relation holds within η₁ = C n ε δ^{−c}, and every value v satisfies |v|^{±1}, |v − 1|^{±1} ≤ 4δ^{−2}. Each equation's block has bounded length ℓ₀. Running the induction of input Lemma 2.1 with errors gives
  |f_j(x)| ≤ (C δ^{−c})^{ℓ₀} η₁ =: θ,  where x_i = a_i − b_i.
The induction divides only by values of absolute value ≥ δ²/4, and |x_i| ≤ 8δ^{−2} =: B.

Choose ε so that θ ≤ 1/(100(1 + B)²). This holds with ε = δ^c/(Cn) for suitable absolute C, c. Then:
- |x_i² − x_i| ≤ θ < 1/8, so one of |x_i|, |x_i − 1| is < 1/2 and the other ≥ 1/2. Hence x_i is within 2θ of a bit x̄_i.
- For each clause polynomial f, |f(x) − f(x̄)| ≤ 6θ(1 + B)² and |f(x)| ≤ θ. So |f(x̄)| < 1, and since f(x̄) ∈ {0, 1}, f(x̄) = 0.

So x̄ satisfies φ. ∎

**Corollary 5.3.** At point-degree 3:
- exact faithful realisability over ℝ is ∃ℝ-complete (source, Cor. 2);
- the δ-separated, ε-approximate gap version is NP-complete.

So approximation lowers the complexity from ∃ℝ to NP, which is a strict drop exactly when NP ≠ ∃ℝ. At point-degree ≤ 2 the exact problem is linear-time, and approximation is controlled linearly (Prop. 4.2).

## 6. Necessity of doubly exponential ε (conjecture with evidence)

**Conjecture 6.1.** There are point-degree-3 schemes S_n of size poly(n) and separations δ_n = 2^{−poly(n)} such that S_n has no (0, δ_n/2)-realisation but has an (ε_n, δ_n)-realisation with ε_n = 2^{−2^{Ω(n)}}. Thus the bound of Theorem 3.1 is sharp up to the constant in the exponent.

*Evidence.* The system
  (x_1 − 3)s = 1,  x_{i+1} − 3 = (x_i − 3)²,  x_n = 3
has no solution over any field. Yet x_1 = 3.5, s = 2, x_i = 3 + 2^{−2^{i−1}} satisfies every equation exactly except the last, which has residual 2^{−2^{n−1}}. All values lie in [2, 4], away from 0, 1, ∞, which is the regime where (c) of §5 keeps frame values separated. To transfer this through T_F, one would build the realisation exactly from this near-solution, with the single inexact relay at the last equation. That would give incidence defect C·2^{−2^{n−1}}·δ^{−c}. What is missing is a lower bound 2^{−poly(n)} for the separation of that realisation: the genericity conditions must be bounded away from 0 *uniformly* in a near-solution with doubly exponentially fine structure. This is not proved here. A related unavoidability example for semialgebraic minima is in arXiv 1112.0544, §3 (opened).

## 7. What is not claimed

- Theorem 3.1 is only as explicit as the cited bound. Its constants are not optimised.
- The constants C, c in §5 are not computed. The estimates are local and of bounded size, but each is written at the level of "Lipschitz with a constant polynomial in 1/δ".
- Completeness in Theorem 5.2 rests on the unaudited completeness of the degree-4 construction.
- The complexity of GapReal at point-degree ≤ 2 (where the separation constraint introduces packing effects) is not settled.
