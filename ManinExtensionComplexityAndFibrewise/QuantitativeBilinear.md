# How many unknowns and rows Manin's bilinear problem needs

**Status.** Written, audit pending: these arguments have not yet been independently re-derived. Items marked SKETCH or OPEN are not claimed. Bounds marked "(cited, not re-checked)" depend on statements from the literature that were not re-read.

Base result: Manin's Conjecture 7.2 ([BilinearDiophantineUndecidability/PROOF.md](../BilinearDiophantineUndecidability/PROOF.md), [TopThirtyExtensions/Manin.md](../TopThirtyExtensions/Manin.md)).

**Related repository work.**
- [Top100InformalProofs/36](../Top100InformalProofs/36/single-equations-class-two.md) gives the dictionary between single equations in torsion-free class-two nilpotent groups and the image of the commutator map, a bilinear map (Theorems A and C there), and [its companion file](../Top100InformalProofs/36/single-equations-free-class-two.md) proves single equations decidable in free class-two nilpotent groups. These are the group-theoretic counterparts of "one pair = image" (§1) and of the recursive-image results in §3.
- A1, the one-parameter template (one fixed coefficient array, right sides c₀ + t·c₁, undecidable in t), is [PortfolioTop30/ManinExtensions.md §4](../PortfolioTop30/ManinExtensions.md) and is not new here.

## Conventions

B: U = Z^m × V = Z^n → W = Z^p is nonzero. Q-BLIN_r(B) is Q-BLIN(B) with r unknown pairs (u_1..u_r, v_1..v_r); rows are Σ_ij a^q_ij B(u_i,v_j) = c_q.
- ρ(B) := min{r : Q-BLIN_r(B) is undecidable}.
- σ(B) := min{s : Q-BLIN(B) with s rows (any number of pairs) is undecidable}.
- Q-DIFF = Q-BLIN(I_1), I_1(x,y) = xy on Z × Z; ρ_k := ρ(I_k).

**Gram reformulation.** With X = (B(u_i,v_j))_ij and S_r(B) the set of realisable X, Q-BLIN_r(B) asks whether (X₀ + K ⊗ Z^p) ∩ S_r(B) ≠ ∅, where K ⊂ Z^{r×r} is the saturated kernel of the coefficient array.

## 1. Elementary reductions

- **One pair = image.** Q-BLIN_1(B) is many-one equivalent to membership in Im B. So ρ(B) = 1 iff Im B is not recursive.
- **One row = weighted images.** If the coefficient array has Smith form diag(α_1..α_k), unimodular substitutions turn one row into membership in Im(⊕_l α_l B), a map with the same p. For p = 1 one row is always decidable (Im B = d_1Z, so the weighted sum is gcd(α)·d_1Z).
- **Rows = components.** All images of bilinear maps with p components are uniformly recursive iff p-row Q-DIFF is decidable.
- **Torsion removal.** For B: U × V → Z^p ⊕ Z/N, the map B″((u,a_1,a_2),(v,b_1,b_2)) = (B_free(u,v), B_t(u,v) + N(a_1b_2 − a_2b_1)) has the same image membership problem; it costs +2 in m and n and +1 in p and preserves alternation.

## 2. Bilinear forms (p = 1): ρ is the rank plus a bounded constant

Let D be the matrix of B with Smith form diag(d_1..d_k, 0), k = rank B.

**Lemma G.** S_r(D) = {X ∈ Z^{r×r} : rank X ≤ k and d_j | e_j(X) for all j ≤ min(r,k)}, where e_j(X) are the invariant factors of X.

*Proof.* X = A·diag(d)·Bᵀ with A, B ∈ Z^{r×k} arbitrary. (⊇) Write X = P diag(e) Q and X = [P|0]·diag(d)·(diag(e_j/d_j)Q), padding when r > k. (⊆) At a prime ℓ and t ≫ 0, Im(X mod ℓ^t) is a submodule of the image of diag(d) mod ℓ^t, so its type is dominated partwise (Hall), giving v_ℓ(e_i) ≥ v_ℓ(d_i) for i ≤ k and e_i = 0 for i > k. ∎

(Determinantal-divisor majorisation alone is not enough: for d = (1,4), diag(2,2) ∉ S_2.)

**Theorem P1.** For every p = 1 form B of rank k:
- (a) ρ(B) ≥ k + 1: for r ≤ k the rank condition is vacuous, and the problem is an affine lattice meeting a computable union of residue classes mod d_k.
- (b) ρ(B) ≤ ρ_1 + k − 1.
- (c) If B/d_1 has s unit invariant factors, ρ(B) ≤ ρ_s + k − s.
- (d) ρ_{k+1} ≤ ρ_k + 1, so ρ_k − k is nonincreasing.

*Proof of (b), (c).* WLOG d_1 = 1. Map an I_s-instance on Z ∈ Z^{r×r} to the D-instance on Y = [[Z,0],[0,d_k I_{k−s}]] (all blocks imposed by rows). rank Y ≤ k iff rank Z ≤ s, and the divisibility conditions hold automatically. (d): use diag(X, 1). ∎

**Theorem P2 (tightness for large rank).** For N × N integer matrices, rank ≤ N − 1 iff det = 0. By Valiant's universality of the determinant, a universal Diophantine polynomial P(κ;z) is the determinant of an affine matrix whose entries are variables (disjoint, coefficient 1) or constants, with κ only in constant entries; that family is a saturated affine lattice cut out by rows. So Q-BLIN_N(I_{N−1}) is undecidable for N = dc(P), and with (d), **ρ(I_k) = k + 1 for all k ≥ k₀ := dc(P_univ) − 1**. By (c), every p = 1 form with at least k₀ unit factors has ρ = rank + 1, e.g. unimodular symplectic forms J_g with 2g ≥ k₀. k₀ was not computed.

**Barrier (sums of three cubes).** The layered branching program for x³ + y³ + z³ − κ has 10 vertices, so it is a 9 × 9 determinant. Hence deciding Q-BLIN_9(I_8), or proving ρ(B) ≥ k + 2 for some rank-k form with ≥ 8 unit factors, would decide which integers are sums of three cubes, for which no algorithm is known. The open window is k ∈ {2,…,7} at r = k + 1.

**Q-DIFF.**
- ρ_1 ≥ 3: two pairs give one quadratic equation ad = bc on an affine lattice of 2 × 2 matrices, decidable by Siegel / Grunewald–Segal.
- ρ_1 ≤ 2002 (cited, not re-checked): from Jones's (4, 58) universal system over N, Lagrange's four squares and quadratisation; a crude count.
- Q-DIFF_6 already contains the three-cubes problem (§4), so ρ_1 ≥ 7 is out of reach.
- ρ_1 = 3 iff images of all maps Z³ × Z³ → Z^p are uniformly recursive: OPEN.

**Theorem R (no uniform row bound).** For β: Z^m × Z^n → Z^s with span_Z Im β = L of rank s′, Im(β^{⊕2s′}) = L.

*Proof.* Λ(x) := β(x, Z^n) is a lattice and Σ_i Λ(e_i) = L. Choose s′ basis vectors giving finite index E, then for each prime ℓ | E at most s′ further vectors spanning L/(L₁ + ℓL) (Λ(x) mod ℓL depends only on x mod ℓ); combine these by CRT into s′ vectors. The quotient L/(L₁ + ΣΛ(x′_j)) vanishes mod every ℓ | E and has order supported on those primes, so it is 0 by Nakayama. ∎

**Corollary R1.** If, after normalising d_1 = 1, some invariant-factor value occurs with multiplicity ≥ 2s, then s-row Q-BLIN(B) is decidable. In particular σ(I_k) ≥ ⌊k/2⌋ + 1, so no fixed number of rows suffices for every B (per-B finiteness still holds).

## 3. When is Im B recursive

- p = 1: always (Im = d_1Z).
- **Theorem T2.** If min(m,n) ≤ 2, Im B is recursive for every p. With m = 2 and B(x,y) = M(x)y, Heger's criterion (equal rank and equal gcd of maximal minors for M and [M|c]) reduces membership to finitely many rank-drop directions plus an equation F(x) = ±(bounded rational) for a binary form F on residue classes, decided by Thue–Baker, Pell orbits, or linear algebra. (Baker/Thue and Heger cited, not re-checked.) So ρ(B) ≥ 2 whenever p = 1 or min(m,n) ≤ 2.
- **Proposition T3 (SKETCH).** For p = 2, if one of the rank-≤1 loci {x : rank B(x,·) ≤ 1}, {y : rank B(·,y) ≤ 1} has codimension ≥ 2 or is everything, Im B is recursive (Ekedahl sieve plus p-adic quantifier elimination). The case where both loci are hypersurfaces is OPEN; it is the case left open in Duchin–Liang–Shapiro (arXiv:1401.2471) of several quadratic equations, equivalently single commutator equations in class-2 groups with [G,G] ≅ Z².
- **Non-recursive images (known).** Roman'kov (J. Group Theory 19 (2016) 497–514) gives a finitely generated class-2 nilpotent group with undecidable commutator equation [X₁,X₂] = g; with torsion removal this is an explicit alternating B with ρ(B) = 1. The same follows from Manin's Lemma 7.4 applied to a one-parameter universal system. Any B with non-recursive image has p ≥ 2 and min(m,n) ≥ 3.

## 4. The explicit three-cubes map

Let β: Z⁶ × Z⁵ → Z⁸,

  β = (x0y0, x1y0−x0y1, x2y0−x0y2, x3y0−x0y3, x4y0−x1y1, x5y0−x2y2, x0y4−x3y3, x4y1+x5y2+x3y4).

Then (1,0,0,0,0,0,0,κ) ∈ Im β iff κ is a sum of three integer cubes (x0 = y0 = ε forces x_i = εX_i etc., and the last entry is ε(X³ + Y³ + Z³)). So recursiveness of this one image, of all 8-component images, or of Q-DIFF_6, is at least as hard as the three-cubes problem.

## 5. Other natural maps

- **Common rank-one corner** (Manin's Remark 7.10(2)), any p: ρ(B) ≤ max(m,n) + ρ_1. After frame normalisation the rows B(u_i, b_j) = 0 (j ≥ 2) force u_i ∈ Z·a_1, so the line embedding of Manin's first version is valid exactly here (see [HistoryOfLemma72.md](HistoryOfLemma72.md)).
- **B_{O_K} and unital orders.** Im = O_K, so ρ ≥ 2. ρ ≥ 3 is a SKETCH, conditional on decidability of single quadratic equations over O_K. ρ is finite (Koymans–Pagano) but not explicit. B_{O_K} has no rank-one corner.
- **Alternating forms.** For p = 1, rank 2g, with independent u, v: ρ ∈ [2g + 1, 2g + ρ_1 − 1], and ρ = 2g + 1 for unimodular J_g with 2g ≥ k₀. The free class-2 map Λ²: Z^q × Z^q → Λ²Z^q has recursive image (decomposable bivectors), so ρ ≥ 2.

## Summary table

| Quantity | Lower | Upper | Obstruction to raising the lower bound |
|---|---|---|---|
| ρ_1 | 3 | 2002 (cited) | 7 would decide sums of three cubes |
| ρ(I_k), all k | k + 1 | k + ρ_1 − 1 | for k ≥ 8, k + 2 would decide three cubes |
| ρ(I_k), k ≥ k₀ | k + 1 | k + 1 | exact |
| σ(I_k) | ⌊k/2⌋ + 1 | — | |
| min(m,n) for a non-recursive image | 3 | ≤ 2002 (cited) | 6 would decide three cubes |

## OPEN

- Compute k₀ (an explicit universal polynomial and its determinantal complexity).
- The p = 2 double-hypersurface case.
- The window k ∈ {2,…,7} at r = k + 1.
- Whether Roman'kov's torsion-free form is stated in the original.
