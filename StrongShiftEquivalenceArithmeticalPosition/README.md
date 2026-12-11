# Williams' problem: the exact arithmetical position of strong shift equivalence

**Status: informal, not independently audited.** Proofs in [Proof.md](Proof.md). Williams' decidability question (is conjugacy of one-dimensional shifts of finite type decidable?) remains OPEN. Nothing here decides it.

## Background
For square nonnegative integer matrices A, B: *elementary strong shift equivalence* A ≈₁ B means A = RS and B = SR for some nonnegative integer matrices R, S. *Strong shift equivalence* (SSE) is the transitive closure of ≈₁. *Shift equivalence* (SE) asks for R, S and a lag ℓ with A^ℓ = RS, B^ℓ = SR, AR = RB, SA = BS. Williams (1973): the edge shifts X_A, X_B are topologically conjugate iff A, B are SSE over ℤ₊. Kim–Roush (1992 reducible, 1999 irreducible) gave pairs that are SE but not SSE.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | CORRECTION: SSE over ℤ₊ is Σ⁰₁, not Σ¹₁. The witness is a finite chain of integer matrices. SE is also Σ⁰₁ | PROVED |
| 2 | Elementary SSE between *essential* matrices (no zero row or column) is decidable. Every entry of R, S is at most the largest entry of A | PROVED |
| 3 | An irreducible m×m nonnegative integer matrix with Perron root λ has all entries ≤ λ^m | PROVED |
| 4 | For irreducible essential A, B and any s, "A, B are joined by a chain of elementary SSEs through essential matrices of size ≤ s" is decidable. Chains can be taken repetition-free, so the lag is bounded by a computable function of (λ_A, s) | PROVED |
| 5 | On irreducible essential pairs the following are equivalent: SSE is decidable; non-SSE is r.e.; there is a computable bound β(A, B) on the matrix sizes needed in some essential chain for every SSE pair. The SSE invariants known so far (SE, and so the K-theoretic invariants it carries) do not decide SSE, by Kim–Roush | PROVED, modulo Williams' decomposition theorem (chains through essential graphs; recalled, not reopened) |
| 6 | **One dimension up the problem is Σ⁰₁-complete.** For d ≥ 2, topological conjugacy of ℤ^d shifts of finite type is Σ⁰₁. Even conjugacy to the fixed full 2-shift on ℤ^d is Σ⁰₁-complete | PROVED (upper bound by compactness; hardness from Berger plus a disjoint-union and transitivity argument; probably known to specialists) |
| 7 | Over ℝ₊ with real-algebraic inputs, size- and lag-bounded SSE is decidable (Tarski), so SSE-ℝ₊ is Σ⁰₁ as well | PROVED |
| 8 | Where Σ¹₁ does appear: topological conjugacy of *arbitrary* subshifts, as a relation on the hyperspace of closed subsets of 𝒜^ℤ, is F_σ (Borel, Σ⁰₂). Measure-theoretic isomorphism of ergodic transformations is complete analytic (Foreman–Rudolph–Weiss). So the analytic level belongs to the measurable category, not to SFT conjugacy | PROVED (F_σ); cited (FRW) |

## The real position, in one line
SSE over ℤ₊ is Σ⁰₁. It is not known to be decidable and not known to be Σ⁰₁-complete. In dimension ≥ 2 it is Σ⁰₁-complete (Theorem 6). Williams' problem asks whether dimension one drops to Δ⁰₁. By Theorem 5 that is the same as asking for a computable bound on the sizes of intermediate matrices.

## What the Σ¹₁ method did and did not give
- Step 1 found an error in the pasted list: SSE is Σ⁰₁, not Σ¹₁ (Theorem 1). The genuinely analytic neighbour is measure conjugacy (Theorem 8).
- Step 2: SSE is a fixed-shape bilinear system RS = A, SR = B over ℕ. Bounded-shape instances are decidable by the entry bounds (Theorems 2–4), so a Σ¹₁ compiler has nothing to compile. The only infinite resource is the unbounded size of the intermediate matrices.
- Step 3: the geometric and K-theoretic invariants that are known (dimension groups, SE; Wagoner's K₂ and sign-gyration obstructions; NK₁ in the Boyle–Schmieding ring setting) are the right kind of tool. But any invariant that factors through SE cannot decide SSE (Kim–Roush). Theorem 6 shows that any decision procedure must use one-dimensionality in an essential way.

## Prior art and credits
R. F. Williams (1973); K. H. Kim and F. W. Roush (decidability of SE, 1988; counterexamples 1992, 1999); J. Wagoner (the space RS and its K-theory); M. Boyle and S. Schmieding (SSE over rings and NK₁); D. Lind and B. Marcus, *An Introduction to Symbolic Dynamics and Coding* (Ch. 2, 7); R. Berger (1966, domino problem); E. Jeandel and P. Vanier (hardness of conjugacy and factorisation for multidimensional subshifts), whose work likely contains Theorem 6 in some form; J. Clemens (conjugacy of subshifts as a countable Borel equivalence relation); M. Foreman, D. Rudolph and B. Weiss (the conjugacy problem in ergodic theory, Annals 2011). No prior package in this collection treats SSE.

## Open questions
1. Is SSE over ℤ₊ decidable (Williams)? Is it Σ⁰₁-complete? Either answer would be new.
2. Is there a computable size bound for 2×2 matrices, or for pairs SE to a full shift?
3. Does SE-ℝ₊ imply SSE-ℝ₊ for primitive matrices? If it did, Theorem 7 would make SSE-ℝ₊ decidable on real-algebraic inputs, given decidability of SE-ℝ₊.
