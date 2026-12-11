# Proofs

## 1. Theorem 1: projective invariance of 4-point conditions

Let K be a field and P² = P²(K). PGL(3, K) acts on P². Consider 4-sets {p₁, p₂, p₃, p₄} of distinct points. Two collinear triples in one 4-set share two points, so they lie on the same line, and then all four points are collinear. Hence every 4-set has exactly one of three types:

(a) no 3 collinear; (b) exactly one collinear triple; (c) all 4 collinear.

**(a) One orbit.** By the fundamental theorem of projective geometry, PGL(3, K) acts simply transitively on ordered projective frames (4 points, no 3 collinear). So all type-(a) 4-sets form one orbit.

**(b) One orbit.** Order the set so that p₁, p₂, p₃ are collinear and p₄ is off their line. Then p₁, p₂, p₄ are not collinear. Choose g ∈ PGL(3, K) with g(p₁) = [1:0:0], g(p₂) = [0:1:0], g(p₄) = [0:0:1]. Then g(p₃) = [α:β:0] with α, β ≠ 0, because p₃ ≠ p₁, p₂. The diagonal matrix diag(α⁻¹, β⁻¹, 1) fixes the three coordinate points and sends [α:β:0] to [1:1:0]. So every type-(b) set maps to {[1:0:0], [0:1:0], [1:1:0], [0:0:1]}.

**(c) Cross-ratio.** PGL(3, K) is transitive on lines. The stabiliser of the line z = 0 contains the matrices with block form [[A, 0], [0, 1]], A ∈ GL(2, K), and these induce all of PGL(2, K) on that line. PGL(2, K) is sharply 3-transitive on P¹(K), so ordered 4-tuples of distinct points of P¹ are classified by the cross-ratio λ ∈ K ∖ {0, 1}. For unordered sets, λ is replaced by its S₄-orbit {λ, 1/λ, 1 − λ, 1/(1 − λ), λ/(λ − 1), (λ − 1)/λ}. Any projective map between two lines that preserves the cross-ratio extends to an element of PGL(3, K). So type-(c) orbits correspond exactly to these S₄-orbits.

A projectively invariant property of 4-sets is a union of orbits. It is therefore determined by the type and, for type (c), by a set of S₄-orbits of cross-ratios. PGL(3, K) acts on the dual plane through the inverse transpose, and incidence is preserved, so the same statement holds for sets of 4 lines with "concurrent" in place of "collinear". ∎

**Corollary 1.1.** Over ℝ, consider the following conditions on a 4-set: each of Dumitrescu's eight patterns; "at least 5 distinct distances"; "is a parallelogram"; "is a trapezoid"; "is in convex position". For each of them the type-(a) orbit contains a set that has the property and a set that does not:
- The unit square {(0,0), (1,0), (1,1), (0,1)} has 2 distinct distances. It is a parallelogram and a trapezoid, and it is in convex position.
- The set {(0,0), (1,0), (0,2), (3,5)} is of type (a). Its squared distances are 1, 4, 34, 5, 29, 18, all different, so it fits none of the eight patterns.
- The set {(0,0), (4,0), (0,4), (1,1)} is of type (a) and is not in convex position. The square is in convex position.

So none of these conditions is a union of orbits. For betweenness: take the type-(b) set {[1:0:0], [0:1:0], [1:1:0], [0:0:1]} and an affine chart in which the three collinear points are finite. Moving the line at infinity across one of them changes which of the three lies between the other two, by elements of PGL(3, ℝ) that keep all four points finite. ∎

*Remark.* For 4-sets alone, the *unlabelled* visibility graph is invariant: it is K₄ in type (a), K₄ minus one edge in type (b) and a path in type (c). That is a coincidence of small size. For larger sets the labelled betweenness relation, and with it the visibility graph, is not preserved. This is why the companion package defines projective visibility separately.

## 2. Theorem 2: pole duality for affine patterns

Fix an affine chart P² = A² ∪ ℓ∞. Projective duality δ sends points to lines and preserves incidence. Put L = δ(ℓ∞). For a finite set A ⊂ A², the dual lines A* = {a* = δ(a)} avoid L, since a ∉ ℓ∞. For distinct a, b, the line ab corresponds to the point a* ∩ b*.

Two distinct lines ab and cd are parallel exactly when ab, cd and ℓ∞ are concurrent. Dually, this happens exactly when the points a* ∩ b*, c* ∩ d* and L are collinear.

A non-degenerate trapezoid on a, b, c, d (with ab ∥ cd, ab ≠ cd) has no 3 of its points collinear. Indeed, a collinear triple would contain two points of one of the parallel lines and one of the other, which is impossible. So the lines a*, b*, c*, d* are in general position (no 3 concurrent), and their complete quadrilateral has 6 vertices in 3 opposite pairs:

{a*b*, c*d*}, {a*c*, b*d*}, {a*d*, b*c*}.

Each pair spans one diagonal. The condition ab ∥ cd says that the diagonal through a*b* and c*d* passes through L. A non-degenerate parallelogram has both pairs of opposite sides parallel, which means two diagonals pass through L. Conversely, two diagonals through L give two pairs of parallel opposite sides, with all lines distinct, so the four points form a non-degenerate parallelogram. ∎

**Proposition 2.1.** Let A ⊂ AG(2, q) be a set with no two disjoint pairs whose joining lines are parallel or equal. Fix a direction θ and let E_θ be the set of pairs whose line has direction θ. Any two pairs in E_θ meet, so E_θ is a star or a triangle.

- A star at a with leaves b₁, …, b_k: all the lines ab_i have direction θ and pass through a, so they coincide. Then a, b₁, …, b_k are collinear. If k ≥ 3, the pairs {b₁, b₂} and {a, b₃} are disjoint and lie on the same line, which is forbidden. So k ≤ 2.
- A triangle has 3 pairs.

So |E_θ| ≤ 3, and summing over the q + 1 directions gives n(n−1)/2 ≤ 3(q + 1). The dual form follows from Thm 2 applied over F_q: directions correspond to lines through L, and a pair {a, b} corresponds to the vertex a* ∩ b*. ∎

**Proposition 2.2.** (i) Let A ⊂ {1, …, N}² contain no non-degenerate parallelogram. In each row r with k_r points, let x_r be the leftmost point. The k_r − 1 numbers x − x_r for the other points x of the row are distinct values in {1, …, N − 1}. If two different rows r ≠ r′ produced the same value d, then x_r, x_r + d, x_{r′}, x_{r′} + d would be a non-degenerate parallelogram (its sides lie on two different rows). So Σ_r (k_r − 1) ≤ N − 1, and |A| ≤ N + (N − 1) = 2N − 1.

Sharpness: take the full first row and the full first column. Two equal difference vectors between distinct pairs either lie inside one row or column, which gives degenerate collinear quadruples, or are mixed vectors (x, −y) with x, y ≥ 1, which determine their pair uniquely.

(ii) For weak Sidon sets the sums a + b over pairs a ≠ b are pairwise distinct (see ErdosGyarfasBarrierForFourPointDistancePatterns, Rem 6). So C(n, 2) ≤ (2N − 1)², and n ≤ 2√2·N + 1. ∎

## 3. Theorem 3: the tally barrier

**Encoding.** For each problem in the table we consider unary languages. Some are existential, such as

  L_ex = {1^{⟨n, k⟩} : some admissible n-point configuration has value ≥ k},

for example "no 5 collinear and at least k four-point lines". Others are Ramsey-type, such as

  L_R = {1^n : every admissible n-point set contains the target},

for example "every n-point set with no ℓ collinear has k pairwise visible points", with k and ℓ fixed. Here ⟨·,·⟩ is any polynomial-time pairing. Every such language is a **tally** set: a subset of {1}*.

**Upper bound (PSPACE).** Fix n, and k where present. A configuration of n points has a combinatorial type: its collinearity, betweenness and orientation data, or for distances the equality pattern of the C(n, 2) distances. Each type is described by poly(n) bits. For each type, "this type is realisable" is an existential sentence over ℝ of size poly(n), or its negation. The value of the type (number of 4-point lines, presence of a hole or a visible clique, …) can be read off the type in polynomial time.

- L_ex: enumerate the types in polynomial space and accept if some type is realisable and has value ≥ k.
- L_R: accept if no realisable type is admissible and lacks the target.

ETR is in PSPACE (Canny 1988), and so is its complement. The enumeration reuses space. So L_ex and L_R are in PSPACE, measured in the unary input length.

**Lower bound barrier.** Berman (1978) proved: if some tally set T is NP-hard under polynomial-time many-one reductions (SAT ≤ₘᵖ T), then P = NP. Since NP ⊆ ∃ℝ, ETR is NP-hard. If a tally set T were ∃ℝ-hard under ≤ₘᵖ, then SAT ≤ₘᵖ ETR ≤ₘᵖ T, so T would be NP-hard and P = NP. Hence, unless P = NP, none of the unary extremal languages is ∃ℝ-hard or NP-hard under polynomial-time many-one reductions. ∎

*What this does and does not say.* It is the precise form of the caveat that "a completeness theorem is a statement about deciding realisability; it cannot by itself settle an extremal question". Completeness of the realisability problem gives the upper bound only. The asymptotic questions (o(n²) in #101, finiteness of N(k, ℓ), superlinear growth in #135) quantify over all n. They are not single instances of any decision problem, so no complexity statement applies to them. Thm 3 does not cover binary-encoded inputs (n written in binary), whose languages are not sparse.
