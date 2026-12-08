# Perfect-cuboid faces and generalized Humbert curves under abc

**Status: conditional on effective abc over Q (with an explicitly computable constant C(ε)) where marked "abc"; the geometry (§1–§3) and the rank-zero criterion (§4) are unconditional. Informal, not independently audited.**

> **Correction (2026-12-08).** The heuristic in open question 2 ("all but about 1/32 of faces decided") overcounts. One of the five elliptic quotients, EB(a,b)^(−1), has positive rank for every face: the point (d², abd) has infinite order. So it never satisfies the criterion L(E,1) ≠ 0, at most four quotients can certify a face, and the heuristic becomes about 1/16, with correlated root numbers. A further quotient is the universal Z/2 × Z/8 family. See PerfectCuboidFaceQuotientsTwistPairsAndTorsion (`0d4c0fd`).

## Results

| # | Statement | Hypothesis | Status |
|---|---|---|---|
| 1 | The perfect cuboids with a prescribed Pythagorean face a : b are exactly the non-trivial rational points of a smooth genus-5 Humbert curve H_{a,b} ⊂ P⁴ (three diagonal quadrics), which has 16 trivial points | none | proved |
| 2 | J(H_{a,b}) is Q-isogenous to a product of five explicit elliptic curves (the quotients by the five coordinate sign changes) | none | proved (classical shape; full argument given) |
| 3 | A "Pythagorean pencil" (squares of n coordinates lying in a 2-dimensional linear space, coordinate forms pairwise non-proportional) is a smooth generalized Humbert curve of genus 1 + 2ⁿ⁻³(n − 4): genus 0, 1, 5, 17, 49 for n = 3..7 | none | proved |
| 4 | Every Pythagorean pencil with n ≥ 5, in particular every cuboid face, has computable rational points | effective abc over Q | proved conditionally (Elkies) |
| 5 | Rank-zero criterion: if one of the C(n,4) genus-one quotients of a pencil has a rational point and L(E,1) ≠ 0 for its Jacobian, the pencil's rational points are computed unconditionally; L(E,1) ≠ 0 is decidable | none | proved |
| 6 | The cuboid-face problem is an instance of the hard kernel stratum of the curve core of quadratic systems in four unknowns (smooth canonical genus 5, degree 8); effective abc closes it there, while the Euler-brick face problem (n = 4, genus one) is a genus-one core that abc does not touch | effective abc over Q for the closing half | proved conditionally |
| 7 | Global existence of a perfect cuboid is a single Σ⁰₁ sentence. abc decides every fibre of the face fibration of the (general type) cuboid surface but gives no bound across fibres; Bombieri–Lang for that one surface, with a computable exceptional set, plus effective abc reduces it to a finite computation | effective abc over Q + Bombieri–Lang for one surface | conditional reduction; abc alone does not settle it |

## 0. Setting

A perfect cuboid is a box with integer edges a, b, c whose three face diagonals and space diagonal are integers:

a² + b² = d₁², b² + c² = d₂², a² + c² = d₃², a² + b² + c² = g².

Its existence is the classical open problem. A *face* is a Pythagorean pair (a, b) with a² + b² = d₁², a, b > 0, a ≠ b (a = b is impossible since √2 is irrational). Up to similarity, a cuboid with face shape a : b is a rational number c/t > 0 for which b² + c², a² + c², d₁² + c² are all rational squares (the last because a² + b² + c² = d₁² + c²).

## 1. The face curve is a Humbert curve

In P⁴ with coordinates (c : t : y₁ : y₂ : y₃) let

H_{a,b}: y₁² = c² + b² t², y₂² = c² + a² t², y₃² = c² + d₁² t².

**Theorem 1.** (i) H_{a,b} is a smooth complete intersection of three quadrics, of degree 8 and genus 5, canonically embedded. (ii) Perfect cuboids with face shape a : b correspond, up to similarity and signs, to points of H_{a,b}(Q) with c t ≠ 0. (iii) The points with c t = 0 are exactly 16 rational points: (1 : 0 : ±1 : ±1 : ±1) and (0 : 1 : ±b : ±a : ±d₁). So a perfect cuboid with this face exists iff #H_{a,b}(Q) > 16.

*Proof.* (i) *Criterion:* the intersection of diagonal quadrics Σ_j A_{ij} x_j² = 0 (A an r × N matrix) is a smooth complete intersection if every r × r minor of A is nonzero. Indeed, at a point x where the gradients (A_{ij} x_j)_j are dependent, some nonzero row combination λA vanishes on the support J = {j : x_j ≠ 0}, so the columns indexed by J span at most r − 1 dimensions; as any r columns are independent, |J| ≤ r − 1, and then the columns in J are independent and Σ_{j∈J} A_{·j} x_j² = 0 forces x_J = 0, a contradiction. Here the rows are (1, b², −1, 0, 0), (1, a², 0, −1, 0), (1, d₁², 0, 0, −1) in the order (c, t, y₁, y₂, y₃). The 3 × 3 minors on columns {c, t, y_i} are ±(differences of two of b², a², d₁²); on {c, y_i, y_j} and {y₁, y₂, y₃} they are ±1; on {t, y_i, y_j} they are ± one of b², a², d₁². All are nonzero because a, b, d₁ ≠ 0 and b², a², d₁² = a² + b² are pairwise distinct (a ≠ b). A smooth complete intersection of three quadrics in P⁴ is a canonical curve of degree 8 and genus 5 (adjunction: K = O(2 + 2 + 2 − 5) = O(1)). (ii) Given a rational point with c t ≠ 0, scale so that t is the common denominator; then (a t, b t, c) after clearing denominators is a perfect cuboid, and conversely. (iii) t = 0 forces y_i² = c², and c = 0 forces y₁ = ±b t, y₂ = ±a t, y₃ = ±d₁ t. ∎

The group G = (Z/2)⁴ of coordinate sign changes (modulo the global sign) acts on H_{a,b} over Q. Curves of this shape — smooth intersections of three diagonal quadrics in P⁴ — are Humbert curves.

## 2. Five elliptic quotients and the splitting of the Jacobian

For each coordinate x_k ∈ {c, t, y₁, y₂, y₃} let σ_k be the sign change of x_k and E_k = H/⟨σ_k⟩. Eliminating x_k² from the three equations gives E_k as an intersection of two quadrics in P³. Explicitly:

- E_{y₃}: y₁² = c² + b²t², y₂² = c² + a²t² (the Euler-brick curve of the face: edges c with two integral face diagonals);
- E_{y₂}: y₁² = c² + b²t², y₃² = c² + d₁²t²;
- E_{y₁}: y₂² = c² + a²t², y₃² = c² + d₁²t²;
- E_c: y₂² − y₁² = (a² − b²)t², y₃² − y₁² = a²t²;
- E_t: a²(y₁² − c²) = b²(y₂² − c²), y₁² + y₂² = c² + y₃².

Each contains the image of a trivial point, so each is an elliptic curve over Q.

**Theorem 2.** Each E_k has genus 1, and the map E_c × E_t × E_{y₁} × E_{y₂} × E_{y₃} → J(H_{a,b}) induced by pull-back is an isogeny defined over Q.

*Proof.* Fixed points of σ_k are the points of H with x_k = 0 (the coordinate point e_k is not on H, since every x_k² has a nonzero coefficient in some equation). These form a reduced complete intersection of three diagonal quadrics in P³, i.e. 8 points (the relevant minors are among those checked above). Riemann–Hurwitz: 8 = 2g(H) − 2 = 2(2g(E_k) − 2) + 8, so g(E_k) = 1. For k ≠ l the element σ_kσ_l has no fixed point on H (it would need x_k = x_l = 0, leaving three diagonal quadrics with nonzero minors in P², which have no common zero, or all other coordinates zero, which fails likewise). Riemann–Hurwitz for ⟨σ_k, σ_l⟩: 8 = 4(2g' − 2) + 16, so the quotient has genus 0. Hence no nonzero holomorphic differential on H is invariant under both σ_k and σ_l. The σ_k-invariant subspace L_k ⊂ H⁰(H, Ω¹) is pull-back of H⁰(E_k, Ω¹), so it is a line, and it is a G-eigenline. If L_k and L_l (k ≠ l) carried the same character, σ_k would act trivially on L_l, forcing L_l = L_k, which the genus-0 computation excludes. Five eigenlines with distinct characters are linearly independent, so ⊕ L_k = H⁰(H, Ω¹) (dimension 5). The induced map ∏E_k → J(H) is therefore an isomorphism on tangent spaces at the origin, hence an isogeny, and it is defined over Q because every σ_k is. ∎

This is the classical splitting of Humbert Jacobians (Humbert; Accola; Kani–Rosen idempotent relations; Carocca–González-Aguilera–Hidalgo–Rodríguez for generalized Humbert curves); the argument is included because §4 uses its rationality over Q.

## 3. Pythagorean pencils are generalized Humbert curves

Let W ⊂ Qⁿ be a 2-dimensional subspace and ℓ₁, …, ℓ_n the coordinate linear forms restricted to W. Define V_W = {x ∈ P^{n−1} : (x₁², …, x_n²) ∈ W}. Glued Pythagorean relations x_i² + x_j² = x_k² with a one-parameter solution space in squared coordinates are exactly of this form (with the relations generating the n − 2 linear conditions); a cuboid face is n = 5.

**Theorem 3.** If the ℓ_i are pairwise non-proportional (in particular nonzero), V_W is a smooth irreducible complete intersection of n − 2 diagonal quadrics, the map x ↦ (x_i²) is a (Z/2)^{n−1}-Galois cover V_W → P(W) ≅ P¹ branched exactly over the n zeros of the ℓ_i with ramification index 2, and

g(V_W) = 1 + 2ⁿ⁻³ (n − 4): n = 3, 4, 5, 6, 7 give genus 0, 1, 5, 17, 49.

*Proof.* Write W = ker A with A of size (n − 2) × n. By Plücker duality an (n − 2)-minor of A vanishes iff the two complementary coordinate forms are dependent on W, so the minor criterion of §1 gives smoothness; a smooth positive-dimensional complete intersection is connected, hence irreducible. The cover has degree 2^{n−1} (sign vectors modulo ±1). Over the zero of ℓ_i the stabiliser of a point is ⟨σ_i⟩, so there are 2^{n−2} points each with e = 2, and no other branching. Riemann–Hurwitz: 2g − 2 = 2^{n−1}(−2) + n·2^{n−2} = 2^{n−2}(n − 4). ∎

The value 17 is the genus that appears for the first time with five unknowns in quadratic systems (QS(5)), the value 5 is the canonical genus-5 stratum of the curve core of QS(4).

**Quotients.** For every 4-subset I ⊂ {1..n}, forgetting the other coordinates gives a finite map π_I : V_W → V_{W_I} onto a genus-one curve (n = 4 case of Theorem 3; W_I, the image of W, is 2-dimensional because the forms are non-proportional). There are C(n, 4) such quotients. For n = 5 they are the five E_k of §2.

## 4. Decision: unconditional criterion and the abc closure

**Theorem 4 (unconditional rank-zero criterion).** Let n ≥ 4. If for some 4-subset I the curve V_{W_I} has a known rational point and its Jacobian E_I has L(E_I, 1) ≠ 0, then V_W(Q) is finite and computable. Whether L(E, 1) ≠ 0 is decidable. If some V_{W_I} has no Q_v-point for some place v, then V_W(Q) = ∅.

*Proof.* By modularity (Wiles, Taylor–Wiles, Breuil–Conrad–Diamond–Taylor) and Manin–Drinfeld, L(E, 1)/Ω_E is a rational number with explicitly bounded denominator, computed exactly by modular symbols, so its vanishing is decidable. If it is nonzero, Kolyvagin (with Gross–Zagier) gives E_I(Q) finite; torsion is computable (Nagell–Lutz, reduction). Then V_W(Q) ⊆ π_I^{−1}(finite set), and each fibre is a finite set of algebraic points whose rationality is checked directly. The local statement is immediate from functoriality. ∎

So a face is decided unconditionally as soon as one of its five elliptic curves has analytic rank 0. In particular, any face whose Euler-brick curve E_{y₃} has analytic rank 0 supports neither an Euler brick nor a perfect cuboid.

**Theorem 5 (abc).** Assume effective abc over Q. Then for n ≥ 5 the rational points of every Pythagorean pencil V_W are computable from W; in particular "is there a perfect cuboid with face (a, b)?" is decidable, uniformly in (a, b).

*Proof.* g(V_W) ≥ 5 ≥ 2. By Belyi there is an explicitly computable map f : V_W → P¹ over Q unramified outside {0, 1, ∞}. Elkies (ABC implies Mordell, 1991) shows that abc over a number field K implies, for curves over K of genus ≥ 2, a bound for the height of K-points in terms of f and the abc constant; with a computable C(ε) the bound is computable. List all points below it. ∎

Integral points on the affine faces (the QS(4) form with t = 1) are a subset of the rational points, so the same conclusion holds for them.

## 5. Placement in the programme

- **The QS(4) curve core.** For fixed integers a, b the equations b² + c² = d₂², a² + c² = d₃², a² + b² + c² = g² form a quadratic system in the four unknowns (c, d₂, d₃, g). Its curve is a smooth canonical genus-5 degree-8 complete intersection, i.e. it lies in the stratum isolated as the hard kernel of the curve core Σ of QS(4) (QS4SigmaCoreGenusCensus `26959ff`, QS4SigmaCoreDecidabilityByMethod `a7e7f06`; abc closure in QS4SigmaCoreAbcEffectiveMordellSiegel `e27b48c`). The cuboid faces show that the kernel stratum contains a natural family whose Jacobians split completely, so the kernel has a sub-stratum where Theorem 4 adds unconditional decisions that Chabauty-type methods (rank of J ≥ 5 in the kernel) do not give.
- **Euler bricks versus perfect cuboids.** The Euler-brick face problem is the n = 4 pencil E_{y₃}: genus one, a special core of type Γ in the language of the special-core law (SpecialCoreLawForDiophantineDecision `46e6077`). It is decided by analytic rank ≤ 1 unconditionally and in general needs effective Mordell–Weil; abc does not decide it. Adding one more diagonal (the space diagonal) moves the face problem from genus 1 to genus 5, from the special side to the general-type side, where abc closes it. This is the special-core law's two regimes inside one classical problem.
- **Rational distance.** RationalDistanceProblemsAndCuboidsModuloRanks (`441f39b`) reduced the perfect-cuboid problem, conditionally on the announced effective Bombieri–Lang heights, to a finite search plus finitely many Mordell–Weil questions. The face fibration here is the curve-by-curve version of that reduction with abc as the only input on each fibre.

## 6. What abc does not do here

**Proposition 6.** The perfect-cuboid surface S ⊂ P⁶ (the four quadrics of §0) is birationally fibred over the face conic a² + b² = d₁² (≅ P¹) with fibres H_{a,b}. S is of general type (van Luijk 2000; Beukers–van Geemen; Stoll–Testa 2010). Under effective abc every fibre is decidable (Theorem 5), and there is a computable function F with h(P) ≤ F(h(face)) for every non-trivial point on the fibre over a face (sketch: Belyi's construction is effective in the heights of the branch points, and Elkies' bound is effective in the Belyi data). This gives a semi-decision procedure only: global existence of a perfect cuboid is a single Σ⁰₁ sentence, and no known consequence of abc bounds the faces that can carry a cuboid.

*Conditional reduction.* If, in addition, Bombieri–Lang holds for S with a computable exceptional set (a finite union of curves Z_j), then non-trivial points of S(Q) lie on the Z_j and on finitely many fibres; each Z_j of genus ≥ 2 has computable points under effective abc, each of genus 0 or 1 is decided by Legendre or by its own Mordell–Weil question. So **BL for one surface + effective abc ⇒ the perfect-cuboid problem is a finite computation** (modulo Mordell–Weil on the genus-one Z_j). The abc input handles all genus ≥ 2 curves; the surface input cannot be replaced by abc as far as is known (abc implies Vojta's inequality for curves, not Bombieri–Lang for surfaces).

## 7. Open questions

1. A uniform-in-fibre bound: does uniform abc over number fields (Vojta's form) bound the height of non-trivial points of H_{a,b} linearly in the height of the face? That would make the cuboid problem a bounded search of fixed shape, but still not decide it.
2. Which fraction of faces is decided by Theorem 4? Each face has five elliptic curves; if their analytic ranks behaved independently with the conjectural 50% rank-zero density, all but about 1/32 of faces would be decided unconditionally. Prove any positive proportion.
3. Pythagorean pencils with n ≥ 6 have C(n,4) ≥ 15 elliptic quotients and genus ≥ 17: is the fraction undecided by Theorem 4 forced to 0 as n grows?
4. Higher-dimensional Pythagorean systems (dim P(W) ≥ 2) are surfaces and beyond (Euler-brick K3 surface, cuboid surface of general type). Neither abc nor Theorem 4 reaches them; see the companion package ClosingAlgebraUnderABCAndTheBuchiTestOfConjectureD.

## 8. Credits and prior art

Euler and Saunderson (Euler bricks); Humbert (genus-5 curves with (Z/2)⁴ action); Accola; Kani–Rosen (idempotent relations and Jacobian splittings); Carocca, González-Aguilera, Hidalgo and Rodríguez (generalized Humbert curves); van Luijk (perfect cuboids, thesis 2000); Beukers and van Geemen; Stoll and Testa (the surface parametrising cuboids, 2010); Belyi (1979); Elkies (ABC implies Mordell, 1991); Faltings; Wiles, Taylor–Wiles, Breuil–Conrad–Diamond–Taylor (modularity); Manin and Drinfeld (rationality of L(E,1)/Ω); Gross–Zagier and Kolyvagin. The parametrisation of cuboid faces by genus-5 curves and their splitting are classical in shape; what is ours is the placement in the quadratic-systems and special-core framework, the pencil genus formula used as a closing-locus census, and the labelled abc conditionality. Earlier repository packages cited by commit are informal and unaudited.
