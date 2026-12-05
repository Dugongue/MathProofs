# G2: CONJ Q

> **Later corrections.**
> - Conjecture Q is **refuted** by [BB12AndBiniBundles](BB12AndBiniBundles.md). The A4 case examined here is settled in [RankOfA4](RankOfA4.md): R(A4) = 12.


Verdict first: **CONJ Q is still OPEN.** No counterexample was found, and no proof either. What follows narrows it:
- a precise statement;
- a corrected and smaller test object (D3, 18 points);
- an exact reduction of the 12-point all-deficient core A4 to a 4×4×4 rank question, with R(A4) ∈ {11, 12} PROVED and the generic branch of "R = 11" excluded;
- two new Q7-free families with proved bounds;
- the border-rank analogue KILLED.

Notation as in [M3](CoreCalculus.md)/[G4](Q7RigidityAndGluing.md). Pure maths, hand proofs. Every statement holds over an arbitrary field unless marked otherwise.

## 0. What "contains a Q7 pattern" means (definition, PROVED equivalences)

A **combinatorial subcube** is C = {i,i′}×{j,j′}×{k,k′} with i≠i′, j≠j′, k≠k′. S **contains a Q7 pattern** iff |S∩C| ≥ 7 for some C. The following are equivalent:
- (a) |S∩C| ≥ 7 for some C;
- (b) zeroing every variable except the 12 lines of C restricts T_S to T_{S∩C}, which is Q7 or ⟨2,2,2⟩;
- (c) in the point graph, which is coloured by line direction, some 7 points form a colour-respecting copy of Q₃ minus a vertex.

The equivalence (c)⇔(a) holds because three points p, p+x, p+y force the fourth corner of their face. Relabelling coordinates inside each axis is allowed; the lines are then determined. "Same lines" is automatic.

**CONJ Q.** For every mask S: R(T_S) = |S| ⇔ S is Q7-free.
- ⇐ is the open direction.
- ⇒ is PROVED ([M3](CoreCalculus.md) 3b).

## 1. Dictionary for degree-2 masks (PROVED)

**Graph picture.** If every line of S has ≤ 2 points, then S is a 3-edge-coloured subcubic graph Γ: the points are the vertices and the lines of degree 2 are the edges. Lines of degree 1 are half-edges. T_S = Σ_v e_{x(v)}⊗e_{y(v)}⊗e_{z(v)}.

**Two-unit form.** When Γ is cubic and bipartite, identify everything with the black vertices. Then

T_S = Σ_u e_u⊗e_u⊗e_u + Σ_u e_u⊗e_{π u}⊗e_{ρ u},

a sum of two unit tensors ⟨N⟩, N = |S|/2.

**Translation family.** T(G;a,b) := Σ_{u∈G} e_u⊗e_u⊗e_u + e_u⊗e_{u+a}⊗e_{u+b} for G abelian.
- **Realisability (PROVED).** Use the coordinates i = class mod ⟨b⟩, j = class mod ⟨a⟩, k = class mod ⟨b−a⟩. T(G;a,b) is a mask with exactly these lines iff the cyclic subgroups ⟨a⟩, ⟨b⟩, ⟨b−a⟩ intersect pairwise trivially. Check: a black–white pair sharing (i,j) forces v−u ∈ ⟨a⟩∩⟨b⟩, and similarly for the other two line types.
- **Q7 test (PROVED).** xy-alternating cycles have length 2·ord(a), and likewise for b and b−a. 4-cycles occur iff one of a, b, b−a has order 2. Q7 needs 4-cycles. So T(G;a,b) is Q7-free when no generator difference has order 2.
- **Honeycomb (PROVED).** D_n := {i+j+k ∈ {0,1} mod n} = T(Z_n²; e₁, e₂) is the honeycomb on the n×n torus. ⟨2,2,2⟩ = D₂ = T(Z₂²; e₁+e₂, e₁+e₃).

**Correction to [M3](CoreCalculus.md) §6.** [M3](CoreCalculus.md) says "D₃ contains Q7". That is false. D₃ is the 3×3 honeycomb: girth 6, no 4-cycles, hence Q7-free. Direct check: every subcube meets D₃ in ≤ 6 points (corner sums s+ε·d, d ∈ {±1}³, hit {0,1} at most 6 times).
- So **D₃ (18 points, 9+9+9 lines, inside ⟨3,3,3⟩) is the smallest honeycomb test**, below D₄ (32 points).
- Its rank lies in [10, 18], by Lemma 2 below.
- D₃ minus one line is still a core (checked: the four affected points are pairwise non-collinear because a+b, 2a, 2b, a−2b, b−2a ≠ 0 in Z₃²). So the restriction-plus-peeling lower bound gives nothing.

**Size caps (PROVED, double counting: each point lies in 8 subcubes, resp. 4).**
- Q7-free S ⊆ [3]³ has |S| ≤ 20; D₃ attains 18.
- Q7-free S ⊆ [2]×[3]×[3] has |S| ≤ 13.

## 2. Lemma 2: weak general lower bound (PROVED)

If every x-line of S has degree ≥ 2, then R(T_S) ≥ #x-lines + 1.

Proof.
- The x-slices M_ℓ have pairwise disjoint supports, and each support is a partial permutation with ≥ 2 entries.
- For p, q on line ℓ, the positions (y_p, z_q) and (y_q, z_p) are not in supp T_S: a point on y-line y_p and z-line z_q would force k_p = k_q.
- So every nonzero element of span{M_ℓ} has a nonsingular 2×2 minor and rank ≥ 2. Rank = dim would force the span to be spanned by rank-one matrices. ∎

For D_n and every bipartite degree-2 core this gives only N+1.

## 3. Prism family P_m (PROVED bounds)

**Definition.** P_m = ⟨m,2,m⟩ restricted to the z-support F = a 2m-cycle in K_{m,m}. Its point graph is C_{2m}×K₂, with 4m points. Each vertex lies on 2 squares and one 2m-gon, so P_m is Q7-free for m ≥ 3 (P₂ = ⟨2,2,2⟩).

**Bilinear form.** Cycling the factors, P_m computes Y·Z for a full 2×m matrix Y and Z = diag(d) + Π·diag(d′), with Π an m-cycle. The output is (YZ)_{j,i} = y_{j,i}d_i + y_{j,πi}d′_i.

**Thm P.** 3m − 2 ≤ R(P_m) ≤ 4m.

Proof of the lower bound.
- Substitute the m slices d_i one at a time. Each slice is nonzero, since the d-slices are independent. This gives R ≥ m + R(T′), where the o_{j,i}-slices of T′ are y_{j,πi}⊗d′_i + Σ_{i′} λ_{i′i} y_{j,i}⊗d′_{i′}.
- Suppose Σ_i c_i·slice(o_{j,i}) = 0 for one fixed j. The coefficient of y_{j,w}⊗d′_v forces:
  - c_w λ_{vw} = 0 for v ≠ π⁻¹w;
  - c_{π⁻¹w} + c_w λ_{π⁻¹w,w} = 0.
- So c is determined by one value around the single cycle π. The kernel has dimension ≤ 1 for each j, so the O-flattening has rank ≥ 2m − 2. ∎

The smallest case P₃ (12 points, in [3]×[2]×[3]) has R ∈ [7, 12].

## 4. All-deficient 2×2×n masks (G4 §2.3b), classified and reduced

Every layer P_k is a 3-subset of [2]², so it misses one cell τ_k. Call τ_k the layer's **type**; there are 4 types.

**Prop A (PROVED, every ring).** S is peelable (R = 3n) unless all four types occur. If all four occur, S is a core.

Proof.
- In a 3-point layer, the two cells adjacent to the missing cell carry one private line each. The opposite cell carries none.
- If the type opp(i,j) is absent, Move(x_ij) applies. Then Move(x_{ij′}) and Move(x_{i′j}) apply, and the rest peels (checked for the type-D-absent case; the other cases follow by symmetry).
- If all four types are present:
  - every x-line passes through an opposite cell, so no x-move applies;
  - every 2-point y- or z-line also passes through its layer's opposite cell, so no y- or z-move applies. ∎

So the G4 test family reduces to the four-type cores. The minimum is **A4**: one layer of each type, 12 points, Q7-free.

**Thm A4 (PROVED, every field): R(A4) = 8 + min_{η,θ} R(T′(η,θ)) ∈ {11, 12}.**

Setup. Write X = [[a,b],[c,d]], with layers A, B, C, D missing a, b, c, d respectively.
- There are 8 private lines (2 per layer) and 4 opposite points, carrying d·p₂, c·q₁, b·r₂, a·s₁.

The 8 private slices are rank-one matrix units on the remaining lines, so substitution is exact.
- (≥) Substitute all 8 private lines. Y first, then Z; the junk never lands on a private line.
- (≤) Write T = T′ + Σ (e_ℓ − η_ℓ) terms, which gives 8 rank-ones.

The result is the 4×4×4 tensor

T′ = Σ_{t=1}^{4} x_t y_t z_t + x₃η₁z₄ + x₄η₂z₃ + x₁η₃z₂ + x₂η₄z₁ + x₂y₄θ₁ + x₁y₃θ₂ + x₄y₂θ₃ + x₃y₁θ₄,

with η ∈ span(y), θ ∈ span(z) free. Equivalently, x_t-slice A_t = E_tt + (free row ρt) + (free column σt), with σ = (12)(34) and ρ = (13)(24).

- **R(T′) ≥ 3.**
  - The column vectors e₁+αe₃, e₂+βe₄, e₃+γe₁, e₄+δe₂ (from A₁..A₄) lie in V = span{v_r}.
  - The row vectors e₁+α′e₂, e₂+β′e₁, e₃+γ′e₄, e₄+δ′e₃ lie in W.
  - R ≤ 2 forces αγ = βδ = α′β′ = γ′δ′ = 1 and dim V = dim W = 2.
  - Then every A_t is rank one: A₁ = v⊗f, A₂ ∝ p⊗f, A₃ ∝ v⊗g, A₄ ∝ p⊗g. These are linearly independent, so the X-flattening has rank 4, a contradiction.
- **R(T′) = 3 is impossible in the generic branch** (exactly one of αγ = 1, βδ = 1 and exactly one of α′β′ = 1, γ′δ′ = 1; the four combinations are one orbit under the Klein symmetry).
  - V = span{v, e₂, e₄} and W = span{f, e₃, e₄}. This forces A₁ = v⊗f, and A₂, A₃, A₄ into explicit 3×3 shapes.
  - A dependency forces A₄ = r₂A₂ + r₁A₃ with 1 = r₂p₃ + r₁q₃.
  - span{A₁, A₂, A₃} is spanned by rank-ones only if p₂ = p₃ = q₂ = q₃ = 0, a contradiction.
- **OPEN:** the degenerate branches, where both V-products or both W-products equal 1. R(A4) = 11 iff one of them yields rank 3.

So A4 saves at most 1, and CONJ Q on A4 is a finite 4×4×4 question.

## 5. Kills (each checked by hand)

| id | route | verdict |
|---|---|---|
| K1 | Kronecker powers of a Q7-free mask with R̲ < \|S\| (e.g. Bini) give R < \|S\| asymptotically | KILLED. Lemma: S⊠S′ ⊇ Q7 iff a factor has Q7, or one factor has a full {a,b}-rectangle and the other a c-line. A line ⊠ a line is a rectangle. So for any core, S^{⊠3} ⊇ (x-line)⊠(y-line)⊠(z-line) = ⟨2,2,2⟩. PROVED |
| K2 | Border-rank analogue "R̲ = \|S\| iff Q7-free" | KILLED by the 6-point Bini mask (Q7-free, R̲ ≤ 5; Bläser survey §6 via [M4](LiteratureAndBounds.md), second-hand) |
| K3 | D₃ collapses to rank 9 over C by Fourier (coefficient c(ψ,φ) = 1 + ω^{−(ψ₁+φ₂)} never vanishes) | KILLED. c is not of product form (needs \|g\| constant on Z₃), and Lemma 2 gives ≥ 10 anyway |
| K4 | Laderman restriction ⟨3,3,3⟩ − T_{i+j+k≡2} for D₃ | KILLED. It needs a 23-term decomposition containing ≥ 8 of the 9 deleted triangles. Implausible, and not pursued further |
| K5 | Restriction + peeling lower bound for D_n | KILLED (D₃ minus a line is still a core) |
| K6 | Substitution in one direction only proves R(D_n) = 2N | KILLED. The adversarial λ make the residual pencil diagonalisable, so the method caps near N + O(1) per pass |

## 6. Status table

| statement | status |
|---|---|
| Def + equivalences (§0) | PROVED |
| Degree-2 dictionary, T(G;a,b) realisability, Q7 ⇔ order-2 generator | PROVED |
| D₃ Q7-free (corrects [M3](CoreCalculus.md)), caps 20 / 13 | PROVED |
| Lemma 2 | PROVED |
| Thm P: 3m−2 ≤ R(P_m) ≤ 4m | PROVED |
| Prop A (all-deficient classification) | PROVED |
| Thm A4: R(A4) ∈ {11,12}, exact reduction, generic branch excluded | PROVED; degenerate branches OPEN |
| CONJ Q | OPEN. Smallest open instances: A4 (12), BB12 (12), P₃ (12), D₃ (18) |

## 7. Weakest steps

1. Thm A4, generic branch: the 3×3 shapes of A₂, A₃, A₄ came from a hand case analysis (row ∈ W, column ∈ V). Re-audit A₄'s shape.
2. Prop A: the full peel was written out only for "type D absent"; the other cases rest on symmetry.
3. K2 relies on the Bini border-rank claim, which is second-hand.
4. Novelty: no literature search was done in this note. [M4](LiteratureAndBounds.md) found nothing on exact mask rank.

## 8. Next steps

- Finish the degenerate branches of T′. Each is a finite system: V ⊇ span{v, p}, plus at most one extra direction.
- R(A4) = 12 would be the first Q7-free core with a full rank proof beyond cactus and planar. R(A4) = 11 refutes CONJ Q.
- The same freeing reduction applies to BB12: its private lines are rank-one units. It should give BB12 = (#private) + R(small residual).
