# Simultaneous surgery on parallel circles: the trichotomy

> **Status.** Informal written proofs, self-checked and checked once more independently, for review. Nothing here is machine-checked. The last row of Theorem 1 uses Bhargava–Burungale (arXiv 2611.16130) for completeness.

Let L_N be N parallel circles in S² × S¹. For a sublink S and one slope per circle, M_S is the result of Dehn surgery on the circles of S, the others being ignored. A slope is a primitive pair (n, b) up to sign, written ρ = b/n ∈ Q ∪ {∞}, where ρ = 0 is the trivial surgery. As in the package `SimultaneousSurgeryAndTangles`,

|H_1(M_S)| = |T_S|, T_S = Σ_{v∈S} b_v ∏_{w∈S, w≠v} n_w (0 means infinite).

An instance prescribes sublinks 𝒮 that must give S³ and sublinks ℐ that must give infinite H_1. The question is whether one choice of slopes meets every test. All sublinks are nonempty.

**Theorem 1 (trichotomy).** Let s and i be the largest numbers of components allowed in 𝒮 and in ℐ.

| S³ tests | infinite-H_1 tests | complexity |
|---|---|---|
| s ≤ 1 | any i | polynomial time |
| s ≥ 2 (or unbounded) | i ≤ 2 (or none) | NP-complete |
| s ≥ 2 | i ≥ 3 | at least as hard as deciding rational zeros of polynomials; c.e.-complete by Bhargava–Burungale |

In particular, with S³ tests only, on sublinks of every size, the problem is NP-complete.

**Theorem 2 (retraction).** Suppose 𝒮 has sublinks of any size and ℐ has sublinks of at most two components. If the instance has a solution, it has one with every slope in Z ∪ {∞}. The same is true if, in addition, some sublinks of at most three components are only required to give integral homology spheres; the new solution gives S³ on those as well.

The third row of Theorem 1 is the earlier package, Theorem A(2). The rest is proved here.

## 1. When M_S is S³

If M_S = S³ then T_S = ±1. Suppose T_S = ±1.

- At most one circle of S has n_v = 0, since two would make T_S = 0. If n_v = 0, then T_S = ±∏_{w≠v} n_w, so n_w = ±1 for all w ≠ v, and M_S = S³.
- If no n_v is 0, M_S is the Seifert manifold over S² with multiplicities |n_v|. It is S³ when at most two of them exceed 1. Otherwise its fundamental group maps onto a nontrivial triangle or polygon group, so it is not S³.

Two cases will be used: **(a)** exactly one slope is ∞ and the others are integers: M_S = S³. **(b)** all slopes are integers: T_S = ±Σρ_v, and M_S = S³ iff Σρ_v = ±1.

## 2. Parity rounding

Define R : Q ∪ {∞} → Z ∪ {∞}. For ρ = b/n in lowest terms,

- if n is even (including n = 0), R(ρ) = ∞;
- if n is odd, R(ρ) is the integer r with r ≡ b mod 2 and |r − ρ| < 1.

In the second case r exists and is unique: for an integer ρ it is ρ itself; otherwise the candidates are the two consecutive integers around ρ, of which exactly one has the right parity. If ρ is not an integer, |r − ρ| ≤ 1 − 1/|n|. Clearly R(−ρ) = −R(ρ), and R(0) = 0.

**Lemma 3.** Let T_S = ±1, and suppose that either some n_v in S is even, or at most three of the slopes in S are not integers. Then the slopes R(ρ_v), v ∈ S, give S³.

*Proof.* If two of the n_v were even, every term of T_S would be even.

*Exactly one n_v even.* Then R gives one ∞ and integers elsewhere: case (a).

*All n_v odd.* Choose signs so that n_v > 0. Modulo 2, T_S ≡ Σ b_v ≡ Σ R(ρ_v), so Σ R(ρ_v) is odd. Let n_1, …, n_k, k ≤ 3, be the denominators that exceed 1. As Σρ_v = ±1/(n_1⋯n_k),

|Σ R(ρ_v)| ≤ 1/(n_1⋯n_k) + Σ_{j≤k} (1 − 1/n_j).

For k = 0, 1 the right side is 1. For k = 2 it is below 2, and for k = 3 it is below 3, because 1/(n_1⋯n_k) < 1/n_1. So the odd integer Σ R(ρ_v) is ±1: case (b). ∎

*Proof of Theorem 2.* Replace every slope by R of it. A test S ∈ 𝒮 has T_S = ±1, and if all its n_v are odd (so nonzero), at most two slopes are not integers by Section 1. Lemma 3 applies. It also applies to homology-sphere tests with at most three components. An infinite-H_1 test on one circle says ρ = 0, and on two circles says σ = −ρ; R preserves both. ∎

## 3. Proof of Theorem 1

**s ≤ 1.** Single circles in ℐ must have slope 0. Let Z be the set of circles with slope forced to 0, starting from these, and closed under: if a test in ℐ has exactly one circle outside Z, add that circle. (The sum of the slopes is then that one slope, and T_S = 0 forces it to be 0.) A circle of Z that is in 𝒮 makes the instance infeasible. Otherwise give slope 0 on Z and ∞ elsewhere. A single circle with slope ∞ gives S³. A test in ℐ has either no circle outside Z, so T_S = 0, or at least two slopes ∞, so T_S = 0.

**s ≥ 2, i ≤ 2: membership.** By Theorem 2 guess the set W of circles with slope ∞, and for each S ∈ 𝒮 disjoint from W a sign ε_S. Check: |S ∩ W| ≤ 1 for S ∈ 𝒮; single tests of ℐ avoid W; pairs of ℐ lie inside W or avoid it. Then solve the linear Diophantine system Σ_{v∈S} k_v = ε_S (S ∈ 𝒮, S ∩ W = ∅), k_v = 0 ({v} ∈ ℐ), k_v + k_w = 0 ({v,w} ∈ ℐ, outside W), in polynomial time. Conversely such data solve the instance by cases (a), (b).

**Hardness.** With 𝒮 consisting of pairs and ℐ empty, the instance is solvable iff the graph is 3-colourable (earlier package, Theorem A(1)). ∎

## 4. Tangles

Let N be the numerator closure.

**Corollary 4.** A system of equations N(X_{v_1} + ⋯ + X_{v_m}) = unknot, with sums of any length, in unknown rational tangles, is solvable iff it is solvable with every X_v an integral tangle or the tangle ∞. Solvability is NP-complete. This follows from Theorem 2, as the double branched cover of the closure is M_S and a link with double branched cover S³ is the unknot. A tangle may be repeated in a sum: Lemma 3 holds with multiplicities.

**Corollary 5.** For *arbitrary* two-string tangles, and sums of any length, it is NP-complete to decide whether tangles can be chosen so that every listed closure is *some* knot. A solution exists iff each tangle can be given a type 0, 1 or ∞ so that every listed sum has either exactly one ∞, or no ∞ and an odd number of 1s.

*Proof.* A closed component in a tangle prevents every closure using it from being a knot, so tangles have none. A tangle without closed components joins its ends like 0, 1 or ∞, and the number of components of a closure depends only on these types. For the rational tangles 0, 1, ∞ the closure is a knot iff its determinant T_S is odd, which is the stated condition. Pairs alone give 3-colourability. ∎

## 5. Homology-sphere tests on four or more circles

Lemma 3 fails there: the slopes 1/3, 1/5, 1/7, −48/71 have T = ±1, and R takes them to 1, 1, 1, 0. The failure is real. By [homology-sphere tests](HomologySphereTests.md), with large tests every rational slope can be forced exactly, up to one common sign, so there is no retraction to ℤ ∪ {∞} or to bounded denominators. Solutions can also be forced to have doubly exponential denominators. Whether the homology-sphere problem is decidable is open.
