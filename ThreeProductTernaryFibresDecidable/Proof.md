# Three product constraints with five arguments: ternary fibres and a moving Brauer class

Informal written proof. Not independently audited. Date 2026-12-07. No computation is used.

This note extends the package **FreeThreeProductSystemsDecidable** (cited as [Free]), which decides every H_3
instance whose six arguments are independent (s = 6). Its §6 leaves open the strata s ≤ 5, where fibres over a
coordinate are affine quadrics in three variables and the integral Brauer–Manin obstruction is genuine. We decide
the main sub-stratum with s = 5 by choosing fibres on which the Brauer class is killed at an auxiliary prime.

## 0. Setting

Notation as in [Free] §0–§2: an H_3 instance in normal form is y ∈ Ω (a coset of a full lattice), two equations
φ_j·(a_1b_1, a_2b_2, a_3b_3) = ψ_j, and e = 2 is the only undecided rank. Consider the stratum |S| = 2 with one
linear relation among the arguments, lying among the four arguments x = (a_2, b_2, a_3, b_3) of the second
equation and not degenerate for it:

 (E1) γpq = f(x) = L(x) + c_1, (E2) Q_3(x) = αp + βq + c,

with unknowns (p, q, x) ∈ Ω ⊂ Q⁵ (so x ∈ Q³), Q_3 the restriction of the split form σx_1x_2 − τx_3x_4 to a
hyperplane, assumed nondegenerate (rank 3). The shifts of [Free] §2 apply unchanged (Q_3 nondegenerate).

Facts about Q_3: it is indefinite (signature (2,1) or (1,2), as a hyperplane section of a form of signature
(2,2)) and isotropic over Q (a 3-dimensional subspace meets a 2-dimensional totally isotropic subspace). Let d be its
discriminant and Q_3^∨ the adjoint form.

Define (for α ≠ 0) the **fibre discriminant polynomial**

 h(q) = βq³ + cq² + (αc_1/γ)q + K, K = (α/γ)²·Q_3^∨(L)/4 (normalised so that the next line holds),

and write h(q) = q^j h_1(q) with h_1(0) ≠ 0.

**Theorem.** If α ≠ 0 and h_1 is not a constant times the square of a polynomial, the instance is decidable: one
computes finitely many H_2 instances and finitely many primes ℓ such that the instance is solvable iff one of the
H_2 instances is, or an explicit existential condition over Q_ℓ holds for every such ℓ. The same holds with
(p, α) and (q, β) exchanged. In particular every instance of the stratum with αβ ≠ 0 and Q_3^∨(L) ≠ 0 is decidable
(then h is a cubic with h(0) ≠ 0).

**Inputs.** Q1 (H_2 decidable), Q3 (Ax–Kochen–Ershov), Q4 (Dirichlet, Hensel) of [Free], and:

- Q2'. For a nondegenerate indefinite ternary quadratic form Q over Q and n ≠ 0, X: Q(y) = n, the set X(Q) is dense
 in the projection to the finite adeles of the Brauer–Manin set X(A)^{Br X}. QUOTED: J.-L. Colliot-Thélène, F. Xu,
 Compositio Math. 145 (2009), arXiv:0712.1957 (X is a homogeneous space of Spin(Q), simply connected and
 noncompact at ∞, with connected stabiliser a one-dimensional torus).
- Q5. Br(X)/Br(Q) is 0 if −nd is a square, and Z/2 otherwise, and in the latter case its image in
 Br(X_{Q_r})/Br(Q_r) is nonzero whenever Q_r(√(−nd)) is a field. (The closure of X̄ is a smooth quadric surface with a
 smooth conic at infinity, so Pic X̄ ≅ Z with Galois acting through the character of E = Q(√(−nd)), Br X̄ = 0, and
 Br X/Br Q ≅ H¹(Q, Z(χ_E)), compatibly with restriction to Q_r.) Standard; QUOTED.

## 1. The fibration over q

Parameter q, eliminated p = f(x)/(γq). The fibre is

 G_q(x) = Q_3(x) − (α/(γq))(L(x) + c_1) − βq − c = 0, i.e. Q_3(x − x_0(q)) = κ(q), q²κ(q) = h(q),

with x_0(q) = (α/(2γq))·(Gram)^{-1}L, whose denominators are q and D-units. E := {0} ∪ {roots of h} (h ≢ 0 under
the hypothesis). For q ∉ E the fibre X_q is a smooth ternary quadric, with splitting field E_q = Q(√(−d h(q))).

Let D be as in [Free] §2, enlarged by the primes of d, of the numerator of h(0) and of the leading coefficient of h.

**Lemma 1 (local points away from D).** Let q = gP as in [Free] Lemma B (g a D-unit times D-primes, P ∤ D a prime).
For every prime ℓ ∤ D there is x ∈ X_q(Q_ℓ) with (q, p, x) ℓ-integral.
*Proof.* ℓ ≠ P: Q_3 is unimodular at ℓ, so Q_3(y) = κ (κ ∈ Z_ℓ) has a smooth solution mod ℓ (a nondegenerate
ternary form over F_ℓ is isotropic, and Q_3 = k has ℓ² ± ℓ or ℓ² solutions), lifting to Z_ℓ³; x = y + x_0 is
ℓ-integral and p = f(x)/(γq) is ℓ-integral. ℓ = P: verbatim [Free] §4, Φ_q^elim: γqG_q ≡ −αf (mod P), lift a smooth
zero of f, and P | f(x) follows from the equation. □

**Lemma 2 (both Brauer values at a prime of odd valuation).** Let r ∤ D, r ∤ q, with v_r(h(q)) odd. Then E_q is
ramified at r and, for the generator A_q of Br X_q/Br Q, the map x ↦ inv_r A_q(x) takes both values 0 and 1/2 on
the r-integral points of X_q.
*Proof.* v_r(κ) = v_r(h(q)) is odd. Over Z_r, Q_3 is unimodular and isotropic, so in suitable Z_r-coordinates
y = x − x_0 (an r-integral change) Q_3 = y_1y_2 − d'y_3² with d' a unit, and X_q: y_1y_2 = κ + d'y_3². The class
(y_1, −κd') is a well-defined generator of Br(X_{Q_r})/Br(Q_r) (y_1, y_2 have no common zero since −κ/d' is not a
square, and y_1y_2 ∈ d'·N(E_r)), and by Q5 A_q restricts to it up to a constant. Take y_3 a unit, y_1 any unit and
y_2 = (κ + d'y_3²)/y_1, a unit. Since v_r(−κd') is odd, (y_1, −κd')_r is the Legendre symbol of y_1, which takes
both values. These points are r-integral and p is r-integral. □

**Lemma 3 (choice of an auxiliary prime).** Suppose h_1 is not a constant times a square, and fix g as above. There
are a prime r ∤ Dg and a residue class t_0 + sr mod r², t_0 ≢ 0 mod r, such that v_r(h(gt)) = 1 for every integer
t ≡ t_0 + sr (mod r²).
*Proof.* Write h_1 = c·u·w² with u squarefree, nonconstant, coprime to w, u(0)w(0) ≠ 0. By Schur's theorem
(every nonconstant integer polynomial has roots modulo infinitely many primes), there is a prime r, not dividing D,
g, the discriminant of u, the resultant of u and w, or u(0), such that u(g t) has a root t_0 mod r; t_0 ≢ 0 since
r ∤ u(0), it is a simple root, and w(gt_0) ≢ 0. Then u(g(t_0 + sr)) ≡ u(gt_0) + sr·g u'(gt_0) (mod r²) with
g u'(gt_0) a unit, so a suitable s gives v_r(u) = 1, while v_r(w) = v_r(t) = v_r(c) = 0. Hence v_r(h(gt)) = 1. □

## 2. The decision procedure

**Proposition.** Under the hypothesis of the Theorem, the instance is solvable iff some exceptional fibre {q = θ},
θ ∈ E, is solvable (an H_2 instance, [Free] Lemma A), or U_ℓ ≠ ∅ for every ℓ | D, where U_ℓ is defined as in [Free]
§3 (q-values in Q_ℓ ∖ E over which the fibre has a Q_ℓ-point in Ω_ℓ-position).

*Proof.* Necessity is as in [Free]. Conversely, U_ℓ is open (Hensel, as in [Free]); choose a_ℓ, K_ℓ and g as in
[Free] Lemma B, then r, t_0, s by Lemma 3. By the Chinese remainder theorem and Dirichlet choose a prime
P ∤ Dr, P ∉ numerators of E, with P ≡ a_ℓ/g (mod ℓ^{K_ℓ}) for ℓ | D and P ≡ t_0 + sr (mod r²). Put q = gP.
Then q ∈ U_ℓ for ℓ | D, v_r(h(q)) = 1, and q ∉ E.
- Local points: W_ℓ (ℓ | D) nonempty since q ∈ U_ℓ; W_ℓ (ℓ ∤ D) nonempty by Lemma 1; X_q(R) ≠ ∅ since Q_3 is
 indefinite and κ ≠ 0.
- Brauer–Manin: if −dh(q) is a square there is no condition. Otherwise pick any points in W_ℓ for ℓ ≠ r and in
 X_q(R); by Lemma 2 choose the point in W_r so that Σ_v inv_v A_q = 0. (A_q is integral on the model at almost all
 primes, so the sum is finite; W_ℓ is the integral locus for almost all ℓ.)
- By Q2' there is x ∈ X_q(Q) in ∏ W_ℓ, giving p = f(x)/(γq) and a solution (p, q, x) ∈ Ω.
Decidability of the criterion: Q1 and Q3, exactly as in [Free]. □

This proves the Theorem. For αβ ≠ 0 and Q_3^∨(L) ≠ 0, h is a cubic with h(0) ≠ 0, so j = 0 and h_1 = h is not a
constant times a square (odd degree).

## 3. What is left in this stratum (OPEN)

The method needs the splitting field E_q = Q(√(−dh(q))) to vary with q in a way that produces a prime of odd
valuation outside D and P. It fails exactly when:

- h_1 = c·w² (for example h constant: α ≠ 0, β = c = c_1 = 0, Q_3^∨(L) ≠ 0). If j is even, E_q is the fixed field
 Q(√(−dc)) and the Brauer–Manin condition is a genuine condition on q, presumably expressible by a reciprocity
 condition on P; if j is odd, E_q = Q(√(−dcq)) is ramified only at P and at D, and one must analyse inv_P on the
 P-adic points with P | f(x).
- α = β = 0: then (E2) is a single ternary quadric Q_3(x) = c and the problem is to find x on it with f(x) ∈ γ·pq
 for (p, q) in a coset — a product condition on integral points of a fixed quadric.
- Other s = 5 configurations: the relation involves p or q, or Q̄ restricts with rank 2, or stratum |S| = 3 with a
 relation. Not treated here.

## 4. Sources

- J.-L. Colliot-Thélène, F. Xu, Brauer–Manin obstruction for integral points of homogeneous spaces and
 representation by integral quadratic forms, Compositio Math. 145 (2009), arXiv:0712.1957: Q2' and the structure of
 Br for ternary quadrics. QUOTED, not re-read in full.
- I. Schur (1912): a nonconstant integer polynomial has roots modulo infinitely many primes. Standard.
- J. Ax, S. Kochen; Yu. Ershov (1965): decidability of Q_ℓ. QUOTED.
- The idea of choosing fibres so that the fibre has an auxiliary place where the Brauer class takes both
 values is the standard fibration method (Colliot-Thélène, Skorobogatov, Swinnerton-Dyer; Harari's formal lemma). No
 priority is claimed for the method, only for its application to this stratum.
