# F2: two full cubes sharing one point


**Verdict.**
- **R(S) ∈ {12, 13}, PROVED over every field** (lower bound also over every nonzero commutative ring via the residue field; upper bound 13 is integral). This closes [10,13] to two values.
- **13 is NOT proved.** CONJ X's base case stays OPEN, but only "12 vs 13" remains.
- EVIDENCE (computer search, not proof): flip-graph walks never go below 13 over F_2 (4 runs × 400 s + 3 runs × 1500 s), F_3 (3 runs × 1500 s) or F_5 (2 runs × 1500 s). The same code finds 7 for ⟨2,2,2⟩, 11 for ⟨2,2,3⟩, 15 for ⟨2,3,3⟩ (an extra-saving case), 12 for two Q7 sharing a line, and stalls correctly at 13 for cube ⊔ Q7.
- No ≤12-term decomposition was found, so CONJ X and G1's route are not killed.
- General point attachment (Lemma PA below, PROVED): gluing a full cube to ANY mask through one point raises the rank by 5 or 6. So a point-attached cube saves at most 2. This is the first unconditional upper bound on savings in point-glued complexes, and it rules out unbounded virtual-point merging along point attachments (cf. F3's Bini bundles).

---

## 0. The object

A = {1,2}³ and B = {2,3}³ meet exactly in p = (2,2,2). Two cubes meeting in exactly one point must have singleton intersections in all three coordinates, so S = A ∪ B is unique up to coordinate relabelling. |S| = 15.

Equivalent form: T_S = tr(XYZ) with X, Y, Z ranging over 3×3 tridiagonal matrices (zero at (1,3) and (3,1)), since a triple (i,j,k) ∈ [3]³ avoids {1,3} in every cyclic pair iff it lies in {1,2}³ ∪ {2,3}³. So R(S) is the bilinear complexity of the tridiagonal part of the product of two 3×3 tridiagonal matrices.

Points of B' := B ∖ p, with their lines:
- 223: x22 y23 z32
- 232: x23 y32 z22
- 233: x23 y33 z32
- 322: x32 y22 z23
- 323: x32 y23 z33
- 332: x33 y32 z23
- 333: x33 y33 z33

B-only lines: x23, x32, x33, y23, y32, y33, z23, z32, z33. The only lines shared by A and B are x22, y22, z22, the lines through p. Each is private in B' and has degree 2 in A.

Upper bound 13: T_S = T_A + T_{B'}, with R(A) = 7 and R(B') = 6 (Q7). F3 §6 gives a second route: S = BB12 ∪ (x-line of p), with R ≤ 11 + 2.

## 1. Theorem 1: R(S) ≥ 12 (PROVED, every field)

Proof. Five substitutions, then one restriction.

1. **Substitute x33.** Its slice is M33 = y32 z23 + y33 z33 ≠ 0. This gives R(S) ≥ 1 + R(T1), where
   T1 = T_A + 223 + 232 + 233 + 322 + 323 + ℓ⊗(y32 z23 + y33 z33),
   with ℓ = ℓ_rest + αx23 arbitrary in the span of the other six x-variables.

2. **Substitute x23.** Its slice in T1 is y32⊗z22 + y33⊗z32 + α(y32⊗z23 + y33⊗z33). The coefficient of y32⊗z22 is 1, so the slice is nonzero.
   - x23 ↦ μ_x. Then ℓ becomes ℓ′ = ℓ_rest + αμ_x.

3. **Substitute z33.** Its slice is x32⊗y23 + ℓ′⊗y33. The y23-component is x32 ≠ 0.
   - z33 ↦ ν, where ν has coefficient c′ on z23.

4. **Substitute z23.** Its slice is x32⊗(y22 + c′y23) + ℓ′⊗(y32 + c′y33). The y22-component is x32 ≠ 0, because the second summand has no y22-part.
   - z23 ↦ ν′.

5. **Substitute y23.** The terms containing y23 are x22 y23 z32 and x32 y23 ν″. The slice is x22⊗z32 + x32⊗ν″. Since x22 and x32 are independent, the x22-component z32 is nonzero.

6. **Restrict x32 = y32 = y33 = z32 = 0.**
   - Every non-A term contains one of these four variables as an untouched factor: 223 (z32), 232 (y32), 233 (y33), 322 (x32), 323 (x32), ℓy32z23 (y32), ℓy33z33 (y33).
   - None of the four was ever substituted. Substitutes may contain them, which is harmless.
   - T_A involves no substituted or restricted variable.
   - So the result is exactly T_A, of rank 7 (R⟨2,2,2⟩ = 7: Winograd 1971 [mem]; Hopcroft–Kerr over F_2 [stmt via [G4](Q7RigidityAndGluing.md)]).

Hence R(S) ≥ 1 + 4 + 7 = 12. ∎

An earlier attempt substituted x23, x32, x33 first. That gives only 11: the λ = 0 branch leaves T_A + x22y23z32, which has rank 8.

## 2. Why 13 resists (barriers; PROVED as stated)

**(a) Hitting-set ceiling.** Any argument of the form "substitute a set K of B-only lines, restrict the other B-only lines R, and end at T_A" needs R to hit every B'-point. It then gives |K| + 7.
- The pairs {y23,z32} (223), {x23,y32} (232) and {x32,z23} (322) are disjoint.
- 333 = {x33,y33,z33} meets none of them.
- So |R| ≥ 4 and |K| ≤ 5, which caps the method at 12. The variant that keeps one B'-point alive ends at T_A + a⊗b⊗c of rank ≥ 6 and also caps at 12, unless one can exclude −a⊗b⊗c being a term of an optimal ⟨2,2,2⟩ decomposition.

**(b) SR ceiling (F3's Lemma SR on masks).**
- One P-line needs two K-lines (a y-line and an x-line share ≤ 1 point). So |star K| ≥ 4 and the residual has ≤ 11 points.
- Two P-lines: the best case (P = {x32, x33}, K = {z23, z33}, star K = exactly their 4 points) leaves A ∪ {223, 232, 233}, of rank 10, giving 12.
- Pure-mask SR therefore caps at 12. As in F3's BB12 proof, a 13 proof needs a non-mask step: a residual written as a known tensor minus few rank-one corrections, or rigidity.

**(c) λ really matters.** After step 1:
- if ℓ = 0, then R(T1) = R(S∖x33) = 12 exactly, by peeling (S∖x33 = A plus 5 points that peel off privately);
- so the x33-route proves 13 iff R(T1(ℓ)) ≥ 12 for every ℓ.
- **Sub-case ℓ ∈ span(x23, x32)** (some term with nonzero x33-coefficient has its x-factor inside span(x23,x32,x33)): restricting x23 = x32 = z32 = 0 kills every junk term. So five valid substitutions among y23, y32, y33, z23, z33 would give 12 for T1, hence 13 for S.
  - I checked validity of the orders for generic α, β. The degenerate sub-cases (ℓ ∝ x32, special substitutes) were NOT closed: the z23-slice can become x32⊗(y22 + βμ) = 0.
  - Status: SKETCH.
- **Sub-case ℓ with nonzero X_A-part:** the junk ℓ_A⊗(y32z23 + y33z33) survives every hitting set of size 3. OPEN.
- EVIDENCE (F_2, all 64 values of ℓ, 25 s flip walk each): no ℓ gave rank ≤ 11.
  - Rank ≤ 12 was found for 11 values of ℓ. As bitmasks over (x11,x12,x21,x22,x23,x32) these are L = 0, 8, 16, 24, 32, 40, 48, 56, 58, 60, 63, which include x22, x23, x32 and their sums.
  - The other 53 values stayed at 13.
  - So the x33-route is consistent with min_ℓ R(T1) = 12, i.e. with R(S) = 13.

## 3. Lemma PA: point attachment (PROVED, every field)

**Lemma PA.** Let S0 be any mask and C a full cube with C ∩ S0 = {p}, such that no line of C other than the three lines through p carries a point of S0. Then

  R(S0) + 5 ≤ R(S0 ∪ C) ≤ R(S0) + 6.

Proof.
- Upper bound: C ∖ p is a Q7, so R(S0 ∪ C) ≤ R(S0) + 6.
- Lower bound: repeat §1 verbatim with T_A replaced by T_{S0}, in local coordinates C = {2,3}³, p = 222.
  - Each slice computed in steps 2–5 involves only C-only variables, plus x22 in step 5. S0 contributes nothing to those slices, because the substituted variables are C-only.
  - The restricted variables x32, y32, y33, z32 are C-only, so T_{S0} survives intact.
  - ℓ may involve S0's x-variables; this is harmless. ∎

Consequences:
- For any point-glued complex built in a tree order (each new cube meets the current union in exactly one point and shares only that point's lines): s ≤ 1 + 2(m − 1). Each point attachment adds saving 0, 1 or 2. CONJ X asks for exactly 1 per attachment in the pseudoforest case.
- The base case is exactly "is the increment 6 when S0 is a full cube?" CONJ X says yes. Lemma PA says 5 or 6.
- For F4's family S(G), edge cubes are attached at **two antipodal corners**. The same method gives only increment ≥ 3 there: the 6 new points are covered by the 6 cube-only lines in a 6-cycle pattern, with vertex cover 3. So Lemma PA does NOT yet bound CONJ X_sub usefully. Stated so that nobody over-reads it.

## 4. Relation to F3 (virtual-point merging)

S ⊇ BB12′ ∪ {p}, where BB12′ = S minus the x-line of p (points 221, 222, 223). F3's merge (shared correction term −(ξ_A+ξ_B)⊗y22⊗z22 absorbing p) gives 11 for BB12′ ∪ {p}, and then 221 and 223 cost one each: 13.
- For 12 one would need a second merge. The only shared lines are those through p, and a Bini-type correction term carries two of p's three lines.
- I tried the combinations by hand: x-line merge plus a y- or z-line merge. The corrections then share only one factor and do not merge.
- Status: no 12 found (consistent with the evidence), no proof that no merge exists.

## 5. Weakest steps
1. Theorem 1 uses R⟨2,2,2⟩ = 7 over every field (Winograd [mem], as in [M3](CoreCalculus.md)/[G4](Q7RigidityAndGluing.md)). Everything else is checked by hand above.
2. The 13 lower bound is OPEN. The most promising reduction is §2(c): prove R(T1(ℓ)) ≥ 12 for all ℓ, splitting by whether ℓ has an X_A-part.
3. The evidence is heuristic (flip walks, not exhaustive). An exhaustive F_2 check was not done.
4. Novelty: none searched beyond F3's search. The tridiagonal reformulation (§0) suggests looking for literature on "multiplication of tridiagonal matrices, bilinear complexity". Not done.

Kill count: candidate "R(S) ≤ 12 via virtual-point double merge" KILLED as a mechanism (factors do not match); "SR/hitting-set proof of 13" KILLED (ceiling 12). PROVED: Thm 1 (R ≥ 12), Lemma PA, barriers (a), (b). SKETCH: §2(c) first sub-case. OPEN: R(S) = 13; CONJ X.
