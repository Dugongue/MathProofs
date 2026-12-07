# Elliptic cones over polynomial rings: proofs

Written proof, not independently audited.

## 0. Setting

k = Q̄ (or C), K = k(z). Fibre dimension of a system over k[z] = dimension of the generic fibre over K of its solution set. Let μ be the least fibre dimension in which Hilbert's tenth problem over k[z] is undecidable. Known: μ ≥ 2 (fibre dimension ≤ 1 is decidable, `UnconditionalPolynomialSectionsOfCurveFamilies`), μ ≤ 11, and μ ≤ 9 conditional on a 2026 preprint of Z.-W. Sun (`ProductsOfPellToriOverPolynomialRings`, `PellExponentialLinksOverPolynomialRings`). The upper bounds come from products of Pell tori, where fibre dimension r carries exactly r free integers. `PellExponentialLinksOverPolynomialRings`, §3.1, states that "each unit of fibre dimension carried by tori contributes at most one free integer" and concludes that the integers of a fibre-dimension-r component are at most r; abelian-variety components are dismissed there because their affine models have finitely many integral points.

This note shows that the conclusion fails off tori: a fibre-dimension-2 component can carry a free abelian group of rank 68 (and of any rank realised by an elliptic curve over K), so counting integers gives no lower bound for μ. It then isolates what does limit such components: at each point of A¹ only a one-dimensional quotient of the group is visible.

## 1. The weighted cone over an elliptic curve

Let E: y² = x³ + a x + b with a, b ∈ k[z], 4a³ + 27b² ≠ 0, and consider the system in unknowns X, Y, Z:

  (C_E)  Y² = X³ + a X Z⁴ + b Z⁶.

Its generic fibre is the affine weighted cone over E, a surface (fibre dimension 2).

**Proposition 1.1.** The map (X, Y, Z) ↦ (X/Z², Y/Z³) is a surjection from {solutions of (C_E) in k[z] with Z ≠ 0} onto E(K) ∖ {O}. Two solutions have the same image iff they differ by (X, Y, Z) ↦ (g²X, g³Y, gZ) for some g ∈ K^* (with both triples polynomial).

*Proof.* Let (x, y) ∈ E(K) ∖ {O}. At a finite place v with v(x) < 0, since v(a), v(b) ≥ 0 the term x³ dominates the right side, so 2v(y) = 3v(x); hence v(x) = −2e_v, v(y) = −3e_v with e_v ≥ 1. Put Z := ∏_v (z − z_v)^{e_v} (over the finitely many such v). Then X := xZ², Y := yZ³ have no poles at finite places, so X, Y, Z ∈ k[z], and (C_E) holds. The fibre statement is immediate. ∎

Solutions with Z = 0 satisfy Y² = X³, i.e. X = h², Y = h³ with h ∈ k[z] (a curve, fibre dimension 1); they can be excluded by a condition such as (z − z_0) | (Z − 1).

**Corollary 1.2 (many integers in fibre dimension 2).** The polynomial points of the two-dimensional component of (C_E) with Z ≠ 0, modulo scaling, are in bijection with E(K) ∖ {O}; E(K) is finitely generated (Lang–Néron), of rank R. For Shioda's curve y² = x³ + z³⁶⁰ + 1 over C(z), R = 68. So **one horizontal component of fibre dimension 2 carries a free abelian group of rank 68.**

*Proof.* Proposition 1.1. Rank 68: T. Shioda, *Some remarks on elliptic curves over function fields*, Astérisque 209 (1992). (The Mordell–Weil group of a curve defined over Q̄(z) is the same over Q̄(z) and C(z), by rigidity of sections.) ∎

So the principle "one fibre dimension, one integer" (`PellExponentialLinksOverPolynomialRings`, §3.1) is a statement about tori only. Affine models of E itself have finitely many polynomial points when E is non-isotrivial (they are hyperbolic curves of fibre dimension 1); the cone is a different component, of dimension 2, and it sees the whole Mordell–Weil group.

## 2. What a single point sees

Polynomial points of the cone carry (P, g): P ∈ E(K) and a scaling polynomial g. An affine model of the cone (any finite set of extra integrality conditions) imposes conditions at finitely many bad points β on finitely many Taylor coefficients at β of (g²X_P, g³Y_P, gZ_P).

Fix generators P_1, …, P_R of E(K) modulo torsion; P = Σ m_i P_i + τ. Let 𝒩 be the Néron model of E over k[[z − β]], with special-fibre identity component 𝒩⁰_β ∈ {elliptic curve, G_m, G_a} and finite component group Φ_β. Replacing the lattice by the finite-index sublattice Λ_β = {m : Σ m_i P_i ∈ 𝒩⁰(k[[z − β]])} (and its cosets):

**Proposition 2.1.** For each J ≥ 1, the J-jet of P at β, as a point of the Greenberg group 𝒩⁰(k[z]/(z − β)^J), depends on m ∈ Λ_β through a homomorphism Λ_β → 𝒩⁰(k[z]/(z − β)^J). This group is an extension of the special fibre 𝒩⁰_β(k) by a unipotent group, hence:
- additive reduction (𝒩⁰_β = G_a): every jet coordinate is a polynomial in finitely many k-linear forms L_{β,1}(m), …, L_{β,J}(m), and the reduction itself (J = 1) is one linear form L_{β,1}(m);
- multiplicative reduction: the reduction is a monomial ∏ γ_i^{m_i} (γ_i ∈ k^*) and higher jets are that monomial times polynomials in linear forms of m;
- good reduction: the reduction is Σ m_i P_i(β) ∈ E_β(k), and higher jets are polynomial in linear forms of m given the reduction.

*Proof.* The Greenberg functor turns 𝒩⁰ ⊗ k[z]/(z − β)^J into a connected commutative algebraic group over k whose kernel to the special fibre is unipotent; in characteristic 0 a connected commutative unipotent group is a vector group, and P ↦ jet is a homomorphism. A homomorphism from Z^R into a vector group is linear; combine with the extension structure. ∎

The jets of the scaling g at the bad points are free and independent (Chinese remainder theorem), and g only rescales the weighted coordinates by a unit power series where g(β) ≠ 0.

**Consequence.** At each bad point the conditions see the reduction of P in a one-dimensional group, plus higher jets. Higher jets are not freely accessible: a condition (z − β)^J | R(X, Y, Z) constrains the coefficient of (z − β)^j only through Taylor expansion, and coefficients of order j involve the jets of order j only linearly, with coefficients given by derivatives of lower-order expressions (triangular structure). In the formal parameter t = −XZ/Y at a point reducing to O, conditions of the form R(z, t) ≡ 0 mod (z − β)^M reach a polynomial condition on the j-th coefficient of t only after the coefficients of order < j have been pinned to finitely many values. We did not turn this observation into a theorem.

**Proposition 2.2 (reductions only: decidable).** If every integrality condition of the model at every bad point depends only on the reduction of the weighted point (X : Y : Z) at that point (and on the scaling), then existence of polynomial points on the cone is decidable.

*Proof.* At an additive point the condition is that L_β(m) lies in a constructible subset of k, i.e. in a finite set or outside a finite set; at a multiplicative point, that ∏ γ_i^{m_i} lies in a finite set or outside it; at a good point, that Σ m_i P_i(β) lies in a finite subset of E_β(k) or outside it. Each such set of m is a finite Boolean combination of cosets of subgroups of Z^R, computable: linear algebra over Q for L_β (the linear relations of finitely many algebraic numbers over Q are computable), Masser's theorem for multiplicative and elliptic relations. Add the finitely many cosets Λ_β, intersect over β, and decide emptiness (Presburger arithmetic). The generators P_i are assumed given; computing them is a separate issue (see §4). ∎

## 3. Consequences for the threshold μ

1. **Killed:** the heuristic that lowering μ below 9 needs an undecidable integer problem in fewer than 9 unknowns. Fibre dimension 2 already carries rank-68 groups. Any lower bound on μ must use visibility, not the number of integers.
2. **Not achieved:** we do not obtain μ < 9. The cone wastes one dimension on the scaling g, and at each point one sees one coordinate of a one-dimensional group. Combining a cone with r Pell tori at a common point (additive for E, ramified for the tori) shows r indices and one linear form L(m): r + 1 integer-valued quantities for fibre dimension r + 2, worse than r tori alone.
3. **The precise open question** produced here: does there exist an elliptic curve E over Q̄(z) (or a finite collection of cones and tori of total fibre dimension < 9) such that the conditions available at the bad points (Proposition 2.1, with the triangular jet structure) define an undecidable family of subsets of Z^R? Ingredients that would suffice: two cones (fibre dimension 4) over curves with many additive places at which the reductions of the generators are rational linear forms one can prescribe, together with the relation "value of the second cone = square of value of the first" at such places, would express every system of quadratic Diophantine equations over Z (squares of linear forms plus linear relations). We do not know curves over C(z) with that much control over reductions of generators; this is where the attempt stops.
4. **The present method's limit**, stated exactly: products of r one-dimensional tori (with any links) are equivalent to r-unknown exponential-polynomial problems with fixed algebraic bases (`ProductsOfPellToriOverPolynomialRings`, Proposition 4; `PellExponentialLinksOverPolynomialRings`, Theorem B and Remark). So within that method μ ≤ ν_exp and nothing better; lowering μ by tori alone requires undecidability of fixed-base exponential-polynomial equations in at most 8 integer unknowns, which we did not find in the literature. (Undecidability results for exponential Diophantine equations in very few unknowns concern variable-base exponentiation; we did not check whether any of them survive with fixed bases.)

## 4. Abelian-scheme factors (status)

- Non-isotrivial elliptic surfaces, affine models: fibre dimension 1 (affine genus-1 curves are hyperbolic), decidable by the unconditional curve result. The brief's seed "integral sections, bounded height ⇒ decidable" is correct and already covered.
- Products E° × C (E° an affine elliptic curve): fibre dimension 2, decidable by the degree principle when C is hyperbolic or G_m, and by the product classification in `RankOneSurfacesOverPolynomialRings` (Theorem 3.1) when C is A¹ or a rank-one torus.
- Affine opens A ∖ D of abelian surfaces (D ample): log general type; decidable under the effective function-field Vojta hypothesis (EV2) of `SurfaceFibresOverPolynomialRings`. Finiteness statements for integral points on such complements over function fields exist in the literature (function-field analogues of Faltings' theorem); we did not check effectivity.
- Weighted cones over E (this note): fibre dimension 2, carry E(K); decidable for reduction-only models (Proposition 2.2); open in general. Computing generators of E(K) over C(z) is itself a question: for rational and K3 elliptic surfaces Mordell–Weil lattices are computable through the Shioda–Tate formula and the Néron–Severi lattice; in general we did not check.

## 5. Weakest steps

1. Corollary 1.2 relies on Shioda's rank-68 example as published (cited, not re-derived); any non-isotrivial E over K with rank ≥ 2 already gives the qualitative statement.
2. The triangular-jet observation in §2 is not a theorem.
3. Proposition 2.2 assumes generators of E(K) are given.

## References

- A. Néron; S. Lang and A. Néron, Rational points of abelian varieties over function fields, Amer. J. Math. 81 (1959).
- T. Shioda, Some remarks on elliptic curves over function fields, Astérisque 209 (1992); T. Shioda, On the Mordell–Weil lattices, Comment. Math. Univ. St. Paul. 39 (1990).
- M. Greenberg, Schemata over local rings, Ann. of Math. 73 (1961).
- D. Masser, Linear relations on algebraic groups (1988).
- J. Denef, Trans. AMS 242 (1978).
- Same repository: `ProductsOfPellToriOverPolynomialRings`, `PellExponentialLinksOverPolynomialRings`, `SurfaceFibresOverPolynomialRings`, `UnconditionalPolynomialSectionsOfCurveFamilies`, `RankOneSurfacesOverPolynomialRings`.
