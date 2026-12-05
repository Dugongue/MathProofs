# F3: BB12, P₃ and the shared-line cases

**Verdict.**
- **CONJ Q is KILLED**, over every field and every nonzero commutative ring. BB12 is Q7-free and R(BB12) = 11 < 12, PROVED.
- P₃ is a second counterexample: Q7-free with R(P₃) ≤ 11 (explicit), and R(P₃) ≥ 10, PROVED.
- Two Q7 sharing one line, of any type, have R = 12 exactly, PROVED unconditionally (no de Groote, no BPR). This is a new "single-line inertness" theorem that supersedes G4 Thm G2.
- G4's C14 is refuted: two Q7 sharing a corner-neighbour point with the same private direction have R = 11, not 12.

Notation as [M3](CoreCalculus.md) / [G4](Q7RigidityAndGluing.md): point (i,j,k) ↔ x_ij⊗y_jk⊗z_ki; s(S) = |S| − R(T_S). Statements hold over every field unless marked otherwise. Lower bounds pass to rings through the residue field. Upper bounds use {0,±1} coefficients, so they hold over every commutative ring.

C++ was used as EVIDENCE only, never in a proof:
- bb12.cpp: exhaustive over F_2 for the BB12 residual;
- flip.cpp: Kauers–Moosbauer-style flip walk over F_2;
- p3ex.cpp: inconclusive, see §5;
- verify.cpp: integer transcription check of both 11-term identities. It passed.

---

## 1. Two lemmas (PROVED, every field)

**Lemma FR (multi-slice freeing; also F1 §0).** Let T = Σ_y e_y⊗M_y, and let P be a set of y-indices with {M_p} linearly independent. Then

R(T) ≥ |P| + min_μ R(T_μ),  where T_μ = Σ_{y∉P} e_y⊗(M_y + Σ_p μ_{p,y} M_p).

If every M_p has rank one, this is an equality.

Proof.
- Take a decomposition Σ_t c_t⊗N_t. The matrix (c_t(p)) has rank |P|, because the M_p are independent. Choose |P| terms whose P-parts are independent.
- Let L : Y → Y_{∉P} be the identity off P, with L(e_p) chosen so that L kills those |P| terms. Then (L⊗1⊗1)T = T_μ, with at most r − |P| terms.
- Conversely, T = T_μ + Σ_p (e_p − Σ_y μ_{p,y} e_y)⊗M_p. ∎

**Corollary (core freeing).** Let S be a mask in which every point having a private line has exactly one. Free the private lines one direction at a time.
- The two other legs of a private point are non-private, so later private slices stay rank-one matrix units.
- Hence R(T_S) = #Priv + min R(T′), where T′ = T_{S∖Priv} + Σ_{p∈Priv} (legs of p)⊗(wildcard in p's private direction).
- Each wildcard ranges over the span of the non-freed lines of that direction.

**Lemma SR (substitute-and-restrict).** Let P be a set of lines in one direction and K a set of lines in another direction. Suppose every point on a P-line lies on a K-line. Then

R(T_S) ≥ |P| + R(T_{S∖star(K)}).

The same holds for any tensor whose P-slices are supported on the K-coordinates.

Proof.
- Apply FR to P; the P-slices of a mask are independent, since their supports are disjoint.
- Restrict the K-variables to 0. Rank does not increase. Each M_p dies, so the junk dies, and what is left is T_{S∖star K}. ∎

The Move rule ([M3](CoreCalculus.md) Thm 1) is the iterated special case with a peelable residual.

---

## 2. BB12: R = 11 (PROVED, every field and every nonzero commutative ring)

BB12 ([G4](Q7RigidityAndGluing.md) §2.4) = (A∖p) ∪ (B∖p), where:
- A = {1,2}³ ∖ (1,1,1);
- B = {1,3}×{1,3}×{2,3} ∖ (1,1,3);
- p = (1,1,2).

So each piece is a cube minus its x11-line (a Bini mask). The two pieces share exactly the lines y12 and z21, which are p's two non-private lines.

**Q7-free (PROVED).** Every x-line of BB12 carries exactly 2 points, and the x-support is [3]² ∖ {(1,1), (2,3), (3,2)}.
- That support contains no 2×2 rectangle:
  - if row 1 is used, the columns must be {2,3}, and either second row hits (2,3) or (3,2);
  - rows {2,3} admit no common column.
- So every combinatorial subcube meets BB12 in ≤ 3 cells, hence in ≤ 6 points.

**Upper bound: 11 terms.** Let D0 be G4's integral decomposition of Q7 ([G4](Q7RigidityAndGluing.md) §1.2; re-expanded by hand here, x-variable by x-variable; all four slices are correct). Its only term containing x11 is T5 = (x11 − x12 − x21 + x22)⊗y12⊗z21.
- Substitute x11 := ξ_A = x12 + x21 − x22 in the identity Q7 = T1 + … + T6. The left side becomes T_{A∖p} + ξ_A⊗y12⊗z21, and T5 vanishes. So

  T_{A∖p} = T1 + T2 + T3 + T4 + T6 − ξ_A⊗y12⊗z21.

- The relabelling i: 3→2, j: 3→2, k: (3,2)→(1,2) maps B onto Q7 and fixes p, y12 and z21. So T_{B∖p} = T1′ + … + T6′ (without T5′) − ξ_B⊗y12⊗z21, with ξ_B = x13 + x31 − x33.
- Adding the two:

  T_BB12 = Σ_{A: T1,T2,T3,T4,T6} + Σ_{B: T1′,T2′,T3′,T4′,T6′} − (x12 + x21 − x22 + x13 + x31 − x33)⊗y12⊗z21.

Explicitly, the B-terms are:
- (x13+x31−x33)(y12−y33+y32)(z33+z21+z23);
- (x31−x33)(y33−y32)(z21+z23);
- x13·y33·(z31+z33+z21+z23);
- x31(y13−y12+y33−y32)z33;
- (x33−x13)(y12+y32)(z33+z23).

Monomial check, per x-variable:
- x12: T1+T3+T6 give y21z11 + y22z21 + y12z21. The shared term removes y12z21, leaving the slice of points (1,2,1), (1,2,2). ✓
- x21: y11z12 + y12z22 + y12z21 − y12z21. ✓
- x22: y21z12 + y22z22 − y12z21 + y12z21. ✓
- x11 occurs nowhere. ✓
- The B side is the relabelled copy. ✓
- verify.cpp confirms the identity exactly over Z.

The F_2 exhaustive search found this as the unique rank-7 point of the residual, which is how it was discovered.

**Lower bound: 11.**
- (i) Core freeing of the 4 private lines y11, y13, z11, z31 gives R = 4 + min R(T′), with

  T′ = x12⊗(y22 z21 + y21 ζ1) + x21⊗(y12 z22 + η1 z12) + x22⊗(y21 z12 + y22 z22) + x13⊗(y32 z21 + y33 ζ2) + x31⊗(y12 z23 + η2 z33) + x33⊗(y32 z23 + y33 z33).

- (ii) Apply SR on T′ with P = {x12, x22}, whose slices lie in rows y21, y22, and restrict those rows. Gain 2.
- (iii) Apply SR with P = {x21}, whose slice y12 z22 + η1′ z12 lies in columns z22, z12, and restrict those columns. Gain 1.
- (iv) What remains is B-res = x13(y32 z21 + y33 ζ2′) + x31(y12 z23 + η2′ z33) + x33(y32 z23 + y33 z33).
  - Write T_{B∖p} = B-res + x13⊗y33⊗(z31 − ζ2′) + x31⊗(y13 − η2′)⊗z33.
  - T_{B∖p} has 6 points, so it is peelable ([M3](CoreCalculus.md) Thm 3) and R(T_{B∖p}) = 6.
  - Hence R(B-res) ≥ 4.
- Total: R(BB12) ≥ 4 + 2 + 1 + 4 = 11. ∎

**C14 corrected (PROVED).** A∪B = BB12 ∪ {p}, two Q7s sharing p. Adding x11⊗y12⊗z21 merges into the shared term, so R(A∪B) ≤ 11. Monotonicity gives R(A∪B) ≥ R(BB12) = 11. So sharing the point loses **no** saving: s = 2 with ν = 1.

## 3. Bini bundles: unbounded saving without Q7 (PROVED)

Let S_m = ∪_{t=1}^m Bini_t, where Bini_t = {1,a_t}×{1,b_t}×{2,c_t} minus its x11-line, with distinct a_t, b_t ≥ 2 and distinct c_t ≥ 3. All blocks share y12 and z21. Then |S_m| = 6m, S_m is Q7-free (same rectangle argument), and

**R(S_m) = 5m + 1 over every field; the upper bound holds over every ring.**
- Upper bound: the same construction gives 5 terms per block plus one shared term.
- Lower bound:
  - freeing the 2m private lines gives 2m;
  - for blocks t < m, run steps (ii) and (iii) on block-t lines only, giving 3 each;
  - the last block gives ≥ 4 by (iv);
  - total 5m + 1.
- Consequences:
  - s can be m − 1 on Q7-free masks;
  - G4's covering form s ≤ τ_Q dies with CONJ Q;
  - "Q7-free ⇒ bounded saving" is false.

## 4. Single-line inertness, and the shared-line cases (PROVED, every field)

**Theorem I.** Let A be a Q7 copy and B any mask point-disjoint from A, with T_A and T_B sharing exactly one variable v (any line of A). Then R(A∪B) = 6 + R(B). The same holds if v is replaced by any two non-private lines of A in one direction.

Proof. Coordinate permutations preserve Q7 and permute its lines in three orbits (private, near, far), so check x11, x12 (and x21) and x22. In each case: one SR step gaining 1, then a Move-rule peel of A's remaining 5 points that never needs v to be private. That leaves B intact, so R ≥ 1 + 5 + R(B). Using A = {1,2}³∖(1,1,1):

| shared line | SR step | peel sequence | lines whose privacy is used |
|---|---|---|---|
| v = x12 or x22 | P = {x11}, K = {y12} | Move(x21), Move(y21), Move(y22) | y11, z11, z12, z21, z22 |
| v = x21 | P = {x11}, K = {y12} | Move(x12), Move(x22), Move(y11) | z11, z21, y21, y22, z12 |
| v = x11 | P = {y11}, K = {z12} | Move(y21), Move(y22), Move(y12) | z11, x12, x22, z21, x21 |

- Every peel step was checked point by point by hand. Example, v = x12: after removing (1,1,2) and (2,1,2), x21 = {(2,1,1)} with private y11; then y21 = {(1,2,1),(2,2,1)} with privates z11 and z12 (z12 lost (2,1,1)); then y22 = {(1,2,2),(2,2,2)} with privates z21 and z22 (they lost (1,1,2) and (2,1,2)).
- Pairs {x12,x22}, {x21,x22}, {x12,x21}: the orders x12-case, (Move(x12), Move(z22), Move(z12)), and (Move(y22), Move(y21), Move(y11)) respectively avoid both shared lines.
- Upper bound: R(A) + R(B). ∎

**Corollary (G4 C15).** Two Q7 sharing one degree-2 line have R = 12 in all four configurations (far–far, near–near same private direction, near–near different, near–far), over every field and every ring. G4's Thm G2 private-line case now holds without BPR and without the inessential hypothesis.

Evidence: the flip walk over F_2, 3 seeds × 240 s per configuration, never went below 12, consistent with the theorem.

## 5. P₃ (12 points): 10 ≤ R ≤ 11 (PROVED); 11 over F_2 suggested (EVIDENCE)

Write P₃ as the bilinear map o = Y·Z, with Y a 2×3 matrix and Z a 3×3 matrix with zero diagonal; its terms are y_jk z_ki o_ji with k ≠ i. Every line has degree 2. It is Q7-free (G2).

**Upper bound 11.** P₃ = Bini_1 ⊔ Bini_2, where:
- Bini_1 has Z-cells (1,3), (2,1), (2,3);
- Bini_2 has Z-cells (1,2), (3,1), (3,2);
- both are cubes minus the virtual z11-line;
- virtual point (j,k,i) = (2,1,1), with legs y21, o21.

Use D0 with z11 := −(z12+z21+z22), which kills T3. The 11 terms:
- (o21+o13−o23)(y12−y21+y22)(z13+z21+z23);
- (o13−o23)(y21−y22)(z21+z23);
- o13(y11−y12+y21−y22)z13;
- (o11−o21−o13+o23)y12 z21;
- (o23−o21)(y12+y22)(z13+z23);
- (o21+o12−o22)(y13−y21+y23)(z12+z31+z32);
- (o12−o22)(y21−y23)(z31+z32);
- o12(y11−y13+y21−y23)z12;
- (o11−o21−o12+o22)y13 z31;
- (o22−o21)(y13+y23)(z12+z32);
- o21⊗y21⊗(z12+z13+z21+z23+z31+z32).

These are relabelled D0 identities; verify.cpp confirms them exactly over Z. So **P₃ alone also refutes CONJ Q.**

**Lower bound 10 (improves G2's 7).** Apply SR with P = {z31, z32} and K = {y13, y23}. The residual is the 8-point mask with k ∈ {1,2}; it is peelable via Move(z21), Move(z12), Move(o13), …, so R ≥ 2 + 8.
- In general, R(P_m) ∈ [4m−2, 4m] for all m: delete one cycle vertex; the residual "ladder" peels from its ends.

**Not decided: 10 vs 11.**
- SR certificates provably cap at 10 on P₃: |star K| ≥ 2|P| forces |P| ≤ 1 for gain 11, and a y-line and a z-line share ≤ 1 point.
- The substitution route is not tight: α = β = 0 gives exactly 8 (p3ex, as expected).
- Evidence: flip walk over F_2, 4 seeds × 240 s, best 11, never 10.
- Weakest point: no hand argument beyond SR; the field may matter (char ≠ 2 is untested).

## 6. Consequences for the other notes (flags)

- **CONJ Q** is dead, and so is "s ≤ τ_Q". A saving now has (at least) two sources:
  - Q7;
  - the Bini bundle: two cube-minus-line masks sharing the two non-private lines of one virtual point.
- **CONJ X / C6 (F2, F4).**
  - Two full cubes sharing p contain BB12 ∪ {p} (remove the x-neighbours of p). That gives R ≤ 11 + 2 = 13, matching the prediction 13, so there is no direct contradiction.
  - But "only Q7 saves" is no longer a valid justification. Inside S(G), a bundle needs 2 cubes for 1 saving (each point lies in ≤ 2 cubes, so m ≤ 2), which is weaker than a Q7, so a union-of-pieces bound cannot beat ν.
  - The non-local savings question (as in ⟨2,3,3⟩) remains open.
- The F1 result R(A4) = 12 is consistent: A4 has no Bini bundle with a shared virtual point.

## 7. Novelty and sources
- One web search on exact rank of partial-matrix-multiplication supports found only Vrana 2408.15728 (asymptotic results) and work on structured-matrix tensor rank. Nothing on exact small mask ranks. Novelty unverified beyond that.
- D0 is G4's; I re-checked it by hand. [M3](CoreCalculus.md) Thm 1/3 (Move rule, 6-point masks peelable) are cited from [M3](CoreCalculus.md). R(Q7) = 6 needs R⟨2,2,2⟩ = 7 over every field (Winograd 1971, [mem], as in [M3](CoreCalculus.md)).

## 8. Weakest steps
1. Theorem I's peel sequences are hand case checks, one per orbit representative. The orbit reduction uses the full S3 symmetry of Q7 as a mask, which permutes the variable types.
2. §3's block-by-block SR relies on each block's rows y_{b_t,·} and columns z_{·,a_t} being private to block t. That is checked from the coordinates.
3. P₃ = 10 or 11 is OPEN.
