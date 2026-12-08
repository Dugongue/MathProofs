# Curve slices of Manin's bilinear systems: proofs

## 0. Inputs

- **`Plane`** (EffectiveMordell.lean): an explicit height bound, uniform in the number field, for all K-points of plane curves of geometric genus ≥ 2. The exact statement is in the package FieldUniformTwoUnknownEquationsAndRankDegrees, §0.
- **That package, Theorem 1.2** (using `Plane`): DIM1(K) ≤_T RANK(K). Here DIM1(K) is solvability over K of systems whose zero set has dimension ≤ 1.
- **`AllDegrees.Siegel`** (EffectiveMordellSharp.lean): an explicit height bound for S-integral points on affine plane curves with 2g + n > 2, uniform in K and S. The exact statement is in TwoUnknownEquationsAndMordellWeilRanks, §0. That package (Theorem 4) shows `Plane` implies it via Chevalley–Weil.
- **KNOWN.** Integral points on affine curves of genus 0 with at most two places at infinity:
  - finitely many polynomial families (one place), or
  - finitely many orbits α η^n of a quadratic unit (two places conjugate over a real quadratic field),
  - or a finite set otherwise.
  All of this is computable (Poulakis–Voskos over Z; Alvanos–Bilu–Poulakis).

## 1. The torus action and the slice lemma

Fix B: Z^m × Z^n → Z^p and a system Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) = c_q (q = 1..s), in unknowns u = (u_1..u_r) and v = (v_1..v_r). Let X ⊂ A^{r(m+n)} be its complex solution variety. It is defined over Q.

**Action.** Every term is bilinear, so t·(u, v) = (tu, t⁻¹v) preserves X for t ∈ G_m.

**Charts.** For a coordinate u_{ik} (the k-th entry of u_i), put Y_{ik} = X ∩ {u_{ik} = 1}. Then X ∩ {u_{ik} ≠ 0} ≅ G_m × Y_{ik}, via (u, v) ↦ (u_{ik}, (u/u_{ik}, u_{ik}v)).

**Quotient dimension.** qdim := max_{i,k} dim Y_{ik} (−∞ if all are empty). This is computable by Gröbner bases.

**The locus u = 0.** On {u = 0} every equation reads 0 = c_q. So if some c_q ≠ 0, every solution has u ≠ 0. If all c_q = 0, then (0, 0) is a solution and the system is trivially solvable.

**Lemma 1.1** (slice lemma). Assume some c_q ≠ 0.

(a) For a field k ⊇ Q: X(k) ≠ ∅ iff some Y_{ik}(k) ≠ ∅.

(b) Over Z: X(Z) ≠ ∅ iff there are (i, k) and y = (u′, v′) ∈ Y_{ik}(Q) such that v′ ∈ Z^{rn} and den(u′) divides every entry of v′. Here den(u′) is the least positive integer e with e u′ integral.

*Proof.*

(a) Given (u, v) ∈ X(k), some u_{ik} =: t ≠ 0, and then (u/t, tv) ∈ Y_{ik}(k). The converse is the inclusion Y_{ik} ⊂ X.

(b) Given (u, v) ∈ X(Z), take t = u_{ik} ≠ 0 and y = (u/t, tv). Then:
- v′ = tv ∈ tZ^{rn}, so v′ is integral and t divides every entry of v′;
- t u′ = u ∈ Z^{rm}, so den(u′) | t.

Hence den(u′) divides every entry of v′.

Conversely, given such y, put t = den(u′) ≥ 1. Then (t u′, v′/t) is integral and lies in X. ∎

## 2. Rational curve slice

**Theorem 2.1.** Using `Plane`: the set of systems (for any B) with qdim ≤ 1 that are solvable over Q is ≤_T RANK(Q), uniformly in B.

*Proof.* If all c_q = 0, answer yes. Otherwise, by 1.1(a), ask whether some Y_{ik}(Q) ≠ ∅. Each Y_{ik} is an affine variety over Q of dimension ≤ 1, so each question is an instance of DIM1(Q), which is ≤_T RANK(Q) by the cited Theorem 1.2. ∎

## 3. Universality of B = mult

**Proposition 3.1.** BL_Q(mult) ≡_m H10(Q) and BL_Z(mult) ≡_m H10(Z). The reduction from H10 sends a system with zero set V to a Q-BLIN(mult) system with qdim = dim V.

*Proof.*

*Direction ≤.* Trivial: a Q-BLIN(mult) system is a polynomial system.

*Direction ≥, first step.* Given a polynomial system over Z in unknowns X_1..X_k, introduce auxiliary unknowns for every monomial and partial sum. This gives an equivalent system V′ built from equations of three kinds:
- X_a X_b = X_c,
- X_a + X_b = X_c,
- X_a = e (e ∈ Z).

The projection V′ → V is an isomorphism, because the auxiliary unknowns are polynomials in the original ones. So dim V′ = dim V, and V′ has a point in R exactly when V does, for R = Q or Z.

*Direction ≥, compilation.* Take unknowns u_0..u_N and v_0..v_N with m = n = p = 1, and the equations:
- (E0) u_0 v_0 = 1;
- (I_a) u_a v_0 − u_0 v_a = 0 for every a;
- (M) u_a v_b − u_c v_0 = 0, for each equation X_a X_b = X_c;
- (L) u_a v_0 + u_b v_0 − u_c v_0 = 0, for each equation X_a + X_b = X_c;
- (C) u_a v_0 = e, for each equation X_a = e.

All coefficients and right-hand sides are integers, as Q-BLIN requires.

*Rational solutions.*
- By (E0), t := u_0 ≠ 0 and v_0 = 1/t.
- Put X_a := u_a v_0 = u_a/t. Then (I_a) gives v_a = u_a/t² = X_a/t.
- So u_a v_b = (tX_a)(X_b/t) = X_a X_b and u_c v_0 = X_c. Hence (M), (L) and (C) say exactly that (X_a) ∈ V′(Q).
- Conversely, any X ∈ V′(Q) and t ∈ Q^× give the solution u_a = tX_a, v_a = X_a/t.

So X ≅ G_m × V′.

*Quotient dimension.*
- The chart u_0 = 1 is Y_{0} ≅ V′.
- A chart u_a = 1 with a ≥ 1 is {(t, X) ∈ G_m × V′ : tX_a = 1} ≅ V′ ∩ {X_a ≠ 0}, which has dimension ≤ dim V′.

So qdim = dim V′ = dim V.

*Integral solutions.*
- (E0) forces u_0 = v_0 = t = ±1.
- Then u_a = tX_a and v_a = tX_a are integers iff X_a is.

So BL_Z(mult) ≡_m H10(Z) by the same map. ∎

**Corollary 3.2.**

(a) Unconditionally: RANK(Q) ≤_T (the qdim ≤ 1 slice of BL_Q(mult)).

(b) Using `Plane`: the two are Turing-equivalent.

(c) Let d*_Q(mult) be the least q such that the slice qdim ≤ q is undecidable over Q. Using `Plane`: d*_Q(mult) ≥ 2 iff RANK(Q) is computable.

*Proof.*

(a) By 3.1, the compilation maps DIM1(Q) into the slice. RANK(Q) ≤_T D_2(Q) ≤ DIM1(Q) holds unconditionally (TwoUnknownEquationsAndMordellWeilRanks, Result 2).

(b) Combine (a) with Theorem 2.1.

(c) The qdim ≤ 0 slice is decidable: Y_{ik} is finite, so check its rational points. The rest follows from (b). ∎

## 4. Integral curve slice

**Theorem 4.1.** Using `AllDegrees.Siegel` (or `Plane`), and KNOWN genus-0 results. Integral solvability of systems (any B) with qdim ≤ 1 is decidable relative to the following residual problem PELLDIV, uniformly in B.

**PELLDIV.** Given:
- a real quadratic unit η;
- residue data;
- integer-valued sequences D_l(n), F_{lj}(n), each a fixed Q-linear combination of η^{en} and η̄^{en} for finitely many e ∈ Z.

Decide whether some n ∈ Z satisfies D_l(n) ≠ 0 and D_l(n) | F_{lj}(n) for all l, j.

Systems none of whose slices has a component of geometric genus 0 with exactly two conjugate real-quadratic places at infinity are decided without the residual problem.

*Proof.* Assume some c_q ≠ 0. By 1.1(b), for each (i, k) decide:

(★) ∃ y ∈ Y_{ik}(Q) with v′(y) integral and den(u′(y)) dividing all entries of v′(y).

**Components to treat.**
- Zero-dimensional components: finite, so test (★) directly.
- One-dimensional components that are not geometrically irreducible: finitely many rational points, so test them.
- Let Γ be a geometrically irreducible one-dimensional component, with smooth projective model Γ̃ of genus g.

**Divisibility reformulation.** For integers A and D ≠ 0, with g₀ = gcd(A, D):

den(A/D) | w ⟺ (D/g₀) | w ⟺ D | A·w.

The last step holds because gcd(D/g₀, A/g₀) = 1.

**Case A: some coordinate v′_j is nonconstant on Γ.** Points with v′_j(y) ∈ Z are the integral points of Γ with respect to the function v′_j. Let n_j be the number of geometric poles of v′_j.

- **2g − 2 + n_j > 0.** Choose w ∈ Q(Γ) integral over Z[v′_j] that generates the function field over Q(v′_j). Then y ↦ (v′_j(y), w(y)) maps these points, off a finite computable set, to integral points of a plane model of type (g, n_j). `AllDegrees.Siegel` bounds their heights explicitly. So the set is finite and computable; test (★) on each point.

- **g = 0, n_j = 1.** The pole is Q-rational, so Γ̃ ≅ P¹_Q and v′_j = P(s) is a polynomial in a parameter s.
  1. P(s) ∈ Z forces s ∈ (1/c)Z for an explicit c, and then confines σ = cs to finitely many residue classes mod some N.
  2. Every other coordinate is a rational function of σ. If some other v′_{j′} has a finite pole, then v′_{j′}(σ) ∈ Z leaves finitely many σ, by the resultant bound in Lemma 4.2. So we may assume all v′ are polynomials in σ.
  3. Write each u′_l = A_l(σ)/D_l(σ) with A_l, D_l ∈ Z[σ].
  4. By the reformulation, (★) becomes: σ lies in the residue classes, v′(σ) ∈ Z^{rn} (periodic in σ), and D_l(σ) | A_l(σ) v′_j(σ) for all l, j.
  5. This is decidable by Lemma 4.2.

- **g = 0, n_j = 2.** By the KNOWN results, the points with v′_j integral form:
  - a finite computable set, when the two places are imaginary-quadratic (definite norm form) or rational. In the rational case, take a parameter s with the two places at s = 0 and s = ∞, so that v′_j = Σ_{k=−d₀}^{d₁} c_k s^k with c_{−d₀}, c_{d₁} ≠ 0. Integrality of v′_j(s) bounds v_p(s) from both sides at every prime p, and s is an S-unit for an explicit finite S. So there are finitely many s, and they can be listed; or
  - finitely many orbits n ↦ α η^n, when the two places are conjugate over a real quadratic field.

  On an orbit, after restricting n to residue classes:
  - every regular function on the affine curve takes values that are fixed Q-linear combinations of η^{en} and η̄^{en};
  - after a fixed scaling, these values are integer-valued.

  Write u′_l = A_l/D_l as a ratio of regular functions. Then (★) becomes: integrality of the v′ (periodic in n), and D_l(n) | A_l(n) v′_j(n). This is the residual problem PELLDIV.

**Case B: every v′_j is constant on Γ, say v′ ≡ c.**
- c = 0 is impossible on X: all equations would read 0 = c_q.
- If c ∉ Z^{rn}, Γ contributes nothing.
- Otherwise let G = gcd(c) ≥ 1. The condition requires den(u′) | G, so t u′ is integral for t = G.
  - If some u′_l is nonconstant on Γ, these are the integral points of the affine curve (G u′, v′)(Γ). Its points are finite and computable when 2g − 2 + n > 0 (`AllDegrees.Siegel` as above). They are decidable by the KNOWN genus-0 results otherwise: polynomial families with congruence conditions, Pell orbits with congruence conditions (periodic), or finite sets.
  - If all coordinates are constant, Γ is a point, which contradicts dim Γ = 1. ∎

**Lemma 4.2.** Let D_l, F_{lj} ∈ Z[σ] and let R be a finite union of residue classes. Then it is decidable whether some σ ∈ R satisfies D_l(σ) ≠ 0 and D_l(σ) | F_{lj}(σ) for all l, j.

*Proof.* Fix a pair (D, F) with D nonconstant. Let γ = gcd_{Q[σ]}(D, F), and write D = λγD₁, F = μγF₁ with D₁, F₁ ∈ Z[σ] primitive and λ, μ ∈ Q.

- **D₁ nonconstant.** There are α, β ∈ Z[σ] and 0 ≠ ρ ∈ Z with αD₁ + βF₁ = ρ. Take σ with γ(σ) ≠ 0 and D(σ) | F(σ). Then (μ/λ)F₁(σ)/D₁(σ) ∈ Z, so D₁(σ) divides e·F₁(σ) for a fixed integer e, hence D₁(σ) | eρ. This bounds |D₁(σ)|, which leaves finitely many σ.
- **D₁ constant.** Then F/D ∈ Q[σ], and "F(σ)/D(σ) ∈ Z" is periodic in σ, with period dividing a computable multiple of the denominators.
- **D constant.** Periodic as well.

The finitely many σ with γ(σ) = 0 are tested directly. A finite intersection of periodic sets and finite sets is computable, so the existence question is decidable. ∎

## 5. Thresholds for mult over Z

Let d*_Z(mult) be the least q with the slice qdim ≤ q of BL_Z(mult) undecidable.

**Lower bound.** d*_Z(mult) ≥ 1: on the slice qdim ≤ 0 every Y_{ik} is finite, so (★) can be checked directly. Moreover d*_Z(mult) ≥ 2 holds if PELLDIV is decidable on the instances that 4.1 produces.

**Upper bound.** Z.-W. Sun gives a polynomial P(a, x_1..x_11) whose solvability in the x's, as a ranges over Z, is undecidable. Each fibre is a hypersurface in A^11 of dimension ≤ 10, and the compilation of 3.1 (with a entering through the right-hand sides of (C)) is uniform in a and preserves dimension. Hence d*_Z(mult) ≤ 10.

**Three unknowns.** The slice qdim ≤ 2 contains the compiled three-unknown equations over Z, for example x³ + y³ + z³ = k. So d*_Z(mult) ≥ 3 would decide sums of three cubes, which is a log Calabi–Yau surface problem outside every announced statement (see ThreeUnknownEquationsDecidableOutsideDegreeThree).

## 6. Self-check

- *Quantifier order.* All reductions take (B, system) as input. `Plane` and `Siegel` bounds are explicit, so every step is uniform in B.
- *Signs over Z.* In 1.1(b), t = u_{ik} may be negative. Choosing t = den(u′) > 0 in the converse is allowed, because any t with den(u′) | t | v′ works.
- *qdim vs dim.* dim X = qdim + 1 whenever X has a point with u ≠ 0. Statements over C about "curves" in X would be vacuous (X is a union of orbits), which is why qdim is the right invariant.
- *Field vs ring.* Section 2 is over Q (rational points, `Plane`, RANK). Section 4 is over Z (`Siegel`; no RANK needed).
- *Not checked.* Whether PELLDIV is ever reached by a Q-BLIN system. Whether the frame normalisation of 7.2 works over Q (Open question 1).
