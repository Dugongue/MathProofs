# Uniform witness counts off the Lang locus

## 0. Setting

U ∈ Z[x, y₁, …, y_m], of total degree ≤ d. Fibre V_x = {U(x, ·) = 0} ⊆ A^m. W_x is the set of integer witnesses of height ≤ 2^{p(n)}, where n is the bit length of x. η_x = max log |coefficient of U(x, ·)| ≤ log‖U‖ + d·log(|x| + 1) = O(n).

Announced statements (December 2026, full proofs not yet public), read from their formal statements:

- **(UBL-Lang)** `UniformBombieriLang...Lang`. Let k be algebraically closed of characteristic 0, N ≤ σ, and K ⊆ k a field of degree ≤ σ over a purely transcendental extension Q(t). Let X ⊆ k^N be cut out by polynomials of degree ≤ σ with coefficients in k. Then the K-points of X are covered by at most B = ack 23 (σ + 1) closed subsets Z ⊆ X. Each Z is irreducible over k, cut out in degree ≤ B, and has no dominant rational map (of any degree) onto a variety of general type with function field ≠ k.
- **(UMC)** `UniformMordellCountSharp.Count`. A smooth projective geometrically integral curve of genus g ≥ 2 over a number field F has at most ack 11 (g + [F:Q] + 5) F-points.
- **(MPC)** `MordellPlaneCurves`. Let G ∈ K[y₁, y₂] be absolutely irreducible of total degree ≤ δ, with geometric genus ≥ 2 and coefficients of absolute log height ≤ η. Then every K-point of G = 0 has absolute log height ≤ A(δ, [K:Q])·(1 + η + log|disc K|) + A′(δ, [K:Q]), with explicit A, A′.

## 1. The uniform count

**Definition.** The Lang locus Exc(V_x) is the union of all positive-dimensional irreducible subvarieties Y ⊆ V_{x, Q̄} that admit no dominant rational map onto a positive-dimensional variety of general type. It contains every rational curve, every curve of genus 1, every torus and every abelian subvariety lying in V_x. It is not claimed to be closed.

**Theorem 1 (PROVED from announced UniformBombieriLang.Lang).** Put σ = max(m, d, 1) and B = ack 23 (σ + 1). For every x ∈ Z:

  V_x(Q) ⊆ P_x ∪ Y_{x,1} ∪ … ∪ Y_{x,r},  #P_x + r ≤ B,

where P_x is a finite set of points and each Y_{x,j} is a positive-dimensional subvariety of V_x, irreducible over Q̄, cut out in degree ≤ B, with Y_{x,j} ⊆ Exc(V_x). In particular

  #( V_x(Q) \ Exc(V_x) ) ≤ B, uniformly in x.

*Proof.* Apply (UBL-Lang) with k = Q̄, t = ∅, K = Q (degree 1 ≤ σ), N = m ≤ σ and X = V_x(Q̄). X is cut out by the single polynomial U(x, ·) of degree ≤ d ≤ σ; if that polynomial is identically zero, X = k^m, which is also allowed. The covering sets of dimension 0 are single points; collect them into P_x. A positive-dimensional covering set Z dominates no positive-dimensional general-type variety, so Z ⊆ Exc(V_x). Points of V_x(Q) outside Exc(V_x) therefore lie in P_x. ∎

The bound depends only on m and d: not on x, not on the field of definition of the pieces, and not on any Mordell–Weil rank (the rank of a Jacobian, which can grow with x, never enters). The same holds for (UMC).

**Corollary 2 (integral points; PROVED from announced statements).** Every positive-dimensional component of Z_x (the Zariski closure of V_x(Z)) lies in Exc(V_x), by the companion result that such components dominate no general-type variety (*EssentialFibresUnderLangVojta*, Theorem 4(ii)). So

  V_x(Z) = (integral points on positive-dimensional components of Z_x) ∪ (isolated integral points),

and at most B of the isolated integral points lie off Exc(V_x).

**Corollary 3 (counting is carried by the special part).** For every representation U and every x,

  0 ≤ #W_x − #(W_x ∩ Exc(V_x)) ≤ B.

So any witness-count function x ↦ #W_x (the #P-type function of the representation) equals the count on the Lang locus, up to a bounded additive error. The error is bounded but not zero, so parity (⊕P-type) and exact-count information are *not* determined by the special part: this corollary says nothing about ⊕P, SPP or GapP.

**Remark (effective Bombieri–Lang is not polynomial).** The announced effective form (`BombieriLangWith`, G = ack 17 (· + 5)) bounds the heights of points outside an exceptional hypersurface by G(g + [F:Q]). Its parameter g must dominate the bit size of the coefficients, which is Θ(n) here. So the height bound is Ackermannian in n and gives no polynomial witness bound in dimension ≥ 2. Only curves get a polynomial bound, from (MPC):

## 2. Two unknowns: general-type witnesses are few and short

**Theorem 4 (PROVED from announced MordellPlaneCurves and UniformMordellCountSharp, plus classical height inequalities).** Let m = 2. There are constants B₂ = B₂(d) and A = A(U) such that for every x, the set of integer points of V_x lying on an irreducible-over-Q̄ component of geometric genus ≥ 2 has at most B₂ elements, each of bit length ≤ A·(n + 1).

*Proof.* Factor U(x, ·) over Q̄ into at most d irreducible components.

- **Component C defined over Q.** Its primitive integer equation f has log height ≤ η_x + O(d), by Gelfond's inequality for factors (KNOWN). Apply (MPC) with K = Q (disc = 1, δ = d): every rational point has log height ≤ A(d, 1)(1 + η_x + O(d)) + A′ = O(n). Count: rational points of C outside its ≤ (d−1)(d−2)/2 singular points inject into the normalization, which has at most ack 11 (g + 6) rational points by (UMC), with g ≤ (d−1)(d−2)/2.
- **Component C not defined over Q.** A rational point is Galois-fixed, so it lies on C ∩ C^τ for a conjugate C^τ ≠ C. That is at most d² points by Bézout. Let h ∈ Z[y₁, y₂] be the squarefree Q-irreducible factor whose Q̄-components are C and its conjugates. Such a point is a singular point of h = 0, so it is a common zero of h and ∂h/∂y_i. After possibly swapping y₁ and y₂, h and ∂h/∂y₂ have no common factor, so R(y₁) = Res_{y₂}(h, ∂h/∂y₂) is a nonzero integer polynomial of degree ≤ d², with log-coefficients O(d·η_x + d log d). The y₁-coordinate is an integer root of R, so it divides the lowest nonzero coefficient, and its log is O(n). Given y₁, the coordinate y₂ is an integer root of h(y₁, ·) ≠ 0, or else h(y₁, ·) ≡ 0, which means y₁ = c is a vertical line component. That has genus 0 and is not of the kind counted. Either way the log of y₂ is O(n).

Summing over ≤ d components gives B₂(d). ∎

**Reading.** In two unknowns, every witness living on a general-type component is short (O(n) bits) and comes from a set of bounded size. Long witnesses, of exponential or larger height, can only live on genus 0 or genus 1 components (Pell-type conics, elliptic curves). Any super-polynomial witness requirement, or any growth of the witness count, comes from those components.

This does not place any set in P: deciding whether one of the B₂ short points exists is still a search over 2^{O(n)} candidates.

## 3. The generic fibre over the x-line is unconstrained

Closing up the witness pairs over the whole x-line ("type (c)") does not inherit the constraint either.

**Proposition 5 (PROVED, elementary).** Let U(x, a, b) = b² − a⁵ − a² − x. Then:
(i) The total space X_U = {U = 0} ≅ A²_{(a,b)}, which has Zariski-dense integral points. So the closure of all witness pairs is the whole total space.
(ii) For all but finitely many x the fibre is a smooth affine genus-2 curve, so the generic fibre is of general type.
(iii) The family is not isotrivial.
(iv) All integer witnesses of every x have bit length O(n), by Theorem 4.

*Proof of (iii).* The branch points of the fibre over x are ∞ and the five roots of a⁵ + a² + x. As x → 0, exactly two of them collide (at a = 0); the other four (∞ and the three cube roots of −1) stay distinct. If the family were isotrivial, there would be Möbius maps g_x carrying the configuration to a fixed configuration of 6 distinct points. Then g_x is determined by, and converges with, the images of three of the four distinct limit points. So g_x converges in PGL₂, and the two colliding points would have to collide in the fixed configuration too. Contradiction. ∎

So general-type generic fibres, even non-isotrivial ones, coexist with Zariski-dense witness pairs and polynomial-height witnesses. The constraint from Lang–Vojta acts on the total space (here A², which is special) and not on the fibres. The represented set is the value set {b² − a⁵ − a²} of an integer polynomial in two variables. Its complexity is not determined here.

## 4. Status

| # | Statement | Status |
|---|---|---|
| 1 | V_x(Q) off the Lang locus has ≤ ack 23 (max(m,d,1)+1) points, uniformly in x, rank-free | PROVED from announced UniformBombieriLang.Lang |
| 2 | positive-dimensional components of Z_x lie in the Lang locus; ≤ B isolated integral points off it | PROVED from announced statements |
| 3 | #W_x = #(W_x ∩ Lang locus) + O(1) | PROVED from announced statements; says nothing on parity |
| – | effective BL heights are Ackermannian in n | observation from the formal statement |
| 4 | m = 2: witnesses on genus ≥ 2 components are ≤ B₂(d) in number and O(n) bits long | PROVED from announced MordellPlaneCurves, UniformMordellCountSharp |
| 5 | type (c) generic fibre can be general type, non-isotrivial, with dense witness pairs | PROVED (elementary) |

Weakest step: Theorem 1 relies on reading the quantifier structure of (UBL-Lang): K is taken as the intermediate field Q over Q(∅) and the coefficients of X lie in k = Q̄. In Theorem 4, the height bound for the absolutely irreducible factor (Gelfond) and the resultant bound are classical but were applied without explicit constants.

Not checked: whether Exc(V_x) is Zariski closed; whether the genus of each fibre component can be decided in polynomial time.
