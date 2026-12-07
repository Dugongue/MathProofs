# Three product constraints, ternary fibres with a fixed square class: proofs

**Status: written proof, not independently audited.** Informal mathematics; no computation is used.

## 0. Setting

This continues two packages:
- `ThreeProductTernaryFibresDecidable`, cited as [Ter];
- `FreeThreeProductSystemsDecidable`, cited as [Free].

We use their notation. The stratum is

    (E1) γpq = L(x) + c_1,    (E2) Q_3(x) = αp + βq + c,    (p, q, x) ∈ Ω ⊂ Q^5, x ∈ Q^3,

where:
- Q_3(x) = x^T G x is nondegenerate, indefinite and isotropic, with d := det G;
- α ≠ 0;
- Ω is a coset of a full lattice, integral outside a finite set D of primes.

With v := (α/2γ)G^{-1}L and Y := qx − v, the fibre over q ∉ E is the smooth affine quadric

    X_q:  Q_3(Y) = h(q),   h(q) = βq^3 + cq^2 + (αc_1/γ)q + K,   K = Q_3(v),

where E = {0} ∪ {roots of h}. Its Brauer group modulo constants is Z/2 or 0, according as −d·h(q) is a non-square or a square, with splitting field E_q = Q(√(−d h(q))) ([Ter] Q5).

[Ter] decides the stratum when h(q) = q^j h_1(q) with h_1(0) ≠ 0 and h_1 not a constant times a square. It does this by moving a prime of odd valuation of h(q) outside D. The excluded case, called "constant splitting field" there, is

    (CS)   h(q) = q^j·ρ·w(q)^2,   ρ ∈ Q^*, w ∈ Q[q], w(0) ≠ 0.

Then E_q = Q(√(−dρ q^j)): fixed if j is even, moving only through the sign and square class of q if j is odd.

## 1. The real place kills the obstruction when E_q is imaginary

**Lemma 1.** Let Q be a nondegenerate indefinite ternary quadratic form over R with determinant d, and n ≠ 0 with −dn < 0. Let v be a nonzero isotropic vector of Q (over Q). Then:
- X(R) = {Q(Y) = n} has two connected components;
- the linear form B(Y, v) = Y^T G v has no zeros on X(R), and opposite signs on the two components;
- hence the class 𝒜 := (B(Y, v), −dn) takes both values 0 and 1/2 on X(R).

*Proof.* Choose real coordinates with v = e_1 and Q = Y_1Y_2 − d′Y_3^2, d′ = 4d·(square) > 0 after possibly replacing Q by −Q. (The sign of −dn is unchanged when (Q, n) → (−Q, −n), since det(−G) = −d for a ternary form.) Then dn > 0 means n > 0, and B(Y, v) = Y_2/2.

On X(R), Y_1Y_2 = n + d′Y_3^2 > 0. So Y_2 ≠ 0, and X(R) splits into the two components Y_2 > 0 and Y_2 < 0, both nonempty.

Since −dn < 0, (Y_2, −dn)_∞ = 1/2 exactly when Y_2 < 0. ∎

The algebra 𝒜 is the standard generator of Br(X)/Br(Q) (Colliot-Thélène–Xu §5; [Ter] Q5 and Lemma 2, which use the same symbol in hyperbolic coordinates). The isotropic vector may be any rational isotropic vector of Q_3; one exists since Q_3 is isotropic over Q.

**Theorem.** Assume α ≠ 0 and (CS). Suppose:
- j is odd, or
- j is even and −dρ < 0.

Then the instance is solvable iff
- some exceptional fibre q = θ ∈ E is solvable (an H_2 instance, [Free] Lemma A), or
- U_ℓ ≠ ∅ for every ℓ ∈ D, with U_ℓ as in [Free] §3 and [Ter] §2.

Both alternatives are decidable, so these parts of the stratum are decidable, given the Colliot-Thélène–Xu theorem ([Ter] Q2′).

*Proof.* Necessity is as in [Free] Lemma B. Sufficiency:

1. Choose a sign s ∈ {±1} with −dρ·s^j < 0. If j is odd, s = sign(dρ). If j is even, any s works, since −dρ < 0.
2. As in [Free] Lemma B, choose a_ℓ ∈ U_ℓ and K_ℓ, put g := s·∏_{ℓ∈D} ℓ^{v_ℓ(a_ℓ)}, and choose by Dirichlet a prime P ∉ D, avoiding numerators of E, with P ≡ a_ℓ/g (mod ℓ^{K_ℓ}). Put q := gP. Then q ∈ U_ℓ for all ℓ ∈ D, q ∉ E, and the sign of q is s.
3. Then −d·h(q) = −dρ q^j w(q)^2 has the sign of −dρs^j, which is negative.
4. Local points: in Ω-position at ℓ ∈ D (q ∈ U_ℓ); integral at ℓ ∉ D ([Ter] Lemma 1, including ℓ = P); real points exist since Q_3 is indefinite.
5. If −dh(q) is a square there is no Brauer–Manin condition. Otherwise fix the finite local points arbitrarily. By Lemma 1 at the real place, choose the real point on the component that makes the total invariant Σ_v inv_v 𝒜 equal to 0. The sum is finite because 𝒜 vanishes on integral points at almost all primes.
6. By Colliot-Thélène–Xu there is x ∈ X_q(Q) in the chosen finite-adelic neighbourhood. Then p = (L(x) + c_1)/(γq) gives a solution in Ω.

∎

**Corollary.** Every instance of the stratum with α ≠ 0 and h of odd q-adic order j is decidable, whether or not h_1 is a constant times a square. This includes:
- K = 0 with c_1 ≠ 0 (j = 1), for example β = c = 0;
- c_1 = c = K = 0, β ≠ 0 (j = 3).

So does every even-j instance with −dρ < 0, for example h constant = K with −dK < 0. Together with [Ter], the only undecided instances of this stratum with α ≠ 0 (or, symmetrically, β ≠ 0) are:

    j even,  h_1 = ρ·w^2,  −dρ > 0 and not a square

(a real quadratic constant splitting field).

## 2. The remaining real-quadratic case: a reciprocity law in a model case

In the remaining case the class is real at ∞ and has a fixed splitting field F = Q(√(−dρ)), unramified outside D. So inv_ℓ 𝒜 for ℓ ∉ D is v_ℓ(B(Y, v′))/2 at primes inert in F, and 0 at split primes. We record the local computation at primes dividing q in the most degenerate sub-case, as a first step. It is not a decision procedure.

**Lemma 2.** Let K = 0 (v isotropic) and j = 2, i.e. c_1 = 0, c ≠ 0, h = q^2(βq + c), with h_1 = βq + c = ρw^2 forcing β = 0 and ρ = c. Then B(Y, v) = q·(α/2γ)L(x) = (α/2)·q^2·p.

At ℓ ∉ D inert in F, with x in integral position, inv_ℓ 𝒜 = v_ℓ(p)/2 (mod 1) when v_ℓ(q) = 0 and n = cq^2 is a unit there. So the Brauer–Manin condition becomes a condition on the inert prime factors of p.

*Proof.* B(Y, v) = qB(x, v) − Q_3(v) = q(α/2γ)L(x) and L(x) = γqp, since c_1 = 0. The class is (αq^2p/2, −dc) ≡ (αp/2, −dc). At an inert ℓ ∉ D its invariant is v_ℓ(αp/2)/2 = v_ℓ(p)/2. ∎

Whether the inert-prime parity of p can be steered globally (as q was steered in §1) is left open.

## 3. Status

- Proved: Lemma 1, the Theorem, the Corollary and Lemma 2.
- Cited, not reproved: Colliot-Thélène–Xu (strong approximation with Brauer–Manin obstruction for integral points on ternary quadrics, and the form of the generator); [Ter] Lemma 1 and [Free] Lemmas A and B; Dirichlet; Ax–Kochen–Ershov.
- Open:
  - even j with −dρ > 0 a non-square;
  - α = β = 0;
  - the other one-relation configurations.

## 4. Sources

- J.-L. Colliot-Thélène, F. Xu, Brauer–Manin obstruction for integral points of homogeneous spaces and representation by integral quadratic forms, Compositio Math. 145 (2009), arXiv:0712.1957. QUOTED.
- The use of a place where the Brauer class takes both values is the standard fibration-method device (Colliot-Thélène, Skorobogatov, Swinnerton-Dyer; Harari's formal lemma). Here the place is the real one. No priority is claimed for the device, only for its application to this stratum.
- Builds on `ThreeProductTernaryFibresDecidable` and `FreeThreeProductSystemsDecidable`.
