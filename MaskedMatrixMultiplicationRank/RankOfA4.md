# F1: R(A4) = 12

**Verdict: R(A4) = 12 = |S|, PROVED over every field, and over every nonzero commutative ring. CONJ Q survives its first test. There is no 11-term decomposition. Both degenerate branches of T′ die, and so does the generic one, by a single argument. G2's generic-branch shape is re-audited and correct.**

Pure maths, hand proofs. C++ was used as evidence only: no rank-3 point of T′ over F_2 or F_3, by exhaustive search.

## 0. The reduction, re-derived (PROVED, every field)

A4 ⊂ [2]×[2]×[4] is the all-deficient mask with one layer of each type. Layer k is a 3-subset of the cells (i,j) ∈ [2]²; layer A misses x11, B misses x12, C misses x21, D misses x22. The tensor is T = Σ_{(i,j,k)∈S} x_ij ⊗ y_jk ⊗ z_ki.

Each layer has exactly two private lines (one y, one z), so there are 8 in all.
- Private y-slices: x21⊗zA2, x22⊗zB2, x11⊗zC1, x12⊗zD1. They are rank one, and pairwise independent because the z's are distinct.
- Private z-slices: x12⊗y2A, x11⊗y1B, x22⊗y2C, x21⊗y1D. Same properties.
- The non-private partner of each private point is a degree-2 line, so substituting the y's does not touch the private z-slices.

Multi-variable substitution: if the slices s_1..s_m of y_1..y_m are linearly independent, then R(T) ≥ m + min_η R(T₀ + Σ s_i⊗η_i), with η_i in the span of the remaining y's.
- Proof: take m terms whose y-factors are independent modulo Y′, and project Y → Y′ killing those factors.
- When every s_i has rank one, T = T₀ + Σ s_i⊗η_i + Σ s_i⊗(y_i − η_i) gives equality.

Doing Y and then Z gives R(A4) = 8 + min R(T′), where, writing X_t, y_t, z_t (t = 1..4 = A..D) for the opposite point's variables,

T′ = Σ_t X_t⊗y_t⊗z_t + Σ_t X_{σt}⊗η_t⊗z_t + Σ_t X_{ρt}⊗y_t⊗θ_t,  σ = (12)(34), ρ = (13)(24).

In matrix form, slice t is

M_t = E_tt + u_t e_{σt}ᵀ + e_{ρt} w_tᵀ,

with u_t, w_t ∈ F⁴ free. Rows are indexed by y and columns by z. This matches [G2](ConjectureQ.md) §4 up to labels.

Notation:
- α_t := (w_t)_t, β_t := (u_t)_t.
- c_t := column t of M_t = e_t + α_t e_{ρt}.
- r_t := row t of M_t = e_t + β_t e_{σt}.
- C := the span of all columns of all M_t, so dim C is the Y-flattening rank. Rw := the span of all rows, so dim Rw is the Z-flattening rank.

Normalisation: the entry (ρt, σt) is counted in both u_t and w_t. In each statement below I say which side it is put on. The statements themselves are normalisation-free.

Klein symmetry: relabelling all three index sets by π ∈ {σ, ρ, σρ} preserves the family, since π commutes with σ and ρ. Rank is preserved.
- σ swaps the V-blocks {1,3} ↔ {2,4} and fixes the W-blocks {1,2}, {3,4}.
- ρ swaps the W-blocks and fixes the V-blocks.

## 1. Lemma N (PROVED, every field)

**Statement.** If every M_t is supported on columns {t, σt}, then R(T′) ≥ 4.

Proof. Put the (ρt,σt) entry into u_t. Then M_t = c_t e_tᵀ + u_t e_{σt}ᵀ. The Z-slices S_k = Σ_t X_t⊗(column k of M_t) are:
- S1 = X1⊗c1 + X2⊗u2 and S2 = X1⊗u1 + X2⊗c2, both in ⟨X1,X2⟩⊗Y;
- S3 = X3⊗c3 + X4⊗u4 and S4 = X3⊗u3 + X4⊗c4, both in ⟨X3,X4⟩⊗Y.

Suppose R ≤ 3. Then U_Z = span{S1,S2} ⊕ span{S3,S4} has dim d_a + d_b ≤ 3, with each d ≥ 1 (c_t ≠ 0).
- (d_a, d_b) = (1,2). S2 ≠ 0, so S1 = μ⁻¹S2. Comparing X2-parts gives u2 = μ⁻¹c2, so S1 = X1⊗c1 + μ⁻¹X2⊗c2, which has rank 2 because c1 = e1+α1e3 and c2 = e2+α2e4 are independent. Since dim U_Z = 3 and U_Z lies in the span of ≤ 3 rank-ones, U_Z has a basis of rank-ones. But for any element aS1 + B with B ∈ ⟨X3,X4⟩⊗Y, its ⟨X1,X2⟩-rows are aS1, of rank 2 when a ≠ 0. So every rank-one lies in span{S3,S4}, which is 2-dimensional. Contradiction.
- (2,1) is the same argument with c3, c4 (also independent).
- (1,1). T′ = z̃_a⊗S1 + z̃_b⊗S3, with S1 = X1⊗c1 + μ⁻¹X2⊗c2 and S3 = X3⊗c3 + μ′⁻¹X4⊗c4. The X-slices z̃_a⊗c1, z̃_a⊗c2, z̃_b⊗c3, z̃_b⊗c4 are independent, so the X-flattening has rank 4. Contradiction. ∎

**Lemma N′ (PROVED, every field).** If every M_t is supported on rows {t, ρt}, then R(T′) ≥ 4.

Proof. Put the (ρt,σt) entry into w_t. Then M_t = e_t r_tᵀ + e_{ρt} w_tᵀ. The Y-slices are:
- P1 = X1⊗r1 + X3⊗w3 and P3 = X1⊗w1 + X3⊗r3;
- P2 = X2⊗r2 + X4⊗w4 and P4 = X2⊗w2 + X4⊗r4.

The pairs (r1, r3) and (r2, r4) are each independent. The argument of Lemma N goes through verbatim, with blocks {X1,X3} and {X2,X4}. ∎

## 2. Thm F1: R(T′) = 4 for every u, w; hence R(A4) = 12 (PROVED, every field)

Suppose R(T′) ≤ 3. Then dim C ≤ 3 and dim Rw ≤ 3.

**Step 1 (block count).** Let D13 = C ∩ ⟨e1,e3⟩ and D24 = C ∩ ⟨e2,e4⟩. Then dim C ≥ dim D13 + dim D24, so one of them is 1-dimensional.
- c1 = e1+α1e3 and c3 = e3+α3e1 both lie in D13.
- D13 is 1-dim iff α1α3 = 1 and e1, e3 ∉ C. If α1 = 0, then c1 and c3 are already independent. If α1 ≠ 0, then c1 is parallel to neither e1 nor e3.
- Call the case "D13 is 1-dim" (A13), and similarly (A24).
- Likewise, with Rw: (B12) means β1β2 = 1 and e1, e2 ∉ Rw; (B34) means β3β4 = 1 and e3, e4 ∉ Rw.
- By the Klein symmetry, assume (A13) and (B12).

**Step 2 (Lemma N and N′ force unit vectors).** A nonzero entry of M_t in a column j ∉ {t,σt} sits in row ρt, so it puts e_{ρt} into C. Dually, a nonzero entry of M_s in a row r ∉ {s,ρs} sits in column σs, so it puts e_{σs} into Rw.
- By Lemma N, some e_{ρt} ∈ C. Since e1, e3 ∉ C, this is e2 or e4.
- Then D24 ⊇ span{c2, c4, e2 or e4} = ⟨e2,e4⟩. (c4 = e4+α4e2 together with e2, or c2 = e2+α2e4 together with e4, already span it.)
- So C = span{v} ⊕ ⟨e2,e4⟩ = {y : y3 = α1 y1}, where v := e1+α1e3.
- In the same way, Lemma N′ gives Rw = span{f} ⊕ ⟨e3,e4⟩ = {z : z2 = β1 z1}, where f := e1+β1e2.

**This covers both degenerate branches.** If, say, α2α4 = 1 as well, Step 2 still makes D24 2-dimensional. The degenerate branches therefore reduce to the final case below; there is no separate degenerate solution.

**Step 3 (shapes).** Two consequences of the cases:
- (A13) says column j ∉ {t,σt} of M_t vanishes for t ∈ {1,3}. So w1 = α1e1 and w3 = α3e3.
- (B12) says rows r ∉ {t,ρt} of M_t vanish for t ∈ {1,2}. So u1 ∈ ⟨e1,e3⟩ and u2 ∈ ⟨e2,e4⟩.

Impose columns ∈ C and rows ∈ Rw, using the bases (v, e2, e4) of C and (f, e3, e4) of Rw:
- **M1 = v⊗f.** Since u1 = β1e1 + μe3 must lie in C, μ = α1β1. Then M1 = E11 + β1E12 + α1E31 + α1β1E32 = (e1+α1e3)(e1+β1e2)ᵀ.
- **M2 = β2 e2⊗f + e4⊗(νf + p3 e3 + p4 e4).** Write u2 = β2e2 + νe4. Row 4 must lie in Rw, which forces (w2)_2 = β1ν. Also e2 + β2e1 = β2 f because β1β2 = 1.
- **M3 = α3 v⊗e3 + (a v + b e2 + c e4)⊗e4.** Here c3 = e3 + α3e1 = α3 v because α1α3 = 1, and u3 ∈ C.
- **M4 = e4⊗e4 + u4⊗e3 + e2⊗(q f + α4 e4)**, with u4 ∈ C. Row 2 must lie in Rw, which forces (w4)_2 = β1(w4)_1. The coefficient of e4⊗e4 is exactly 1: u4⊗e3 lies in column e3, and the e2-row term lies in row e2.

**Step 4 (contradiction).** M1, M2, M3 are independent: they have the nonzero entries (v,f), (e2,f) = β2 and (v,e3) = α3 respectively. So dim U = 3, where U := span{M_t} = span{M1,M2,M3}, and R ≤ 3 forces U to have a basis of rank-ones.

A general element of U has rows
- (λ, α3κ, aκ),
- (β2μ, 0, bκ),
- (νμ, p3μ, p4μ + cκ).

Look at its rank-one elements.
- The (v,e2)×(f,e3) minor is −α3β2κμ, so κμ = 0.
- If κ = 0 and μ ≠ 0, the minors (e2,e4)×(f,e3) and (e2,e4)×(f,e4) give β2p3μ² = β2p4μ² = 0, so p3 = p4 = 0.
- If μ = 0 and κ ≠ 0, the minors (v,e2)×(e3,e4) and (v,e4)×(e3,e4) give α3bκ² = α3cκ² = 0, so b = c = 0.

A rank-one basis needs a rank-one with μ ≠ 0 and another with κ ≠ 0. Hence p4 = c = 0, and then every element of U has (e4,e4)-entry p4μ + cκ = 0. But M4 ∈ U has (e4,e4)-entry 1. Contradiction. ∎

**Corollary.** min R(T′) = 4, so R(A4) = 8 + 4 = 12.
- Over a nonzero commutative ring A, R_A(A4) ≥ R_{A/m}(A4) = 12, and the trivial upper bound is 12. So the result holds there too.
- No 11-term decomposition exists over any field, so there was nothing to write out monomial by monomial.

## 3. Re-audit of the G2 generic branch (G2 weakest step 1)

G2's generic branch is the case where D24 and D34 are 2-dimensional because exactly one product equals 1 on each side. It is Steps 3–4 above.
- G2's claims "A₁ = v⊗f", "A₄ = r₂A₂ + r₁A₃ with 1 = r₂p₃ + r₁q₃" and "rank-ones only if p₂ = p₃ = q₂ = q₃ = 0" match my M1 = v⊗f, the (e4,e4) equation, and p3 = p4 = b = c = 0.
- **The shape is correct.**
- G2's degenerate branches were open only because G2 did not have Lemma N/N′. Without a unit vector in C, the tensor splits into two blocks and has rank ≥ 4.

## 4. D₃ (KILLED as stated)

D₃ = {i+j+k ∈ {0,1}} ⊂ Z₃³ has every line of degree 2, so every slice in every direction has rank 2. No private line exists, so the exact substitution of §0 does not apply. Substituting rank-2 slices gives only lower bounds, which G2 K5/K6 already showed cap near N + O(1).

Deleting a point p creates 3 private lines: R(D₃) ≥ R(D₃∖p) = 3 + min R(14 points + 3 in-block wildcards). That is an exact but large residual problem, which I did not pursue. R(D₃) stays in [10,18].

## 5. What generalises, and what does not (OPEN)

Every four-type all-deficient 2×2×n mask still has 2 private lines per layer. So R(S) = 2n + min R(T′_n) exactly, with T′_n ∈ F⁴⊗Fⁿ⊗Fⁿ, and its X_t-slice is I_{K_t} + (free column block K_{σt}) + (free row block K_{ρt}). CONJ Q predicts R(T′_n) = n.

For n > 4, layers of equal type are coupled by free matrices Θ: F^{K_t} → F^{K_{ρt}}. The analogue of "D13 is 1-dim" becomes "ker(I − Θ′Θ) is large", and the Step 1–2 case split no longer closes. OPEN.

## 6. Weakest steps (self-audit)

1. Step 2 relies on the two unit-vector statements: an entry outside the columns {t,σt} of M_t can only sit in row ρt, and dually. This is checked from M_t = E_tt + u_t e_{σt}ᵀ + e_{ρt}w_tᵀ: the entries outside column σt all lie in row t (only (t,t)) or in row ρt.
2. Step 4 relies on the coefficient of e4⊗e4 in M4 being exactly 1 in the bases (v,e2,e4) × (f,e3,e4). This is fine because e4 is a basis vector of both C and Rw, and no other term of M4 touches row e4 and column e4 together.
3. The C++ checks over F_2 and F_3 agree with the theorem. They are evidence only.
4. Novelty: not searched beyond [M4](LiteratureAndBounds.md)'s finding that nothing on exact mask rank exists.
