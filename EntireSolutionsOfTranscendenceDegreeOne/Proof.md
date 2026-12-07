# Entire solutions of transcendence degree one: proofs

## 0. Setting and notation

O = O(C) is the ring of entire functions of one variable z, M its fraction field (meromorphic functions on C), K = C(z) ⊂ M.
A system is a finite set S of polynomials in Q̄[z][x_1, …, x_n]; a solution in a ring R ⊇ C[z] is a point x ∈ R^n with S(x) = 0.
V ⊂ A^n × A^1_z is the affine variety cut out by S, and π: V → A^1 the projection to z. An entire solution s is the same as a holomorphic section C → V^an of π, z ↦ (s(z), z).

For an entire solution s put

    trdeg(s) := transcendence degree of K(s_1, …, s_n) over K,

and let Z(s) be the Zariski closure in V of the graph Γ_s = {(s(z), z)}.

**Lemma 0.1.** (a) Z(s) is irreducible, dominates A^1, and dim Z(s) = trdeg(s) + 1.
(b) K is algebraically closed in M. Hence the generic fibre Z(s)_η over K is geometrically integral.
(c) If trdeg(s) = 0 then every s_i is a polynomial.

*Proof.* (a) Γ_s is the image of the connected manifold C, so its Zariski closure is irreducible; it dominates A^1 because z is non-constant on it. The pull-back s^* identifies the function field C(Z(s)) with the subfield K(s_1, …, s_n) of M (a rational function vanishes on Z(s) iff it vanishes on Γ_s), so dim Z(s) = trdeg_C C(Z(s)) = 1 + trdeg(s).
(b) Let f ∈ M be algebraic over K. At z = ∞ f has a Puiseux expansion in a root of 1/z; f is single-valued near ∞, so the expansion is a Laurent series in 1/z with finitely many positive powers of z, i.e. f is meromorphic on P^1, hence rational. Since C(Z(s)) ≅ K(s) ⊂ M, K is algebraically closed in C(Z(s)); in characteristic 0 this means Z(s)_η is geometrically integral.
(c) Each s_i ∈ M is algebraic over K, hence rational by (b), and entire, hence a polynomial. ∎

So entire solutions of transcendence degree 0 are polynomials (this also contains the "finite generic fibre" collapse). From now on **trdeg(s) = 1**: Z := Z(s) is an irreducible surface, Z_η a geometrically integral affine curve over K.

**Normalised generic fibre.** Let ν: Z' → Z be the normalisation (finite, birational, Z' affine). Z'_η is the normalisation of Z_η, a smooth geometrically integral affine curve over K. Let Ȳ_η be its smooth projective completion, g its genus, and r ≥ 1 the number of geometric points of Ȳ_η ∖ Z'_η (r ≥ 1 because Z'_η is affine). Call (g, r) the *type* of s. Exactly one of the following holds:

* **hyperbolic:** 2g − 2 + r > 0;
* **line type:** (g, r) = (0, 1);
* **torus type:** (g, r) = (0, 2); *split* if both points at infinity are K-rational, *twisted* otherwise.

**Lemma 0.2 (lifting).** s lifts uniquely to a holomorphic section s': C → Z'^an with ν ∘ s' = s.

*Proof.* The non-normal locus N ⊊ Z is Zariski closed and Γ_s is Zariski dense, so s^{-1}(N) is a discrete subset of C. Off it, put s' = ν^{-1} ∘ s (ν is an isomorphism over Z ∖ N). Embed Z' ⊂ A^m. Since ν is finite, hence proper, the coordinates of s' are locally bounded near each point of s^{-1}(N) and extend holomorphically by Riemann's removable singularity theorem; the identity ν ∘ s' = s persists by continuity. ∎

**Lemma 0.3 (spreading out).** There is a finite set B ⊂ C such that, with U = A^1 ∖ B:
(i) Z'_U → U is smooth with fibres of type (g, r): there is a smooth projective Ȳ_U → U with geometrically connected genus-g fibres, a divisor D_U ⊂ Ȳ_U finite étale of degree r over U, and Z'_U = Ȳ_U ∖ D_U;
(ii) in the line case, Z'_U ≅ A^1 × U over U; in the split torus case Z'_U ≅ G_m × U over U.

*Proof.* Standard spreading out of finitely many algebraic data from the generic fibre (generic smoothness in characteristic 0); for (ii) see Lemma 2.1 and §3. ∎

## 1. The hyperbolic case is empty

**Cited input (BP, big Picard theorem for families).** Let T be a smooth connected affine algebraic curve over C and W̄ → T a smooth projective morphism whose fibres are connected curves of genus ≥ 2. Then every holomorphic section T^an → W̄^an is algebraic (its image is an algebraic curve).
This is the theorem that holomorphic sections over a punctured disc of a holomorphic family of compact Riemann surfaces of genus ≥ 2 extend meromorphically across the puncture (Imayoshi 1983; Noguchi 1985 in the setting of hyperbolic fibre spaces), combined with Chow's theorem on a projective model over the smooth completion of T. It is cited here, not reproved.

**Lemma 1.1 (compact covers).** Let Y = C̄ ∖ {p_1, …, p_r} be a smooth affine curve over an algebraically closed field of characteristic 0 with 2g − 2 + r > 0, r ≥ 1. Then Y has a connected finite étale cover W whose smooth completion W̄ has genus ≥ 2.

*Proof.* If g ≥ 2 take W = Y. Riemann–Hurwitz is used below in the form: a double cover of a genus-h curve branched at exactly two points has genus h + 1 (it exists because a degree-2 divisor class has a square root), and it is étale over the complement of the branch points.
* g = 1, r ≥ 2: double cover of C̄ branched at p_1, p_2: genus 2, étale over Y.
* g = 1, r = 1: first take the multiplication-by-2 isogeny E' → E = C̄ (étale, degree 4); Y' = E' ∖ (four points) is an étale cover of Y with g = 1, r = 4; then apply the previous case.
* g = 0, r ≥ 4: the double cover of P^1 branched at p_1, …, p_4 has genus 1 and is étale over Y; it is a genus-one curve with ≥ 4 punctures; apply the genus-one case.
* g = 0, r = 3: the double cover branched at p_1, p_2 has genus 0 and is étale over Y; its punctures are the two ramification points and the two preimages of p_3, so it is P^1 minus 4 points; apply the previous case.
Composites of finite étale covers are finite étale. ∎

**Theorem 1.** No entire solution of transcendence degree 1 is of hyperbolic type.

*Proof.* Suppose s is hyperbolic. Take B, U as in Lemma 0.3 and the lift s' of Lemma 0.2; on U^an = C ∖ B, s' is a holomorphic section of Z'_U → U.
Apply Lemma 1.1 to the geometric generic fibre: the cover W and all its data are defined over a finite extension L of K. Spread out: after enlarging B there is a finite étale map of smooth affine curves T → U (with function field L), a finite étale cover W_T → Z'_T := Z'_U ×_U T, and a smooth projective W̄_T → T with genus ≥ 2 fibres containing W_T as an open subscheme (complement finite étale over T).
Base change s' to a holomorphic section s'_T: T^an → Z'_T^an. Pull back the finite étale cover W_T → Z'_T along s'_T: this is a finite topological covering of T^an, hence (Riemann existence theorem) the analytification of a finite étale cover T'' → T; replace T'' by a connected component. By construction we get a holomorphic section σ: T''^an → W_{T''}^an ⊂ W̄_{T''}^an of the base-changed family.
By BP, σ(T''^an) is an algebraic curve. Its image under the algebraic maps W_{T''} → Z'_U → Z is contained in an algebraic curve, and this image is s(U^an) because T''^an → U^an is surjective. So s(C ∖ B), hence Γ_s, lies in an algebraic curve, contradicting dim Z = 2. ∎

**Corollary 1.2.** If an irreducible horizontal surface Z ⊆ V has hyperbolic normalised generic fibre, every entire solution lying on Z is a polynomial solution. In particular (Picard-type statement): an equation P(z, x, y) = 0 that is geometrically irreducible over K, whose generic fibre is not a rational curve with at most two places at infinity, has only polynomial entire solutions.

## 2. Line type collapses to polynomials

**Lemma 2.1.** In the line case Z'_η ≅ A^1_K.

*Proof.* Ȳ_η is a genus-0 curve over K with a single geometric point at infinity; that point is fixed by Gal(K̄/K), hence K-rational. A genus-0 curve with a rational point is P^1_K, and P^1_K minus a rational point is A^1_K. ∎

Fix a coordinate t on Z'_U ≅ A^1 × U (enlarge B). Then:
* every coordinate x_i, restricted to Z'_U, is a polynomial F_i(t, z) ∈ O(U)[t];
* t ∈ C(Z) is a rational function, t = P(x, z)/Q(x, z) with Q not identically zero on Z. Hence τ := t ∘ s' = P(s, z)/Q(s, z) is meromorphic on C. On C ∖ B it is holomorphic (t is regular on Z'_U and s' is holomorphic there).

**Theorem 2.** If s is of line type, then S has a solution in C[z]^n lying on Z(s); in particular S is solvable in Q̄[z].

*Proof.* τ := t ∘ s' is holomorphic on C ∖ B and meromorphic at each b ∈ B; let M_b ≥ 0 be its pole order at b. *A-priori bound:* some x_i has d := deg_t F_i ≥ 1 (otherwise Z_U would be a section, not a surface). If m := M_b exceeds m_0 := max_{j<d} (ord_b c_{id} − ord_b c_{ij}), the minimum over j of ord_b(c_{ij} τ^j) = ord_b c_{ij} − jm is attained only at j = d, so ord_b(x_i∘s) = ord_b c_{id} − dm, which is ≥ 0 only if m ≤ ord_b c_{id}/d. Hence M_b ≤ max(m_0, ord_b c_{id}/d), a bound computable from Z. Write τ = ρ + γ, ρ the sum of the principal parts of τ at the points of B (a rational function), γ entire.
Each x_i ∘ s = F_i(τ, z) = Σ_j c_{ij}(z) τ^j is holomorphic at b. Fix N larger than every pole order of every c_{ij} at every b plus (deg_t F_i)·M_b. Choose a polynomial p with p ≡ γ mod (z − b)^N for all b ∈ B (Hermite interpolation). Put τ' = ρ + p and x'_i = F_i(τ', z). Then

    x'_i − x_i∘s = Σ_j c_{ij} (τ'^j − τ^j) = (p − γ) · Σ_j c_{ij} Σ_{a+c=j−1} τ'^a τ^c,

where p − γ vanishes to order ≥ N at b and the second factor has a pole of order < N. So x'_i is holomorphic at each b ∈ B; it is rational and holomorphic on C ∖ B, hence a polynomial. On U the point (x'(z), z) is the image of (τ'(z), z) ∈ A^1 × U ≅ Z'_U, so it lies on Z ⊆ V and S(x') = 0 on U, hence identically. Finally a C[z]-solution gives a Q̄[z]-solution: fixing the degrees, the coefficients form a C-point of an affine variety defined over Q̄, which then has a Q̄-point (Nullstellensatz). ∎

**Remark 2.2 (decidability of a line-type component).** By the proof, an entire section of a line-type Z exists iff there are Laurent jets at the points b ∈ B, of pole order ≤ M_b and length N, for which all F_i are holomorphic to order 0. This is a constructible condition over Q̄ on finitely many jet coefficients, hence decidable once Z, the coordinate t and the bounds are computed (all effective: primary decomposition, normalisation, parametrisation of a genus-0 curve with a rational point).

## 3. Torus type

**Split torus.** Z'_U ≅ G_m × U with coordinate t; x_i = F_i(t, t^{-1}, z), Laurent polynomials with coefficients in O(U). Some x_i involves a positive power of t and some x_{i'} a negative power: otherwise the finite (hence proper) map G_m × U → Z_U would extend over t = 0 (resp. t = ∞) into Z_U, contradicting the valuative criterion of properness. The argument bounding M_b in §2, applied to these two coordinates, bounds |ord_b(t∘s')| by a computable M_b.

**Theorem 3.** Let s be of split torus type. Then t ∘ s' = R e^h with R ∈ C(z) having zeros and poles only in B, |ord_b R| ≤ M_b, and h entire. Conversely, for any R with these orders and any entire h such that x_i := F_i(R e^h, z) is holomorphic at B, x is an entire solution on Z. Holomorphy at b depends only on the N-jet of e^h at b, and every finite family of jets with non-zero constant terms is the jet family of e^p for a polynomial p. Hence: Z carries an entire section iff a constructible jet condition over Q̄ is satisfiable, which is decidable; and whenever it does, it carries one with h a polynomial, i.e. a solution in O ∩ C(z)[e^{p}, e^{-p}].

*Proof.* τ = t∘s' is holomorphic and zero-free on C ∖ B (t is a unit on Z'_U) and meromorphic at B (t is a rational function on Z) with |order| ≤ M_b. Put R = ∏_b (z − b)^{ord_b τ}; τ/R is entire and zero-free, so equals e^h. Converse: as in Theorem 2, the point lies on Z over U. Jet freedom: given jets j_b with j_b(0) ≠ 0, a polynomial p Hermite-interpolating a branch of log j_b at each b has e^p ≡ j_b to the required order. The orders of R are bounded, so only finitely many cases. ∎

Example: xy = 1, x = 1 + z + z^2 q (unknowns x, y, q). The generic fibre is a split torus. x = e^z, y = e^{−z}, q = (e^z − 1 − z)/z^2 is an entire solution; there is no polynomial solution, since polynomial units are constants and x(0) = 1, x'(0) = 1. So split-torus components genuinely separate O(C) from C[z], but decidably.

**Twisted torus: the Pell equation.** In the twisted case Ȳ_η is a conic with a degree-2 point at infinity; by Tsen's theorem it has a K-point, so Z'_η ≅ {a^2 − d b^2 = 1} with d ∈ C[z] square-free of positive degree. We treat Denef's case d = z^2 − 1.

**Theorem 4.** The entire solutions of a^2 − (z^2 − 1) b^2 = 1 are exactly

    a = ε cosh Φ,   b = ε sinh Φ / sinh τ,   Φ = nτ + sinh τ · k(cosh τ),   z = cosh τ,

with ε ∈ {±1}, n ∈ Z, k ∈ O arbitrary (the right-hand sides are even, entire functions of τ invariant under τ ↦ τ + 2πi, hence entire functions of z = cosh τ). The data (ε, n, k) are unique. The polynomial solutions are those with k ≡ 0 (ε T_n, ε U_{n−1}). Moreover

    b(1) = ε (n + k(1)),

so {b(1) : (a, b) entire solution} = C, whereas on polynomial solutions b(1) ∈ Z.

*Proof.* Let X = {w^2 = z^2 − 1} ⊂ C^2 (smooth), σ(z, w) = (z, −w). u = z + w gives X ≅ C^* with z = (u + u^{-1})/2, w = (u − u^{-1})/2, σ(u) = u^{-1}. If (a, b) is an entire solution, f = a + wb ∈ O(X) satisfies f · σ^*f = a^2 − w^2 b^2 = 1, so f is a unit on C^*: f = u^n e^{H(u)}, n ∈ Z, H holomorphic on C^*. Then e^{H(u) + H(1/u)} = 1, so H + H∘σ ≡ 2πim; with H_0 = H − πim, f = ε u^n e^{H_0}, ε = (−1)^m, H_0 + H_0∘σ = 0. H_0/w is σ-invariant and holomorphic off the fixed points u = ±1; at u = ±1, H_0 vanishes (anti-invariant at a fixed point) and w has a simple zero, so H_0/w is holomorphic on X and σ-invariant, hence (X → C, (z, w) ↦ z, is proper of degree 2) equals k(z) with k entire. Writing u = e^τ gives f = ε e^{Φ}, σ^*f = ε e^{−Φ}, a = (f + σ^*f)/2, b = (f − σ^*f)/(2w): the formulas. Conversely these formulas give entire functions of z (an invariant holomorphic function on X descends; b = anti-invariant/w is invariant and holomorphic since f − σ^*f vanishes at the fixed points) satisfying the equation. Uniqueness: n is the winding number of f on |u| = 1, ε = f(u=1), then k = H_0/w. Polynomial: if a, b are polynomials, f is algebraic on X, so e^{wk} = ε u^{-n} f is an algebraic unit on C^*, i.e. c u^m, and having no winding it is constant; anti-invariant ⇒ 0. At z = 1 (τ → 0): sinh Φ / sinh τ → n + k(1). ∎

**Proposition 5 (what survives of the integer).** The entire solutions form a group G ≅ {±1} × Z × (O, +) under (a + wb)(a' + wb'). Its subgroup of squares is {+1} × 2Z × O, and membership in it is existentially definable over O with coefficients in Z[z] (a + wb = (c + wd)^2 with c^2 − (z^2−1)d^2 = 1 ⇔ a = c^2 + (z^2−1)d^2, b = 2cd, c^2 − (z^2 − 1)d^2 = 1). Thus the winding number n survives as a discrete invariant and its parity is Diophantine, but the evaluation that turns n into an element of the ring (Denef's b(1) = n) is lost: b(1) is an arbitrary complex number.

*Proof.* Immediate from Theorem 4 (−1 is not a square in G: g^2 = −1 forces g = ±i constant, and i · σ^*i = −1 ≠ 1). ∎

## 4. Consequences

**Theorem 6 (transfer for curve fibres).** Let S be a system whose generic fibre (over K) has dimension ≤ 1, and suppose no one-dimensional component of the generic fibre is of torus type. Then

    S is solvable in O(C)  ⇔  S is solvable in C[z]  ⇔  S is solvable in Q̄[z].

*Proof.* An entire solution has trdeg 0 (polynomial, Lemma 0.1c) or trdeg 1; in the latter case Z(s) is a two-dimensional component of the closure of V_η whose normalised generic fibre is hyperbolic (impossible, Theorem 1) or line type (polynomial solution, Theorem 2). ∎

**Corollary 7.** H10 over O(C) restricted to systems with at most one-dimensional generic fibre is Turing-reducible to the union of (i) H10 over Q̄[z] restricted to systems all of whose generic-fibre components are hyperbolic curves or points, and (ii) the section problem for twisted-torus components. Line-type and split-torus components are decided by jet criteria (Remark 2.2, Theorem 3); points by degree bounds.

So any undecidability proof for O(C) must either use systems with generic fibre of dimension ≥ 2, or encode through twisted tori (Pell-type equations), or already be an undecidability proof for polynomial points on hyperbolic curves over Q̄(z). The Pell route of Denef is not directly available (Proposition 5).

## 5. Status of the inputs

* Cited, not reproved: the big Picard theorem for families of compact Riemann surfaces of genus ≥ 2 (Imayoshi 1983; Noguchi 1985); Riemann existence theorem; Chow's theorem; Tsen's theorem; spreading out and generic smoothness.
* Everything else is proved above.
