# M3: devil's advocate. Where MASKRANK is easy

> **Later corrections.**
> - Conjecture Q stated here (a mask saves a product iff it contains Q7) is **false**: [BB12AndBiniBundles](BB12AndBiniBundles.md) gives a Q7-free mask BB12 with R = 11 < 12.
> - The core equation and the freeing steps are proved over **fields**. JaJa freeing over Z is open ([PeetersAndFreeingOverZ](PeetersAndFreeingOverZ.md)), so over Z only the inequalities that pass through rank over Q survive.
> - D3 is Q7-free (see [ConjectureQ](ConjectureQ.md)), so it is a smaller test case than D4.


Pure mathematics, informal proofs. ## 0. Grid picture (used everywhere below)

A mask S ⊆ [n]×[m]×[p] is a set of grid points. The variables are the axis-parallel **lines** through points of S:

| variable | line |
|---|---|
| x_ij | the k-line at (i,j) |
| y_jk | the i-line at (j,k) |
| z_ki | the j-line at (k,i) |

The point (i,j,k) contributes the term x_ij⊗y_jk⊗z_ki. Two triangles share a variable iff the points differ in exactly one coordinate. This is M1 restated: every subset of the grid is a mask.

The **degree** of a line is the number of points of S on it. A line of degree 1 is **private**. A point is **interior** if all three of its lines have degree ≥ 2.

Facts:
- The x-slices have disjoint supports, so the ordinary flattening bound is max(#x-lines, #y-lines, #z-lines).
- The incidence graph B(S) (points versus lines) has girth ≥ 8:
  - a 4-cycle would mean two points sharing two lines, which linearity forbids;
  - a 6-cycle would mean three points pairwise collinear along three distinct lines. Their directions must be pairwise distinct, but going p→q→r→p by changing coordinates i, j, k once each cannot return to p.

## 1. Theorem 1, the exact Move rule (PROVED over every field)

**Statement.** Let v be a line of S. Suppose every point t on v has a private line p_t ≠ v. Then

rank T_S = deg(v) + rank T_{S ∖ star(v)},

where star(v) is the set of points on v.

**Proof.**
- (≤) T_S = T_{star(v)} + T_{S∖star(v)}, and rank T_{star(v)} ≤ deg(v).
- (≥) Use the substitution lemma: if T = Σ_α e_α⊗M_α and M_{α0} ≠ 0, then rank T ≥ 1 + rank Σ_{α≠α0} e_α⊗(M_α + λ_α M_{α0}) for some scalars λ. (Proof: kill the α0-coordinate of one decomposition term. Shitov Lemma 9 / JaJa; standard.)
- Substitute p_{t_1}, …, p_{t_d} in turn.
  - Step s removes the term t_s, which is the only term on p_{t_s}, because p_{t_s} is private.
  - Step s adds terms e_α⊗(current slice of p_{t_s}).
  - That slice is the matrix unit of t_s's two other legs, plus earlier same-direction matrix units. Their supports are disjoint, so the slice is nonzero and every step gains +1.
  - Each of those matrix units has v as one of its two coordinates, so every added term contains v.
- Finally restrict v ↦ 0. Restriction never raises rank. It kills every added term and leaves exactly T_{S∖star(v)}. ∎

**Over rings.** Over a nonzero commutative ring A, rank_A ≥ rank_{A/𝔪}.

**Corollary 1a (PROVED).** If repeated Moves empty S ("S is peelable"), then rank_A T_S = |S| for every nonzero commutative ring A, including Z and F_2.

## 2. Theorem 2: unique core and the polynomial kernel (PROVED)

**Stability.** Moves stay valid when points are removed, since privacy only grows.

**Uniqueness of the core.** Let C be a terminal set of one maximal Move sequence, and let any other sequence make the move Move(v) on a set S_1 ⊇ C. If C met star(v), then Move(v) would be valid in C, a contradiction. By induction C never loses a point, so C lies inside every terminal set. By symmetry the core κ(S) is unique, and greedy computes it in polynomial time.

**Theorem 2.** Over every field k,

rank_k T_S = (|S| − |κ(S)|) + rank_k T_{κ(S)}.

So MASKRANK_k is polynomially equivalent to MASKRANK_k restricted to cores. Over Z only the bounds rank_Q(core) ≤ rank_Z(core) are available, which gives
- |S∖κ| + rank_Q T_κ ≤ rank_Z T_S ≤ |S∖κ| + rank_Z T_κ.

**Core characterisation (PROVED).** S is a core iff both of the following hold:
- (a) every point has at most one private line (otherwise Move applies on one of its private lines);
- (b) every line of degree ≥ 2 contains an interior point.

**Consequence for M1/M2.** Pendant structure is rank-transparent (it adds exactly its size), so a hardness reduction must produce cores. Private lines in a core sit only at points whose two other lines are shared: exactly the in-block wildcards of S1-M3 and M1's Lemma R.

## 3. Theorem 3: the minimum core is 7 points (PROVED)

**Claim.** Every nonempty core has ≥ 7 points.

**An interior point exists.** Any point has a non-private line by (a), and that line contains an interior point by (b).

**Setup.** Take an interior point p = (1,1,1) and one neighbour on each of its lines: a = (2,1,1), b = (1,2,1), c = (1,1,2). These are pairwise non-collinear.

**New points a′, b′, c′.**
- By (a), a has a non-private line ℓ_a not through p, so ℓ_a contains a point a′ ∉ {p, a, b, c}. Then a′ ∈ {(2,y,1), (2,1,z)}.
- Likewise b′ ∈ {(x,2,1), (1,2,z)} and c′ ∈ {(x,1,2), (1,y,2)}.
- Coincidences are possible only as a′=b′=(2,2,1), a′=c′=(2,1,2) or b′=c′=(1,2,2), and never all three at once. So |S| ≥ 6.

**Size 6 is impossible.** If |S| = 6, then up to symmetry S = {p, a, b, c, d = (2,2,1), c′}.
- The line (2,·,1) = {a, d} needs an interior point.
  - d is not interior: (2,2,·) contains no other point.
  - a is interior only if c′ = (2,1,2).
- But then the line (·,2,1) = {b, d} has no interior point: b would need (1,2,·) to contain a point other than b.
- So (b) fails, and no core has size 6.

**The 7-core Q7.** Q7 = {1,2}³ ∖ {one point}, the 2×2×2 subcube minus one corner.
- Every line through the missing corner becomes private. Each of the three neighbours of the missing corner gets exactly one private line.
- Each of the other 9 lines joins a neighbour to a non-neighbour, and all 4 non-neighbours are interior. So Q7 is a core.
- Uniqueness of the 7-core up to symmetry: SKETCH (partial case analysis only).

**rank Q7 = 6 over every nonzero commutative ring (PROVED).**
- (≤) Strassen's product M3 = a11(b12 − b22) is the trilinear term (a α^T)⊗(b β^T)⊗(c γ^T) with
  - a = α = e1;
  - b = e1 − e2, β = e2;
  - c = e2, γ = e1 + e2.
  All three pairings α·b, β·c, γ·a equal 1. Take the isotropy element (X,Y,Z) ↦ (PXQ⁻¹, QYR⁻¹, RZP⁻¹) with
  - P⁻¹ = [[1,1],[0,−1]];
  - Q⁻¹ = [[1,0],[−1,1]];
  - R⁻¹ = [[0,1],[1,0]].
  These are unimodular integer matrices, and they map this term to exactly x11⊗y11⊗z11: the scalars multiply to α·b · β·c · γ·a = 1. So ⟨2,2,2⟩ = x11y11z11 + 6 rank-one terms over Z, and rank_A Q7 ≤ 6 for every A.
- (≥) rank ≥ R⟨2,2,2⟩ − 1 = 6 over every field (Winograd 1971; cited from memory, not re-read), then pass to the residue field.

**Corollaries (PROVED).**
- **(3a)** Every mask with ≤ 6 triangles has rank exactly |S|, over every nonzero commutative ring.
- **(3b)** Saving s(S) = |S| − rank T_S is monotone under inclusion, because rank T_S ≤ rank T_{S′} + |S∖S′|. Hence every mask containing a Q7 pattern (7 points of some combinatorial subcube {i,i′}×{j,j′}×{k,k′}) saves ≥ 1. The minimal saving masks have exactly 7 triangles, and Q7 is one of them.
- **(3c)** A Q7 core plus any extra points: an 8-point core containing Q7 must be the full ⟨2,2,2⟩. An extra point outside the subcube can share lines with the cube in at most one direction, so it has two private lines and peels.

## 4. Theorem 4: cactus masks are peelable (PROVED)

**Statement.** Suppose no two cycles of the incidence graph B(S) share an edge (B is a cactus forest; this includes Berge-acyclic triangle hypergraphs). Then S is peelable, and rank_A T_S = |S| for every A.

**Proof.**
- If the core κ were nonempty, let B′ be its graph of points versus non-private lines. B′ is a subgraph of B, so it is still a cactus.
- In B′, points have degree 2 or 3, lines have degree ≥ 2, and every line is adjacent to a degree-3 point.
- Take a leaf block of a component. It is a cycle (a bridge leaf would force a degree-1 vertex) with ≤ 1 cut vertex c. Its non-cut vertices have degree 2, and the cycle has ≥ 4 lines because the girth is ≥ 8.
- Whether c is a point or a line, some line of the cycle has both neighbours non-cut degree-2 points. That violates (b). ∎

**Sharpness.** Q7 has B of treewidth 3: suppressing the degree-2 vertices of Q₃ minus a vertex leaves K₄. Whether tw(B) ≤ 2 implies peelable is OPEN.

## 5. Other classes, all peelable, so rank = |S| (PROVED)

- **Planar masks** (one index range of size 1, e.g. ⟨n,m,1⟩, ⟨1,m,p⟩ and their sub-masks): all lines in one direction are private, so Move applies on any line.
- **Masks with one direction entirely private**: trivial.
- **Upper-triangular 3×3 product** U₃ = {i ≤ j ≤ k} ⊆ [3]³, with 10 triangles. Explicit peel:
  - (1,1,1) and (3,3,3) have two private lines each;
  - then Move(x11), then Move(y33);
  - the remaining four points lie in the plane j = 2.
  So R(U₃) = 10 over every ring.
- **U₄ saves**: it contains the full subcube {1,2}×{2,3}×{3,4}, so R(U₄) ≤ 19.

## 6. The frontier: where flattenings fail versus where hardness can live

- **Ordinary flattening.** The smallest mask with rank > max-flattening is the "tripod" {p, a, b, c}: rank 4 against flattening 3. Strassen's equation still certifies border rank 4: one commutator [T₂T₁⁻¹, T₃T₁⁻¹] has rank 1, giving ≥ 3 + ½, so ≥ 4.
- **All flattening-type (border-rank) bounds.** The Bini–Capovani–Lotti–Romani mask (⟨2,2,2⟩ without z22; 6 triangles) has border rank ≤ 5 (Bläser survey §6, via [M4](LiteratureAndBounds.md)). By (3a) its rank is 6. So already at 6 triangles, rank exceeds every Koszul/Young-flattening bound, yet the Move calculus settles it exactly.
- **⟨2,2,2⟩.** Rank 7 = border rank (Landsberg 2006, cited), while Koszul gives 6 (Landsberg–Ottaviani, cited from memory).
- **Lesson.** "Rank exceeds flattening" is not where hardness lives. Substitution is a rank method and settles those cases. **Hardness must live in cores of size ≥ 7, with rank strictly below the trivial bound coming from Strassen-type cancellation.** This agrees with M1's "cancellation gadget needed".
- **Explicit Q7-free core.** D₄ = {(i,j,k) ∈ Z₄³ : i+j+k ∈ {0,1}}, with 32 triangles. Every line has degree 2, so every point is interior.
  - Q7-freeness: 7 of the 8 corners of a subcube need all three side lengths ≡ ±1. For n ≥ 4 the eight corner sums then hit {0,1} at most 6 times.
  - D₃ contains Q7, and D₂ = ⟨2,2,2⟩.
  - rank D₄ ∈ [16, 32] is UNKNOWN.

## 7. Conjecture and kills

- **CONJ Q (OPEN).** rank T_S = |S| iff S is Q7-free. If true, "does S save anything?" is in P (O(n⁶) check).
  - Consistent with: all masks ≤ 7 triangles; U₃; U₄.
  - First test: D₄.
- **KILLED: "rank = |S| − ν_{Q7}(S)"** (ν = maximum number of disjoint Q7 copies).
  - Consistent with ⟨2,2,n⟩: Alekseyev, R = ⌈7n/2⌉, and ν = ⌊n/2⌋ exactly, because each 4-point layer lies in at most one copy.
  - But ν(⟨2,3,3⟩) = 2 predicts 16, while Hopcroft–Kerr gives R ≤ 15. ⟨3,3,3⟩ (ν ≤ 3, Laderman 23) also fails.
- **BLOCKED: "bounded treewidth or small core components ⇒ P".** Cores can be disjoint unions, and rank is not known to be additive on them (Shitov 2017 refutes the direct-sum conjecture in general; additivity for copies of Q7 or ⟨2,2,2⟩ is not known to me). What does hold:
  - a core of total size ≤ c gives a P algorithm over F_q (brute-force table);
  - a single bounded core is non-uniformly in P over any field.
- **KILLED: "rank > flattening marks hardness"** (tripod; Bini mask).

## 8. Sources

- Read in this work: [S1](SynthesisOverRings.md), [M1](LinearSupportHardness.md), [M4](LiteratureAndBounds.md) (for the Bini mask, quoting Bläser's survey §6).
- Cited from memory, not re-read: Winograd 1971; Landsberg 2006; Landsberg–Ottaviani; Hopcroft–Kerr 1971; Alekseyev 1985; Laderman 1976; Strassen 1969 (the formula for M3 was checked by hand); Shitov 2017 (direct sum).
- Novelty: one web search ("partial matrix multiplication rank substitution") found Vrana 2408.15728 (asymptotic results only) and nothing on exact peeling or core calculi. The substitution lemma is classical. The Move rule, the core uniqueness, the 7-point minimum, rank Q7 = 6 and the cactus theorem appear to be new packaging. Novelty is not verified.

## 9. Weakest steps

1. Winograd's "R⟨2,2,2⟩ = 7 over every field" is cited from memory. It is needed for rank Q7 ≥ 6, and its failure would only lower that number.
2. Size-6 exclusion in Theorem 3: the case split was done by hand. Re-audit it.
3. The core reduction over Z is only two-sided bounds.
4. The Bini border-rank claim is second-hand, via M4.

Kill count: 3 (rank = |S| − ν; flattening-excess ⇒ hardness; bounded tw ⇒ P as provable now, which is BLOCKED).
