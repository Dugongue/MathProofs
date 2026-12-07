# Two products cannot cut out N: the case of one genuine equation with independent factors

Informal written proof. Not independently audited. Date 2026-12-07. Elementary; no computation is used.

## 0. The question

H-systems: integer unknowns y, linear equations over Z, and product constraints l·l' = l'' with integer affine
forms. Let τ_+ be the least number of product constraints in an H-system whose projection to one unknown u is
exactly N = {0, 1, 2, …}. Earlier packages showed 2 ≤ τ_+ ≤ 3 (MultiplicativeComplexityThresholds, Lemma 0.5;
the upper bound is Gauss's u = a² + b² + c² + c). With two products the instance has an exact rank e ∈ {0,1,2}
(number of independent genuine equations on the two product values):
- e = 0 (both product values free, straight-line): impossible (ProductThresholdSignSavings, Proposition B).
- e = 2: impossible (CubicFormsNeedFourProducts, §4).
- e = 1: open. This note settles it when the four factors are linearly independent.

**Normal form for e = 1.** Eliminating the linear equations, the instance becomes: a lattice coset Λ ⊂ Z^m, affine
forms l_1, l_1', l_2, l_2', ψ, L with rational coefficients, rationals α, β, γ_1, γ_2, and

 S = { L(y) + γ_1 l_1l_1'(y) + γ_2 l_2l_2'(y) : y ∈ Λ, α l_1l_1'(y) + β l_2l_2'(y) = ψ(y) }.

The question is whether S = N is possible.

**Property (★).** A set S ⊂ Z has (★) if S contains a negative integer or has natural density 0.
(★) is preserved by finite unions, and N fails (★). So it suffices to prove (★) for each piece of a finite
decomposition.

**Theorem.** If the linear parts of l_1, l_1', l_2, l_2' are linearly independent, then S has (★); in particular
S ≠ N. Hence any two-product system defining N needs a genuine equation whose four factors are linearly dependent
(for example a sum or difference of two squares, or two products sharing a factor).

## 1. Splitting off the free directions

Let r = 4 be the rank of the four linear parts. Choose rational coordinates y = (w, z), w ∈ Q^4, z ∈ Q^{m−4}, with the
four forms depending only on w. Write ψ = ψ_w(w) + ψ_z(z), L = L_w(w) + L_z(z) (constants put into the w-parts),
and F = α l_1l_1' + β l_2l_2' − ψ. Over each w the fibre of Λ is a coset of the fixed lattice Λ_z = Λ ∩ (z-space),
and the set of w with non-empty fibre is a lattice coset Λ_w.

**Case 1: ψ_z and L_z are linearly independent on Λ_z.** For a fixed w with a solution, (ψ_z, L_z) maps the fibre onto
a coset of a rank-2 lattice in Q²; fixing ψ_z leaves L_z ranging over a two-sided arithmetic progression. So S
contains negative integers (or is empty).

**Case 2: L_z = κψ_z with ψ_z ≠ 0.** On solutions, ψ_z(z) = α l_1l_1' + β l_2l_2' − ψ_w(w), so

 P = L_w(w) + κ(α l_1l_1' + β l_2l_2' − ψ_w(w)) + γ_1 l_1l_1' + γ_2 l_2l_2',

a function of w alone, and the solvability in z is a congruence condition on w. So S is a finite union of images of
lattice cosets under a quadratic polynomial whose quadratic part is a combination of two products. Each product of
two linear forms has signature (1,1), so the quadratic part has positive index ≤ 2. The proof of Proposition B of
ProductThresholdSignSavings then gives: the image is unbounded below (contains negatives) or it is the value set
of a positive definite form of rank ≤ 2 up to an affine change, which has density 0 (Bernays–Landau). (★).

**Case 3: ψ_z = 0, L_z ≠ 0.** z is free on the solution set and L_z is unbounded both ways. (★).

**Case 4: ψ_z = 0 = L_z.** Then z plays no role, and we are reduced to w in a lattice coset of Q^4.

## 2. The four-variable core, αβ ≠ 0

Use w = (a, a', b, b') := (l_1, l_1', l_2, l_2') as coordinates (an invertible rational change; Λ_w stays a lattice
coset). Complete the products: α a a' − ψ_a a − ψ_{a'} a' = α(a − ψ_{a'}/α)(a' − ψ_a/α) − const, and the same for
b, b'. After this rational translation (renaming the shifted coordinates a, a', b, b'):

 F = α a a' + β b b' − c_0,

and P = L + γ_1 aa' + γ_2 bb' with a new affine L. On F = 0 replace γ_1 aa' by (γ_1/α)(c_0 − β bb'):

 P = δ bb' + L(a, a', b, b') + const, δ = γ_2 − γ_1β/α.

Coordinates of points of Λ_w have bounded denominators; let N be a common multiple making the vectors below lattice
vectors. At a point p = (a, a', b, b') of Z_Q := Λ_w ∩ {F = 0} consider the four directions

 v_1 = N(0, βb', −αa, 0), v_2 = N(βb, 0, 0, −αa'), v_3 = N(0, βb, 0, −αa), v_4 = N(βb', 0, −αa', 0).

Each v_i lies in Λ_w − Λ_w and satisfies q(v_i) = 0 (q = αaa' + βbb' as a quadratic form; each v_i has a zero in
each product pair) and ∇F(p)·v_i = 0. Hence the whole line p + Zv_i lies in Z_Q. Along it, the quadratic part of P
is δ·(v_i)_3(v_i)_4 = 0, so P is affine in t with slope E_i(p) = ∇P(p)·v_i. **If S has no negatives, every
E_i vanishes at every point of Z_Q.** With ∇P = (L_a, L_{a'}, L_b + δb', L_{b'} + δb):

 E_1/N = βL_{a'}b' − αL_b a − αδ ab',  E_2/N = βL_a b − αL_{b'}a' − αδ a'b,
 E_3/N = βL_{a'}b − αL_{b'}a − αδ ab,  E_4/N = βL_a b' − αL_b a' − αδ a'b'.

Moving p along v_1 (a, b' fixed; a' += tNβb', b −= tNαa) changes E_3 by −tN²αa(βL_{a'} − αδa), and changes E_4 by
−tN²αβ b'(L_b + δb'). Moving along v_3 (a, b fixed; a' += tNβb, b' −= tNαa) changes E_2 by −tN²αβ b(L_{b'} + δb).
All must vanish, so at every point of Z_Q:

 (i) a(βL_{a'} − αδa) = 0, (ii) b'(L_b + δb') = 0, (iii) b(L_{b'} + δb) = 0.

**Subcase δ ≠ 0.** By (i)–(iii), a, b, b' take at most two values each on Z_Q. Then αaa' = c_0 − βbb' takes finitely
many values, so a' is determined when a ≠ 0. On points with a = 0 the vector N(0,1,0,0) is a valid direction (q = 0,
∇F·v = αa = 0) and P has slope N·L_{a'}, which must vanish; so P does not depend on a' there. In both cases P takes
finitely many values on Z_Q. Density 0.

**Subcase δ = 0.** Now P = L is affine. Repeating the computation with δ = 0, (i) reads aL_{a'} = 0 on Z_Q. If some
point has a ≠ 0 then L_{a'} = 0; if every point has a = 0, the direction N(0,1,0,0) again forces L_{a'} = 0. By the
conditions (ii), (iii) and a'L_a = 0 (move along v_4, which changes E_2 by −tN²αβ a'L_a), each coefficient of L vanishes by the same dichotomy (a nonzero coordinate somewhere, or the coordinate direction N e_i is admissible because the matching coordinate is 0 everywhere).
So P is constant on Z_Q. Density 0.

## 3. The four-variable core, exactly one of α, β zero

Say α = 0, β ≠ 0 (if α = β = 0 the constraint is linear and we are in the straight-line case, Proposition B).
Shift b, b' to remove ψ_b, ψ_{b'}: the constraint is β bb' = ψ_a a + ψ_{a'} a' + c, and P = γ_1 aa' + L + γ_2 bb',
where γ_2 bb' can be replaced via the constraint, so P = γ aa' + L(a, a', b, b') + const.

- *ψ_a = ψ_{a'} = 0.* (a, a') runs over a full 2-dimensional coset independently of (b, b'). If γ ≠ 0, the product
 aa' (a large positive, a' large negative, along the coset) makes P unbounded below. If γ = 0 the linear terms in a,
 a' must vanish, P depends on (b, b') with βbb' = c: finitely many points if c ≠ 0; if c = 0, one of b, b' is 0 and
 the other is free, and P is affine in it, hence constant or unbounded below. (★).
- *(ψ_a, ψ_{a'}) ≠ 0, say ψ_{a'} ≠ 0.* Solve a' = (βbb' + c − ψ_a a)/ψ_{a'} (a congruence condition on (a, b, b')):
 P = −(γψ_a/ψ_{a'}) a² + (γβ/ψ_{a'}) a b b' + (terms of degree ≤ 2 without the product abb').
 *If γ = 0,* P = L is affine. The direction N(ψ_{a'}, −ψ_a, 0, 0) preserves the constraint and P has constant
 slope N(L_aψ_{a'} − L_{a'}ψ_a) along it, which must vanish. So L_a a + L_{a'} a' = κ(ψ_a a + ψ_{a'} a') = κ(βbb' − c)
 on solutions, and P = κβ bb' + L_b b + L_{b'} b' + const. The pairs (b, b') that occur form a finite union of
 2-dimensional lattice cosets (solvability in (a, a') is a congruence condition), so this is the straight-line
 one-product case: (★) by Proposition B.
 *If γ ≠ 0:* if b' = 0 on all solutions, then ψ_a a + ψ_{a'} a' = −c is a line, b is free and P is affine in b, so
 L_b = 0 or P is unbounded below; then P is a quadratic polynomial in one parameter along the line (leading
 coefficient < 0: unbounded below; > 0: O(√X) values up to X; = 0: affine). (★). Otherwise fix b' ≠ 0 in a residue
 class admitted by the congruence. With b' fixed, (a, b) ranges over
 a 2-dimensional lattice coset and P is quadratic in (a, b) with quadratic part −(γψ_a/ψ_{a'})a² + (γβb'/ψ_{a'})ab,
 whose discriminant (γβb'/ψ_{a'})² is > 0. An indefinite binary quadratic part on a 2-dimensional lattice coset
 is unbounded below. (★).

## 4. Conclusion and what remains

Combining §1–§3: for e = 1 with independent factors, S has (★), so S ≠ N. Together with e = 0 and e = 2, two
products define N only if the single genuine equation is of the degenerate shapes with rank(l_1, l_1', l_2, l_2') ≤ 3:

- squares and shared factors: l_1 = l_1' or l_2 = l_2' (e.g. a² + βbb' = ψ, a² − db² = ψ, a² + b² = ψ),
- l_1 = l_2 (a(αa' + βb') = ψ, which becomes a single product after the substitution a'' = αa' + βb', and
 is covered by the one-product classification),
- other rank-3 or rank-2 configurations.

The rank-≤3 cases are where definite or Pell-type genuine equations live, and the line-sweeping argument of §2 does
not apply: through a point of a² + b² = n there are no rational lines. This is the remaining open case for τ_+ = 2.
