# Proofs: Lang's exceptional set of general-type hypersurfaces under the announced hypersurface statement

Convention. "CONDITIONAL" means conditional on the announced statement `BombieriLangHypersurface.lean / FromEquations`, clause `ProjectiveHeights.GeneralOver` with G(g) = ack(19, g+6) (L. Alpöge and coauthor, Dec 2026; statement released without proof). Nothing else announced is used. Varieties are over number fields; Q̄ denotes an algebraic closure.

## 0. What `GeneralOver` says (definition fidelity)

Data: g ∈ N, a number field k = Q(θ), a projective variety V ⊂ P^M_k given by a homogeneous prime ideal, an index b with x_b not identically 0 on V, and indices T = (T_1, …, T_n). Put t_l = x_{T_l}/x_b. The hypotheses are:

- M ≤ g;
- t_1, …, t_n are algebraically independent over Q;
- every ratio x_i/x_b and θ satisfy a nonzero integer polynomial relation with t of size ≤ g (`AlgOfSize g`; size means total degree ≤ g and coefficient sum ≤ 2^g);
- the function field has transcendence degree n and is of general type (`IsGeneralType`).

The conclusion is that for every number field F ⊇ k and every point x ∈ V(F) (a nonzero vector satisfying the ideal), at least one of the following holds:

- (a) x_b = 0;
- (b) `Exceptional (G g)` holds for (x_{T_l}/x_b)_l, that is, H(x_{T_1}/x_b, …, x_{T_n}/x_b) = 0 for some nonzero H ∈ Z[t_1..t_n] of degree ≤ G(g) and coefficient sum ≤ 2^{G(g)};
- (c) logHeight(x) ≤ G(g + [F:Q])·(1 + log|disc F|).

What it does NOT say. It does not locate Lang's locus. It does not say the exceptional points lie on non-general-type subvarieties (that is the separate `Special` clause of BombieriLangHeights.lean, used in PointsOffSpecialSubvarietiesDecidable). It gives no bound on the number of points. The exceptional set does not depend on F, but the height bound does, through [F:Q] and disc F.

The hypotheses are effectively checkable from equations for V, except `IsGeneralType`. Every hypersurface or variety given by equations satisfies the size hypotheses for some explicit g: take b with x_b ≠ 0 on V, a coordinate transcendence basis T, and the minimal polynomials of the other coordinates.

## 1. Result 1: degree ≤ n+1 is never general type (KNOWN)

Let X ⊂ P^n be a reduced irreducible hypersurface of degree d, with normalisation ν: Y → X. X is Gorenstein with ω_X = O_X(d−n−1). For the finite birational map ν, ω_Y = ν^! ω_X = ν^*ω_X ⊗ O_Y(−C), where C is the conductor, an effective Weil divisor class. So O_Y(mK_Y) ⊆ ν^*O_X(m(d−n−1)) as reflexive sheaves, for all m ≥ 1.

Let μ: Ỹ → Y be a resolution. On the normal variety Y, μ_* O(mK_Ỹ) ⊆ O_Y(mK_Y), since a pluricanonical form on Ỹ is a rational pluricanonical form on Y that is regular in codimension one. Hence

P_m(Ỹ) ≤ h^0(Y, ν^*O(m(d−n−1))).

- If d ≤ n, the right side is 0, so κ = −∞.
- If d = n+1, it is at most 1, so κ ≤ 0.

In both cases Ỹ is not of general type. ∎ (Classical; recorded because the topic asks about "smaller degrees with singularities".)

Consequence. One equation f(x_1..x_n) = 0 over Q with f absolutely irreducible defines a variety birational to its projective closure, a hypersurface of degree deg f in P^n. Hence it is of general type only if deg f ≥ n+2. Conversely, a smooth closure with d ≥ n+2 is of general type (K = O(d−n−1) ample). Singular closures with d ≥ n+2 are of general type iff the adjoint conditions leave plurigenera of maximal growth; cones, for example, are not.

## 2. Result 2: the exceptional set E

Let 𝓗_G be the set of nonzero H ∈ Z[t_1..t_n] with deg H ≤ G and Σ|coeff| ≤ 2^G. It is finite: there are at most (2^{G+1}+1)^{binom(G+n,n)} such H. For H ∈ 𝓗_G let H^hom(x) = x_b^{deg H}·H(x_{T}/x_b), a form of degree ≤ G. Then the set of points satisfying (a) or (b) is the set of points of

E = V ∩ ( {x_b = 0} ∪ ⋃_{H ∈ 𝓗_{G(g)}} {H^hom = 0} ),

because for x_b ≠ 0, (b) holds iff some H^hom(x) = 0.

- **Proper.** No H^hom with H ≠ 0 vanishes on V, since t is algebraically independent on V; and x_b ∉ I(V). As V is irreducible, a finite union of proper closed subsets is proper.
- **Computable.** 𝓗_{G(g)} is an explicit finite list, so E is given by explicit equations.
- **Field-independent.** E does not mention F.
- **Coarse.** E contains, for example, every point with x_{T_1}/x_b = p/q for |p| + |q| ≤ 2^{G(g)}, every point with x_{T_1} = x_{T_2}, and so on. Most components of E have nothing to do with Lang's locus.

Each component of E has dimension n − 1, being a component of a hypersurface section of the irreducible n-dimensional V.

## 3. Result 3: potentially dense subvarieties lie in E (CONDITIONAL)

**Theorem 3.** Assume `GeneralOver`. Let V be as in §0, and let W ⊆ V_Q̄ be an irreducible closed subvariety such that W(F') is Zariski dense in W for some number field F' (with W defined over F'). Then W ⊆ E.

*Proof.* Enlarge F' to contain k; density is preserved. Suppose W ⊄ E. Then W(F') \ E is dense in W, so it is infinite if dim W ≥ 1. If dim W = 0 the claim needs only that W is a point of E or not: a single point is not "potentially dense" in the intended sense, so assume dim W ≥ 1.

Every x ∈ W(F') \ E satisfies (c): its log height is at most B = G(g + [F':Q])(1 + log|disc F'|). Fix a representative vector for each point. The projective height is at most the height of any representative, so these points have projective height ≤ B. By Northcott there are only finitely many points of P^M(F') of bounded height. Contradiction. ∎

**Corollary 3.1 (curves of geometric genus ≤ 1).** Every irreducible curve C ⊂ V_Q̄ of geometric genus ≤ 1 lies in E.

*Proof.* Let C̃ be the normalisation, defined over some number field.

- Genus 0: C̃ ≅ P^1 after a finite extension, so it has dense points.
- Genus 1: after a finite extension C̃ is an elliptic curve. Points with x-coordinate in the base field have degree ≤ 2, and there are infinitely many. Only finitely many points of degree ≤ 2 are torsion, since torsion points have canonical height 0 and Northcott applies. So some quadratic extension F' has a point of infinite order, and C̃(F') is infinite, hence dense.

The image in C is dense. Apply Theorem 3. ∎

**Corollary 3.2 (Lang's locus).** Let Exc(V) be the Zariski closure of the union of the images of all non-constant rational maps from connected algebraic groups to V_Q̄ (Lang's definition). Then Exc(V) ⊆ E.

*Proof.* A connected algebraic group over a number field has potentially dense rational points: linear groups in characteristic 0 are unirational, abelian varieties have potentially dense points (Frey–Jarden), and extensions combine these. The image of a dense set under a dominant map to the image is dense. Apply Theorem 3 to each image, then take the closure. ∎

Status. "A field-independent exceptional set contains every potentially dense subvariety" is folklore: it is the reason strong Lang implies geometric Lang. We mark it KNOWN-IMPLICATION. What is new is that the announced E is explicit.

## 4. Result 4: surfaces of general type (CONDITIONAL)

Let dim V = 2. E ∩ V is a curve. Each H^hom has degree ≤ G(g), so by Bézout V ∩ {H^hom = 0} has degree ≤ deg V·G(g), and V ∩ {x_b = 0} has degree deg V. So E has at most deg V·(1 + G(g)·#𝓗_{G(g)}) components, each of degree ≤ deg V·G(g).

By Corollary 3.1, every curve of geometric genus ≤ 1 is one of these components. Hence: **finitely many curves of geometric genus ≤ 1, each of degree ≤ deg V·G(g), at most deg V·(1 + G(g)·#𝓗) of them**, with g computable from the equations.

Unconditional status. For a smooth surface X_d ⊂ P^3:

- c₁² = d(d−4)²;
- c₂ = d(d² − 4d + 6);
- c₁² − c₂ = d(10 − 4d) = −2d(2d−5) < 0 for d ≥ 3.

So Bogomolov's finiteness theorem (which needs c₁² > c₂) never applies. Finiteness of rational and elliptic curves on every smooth surface of degree ≥ 5 in P^3 is stated as open in the literature. It is known only for very general surfaces: no rational curves (Clemens) and no elliptic curves (Xu) for d ≥ 5. Under the announcement it holds for every smooth X_d, d ≥ 5, with an explicit degree bound. Quartics (K3) carry infinitely many rational curves, so d ≥ 5 is sharp. This is a purely geometric consequence of an arithmetic announcement. It can serve as a consistency target: a smooth quintic surface with infinitely many elliptic curves would refute `GeneralOver`. No such surface is known.

## 5. Result 5: computing Lang's locus in dimension ≤ 3 (CONDITIONAL)

Inputs, all classical:

- (i) Geometric irreducible components of an explicit variety are computable (primary decomposition over number fields).
- (ii) General type is decidable in dimension ≤ 2. For a curve, check geometric genus ≥ 2. For a surface, take a resolution S̃ and test whether φ_{|5K|} is birational. Bombieri: for a minimal surface of general type |5K| is birational, plurigenera are birational invariants, and a non-general-type surface has no birational pluricanonical map.
- (iii) For a non-general-type curve or surface W, Exc(W) = W:
  - curves of genus ≤ 1, ruled and rational surfaces: covered by rational or elliptic curves;
  - abelian surfaces: images of themselves;
  - bielliptic, properly elliptic (κ = 1) and Enriques surfaces: elliptic fibrations;
  - K3 surfaces: infinitely many rational curves (Bogomolov–Hassett–Tschinkel, Li–Liedtke, Chen–Gounelas–Liedtke), and infinitely many curves on a surface are Zariski dense.

  The same holds for singular W through a resolution, since Exc is a birational notion up to closure.
- (iv) For a curve of genus ≥ 2, Exc = ∅.

**Theorem 5.** Assume `GeneralOver`. There is an algorithm that, given equations of a projective variety V of general type of dimension ≤ 3 over a number field, outputs equations of Exc(V).

*Algorithm.* Compute E (§2) and its geometric components W_1, …, W_r, each of dimension ≤ dim V − 1 ≤ 2. For each W_i:

- if W_i is not of general type (decided by (ii)), put Exc_i = W_i;
- otherwise compute Exc(W_i) recursively. This is legitimate because W_i is a projective variety of general type over a number field, so `GeneralOver` applies to it with its own explicit g. For curves the recursion ends by (iv).

Output ⋃ Exc_i.

*Correctness.*

- ⊇: an image of a group variety inside W_i is an image inside V, and for non-general-type W_i we have W_i = Exc(W_i) ⊆ Exc(V) by (iii).
- ⊆: by Corollary 3.2 every irreducible image I lies in E, hence in some W_i. If W_i is not of general type, I ⊆ W_i. Otherwise I ⊆ Exc(W_i) by definition.

Closures of finite unions are unions of closures. ∎

Whether V is of general type need not be decided for dim V = 3: it is a promise of the input. It can be decided anyway by the effective birationality bound for threefolds (J. A. Chen–M. Chen: φ_m is birational for m ≥ 57).

**Dimension 4, the exact gap.** The same algorithm works except where a component W_i is a non-general-type threefold. There we need Exc(W_i) = W_i, the geometric converse of Lang's conjecture in dimension 3. This is open; Calabi–Yau threefolds are the critical case, where even existence of rational curves is open in general. So: for dim V = 4, Exc(V) is computable relative to deciding "Exc(W) = W?" for non-general-type threefolds W. In particular it is computable whenever no component of E is a non-general-type threefold that is not visibly uniruled or fibred.

## 6. Result 6: deciding V(F) ≠ ∅ (CONDITIONAL)

Algorithm for V of general type over k and a number field F ⊇ k:

1. Compute E and B = G(g + [F:Q])(1 + log|disc F|).
2. Enumerate the finitely many points of P^M(F) of height ≤ B and keep those on V \ E.
3. Each geometric component W of E that is not defined over F contributes only F-points of W ∩ W^σ for a conjugate W^σ ≠ W. This is a lower-dimensional explicit variety, so recurse on it.
4. Each component W defined over F: if W is of general type, recurse (dimension drops). If not, query the oracle for W(F) ≠ ∅.

Depth ≤ dim V. For dim V = 2 the oracle components are curves of geometric genus ≤ 1, so the oracle is D₂(F), existence of points on plane curves over F. Curves of genus ≥ 2 are handled by the recursion itself: `GeneralOver` with n = 1 has a finite, explicit exceptional set (the points whose coordinate is a root of some H ∈ 𝓗) plus a height bound. No separate Mordell input is used.

The surface case agrees with Result 1 of PointsOffSpecialSubvarietiesDecidable, there derived from the `Special` clause of BombieriLangHeights.lean. Here it uses only the hypersurface file.

## 7. Result 7: smooth forms in 4 and 5 variables

Let Q(N, d) denote nontrivial solvability over Q of a smooth form of degree d in N variables.

- **N = 4, d ≥ 5.** X is a smooth surface of general type, and by §6, Q(4,d) ≤_T D₂(Q) (CONDITIONAL). By TwoUnknownEquationsAndMordellWeilRanks, D₂(Q) ≡_T RANK(Q), conditional on effective Mordell.
- **N = 5, d ≥ 6.** X ⊂ P^4 is a smooth threefold with K_X = O(d−5) ample. By §6, Q(5,d) ≤_T D₂(Q) ⊕ SURF_X, where SURF_X is rational points on the non-general-type surfaces arising as components in the recursion. Structure of these surfaces (PROVED):
  - (a) Grothendieck–Lefschetz: Pic X = Z·H for a smooth hypersurface of dimension ≥ 3. An irreducible surface S ⊂ X is a Cartier divisor, so S ∈ |aH| for some a ≥ 1. Since H^1(P^4, O(a−d)) = 0, the section lifts: **S = X ∩ Y_a scheme-theoretically**, for a form Y_a of degree a. In particular deg S = ad is a multiple of d ≥ 6. X contains no planes, quadric surfaces, cubic scrolls, or any surface of degree < d.
  - (b) S is Gorenstein with ω_S = O_S(d + a − 5), which is ample. If S were normal with canonical singularities, its resolution would be of general type. So a non-general-type S is non-normal or has non-canonical singularities.
  - (c) Cones. Let X = {F(x_0..x_3) + L(x_0..x_3)·B(x_0..x_4) = 0} with L linear, deg F = d, deg B = d−1, and B(p) ≠ 0 at the vertex p = [0:0:0:0:1]. Then X contains the cone S = X ∩ {L = 0} over the plane curve Γ = {F = L = 0}. On S the gradient of X is ∇F + B∇L. At p it equals B(p)∇L ≠ 0. At a point over y ∈ Γ it vanishes iff ∇F(y) = −B·∇L, which forces Γ to be singular at y. Conversely, if Γ is singular at y, then B restricted to the ruling through y is a polynomial of degree d−1 with nonzero leading coefficient, so it has a root and X is singular there. Off the base locus, a general member is smooth by Bertini. So **a smooth X contains cones exactly over smooth plane curves of degree d** (genus ≥ 10). The rational points of the cone are the vertex plus the lines over Γ(Q), and Γ(Q) is finite and computable by the curve case. Cones therefore impose no oracle.
  - (d) What is left: non-normal surfaces, or surfaces with non-canonical non-conical singularities, that are complete intersections X ∩ Y_a and have non-general-type normalisation. These could be rational, ruled over a curve of genus ≤ 1, K3, Enriques, abelian or elliptic. Rational points on such surfaces are not known to be decidable: Brauer–Manin for rational surfaces and K3 surfaces is conjectural. This is the exact gap, and we do not know which of these types actually occur.
- **General N, d ≥ N+1.** Q(N, d) ≤_T SPEC_{≤ N−3}, rational points on non-general-type varieties of dimension ≤ N − 3.
- **Below the line, d ≤ N.** The announcement says nothing (Result 1). For example: N = 4, d = 3, cubic surfaces (decidability open); N = 4, d = 4, K3 (open); N = 5, d = 3, 4, 5 (Fano and Calabi–Yau threefolds, open).

## 8. Result 8: reverse direction and consistency

- **Undecidable families.** Suppose H10(Q), or a sub-family of one-equation instances, is undecidable. By Results 1 and 6 the hard instances must have deg ≤ n+1 in n unknowns, or must sit on the special strata of §7(d) and their analogues. Project undecidability results are over Z, N or O_K, or use log-special or special strata (PointsOffSpecialSubvarietiesDecidable, Result 8; SpecialStrataOfThreeProductAndBilinearSystems). None is a family of general-type varieties over Q. No conflict.
- **Unconditional cases.** `GeneralOver` is consistent with what is known unconditionally:
  - curves of genus ≥ 2 (Faltings; with discriminant, Vojta's inequality for points of bounded degree, with a larger constant);
  - subvarieties of abelian varieties (Faltings): Exc is the Ueno locus, a finite union of translates of abelian subvarieties. These have potentially dense points and lie in E, consistent with Corollary 3.2.
- **No known counterexample.** No variety of general type with a Zariski-dense union of curves of genus ≤ 1 is known. A smooth quintic surface in P^3 with infinitely many elliptic curves would refute the announced statement (§4).

## 9. Self-check

- **Quantifier order.** E depends on (V, b, T, g) only. The height bound depends on F. Theorem 3 uses exactly this: a fixed F' and Northcott over F'.
- **Field of definition.** Components of E may be defined over extensions of k. `GeneralOver` is applied to them over their own field of definition, with θ a primitive element; this is allowed because k is arbitrary in the statement.
- **Effectivity.** G is explicit (an Ackermann value), so B and 𝓗 are explicit. Enumeration of bounded-height points over F is effective.
- **Weakest step.** Reading `IsGeneralType` as classical general type (see README). Next weakest: Result 5 relies on the theorem that every projective K3 surface has infinitely many rational curves, which is cited and not reproved here.
