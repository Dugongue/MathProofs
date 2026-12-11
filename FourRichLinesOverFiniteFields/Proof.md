# Proofs

Notation: F_q is the field with q = p^e elements, χ its quadratic character, AG(2, q) = F_q² the affine plane and PG(2, q) the projective plane. For a finite point set P, t_k(P) is the number of lines meeting P in exactly k points. Elementary symmetric functions are e_j and power sums p_j.

## 0. Lines through a polynomial graph

**Lemma 0.** Let k ≥ 2 and P_k = {(x, x^k) : x ∈ F_q}. A vertical line meets P_k in exactly one point. The non-vertical line y = mx + b meets P_k in the points with x a root of x^k − mx − b, so in at most k points. For k ≥ 3, a k-subset A = {a₁, …, a_k} ⊂ F_q is the full intersection of P_k with a line iff e₁(A) = … = e_{k−2}(A) = 0, and that line is unique.

*Proof.* The first two sentences are clear. If A is the root set of x^k − mx − b, then ∏(x − aᵢ) = x^k − mx − b, so the coefficients of x^{k−1}, …, x² vanish, that is, e₁ = … = e_{k−2} = 0 up to sign. Conversely, if these vanish, then ∏(x − aᵢ) = x^k + (−1)^{k−1}e_{k−1}x + (−1)^k e_k, which is of the form x^k − mx − b. The line y = mx + b then meets P_k in exactly the k points of A, because the polynomial has no other roots. Distinct lines give distinct (m, b). ∎

So t_k(P_k) is the number of k-subsets of F_q with e₁ = … = e_{k−2} = 0, and P_k has no k + 1 collinear points.

## 1. Theorem 1 (k = 4, q odd)

By Lemma 0, t₄(P₄) = D/24, where D is the number of ordered 4-tuples (a₁, …, a₄) of **distinct** elements with e₁ = e₂ = 0. Since q is odd, e₂ = (p₁² − p₂)/2, so the conditions are p₁ = p₂ = 0.

**Step 1: all tuples.** Put a₄ = −(a₁ + a₂ + a₃). Then p₂ = 0 becomes 2Q(a₁, a₂, a₃) = 0, where

  Q = a₁² + a₂² + a₃² + a₁a₂ + a₁a₃ + a₂a₃.

The Gram matrix of Q has 1 on the diagonal and 1/2 off it. Its determinant is 1/2 ≠ 0 (eigenvalues 2, 1/2, 1/2), so Q is nondegenerate in every odd characteristic. A nondegenerate ternary form over F_q has exactly q² zeros in F_q³. Indeed, by Chevalley–Warning it has a nontrivial zero, so the projective conic Q = 0 is a smooth conic with a rational point. Projection from that point identifies it with P¹, so the conic has q + 1 points, and the affine cone has 1 + (q − 1)(q + 1) = q² points. So the number of all tuples with p₁ = p₂ = 0 is N(0̂) = q².

**Step 2: tuples constant on the blocks of a set partition.** For a set partition π of {1, 2, 3, 4}, let N(π) be the number of solutions with aᵢ = aⱼ whenever i, j are in the same block. Write b₁, b₂, … for the block values.

- Type (2,1,1), 6 partitions. The conditions are 2b₁ + b₂ + b₃ = 0 and 2b₁² + b₂² + b₃² = 0. Eliminate b₃ = −2b₁ − b₂ to get 6b₁² + 4b₁b₂ + 2b₂² = 2(3b₁² + 2b₁b₂ + b₂²) = 0. This binary form has discriminant 4 − 12 = −8 ≠ 0. A nondegenerate binary form has 2q − 1 zeros if its discriminant is a square and 1 zero otherwise. So N = A := 1 + (q − 1)(1 + χ(−2)). For p = 3 the form is b₂(2b₁ + b₂), so A = 2q − 1, consistent with χ(−2) = χ(1) = 1.
- Type (2,2), 3 partitions. 2b₁ + 2b₂ = 0 and 2b₁² + 2b₂² = 0 give b₂ = −b₁ and 4b₁² = 0, so N = 1.
- Type (3,1), 4 partitions. 3b₁ + b₂ = 0 and 3b₁² + b₂² = 0. For p ≠ 3 this gives 12b₁² = 0, so N = 1. For p = 3 it gives b₂ = 0 with b₁ free, so N = q. Call this B.
- Type (4), 1 partition. 4b = 0 gives N = 1.

**Step 3: Möbius inversion** on the partition lattice. μ(0̂, π) = ∏_blocks (−1)^{|β|−1}(|β| − 1)!, which is 1, −1, 1, 2, −6 for the types (1,1,1,1), (2,1,1), (2,2), (3,1), (4). Hence

  D = q² − 6A + 3 + 8B − 6.

- p ≥ 5, χ(−2) = −1: A = 1, B = 1, so D = q² − 1.
- p ≥ 5, χ(−2) = 1: A = 2q − 1, B = 1, so D = q² − 12q + 11 = (q − 1)(q − 11).
- p = 3: A = 2q − 1, B = q, so D = q² − 4q + 3 = (q − 1)(q − 3).

Dividing by 24 gives Theorem 1. As a check, all three are divisible by 24: q² − 1 for q coprime to 6; (q² − 1) − 12(q − 1); and (q − 1)(q − 3), a product of consecutive even numbers with q − 3 ≡ 0 mod 3.

Hand checks:
- q = 5 (χ(−2) = −1): the formula gives 1. The only 4-subset of F₅ with sum 0 is {1, 2, 3, 4}, and its squares sum to 10 ≡ 0.
- q = 7 (χ(−2) = −1): the formula gives 2. The sum and the square sum of all of F₇ are both 0, so 4-subsets correspond to complementary 3-subsets T with p₁ = p₂ = 0, i.e. e₁ = e₂ = 0. Then T is the root set of x³ − c with c ≠ 0, namely T = {1, 2, 4} or {3, 5, 6}.

∎

## 2. Theorem 2 (characteristic 2)

Let q = 4^m, so F₄ ⊂ F_q, and P = {(x, x⁴)}. The map x ↦ x⁴ is additive in characteristic 2 and satisfies (tx)⁴ = t⁴x⁴ = tx⁴ for t ∈ F₄. So P is an F₄-subspace of F_q².

Given distinct u = (a, a⁴) and v = (b, b⁴) in P, the four points u + t(v − u), t ∈ F₄, are distinct, lie in P and lie on the F_q-line through u and v. That line is not vertical, so by Lemma 0 (whose degree count holds in every characteristic) it meets P in at most 4 points. Hence every line meets P in 0, 1 or 4 points, and every pair of points lies on exactly one 4-point line:

  t₄ = C(q, 2)/6 = n(n − 1)/12.

The 4-point lines are exactly the F₄-affine lines of P ≅ F₄^m, so P is an embedded AG(m, 4). For m = 2 it is all of AG(2, 4). ∎

## 3. Theorem 3 (characteristic 3)

Let q = 3^m with m ≥ 2. Let U = {(x, x³, x⁹) : x ∈ F_q} ⊂ F_q³. Since Frobenius is additive and F₃-linear, U is an F₃-subspace of dimension m. Let L = {⟨u⟩_{F_q} : u ∈ U \ 0} ⊂ PG(2, q).

**Scattered.** Suppose (x′, x′³, x′⁹) = λ(x, x³, x⁹) with x ≠ 0. Then λ = x′/x and λ³ = λ, so λ ∈ F₃. Hence each point of L comes from exactly the two vectors ±u, and |L| = (3^m − 1)/2.

**Line intersections.** A line of PG(2, q) is a 2-dimensional F_q-subspace W = {aX + bY + cZ = 0}. The points of L on W correspond to U ∩ W = {x : ax + bx³ + cx⁹ = 0}, which is the kernel of an F₃-linear map. For m ≥ 3 the polynomial ax + bx³ + cx⁹ is nonzero of degree ≤ 9 < q, so the kernel has at most 9 elements and F₃-dimension at most 2. For m = 2, x⁹ = x on F₉, and the kernel has dimension at most 2 = m. So W contains 0, 1 or (3² − 1)/2 = 4 points of L.

**Every pair lies on a 4-point line.** For distinct points ⟨u⟩, ⟨v⟩ of L, the vectors u, v are F₃-independent (scattered). The line W = ⟨u, v⟩_{F_q} contains the F₃-span of u and v, which gives 4 points of L. So every pair lies on a unique 4-point line, no line has 5 points, and

  t₄ = n(n − 1)/12 with n = (3^m − 1)/2.

The 4-point lines are the lines of PG(U) ≅ PG(m − 1, 3). For m = 3 this is PG(2, 3), with 13 points, inside PG(2, 27). ∎

## 4. Theorem 4 (general prime power r)

Replace F₄ by F_r in §2: P = {(x, x^r)} ⊂ AG(2, r^m) is an F_r-subspace, and lines through two of its points carry exactly the r points u + F_r(v − u). This gives AG(m, r).

Replace 3 by r in §3, using U = {(x, x^r, x^{r²})}:
- λ^r = λ gives λ ∈ F_r, so U is scattered;
- ax + bx^r + cx^{r²} has at most r² roots (for m ≥ 3; for m ≤ 2 the dimension bound is trivial), so every line meets the set in 0, 1 or r + 1 points.

This gives PG(m − 1, r). With r = 4 (affine) and r = 3 (projective) we get 4-point lines; with r = 3 (affine) and r = 2 (projective) we get 3-point lines with no ordinary lines, so Sylvester–Gallai fails in characteristics 2 and 3 with the orchard number n(n − 1)/6. ∎

## 5. Theorem 5 (cubic graph, p ≥ 5)

By Lemma 0, t₃ is the number of 3-subsets with e₁ = 0. Count ordered triples of distinct elements with sum 0:
- all solutions: q²;
- type (2,1), 3 partitions, μ = −1: 2b₁ + b₂ = 0 gives q solutions;
- type (3), μ = 2: 3b = 0 gives 1 solution, since p ≠ 3.

So there are q² − 3q + 2 = (q − 1)(q − 2) ordered triples, and t₃ = (q − 1)(q − 2)/6.

Since P has no 4 collinear points, t₂ + 3t₃ = C(q, 2), which gives t₂ = q(q − 1)/2 − (q − 1)(q − 2)/2 = q − 1.

Finally q is coprime to 6, so q ≡ ±1 (mod 6) and n(n − 3) ≡ 4 (mod 6) for n = q. Hence ⌊n(n − 3)/6⌋ + 1 = (n(n − 3) + 2)/6 = (q − 1)(q − 2)/6. ∎

## 6. Corollary 6

Thm 1 gives t₄ ≥ (q − 1)(q − 11)/24 for every odd q with p ≥ 5, and the n = q points have no five collinear. Thms 2 and 3 handle p = 2 and p = 3. Over ℝ, the same set P₄ has no 4-point line at all: p₁ = p₂ = 0 forces aᵢ = 0. More generally, the identity behind Thm 1 is a sum of squares, which is impossible in an ordered field. ∎
