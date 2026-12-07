# Solvability probabilities and strong reducibilities: proofs

Status: written proof, not independently audited.

## 0. Setting

As in the earlier package SolvabilityProbabilitiesAreNotRandom: an *encoding* of an instance space I is a decidable prefix-free set P ⊆ {0,1}* of computable measure μ(P), with a computable bijection code⁻¹ : P → I. For A ⊆ I, X := code(A) ⊆ P and

  Ω(A) := μ(X) = Σ_{p ∈ X} 2^{−|p|}.

Fix the canonical enumeration p₀, p₁, … of P in length-lexicographic order; oracle questions to A (equivalently X, since X ≡₁ A by the computable bijection) are questions "p_i ∈ X?", and the *use* of a reduction is the largest such i. Reals are identified with their binary expansions (for dyadic rationals take the expansion ending in zeros); Ω↾n denotes ⌊2^n Ω⌋, i.e. the first n binary digits.

Known (earlier package, Theorem 1): for c.e. A, Ω(A) is left-c.e., A ≤_wtt Ω(A) with use ℓ+1 on an instance of code length ℓ, and Ω(A) ≤_T A. The question left open there: is Ω(A) ≤_wtt A always?

## 1. Every left-c.e. real is wtt-equivalent to a c.e. set

**Lemma 1.1.** Let α be left-c.e. with a computable increasing sequence of dyadic rationals α_s → α. Let C_α := { ⟨n, j⟩ : the value α_s↾n changes at least j times as s increases }. Then C_α is c.e. and α ≡_wtt C_α.

*Proof.* C_α is c.e. by definition. Since α_s is increasing, α_s↾n is nondecreasing in s and takes at most 2^n + 1 values, so it changes at most 2^n times. α ≤_wtt C_α: to compute α↾n, query ⟨n, j⟩ for j ≤ 2^n, obtaining the number N of changes, and run the approximation until α_s↾n has changed N times. If α is not a dyadic rational, the value reached is α↾n. (If α is a dyadic rational it is computable and there is nothing to prove.) The use is bounded by max_{j ≤ 2^n} ⟨n, j⟩. C_α ≤_wtt α: given ⟨n, j⟩, read α↾n (use n), wait for s with α_s↾n = α↾n (this happens because α_s → α from below and α is not a dyadic rational), and count the changes up to s. No later change can occur. ∎

This is standard; we include it because the next statement uses it.

**Theorem 1.2 (complete problems).** If A is c.e. and wtt-complete (for instance m-complete), then Ω(A) ≡_wtt A for every encoding. This applies to every Σ₁-complete problem of the Hilbert's tenth stock: H10 over Z, over rings of integers, over Q assuming Bhargava–Burungale (arXiv 2611.16130), the product fragments above the threshold, and the fixed-shape problems of the companion package ResourceBoundedIsomorphismOfDiophantineProblems.

*Proof.* A ≤_wtt Ω(A) is known. C_{Ω(A)} is c.e., so C_{Ω(A)} ≤_wtt A by completeness, and Ω(A) ≤_wtt C_{Ω(A)} by Lemma 1.1. ∎

So for every natural Σ₁-complete Diophantine problem the open question has a positive answer, for a trivial reason. The question has content only for incomplete c.e. problems. Such problems occur among one-parameter families and among H10 of computable fields of arbitrary c.e. degree (earlier packages).

## 2. A counterexample: wtt fails one way, tt fails the other

Fix the complete prefix code

  P := { 1^m 0 w : m ≥ 0, |w| = m }.

Its *level m* consists of 2^m strings of length 2m+1, each of weight 2^{−2m−1}, with total weight 2^{−m−1}. So μ(P) = 1, P is decidable, and every infinite binary sequence other than 1^ω has a prefix in P. We take I := P and the identity as code.

**Theorem 2.1.** There is a c.e. set X ⊆ P such that, with Ω := μ(X),
(a) Ω ≰_wtt X, and
(b) X ≰_tt Ω.
Together with the known facts, X ≤_wtt Ω and Ω ≤_T X, so X ≡_T Ω while the two are wtt-incomparable in the direction Ω → X and tt-incomparable in the direction X → Ω.

**Level sets and two counting facts.** For r ≥ 0 let S_r := { (2r+1)·2^a : a ≥ 0 }. The S_r are pairwise disjoint, and the elements of S_r above any j ∈ S_r are exactly j, 2j, 4j, ….
(F1) *Chains.* Let j ∈ S_r and suppose the levels j, 2j, …, 2^c j are entirely unused. Then every amount a with 0 ≤ a ≤ 2^{−j−1} + 2^{−2j−1} + … + 2^{−2^c j −1} is the weight of a set of strings from these levels, up to an error in [0, 2^{−2^{c+1} j −1}). (Level j realises every multiple of its string weight 2^{−2j−1} up to its capacity 2^{−j−1}. What remains is either below 2^{−2j−1}, which is exactly the capacity of level 2j, or it exceeds 2^{−j−1}, in which case level j is used in full. Continue with level 2j.) Under-approximation: the realised weight is ≤ a. Over-approximation within the same error is obtained by applying this to a + 2^{−2^{c+1}j−1} whenever that is still within the capacity.
(F2) *Mimic.* A single string of level j weighs 2^{−2j−1}, which is the total weight of level 2j (2^{2j} strings of weight 2^{−4j−1}).

**Requirements.** Let (Φ_e, φ_e)_e list all pairs of a Turing functional and a partial computable function, and (Γ_e)_e all partial computable truth-table reductions (x ↦ a table τ_x on bit positions ≤ q_x).

- W_e: if φ_e is total and Φ_e^X is total with use on argument n at most φ_e(n), then Φ_e^X ≠ Ω (as sequences of prefixes Ω↾n).
- T_e: if Γ_e is total, then Γ_e^Ω ≠ χ_X.

Priority order W_0 > T_0 > W_1 > T_1 > ….

**Global bookkeeping.**
- Each *instance* (a requirement together with the number of its initialisations so far) receives its own index r, computably and injectively, and uses only levels in S_r that exceed a threshold h fixed when the instance starts. h exceeds 2r+1, every level used by any instance so far, and every *restraint level* declared so far.
- When a requirement *acts* (enumerates strings into X), every lower-priority requirement is *initialised*: it starts a new instance and its old parameters are abandoned. Abandoned strings are never enumerated.
- *Protection values.* A requirement may hold a protection value d > 0. An instance of the i-th requirement started at stage s₀ receives the *budget* b := 2^{−s₀−i−2}·min({d_R : R of higher priority holds a protection value} ∪ {1}), and adds total weight at most b. So if R obtains d_R at stage s_R and is never initialised again, lower-priority requirements add less than Σ_{i, s₀ ≥ s_R} 2^{−s₀−i−2} d_R ≤ d_R/2 after s_R. (Every instance alive after s_R was started at s_R or later, because R's action initialised all lower requirements.)

**Strategy for W_e** (instance with index r, threshold h, budget b):
1. Choose j₀ ∈ S_r with j₀ > h and 2^{−j₀} < b. Put n := j₀ + 2. Wait for φ_e(n)↓ = u.
2. Let L be the least element of S_r above 2j₀ such that every p_i with i ≤ u has level < L. Declare L a restraint level. Put η := 2^{−2L−2}. Let k be least with k·2^{−n} − η ≥ Ω_s, and a := k·2^{−n} − η − Ω_s ∈ [0, 2^{−n}]. Using the chain j₀, 2j₀, …, L/2 (capacity ≥ 2^{−j₀−1} = 2^{−n+1}), add strings of weight in (a − 2^{−L−1}, a] (F1). This is an action. Now Ω ∈ (k2^{−n} − η − 2^{−L−1}, k2^{−n} − η]. Since L > n + 1, Ω↾n = k − 1. Set the protection value d := η.
3. Wait for a stage t at which Φ_e^{X_t} has converged on the first n digits with use ≤ u and gives k − 1.
4. Let g := k2^{−n} − Ω_t. Lower-priority additions since step 2 are < η/2, so g ∈ (η/2, η + 2^{−L−1}). Using the chain L, 2L, 4L, 8L, add strings of weight in [g, g + 2^{−16L−1}) (F1, over-approximation). The capacity 2^{−L−1} + 2^{−2L−1} + … exceeds η + 2^{−L−1} + 2^{−16L−1} because η = 2^{−2L−2}. This is an action. Now Ω_{t+1} ∈ [k2^{−n}, k2^{−n} + 2^{−2L}). Set d := (k+1)2^{−n} − Ω_{t+1} > 0.

**Strategy for T_e** (instance with index r, threshold h, budget b):
1. Choose j ∈ S_r with j > h and 2^{−2j−1} < b, and a string x of level j. Wait for Γ_e(x)↓ = (τ, q).
2. At the next stage t, let v := Ω_t + 2^{−2j−1}. If τ(v↾q) = 1, enumerate all of level 2j. If τ(v↾q) = 0, enumerate x. In either case Ω_{t+1} = v by (F2). This is an action. Set d := (⌊2^q v⌋ + 1)·2^{−q} − v > 0.

**Verification.** By induction along the priority order, each requirement is initialised only finitely often, and each instance acts at most twice. Different instances use disjoint level sets, so no instance ever finds its levels already used. The weight each instance adds is at most 2^{−n+1} + 2^{−L} < b (W_e) or 2^{−2j−1} < b (T_e).

*W_e.* Suppose φ_e is total and Φ_e^X is total with the stated use bound, and consider the last instance. Step 1 ends. While the instance waits at step 3 it holds d = η, so Ω < k2^{−n} − η/2 and Ω↾n = k − 1 throughout. If step 3 is never reached, Φ_e^X↾n ≠ k − 1 = Ω↾n. Indeed X↾(u+1) changes only finitely often, so Φ_e^X↾n equals Φ_e^{X_s}↾n for all large s, and that value is never k − 1. If step 3 is reached at t, then after step 4 no string p_i with i ≤ u ever enters X. Strings of this instance enumerated later come from levels ≥ L. Every instance started later has threshold above L. Higher-priority requirements never act again. So Φ_e^X↾n = Φ_e^{X_t}↾n = k − 1. Lower-priority additions after t + 1 total less than d/2, so the final Ω lies in [k2^{−n}, (k+1)2^{−n}) and Ω↾n = k.

*T_e.* Suppose Γ_e is total and consider the last instance. Step 2 is executed at some t. Afterwards Ω increases by less than d/2, so the final Ω has the same first q digits as v. If τ(v↾q) = 1, x is never enumerated, so Γ_e^Ω(x) = 1 ≠ 0 = χ_X(x). If τ(v↾q) = 0, x ∈ X and Γ_e^Ω(x) = 0 ≠ 1.

The point of the mimic (F2) is that both options move Ω by exactly the same amount. So the table is evaluated on a value of Ω that does not depend on the option chosen, and the option can be chosen after seeing the table's verdict on that value. ∎


**Remark 2.2 (where the computable measure enters).** Theorem 2.1 lives inside a complete computable code, so Ω ≤_T X holds there by the earlier Theorem 1. Without an ambient code of computable measure the Turing reduction itself can fail. Downey and LaForte (Presentations of computably enumerable reals, Theoret. Comput. Sci. 284, 2002) showed that there are non-computable left-c.e. reals all of whose presentations (c.e. prefix-free sets of that measure) are computable.

**Remark 2.3 (comparison with Chaitin's Ω).** For a universal prefix-free machine U, dom U ≡_wtt Ω_U and Ω_U is wtt-complete but not tt-complete (Calude–Nies, Chaitin Ω numbers and strong reducibilities, J.UCS 3, 1997). Theorem 2.1(b) is the analogue of the non-tt-completeness for a non-random measure inside a computable-measure code. Theorem 2.1(a) has no analogue for complete sets (Theorem 1.2).

## 3. The exact relation

For c.e. A under an encoding of computable measure:

| relation | always? | reference |
|---|---|---|
| A ≤_wtt Ω(A) (use ℓ + 1) | yes | earlier package, Theorem 1 |
| Ω(A) ≤_T A | yes | earlier package, Theorem 1 |
| Ω(A) ≤_wtt A | yes if A is wtt-complete (Theorem 1.2); fails for some A (Theorem 2.1(a)) | here |
| A ≤_tt Ω(A) | fails for some A (Theorem 2.1(b)) | here |
| Ω(A) ≤_wtt A ⟺ C_{Ω(A)} ≤_wtt A | yes (Lemma 1.1) | here |
| A ≤_tt Ω(A) for wtt-complete A (e.g. H10(Z) under a complete code) | OPEN | — |

**Why the last row is hard.** To defeat a tt-reduction for a complete A one would control a c.e. set V, transported into A by a one-one reduction (recursion theorem), and use the mimic trick on V's instances. Both options still move Ω by the same amount, so Ω's final value does not depend on the choice. But the rest of A enters uncontrollably, so the verdict τ(Ω↾q) is only a limit, while the choice between x and its mimics is a single irreversible Σ₁ event. In Theorem 2.1 we control all of X and can freeze Ω↾q; here we cannot. Calude–Nies use randomness of Ω for the non-tt-completeness, and Ω(A) is never random (earlier package, Theorem 2).

## 4. Weakest step

The bookkeeping of budgets and fresh levels in Theorem 2.1 is the only place where an error could hide. We checked it once adversarially. Three points in particular: the waiting protection η of W_e is respected while W_e waits at step 3, which may last forever (all instances started after step 2 have budgets ≤ 2^{−s₀−i−2}η). The level-set chains (F1) give exactly the precision used: the error after the chain ending at L/2 is below the capacity of level L, which is the first level reserved for step 4. Distinct instances never compete for levels, because the sets S_r are disjoint. A complete code forces fine granularity to come with small capacity, and the chains j, 2j, 4j, … are what make the two meet.
