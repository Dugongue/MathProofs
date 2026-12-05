# M1: NP-hardness of masked matmul rank over F_2 / F_q

> **Later corrections.**
> - Peeters' theorem, cited secondhand here, has since been read in source and reproved ([PeetersAndFreeingOverZ](PeetersAndFreeingOverZ.md)), so Theorem L is unconditional; that note also extends it to Z (P2).
> - Prop N holds over fields; over Z see [PeetersAndFreeingOverZ](PeetersAndFreeingOverZ.md).


Tags: [read] = checked in source this work; [read-2nd] = statement read in a secondary source this work, original not read; [mem] = from memory.

## 0. Sources

- Håstad, *Tensor rank is NP-complete* [read]: construction (slices V_i, S_i, M_i, C_l), Lemma 2–5, the JaJa/[HK] elimination steps.
- Shitov 1611.01559: used only via [S1](SynthesisOverRings.md)/[S4](BudgetWindows.md)'s reading.
- Chawin–Haviv, *Improved NP-hardness of approximation for orthogonality dimension and minrank*, arXiv 2301.00732 [read]: Definition 2.5 (minrank: M represents digraph G if M_ii ≠ 0 and M_ij = 0 for distinct non-adjacent i,j), and §1 / §1.2: "it was proved in [35] that for every field F, it is NP-hard to decide if a given graph G satisfies minrk_F(G) ≤ 3".
- Peeters, *Orthogonal representations over finite fields and the chromatic number of graphs*, Combinatorica 16 (1996) [read-2nd, via Chawin–Haviv; original NOT read].
- Web searches (no identity): "partial matrix multiplication tensor rank NP-hard", "tensor rank Latin square / linear support NP-hard". Nothing found on masked-matmul rank complexity or on rank of linear-support 0/1 tensors.

Notation. Mask S ⊆ [n]×[m]×[p], T_S = Σ_{(i,j,k)∈S} x_ij⊗y_jk⊗z_ki. For a cell c = (i,k) let J(c) = {j : (i,j,k) ∈ S}. Block j = rows {x_ij}_i × columns {y_jk}_k of the X×Y grid. Field F throughout unless stated.

**JaJa/Steinitz lemma (used repeatedly; PROVED, any field).** If T has z-slices A_1..A_s, B_1..B_t with B_1..B_t rank one and linearly independent, then rank T = t + min_λ rank_tensor(A_i − Σ_u λ_iu B_u)_i.
Proof. (≤) A decomposition of the reduced tensor plus the t terms B_u⊗(g_u + Σ_i λ_iu g_i). (≥) A rank-r decomposition puts all slices in L = span{N_1..N_r}, N_t rank one. Steinitz exchange: the independent B's in L can replace t of the N's, leaving N' (r − t of them) with span(B, N') = L. Then A_i − Σλ_iu B_u ∈ span N' for suitable λ, so the reduced tensor has rank ≤ r − t. ∎

## 1. Theorem L (PROVED mod Peeters): rank of linear-support 0/1 tensors is NP-hard over every field

For a graph G = ([N], E), with E⃗ the set of ordered pairs (u,v), u ≠ v, uv ∈ E, let

T_G = Σ_u e_u⊗f_u⊗g_0 + Σ_{(u,v)∈E⃗} e_u⊗f_v⊗g_uv ∈ F^N⊗F^N⊗F^{1+|E⃗|}.

(a) T_G is a 0/1 tensor with linear support: every slice in every direction is a partial permutation matrix (x-slice u has entries (f_u,g_0), (f_v,g_uv): distinct columns and symbols; y-slices symmetric; z-slices are I and single units). Equivalently its support is a partial Latin square (rows u, columns v, symbol 0 on the diagonal, symbol uv at cell (u,v)).
(b) rank_F T_G = |E⃗| + minrk_F(G).
(c) Hence "rank T ≤ r" for 0/1 tensors with linear support is NP-hard over every field F, and NP-complete over every finite field.

Proof. (b) The slices g_uv are the distinct matrix units E_uv: rank one, independent. JaJa: rank T_G = |E⃗| + min_λ rank(I + Σ λ_uv E_uv). Matrices I + Σλ_uv E_uv are exactly the representations of G with unit diagonal. Every representation M (M_ii ≠ 0) becomes one with unit diagonal after scaling row i by M_ii^{-1}: rank and the zero pattern are unchanged. So the minimum is minrk_F(G) (Def. 2.5 of Chawin–Haviv). (c) G ↦ (T_G, |E⃗|+3) is polynomial; Peeters: minrk_F(G) ≤ 3 is NP-hard for every field. NP membership over F_q: a decomposition is the certificate. ∎

Self-audit, smallest cases. K_1: T = e⊗f⊗g, rank 1 = 0 + 1. ✓. Two isolated vertices: T = I⊗g_0, rank 2 = minrk = 2. ✓. K_2: 3 independent slices give rank ≥ 3; minrk(K_2) = 1 (all-ones matrix) gives ≤ 2 + 1. ✓. Over F_2 the tensor is literally 0/1, so Håstad's ±1 issue does not arise.

Matmul reading. T_G is the bilinear map (x,y) ↦ (x·y, (x_u y_v)_{(u,v)∈E⃗}): an inner product together with selected off-diagonal entries of the outer product. Equivalently it is masked ⟨N,1,N⟩ with all diagonal output variables z_uu identified to one output. So identifying output variables of a masked product (summing outputs) makes rank NP-hard. Distinct output variables is exactly what is still missing.

Novelty. Not found in the literature or in this repository. It is Derksen's completion-to-tensor trick applied to Haemers/Peeters minrank, so probably folklore-level. It does, however, settle the intermediate class named in BRIEF-R2 ("sparse 0/1 tensors with linear support"): **masks sit strictly inside an NP-hard class.** By M1, masks ⊆ linear supports. The inclusion is strict (Z/3 group tensor; also T_G, see C10). The whole gap is the M1 co-occurrence condition.

Weakest step: Peeters' theorem is taken from a secondary statement (Chawin–Haviv §1, read), not from the 1996 paper.

## 2. Proposition N (PROVED): positional normal form

rank T_S = s_1 + min_W rank(K_S + W), where:
- s_1 = #{cells c : |J(c)| = 1};
- K_S has one z-slice per cell c with |J(c)| ≥ 2, namely Σ_{j∈J(c)} E^{(j)}_c (the same cell c in every block of J(c));
- W ranges over tensors supported on the fibres (x_ij, y_jk, ·) with |J(i,k)| = 1, independently in every slice.
Every fixed entry of K_S occurs at the same cell in every block that carries it ("positional consistency"). Wildcards sit exactly at the singleton cells, and those cells are 0 in all other blocks.
Proof. A z-variable z_ki occurs in |J(i,k)| triangles. The singleton ones have distinct unit slices; apply JaJa. ∎
This is M3 with the bookkeeping made explicit. Slices of K_S are independent (each has a fixed 1 at a cell where all other slices are fixed 0), so rank ≥ #core cells.

## 3. Lemma R (PROVED): wildcard reachability

Call a freeing step valid if the freed slices are, at that moment, fixed (no wildcard), rank one and linearly independent. Every completion problem reachable from T_S by valid freeing steps (in any directions, in any order) has:
- a fixed part T_{S'} for a sub-mask S' ⊆ S;
- a wildcard set equal to the union, over freed triangles (i,j,k), of the fibre in the freed direction:
  - z-freed: (x_ij, y_jk, ·), an in-block cell, in every z-slice;
  - x-freed: (·, y_jk, z_ki), the whole column y_jk of the single slice z_ki;
  - y-freed: (x_ij, ·, z_ki), the whole row x_ij of the single slice z_ki.

Proof. A fixed slice of a mask in any direction is a matching (one entry per block, by M2). It is rank one iff it is a single unit, i.e. its variable is a singleton in the current fixed support. JaJa removes that triangle from the fixed part (S' shrinks; a subset of a mask is a mask) and adds exactly its fibre to W. Induction on the number of steps. ∎

Consequence (one-entry-per-block wall). In any reachable problem:
- every fixed slice, in every direction, has at most one fixed entry per block;
- every isolated (non-line) wildcard lies in-block.

## 4. Kills (details beyond the search log (not included))

- **C6 (Derksen/Peeters into masks).** T_G needs a slice (I) with N fixed entries plus isolated wildcards at off-diagonal cells (u,v).
  - If cell (u,v) were in-block, then rows u, v and columns u, v would share a block, so I would have two fixed entries in one block: contradicts §3.
  - Line wildcards make the whole row or column u free, including the diagonal 1, which deletes the vertex.
  - The same wall blocks Shitov's B(F), whose * pattern is not in-block either.
- **C10.** T_G is a mask iff E = ∅. The X–Z co-occurrence graph is connected via g_0, so κ_CA is constant on X. κ_AB is constant on each connected component of G. So injectivity of (κ_CA, κ_AB) fails as soon as some component has an edge.
- **C8 (coloured minrank).** Take a proper colouring V = ⊔V_t, slices D_t + W_t with D_t = Σ_{u∈V_t} E_uu, and wildcards on E in every slice. This form is admissible as far as blocks go.
  - Lower bound μ ≥ minrk(G): the sum of the slices is a representation, and it lies in the span of any cover.
  - The natural upper bound (slice t = rows V_t of a rank-ρ representation) has x-slices of rank one supported on distinct rows, so its tensor rank is Σ_t rank(rows V_t of M) = N.
  - On K_{2,2} with the bipartition: candidate 4 = N against minrk 2. An earlier claim of rank 2 was my arithmetic error, caught in self-audit.
  - So no rank-exact link was found.
- **C1 (Håstad linearisation).** Håstad's reduction from T to T̃ to T̄ frees rank-one slices that are not units (rows 3..n+2m+2 are rank-one 1-slices with two entries, e.g. row 2+i = (e_2i + e_2n+i)⊗M_i). That is what produces the coupled unknowns k_i1(e_2i + e_2n+i). By §3 masks only ever free units, so coupled wildcards are unavailable. Splitting the colliding coordinates destroys the rank-one relations (V_i − M_i) that Lemmas 4–5 rely on.

## 5. Where every route stops (exact)

The open statement is MASKRANK_{F_q} NP-hard (OPEN).

1. **The wall.** All exact lower-bound technology used in Håstad, Derksen and Shitov is JaJa freeing plus span/independence arguments. On masks, freeing yields only sub-masks with in-block cells or whole-line wildcards (Lemma R). Every known hard completion pattern (Peeters minrank, Shitov B(F), Derksen) needs isolated off-block wildcards in a slice whose fixed entries span several blocks.
2. **Hardness is available just outside.**
   - Linear-support 0/1 tensors are NP-hard (Thm L).
   - So is masked ⟨N,1,N⟩ with diagonal outputs identified.
   - The missing ingredient is a rank-exact gadget that simulates an off-block wildcard (or an output identification) using only distinct triangles.
   - Such a gadget must be genuinely tensorial, using ≥2 shared slices in every direction with Strassen-type off-block cancellation, because single-shared-slice cores are trivial (C7).
   - Its correctness proof cannot be JaJa-only. It needs a substitution or independence argument in the style of Håstad's Lemma 3.
3. **Smallest place hardness can live.**
   - It needs at least two shared variables in each of the three directions (M4 and its cyclic versions), since otherwise rank = |S|.
   - ⟨2,2,2⟩ (8 triangles, rank 7) is the known instance of rank < |S|.
   - A gadget for (2) would have to contain such a configuration.
4. **Lead for M2 (Z).** rank_Z T_G is the unit-diagonal integer minrank plus |E⃗|. Row scaling by M_ii^{-1} is not available over Z. So "unit-diagonal minrank ≤ 3 over Z" (a 0/1/* completion pattern) is a natural Σ1 candidate for linear supports. Its decidability is unknown to me, and it hits the same mask wall.

## 6. Weakest steps

- Thm L rests on Peeters via a secondary statement.
- Lemma R covers only valid (JaJa) freeing steps. A cleverer lower-bound argument on masks is not excluded, which is exactly why MASKRANK stays OPEN rather than being killed.

Kill count: 7 (C1, C2, C6, C7, C8, C9, C10). PROVED: Thm L (mod Peeters), Prop N, Lemma R. OPEN: C11.
