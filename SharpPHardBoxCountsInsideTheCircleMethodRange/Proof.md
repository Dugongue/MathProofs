# #P-hard box counts inside the circle-method range

## 0. The question

For a form F of degree d in n variables whose singular locus is small (Birch: n − dim Sing(F) > (d − 1)2^d), the circle method gives

 #{x ∈ Z^n ∩ PΩ : F(x) = 0} = σ_∞(Ω)·𝔖(F)·P^{n−d} + O_{F,Ω}(P^{n−d−δ}) (P → ∞)

for a fixed box Ω (Birch 1962; for quadrics with n ≥ 5, and with weights also n ≥ 3, Heath-Brown 1996). A natural guess is that such a "smooth" counting function cannot be #P-hard. The guess is wrong in the form one would want, and the reason is precise.

- **Theorem 1.** Let Q₅ = x² + uz − vt. It is a nonsingular quadratic form in five variables, so Birch's condition holds (5 − 0 > 4). Counting its integer zeros in boxes ∏[a_i, b_i] (endpoints in binary, degenerate sides allowed) is #P-complete under deterministic parsimonious reductions.
- **Theorem 2.** For the nonsingular split quaternary form Q₄ = xy − zw, counting zeros in such boxes is #P-hard under Las Vegas Turing reductions.
- **Reading.** The circle-method asymptotic concerns dilates PΩ of one fixed region, a one-integer family of inputs. The hard inputs of Theorems 1–2 vary the *shape and position* of the box (thin sides). So #P-hardness and circle-method smoothness live on disjoint input families. #P-hardness survives inside the Birch range for quadrics (n = 5) and just below it (n = 4).

## 1. Theorem 1

Q₅ has Gram matrix diag(1) ⊕ (½ hyperbolic plane on (u, z)) ⊕ (−½ hyperbolic plane on (v, t)), of rank 5. So it is nonsingular, and indefinite.

Given (β, ν), take the box

 x ∈ [0, ν], u ∈ [β, β], z ∈ [0, ν], v ∈ [ν, ν], t ∈ [1, 1].

Its zeros are exactly (x, β, z, ν, 1) with x² + βz = ν and x, z ∈ N; every natural solution has x, z ≤ ν. So the box count equals N(β, ν) = #{(x, z) ∈ N² : x² + βz = ν}. That count is #P-complete under deterministic parsimonious reductions from #3SAT (companion package PointCountsOfTwoUnknownQuadraticsAndTodasTheorem, Theorem 1). Membership in #P holds because box points have polynomially many bits. ∎

## 2. Theorem 2

Q₄ = xy − zw has rank 4, so it is nonsingular. Take the box

 x ∈ [1, α], y ∈ [0, μ], z ∈ [1, 1], w ∈ [μ, μ].

Its zeros are (d, μ/d, 1, μ) with d | μ and 1 ≤ d ≤ α. So the count is #{d | μ : d ≤ α}, which is #P-hard under Las Vegas Turing reductions even with the factorisation of μ given (companion package, Theorem 5). ∎

For quadrics, Birch's condition reads n ≥ 5, so Q₄ sits just below the range, though still inside the range of Heath-Brown's weighted delta-method asymptotics for n = 4 (with a modified main term). Either way it is a nonsingular form of the kind for which the asymptotic is known.

## 3. What the circle method does and does not constrain

1. **Dilates.** For fixed Q and Ω, the input is a single integer P (in binary) and the output is N(PΩ). Its exact complexity is OPEN; it is of Gauss-circle type. Theorems 1–2 say nothing here, and nothing we know makes this family #P-hard.
2. **Relative approximation.** Every #P function admits a relative (1 ± ε)-approximation in randomized polynomial time with an NP oracle (Stockmeyer 1983). So the main-term approximation from the circle method gives no complexity distinction: approximate counting is already easy relative to NP for every shape, and exact counting is #P-hard for these shapes.
3. **Fat boxes.** Our hard boxes have sides of length 1. Whether counting in boxes with all sides of length ≥ L (L given, or L ≥ |endpoints|^c) stays #P-hard for a fixed nonsingular form is OPEN. For L ≥ |endpoints|^c the box is a bounded distortion of a dilate, and the circle method with uniformity in the region begins to apply.
4. **Three variables.** For fixed ternary forms such as x² + y² − z², a thin box gives representation counts of a number as a sum of two squares in an angular window. These reduce to signed sums of arguments of Gaussian primes ("angle knapsack"). A Las Vegas #P-hardness proof would need Gaussian primes with prescribed argument in short sectors together with their density. We did not carry this out: OPEN.

## 4. Self-check

- **Degenerate sides** are legitimate boxes ([a, a]). Without them, fix a coordinate by an equation instead: Theorem 1 then becomes the four-variable inhomogeneous polynomial x² + uz − v with two degenerate sides, which is the same thing.
- **Nonsingularity** is of the quadratic form in all variables, including the "parameter" coordinates u, v, t. That is exactly what the Birch condition refers to.
- **The seed** "box counts in the Birch range are smooth, hence not #P-hard": KILLED as a statement about box counts. It is true only in the sense of item 3.2 (relative approximation), which holds for every #P function anyway.
- **Weakest step.** Theorem 2 inherits the Las Vegas reduction (primes in short intervals) of the companion package. Theorem 1 inherits the window lemma there.
