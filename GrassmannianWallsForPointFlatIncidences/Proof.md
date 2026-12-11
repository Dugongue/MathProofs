# Grassmannian walls for point–flat incidences: proofs

Status: informal, not independently audited.

Throughout, K is an infinite field of any characteristic, n ≥ 2 and 1 ≤ k ≤ n − 1.

## 0. Setting and input

**Schemes.** A *(point, k-flat)-scheme* S = (𝒫, ℬ, I) consists of finite sets of points and blocks and an incidence relation I ⊆ 𝒫 × ℬ. A *faithful realisation* in P^n(K) assigns a point x_p to each p ∈ 𝒫 and a k-flat F_B to each B ∈ ℬ such that

- x_p ∈ F_B ⟺ (p, B) ∈ I;
- distinct points go to distinct points, and distinct blocks to distinct k-flats.

The *size* of a block is its number of declared points. The *degree* of a point is its number of blocks. Real^{n,k}(K) is the set of faithfully realisable schemes. Real^{n,k}_{≤s} and Real^{n,k}_{=s} restrict to schemes all of whose blocks have size ≤ s, respectively exactly s. We identify a block with its point set when no confusion arises; two different blocks may have the same point set.

For k = 1 and n = 2 these are the line-schemes of the Desargues package.

**Input (P² universality).** Let 𝒯 be the class of line-schemes in which every declared line has exactly 3 points (a partial linear space: two lines share at most one point). Theorem A of DesarguesForcingAndTheConcurrenceWallAtThree states: for every infinite K, faithful realisability in P²(K) of schemes in 𝒯 with point-degree ≤ 8 is many-one equivalent to Th_∃⁰(K), by polynomial-time reductions independent of K. That theorem uses the degree-4 construction of BoundedDegreeConcurrenceUniversality, which is unaudited. We use Theorem A only as a black box. Every universality statement below is therefore labelled "modulo Theorem A".

We may and do assume that every point of a scheme T ∈ 𝒯 lies on at least one line (an isolated point can be deleted and re-added generically) and that T has at least 2 points.

**Genericity.** We use only one principle. Let V be an irreducible K-variety whose K-points are Zariski dense (for example a projective space or a Grassmannian, which contain an affine space as a dense open cell). Then V(K) is not covered by finitely many proper closed subsets. In each construction below, every requirement is a finite list of conditions "avoid a proper closed subset" on one irreducible parameter variety at a time.

## 1. Lower bounds: below the wall everything is free

**Proposition 1.1 (free below k + 1).** Every (point, k-flat)-scheme whose blocks all have size ≤ k is faithfully realisable in P^n(K).

*Proof.* Choose the points x_p in general position: any ≤ n + 1 of them are linearly independent. This avoids finitely many proper closed conditions on (P^n)^𝒫.

Take the blocks one at a time. Let B have j ≤ k points. Then E = span(B) is a (j − 1)-flat, and the k-flats containing E form a Grassmannian ℱ_B of positive dimension, since j − 1 < k ≤ n − 1. Requirements on F_B ∈ ℱ_B:

- *F_B avoids each declared point q ∉ B.* By general position q ∉ E, because j + 1 ≤ n points are independent. So span(E, q) is a j-flat with j ≤ k ≤ n − 1. The k-flats through E that contain q form a proper closed subset of ℱ_B: they correspond to the k-flats through E containing span(E, q), and some k-flat through E misses q.
- *F_B differs from each block already placed.* This excludes single points of ℱ_B.

Finitely many proper closed conditions remain, so F_B exists. ∎

**Proposition 1.2 (lines, size ≤ 2).** For k = 1, a scheme with all blocks of size ≤ 2 is realisable iff no two blocks share 2 points. This can be tested in linear time.

*Proof.* Necessity holds because two distinct lines meet in at most one point. For sufficiency, put the points in general position (no three collinear). A block {a, b} goes to the line ab, which contains no third declared point. Two distinct 2-point blocks have different pairs, hence different lines. Blocks of size ≤ 1 are placed as in 1.1. ∎

For k = 1 and n = 2 this is the Δ ≤ 2 layer of LineSchemeRecognitionDichotomy in dual form.

## 2. Three lemmas

**Lemma 2.1 (two planes make a line).** Let m ≥ 3, and let H ≠ H′ be planes in P^m that share three distinct points a, b, c. Then H ∩ H′ is a line containing a, b, c.

*Proof.* Two distinct planes meet in a flat of dimension ≤ 1. That flat contains three distinct points, so it is a line. ∎

**Lemma 2.2 (projection).** Let m ≥ 3. In P^m(K), let a finite set of distinct points and a finite set of distinct lines be given. Then there is a point O such that the projection from O to a hyperplane P^{m−1}:

- is injective on the points;
- sends the lines to pairwise distinct lines;
- preserves both incidence and non-incidence between the given points and lines.

Iterating gives the same conclusion with target P².

*Proof.* Exclude the following proper closed subsets of P^m. They are proper because each is a finite union of flats of dimension ≤ 2 < m.

- the line pq for every pair of given points p ≠ q;
- the plane span(L, p) for every given line L and given point p ∉ L;
- the plane span(L, L′) for every pair of distinct coplanar given lines.

Let O avoid all of them and write π for the projection. Then:

- O ∉ L, so π(L) is a line.
- If p ∈ L, then π(p) ∈ π(L).
- If p ∉ L and π(p) ∈ π(L), then p lies in the plane span(O, L). That plane is then span(p, L), which would contain O. This is excluded.
- π(L) = π(L′) means that L and L′ lie in one plane through O. Skew lines lie in no common plane, and coplanar distinct lines span a plane that misses O.
- π(p) = π(q) means O ∈ pq, which is excluded. ∎

**Lemma 2.3 (quotient by an apex).** Let k ≥ 3. Let Λ ⊂ P^n be a (k − 3)-flat and let Q be a complementary (n − k + 2)-flat, so Λ ∩ Q = ∅ and span(Λ, Q) = P^n. Write π(p) = span(Λ, p) ∩ Q for p ∉ Λ. Then:

1. F ↦ F ∩ Q is a bijection from the k-flats containing Λ to the planes of Q. Its inverse is H ↦ span(Λ, H).
2. For p ∉ Λ and a k-flat F ⊇ Λ: p ∈ F ⟺ π(p) ∈ F ∩ Q.
3. π(p) = π(q) ⟺ q ∈ span(Λ, p).

*Proof.* Linear algebra in K^{n+1} = W_Λ ⊕ W_Q.

1. A k-flat F ⊇ Λ corresponds to a (k+1)-dimensional subspace containing the (k−2)-dimensional W_Λ. Its intersection with W_Q has dimension 3, i.e. it is a plane of Q. Conversely, span(Λ, H) has projective dimension (k − 3) + 2 + 1 = k.
2. p ∈ F ⟺ span(Λ, p) ⊆ F. Since span(Λ, p) = span(Λ, π(p)), this holds ⟺ π(p) ∈ F ∩ Q.
3. Immediate from span(Λ, p) = span(Λ, π(p)). ∎

## 3. The construction S_k(T) for k ≥ 2

Let T ∈ 𝒯. Define a (point, k-flat)-scheme S_k(T).

- **Points:** the points of T; apex points u_1, …, u_{k−2} (none if k = 2); fresh points as listed below.
- **Line blocks:** for every line ℓ of T, two blocks ℓ⁺ and ℓ⁻, each with point set ℓ ∪ U, where U = {u_1, …, u_{k−2}}.
- **Separation blocks** (only if k ≥ 3): for every point p of T, a block W_p with point set U ∪ {p, f_p, f′_p}. Here f_p and f′_p are fresh.
- **Independence blocks** (only if k ≥ 5): for 3 ≤ j ≤ k − 2, a block A_j with point set {u_1, …, u_{j−1}} ∪ {g_{j,1}, …, g_{j,k+2−j}}. Here the g's are fresh.

Every block has exactly k + 1 points:

- |ℓ ∪ U| = 3 + (k − 2);
- |W_p| = (k − 2) + 3;
- |A_j| = (j − 1) + (k + 2 − j).

The construction takes polynomial time.

Degrees:

- a point of T lies on 2·deg_T(p) + 1 ≤ 17 blocks, or ≤ 16 when k = 2;
- fresh points lie on one block;
- apex points have unbounded degree.

**Lemma 3.1 (soundness).** If S_k(T) is faithfully realisable in P^n(K), then T is faithfully realisable in P²(K).

*Proof.* Fix a faithful realisation. If k ≥ 3, first do steps 1–4. If k = 2, U is empty: put Q = P^n and π = id and go straight to step 5.

1. *The apex is independent.* u_1 ≠ u_2 by faithfulness. For j ≥ 3, the k-flat A_j contains span(u_1, …, u_{j−1}) and not u_j. So Λ = span(U) is a (k − 3)-flat. Choose a complementary flat Q ≅ P^m, m = n − k + 2 ≥ 3, and let π be as in Lemma 2.3.
2. *No point of T lies in Λ.* Let p be a point of T and pick a point q ≠ p of T. Then W_q ⊇ Λ and p ∉ W_q.
3. *π is injective on the points of T.* For p ≠ q, the block W_p contains span(Λ, p) and misses q. Apply Lemma 2.3(3).
4. *Pass to Q.* The blocks ℓ^± are k-flats containing Λ. By Lemma 2.3 their traces H_ℓ^± = ℓ^± ∩ Q are pairwise distinct planes of Q, and π(p) ∈ H_ℓ^± ⟺ p ∈ ℓ^±. Keep only the points of T and the line blocks. This gives a faithful realisation in Q of the scheme "each line of T doubled, with planes as blocks".
5. *Virtual lines are faithful lines.* By Lemma 2.1, L_ℓ = H_ℓ⁺ ∩ H_ℓ⁻ is a line containing the three points of ℓ.
   - A point d of T with d ∉ ℓ is off H_ℓ⁺, hence off L_ℓ.
   - For ℓ ≠ ℓ′ there is a point d ∈ ℓ′ ∖ ℓ, because both lines have 3 points and share at most one. Then d ∈ L_{ℓ′} ∖ L_ℓ, so L_ℓ ≠ L_{ℓ′}.
   So the points of T together with the lines L_ℓ form a faithful realisation of T in P^m.
6. Lemma 2.2 projects it to a faithful realisation of T in P²(K). ∎

The difference from the Desargues gadget lies in step 5. A Desargues virtual line forces collinearity but no non-incidence. A two-plane virtual line forces both, because every non-incidence with ℓ^± is declared.

**Lemma 3.2 (completeness).** If T is faithfully realisable in P²(K), then S_k(T) is faithfully realisable in P^n(K).

*Proof.* Choose coordinates x_0, …, x_n.

- Let u_i = e_{i+3} for i = 1, …, k − 2. Then Λ = span(U) and Q = {x_4 = … = x_n = 0} are complementary when k ≥ 3. When k = 2, put Q = P^n.
- Fix a plane P² ⊂ Q and place T there by the given realisation. Write L_ℓ for its lines.

*Line blocks.* For every ℓ choose two distinct planes H_ℓ^± ⊂ Q through L_ℓ, both different from P². This is possible because m ≥ 3, so the planes of Q through a line form a positive-dimensional family. Such a plane meets P² exactly in L_ℓ. Hence it contains precisely the points of T that lie on ℓ. Make all the chosen planes pairwise distinct.

- For ℓ ≠ ℓ′ this is automatic. A common plane H ≠ P² would meet P² in a line containing both L_ℓ and L_{ℓ′}.
- For the same ℓ, choose H_ℓ⁺ ≠ H_ℓ⁻.

Put ℓ^± = span(Λ, H_ℓ^±), or ℓ^± = H_ℓ^± if k = 2. By Lemma 2.3 these are pairwise distinct k-flats. They contain U, and they contain exactly the points of ℓ among the points of T.

*Separation blocks* (k ≥ 3). Treat the points p of T one at a time. W_p must be a k-flat containing E_p = span(Λ, p), a (k − 2)-flat. The k-flats through E_p form a positive-dimensional Grassmannian (lines of the quotient P^{n−k+1}, which has dimension ≥ 2). Avoid all of the following:

- every other point q of T: q ∉ E_p, because span(Λ, p) ∩ Q = {p};
- every fresh point placed so far;
- every block placed so far.

Each of these is a proper closed condition. Then choose f_p and f′_p generic on W_p, off every other block placed so far and distinct from all points.

*Independence blocks* (k ≥ 5). A_j must be a k-flat through span(u_1, …, u_{j−1}), a (j − 2)-flat with j − 2 < k. Avoid all of the following:

- u_j, …, u_{k−2}: they are not in that span, by independence;
- the points of T: they lie in Q, and Q ∩ Λ = ∅;
- all fresh points so far;
- all blocks so far.

Then add the fresh points g_{j,·} generically on A_j.

Each fresh point is chosen after every block placed before it and avoids those blocks. Each later block avoids the earlier fresh points. So no undeclared incidence occurs. Every declared incidence holds by construction. ∎

## 4. The theorems

**Theorem 1.** Let K be infinite, n ≥ 2 and 1 ≤ k ≤ n − 1.

(a) Every (point, k-flat)-scheme with all blocks of size ≤ k is faithfully realisable. For k = 1, blocks of size ≤ 2 are decided in linear time (Prop. 1.2).

(b) For k = 1, Real^{n,1}(K) equals Real^{2,1}(K) on every scheme. So all statements of the Desargues package hold for points and lines in P^n:
- lines of exactly 3 points (degree ≤ 8) ≡ Th_∃⁰(K);
- points on exactly 3 lines (lines ≤ 8 points) ≡ Th_∃⁰(K).

(c) For k ≥ 2, Real^{n,k}_{=k+1}(K) ≡ Th_∃⁰(K), by polynomial-time many-one reductions independent of K, modulo Theorem A.

Hence the least block size at which realisability becomes as hard as Th_∃⁰(K) is

  **d*_{n,k} = max(3, k + 1)**

for every infinite K whose Th_∃⁰ is not decidable in linear time. For k ≥ 2 there is no intermediate layer: realisability is trivially true below k + 1 and universal at k + 1.

*Proof.*
- (a) is Propositions 1.1 and 1.2.
- (b): P² ⊂ P^n gives one inclusion. Lemma 2.2, applied to a faithful realisation in P^n, gives the other.
- (c), lower bound: T ↦ S_k(T) together with Lemmas 3.1 and 3.2, composed with Theorem A.
- (c), upper bound: a realisation is an existential sentence over ℤ.
  - Write a k-flat as the row space of a (k+1) × (n+1) matrix M.
  - Incidence p ∈ F says that all (k+2)-minors of [M; p] vanish.
  - Every negative condition is a disjunction "some minor ≠ 0". These are: rank M = k+1, p ∉ F, p ≠ q, and F ≠ G (some row of the matrix of G is not in F). Each disjunction m_1 ≠ 0 ∨ … ∨ m_t ≠ 0 becomes the single equation Σ m_i z_i = 1 in fresh variables z_i.
  - For fixed n and k the sentence has polynomial size. ∎

**Theorem 2 (hyperplanes, point-degree form).** P^n is self-dual, and the duality exchanges points and hyperplanes. So for n ≥ 3:

- schemes in which every point lies on ≤ n − 1 hyperplanes are always realisable;
- schemes in which every point lies on exactly n hyperplanes are equivalent to Th_∃⁰(K) (modulo Theorem A).

The least hard point-degree for points against hyperplanes is max(3, n). This is the source's Theorem B for n = 2. For n = 3 the hyperplanes in the hard family carry ≤ 16 points. For n ≥ 4 the apex makes some hyperplanes large.

*Proof.* Dualise Theorem 1 with k = n − 1. ∎

## 5. Corollaries

1. **ℝ.** For k ≥ 2 the following are ∃ℝ-complete:
   - points and k-flats in P^n(ℝ) with every block of exactly k + 1 points;
   - in particular, points and planes in P³(ℝ) with every plane containing exactly 3 declared points.
2. **ℚ.** The same problems are Σ⁰₁-complete over ℚ, by Bhargava–Burungale (ℤ is Diophantine in ℚ, arXiv 2611.16130). For every consistent c.e. T ⊇ ZFC there is an explicit scheme of points and planes in P³, with every plane containing exactly 3 points, that is non-realisable over ℚ iff Con(T).
3. **Walls by block type over one fixed field:**

   | geometry in P^n | k | r = points spanning a block | two blocks can share r points? | wall |
   |---|---|---|---|---|
   | lines | 1 | 2 | no | 3 = r + 1 |
   | planes (n ≥ 3) | 2 | 3 | yes | 3 = r |
   | k-flats, 3 ≤ k ≤ n−1 | k | k+1 | yes | k+1 = r |
   | hyperplanes (n ≥ 3) | n−1 | n | yes | n = r |

## 6. Why the wall moves

In P² the first constraint appears at size 2, and it is only a combinatorial one: two lines cannot share two points. Collinearity of a third point is the first overdetermination, and turning it into a forcing tool needs a closure theorem. Desargues' theorem is exactly such a theorem, and the source package uses it.

When k ≥ 2, two distinct k-flats can share k + 1 points, but only if those points are dependent (they lie in the (k−1)-flat F ∩ F′). So the pair (F, F′) is itself a forcing gadget, at the first size where any constraint appears.

The classical proof of Desargues' theorem lifts the planar configuration to P³ and intersects two planes. Lemma 2.1 is that step, used directly. In this sense the planar wall at 3 is the shadow of the spatial one.
