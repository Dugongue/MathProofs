# Flat-direction monotile constructions: odd prime dimension is necessary

## Headline

**Theorem A.** Goodman-Strauss (arXiv 2612.27578) specifies a marked L-tile by a "flat-direction" map f together with a transitive group Π of coordinate permutations. Such data exist in dimension n **if and only if n is an odd prime**.

**Theorem B.** In that case Π must lie in the affine group AGL(1,n). So Π contains an odd involution, which is what the paper's condition (5) asks for, **if and only if n ≡ 3 (mod 4)**. The proof of Theorem B uses the classification of transitive groups of prime degree.

Consequences for the preprint:
- The scheme cannot be pushed past odd primes.
- As written, the existence proof does not cover n = 5, 13, 17, 29, …, and this includes the case n = 5 named in its acknowledgments.
- Its chosen group ⟨s_a⟩ is not transitive, and its condition (5) contradicts its condition (3).

**Ranking.** This is a sharp threshold together with a precise error report on a new construction. It is not a theorem about a named open problem. An honest rank is about 40–50, below the current top 20.

On the poset side there is nothing to rank. Aguilera's preprint (arXiv 2612.27594) already claims the whole 1/3–2/3 conjecture, with a gap. The "serendipitous" family (arXiv 2612.29035) has balance constants above 0.3488, so it holds no counterexample. Independent enumeration confirms that preprint's 23-point record.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Theorem A: a transitive Π ≤ S_n and a map f satisfying Goodman-Strauss's conditions (3) and (4) exist iff n is an odd prime | PROVED (elementary; uses Jordan's derangement theorem) |
| 2 | Theorem B: for n an odd prime, every such Π is contained in AGL(1,n) for some identification of the coordinates with Z/n. Hence Π contains an odd involution iff n ≡ 3 (mod 4) | PROVED (uses the CFSG-based list of nonsolvable transitive groups of prime degree) |
| 3 | Proposition C: five precise defects in arXiv 2612.27578 (non-transitive Π; condition (5) contradicts (3); n ≡ 1 mod 4 not covered; the argument for condition (6) uses a minority property that fails for n ≥ 5 and must fail under pair-swapping symmetry; a fixable gap in Lemma 1.1). Its main corollary is therefore established by the written argument at most for primes n ≡ 3 (mod 4) | PROVED (as statements about the text) |
| 4 | Proposition D: the 1/3–2/3 targets. No counterexample exists in the serendipitous family. A "new class" theorem is subsumed by Aguilera's Theorem 1. The 23-point record poset Q of arXiv 2612.29035 and Peczarski's ladder minimum are confirmed | Mathematical part PROVED (from the cited theorems); numerical part enumeration-only |
| 5 | Remark E: single-tile periodicity under translations and under isometries, by dimension, and how it relates to the repository note IntegerTilingDecidability | Survey remark, no new theorem; no conflict found |

---

### Setting for items 1–3

This summarises arXiv 2612.27578 (Goodman-Strauss, *Strongly aperiodic monotiles in each odd prime dimension of Eⁿ*), Section 2.

- The coordinates of Eⁿ are indexed by [n] = {1,…,n}.
- Let R_n = {±1}ⁿ and let R* = R_n \ {±𝟏} be the set of "outer corners".
- A permutation π ∈ S_n acts on ρ ∈ R_n by (πρ)_{π(i)} = ρ_i.

A marked L-tile is built from 2ⁿ congruent decorated corners. The corner at ρ ∈ R* is placed by a permutation σ_ρ. By the paper's Lemma 2.4 ("dontmatter"), the tile depends only on the **flat coordinate** f(ρ) := σ_ρ(n) ∈ [n].

The paper requires a group Π ≤ S_n such that:

- (1) Π is transitive on [n].
- (3) f(πρ) = π(f(ρ)) for all π ∈ Π and ρ ∈ R*. This is the paper's σ_{π(ρ)}(n) = π(σ_ρ(n)).
- (4) f(−ρ) = f(ρ).
- (5) "For each i,j there is some odd permutation ω ∈ Π with [ω]² = ι such that σ_ρ(n) = σ_{ωρ}(n) for all ρ ∈ R*."
- (6) A "must match" condition, quoted in Proposition C(iv).

Condition (2), orientation, can always be met by changing σ_ρ by a transposition that fixes σ_ρ(n), because n ≥ 3. It plays no role below.

In the paper's existence lemma (Lemma 2.6, "markedLtilesexist"):
- μ(ρ) is the set of minority coordinates of ρ.
- f(ρ) := (Σ μ(ρ))·|μ(ρ)|⁻¹ mod n, with [n] identified with Z/n. This is well defined because 1 ≤ |μ(ρ)| ≤ (n−1)/2 < n and n is prime.
- Π := ⟨s_a⟩, where s_a(x) = ax and a is a quadratic non-residue mod n.

A **bipartition** is an unordered pair {A, [n]\A} with ∅ ≠ A ≠ [n]. The map ρ ↦ {ρ⁻¹(+1), ρ⁻¹(−1)} identifies R*/±1 with the set of bipartitions, Π-equivariantly. Write Stab_Π{A, Aᶜ} for the set of π ∈ Π with πA = A or πA = Aᶜ.

**Lemma 0.** Let Π ≤ S_n. A map f: R* → [n] satisfying (3) and (4) exists iff, for every bipartition {A, Aᶜ}, the group Stab_Π{A, Aᶜ} fixes some point of [n].

*Proof.* (⇒) Suppose f satisfies (3) and (4), and let ρ correspond to {A, Aᶜ}. If π ∈ Stab_Π{A,Aᶜ}, then πρ = ρ or πρ = −ρ. By (4), f(πρ) = f(ρ) in both cases, and by (3), f(πρ) = π f(ρ). So the stabiliser fixes f(ρ).

(⇐) Choose one representative bipartition in each Π-orbit, and choose a point fixed by its stabiliser. Extend to the whole orbit by f(πρ) := π f(ρ). This is well defined: if πρ = ±π′ρ, then π⁻¹π′ lies in the stabiliser and fixes f(ρ). Finally set f(−ρ) := f(ρ). ∎

### 1. Theorem A (PROVED)

**Theorem A.** Let n ≥ 2. There exist a transitive group Π ≤ S_n and a map f: R* → [n] satisfying (3) and (4) iff n is an odd prime. For n an odd prime one may take Π = AGL(1,n), and then the paper's formula f(ρ) = Σμ(ρ)/|μ(ρ)| works.

*Proof.* **Necessity.** Let Π be transitive of degree n ≥ 2. By Jordan's theorem, Π contains a derangement g, that is, a permutation with no fixed point. We produce a bipartition whose stabiliser contains a derangement. Such a stabiliser fixes no point, so Lemma 0 rules out f.

- (a) Suppose g has at least two cycles. Let A be one cycle. Then gA = A, and A is a nonempty proper subset.
- (b) Suppose g is an n-cycle and n is composite. Let p be a prime with p | n and p < n. Then g^p has p ≥ 2 cycles, each of length n/p ≥ 2, so g^p is a derangement. Apply (a) to g^p.
- (c) Suppose n = 2. Then g is the transposition, A = {1}, and gA = Aᶜ.

So n must be an odd prime.

**Sufficiency.** Let n be an odd prime, identify [n] with Z/n, and let Π = AGL(1,n) = {x ↦ ax + b : a ≠ 0}. Π is transitive. For π(x) = ax + b we have μ(πρ) = π(μ(ρ)), so

Σμ(πρ) = a·Σμ(ρ) + |μ(ρ)|·b, hence f(πρ) = a f(ρ) + b = π(f(ρ)).

This is (3). Also μ(−ρ) = μ(ρ), so (4) holds. ∎

*Remark.* For Π = Z/n alone the stabiliser of every bipartition is trivial. A translation x ↦ x + b with b ≠ 0 generates Z/n, which is transitive, so it cannot fix a proper nonempty A. If it mapped A to Aᶜ, its square would fix A, and the square of a translation of odd prime order also generates Z/n, so A = Aᶜ, which is absurd. In this case any choice of orbit representatives gives a valid f.

### 2. Theorem B (PROVED, modulo the classification of finite simple groups)

**Theorem B.** Let n = p be an odd prime. Let Π ≤ S_p be transitive and suppose it admits f satisfying (3) and (4). Then, for a suitable identification [p] ≅ Z/p, Π ≤ AGL(1,p). Consequently:

- (i) Π contains an odd involution iff p ≡ 3 (mod 4) and Π contains some x ↦ −x + b.
- (ii) Π contains an involution exchanging two given points i, j iff it contains x ↦ i + j − x. That involution is odd iff p ≡ 3 (mod 4).

*Proof.* **Reduction to the 2-transitive case.** By Burnside's theorem, a transitive group of prime degree p is either solvable, and then conjugate into AGL(1,p), or 2-transitive and almost simple. By the classification of finite simple groups, the nonsolvable transitive groups of prime degree are:

- (α) A_p and S_p, for p ≥ 5;
- (β) groups G with PSL(d,q) ≤ G ≤ PΓL(d,q), acting on the points of PG(d−1,q), where p = (q^d−1)/(q−1);
- (γ) PSL(2,11) for p = 11;
- (δ) M₁₁ for p = 11;
- (ε) M₂₃ for p = 23.

This list is due to Feit (1980) and Guralnick (1983, *Subgroups of prime power index in a simple group*). In each case we exhibit a nonempty proper set A whose setwise stabiliser, a subgroup of Stab_Π{A, Aᶜ}, has no fixed point. That contradicts Lemma 0.

- **(α)** Take A = {1,2}. Its stabiliser in A_p contains (12)(34), which moves 1 and 2. It also contains A_{p−2} acting on {3,…,p}, which is transitive because p − 2 ≥ 3. So there is no common fixed point.
- **(β) with d ≥ 3.** Take A to be a hyperplane H. Its stabiliser in PSL(d,q) is transitive on the points of H and on the q^{d−1} points off H, so it has no fixed point.
- **(β) with d = 2.** Here p = q + 1 is a Fermat prime and q = 2^{2^m}; q = 2 gives S₃ = AGL(1,3), so assume q ≥ 4. Take A = {x,y}. The two-point stabiliser in PSL(2,q) acts regularly on the other q − 1 ≥ 3 points, so it has no further fixed point.
- **(δ), (ε).** These groups are 4-transitive. With A = {x,y}, the two-point stabiliser is transitive on the remaining points.
- **(γ)** Let G = PSL(2,11) acting on 11 points, x ≠ y, and H = G_{xy}, of order 660/110 = 6. Suppose H fixes some z ∉ {x,y}. Then H ≤ G_{xz}. These groups have equal orders by 2-transitivity, so H = G_{uv} for all distinct u,v ∈ B := Fix(H). Hence any two points lie in exactly one conjugate of B, and these conjugates form a linear space with blocks of size k := |B|, 3 ≤ k ≤ 10. Counting pairs gives b·k(k−1) = 11·10, so k(k−1) divides 110. But k(k−1) ∈ {6, 12, 20, 30, 42, 56, 72, 90}, and none of these divides 110. So H fixes only x and y, and A = {x,y} works.

**Consequences in AGL(1,p).** The involutions of AGL(1,p) are exactly the maps x ↦ −x + b. Each has the single fixed point b/2 and (p−1)/2 two-cycles. So it is odd iff (p−1)/2 is odd, that is, iff p ≡ 3 (mod 4). The unique involution exchanging i and j is x ↦ i + j − x. ∎

*Remark.* Combined with the paper's condition (5), read as "Π contains an odd involution", Theorem B shows that (5) can hold only for p ≡ 3 (mod 4). This holds for every admissible Π, not only for the paper's choice.

### 3. Proposition C: defects in arXiv 2612.27578 (PROVED)

**(i) The group Π is not transitive.** The paper takes Π = ⟨s_a⟩ with s_a(x) = ax. This fixes the coordinate 0 ≡ n, so condition (1) fails.

The accompanying claim that s_a "is a cycle on (n−1) coordinates" holds only when a is a primitive root. For example, with n = 7 and a = 6 ≡ −1, a is a non-residue, but s₆ is a product of three transpositions.

The parity claim (s_a is odd) is correct, by Zolotarev's lemma. The formula f is in fact equivariant under all of AGL(1,n) (Theorem A), so the repair is to take Π = ⟨x ↦ x+1, s_a⟩.

**(ii) Condition (5) contradicts condition (3) as written.** Suppose ω ∈ Π satisfies f(ωρ) = f(ρ) for every ρ. By (3), ω fixes every value of f. The image of f is nonempty and Π-invariant, and Π is transitive, so f is onto [n]. Hence ω = id, which is not odd. So no f satisfies (3) and (5) together.

**(iii) The repaired condition fails for n ≡ 1 (mod 4).** The intended reading is presumably "for each i,j an odd involution ω ∈ Π exchanging i and j, compatible with f". By Theorem B this is satisfiable iff n ≡ 3 (mod 4). So the construction as written does not cover the primes 5, 13, 17, 29, …, and it does not cover the case n = 5 singled out in the paper's acknowledgments.

Whether the matching step (5) is truly needed for those primes is not settled by the text. See Question Q1.

**(iv) The argument for condition (6) does not apply as written.** The text says that a facet's flat coordinate records "changing that coordinate from minority to majority". This presupposes f(ρ) ∈ μ(ρ). For the paper's f this fails for 20 of 30 outer corners when n = 5, and for 70 of 126 when n = 7 (enumeration-only data below).

This failure is forced for every n ≥ 5. Suppose Π contains an involution ω exchanging i and j, and ρ has μ(ρ) = {i,j}. Then ωρ = ±ρ, so ω fixes f(ρ), so f(ρ) ∉ {i,j} = μ(ρ).

Condition (6) is also not well typed: it compares the coordinate σ_ρ(n) ∈ [n] with an isometry ωr. So the "must match" half, and with it Lemma 2.5 ("homochiral"/"fittogether"), lacks a proof in every dimension n ≥ 5. For n = 3 we have |μ(ρ)| = 1 and f(ρ) ∈ μ(ρ), which is consistent with the Chair44 tile.

A minor point: the remark "for k(ρ) = 1 we find the Chair44" should refer to |μ(ρ)| = 1. The integer k in the formula ranges over 0 ≤ k < |μ(ρ)|.

**(v) Lemma 1.1 (non-periodicity) has a gap, which can be fixed.** The proof asserts that an isometry h generating an infinite cyclic group has no fixed points. This is false for infinite-order elliptic isometries, such as an irrational rotation.

*Fix for elliptic h.* Since h is elliptic, the orbit of any tile under ⟨h⟩ stays within bounded distance of a fixed point. The set {hᵏ t} is infinite, because the symmetry group of the L-tile is finite. This contradicts local finiteness.

*Fix for fixed-point-free h.* Choose the level-k supertile that contains a point x₀ of minimal displacement, with 2ᵏ larger than that displacement. The proof as written takes an arbitrary supertile, and for a screw motion the displacement is unbounded away from the axis.

**Net effect.** As written, the argument establishes its main corollary ("any marked L-tile is a strongly aperiodic monotile") only for primes n ≡ 3 (mod 4), and even then it relies on the "verify in coordinates" Lemmas 1.2 and 2.2–2.5. By Theorem A, no variant of this flat-direction scheme exists in any dimension that is not an odd prime.

### 4. Proposition D: the 1/3–2/3 targets

For a finite poset P that is not a chain, the balance constant is δ(P) = max over x ≠ y of min{p(x,y), p(y,x)}, where p(x,y) is the probability that x precedes y in a uniform linear extension. A **pagoda** is an ordinal sum of singletons and copies of 2+1.

**(a) PROVED.** No poset in the family U_a of arXiv 2612.29035 is a counterexample to the 1/3–2/3 conjecture. Theorem 3.2 there gives δ(U_a) ↓ ρ = 0.34884…, which is greater than 1/3.

The record poset Q of that paper (its Theorem 2.1) has δ(Q) = 1130/3239 > 1/3.

None of the U_a or Q is a pagoda. U_a ≠ pagoda follows from δ ≠ 1/3. Q ≠ pagoda holds because Q has width two and no ordinal-sum cut (enumeration-only data below). So all of them satisfy Aguilera's strict gap δ > 1/3 + 10⁻⁸ (arXiv 2612.27594, Theorem 1), and they lie far above it.

**(b) No room for a "new named class".** Aguilera's Theorem 1 asserts the closed-interval 1/3–2/3 conjecture for every finite non-chain poset, together with the equality case.

The paper arXiv 2612.29035 cites an announced formal verification by Aires–Bai–Chan–Heilman of δ > 1/3 + 11/30000 for non-pagodas. That margin is stronger than Aguilera's 10⁻⁸, but the two statements do not conflict.

The infimum of δ over non-pagodas therefore lies in [1/3 + 11/30000, 0.348843459592795…], or in [1/3 + 10⁻⁸, 0.34884…] using only the supplied preprints.

The height methods of the repository note HeightSix (Frankl's conjecture for height ≤ 6) concern union-closed families. They give no handle on a constant that is already claimed in full, so no result is claimed here.

**(c) Enumeration-only.** Independent C++ checks reproduce the numbers quoted in 2612.29035 Theorem 2.1; see the data section.

### 5. Remark E: single tiles, translations versus isometries (no new theorem)

| Dimension | Translations only (one tile) | Isometries (one tile, strongly aperiodic) |
|---|---|---|
| 1 | always periodic | none |
| 2 | Z²: periodic tiling conjecture true (Bhattacharya; Greenfeld–Tao); polygonal case open (as cited in 2612.27578) | exists (Smith–Myers–Kaplan–Goodman-Strauss) |
| 3 | weakly aperiodic translational tile announced (OpenAI preprint, cited in 2612.27578) | exists (Tsiokos; Chair44) |
| large d | periodic tiling conjecture false (Greenfeld–Tao, Annals 2024) | claimed for all n ≥ 4 (Hu); by the scheme of 2612.27578 only for odd primes, and by its written argument only for primes ≡ 3 mod 4 (Theorems A and B) |

The repository note IntegerTilingDecidability concerns integer-weighted convolution equations f∗a = g on Z². Its Corollary B decides bounded solvability in Z².

This is consistent with periodicity in Z², and it says nothing about tilings under isometries. A finite set of rotated copies turns a single-tile isometric tiling into a multi-tile translational problem, and the note's Theorem A does not apply to multi-tile problems. So the new monotiles do not conflict with that note.

## What is new relative to the sources

1. Theorem A: the sharp classification of dimensions admitting the flat-direction data. The preprint shows only sufficiency for odd primes, and with a non-transitive group.
2. Theorem B: rigidity Π ≤ AGL(1,p), which gives the mod-4 obstruction to odd involutions. Neither appears in the preprint.
3. Proposition C: five defects, identified with proofs or counterexamples. None is acknowledged in the preprint.
4. Proposition D: combines the two balance-constant preprints, so no counterexample is possible; it also independently confirms the 23-point record. No new bound.
5. Remark E: compatibility only.

## Enumeration-only data

These are C++ programs compiled with `g++ -O2 -std=c++17`, each run in under 30 seconds. They sit beside this report.

- `width2.cpp`: counts linear extensions of width-two posets by lattice-path dynamic programming over ideals.
  - Poset Q of 2612.29035: e(Q) = 100409 and δ(Q) = 1130/3239 = 0.348873108984, attained at the pair (0,1). Q is not an ordinal sum.
  - Peczarski's ladder L_{23,1,5,8,11,14,18}: δ = 28148/80675 = 0.348906104741.
  - All 2²⁰ ladders with broken rungs on 23 points are indecomposable. Their minimum δ is 0.348906104741, attained by Peczarski's broken-rung set {1,5,8,11,14,18}.
  - This agrees with 2612.29035 Theorem 2.1 and with its scan.
- `flatdir.cpp`: checks the paper's f for n = 3, 5, 7, 11, 13.
  - f(−ρ) = f(ρ) and full AGL(1,n)-equivariance hold in all cases.
  - x ↦ −x is odd for n = 3, 7, 11 and even for n = 5, 13.
  - ⟨s_a⟩ fixes coordinate 0 in all cases.
  - f(ρ) lies outside μ(ρ) for 0/6, 20/30, 70/126, 1254/2046 and 5018/8190 outer corners respectively.

## Open questions

- **Q1.** For a prime n ≡ 1 (mod 4), say n = 5, does some marked L-tile in the sense of 2612.27578 tile Eⁿ at all? Equivalently, can every type (i) and (ii) adjacency of Lemma 1.2 be realised by orientation-preserving copies when Π ≤ AGL(1,n) has no odd involution? A negative answer would make Theorem B a non-existence theorem for the scheme in those dimensions.
- **Q2.** Is there a correct "must match" condition (6), stated in terms of f alone, that holds for the paper's f in every odd prime dimension? By Proposition C(iv), it cannot use the minority property.
- **Q3.** Does a strongly aperiodic monotile exist in every composite dimension n ≥ 4 (claimed by Hu)? By Theorem A any such construction must give up a transitive, f-compatible symmetry group of the decorations.
- **Q4.** What is the exact infimum of δ over non-pagoda posets? The known range is [1/3 + 11/30000, 0.348843459592795…], with the lower bound announced. Is ρ = (68257 − 27√433)/194056 optimal for width two?
