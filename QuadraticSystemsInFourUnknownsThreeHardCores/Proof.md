# Quadratic systems in four unknowns: everything except three geometric cores is decidable

Status: written proof, not independently audited. Informal mathematics.

Notation. QS(v): given finitely many q_1, …, q_m ∈ Z[x_1, …, x_v] of degree ≤ 2, decide whether they have a common zero in Z^v. The package QuadraticSystemsInThreeUnknownsAreDecidable proved QS(3) decidable (Theorem A there) and showed that QS(4) contains the problem of rational points on genus-one quartic curves in P^3 (Theorem B there). Here we prove the converse direction up to three explicit geometric problems.

## 0. Inputs (used as cited)

- (S) Siegel 1972; Grunewald–Segal 1981: a single equation of degree ≤ 2 in any number of unknowns is decidable over Z.
- (A3) Theorem A of QuadraticSystemsInThreeUnknownsAreDecidable: QS(3) is decidable. Its curve procedure (plane models by a generic integral projection, Baker–Coates in genus 1, Poulakis in genus 0 with ≥ 3 places at infinity, the elementary procedure in genus 0 with ≤ 2 places) works for a geometrically irreducible affine curve over Q in any A^n; we call it the curve procedure.
- (BC) Baker–Coates 1970 (effective integral points in genus 1); (P) Poulakis 1993 (genus 0, ≥ 3 places at infinity).
- (Th) Thue–Baker: if F ∈ Z[s, t] is a binary form with at least three pairwise non-proportional linear factors over Q̄ and c ∈ Z, the solutions of F(s, t) = c are finite and computable (Baker 1968 for irreducible F; general case e.g. Evertse–Győry, *Unit equations in Diophantine number theory*, used as cited).
- (Pell) For a binary quadratic form q over Z and c ≠ 0, the integer solutions of q(s, t) = c are a computable finite set (q definite, or q a product of two non-proportional rational linear forms), a computable finite union of lines {l = c'} (q = λ l^2), or a computable finite union of orbits under a computable infinite cyclic group of integral automorphs (q indefinite, non-square discriminant). Along an orbit, the residues modulo any fixed integer are purely periodic.
- (Bez) Refined Bezout (Fulton, *Intersection Theory*, Example 12.3.1): if Z_1, …, Z_r are the irreducible components of V_1 ∩ … ∩ V_k ⊂ P^n (V_j pure-dimensional), then Σ deg Z_i ≤ Π deg V_j.
- (Cast) Castelnuovo: an irreducible nondegenerate curve of degree d in P^r has arithmetic genus ≤ π(d, r) = m(m − 1)(r − 1)/2 + mε, where d − 1 = m(r − 1) + ε, 0 ≤ ε < r − 1. For r = 4: π(4) = 0, π(5) = 1, π(6) = 2, π(7) = 3, π(8) = 5. For r = 3: π(3) = 0, π(4) = 1.
- (MinDeg) del Pezzo–Bertini: an irreducible nondegenerate surface of degree 3 in P^4 is the smooth cubic scroll S(1, 2) or the cone over a twisted cubic.
- (dP4) An irreducible surface in P^4 that is a complete intersection of two quadrics is one of: a cone over an irreducible quartic curve in P^3 of arithmetic genus 1 (smooth genus one, or rational with a node or cusp); a non-normal surface, which is a linear projection of a rational normal quartic scroll S(2, 2), S(1, 3) or cone S(0, 4) in P^5 from a point off it; or a normal non-conical surface with at worst rational double points (a del Pezzo surface of degree 4). (Hidaka–Watanabe 1981 for the normal case; Reid, *Nonnormal del Pezzo surfaces*, 1994, for the non-normal case; used as cited.)
- (Sha) If Sha(J/Q)[2^∞] is finite for the Jacobian J of a genus-one curve E over Q, then 2^k-descent plus search decides E(Q) ≠ ∅ and computes generators of J(Q) (standard, used as known).

## 1. Reductions that do not depend on the geometry

Let V = V(q_1, …, q_m) ⊂ A^4_Q. V(Z) is the union of W(Z) over the Q-irreducible components W of V. To decide V(Z) ≠ ∅ it suffices to find, for each W, a Q-closed subset W ⊆ V_W ⊆ V for which V_W(Z) ≠ ∅ is decidable (every point of V_W(Z) is a solution).

**Step 1 (Galois).** If W is not geometrically irreducible, its rational points lie in the intersection of its geometric components, a Q-closed subset of smaller dimension; recurse (as in Theorem A, Step 1).

**Step 2 (span).** Let W be geometrically irreducible and suppose its affine span is a proper affine subspace. The span is defined over Q (it is Galois-stable), so W ⊂ {ℓ = c} with ℓ a primitive integral linear form and c ∈ Q. If c ∉ Z or c ∉ ℓ(Z^4) there are no integer points. Otherwise {ℓ = c} ∩ Z^4 = a + Λ with Λ = ker ℓ ∩ Z^4 of rank 3; choose a basis and substitute x = a + y_1 b_1 + y_2 b_2 + y_3 b_3. The system q_i(x) = 0 becomes a quadratic system in y_1, y_2, y_3, decided by (A3). Its solutions are integer points of V ∩ {ℓ = c} ⊇ W.

**Step 3 (dimensions 4, 3, 0).** dim W = 4: all q_i vanish. dim W = 3: W = V(g) with g of degree ≤ 2 over Q dividing every q_i; decide g = 0 by (S). dim W = 0: finitely many algebraic points; test them.

So it remains to treat geometrically irreducible curves and surfaces W whose affine span is A^4, i.e. whose closure W̄ ⊂ P^4 is nondegenerate.

**Lemma 1 (degree bounds).** Let Q_i be the homogenisations and B = V(Q_1, …, Q_m) ⊂ P^4. (a) W̄ is an irreducible component of B. (b) If dim W = 2, then deg W̄ ≤ 4; if dim W = 1, then deg W̄ ≤ 8.

Proof. (a) An irreducible Z ⊂ B containing W̄ meets A^4 in an irreducible subset of V containing W, so Z ∩ A^4 = W and Z = W̄. (b) Let k = codim W̄ ∈ {2, 3} and let Q'_1, …, Q'_k be general members of the linear system L spanned by the Q_i. On P^4 \ B, L defines a morphism φ and V(Q'_1, …, Q'_k) \ B is the preimage of a general codimension-k linear subspace, so it has codimension ≥ k (char 0, general linear sections). Let Z be a component of V(Q'_1, …, Q'_k) containing W̄. If Z ⊂ B, then Z = W̄ by (a). If not, Z \ B is dense in Z and has dimension ≤ 4 − k = dim W̄, so Z = W̄ ⊂ B, a contradiction. Hence W̄ is a component of V(Q'_1, …, Q'_k), and (Bez) gives deg W̄ ≤ 2^k. ∎

**Corollary 2 (curves).** A nondegenerate curve W̄ has degree 4 ≤ d ≤ 8 and geometric genus ≤ π(d, 4) ≤ 5; genus ≥ 2 forces d ≥ 6. Curves of genus ≤ 1 are decided by the curve procedure (A3). Curves of genus 2 to 5 form the residual class (Σ) below.

## 2. A denominator lemma and a fibre-linear lemma

**Lemma 2 (bounded denominators).** Let Z ⊂ P^N be a projective variety over Q, cone(Z) ⊂ A^{N+1} its affine cone, and L = (L_0, …, L_n): Z^{N+1} → Z^{n+1} an integral linear map whose projective kernel does not meet Z (over Q̄). Then there is a computable N_0 ≥ 1 such that for every primitive integer vector Y ∈ cone(Z), gcd(L_0(Y), …, L_n(Y)) divides N_0.

Proof. The ideal (L_0, …, L_n) + I(Z) has no projective zero, so by the Nullstellensatz it contains a power of every coordinate: Y_j^r = Σ a_{ji} L_i + Σ b_{jk} F_k with F_k ∈ I(Z). Clearing denominators, N_0 Y_j^r = Σ a'_{ji} L_i + Σ b'_{jk} F_k with integral coefficients (one N_0 for all j, computable by Gröbner bases). At Y ∈ cone(Z) the F_k vanish, so g = gcd(L_i(Y)) divides N_0 Y_j^r for every j, hence divides N_0 gcd_j(Y_j^r) = N_0. ∎

**Consequence (integer points through a parametrisation).** Suppose W̄ = L(Z) for such a projection (L an isomorphism allowed), with x_i = L_i(Y)/L_0(Y) the affine coordinates of W, and suppose every rational point of W̄ outside a proper closed subset E ⊂ W̄ is the image of a rational point of Z. Then a point of W(Z) \ E comes from a primitive Y with L_0(Y) | L_i(Y) for all i, hence |L_0(Y)| = gcd(L(Y)) divides N_0. Conversely any integer Y ∈ cone(Z), primitive or not, with L_0(Y) ≠ 0 dividing every L_i(Y), gives a point of W(Z). Hence

  W(Z) \ E ≠ ∅ ⟹ ∃ δ | N_0, ∃ Y ∈ cone(Z) ∩ Z^{N+1} with L_0(Y) = δ and L_i(Y) ≡ 0 (mod δ) for all i ⟹ W(Z) ≠ ∅. (2.1)

E is handled separately (it will always be a curve or finite).

**Lemma 3 (fibre-linear equations).** Given binary forms A, B ∈ Z[s, t], not both zero, δ ≠ 0, a modulus M and a set R ⊂ (Z/M)^4, it is decidable whether there are (s, t, u, v) ∈ Z^4 with (s, t, u, v) mod M ∈ R and u A(s, t) + v B(s, t) = δ.

Proof. Replace M by a multiple of δ and split R into single classes (s_1, t_1, u_1, v_1). Writing u = u_1 + M u', v = v_1 + M v', the equation is solvable in (u', v') iff A(s, t), B(s, t) are not both 0 and

  M · g(s, t) divides δ − u_1 A(s, t) − v_1 B(s, t),  g = gcd(A(s, t), B(s, t)). (★)

In particular g | δ. Let G = gcd(A, B) in Z[s, t] (up to sign), A = G A', B = G B'; if B = 0 take G = A, A' = 1, B' = 0, and symmetrically. Then g = |G(s, t)| · gcd(A'(s, t), B'(s, t)), and A', B' have a nonzero resultant ρ (or one of them is a nonzero constant, then put ρ = that constant).

Write (s, t) = e(s', t') with gcd(s', t') = 1. For coprime (s', t') the gcd of A'(s', t') and B'(s', t') divides ρ. Hence every prime dividing g(s, t) divides e ρ · G(s, t).

Case deg G = 0. Then g | δ forces every prime of e to divide δ when A', B' both have positive degree, and p^k | e implies p^{k·min(deg A', deg B')} | g, so e ranges over a finite computable set (if one form is constant, g divides that constant times a bounded power, same conclusion). For each such e, (★) is a condition on (s', t') modulo M δ ρ e^{deg} (the p-adic valuations of g at primes of δρ are determined by residues modulo a high enough power; primes outside δρ e never divide g). So (★) for (s, t) = e(s', t') with (s', t') coprime is a finite union of residue classes modulo a computable L; a class (σ, τ) mod L contains a coprime pair iff gcd(σ, τ, L) = 1. Finite check.

Case deg G ≥ 1. g | δ forces G(s, t) = d for some d | δ. Factor G = λ Π l_j^{e_j} over Q̄. If G has ≥ 3 non-proportional linear factors, (Th) gives finitely many (s, t); test (★) at each. Otherwise G = λ l^k with l rational (solutions: finitely many lines l(s, t) = c', each an arithmetic family (s, t) = (s_0, t_0) + k(σ, τ)), or G = λ l_1^a l_2^b with l_1, l_2 rational and non-proportional (finitely many (s, t)), or G = λ q^k with q an irreducible rational quadratic form (q(s, t) ∈ a finite set; (Pell)). In every infinite family gcd(s, t) is bounded (on a line l = c', gcd(s, t) | c' times the content of l; on q = c', gcd(s, t)^2 | c'), so as in the previous case the primes that can divide gcd(A'(s, t), B'(s, t)) lie in a fixed finite set and (★) is a periodic condition along the family (linear families: periodic in k; Pell orbits: purely periodic). Test one period of each family. ∎

## 3. Surfaces of degree ≤ 4

By Lemma 1, a nondegenerate surface component has degree 3 or 4 (degree ≤ 2 surfaces span at most a P^3).

### 3.1 Degree 3 (decidable)

By (MinDeg), W̄ is S(1, 2) or a cone over a twisted cubic, and in both cases it has a Q-rational normal form.

*Smooth scroll.* The directrix line is the unique (−1)-curve, hence defined over Q, and every ruling meets it once, so the ruling map W̄ → directrix ≅ P^1_Q is a P^1-bundle P(E) with E a rank-2 bundle on P^1_Q; vector bundles on P^1_Q split (Grothendieck's theorem holds over any field), so E ≅ O(1) ⊕ O(2) over Q, and the hyperplane class is a Q-class. Hence after a change of projective coordinates T ∈ GL_5(Q) the cone over W̄ is {(us, ut, vs^2, vst, vt^2)}. Every rational point lies on a rational ruling, and a primitive integer point of the cone is ±(us, ut, vs^2, vst, vt^2) with gcd(s, t) = gcd(u, v) = 1 (gcd(us, ut) = |u|, gcd(vs^2, vst, vt^2) = |v|). With L = T^{-1} scaled to be integral, Lemma 2 applies with E = ∅, and L_0(Y) = u A(s, t) + v B(s, t) with deg A = 1, deg B = 2. The congruences L_i(Y) ≡ 0 (mod δ) are conditions on (s, t, u, v) mod δ. By (2.1) and Lemma 3, W(Z) ≠ ∅ is decidable.

*Cone over a twisted cubic.* The vertex is the unique singular point, hence rational. The base twisted cubic C is a genus-zero curve over Q carrying the Q-divisor class of a hyperplane section, of degree 3, and the canonical class of degree −2; so it has a Q-divisor class of degree 1, hence a rational point, and C ≅ P^1_Q embedded by O(3). Coordinates: the cone over W̄ is {(w, vs^3, vs^2t, vst^2, vt^3)}, primitive points have gcd(w, v) = 1 and gcd(s, t) = 1 (or v = 0, the vertex). Here L_0 = a w + v K(s, t) with a ∈ Z and K a binary cubic: Lemma 3 with A = a (a constant form; if a = 0, A = 0) and B = K. Decidable.

### 3.2 Degree 4

By Lemma 1, W̄ is a component of V(Q'_1, Q'_2) with Σ deg ≤ 4, so V(Q'_1, Q'_2) = W̄ set-theoretically, the two quadrics have no common component, and the complete intersection has degree 4 = deg W̄; it is generically reduced and Cohen–Macaulay, hence equal to W̄ as a scheme. So W = V(q'_1, q'_2) ⊂ A^4 for two rational combinations of the q_i (Q'_1, Q'_2 can be chosen over Q, general members being Zariski-dense). Apply (dP4).

*(i) Non-normal: projected quartic scrolls (decidable).* W̄ = L(Z) with Z ⊂ P^5 a rational normal quartic scroll and L a projection from a point c ∉ Z, birational onto W̄ and an isomorphism off the double curve E (a line or conic, Q-rational as the non-normal locus). E ∩ A^4 is a curve of genus 0 (or finite): curve procedure. The normal form of Z over Q: for S(1, 3) the directrix is unique and the argument of 3.1 gives the cone {(us, ut, vs^3, vs^2t, vst^2, vt^3)}; for S(2, 2) the ruling base is a genus-zero curve D over Q; if D(Q) = ∅ there are no rational points on Z, so W(Q) ⊂ E; otherwise D ≅ P^1_Q and splitting gives {(us^2, ust, ut^2, vs^2, vst, vt^2)}; for the cone S(0, 4) the base is a rational normal quartic, a genus-zero curve that may be pointless (then the only rational point of Z is the vertex), otherwise ≅ P^1_Q and the cone is {(w, vs^4, …, vt^4)}. In each normal form primitive points are given by coprime parameter pairs as before, Lemma 2 applies to L (its centre c is off Z), and L_0 is u A + v B (scrolls) or a w + v K (cone), with A, B, K binary forms. Lemma 3 decides.

*(ii) Cone over a rational quartic curve (decidable).* The base is a nodal or cuspidal quartic in P^3; its normalisation is a rational normal quartic in P^4 projected from a point off it, and the cone over W̄ is the projection of S(0, 4) from a point off it. The vertex (the unique point of multiplicity 4) is rational. This is the case S(0, 4) of (i), with E the line over the singular point of the base (a line through the vertex, rational): decidable.

*(iii) Cone over a smooth genus-one quartic E_0 ⊂ P^3.* The vertex P is the unique singular point, hence rational.
- P at infinity. Then W is a cylinder: W = C' × A^1 in coordinates adapted to the primitive integral direction v_0 of P. The lattice projection π: Z^4 → Z^4 / Z v_0 ≅ Z^3 maps W(Z) onto C'(Z), where C' = π(W) is an affine curve of genus one, and every integer point of C' lifts (the whole fibre line lies in W and contains lattice points). So W(Z) ≠ ∅ iff C'(Z) ≠ ∅: Baker–Coates via the curve procedure. Decidable.
- P = p/D finite (p ∈ Z^4, D ≥ 1). If D = 1 the vertex is an integer point. Otherwise x ∈ W(Z) iff x − P lies on the cone K over E_0, x ≠ P, iff there is a primitive w ∈ Z^4 with [w] ∈ E_0(Q) and P ∈ Z^4 + Q w. Since w is primitive, p + Dλ w ∈ D Z^4 forces Dλ ∈ Z, so the condition is: p ≡ μ w (mod D) for some μ ∈ Z. Hence

  W(Z) ≠ ∅ ⟺ E_0(Q) contains a point with a primitive representative w satisfying p ∈ Z w + D Z^4. (3.1)

This is the residual class (Γ): rational points on a smooth genus-one quartic curve in P^3 lying in a prescribed set of residue classes of primitive vectors modulo D.

*(iv) Normal, not a cone.* W̄ is a quartic del Pezzo surface with at worst rational double points and W = W̄ minus a hyperplane section. This is the residual class (Δ).

## 4. The decomposition theorem

Define the three problems:

- (Γ) Given two quadratic forms in X_0, …, X_3 cutting a smooth genus-one curve E_0 ⊂ P^3, D ≥ 1 and p ∈ Z^4: is there a primitive w with [w] ∈ E_0(Q) and p ∈ Z w + D Z^4?
- (Σ) Given a geometrically irreducible affine curve C ⊂ A^4 of geometric genus 2 ≤ g ≤ 5 that is a component of a quadratic system: does C have an integer point?
- (Δ) Given q_1, q_2 ∈ Z[x_1, …, x_4] of degree 2 whose projective closure is a normal non-conical complete intersection: does V(q_1, q_2) have an integer point?

**Theorem 1.** There is an algorithm that, given an instance of QS(4), either decides it or produces finitely many instances of (Γ), (Σ), (Δ) such that the given instance is solvable iff it was already found solvable or some produced instance is solvable. So QS(4) ≤_tt (Γ) ⊕ (Σ) ⊕ (Δ). Conversely (Γ) ≤_tt QS(4) and (Δ) ≤_m QS(4); (Σ) reduces to QS(4) for those instances in which the curve is the whole zero set of a quadratic system (in general a point of another component would have to be excluded). Hence QS(4) is decidable if (Γ), (Σ), (Δ) are, and decidability of QS(4) implies that of (Γ), (Δ).

Proof. Sections 1–3 handle every component; the only undecided components are those listed. Converse: (Δ) is literally a subfamily of QS(4). (Γ): the substitution X = D x − p turns the cone condition into the system Q_j(D x − p) = 0 (j = 1, 2), two quadratic equations in four unknowns. If p ∉ D Z^4, then D x − p ≠ 0 for every integer x, and integer solutions x correspond exactly to the points in (3.1) (take X = D x − p, a nonzero integer vector on the cone; its primitive part w satisfies p ≡ −(X/w) w mod D; conversely p + μ' w ∈ D Z^4 with μ' = −μ gives x). So this case is many-one. If p ∈ D Z^4, condition (3.1) reads "E_0(Q) ≠ ∅", which the previous package reduces to QS(4) with four disjunctive queries. So (Γ) is truth-table reducible to QS(4). (Σ): an integer point of the component C is an integer point of the instance; deciding C(Z) ≠ ∅ alone requires excluding points of other components, which are decided or reduced by the algorithm itself. ∎

**Corollary 2 (conditional decidability).** QS(4) is decidable if (a) Sha(J/Q)[2^∞] is finite for the Jacobians J of the genus-one curves that occur, (b) integer points on affine curves of genus 2 to 5 in A^4 are effectively bounded (an effective Siegel theorem in genus ≤ 5; it follows from an effective Mordell theorem, e.g. from an explicit abc conjecture by Elkies' argument, used as cited), and (c) integer points on affine quartic del Pezzo surfaces V(q_1, q_2) ⊂ A^4 are decidable.

Proof of (a) ⇒ (Γ) decidable. Under (a), decide E_0(Q) ≠ ∅; if nonempty compute a point P_0 and generators G_1, …, G_r of J(Q) (plus torsion), so E_0(Q) = {P_0 + n·G}. The condition in (3.1) is a union of residue classes of primitive vectors mod D, i.e. an open-closed subset U of Π_{ℓ | D} E_0(Q_ℓ). The map Z^r → Π J(Q_ℓ) followed by translation by P_0 is continuous for the ℓ-adic topologies, so the set of n landing in U is a union of cosets of a finite-index subgroup of Z^r, computable by reducing modulo a level k at which U is a union of classes and the kernel of reduction is a subgroup of computable index. Test the finitely many cosets. ∎

**Remarks.** (1) Theorem 1 sharpens the picture of the previous package: QS(4) is not only at least as hard as genus-one rational points; it is at most as hard as genus-one rational points with congruence conditions together with two integral-point problems that are classically open (effective Siegel in genus 2 to 5, and integral points on log del Pezzo surfaces of degree 4). (2) Every rational surface that can occur in QS(4) (cubic scrolls, cones over twisted cubics, projected quartic scrolls, cones over rational quartics) is decidable unconditionally, through Lemma 2 and the fibre-linear Lemma 3 (which uses Thue–Baker and Pell). (3) Genus-one curves in four unknowns are decidable (Baker–Coates), so the genus-one difficulty enters QS(4) only through cones with a finite rational vertex, i.e. through rational, not integral, points.

## 5. What was not obtained

- A many-one reduction of genus-one rational points (without congruence) into QS(4). The natural candidate, a cone over E_0 with a non-integral vertex P = p/D, imposes the congruence p ∈ Z w + D Z^4, which no single choice of p, D makes vacuous for all w (the set {μ w mod D} is one projective class). The previous package gives a disjunctive reduction with four queries and a many-one reduction into five unknowns.
- Any unconditional progress on (Σ) or (Δ).
- Five unknowns: components of dimension 3 are now intersections of quadrics in A^5 (quartic threefolds, cubic scrolls), and curves reach genus 17 (degree 16 in P^5); the method extends in principle but was not carried out.
