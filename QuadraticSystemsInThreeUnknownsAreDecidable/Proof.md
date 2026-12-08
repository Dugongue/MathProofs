# Quadratic systems in three unknowns are decidable; four unknowns carry genus-one rational points

Status: written proof, not independently audited. Informal mathematics.

Notation. For v ≥ 1, QS(v) is the problem: given finitely many polynomials q_1, …, q_m ∈ Z[x_1, …, x_v], each of total degree ≤ 2, decide whether they have a common zero in Z^v. (Any number m of equations.) By the standard reduction of every polynomial system to a quadratic one (introduce an unknown for each product), QS(v) is 1-complete for all sufficiently large v. HZ(d, v) denotes the single-equation fragment (degree ≤ d, v unknowns).

## 0. Known inputs (used as cited)

- (S) Siegel 1972; Grunewald–Segal 1981: there is an algorithm deciding whether a single polynomial equation of degree ≤ 2 in any number of unknowns has an integer solution.
- (BC) Baker–Coates 1970: if F ∈ Z[u, v] is absolutely irreducible and the curve F = 0 has geometric genus 1, every integer solution satisfies an explicit bound max(|u|, |v|) ≤ B(F), computable from the degree and height of F.
- (P) Poulakis 1993 ("Points entiers sur les courbes de genre 0", Colloq. Math. 66): if F ∈ Z[u, v] is absolutely irreducible, the curve F = 0 has genus 0 and at least three places at infinity (over Q̄), its integer points satisfy an explicit computable bound. (Used as cited; this is the effective form of Siegel's theorem in genus 0, via Baker's method.)
- Effective algebraic geometry over Q̄: irreducible decomposition, normalization, geometric genus and places at infinity of a curve given by equations over Q are computable.
- Castelnuovo's bound: an irreducible nondegenerate curve of degree d in P^3 has arithmetic genus 0 if d = 3 and ≤ 1 if d = 4. Bezout: if two surfaces in P^3 of degrees a, b have no common component, the sum of the degrees of the components of their intersection is ≤ ab.

## 1. Theorem A. QS(3) is decidable

**Theorem A.** There is an algorithm which, given q_1, …, q_m ∈ Z[x, y, z] of degree ≤ 2, decides whether they have a common integer zero.

Let V = V(q_1, …, q_m) ⊂ A^3 over Q. Compute its decomposition into Q-irreducible components W. V(Z) is the union of the W(Z), so it suffices to decide W(Z) ≠ ∅ for each W.

**Step 1 (non-geometrically-irreducible components).** If W is Q-irreducible but not geometrically irreducible, W = W_1 ∪ … ∪ W_r over Q̄ with the W_i permuted transitively by Galois and r ≥ 2. A rational point of W lies on some W_i, hence on every W_i (apply Galois), hence in W' = W_1 ∩ … ∩ W_r, a Q-closed set of smaller dimension. Replace W by the Q-components of W' and recurse. (Dimension 2: the W_i are planes, see Step 2, and W' is a line or a point. Dimension 1: W' is finite.)

**Step 2 (components of dimension 3 and 2).** dim W = 3 only if all q_i vanish, and then V(Z) = Z^3. If dim W = 2, W is a common component of the surfaces V(q_i) with q_i ≠ 0, so W = V(g) with g ∈ Q̄[x, y, z] irreducible of degree 1 or 2 dividing every nonzero q_i. When W is geometrically irreducible, g can be taken over Q, and W(Z) ≠ ∅ is a single equation of degree ≤ 2: decidable by (S). (A non-Galois-stable irreducible quadric g cannot occur: g and a distinct conjugate would both divide q_i, of degree 2. Non-stable planes are handled by Step 1.)

**Step 3 (dimension 0).** W is a finite set of algebraic points; check which are integral.

**Step 4 (curves: genus bound).** Let C be a 1-dimensional, geometrically irreducible component of V (over Q̄ it is an irreducible component of V, not contained in a 2-dimensional component).

*Lemma 4.1.* The geometric genus of C is ≤ 1, and if the projective closure C̄ ⊂ P^3 is contained in a plane, C has genus 0.

Proof. Pick q_1 ≠ 0 (over Q̄). Case (a): q_1 is irreducible over Q̄ of degree 2. Then S = V(q_1) is an irreducible surface; S is not a component of V, so some q_j does not vanish identically on S, and C ⊂ S ∩ V(q_j). This intersection has pure dimension 1, and C, being a maximal irreducible closed subset of V ⊂ S ∩ V(q_j) of dimension 1, is one of its components. Pass to closures in P^3: the homogenisations Q_1, Q_j define surfaces with no common component (Q_1 is irreducible and q_1 ∤ q_j), so by Bezout deg C̄ ≤ 4. If C̄ lies in a plane H, then C̄ ⊂ H ∩ V(Q_1), a curve of degree 2 (H is not a component of the irreducible quadric), so C̄ is a line or a conic: genus 0. Otherwise C̄ is nondegenerate of degree 3 or 4 (degree ≤ 2 nondegenerate is impossible), and Castelnuovo gives arithmetic genus ≤ 1; the geometric genus is at most the arithmetic genus. Case (b): q_1 is a product of linear forms or has degree ≤ 1. Then C lies in a plane P = V(l); P is not a component of V, so some q_j is not identically zero on P, and C is a component of P ∩ V(q_j), a plane curve of degree ≤ 2: a line or conic, genus 0. ∎

**Step 5 (plane models).** Choose integers a, b such that π(x, y, z) = (x + a z, y + b z) is birational from C onto its image C' and not constant on C (all but finitely many directions qualify; a line C only needs its direction avoided). Then:

- C' = V(F) with F ∈ Z[u, v] absolutely irreducible (C is geometrically irreducible), of the same geometric genus as C.
- π is quasi-finite on C (a fibre is C ∩ a line in the projection direction, finite unless C is that line).
- π maps C(Z) into C'(Z).
- π induces a bijection between places at infinity of C and of C'. Indeed at a place of C at infinity some coordinate has a pole, and for all (a, b) outside finitely many lines the pole order of x + az or y + bz equals the maximal pole order of x, y, z at that place (finitely many places); conversely a pole of u or v forces a pole of x, y or z. Since π is birational, places correspond bijectively.

Hence, if C has genus 1, or genus 0 with ≥ 3 places at infinity, then (BC) resp. (P) gives an explicit bound for C'(Z); C(Z) lies in the finite, computable set of points of C over those integer points of C'. Check them.

**Step 6 (genus 0 with at most two places at infinity: elementary).** Let C̃ be the smooth projective model of C, Σ its set of places at infinity (a Galois-stable set of 1 or 2 geometric points), U = C̃ \ Σ. U is the normalization of C, ν: U → C is finite and birational, and x, y, z ∈ O(U). C has finitely many singular points; list them and test integrality. Any other point P ∈ C(Q) has exactly one preimage in U, which is Galois-fixed, hence in U(Q). So it remains to decide whether some t ∈ U(Q) has ν(t) ∈ Z^3.

*Integrality bound.* O(U) is finite over the image R of Q[x, y, z]. For each f ∈ O(U) choose a monic equation f^n + a_1 f^{n-1} + … + a_n = 0 with a_i ∈ R, lift the a_i to Q[x, y, z] and clear denominators: N f^n + b_1 f^{n-1} + … + b_n = 0 with b_i ∈ Z[x, y, z] and N ∈ Z_{>0}. At a point with x, y, z ∈ Z this is an integer polynomial with leading coefficient N, so by the rational root theorem f(t) ∈ (1/N) Z.  (★)

(i) |Σ| = 1. The place at infinity is Galois-fixed, so C̃ has a rational point and C̃ ≅ P^1_Q, U ≅ A^1, O(U) = Q[t]. By (★) for f = t, t ∈ (1/N) Z, t = s/N. Then x, y, z become polynomials in s with rational coefficients; with D a common denominator, integrality of all three depends only on s mod D. Test s = 0, …, D − 1.

(ii) |Σ| = 2, both places rational. Then U ≅ G_m, O(U) = Q[t, 1/t]. By (★) for f = t and f = 1/t, t and 1/t lie in (1/N)Z, so t ∈ {±r/s : r, s | N}, a finite set. Test it. (Equivalently: Q-split G_m has finitely many integral points.)

(iii) |Σ| = 2, conjugate over a quadratic field Q(√D). If U(Q) = ∅, only singular points remain (already tested). Otherwise C̃ ≅ P^1_Q and Σ is the zero set of an irreducible binary quadratic form, Q-equivalent up to a scalar to X^2 − D Y^2; so U ≅ T = {u^2 − D w^2 = 1}, O(U) = Q[u, w]/(u^2 − D w^2 − 1). By (★), (u, w) = (α/N, β/N) with α, β ∈ Z and α^2 − D β^2 = N^2.
- D < 0: finitely many (α, β); test them.
- D > 0: the solutions of α^2 − D β^2 = N^2 form finitely many computable orbits {(α_j, β_j) · η^k : k ∈ Z} under multiplication by the powers of a fundamental unit η of norm 1 of Z[√D] (classical theory of the generalised Pell equation). x, y, z are polynomials in (α, β) with rational coefficients, common denominator M; their integrality depends only on (α, β) mod M. Multiplication by η is an integer matrix invertible mod M, so along each orbit (α, β) mod M is purely periodic in k. Test one period of each orbit.

Every case terminates, so W(Z) ≠ ∅ is decided for every component, proving Theorem A. ∎

**Remarks.** (1) The algorithm also lists all integer points on the curve components (finitely many explicit points plus explicit polynomial or Pell-orbit families). (2) Nothing beyond genus ≤ 1 is needed: the degree 2 restriction forces every curve component to have genus ≤ 1 (Lemma 4.1). (3) Two unknowns, degree ≤ 3, single equations or systems, is decidable by the same component analysis and is known for single equations (Grechuk, arXiv 2108.08705, Theorems 2.3 and 2.4, combining Baker–Coates and Poulakis); systems reduce to the gcd curve plus finitely many points.

## 2. Theorem B. QS(4) contains rational points on genus-one quartic curves

Let G be the problem: given q_1, q_2 ∈ Z[X_0, …, X_3] homogeneous quadratic forms whose common zero locus C ⊂ P^3 is a smooth curve (hence of genus one), decide whether C(Q) ≠ ∅.

**Theorem B.** (a) G is disjunctively reducible (four queries) to instances of QS(4) with two equations. (b) G is many-one reducible to instances of QS(6) with three equations. (c) Consequently, an algorithm for QS(4) would decide existence of rational points on all genus-one curves of the form C; in particular on every 2-covering Y^2 = g(X, Z) (g a binary quartic with nonzero discriminant).

Proof. (a) A point of C(Q) has a primitive integer representative (X_0, …, X_3), and a primitive vector has an odd coordinate. Conversely an integer zero of q_1, q_2 with some odd coordinate is nonzero, hence a rational point. So C(Q) ≠ ∅ iff for some i ∈ {0, 1, 2, 3} the system q_1 = q_2 = 0, X_i = 2t + 1 has an integer solution. Substituting X_i = 2t + 1 leaves two equations of degree 2 in the four unknowns t and X_j (j ≠ i).

(b) The rational points of C on the plane X_0 = 0 form a computable finite set (C ∩ {X_0 = 0} is a 0-dimensional scheme of degree 4). If one is rational, output a fixed solvable instance. Otherwise C(Q) ≠ ∅ iff the system
  q_1(X) = 0, q_2(X) = 0, X_0 = (2t − 1)(3s − 1)
has an integer solution (six unknowns, three equations, degree 2). If it has one, X_0 ≠ 0 because (2t − 1)(3s − 1) is never 0 over Z, so X is a rational point. Conversely, let X be a primitive representative of a point with X_0 = a ≠ 0, a = ε 2^k b with ε = ±1 and b odd positive. Put 2t − 1 = b and 3s − 1 = δ 2^k with δ = ±1 chosen so that δ 2^k ≡ 2 (mod 3). Then (2t − 1)(3s − 1) = ±a, and replacing X by −X if needed (the forms are homogeneous) gives a solution.

(b') Sharper: G is many-one reducible to instances of QS(5) with three equations. Use the one-unknown gadget X_0 = (2t − 1)(3t − 1). Its right side is never 0 over Z. For every a ≠ 0 some t gives a multiple of a: write |a| = 2^α 3^β m with gcd(m, 6) = 1 and solve 3t ≡ 1 (mod 2^α), 2t ≡ 1 (mod 3^β), 2t ≡ 1 (mod m) by the Chinese remainder theorem; then a | (2t − 1)(3t − 1) = k a with k ≠ 0. Since q_1, q_2 are homogeneous, a point X with X_0 = a can be rescaled to kX, whose first coordinate is (2t − 1)(3t − 1). So, after the finite check on X_0 = 0 as in (b), C(Q) ≠ ∅ iff q_1(X) = q_2(X) = 0, X_0 = (2t − 1)(3t − 1) has an integer solution: five unknowns X_0, …, X_3, t, three equations of degree 2.

(b'') The same gadget gives a single-equation version for 2-coverings: Y^2 = g(X, Z) has a rational point with X ≠ 0 iff Y^2 = g((2t − 1)(3t − 1), Z) has an integer solution (Y, Z, t) (weights: rescale (X, Z, Y) to (kX, kZ, k^2 Y)); the point with X = 0 exists iff the leading coefficient g_4 of Z^4 is a square. So existence of rational points on 2-coverings many-one reduces to single equations of degree 8 in three unknowns.

(c) A 2-covering Y^2 = g(X, Z), g = Σ g_i X^{4−i} Z^i, maps to the intersection of UW = V^2 and Y^2 = g_0 U^2 + g_1 UV + g_2 UW + g_3 VW + g_4 W^2 by (X : Z : Y) ↦ (X^2 : XZ : Z^2 : Y); here (X : Z : Y) is a point of the weighted projective plane P(1, 1, 2). The image is the intersection C of the two quadrics, which is smooth exactly when g has four distinct roots (standard). Rational points correspond bijectively: on C, U = V = W = 0 forces Y = 0, so (U, W) ≠ (0, 0); if U ≠ 0, scale to U = 1, then W = V^2 and the point comes from (1 : V : Y); if U = 0, then V = 0, scale to W = 1, and the point comes from (0 : 1 : Y). ∎

Status of G: no algorithm is known. One exists if the 2-primary part of the Tate–Shafarevich group of the Jacobian is finite (2^k-descent plus point search; standard, used as known). So Theorem B places a recognised open problem inside the four-unknown quadratic fragment, and Theorem A shows the boundary is sharp: QS(3) is decidable.

## 3. Consequences for the fragment dichotomy

- QS(1), QS(2), QS(3) are decidable, so the dichotomy holds there trivially. The least v with QS(v) undecidable, if any, is ≥ 4; the least v with QS(v) 1-complete is finite.
- Deciding QS(4) is at least as hard as deciding rational points on genus-one quartic curves (Theorem B(a)), via a disjunctive reduction; the four-unknown fragment also contains integral points on affine surfaces cut by two quadrics in A^4 and on curves cut by three quadrics in A^4 (projective closures of genus up to 5), where only conditional effective bounds exist.
- Two unknowns: degree ≤ 3 decidable (known, see Remark 3). From degree 4 on, the fragment contains integral points on all plane affine quartics, including smooth ones of genus 3; decidability there would follow from an effective Siegel theorem in genus ≤ 3, and nothing unconditional is known. This is unchanged by the present work.

## 4. Open

1. QS(4), QS(5): decidable? Any reduction in the other direction (QS(4) to genus-one points plus effective Siegel plus integral points on quartic del Pezzo surfaces)?
2. The least v with QS(v) 1-complete.
3. Single cubic equations in three unknowns (contains sums of three cubes): no progress here.
