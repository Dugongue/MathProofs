# Proofs

Notation. q_1, q_2 ∈ Z[x_1, …, x_4] of degree ≤ 2, U = V(q_1, q_2) ⊂ A^4, X ⊂ P^4 the closure (coordinates x_0 : x_1 : … : x_4), H = {x_0 = 0}, D = X ∩ H. For an affine-linear form ℓ write ℓ^h for its linear part. "Decidable" means: there is an algorithm deciding U(Z) ≠ ∅ from (q_1, q_2).

**Input used as cited (binary quadratic equations).** Given F ∈ Z[v, w] of degree ≤ 2, a modulus M ≥ 1 and residues (v_0, w_0), it is decidable whether F(v, w) = 0 has an integer solution with (v, w) ≡ (v_0, w_0) mod M. (Substitute v = v_0 + M v', w = w_0 + M w' to remove the congruence; then this is the classical theory of binary quadratic Diophantine equations of Lagrange and Gauss, and a special case of the Grunewald–Segal decidability of quadratic equations in any number of unknowns. Degenerate F, linear or a product of linear factors, are elementary.)

**Lattice remark.** If T: Z^4 → Q^4, x ↦ (ℓ_1(x), …, ℓ_4(x)) is affine-linear, injective, with integral coefficients, then T(Z^4) = t_0 + Λ with Λ ⊂ Z^4 of finite index M_0. So "y ∈ T(Z^4)" is a congruence condition on y mod M_0, and T is a bijection Z^4 → T(Z^4). We use this to change coordinates freely, carrying a congruence condition along.

## A. Two boundary conics

**Setting.** Assume some c_1 q_1 + c_2 q_2 (c_i ∈ Q, not both 0) equals ℓ_1 ℓ_2 − ℓ_4 with ℓ_1, ℓ_2, ℓ_4 affine-linear over Q and ℓ_1^h, ℓ_2^h, ℓ_4^h linearly independent. Scaling, take ℓ_1, ℓ_2 with integer coefficients; then N(c_1 q_1 + c_2 q_2) = (Nℓ_1 ℓ_2) − Nℓ_4 and replacing ℓ_1 by Nℓ_1 we may assume ℓ_1, ℓ_2, ℓ_4 integral and ℓ_1 ℓ_2 − ℓ_4 ∈ Z q_1 + Z q_2 up to a nonzero integer factor. Choose an integral linear form ℓ_3 completing ℓ_1^h, ℓ_2^h, ℓ_4^h to a basis, and replace one of q_1, q_2 (one with nonzero coefficient) by ℓ_1 ℓ_2 − ℓ_4; the zero set is unchanged. Put u = ℓ_1(x), v = ℓ_2(x), z = ℓ_4(x), w = ℓ_3(x). By the lattice remark, U(Z) is in bijection with

  {(u, v, z, w) ∈ Z^4 : (u, v, z, w) ≡ admissible mod M_0, z = uv, g(u, v, z, w) = 0},

where g is the other quadric rewritten (rational coefficients; clear denominators). Write

  g = α z^2 + c z w + γ w^2 + z(a u + b v + d) + Q_uu u^2 + Q_vv v^2 + Q_uv uv + Q_uw u w + Q_vw v w + ℓ_u u + ℓ_v v + ℓ_w w + e,

and absorb Q_uv uv into d z (since z = uv on U). Put β(z, w) = α z^2 + c z w + γ w^2 and G(u, v, w) = g(u, v, uv, w).

**Geometry of the boundary.** In P^4 the homogenisation of ℓ_1ℓ_2 − ℓ_4 is L_1 L_2 − x_0 L_4, so D ⊂ {x_0 = 0, L_1 L_2 = 0} = C_1 ∪ C_2 with C_i = X ∩ {x_0 = L_i = 0}, plane sections of the other quadric (conics, or lines if degenerate). Their intersection is X ∩ {x_0 = L_1 = L_2 = 0}: on the line {x_0 = u = v = 0} with coordinates (z : w), the other quadric restricts to β(z, w). So C_1 ∩ C_2 = {β = 0} on that line, and "the two crossing points are not real" means: β is a definite binary form.

**Theorem A.** If β is definite, there is an explicit V_0 such that every real solution (u, v, w) of G = 0 has min(|u|, |v|) ≤ V_0. Hence U(Z) ≠ ∅ iff for some integer u_1 with |u_1| ≤ V_0 the binary quadratic equation G(u_1, v, w) = 0 has an admissible integer solution (v, w), or the same with the roles of u and v exchanged; this is decidable.

Proof. Replacing g by −g, assume β positive definite, β(z, w) ≥ κ(z^2 + w^2) with κ > 0 the least eigenvalue (computable lower bound: a rational κ with 0 < κ ≤ min eigenvalue). Let K be the maximum absolute value of the remaining coefficients. From G = 0,

  κ(z^2 + w^2) ≤ |z|(|a||u| + |b||v| + |d|) + K(u^2 + v^2 + |u||w| + |v||w| + |u| + |v| + |w| + 1).

Using |u||w| ≤ (κ/(8K)) w^2 + (2K/κ) u^2, the same for |v||w|, and |w| ≤ (κ/(8K)) w^2 + 2K/κ, the w-terms on the right are at most (3κ/8) w^2 + K'(u^2 + v^2 + 1) with K' computable. Dropping the remaining w^2 on the left and using |u| ≤ u^2 + 1:

  κ z^2 ≤ |z|(|a||u| + |b||v| + |d|) + K''(u^2 + v^2 + 1).

Now z = uv. Let m = min(|u|, |v|), M_1 = max(|u|, |v|). If M_1 < 1 then m < 1. Otherwise divide by M_1^2 (using |a||u| + |b||v| ≤ (|a| + |b|) M_1, |d| ≤ |d| M_1, u^2 + v^2 + 1 ≤ 3 M_1^2):

  κ m^2 ≤ (|a| + |b| + |d|) m + 3K'',

so m ≤ V_0 := ((|a|+|b|+|d|) + sqrt((|a|+|b|+|d|)^2 + 12 κ K''))/(2κ). For an integer point, u = u_1 with |u_1| ≤ V_0 or v = v_1 with |v_1| ≤ V_0. Fixing u = u_1, G(u_1, v, w) is a polynomial of degree ≤ 2 in (v, w) (the only quartic term α u^2 v^2 and cubic terms a u^2 v, b u v^2 become quadratic in v), and the admissibility condition on (u_1, v, u_1 v, w) mod M_0 is a union of residue classes of (v, w) mod M_0. Fixing v = v_1 is symmetric. Finitely many instances of the cited input. ∎

**Remarks.** (1) Intrinsically: u = ℓ_1 has divisor of poles C_2 (div(u) = (fibre over 0) − C_2, since {ℓ_1 = 0} ∩ X ⊃ C_1), and v has poles only along C_1; a sequence of real points leaving every compact set accumulates on D(R), and near a point of C_1(R) \ C_2 the function u is bounded. Definiteness of β says C_1(R) ∩ C_2(R) = ∅, so one of u, v stays bounded. This is the tubular form of Runge's method (Le Fourn); the inequality above makes it explicit and uniform. (2) The fibration u: U → A^1 is a conic bundle with integral base; its fibres are conics in (v, w) with discriminant of the quadratic part Δ(u) = (c u + Q_vw)^2 − 4γ(α u^2 + b u + Q_vv), of leading coefficient c^2 − 4αγ, which is negative exactly when β is definite: for |u| large the fibres are ellipses whose v-width is bounded, which is the same bound seen fibrewise.

**Converse construction (where such combinations come from).** If D contains a conic C defined over Q, spanning a plane Π ⊂ H, then the pencil restricted to Π has the common conic C, so some member Q vanishes on Π; Q lies in the ideal (x_0, L_1) where Π = {x_0 = L_1 = 0}, i.e. Q = L_1 L_2 − x_0 L_4. If Q has rank 4 then L_1, L_2, L_4, x_0 are independent and we are in the setting of A.

## D. Real crossing points, one rational

If β is indefinite with a rational root, replace the fourth coordinate w by w + t z (t ∈ Q; allowed, it only changes the congruence data) so that (z : w) = (0 : 1) is a root: γ = 0. Then G is linear in w:

  w · (c uv + Q_uw u + Q_vw v + ℓ_w) = −P(u, v),  P = α u^2 v^2 + uv(a u + b v + d) + Q_uu u^2 + Q_vv v^2 + ℓ_u u + ℓ_v v + e.

So U(Z) ≠ ∅ iff (i) the curve {c uv + Q_uw u + Q_vw v + ℓ_w = 0 = P} has an admissible integer point (then a whole line of w works; a curve problem of genus 0, decidable), or (ii) there are admissible integers (u, v) with c uv + Q_uw u + Q_vw v + ℓ_w ≠ 0 dividing P(u, v). When c ≠ 0, c(c uv + Q_uw u + Q_vw v + ℓ_w) = (c u + Q_vw)(c v + Q_uw) + e', so (ii) is a divisibility (u + b')(v + a') + e' | P(u, v) after scaling, the shape of Vieta-jumping problems (for α = 0 it is an affine cubic surface u v w + (quadratic) = 0 of Markoff type). We do not know whether this is decidable; Theorem A's size argument fails because both u and v are unbounded along the real crossing point.

## B. Rational singular point at infinity

**Lemma (cone in the pencil).** If P is a singular point of X, some nonzero member Q = λ_1 Q_1 + λ_2 Q_2 of the pencil is singular at P; if P is rational, (λ_1 : λ_2) can be taken rational.

Proof. X is a complete intersection, so X is singular at P iff dQ_1(P), dQ_2(P) are linearly dependent; a dependence λ_1 dQ_1(P) + λ_2 dQ_2(P) = 0 is a linear system with rational coefficients when P is rational. ∎

**Setting.** P = (0 : w_0) ∈ D rational singular, w_0 ∈ Z^4 primitive. Q singular at P: writing Q = c x_0^2 + x_0 ℓ(x) + Q_2(x), singularity at (0, w_0) means ℓ(w_0) = 0 and w_0 ∈ rad(Q_2). Hence the affine q = c + ℓ(x) + Q_2(x) satisfies q(x + s w_0) = q(x). Complete w_0 to a basis of Z^4 (possible since w_0 is primitive) and write x = (y, s) ∈ Z^3 × Z: q = q(y). Let q' be another member of the pencil; it passes through P, so Q'_2(w_0) = 0 and q' = s β(y) + γ(y) with β affine-linear, γ of degree ≤ 2. Thus

  U(Z) ≅ {(y, s) ∈ Z^3 × Z : q(y) = 0, s β(y) + γ(y) = 0}.

**Lines through P.** For y* ∈ Q̄^3, the line {(y*, s)} lies in U iff q(y*) = β(y*) = γ(y*) = 0; its closure is a line of X through P not contained in H. Conversely every line of X through P not in H meets x_0 = 1 and is of this form.

**Theorem B.** If every line of X through P lies in H (over Q̄), then U(Z) ≠ ∅ is decidable.

Proof. By the above, V(q, β, γ) ⊂ A^3 has no Q̄-point, so by the Nullstellensatz there are A, B, C ∈ Z[y] and N ∈ Z_{>0} with A q + B β + C γ = N (computable by Gröbner bases). Let (y, s) ∈ U(Z). If β(y) = 0 then γ(y) = 0, contradicting the identity at y; so β(y) ≠ 0, s = −γ(y)/β(y) and β(y) | γ(y), whence β(y) | N. For each divisor k of N (both signs), the integer points of the plane {β = k} form an affine lattice (empty, or y = y_k + B_k t with t ∈ Z^2); in the parameter t the conditions are q = 0 (degree ≤ 2 in t) and γ ≡ 0 mod k (a union of residue classes of t mod k). Finitely many instances of the cited input. ∎

Remark. For a single A_1 point at infinity the lines of X through P typically meet U, so B covers special configurations (for instance those where D contains all lines through P). When a line through P meets U at a rational y*, it contributes integer points iff y* ∈ Z^3 (then a whole line). For irrational y* we found no finiteness mechanism.

## C. Rational singular point in U

If P ∈ U(Q) is singular and integral, U(Z) ∋ P. In general P = p/m; the lemma gives a rational member q_1' singular at P, and translating, w = m x − p satisfies Q_1(w) = 0 (a homogeneous quaternary form) and ℓ(w) + Q_2(w) = 0 with w ≡ −p mod m. Writing w = t v with v primitive, t ∈ Z \ {0}: t Q_2(v) = −ℓ(v). So U(Z) ≠ ∅ iff some primitive zero v of Q_1 has Q_2(v) | ℓ(v) with quotient t satisfying t v ≡ −p (mod m), or a line of X through P with rational direction gives an admissible point. The real points with |t| ≥ 1 satisfy |Q_2(v)| ≤ |ℓ(v)| ≪ |v|, i.e. v lies within relative distance ≍ |v|^{-2} of the cone over the genus-one boundary curve; the number of integer points of the 3-dimensional cone {Q_1 = 0} of height ≤ T in that region is heuristically unbounded as T grows, so no finiteness follows. This route is closed as a decision procedure.
