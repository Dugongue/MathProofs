# M2: Σ1-hardness of MASKRANK over Z

> **Later corrections.**
> - The integer identity in §3 is **not** a counterexample to JaJa freeing over Z: [PeetersAndFreeingOverZ](PeetersAndFreeingOverZ.md) (J3) gives a decomposition that frees it. Freeing over Z remains open.
> - Lemma 13′ is **false** ([PeetersAndFreeingOverZ](PeetersAndFreeingOverZ.md), Prop B), so the conditional Σ1-completeness of linear-support rank over Z is withdrawn. NP-hardness over Z is proved unconditionally there (P2).
> - Z1 remains a sketch.


Tags: [read] = checked in the source this work; [read-2nd] = statement read in a secondary source this work; [mem] = from memory.

## 0. Sources and siblings

- Shitov, *How hard is the tensor rank?*, arXiv 1611.01559 [read]:
  - Thm 7;
  - Lemma 9 (JaJa, stated over a field);
  - Def 10 (Λ, H, U, W = UᵀU, ψ, B(F));
  - Lemma 11, Steps 1–8;
  - Cor 12;
  - Lemmas 13–16.
- Chawin–Haviv arXiv 2301.00732, Def 2.5 (minrank of a digraph: M_ii ≠ 0, M_ij = 0 on non-arcs), §1 (Peeters 1996: minrk_F ≤ 3 NP-hard for every field) [read].
- I reproved my overlaps with M1 independently and do not repeat them here:
  - my "core realisability" = M1 Lemma R;
  - my "single shared slice is trivial in all three freeing directions" = M1-C7.

Notation. For incomplete matrices, "completion of rank ≤ 3 over a ring S" means M = PᵀL with P, L having 3 rows over S, as in Shitov.
- Over a PID such as Z this is the same as rank_Q M ≤ 3 (Smith form).
- For a digraph D on V, a *unit-diagonal representation* over S is M ∈ S^{V×V} with M_vv = 1 and M_uv = 0 for every non-arc u ≠ v.
- minrk¹_S(D) is the least r such that some unit-diagonal representation is PᵀL with r rows.
- Over a field, minrk¹ equals minrk: rescale the rows.

## 1. Theorem Z1 (SKETCH, strong): unit-diagonal minrank ≤ 3 encodes HTP over every integral domain

**Statement.** There is a polynomial-time map F ↦ D(F), from finite systems F ⊂ Z[x_1..x_n] to digraphs, such that for every integral domain S:

  minrk¹_S(D(F)) ≤ 3 ⟺ F has a common zero in S.

**Corollaries.**
- "minrk¹ ≤ 3" is Σ1-complete over Z (DPRM), and over every infinite finitely generated domain (Koymans–Pagano Thm 1.1, via [S4](BudgetWindows.md) [read there]).
- It is equivalent to HTP(Q) over Q.
- Over R it is ∃R-complete for ordinary digraph minrank.
- Over every field it is NP-hard.

This answers the question "is unit-diagonal minrank ≤ 3 over Z a Σ1 candidate?": yes, at the matrix level.

**Mechanism (the new point).** Shitov's B(F) fixes scales with "pins": entries B(u|e_j) = u_j, so the rows e_j carry many 1s. A unit-diagonal pattern allows exactly one 1 per row and per column, the diagonal.
- Replace each pin by a *private copy*: a column c_u that is forced to be collinear to e_{j(u)}, whose only 1 is the entry (u, c_u).
- Over a field this pins nothing. Over a domain S, μ·p_u[j] = 1 with μ, p_u[j] ∈ S forces p_u[j] ∈ S^×.
- So over Z, scales are pinned up to sign by unimodularity. That is enough, because the rest of Shitov's argument is orthogonality propagation, which is scale-free.

**Construction.**
- Normalise F so that every coefficient is ±1. Introduce t = 1, build constants by doubling, and use equations x_a − 1, x_a + x_b − x_c, x_a x_b − x_c. This is polytime and solution-preserving over every ring.
- Take Λ, H, ψ as in Shitov's Def 10. With ±1 coefficients, every constant coordinate of a label lies in {0, ±1}.
- Choose sign representatives H± (u ~ −u) such that each representative u has a constant coordinate j(u) with u_{j(u)} = +1. Such a coordinate exists because every label in H has a ±1 coordinate. Set j(e_j) = j.
- Rows: H± ⊔ {r_v : v ∈ H±∖E}. Columns: H± ⊔ {c_u : u ∈ H±∖E}, where E = {e_1, e_2, e_3}.
- Entries:
  - (a) For labels (u, v): 1 if u = v ∈ E. 0 if ψ(u,v) ≡ 0 or ψ(u,v) ∈ ±F. Otherwise *. In particular, every constant entry whose value is not 0 is *, except the E-diagonal.
  - (b) (u, c_u) = 1. (e_j, c_u) = 0 for j ≠ j(u). All other entries of column c_u are *.
  - (c) (r_v, v) = 1. (r_v, e_j) = 0 for j ≠ j(v). All other entries of row r_v are *.
- The 1s form a perfect matching: u ↔ c_u, e_j ↔ e_j, r_v ↔ v. Index V by matched pairs. The pattern is then the unit-diagonal pattern of a digraph D(F), with an arc wherever there is a *.

**Proof.**

(⇐) Take a solution ξ. Set:
- p_u = u(ξ) and l_v = v(ξ);
- p_{r_v} = e_{j(v)} and l_{c_u} = e_{j(u)}.

Check the entries:
- (a) The E-block is I. ψ ≡ 0 gives 0. ψ = ±f gives ±f(ξ) = 0.
- (b) u·e_{j(u)} = u_{j(u)} = 1, and e_j·e_{j(u)} = 0.
- (c) Symmetric to (b).

(⇒) Let M = PᵀL be a completion over S, with K = Frac S.

1. **Frame.** The E-block is the identity and fully specified, so P_Eᵀ L_E = I_3 over S. Normalise (P, L) ↦ (P_E^{-1}P, P_EᵀL). This keeps PᵀL unchanged and gives P_E = L_E = I. This is the action of GL_3(S), which preserves S-integrality.
2. **Pins.** l_{c_u} ⟂ e_j for j ≠ j(u), so l_{c_u} = μ e_{j(u)} with μ ∈ S. The entry (u, c_u) = 1 gives μ·p_u[j(u)] = 1, so p_u[j(u)] ∈ S^×. Likewise l_v[j(v)] ∈ S^×. Zero coordinates are exact: p_u[j] = 0 whenever u_j = 0 (entry ψ(u, e_j) ≡ 0). The same holds for columns.
3. **Constant labels are rigid up to a unit torus.**
   - Row (1,1,0) = (α, a, 0) and column (1,−1,0) = (β, b, 0), with α, β units by the pins. Orthogonality gives αβ + ab = 0, so a and b are units.
   - Put d_2 = a/α ∈ S^×. Then row = α·D(1,1,0) and column = β·D^{-1}(1,−1,0), where D = diag(1, d_2, d_3). Get d_3 ∈ S^× the same way from (1,0,1) / (1,0,−1).
   - Every remaining constant label is orthogonal, through a specified 0, to two already-placed constant labels on the other side that are independent. So over K it is collinear to its D-twisted value, and its scalar is a unit by its pin.
   - Explicit chain:
     - rows: (1,1,1) ⟂ cols (1,−1,0), (1,0,−1);
     - col (0,1,−1) ⟂ rows e_1, (1,1,1);
     - row (0,1,1) ⟂ cols e_1, (0,1,−1);
     - col (1,1,−1) ⟂ rows (1,0,1), (0,1,1);
     - row (1,−1,0) ⟂ cols e_3, (1,1,−1);
     - col (1,1,0) ⟂ rows e_3, (1,−1,0);
     - the remaining labels follow by the symmetric moves.
   - All coordinates involved are units, so no degeneracy occurs.
4. **Variables.** Column (1,0,x_i) has coordinate 2 equal to 0 (exact) and coordinate 1 a unit β_i (pin). Define y_i := d_3·l[3]/β_i. Then y_i ∈ S, and l = β_i·D^{-1}(1,0,y_i).
5. **Propagation (Shitov Steps 4–7, projectivised).**
   - Call a row or column *good* if it is a K-multiple of D·u(y) (rows) or D^{-1}·v(y) (columns).
   - Each of Shitov's deductions has the form "w is orthogonal to two good vectors, independent at y, hence w is collinear to the twisted label". These remain valid because D·D^{-1} = I preserves every dot product.
   - Shitov upgrades "collinear" to "equal" using a pin. That upgrade is never needed, since orthogonality is scale-free.
   - Shitov's Step 7 case split concerns which labels exist, and is unchanged.
6. **Conclusion.** p_{(0,0,1)} = e_3, l_{(1,0,f)} ∝ D^{-1}(1,0,f(y)), and the specified entry is 0. Hence f(y)/d_3 = 0, so f(y) = 0 for every f ∈ F. ∎

**Weakest step.** Step 5. I checked the shape of every deduction in Shitov's Steps 5–7 (read), but did not re-verify his independence claims line by line at the label level. Step 3's chain was checked by hand for the listed labels only, with the rest by symmetry. Hence SKETCH, not PROVED.

**Smallest-case audit.**
- F = {x_1 − 1}: y_1 = d_3·l[3]/β_1. The forced value is 1 up to the sign twist (d_3, β_1 = ±1 over Z). Over Z, the twist D ∈ diag(±1) is a genuine symmetry: rows D·u and columns D·v preserve every product.
- Over F_2, units are {1}, so the pins are exact.

## 2. From Z1 to tensors: what transfers, and what does not

T_D = I⊗g_0 + Σ_{(u,v) arc} E_uv⊗g_uv is a 0/1 tensor with linear support, M1's T_G for digraphs.

- **Over a field** (M1 Thm L): rank T_D = |A| + minrk(D). With Z1 this gives ∃R-completeness over R for linear-support 0/1 tensors, and HTP(Q)-equivalence over Q. This is the same NP-hardness over F_q as M1, now with an HTP-type upper/lower match over infinite fields.
- **Over Z, upper bound** (any ring): rank_Z T_D ≤ |A| + minrk¹_Z(D). Shitov's Lemma 15 argument works verbatim.
- **Over Z, lower bound: NOT available.** What is available is rank_Z T_D ≥ rank_Q T_D = |A| + minrk_Q(D).
  - So the proposed formula "rank_Z T_G = |E⃗| + unit-diagonal integer minrank" is unproved over Z. It needs a JaJa lemma over Z (§3), or a Shitov-type rigidity substitute.
  - **Lemma 13′ (OPEN, precise).** Suppose W_1+W_2+W_3 (each rank one over K) is a completion of the matrix of §1, and a rank-one W_0 agrees off the * positions with Σλ_iW_i. Then W_0 = μW_i entirely, for some i.
  - The first step transfers. The E-block is fully specified, so after normalisation W_i|_E = E_ii, and rank W_0|_E ≤ 1 forces exactly one λ_i ≠ 0.
  - The second step needs care. Shitov's argument that the two solutions coincide ("matrix (2) has a zero in every column") uses exact pins. Over K the pins are only projective, and the difference matrix carries column scalings and the torus D.
  - Given Lemma 13′, Shitov's Lemma 16 argument gives: rank_Z T_{D(F)} ≤ |A|+3 ⟺ F solvable over Z. That is, rank of 0/1 linear-support tensors over Z is Σ1-complete: CONDITIONAL on Lemma 13′.
- **Mask wall.** T_D is not a mask (M1-C10). The X–Z co-occurrence graph is connected through g_0, so κ_CA is constant on the rows. By M1 Lemma R, freeing on a mask never produces isolated off-block wildcards. So even with Lemma 13′, the chain stops one class short:

  HTP(Z) → minrk¹_Z ≤ 3 (Z1) → LINRANK_Z (needs 13′) ⇏ MASKRANK_Z.

## 3. JaJa freeing over Z 

**Claim J_Z.** rank_Z(T + e_a⊗e_b⊗z*) = 1 + min_{w ∈ Z^K} rank_Z(T + e_a⊗e_b⊗w).
- ≤: holds over every ring.
- ≥: OPEN.

**The standard proof fails over Z.** The proof (contract with z*, project along a term whose z*-coefficient φ_t is nonzero) needs φ_t to be a unit. Over Z a decomposition can have no unit φ_t.
- Let u_1 = (1,5), u_2 = (1,3), u_3 = (1,4) and M_t = u_tu_tᵀ. Then 6M_1 + 10M_2 − 15M_3 = E_11.
  - The (1,2) entry is 30 + 30 − 60 = 0.
  - The (2,2) entry is 150 + 90 − 240 = 0.
  - The (1,1) entry is 1.
- So T′ = Σ_t u_t⊗u_t⊗(c_t + φ_t z*), with φ = (6, 10, −15), is a valid Z-decomposition whose z*-coefficients have gcd 1 but no unit.
- Necessary condition that always holds: gcd(φ_t) = 1, since otherwise E_ab ∈ dZ^{N×N}.
- Whether some other decomposition has a unit coefficient is exactly J_Z.
- In the one small case I tested by hand (2×2×3, slices in the index-2 lattice spanned by the u_tu_tᵀ), J_Z held: w = (1,0) gives an integral rank-2 decomposition.

**Consequences.**
1. M3 (S1), M1's Prop N and M3's Theorem 2 are field statements. Over Z only the sandwich holds:
   ℓ + min_W rank_Q(core+W) ≤ rank_Z T_S ≤ ℓ + min_{W integral} rank_Z(core+W).
   (M3's Move rule survives over Z through rank_A ≥ rank_{A/𝔪}, as M3 notes.)
2. S4 Lemma W ("rank(T ⊕ ⟨1⟩) = rank T + 1") is proved over fields and local rings, not over Z. The same unit issue arises. S4's Thm C′ over Z is unaffected, because it uses matrices and the Smith form.
3. Any Σ1-hardness proof for MASKRANK_Z has to replace freeing by rigidity, as Shitov does: uniqueness of the low-rank completions up to GL_3(Z) and the torus. Unimodular pins (§1) are the natural Z-only tool for this. In a mask every triangle is a 1-entry, so pins are native to masks. This is the lead.

## 4. What wildcard patterns masks realise (summary; agrees with M1 Lemma R)

- **z-freeing:** in-block cells, the same cell in every z-slice. Wildcard set W_j ⊆ S_j consists of cells used by no other block.
- **x-/y-freeing:** a whole column y_jk (resp. row x_ij) in the single slice z_ki, including off-block rows.
- These lines are genuinely off-block. But in every shared slice, the diagonal submatrix formed by its core triangles stays fully specified. A line wildcard never hits a core column or row of the same slice, because the freed triangle is the unique one on that line.
- Hence every slice has completion rank equal to its fixed-entry count (M2-C2). Shitov's B(F), Derksen's T(B) and Z1's D(F) all need one slice that has many fixed entries and isolated off-block wildcards. **No mask realises them by freeing.** Any reduction must be genuinely multi-slice (cf. M3: the smallest core is Q7, 7 points, rank 6 over every ring).

## 5. Weakest steps

1. Z1 step 5 (Shitov's propagation, projectivised): checked by shape, not line by line.
2. Lemma 13′ is open. Without it, Σ1-hardness of LINRANK_Z is CONDITIONAL.
3. MASKRANK_Z Σ1-hardness: OPEN. Decidability barrier: none found. Equality rank_Z = rank_Q on masks would give one, but it is unproved. It does hold on peelable masks and on Q7 (M3).

Kill count: 6 (the search log (not included)).
