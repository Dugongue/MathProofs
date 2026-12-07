# Polynomial points on twisted tori over k(z): proofs

## 0. Setting

k = Q̄, K = k(z). A system S ⊂ k[z][x_1, …, x_m] cuts out V ⊂ A^m × A^1_z. A horizontal surface component Z of V is of *twisted-torus type* if its normalisation Z' has generic fibre Y := Z'_η a smooth geometrically integral curve of genus 0 with exactly two points at infinity, conjugate over K (not K-rational). By Tsen's theorem Ȳ ≅ P^1_K, so Y is the norm-one torus

    T = R^1_{L/K} G_m = { a^2 − d b^2 = 1 },   L = K(w), w^2 = d,

with d ∈ k[z] square-free of degree ≥ 1 (up to a constant, which is a square in k). Polynomial solutions lying on Z are exactly the sections A^1 → Z' (a rational lift of a polynomial map through the finite map Z' → Z is holomorphic on A^1, hence polynomial). So the object is

    Σ := { f ∈ T(K) : x_i(f) ∈ k[z] for i = 1, …, m },

where x_1, …, x_m generate k[Z'] as a k[z]-algebra and are viewed as elements of K[T] = K[a, b]/(a^2 − d b^2 − 1).

Earlier work: line and split-torus components have polynomial points of computably bounded degree; on hyperbolic components the degree is computably bounded modulo cited effective Mordell over function fields (companion package PolynomialSectionsOfHyperbolicCurveFamilies). There the twisted-torus case was left open because polynomial points form an infinite family of norm-one S-units (powers of a Pell unit) subject to jet conditions, which looked like a Skolem-type problem. The point of this note is that the jet conditions of a one-dimensional torus are much more rigid than general exponential-polynomial conditions.

## 1. Spreading out

Choose a finite set B ⊂ A^1(k) containing the roots of d and the zeros of all denominators in expressions of a, b as K-polynomials in the x_i and of the x_i as K-polynomials in a, b. Over U = A^1 ∖ B:

    k[Z'] ⊗ O(U) = O(U)[a, b]/(a^2 − d b^2 − 1).

(Both algebras sit in K[T]; each generates the other over O(U); the right side is free over O(U)[b] of rank 2, hence torsion-free, so it injects into K[T].)

Let S_K = B ∪ {∞} and S_L the places of L above S_K. Put

    Γ := { f ∈ L^* : div f supported on S_L, N_{L/K}(f) = 1 }.

**Lemma 1.** (a) f ∈ T(K) has x(f) ∈ O(U)^m iff f ∈ Γ (writing f = a + w b). (b) Γ = {±1} × Γ_0 with Γ_0 free of finite rank, and a basis u_1, …, u_r of Γ_0 is computable.

*Proof.* (a) Over U, x(f) integral iff a(f), b(f) ∈ O(U); then f and f^{-1} = a − wb are integral over O(U), so div f is supported on S_L; conversely if f ∈ Γ, then a = (f + f^{-1})/2 and wb = (f − f^{-1})/2 are integral at places outside S_L, and w is a unit there, so a, b ∈ O(U).
(b) The divisor map Γ → Z^{S_L} has kernel the constants of norm one, {±1}, and image
Λ = { D ∈ Z^{S_L} : σD = −D, D principal on the smooth projective model C_L of w^2 = d }.
Indeed if div f = D is anti-invariant then N(f) has divisor 0, so it is a constant c, and f/√c ∈ Γ. Λ is the kernel of the homomorphism from the anti-invariant part of Z^{S_L} to Pic^0(C_L)(F), F a number field of definition of the points of S_L. Generators of the relation group of finitely many points on an abelian variety over a number field are computable (Masser's effective bounds for linear relations on commutative group varieties, cited below); principality of each candidate divisor is checked by Riemann–Roch, which also produces f with div f = D. Normalise f to norm one. ∎

## 2. Local structure: the allowed set at a bad point is a finite union of balls

Fix b ∈ B, t = z − b, O_b = k[[t]], K_b = k((t)).

*Split case* (d(b) ≠ 0). Then w ∈ O_b^*, L ⊗ K_b = K_b × K_b, and T(K_b) ≅ K_b^* via f ↦ φ := (image of f at one place p above b). In this coordinate a = (φ + φ^{-1})/2, b = (φ − φ^{-1})/(2w), so each x_i(f) = R_i(φ) with R_i ∈ K_b[φ, φ^{-1}]. Let

    A_b := { φ ∈ K_b^* : R_i(φ) ∈ O_b for all i }.

*Ramified case* (d(b) = 0, simple root). L ⊗ K_b = k((s)), s^2 = t, σ(s) = −s, and T(K_b) = { φ ∈ k((s))^* : φ(s)φ(−s) = 1 }. Such φ has v_s(φ) = 0 and φ(0) = ±1, and φ^σ = φ^{-1}, so again x_i = R_i(φ) with R_i ∈ k((s))[φ, φ^{-1}], and integrality in O_b is the same as integrality in k[[s]] for elements of K_b. Define A_b analogously, inside the norm-one group.

A *ball* is a set {φ : v(φ) = μ, φ ≡ c mod (uniformiser)^{μ+j}} for some μ ∈ Z, j ≥ 0 and c with v(c) = μ (for j = 0 it is just {v(φ) = μ}).

**Proposition 2.** A_b is a finite union of balls (intersected with the norm-one group in the ramified case), and the balls are computable.

*Proof.* Valuation bound: a, b ∈ K[Z'], so h·a, h·b ∈ k[Z'] for some h ∈ k[z]; for φ ∈ A_b this gives v(φ), v(φ^{-1}) ≥ −v_b(h), so v(φ) ranges over a finite set. Fix μ in it and write φ = t^μ ψ (resp. s^μ ψ), ψ a unit. Clearing denominators and the powers of ψ, the conditions become

    v(Q_i(ψ)) ≥ M_i,   Q_i ∈ O[ψ]   (finitely many i),

with O = k[[t]] or k[[s]]. It suffices to treat one Q (intersections of two balls are balls or empty). If Q ≡ 0 modulo the M-th power of the uniformiser, the set is all units. Otherwise write Q = t^e Q° with Q° primitive; if e ≥ M all units qualify, else factor Q° = c·∏(ψ − ρ_ℓ) over the Puiseux field (k is algebraically closed). For a unit ψ, the roots with v(ρ_ℓ) < 0 contribute the constant v(ρ_ℓ); with H := M − e − v(c) − Σ_{v(ρ_ℓ)<0} v(ρ_ℓ), the condition reads

    g(ψ) := Σ_{v(ρ_ℓ) ≥ 0} min(v(ψ − ρ_ℓ), H) ≥ H.

(Truncation at H is harmless because every summand is ≥ 0.) Let ψ satisfy it, H > 0, and let ℓ_0 maximise v(ψ − ρ_ℓ) =: μ_0 > 0. By the ultrametric inequality v(ψ − ρ_ℓ) = min(μ_0, v(ρ_{ℓ_0} − ρ_ℓ)) for every ℓ, and every ψ' with v(ψ' − ρ_{ℓ_0}) ≥ min(μ_0, H) has v(ψ' − ρ_ℓ) ≥ that same minimum termwise after truncation, hence g(ψ') ≥ g(ψ) ≥ H. So the solution set is the union of the balls B(ρ_ℓ, ν), ν ∈ (1/n)Z ∩ (0, H] (n the ramification of the Puiseux roots), that lie inside it: finitely many. A ball of the Puiseux field meets O either in the empty set or in a ball of O of integral radius ⌈ν⌉.

Computability: the condition depends only on ψ modulo the H-th power of the uniformiser, so the solution set is the preimage of a closed subset C of the affine space of truncated jets, cut out by explicit polynomial equations over k. By the above, C is a finite union of linear subspaces of the form {first j coordinates fixed}; its irreducible components are computed by primary decomposition over Q̄ and read off as balls.

In the ramified case intersect with the norm-one group: writing a norm-one unit as φ = ±exp(g), g odd in s, a ball {φ ≡ c mod s^j} meets the group in the empty set or in a coset {φ(0) = c(0), the odd log-coefficients g_1, g_3, … of index < j fixed}. ∎

## 3. Global gluing: the polynomial points are a finite union of cosets

Write f ∈ Γ as f = ε u_1^{n_1} ⋯ u_r^{n_r}, ε = ±1, n ∈ Z^r. At a split place p over b, put t-adic data of the basis:

    v_p(u_j) =: e_j,   u_j = γ_j t^{e_j} exp(ℓ_j(t)),   γ_j ∈ k^*,   ℓ_j ∈ t k[[t]].

Then

    v_p(f) = Σ n_j e_j,   leading coefficient ε ∏ γ_j^{n_j},   f/(lead · t^{v}) = exp(Σ n_j ℓ_j).

Hence a ball condition {v(φ) = μ, φ ≡ c mod t^{μ+j}} on f is equivalent to

  (i) Σ n_j e_j = μ (a linear equation over Z);
  (ii) if j ≥ 1: ε ∏ γ_j^{n_j} = c_0 (a multiplicative equation in k^*);
  (iii) Σ n_j ℓ_{j,κ} = λ_κ for κ = 1, …, j − 1, where ℓ_{j,κ} is the t^κ-coefficient of ℓ_j and λ = log(c/(c_0 t^μ)) (linear equations over Q̄ in the integer unknowns n).

At a ramified place u_j = δ_j exp(g_j), δ_j = ±1, g_j odd in s, and a ball condition becomes a sign condition ε ∏ δ_j^{n_j} = c_0 (a congruence mod 2) plus linear equations on the odd log-coefficients, again of type (iii).

**Theorem A (structure).** The set of polynomial points of a twisted-torus component, Σ ⊂ Γ ≅ {±1} × Z^r, is a finite union of cosets of subgroups of Γ (possibly of infinite index), and a description of these cosets is computable.

*Proof.* By Lemma 1(a) Σ = { f ∈ Γ : φ_b(f) ∈ A_b for all b ∈ B }. By Proposition 2 each A_b is a finite union of balls; distributing, Σ is a finite union over choices of one ball per b of the sets cut out by conditions (i)–(iii) at every b. Each of (i), (ii), (iii) defines either the empty set or a coset of a subgroup of {±1} × Z^r:
- (i): a coset of a subgroup of Z^r or empty; solved by integer linear algebra.
- (iii): rewrite the coefficients in a Q-basis of the number field they generate; this is a rational linear system in integer unknowns, solved by Hermite normal form; the solution set is empty or a coset of a lattice.
- (ii): { (ε, n) : ε ∏ γ_j^{n_j} = c_0 } is empty or a coset of the relation group of (−1, γ_1, …, γ_r); deciding non-emptiness and computing the relation group is effective for finitely many algebraic numbers (Masser; also Ge's algorithm for multiplicative relations).
Finite intersections of cosets in a finitely generated abelian group are computable (Smith normal form). ∎

**Theorem B (decidability).** Given a system over Q̄[z] and a twisted-torus component Z of V, it is decidable whether Z carries a Q̄[z]-point (equivalently a C[z]-point). When it does, an explicit point can be produced.

*Proof.* Theorem A; a coset is non-empty iff its defining data solve, and a solution gives f, hence the polynomial point x(f). C[z]-points versus Q̄[z]-points: a C[z]-point has some degree D, and the existence of a point of degree ≤ D is a system over Q̄ in the coefficients; by the Nullstellensatz it has a Q̄-solution. ∎

**Corollary C (fibre dimension ≤ 1 over polynomial rings).** For systems over Q̄[z] whose generic fibre has dimension ≤ 1, solvability in C[z] (equivalently Q̄[z]) is decidable, conditionally on the cited inputs used for hyperbolic components in PolynomialSectionsOfHyperbolicCurveFamilies (effective Mordell over function fields of characteristic 0, effective Riemann existence, the height machine).

*Proof.* A polynomial solution lies on a component of V_η of dimension 0 (computably bounded degree) or on a horizontal surface component, which is of line, split-torus, twisted-torus or hyperbolic type (after normalisation; non-geometrically-integral components reduce to dimension 0 as in the companion package). Line and split-torus: polynomial points have computably bounded degree (companion package, Section 4); for the split torus one may also apply the argument of Theorem A verbatim to G_m, with Γ the S-units c ∏_{β ∈ B} (z − β)^{e_β} of k[z]. Twisted torus: Theorem B. Hyperbolic: cited companion result. ∎

**Remark (Denef).** H10 over C[z] with coefficients in Z[z] is undecidable (Denef 1978), via the Pell equation x^2 − (z^2 − 1)y^2 = 1 together with further equations. Corollary C shows (conditionally on its cited inputs; unconditionally for systems all of whose horizontal components are lines or tori) that every such undecidability proof needs systems whose generic fibre over C(z) has dimension ≥ 2: the Pell equation alone (a twisted torus) has polynomial points forming a coset structure that the local data of a single one-dimensional fibre cannot cut down to anything non-semilinear. The integers enter Denef's proof only through a second Pell-type unknown linked to the first by divisibility, which raises the fibre dimension.

**Remark (why not Skolem).** Jet conditions on u^n at a point produce, coefficient by coefficient, exponential polynomials γ^n P(n), which would in general lead to Skolem-type problems. Proposition 2 shows that the conditions coming from an affine model of a one-dimensional torus only ever say "the leading coefficient equals c_0 and the first j − 1 log-coefficients take prescribed values", which is multiplicative-plus-linear and hence semilinear in n. The rigidity comes from the fact that subsets of a valued field of the form {v(Q(ψ)) ≥ M} are finite unions of balls.

## 4. Example

d = z^2 − 1, Γ = {±(z + w)^n} (S = {∞}, B = ∅ apart from the roots ±1 of d). For the model with extra coordinate x = (b − 1)/(z − 2) (b the second Pell coordinate), B gains the split point z = 2, where (z + w) has value 2 + √3 and b(2) = U_{n−1}(2). The condition is b(2) = 1; at p over z = 2, b = (φ − φ^{-1})/(2w), so the condition is φ(p)^2 − 2√3 φ(p) − 1 = 0, i.e. φ(p) ∈ {√3 ± 2}: the multiplicative equation ±(2 + √3)^n ∈ {2 + √3, −(2 − √3)}, solved by n = 1 (sign +) and n = −1 (sign −). Σ = {(z + w), −(z + w)^{-1}}: here the cosets are of the trivial subgroup, matching b = U_{n−1}(2) = 1 only for n = ±1 with the appropriate sign.

## 5. Cited, not reproved

Tsen's theorem; Riemann–Roch on curves over Q̄ (explicit bases of Riemann–Roch spaces); Newton–Puiseux expansions; primary decomposition over Q̄; Hermite and Smith normal forms; computability of relation groups among finitely many points of G_m^n and of an abelian variety over a number field: D. Masser, "Linear relations on algebraic groups", in New Advances in Transcendence Theory (A. Baker, ed.), Cambridge Univ. Press 1988; for G_m also G. Ge's algorithm (1993). For Corollary C only: the hyperbolic-component inputs listed in PolynomialSectionsOfHyperbolicCurveFamilies. Denef's theorem is quoted for context only.
