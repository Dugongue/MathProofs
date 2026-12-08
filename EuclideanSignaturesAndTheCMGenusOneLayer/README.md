# Euclidean signatures and the CM genus-one layer

**Status: Theorems 1–4 are unconditional. Theorem 5 combines unconditional per-instance criteria with density results quoted from the literature. Theorem 6 is conditional on weak BSD or on finiteness of Sha, named per item. Informal, not independently audited.**

Under effective abc, primitive solutions of Ax^p + By^q = Cz^r are decidable for every hyperbolic signature (1/p + 1/q + 1/r < 1), and the Euclidean signatures (sum = 1) were reported as the genus-one residue (ThreeTermPowerRelationsUnderAbc `cffdd89`). Here we show that the Euclidean residue is not the whole genus-one layer, as far as is known. It lives on the two CM j-invariants 0 and 1728. Signature (2,4,4) is exactly as hard as computing ranks of the curves y² = x³ + Dx. The classical subfamilies (congruent numbers, sums of two rational cubes, Mordell curves) are exactly positivity-of-rank questions, and large parts of them are already decided unconditionally.

## Results

| # | Statement | Hypothesis | Status |
|---|---|---|---|
| 1 | The Euclidean signatures are (2,3,6), (2,4,4), (3,3,3) up to order. Every instance is a genus-one curve with Jacobian of j-invariant 0 ((2,3,6), (3,3,3)) or 1728 ((2,4,4)). The (2,3,6) instances are elliptic curves (they have a rational point with a zero coordinate) | none | proved |
| 2 | PRIM_Eucl ≤_T RANK_CM (ranks of curves with j ∈ {0, 1728}) | none | proved |
| 3 | PRIM(2,4,4) ≡_T RANK_1728: the reduction of ranks of y² = x³ + Dx to signature (2,4,4) is truth-table (2-isogeny descent) | none | proved |
| 4 | Exact positivity dictionaries: PRIM(2,3,6)[1,1,k] ⟺ rank(y² = x³ + k) ≥ 1 for k ≠ 1, −432 (mod sixth powers); PRIM(3,3,3)[1,1,n] ⟺ rank(y² = x³ − 432n²) ≥ 1 for cube-free n ≥ 3; x² + n²z⁴ = y⁴ primitive with xyz ≠ 0 ⟺ n congruent | none | proved (classical shapes) |
| 5 | Unconditionally decided: every Euclidean instance whose Jacobian has analytic rank ≤ 1, or has some finite Sha[p^∞]. Quoted densities: 100% of squarefree n ≡ 1, 2, 3 (mod 8) (non-congruent), a positive density of congruent n, positive proportions of n with x³ + y³ = n soluble and insoluble, a positive proportion of Mordell curves of rank 0 | none (densities quoted) | proved / quoted |
| 6 | Weak BSD ⇒ PRIM_Eucl decidable (Tunnell's criterion for congruent numbers is the special case). Finite Sha ⇒ the same | weak BSD; or Sha finite | proved conditionally |

## 1. The Euclidean instances

PRIM(p,q,r)[A,B,C] asks for integers x, y, z with xyz ≠ 0, gcd(x, y, z) = 1 and Ax^p + By^q = Cz^r. The signatures with 1/p + 1/q + 1/r = 1 are {2,3,6}, {2,4,4}, {3,3,3}.

**Theorem 1.** Fix nonzero integers A, B, C.
(a) (3,3,3): Ax³ + By³ = Cz³ is a plane cubic whose Jacobian is X³ + Y³ = ABC·Z³, i.e. y² = x³ − 432(ABC)², with j = 0 (Selmer, Cassels).
(b) (2,4,4): Ax² + By⁴ = Cz⁴ is the genus-one curve Aw² = Cu⁴ − B, a double cover of P¹. The binary quartic ACu⁴ − AB has invariants I = −12A²BC and J = 0, so its Jacobian is y² = x³ + 4A²BC·x, with j = 1728.
(c) (2,3,6) and its permutations: Ax² + By³ = Cz⁶ is a curve in the weighted plane P(3,2,1). It has the rational point (x : y : z) = (AB² : −AB : 0), so it is an elliptic curve. The substitution Y = A²Bx, X = −ABy (at z = 1) identifies it with Y² = X³ + A³B²C, j = 0. The other orders, for example Ax² + By⁶ = Cz³, give Y² = X³ − A³BC² in the same way, again with a rational point where one coordinate vanishes.

*Proof.* (a) Classical. (b) For a quartic au⁴ + e, I = 12ae and J = 0. The Jacobian of y² = g(u) is y² = x³ − 27Ix − 27J, and rescaling by 3 gives the stated model. (c) Direct substitution: (A²Bx)² = −(ABy)³ + A³B²C after multiplying the equation by A³B². ∎

## 2. Upper bound: the CM sub-oracle

Let RANK_CM be the rank function restricted to elliptic curves over Q with j ∈ {0, 1728}, i.e. the curves y² = x³ + k and y² = x³ + Dx.

**Theorem 2.** PRIM_Eucl ≤_T RANK_CM.

*Proof.* By Theorem 1 the Jacobian of every instance has j ∈ {0, 1728}. Primitivity and xyz ≠ 0 are finitely many local and exceptional conditions. (3,3,3) is homogeneous, so rational points correspond to primitive triples, and the points with a zero coordinate are finitely many. For (2,4,4) and (2,3,6), a primitive solution has gcd(y, z) = g with g⁴ | A, respectively g^m dividing a fixed product of the coefficients. So there are finitely many g, and for each, solutions correspond to rational points of the weighted curve in prescribed residue classes at the primes dividing g. This is the problem G1^loc of the companion package GenusOneLayerTuringEquivalencesAndHypothesisLadder, which is ≤_T MW of the Jacobian (Theorem 1(c), (d) there). MW of a curve is computable from its rank, by search and saturation. ∎

## 3. Signature (2,4,4) is exactly the j = 1728 layer

**Theorem 3.** RANK_1728 ≤_tt PRIM(2,4,4) ≤_T RANK_1728. In particular PRIM(2,4,4) ≡_T RANK_1728.

*Proof.* (≥) Let E_D: y² = x³ + Dx and E′: y² = x³ − 4Dx, with the 2-isogeny φ: E_D → E′. By the standard 2-isogeny descent (Silverman, X.4.9), rank E_D(Q) = log₂|α(E_D(Q))| + log₂|α′(E′(Q))| − 2. Here α(E_D(Q)) ⊂ Q*/Q*² consists of the squarefree d | D for which N² = dM⁴ + (D/d)e⁴ has a solution with (M, e) ≠ (0, 0), and α′ is the same with D replaced by −4D. A solution with MeN = 0 is a finite check. A solution with MeN ≠ 0, scaled so that gcd(M, e) = 1, is a primitive solution of the (2,4,4) instance N² − dM⁴ = (D/d)e⁴, and conversely. All d are known in advance, so the reduction is truth-table. (≤) Theorem 2, since by Theorem 1(b) the Jacobian has j = 1728. ∎

For j = 0 we only have one direction. The rational 3-isogeny of y² = x³ + k has kernel μ₃ exactly when k ∈ −3Q*², and its dual has kernel μ₃ exactly when k ∈ Q*². In those cases one of the two descents has diagonal-cubic homogeneous spaces (Selmer's curves ax³ + by³ + cz³ = 0 with abc ≡ A mod cubes, for x³ + y³ = A). The other descent has twisted cubic homogeneous spaces that become diagonal only over Q(√−3), and they are not Euclidean instances. So it is open whether RANK_0 ≤_T PRIM_Eucl (open question 1).

**Consequence for an earlier summary.** The summary statement "Euclidean ≡ G1" is not established. What holds is PRIM_Eucl ≤_T RANK_CM ≤_T RANK ≡_T G1, with equality PRIM(2,4,4) ≡_T RANK_1728 on the j = 1728 side. ThreeTermPowerRelationsUnderAbc itself states only the ≤ direction, which is correct.

## 4. The positivity dictionaries

**Theorem 4.** (a) For k not of the form u⁶ or −432u⁶: PRIM(2,3,6)[1,1,k], i.e. x² + y³ = kz⁶ primitive with xyz ≠ 0, is soluble ⟺ rank(y² = x³ + k)(Q) ≥ 1.
(b) For cube-free n ≥ 3: x³ + y³ = nz³ has a primitive solution with xyz ≠ 0 ⟺ rank(y² = x³ − 432n²)(Q) ≥ 1.
(c) For squarefree n ≥ 1: x² + n²z⁴ = y⁴ has a primitive solution with xyz ≠ 0 ⟺ n is a congruent number ⟺ rank(y² = x³ − n²x)(Q) ≥ 1.

*Proof.* (a) A rational point of y² = x³ + k with X, Y ≠ 0 can be written X = a/e², Y = b/e³ with gcd(a, e) = gcd(b, e) = 1. Then (x, y, z) = (b, −a, e) is a primitive solution, and conversely. The torsion of y² = x³ + k is known (Fueter): trivial except for k = 1 (Z/6, with points (2, ±3)), k = −432 (Z/3, with points (12, ±36)), k a square (points (0, ±√k), X = 0) and k a cube (a point with Y = 0), all up to sixth powers. Outside k ∈ {1, −432} every point with XY ≠ 0 has infinite order. (b) The Fermat cubic twist x³ + y³ = n has trivial torsion for cube-free n ≥ 3. (c) The equation is N² = M⁴ − n²e⁴ with N = x, M = y, e = z, the descent quartic for d = 1 on E_n: y² = x³ − n²x. A solution with MeN ≠ 0 gives the point (M²/e², MN/e³) with y ≠ 0, which has infinite order since E_n(Q)_tors = E_n[2]. Conversely, if Q has infinite order then 2Q has square x-coordinate, which gives a solution. ∎

These are the classical forms of Fermat's, Sylvester's and Mordell's problems. Their role here is to put each one inside the CM sub-oracle as a positivity-of-rank question.

## 5. What is already decided unconditionally

**Theorem 5.** (a) Every Euclidean instance whose Jacobian E has analytic rank ≤ 1 is decided, and this condition is semi-decidable. For CM curves the rank-0 case goes back to Coates–Wiles (E(Q) finite) and Rubin (Sha finite). The rank-1 case is Gross–Zagier–Kolyvagin.
(b) Every instance whose Jacobian has some finite Sha[p^∞] is decided (companion package, Theorem 3(i)).
(c) *(Quoted densities.)*
- Congruent numbers (j = 1728): Smith showed that 100% of squarefree n ≡ 1, 2, 3 (mod 8) have rank 0, so they are non-congruent and those instances are decided. That is half of all squarefree n, since among squarefree n the classes 1, 2, 3, 5, 6, 7 mod 8 each have density 1/6. He also showed that the congruent numbers have positive natural density. Heegner-point constructions (Monsky; Tian; Tian–Yuan–Zhang) give infinite explicit families of congruent n.
- Sums of two rational cubes (j = 0): Alpöge–Bhargava–Shnidman (with Burungale–Skinner for the converse theorem) show that a positive proportion of integers are, and a positive proportion are not, sums of two rational cubes. Both kinds are decided: rank 0 is certified by Selmer bounds, and in rank 1 the point search terminates.
- Mordell curves (j = 0): Bhargava–Elkies–Shnidman compute the average size of 3-isogeny Selmer groups of y² = x³ + k. A positive proportion of k have rank 0, certified by Selmer bounds. So a positive proportion of the instances PRIM(2,3,6)[1,1,k] are decided NO.

*Proof.* (a), (b) as in the companion package, Theorem 4. (c) A rank-0 certificate from a Selmer computation is a decision NO by Theorem 4. A proved rank-1 statement makes the point search terminate, which is a decision YES. ∎

## 6. Conditional closure

**Theorem 6.** (i) *(Weak BSD.)* PRIM_Eucl is decidable. For congruent numbers this is Tunnell's theorem: under weak BSD, n is congruent iff Tunnell's ternary-quadratic-form counts satisfy the stated equality, which is a finite computation. (ii) *(Finiteness of Sha for CM curves, or of one Sha[p^∞] per curve.)* PRIM_Eucl is decidable.

*Proof.* Theorem 2 and the companion package, Theorem 3. Tunnell's criterion is weak BSD for E_n made explicit through Waldspurger's formula. ∎

Abc plays no role here. Every Euclidean signature is slack zero (−χ = 0), which is exactly where all forms of abc stop (UniformABCCurvesNumberFieldsAndTowers `c7e14e1`, slack law).

## 7. Open questions

1. Is RANK_0 ≤_T PRIM_Eucl? Equivalently, can the twisted-cubic half of the 3-isogeny descent on y² = x³ + k be expressed by (2,3,6) or (3,3,3) instances?
2. Is RANK_CM ≡_T RANK? A positive answer would make the Euclidean signatures carry the whole genus-one layer and would confirm "Euclidean ≡ G1". A negative answer, for example decidability of RANK_CM from CM-specific tools (Rubin's main conjecture, Burungale–Tian p-converse theorems), would split the layer.
3. Is POSRANK on the congruent-number family Turing-equivalent to RANK_1728? Theorem 3 uses all twists y² = x³ + Dx, not only D = −n².
4. Unconditionally, what is the density of decided Euclidean instances in natural orderings of (A, B, C)?

## 8. Credits

Fermat (congruent number 1), Sylvester (sums of two cubes), Mordell (y² = x³ + k); Fueter (torsion of Mordell curves); Selmer and Cassels (descent on diagonal cubics); Darmon and Granville (signature trichotomy); Coates and Wiles; Rubin; Gross and Zagier; Kolyvagin; Tunnell; Waldspurger; Monsky; Tian, Yuan and Zhang; Smith; Alpöge, Bhargava and Shnidman, with Burungale and Skinner; Bhargava, Elkies and Shnidman; Silverman (2-isogeny descent). Repository packages cited by commit are earlier informal, unaudited work. What is new here is the CM localisation of the Euclidean residue, the exact equivalence for signature (2,4,4), the j = 0 asymmetry, and the correction to the summary claim.
