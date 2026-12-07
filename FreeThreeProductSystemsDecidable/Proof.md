# Three product constraints with six independent arguments are decidable

Informal written proofs, self-checked, not independently audited. No computation is used in any proof.

Status labels: PROVED-informal / CONDITIONAL on X / OPEN / QUOTED (source; whether re-read).

## 0. Setting

H_n asks whether a linear system over Z together with n constraints l_i·l'_i = l''_i (integer affine forms) has an
integer solution. By the normal form of folder BilinearUsesAndIsotopes (Lemma 1.6; QUOTED, as used in folders
ThreeProductSystemsStrata and ThreeProductGenusOneCurves) every H_3 instance is computably equivalent to a finite
disjunction of instances

 (N) y ∈ Z^s, φ_j · (a_1b_1, a_2b_2, a_3b_3)(y) = ψ_j(y) (j = 1, …, e),

with a_i, b_i affine in y, the argument map y ↦ (a_1, b_1, a_2, b_2, a_3, b_3) injective (so s ≤ 6), φ_j ∈ Q³
independent and ψ_j rational affine. Call the instance **free** if s = 6. Then the six arguments are affine coordinates:
the set of argument vectors of integer points y is a coset Ω = w + Λ of a full-rank lattice Λ ⊂ Q⁶, and every rational
affine change of the six coordinates replaces Ω by another such coset. From now on the unknowns are the six arguments,
constrained to lie in Ω.

Known (folder ThreeProductSystemsStrata §3, folder ThreeProductGenusOneCurves §1): e ≠ 2 is decidable; for e = 2 with
kernel κ of φ and S = supp κ, the case |S| = 1 is an H_2 instance. The residual e = 2 strata listed as open there include
"Q̄ of rank 3 or 4, e.g. pq = ψ_1, rt − uv = ψ_2 with six independent arguments" and "|S| = 3 with no definite member".

**Theorem 1.** Every free H_3 instance is decidable. More precisely, for a free instance with e = 2 and |S| ∈ {2, 3}
one computes a finite list of H_2 instances and a finite set of primes T such that the instance is solvable iff one of
the H_2 instances is solvable or, for every ℓ ∈ T, a certain explicit existential condition over Q_ℓ holds.
**PROVED-informal**, given the QUOTED inputs Q1–Q4 below.

In particular the example pq = ψ_1(p, q, r, t, u, v), rt − uv = ψ_2(p, q, r, t, u, v) with six independent arguments
is decidable, and so is every free instance of stratum |S| = 3, whether or not its pencil has a definite member.

### Inputs

- Q1. H_2 is decidable (folder TwoProductSystemsDecidable, Theorem 2; re-read through ThreeProductSystemsStrata).
- Q2. Strong approximation for affine quadrics in at least four variables. Let G be a quadratic polynomial over Q in
  n ≥ 4 variables whose quadratic part is nondegenerate and indefinite, and such that X = {G = 0} ⊂ A^n is smooth
  (after completing the square, G = Ḡ(x − x_0) − κ with κ ≠ 0). If X(Q) ≠ ∅, then X(Q) is dense in X(A_f), the finite
  adeles. Equivalently: given compact open sets W_ℓ ⊆ X(Q_ℓ), all nonempty, with W_ℓ = X(Q_ℓ) ∩ Z_ℓ^n for almost all ℓ,
  there is x ∈ X(Q) with x ∈ W_ℓ for every ℓ. QUOTED: J.-L. Colliot-Thélène, F. Xu, *Brauer–Manin obstruction for
  integral points of homogeneous spaces and representation by integral quadratic forms*, Compositio Math. 145 (2009),
  arXiv:0712.1957 (X is a homogeneous space of Spin(Ḡ) with simply connected stabiliser Spin(n − 1) when n ≥ 4, so
  there is no Brauer–Manin condition, and Spin(Ḡ)(R) is noncompact). This is the classical "indefinite forms in at least
  four variables represent everything they represent locally, in cosets too" (Eichler, Kneser). Not re-read in full.
- Q3. The theory of the field Q_ℓ is decidable (J. Ax, S. Kochen 1965; Yu. Ershov 1965). QUOTED.
- Q4. Dirichlet's theorem on primes in progressions; Hensel's lemma in the form "a zero mod ℓ of a polynomial over
  Z_ℓ at which some partial derivative is a unit lifts to a zero in Z_ℓ, congruent to it mod ℓ, by moving only that
  coordinate". QUOTED, standard.

## 1. Two easy lemmas

**Lemma A (fixing an argument).** Adding the equation "argument = θ" (θ a rational constant) to an H_3 instance gives
an H_2 instance. **PROVED-informal.** The product containing that argument becomes θ times an affine form. □

So any finite set of fibres {argument = θ}, in particular the fibre over 0, is decided by Q1.

**Lemma H (hyperbolic smooth zeros).** Let k be a finite field of odd characteristic and h ∈ k[x_1, …, x_m] a polynomial
of degree ≤ 2 whose quadratic part is τx_ix_j + A(other variables) with τ ≠ 0, i ≠ j, where A does not involve x_i, x_j.
Then h has a zero at which ∂h/∂x_i ≠ 0. **PROVED-informal.** Set the other variables to 0 and choose x_j with
τx_j + (coefficient of x_i in the linear part) ≠ 0; then h is a nonconstant affine function of x_i, which has a zero
with the stated derivative. □

## 2. The normal form of a free e = 2 instance

**|S| = 2.** The instance is a_1b_1 = ψ_1, κ_3a_2b_2 − κ_2a_3b_3 = ψ_2 with κ_2κ_3 ≠ 0. Name p := a_1, q := b_1,
x := (a_2, b_2, a_3, b_3) and Q̄(x) := σx_1x_2 − τx_3x_4 (σ = κ_3, τ = κ_2). Q̄ is nondegenerate of rank 4 and split.
Shift x by a rational vector to remove the x-linear terms from the second equation (possible since Q̄ is
nondegenerate), then shift p and q to remove the p, q-linear terms of the first equation
(pq − αp − βq = (p − β)(q − α) − αβ). The result (Ω replaced by a translate) is

 (E1) γpq = f(x), (E2) Q̄(x) = αp + βq + c,

with γ = 1 and f(x) = L(x) + c_1 affine (L linear).

**|S| = 3.** After scaling, a_1b_1 − c_1a_3b_3 = ψ_1, a_2b_2 − c_2a_3b_3 = ψ_2, c_1c_2 ≠ 0. For the choice k = 3 name
p := a_3, q := b_3, x := (a_1, b_1, a_2, b_2), keep the first equation and replace the second by c_2·(first) −
c_1·(second), whose quadratic part is Q̄(x) := c_2x_1x_2 − c_1x_3x_4. The same two shifts give (E1), (E2) with γ = c_1,
σ = c_2, τ = c_1 and f(x) = x_1x_2 + L(x) + c_1' (quadratic part x_1x_2). The choices k = 1, 2 (the other two pairs of
arguments playing the role of p, q) are obtained by relabelling and give three normal forms, with data
(α_k, β_k, c_k).

In both cases let D be a positive integer divisible by 2, by every prime at which Ω is not Z_ℓ⁶ (i.e. Ω_ℓ ≠ Z_ℓ⁶ for the
closure Ω_ℓ of Ω in Q_ℓ⁶), and by every prime occurring in a numerator or denominator of a nonzero coefficient of
(E1), (E2) or of f, L. For ℓ ∤ D the local condition is just "all six coordinates in Z_ℓ" and all nonzero coefficients
are ℓ-adic units.

## 3. The fibration lemma

Let z be one of the six coordinates (the **fibre parameter**). Assume:

(F1) There is a finite computable set E ⊂ Q containing 0 (the **exceptional values**) and, for z ∉ E, a quadratic
polynomial G_z in four of the remaining coordinates, called x', with the other coordinate y' given as a rational function
of (z, x') with denominator a power of z, such that the solutions with parameter z are exactly the x' ∈ Q⁴ with
G_z(x') = 0 and (z, y'(z, x'), x') ∈ Ω. The quadratic part of G_z is nondegenerate of rank 4 and contains a term
τ'x'_ix'_j as in Lemma H with τ' a D-unit, and X_z = {G_z = 0} is smooth.

(F2) For every prime P ∤ D with P ∉ the finite set of prime factors of numerators of E, every g ∈ Q^× whose numerator
and denominator are composed of primes dividing D, and z := gP ∉ E: for every prime ℓ ∤ D there is x' ∈ X_z(Q_ℓ) with
(z, y'(z, x'), x') ∈ Z_ℓ⁶.

For ℓ | D put U_ℓ := {z ∈ Q_ℓ ∖ E : some x' ∈ X_z(Q_ℓ) has (z, y'(z, x'), x') ∈ Ω_ℓ}.

**Lemma B.** Under (F1), (F2): the instance has a solution iff some exceptional fibre {z = θ}, θ ∈ E, has a solution
(an H_2 instance by Lemma A) or U_ℓ ≠ ∅ for every ℓ | D. Both alternatives are decidable (Q1, Q3).
**PROVED-informal.**

*Proof.* If a solution has z ∈ E we are in the first alternative. Otherwise its own coordinates show z ∈ U_ℓ for every
ℓ | D.

Conversely let U_ℓ ≠ ∅ for every ℓ | D.

U_ℓ is open: if z_1 ∈ U_ℓ with point x'_1, then X_{z_1} is smooth, so some partial derivative of G_{z_1} at x'_1 is
nonzero; by Hensel's lemma (implicit function theorem over Q_ℓ), for z close to z_1 there is a zero x' of G_z close to
x'_1, and (z, y'(z, x'), x') stays in the open set Ω_ℓ by continuity (z_1 ≠ 0); E is finite, so removing it keeps the
set open.

Pick a_ℓ ∈ U_ℓ and K_ℓ such that a_ℓ(1 + ℓ^{K_ℓ}Z_ℓ) ⊆ U_ℓ. Put g := ∏_{ℓ|D} ℓ^{v_ℓ(a_ℓ)}. The numbers a_ℓ/g are
ℓ-adic units, so by the Chinese remainder theorem and Dirichlet's theorem (Q4) there are infinitely many primes P ∤ D
with P ≡ a_ℓ/g (mod ℓ^{K_ℓ}) for every ℓ | D; choose one with gP ∉ E and P not dividing a numerator of an element of E.
Then z := gP lies in every U_ℓ (ℓ | D).

Now X_z has: a point in Ω_ℓ-position for ℓ | D (z ∈ U_ℓ); an integral point for ℓ ∤ D (F2); real points (indefinite
quadratic part, since it contains a hyperbolic term); and rational points (the quadratic part contains a hyperbolic
plane over Q and so represents every rational number). For ℓ | D let W_ℓ := {x' ∈ X_z(Q_ℓ) : (z, y', x') ∈ Ω_ℓ}; for
ℓ ∤ D let W_ℓ := {x' ∈ X_z(Q_ℓ) : (z, y', x') ∈ Z_ℓ⁶}. Each W_ℓ is compact open and nonempty, and W_ℓ = X_z(Q_ℓ) ∩
Z_ℓ⁴ for ℓ ∤ Dz, because there y' is ℓ-integral whenever x' is (its denominator is a power of z, an ℓ-unit). By Q2
there is x' ∈ X_z(Q) in every W_ℓ, i.e. a global solution (z, y', x') ∈ Ω.

Decidability: the exceptional fibres are H_2 instances (Lemma A, Q1). "U_ℓ ≠ ∅" is an existential sentence over
Q_ℓ (membership in Ω_ℓ is a finite conjunction of conditions "affine form ∈ ℓ^m Z_ℓ", and Z_ℓ is existentially
definable in Q_ℓ), decidable by Q3. □

## 4. Verifying the hypotheses: |S| = 2

Throughout, P is a prime as in (F2) and z = gP; g is a unit at every ℓ ∤ D.

**Case A: L = 0.** Then (E1) reads pq = c_1. If c_1 ≠ 0 there are finitely many values of p; if c_1 = 0 then p = 0 or
q = 0. Either way Lemma A reduces to finitely many H_2 instances. **Decided.**

From now on L ≠ 0.

**Fibration Φ_q^elim (α ≠ 0).** Parameter q, eliminated p = f(x)/(γq), fibre

 G_q(x) := Q̄(x) − (α/(γq)) f(x) − βq − c.

The quadratic part is Q̄, rank 4, containing −τx_3x_4. Completing the square, X_q = {Q̄(x − x_0(q)) = κ(q)} with

 q²κ(q) = βq³ + cq² + (αc_1/γ)q + (α/γ)²Q̄*(L)

(Q̄* the dual form), so X_q is smooth for q ∉ E := {0} ∪ {roots of q²κ(q)} provided q²κ(q) is not the zero polynomial,
i.e. provided not (β = c = 0 and c_1 = 0 and Q̄*(L) = 0). (F2): for ℓ ∤ Dq, G_q has ℓ-integral coefficients and
Lemma H (term −τx_3x_4) gives a smooth zero mod ℓ, which lifts; then p = f(x)/(γq) is ℓ-integral. For ℓ = P:
γqG_q(x) = γqQ̄(x) − αf(x) − γq(βq + c) ≡ −αf(x) (mod P). Since L ≢ 0 mod P, f has a zero mod P with a unit partial
derivative; lift it to a zero x ∈ Z_P⁴ of γqG_q (same derivative, times the unit −α). From γqG_q(x) = 0,
αf(x) = γq(Q̄(x) − βq − c) is divisible by P, so p = f(x)/(γq) ∈ Z_P.

**Fibration Φ_q^fix (α = 0, (β, c) ≠ (0, 0)).** Parameter q, eliminated p = f(x)/(γq), fibre X_q = {Q̄(x) = βq + c},
smooth for q ∉ E := {0, −c/β} (just {0} if β = 0). (F2): for ℓ ∤ Dq, Q̄ (containing σx_1x_2 with σ a unit) represents
every element of Z_ℓ, and p is ℓ-integral. For ℓ = P we need x ∈ Z_P⁴ with Q̄(x) = βq + c and f(x) ≡ 0 (mod P). It
suffices to find x̄ ∈ F_P⁴, x̄ ≠ 0, with Q̄(x̄) = c and f(x̄) = 0: then ∇Q̄(x̄) ≠ 0 (Q̄ nondegenerate mod P), and the
Hensel lift x ≡ x̄ keeps f(x) ≡ 0. Such x̄ exists: on the affine hyperplane {f = 0} ≅ F_P³ the equation Q̄ = c is a
quadratic polynomial in three variables whose quadratic part, the restriction of a nondegenerate quaternary form to a
3-dimensional subspace, has rank 2 or 3. Such an equation has at least P solutions. Rank 3: after completing the
square it is Q_3(z) = k, with at least P² − P solutions. Rank 2, coordinates (z_1, z_2, z_3) with z_3 spanning the
kernel, after completing the square in z_1, z_2: if z_3 still occurs (linearly) there are P² solutions; otherwise the
equation is Q_2(z_1, z_2) = k with z_3 free, and Q_2 = k has P ± 1 ≥ 1 solutions for k ≠ 0 and the solution 0 for
k = 0, so there are at least P solutions. At most one of them is x̄ = 0, and P ≥ 3.

**Fibration Φ_p^fix (α ≠ 0, β = c = 0).** Symmetric: parameter p, eliminated q = f(x)/(γp), fibre {Q̄(x) = αp},
smooth for p ≠ 0. (F2) as in Φ_q^fix with c = 0.

**Case B.** α ≠ 0: use Φ_q^elim unless q²κ(q) ≡ 0, in which case β = c = 0 and Φ_p^fix applies. α = 0 and
(β, c) ≠ (0, 0): use Φ_q^fix. **Decided** by Lemma B.

**Case C: α = β = c = 0, L ≠ 0.** (E2) is Q̄(x) = 0. Write x = (r, t, u, v), so (E2) is σrt = τuv. Relabel within the
pairs and swap the pairs if needed so that the coefficient λ_t of t in L is nonzero (the relabellings r ↔ t, u ↔ v,
(r, t) ↔ (u, v) preserve the shape of (E2) up to the constants σ, τ).

*Fibration Φ_r.* Parameter r, eliminated t = τuv/(σr), four coordinates x' = (p, q, u, v), fibre

 G_r(p, q, u, v) := γpq − (λ_tτ/(σr)) uv − λ_r r − λ_u u − λ_v v − c_1.

Its quadratic part γpq − (λ_tτ/(σr))uv has rank 4 and contains γpq. Completing the square in (u, v): G_r =
γpq − (λ_tτ/(σr))(u + u_0)(v + v_0) − κ_3(r) with κ_3(r) = λ_r r + c_1 − (σ/(λ_tτ))λ_uλ_v r, an affine function of r
which is identically 0 iff c_1 = 0 and λ_rλ_tτ = σλ_uλ_v (equivalently c_1 = 0 and L is isotropic for the dual form
of Q̄). Outside that sub-case, E := {0} ∪ {root of κ_3}. (F2): for ℓ ∤ Dr, Lemma H (term γpq) and t ℓ-integral. For
ℓ = P: σr·G_r ≡ −λ_tτ uv (mod P); the zero (u, v) = (1, 0) (any p, q) has ∂/∂v ≡ −λ_tτ ≢ 0, lift it in v; the lifted
equation gives λ_tτuv = σr(γpq − …), so P | uv and t = τuv/(σr) ∈ Z_P. **Decided** by Lemma B.

**Case C0: α = β = c = 0, c_1 = 0, L ≠ 0 isotropic for the dual form.** Then L(x) = B(w, x) for a nonzero isotropic
vector w of Q̄ (B the polar form). Q̄ is split of rank 4 (two hyperbolic planes); extending w to a hyperbolic pair
(w, w') and using Witt cancellation (the orthogonal complement is again a hyperbolic plane) gives rational coordinates
(r, t, u, v) on x-space with Q̄ = μ(rt − uv) and L = λt, λμ ≠ 0. The instance becomes, with a new coset Ω',

 rt = uv, γpq = λt.

**Lemma E (C0 is a monomial problem).** Solutions with t = 0 or p = 0 lie in finitely many H_2 instances (Lemma A).
There is a solution with tp ≠ 0 iff for every ℓ | D there is (p, q, r, t, u, v) ∈ Ω'_ℓ satisfying both equations with
tp ≠ 0. **PROVED-informal**, elementary (no Q2, no Q4).

*Proof.* Necessity is clear. Given local points (p_ℓ, …, v_ℓ) for ℓ | D, choose K large and put h := ∏ℓ^{v_ℓ(p_ℓ)},
g := ∏ℓ^{v_ℓ(t_ℓ)}. By the Chinese remainder theorem choose positive integers N_1, N_2 prime to D with hN_1 ≡ p_ℓ and
gN_1N_2 ≡ t_ℓ to relative precision ℓ^K, for every ℓ | D. Put p := hN_1, t := gN_1N_2, q := λt/(γp) = λgN_2/(γh).
Choose u, v ∈ Z[1/D] approximating u_ℓ, v_ℓ to precision ℓ^K at every ℓ | D, with N_1 | u and N_2 | v (compatible
congruences since gcd(N_1N_2, D) = 1), and put r := uv/t. Then both equations hold; at ℓ | D all six coordinates are
close to the local point (p_ℓ, t_ℓ ≠ 0 and the maps are continuous there), hence in Ω'_ℓ for K large; at ℓ ∤ D all
coordinates are ℓ-integral (r because N_1N_2 | uv and g, h are D-units away from D). So (p, …, v) ∈ Ω'. The local
conditions are decidable by Q3. □

So every free |S| = 2 instance is decided. Note that Q̄ of rank 4 is automatic here: in a free instance a_2, b_2, a_3,
b_3 are independent, and κ_3a_2b_2 − κ_2a_3b_3 then has rank 4. (Rank 3 occurs only when s ≤ 5.)

## 5. Verifying the hypotheses: |S| = 3

Use the normal form for a choice k with f = x_1x_2 + L(x) + c_1' (quadratic part x_1x_2, never constant).

**Φ_q^elim (α_k ≠ 0).** Fibre G_q = Q̄ − (α/(γq))f − βq − c with quadratic part (σ − α/(γq))x_1x_2 − τx_3x_4: rank 4
for q ≠ α/(γσ), contains −τx_3x_4. The completed constant κ(q), multiplied by q²(γσq − α), is a polynomial whose
q⁴-coefficient is βγσ and whose q³-coefficient is cγσ − αβ (the other terms have degree ≤ 2 in q: they come from
αc_1'/(γq) and from (α/(γq))²·(l_1l_2/a_q − l_3l_4/τ), a_q = (γσq − α)/(γq), which contribute degrees 2 and 1). So
κ ≡ 0 forces β = c = 0. With E := {0, α/(γσ)} ∪ {roots}, (F2) holds: for ℓ ∤ Dq Lemma H with −τx_3x_4 (all
coefficients ℓ-integral, τ a unit; the x_1x_2-coefficient may vanish mod ℓ, which Lemma H allows); for ℓ = P,
γqG_q ≡ −αf (mod P), and f = x_1x_2 + L + c_1' has a zero with a unit partial derivative (Lemma H with the term x_1x_2),
lifted as in §4.

**Φ_q^fix (α_k = 0, (β_k, c_k) ≠ 0)** and **Φ_p^fix (α_k ≠ 0, β_k = c_k = 0)**: as in §4, except for the existence of
x̄ ≠ 0 in F_P⁴ with Q̄(x̄) = c̄, f(x̄) = 0. Substituting x_1x_2 = −L − c_1' into Q̄ = c, the pair of equations is

 x_1x_2 + L(x) + c_1' = 0, τx_3x_4 + σL(x) + σc_1' + c = 0.

For fixed (x_1, x_3) this is linear in (x_2, x_4) with determinant (x_1 + l_2)(τx_3 + σl_4) − σl_2l_4, a polynomial of
degree 2 in (x_1, x_3) with the term τx_1x_3, hence with at most 2P zeros in F_P². For P ≥ 5 there is (x_1, x_3) ≠ (0, 0)
with nonzero determinant, giving a solution x̄ ≠ 0.

So the choice k is decided by Lemma B unless α_k = β_k = c_k = 0.

**All three choices degenerate.** Write ψ_1 = Σ_i ℓ_{1,i}(a_i, b_i) + k_1 and ψ_2 = Σ_i ℓ_{2,i}(a_i, b_i) + k_2 with
ℓ_{j,i} linear in the i-th pair. α_k = β_k = 0 for k = 1, 2, 3 means ℓ_{2,1} = 0, ℓ_{1,2} = 0 and c_2ℓ_{1,3} = c_1ℓ_{2,3}.
Then one shift of each pair removes all linear terms: pair 1 occurs only in a_1b_1 − ℓ_{1,1}, pair 2 only in a_2b_2 − ℓ_{2,2},
and pair 3 in −c_1a_3b_3 − ℓ_{1,3} and −c_2a_3b_3 − ℓ_{2,3} = (c_2/c_1)(−c_1a_3b_3 − ℓ_{1,3}), which one shift of pair 3
completes simultaneously. The instance becomes a_1b_1 − c_1a_3b_3 = k_1', a_2b_2 − c_2a_3b_3 = k_2' (shifted arguments,
new coset). For k = 1 the second equation is the (E2) of the normal form, so degeneracy of the choice k = 1 reads k_2' = 0;
for k = 2 it reads k_1' = 0. So the instance is **diagonal homogeneous**:

 a_1b_1 = c_1·a_3b_3, a_2b_2 = c_2·a_3b_3.

**Lemma E' (diagonal homogeneous).** Solutions with some argument 0 lie in six H_2 instances (Lemma A). There is a
solution with all arguments nonzero iff for every ℓ | D there is one in Ω_ℓ with all arguments nonzero.
**PROVED-informal**, elementary.

*Proof.* Given local points, choose K large. Choose a_3 ∈ Z[1/D] approximating a_{3,ℓ} to precision ℓ^K (ℓ | D). With
h_i := ∏ℓ^{v_ℓ(a_{i,ℓ})} choose positive integers N_1, N_2 prime to D with h_iN_i ≡ a_{i,ℓ} to relative precision ℓ^K, and
put a_i := h_iN_i (i = 1, 2). Choose b_3 ∈ Z[1/D] approximating b_{3,ℓ} with N_1N_2 | b_3. Put b_i := c_ia_3b_3/a_i.
The equations hold; at ℓ | D everything is close to the local point (a_{i,ℓ} ≠ 0); at ℓ ∤ D, b_i is integral since
N_i | b_3 and h_i, c_i are D-units. □

So every free |S| = 3 instance is decided, which completes Theorem 1. □

## 6. What the proof does not reach (OPEN)

- **Non-free strata (s ≤ 5).** With one linear relation among the six arguments (s = 5), fibring over one coordinate
  produces affine quadrics in three variables. For n = 3 the Brauer–Manin obstruction to integral points is genuine
  (spinor exceptions; Colliot-Thélène–Xu), so Q2 is unavailable and the varying prime P would have to be used to
  cancel a Brauer class. This is where Q̄ of rank 3 lives (rank 3 forces ρ = 3, hence s ≤ 5). **OPEN.**
- s = 4 with Q̄ of rank 4: the unknowns are x ∈ Z⁴ with p, q affine in x, a surface of degree 4 (two quadrics in A⁴).
  Integral points on such surfaces are not controlled by any method here. **OPEN.**
- The product × Pell stratum (ρ = 2, s ≤ 4) and congruent numbers / three cubes in H_3: untouched. **OPEN.**
- Thresholds: m*(H) ∈ [3, 107] unchanged (upper bound conditional as before). Theorem 1 shows that a hard H_3 instance,
  if any, must have a linear relation among its six arguments.

## 7. Sources

- Repository folders BilinearUsesAndIsotopes (Lemma 1.6), TwoProductSystemsDecidable (Theorem 2),
  ThreeProductSystemsStrata (§3), ThreeProductGenusOneCurves (§1).
- J.-L. Colliot-Thélène, F. Xu, Compositio Math. 145 (2009) 309–363, arXiv:0712.1957 (abstract and framework read,
  quadric statements QUOTED). M. Eichler, M. Kneser (representations by indefinite forms in ≥ 4 variables), QUOTED.
- J. Ax, S. Kochen, Amer. J. Math. 87 (1965); Yu. L. Ershov (1965): decidability of Q_ℓ. QUOTED.
- Prior-art check: web search for decidability of systems of two quadratic equations of this product shape found
  nothing specific; the method (fibration over a coordinate, a varying prime fibre, strong approximation on rank-4
  fibres) is the standard fibration method in a very simple setting. No priority is claimed beyond the statements.
