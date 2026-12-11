# Repaired Manin statement in index one: reductions, the cubic-surface exponent, and the literature status

## 0. Setting and definitions

Let n ≥ 2, 1 ≤ d ≤ n, and let F ∈ ℚ[x_0,…,x_n] be homogeneous of degree d, with X = V(F) ⊂ P^n smooth (Jacobian criterion over ℂ). Write e = n+1−d. For a finite set Gs of homogeneous forms put U = X ∖ V(∏_{g∈Gs} g), and

N_U(B) = #{P ∈ U(ℚ) : H(P)^e ≤ B},

where H is the max-norm height of a primitive integer representative. This is countFn F Gs e B of the Left to Solve file `wp-manin-conjecture`: the file counts primitive vectors and divides by 2.

**Density hypothesis (D).** Every homogeneous G ∈ ℚ[x] that vanishes at all primitive integer zeros of F vanishes on X(ℂ).

**RM-weak(X).** There exist a finite Gs with U(ℚ) ≠ ∅, an integer k ≥ 0 and a real c > 0 with N_U(B) ~ c·B·(log B)^k. Here k = ρ−1 is truncated in ℕ, and ρ is free.

**RM-strict(X).** The same, with k = ρ(X) − 1 and ρ(X) = rank Pic(X) over ℚ.

**Admissible.** A finite Gs is *admissible* for X if U(ℚ) ≠ ∅ and N_U(B) ~ c B (log B)^k for some c > 0 and k ≥ 0.

**Index one.** This means d = n, so e = 1 and the anticanonical height is the naive height H. This document covers index one, with n ≥ 3. The cases d = n ≤ 2 are a line (n = d = 1, excluded by n ≥ 2) and a plane conic (n = d = 2), which is classical.

Smooth hypersurfaces in P^n with n ≥ 2 are geometrically irreducible: two components would meet, and every point of the intersection would be singular.

## 1. Index one, every n ≥ 3

**Theorem 1.** Let n ≥ 3, d = n, and X smooth.

(a) e = 1. By adjunction, K_X = O_X(d−n−1) = O_X(−1).

(b) If Gs is admissible for X, then no line ℓ ⊂ X defined over ℚ has ℓ(ℚ) ∩ U(ℚ) ≠ ∅.

(c) The union Λ ⊂ X of all lines of X_ℂ is a proper closed subset of X defined over ℚ.

(d) Assume (D). Then there is a single form g with U_Λ := X ∖ V(g) ⊂ X ∖ Λ and U_Λ(ℚ) ≠ ∅. Hence the accumulating lines can always be removed with a finite Gs, and requiring Gs finite never blocks RM through lines.

(e) If n ≥ 4, then Pic(X_ℂ) = ℤ·O(1), so ρ(X) = 1, and RM-strict(X) reads N_U(B) ~ cB.

*Proof.*

(a) Adjunction: K_X = (K_{P^n} + X)|_X = O(−n−1+d)|_X.

(b) Let ℓ be a rational line with a rational point in U. Then ℓ ∩ U is a nonempty open subset of ℓ ≅ P^1, so ℓ(ℚ) ∖ U(ℚ) is finite. Choose independent a, b ∈ ℤ^{n+1} spanning ℓ, and put M = max|a_i| + max|b_i|.
- For primitive (s,t) ∈ ℤ², the vector sa + tb is nonzero. Its primitive reduction has max-norm at most M·max(|s|,|t|).
- Distinct points (s:t) give distinct points of ℓ.
- The number of primitive (s,t) modulo ± with max(|s|,|t|) ≤ T is (4/ζ(2))T² + O(T log T).

Hence #{P ∈ ℓ(ℚ) : H(P) ≤ B} ≥ (4/ζ(2))(B/M)² − O(B log B). Since e = 1, N_U(B) ≫ B², which contradicts N_U(B) ~ cB(log B)^k = o(B²).

(c) Let F(X) be the Fano scheme of lines (projective over ℚ) and I ⊂ F(X) × X the incidence correspondence. Then Λ is the image of the proper map I → X, so it is closed and defined over ℚ. Suppose Λ = X. Then lines cover X_ℂ, and lines through a general point form a dominating family of rational curves. In characteristic 0, the member through a very general point is free (Kollár, *Rational Curves on Algebraic Varieties*, II.3.11): for f: P^1 ≅ ℓ ↪ X, f*T_X ≅ ⊕ O(a_i) with all a_i ≥ 0. The nonzero map T_{P^1} = O(2) → f*T_X forces some a_i ≥ 2, so −K_X·ℓ = Σ a_i ≥ 2. But −K_X·ℓ = O(1)·ℓ = 1, a contradiction. So Λ ≠ X.

(d) X is irreducible and Λ ⊊ X is closed and defined over ℚ. So the homogeneous ideal of Λ over ℚ contains a form g not in the ideal of X. If g vanished at every rational point of X, then (D) would make g vanish on X(ℂ), which is false. So U_Λ(ℚ) ≠ ∅. (A line ℓ not defined over ℚ has at most one rational point, since ℓ(ℚ) ⊂ ℓ ∩ ℓ^σ for some σ with ℓ^σ ≠ ℓ. This is used in §2.)

(e) Grothendieck–Lefschetz: for a smooth hypersurface of dimension ≥ 3, restriction Pic(P^n) → Pic(X) is an isomorphism. ∎

**Remark (no group or fibration structure).** For n ≥ 4 and d = n ≥ 4, three standard routes to Manin's conjecture are closed.
- **Harmonic analysis.** Aut(X) is finite (Matsumura–Monsky, d ≥ 3 and (n,d) ≠ (3,4)), so X is not an equivariant compactification of any positive-dimensional group.
- **Fibrations.** ρ = 1, so X has no nonconstant morphism to a variety of smaller positive dimension. The pull-back of an ample class would be a nonzero nef, non-big class, but every nonzero effective class is a positive multiple of H. So the fibration method has no fibration to use.
- **Universal torsors.** Pic = ℤH, so the universal torsor is the punctured affine cone over X. Counting on it is counting primitive integer zeros of F with |v| ≤ B, which is the original problem.

The only remaining tool is therefore the circle method for one form of degree d in d+1 variables. Every known circle-method asymptotic needs far more variables:
- Birch needs n+1 > 2^d(d−1); for d = n ≥ 2, n+1 ≤ (n−1)2^n.
- Marmon–Vishe needs ≥ 30 variables for quartics; here there are 5.
- Browning–Prendiville (quintics) and Rydin Myerson's work also need far more variables.

This is the precise sense in which index one sits outside all current technology.

## 2. Cubic surfaces (n = d = 3)

**Theorem 2.** Let X ⊂ P^3 be a smooth cubic surface over ℚ.

(a) (D) holds if and only if X(ℚ) ≠ ∅.

(b) *Exponent rigidity.* Let U_0 = X ∖ Λ, where Λ is the union of the 27 lines.
- (b1) If X contains no rational line, then N_U(B) = N_{U_0}(B) + O_ε(B^{2/3+ε}) for every finite Gs with U(ℚ) ≠ ∅. RM-weak(X) and RM-strict(X) are therefore statements about the single function N_{U_0}, which counts X(ℚ) minus at most 27 points, and the choice of open set does not matter.
- (b2) If X contains a rational line, then N_U(B) = N_{U_0}(B) + O(B) for every admissible U. In particular ρ(X) ≥ 2, and RM-strict(X) holds for some U if and only if N_{U_0}(B) ~ cB(log B)^{ρ−1}, with the same c. The same holds for RM-weak with any exponent k ≥ 1.

(c) *Lower trap (Slater–Swinnerton-Dyer).* If X contains two skew lines defined over ℚ, then every admissible U has exponent k ≥ ρ(X) − 1. Hence RM-weak(X) ⇔ [RM-strict(X), or an asymptotic with k > ρ(X) − 1]. The second alternative would itself be a counterexample to Manin's conjecture for X.

(d) *Linear growth is necessary.* RM-weak(X) implies N_{U_0}(B) ≪ B(log B)^A for some A. No such bound is known for any smooth cubic surface over ℚ. The best unconditional bounds are:
- N_{U_0}(B) ≪_ε B^{12/7+ε} (Salberger);
- B^{4/3+ε} when X has three coplanar rational lines (Heath-Brown 1997).

Consequently RM-weak is not easier than RM-strict for any cubic surface with present tools. Each instance of either one implies an open linear-growth upper bound.

*Proof.*

(a) If X(ℚ) = ∅, take G = 1, which is homogeneous of degree 0. It vanishes at all (no) rational points but not on X(ℂ), so (D) fails. If X(ℚ) ≠ ∅, then X is unirational over ℚ (Segre; Manin, *Cubic Forms*; Kollár 2002 for every field). The image of a dominant rational map P^2 ⇢ X sends the Zariski-dense set P^2(ℚ) to a Zariski-dense subset of X(ℚ). A form G with rational coefficients vanishing on X(ℚ) then vanishes on X, because V(G) ∩ X is a closed subset over ℚ containing a dense set and X is geometrically irreducible. So G vanishes on X(ℂ).

(b) Let U = X ∖ V(h), with h = ∏ g ∉ I(X). We compare U(ℚ) with U_0(ℚ).

*Step 1: U(ℚ) ∖ U_0(ℚ).* These are rational points of U on lines. A non-rational line has at most one rational point, by the argument in Theorem 1(d). A rational line has none: by Theorem 1(b) when U is admissible, and vacuously in (b1), where there are no rational lines. So this difference has at most 27 elements.

*Step 2: U_0(ℚ) ∖ U(ℚ).* These are rational points on the curve C = X ∩ V(h) that lie off Λ. Decompose C into its finitely many ℚ-irreducible components D.
- If D is geometrically reducible, Galois permutes its geometric components transitively. A rational point lies on all of them, so D(ℚ) is finite.
- If D is geometrically irreducible of degree δ, then δ = 1 means D ⊂ Λ.
- For δ ≥ 3, Heath-Brown's uniform bound for curves (Ann. of Math. 155 (2002)) gives #{P ∈ D(ℚ) : H(P) ≤ B} ≪_ε B^{2/δ+ε} ≪ B^{2/3+ε}.
- For δ = 2, D is a conic. Parametrize D ≅ P^1 (if D(ℚ) ≠ ∅) by binary quadratic forms with integer coefficients. The height of the image of (s:t) is ≍ max(|s|,|t|)², because the gcd of the image coordinates is bounded in terms of the resultants. So the count is O_D(B).

*Step 3: no rational conics without a rational line.* A conic D ⊂ X defined over ℚ spans a plane Π defined over ℚ. The plane cubic Π ∩ X contains D, and its residual component is a line, which is Galois-stable and hence a rational line in X. So if X has no rational line, there are no δ = 2 components, and N_{U_0} − N_U = O(B^{2/3+ε}) + O(1). This proves (b1).

*Step 4: proof of (b2).* If ℓ is a rational line, the classes H and ℓ have intersection matrix [[3,1],[1,−1]] with determinant −4 ≠ 0, so ρ ≥ 2. By Steps 1–2, N_{U_0} = N_U + O(B). Since k = ρ−1 ≥ 1, an error O(B) = o(B(log B)^k) changes neither c nor k.

(c) Slater–Swinnerton-Dyer (1998) prove N_{U_0}(B) ≫ B(log B)^{ρ−1}; Frei–Sofos (arXiv 1409.6224, Thm 1.2) reprove this over every number field. By Steps 1–2, N_U ≥ N_{U_0} − O(B), and ρ − 1 ≥ 1. If N_U ~ cB(log B)^k with k < ρ−1, this gives a contradiction.

(d) N_{U_0} ≤ N_U + O(B), and N_U ~ cB(log B)^k. The upper bounds quoted are the current records, as stated in Frei–Sofos §1. ∎

**Corollary 3 (what RM is, for cubic surfaces).** For n = d = 3, RM-strict is exactly the statement that every smooth cubic surface X over ℚ with a rational point satisfies #{P ∈ X(ℚ) ∖ lines : H(P) ≤ B} ~ c_X B (log B)^{ρ(X)−1} with c_X > 0. This is Manin's conjecture for smooth cubic surfaces with the constant left unspecified. It is open for every such X; no single smooth cubic surface over ℚ is known (see §3).

## 3. Literature status (checked December 2026)

- **Smooth cubic surfaces.** No smooth cubic surface over ℚ (or over any number field) is known to satisfy Manin's conjecture.
  - Santens (Proc. LMS 2026) and Tanimoto (arXiv 2605.09896, a survey of the homological sieve) both state that not a single smooth case is known.
  - Derenthal lists Clebsch's diagonal cubic surface as an open challenge.
  - The proved cases are singular: toric, equivariant, or with ADE singularities, e.g. the 3A_2, E_6 and D_4 cubics.
- **Upper and lower bounds** are as in Theorem 2(c),(d). Heath-Brown (1998) gets B^{4/3+ε} for all smooth cubic surfaces, conditionally on a conjecture on the growth of Mordell–Weil ranks of elliptic curves. None of our adopted inputs implies that hypothesis: the generalized Riemann hypothesis we use covers Dirichlet L-functions only, not Hasse–Weil L-functions or Mordell–Weil ranks.
- **Sofos (Fermat cubic):** lower bounds of the conjectured shape over suitable fields. These are lower bounds only.
- **Quartic threefolds, quintic fourfolds, d = n ≥ 4.** No case is known, and none is in reach of the circle method (Remark in §1).
  - Elsenhans–Jahnel tested the Manin–Peyre prediction numerically on diagonal quartic threefolds; this is evidence, not a theorem.
  - Harris–Tschinkel (math/9809015) proved potential density for quartic threefolds. Density over ℚ itself, hypothesis (D), is not known in general.
  - Gao (arXiv 2610.23024) describes the geometric exceptional set of Fano threefolds. For Picard rank one, only a conic contribution can occur. Index-one threefolds, which include quartic threefolds (genus 3), appear among the cases set aside in his non-density corollary. We did not settle whether conics on quartic threefolds can change the exponent or only the constant.
- **Del Pezzo surfaces of degree ≤ 4 that are hypersurfaces.** Only the cubic surface is one. Quartic del Pezzo surfaces are complete intersections of two quadrics in P^4, so they lie outside RM. The Browning–Sofos order-of-magnitude results for quartic del Pezzo surfaces with a rational conic do not transfer.
- **Hexagon preprint server.** Searching "Manin", "cubic surface" and "rational points of bounded height" returned no point-counting result for smooth cubic surfaces or index-one hypersurfaces.
- **Left to Solve.** Among the statements published in the open-math-agents data, the only Manin-type point-counting problem is `wp-manin-conjecture` itself. Related open entries are `wp-bombieri-lang-conjecture` and the elliptic-curve height-count statements (`EllipticCurveRank.RatEllipticCurve.rank_height_count_asymptotic` and its variants).

## 4. Fidelity notes specific to index one

1. **Normalization.** e = 1, so the file's height is the anticanonical height exactly. No exponent bookkeeping is needed.
2. **Constant.** RM asks only for c > 0. The leading-constant counterexample of Chan–Koymans–Rome–Santens (arXiv 2611.31562) and thin-set corrections to Peyre's constant therefore cannot refute RM. Only a change of the exponent, or the absence of an asymptotic, can.
3. **Open sets.** For cubic surfaces, Theorem 2(b) shows that RM's finite-Gs open sets lose nothing against "remove the lines". The general Manin formalism allows removing thin sets; RM does not. For cubic surfaces this is harmless as far as anyone knows. For quartic threefolds it is the open point recorded in §3.
