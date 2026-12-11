# Proofs

## Conventions

A balanced presentation is P = ⟨x₁,…,x_n | r₁,…,r_n⟩ with each r_i a word in x_j^{±1}. Its length ℓ(P) is Σ|r_i|. AC moves follow Lackenby (arXiv 2606.06122, §1):

- (0) insert or delete x_i x_i^{-1} or x_i^{-1} x_i in some r_j;
- (1) r_i ↦ r_i^{-1};
- (2) r_i ↦ r_i r_j or r_j r_i, for j ≠ i;
- (3) r_i ↦ x_j r_i x_j^{-1} or x_j^{-1} r_i x_j.

Stable moves add (4): add a generator x_{n+1} together with the relator x_{n+1}, or the reverse, when no other relator uses x_{n+1}. AC(P) is the least number of moves (0)–(3) taking P to the standard presentation I_n = ⟨x₁,…,x_n | x₁,…,x_n⟩, and ∞ if there is no such sequence. SAC(P) is the analogue with (0)–(4), with target ⟨x₁ | x₁⟩. Presentations are coded by natural numbers in the usual way.

**Lemma 0 (finite branching).** For each P only finitely many presentations arise from P by one move. Hence, for each N, the set R_N(P) of presentations reachable from P in at most N moves is finite and computable from (P, N).

*Proof.* Move (0) has at most (ℓ(P)+1)·2n·2 instances (a position, a generator, an order). Moves (1)–(3) have at most n + 2n² + 4n² instances. Move (4) adds one fixed generator, or removes one of at most n generators. ∎

**Lemma 0′.** If P ∈ BT then no r_i is the empty word, so n ≤ ℓ(P). Hence BT contains only finitely many presentations of length at most ℓ, for each ℓ.

*Proof.* If r_i is empty, the group is presented by n generators and n−1 relators. Its abelianisation is ℤⁿ modulo n−1 vectors, which has rank at least 1, so the group is not trivial. There are finitely many words of total length at most ℓ over at most 2ℓ letters. ∎

## Result 1 (logical form)

P ∈ BT iff, for every i, x_i equals a product of conjugates of r_j^{±1} in the free group F_n. Each such equation is a finite object that can be checked by free reduction. So BT = {P : ∃ certificate} is Σ⁰₁.

P ∈ AT iff ∃N with I_n ∈ R_N(P). This is Σ⁰₁ by Lemma 0.

ACC is ∀P (P ∈ BT → P ∈ AT), that is ∀P (¬Σ⁰₁ ∨ Σ⁰₁). This is Π⁰₂, because ¬Σ⁰₁ is Π⁰₁ ⊂ Π⁰₂ and Σ⁰₁ ⊂ Π⁰₂, and Π⁰₂ is closed under ∨ and ∀.

The stable conjecture is the same with R_N computed using the moves (0)–(4). That set is still finite and computable by Lemma 0, so the stable conjecture is also Π⁰₂.

"P is a counterexample" is P ∈ BT ∧ P ∉ AT, a Σ⁰₁ ∧ Π⁰₁ sentence. Hence ¬ACC = ∃P (…) is Σ⁰₂. ∎

## Result 2 (single presentations)

"AK(n) is AC-trivial" says ∃N (I₂ ∈ R_N(AK(n))). This is a Σ⁰₁ sentence. Robinson arithmetic Q is Σ⁰₁-complete: every true Σ⁰₁ sentence is provable in Q. So if AK(n) is AC-trivial, Q proves it, and so do PA and ZFC.

The negation is Π⁰₁. By Gödel's theorem some true Π⁰₁ sentences are unprovable in ZFC. Nothing excludes "AK(3) is not AC-trivial" from being one of them.

Every arithmetical sentence is absolute between transitive models of ZFC with the same ω. In particular it is invariant under forcing, so none of these statements is forcing-independent. (Independence in the sense of incompleteness remains possible at every level, Π⁰₁ included.) ∎

## Result 3 (bounded versions)

*ACC_f is Π⁰₁ for computable f.* ACC_f says ∀P (P ∉ BT ∨ I_n ∈ R_{f(ℓ(P))}(P)). The second disjunct is decidable by Lemma 0, and P ∉ BT is Π⁰₁. So ACC_f is ∀P (Π⁰₁ ∨ decidable), which is Π⁰₁.

*(i) ⇒ (ii).* ACC_f implies ACC. To decide whether P ∈ BT, compute R_{f(ℓ(P))}(P) and check whether it contains I_n.

- If it does, then P is AC-equivalent to I_n. AC moves preserve the isomorphism type of the presented group, so P ∈ BT.
- If it does not, then P ∉ BT, because ACC_f would otherwise give I_n ∈ R_{f(ℓ(P))}(P).

*(ii) ⇒ (i).* Define f(ℓ) = max{AC(P) : P ∈ BT, ℓ(P) ≤ ℓ}, with max ∅ = 0. To compute f(ℓ):

1. list the finitely many presentations of length at most ℓ with n ≤ ℓ (Lemma 0′);
2. use the decision procedure for BT to keep those in BT;
3. for each kept P, find AC(P) by breadth-first search over R_0(P) ⊆ R_1(P) ⊆ ⋯, which stops by ACC.

Then ACC_f holds by construction. ∎

*Remark.* Lackenby (2606.06122, §1) states that AC(P) is "finite and computable for every P" iff ACC holds and triviality of balanced presentations is decidable. Result 3 is the same fact written as an equivalence with a Π⁰₁ sentence.

## Result 4 (any computable bound is huge)

Bridson (arXiv 1504.04187, Theorem A, opened) gives, for each k ≥ 4, explicit k-generator presentations P_n ∈ BT with:

- P_n AC-trivialisable;
- ℓ(P_n) ≤ 24(n+1);
- at least Δ(⌊log₂ n⌋) dihedral AC moves needed to trivialise P_n.

A dihedral move (r_j ↦ r_j·u r_i^{±1} u^{-1}, or a basic move) counts at most as many steps as the basic moves that realise it. So AC(P_n) ≥ Δ(⌊log₂ n⌋). If ACC_f holds, then f(24(n+1)) ≥ f(ℓ(P_n)) ≥ AC(P_n) ≥ Δ(⌊log₂ n⌋), using f monotone. We may assume f is monotone, replacing it by ℓ ↦ max_{m≤ℓ} f(m), which is still computable.

So f grows faster than any fixed-height tower of exponentials. This does **not** refute ACC_f for Ackermann-type f. ∎

## Result 5 (simple-homotopy barrier)

Let P ∈ BT and let K = K_P be its presentation complex: one 0-cell, n 1-cells and n 2-cells.

- π₁(K) = 1, so H₁(K) = 0.
- χ(K) = 1 − n + n = 1.
- H₂(K) is a subgroup of the free abelian group C₂ ≅ ℤⁿ, so it is free. From χ = 1 = rank H₀ − rank H₁ + rank H₂ we get rank H₂ = 0, so H₂(K) = 0.

By Hurewicz, π₂(K) = H₂(K̃) = H₂(K) = 0, since K is simply connected. Higher homology vanishes because K has dimension 2. By Whitehead's theorem K is contractible.

A homotopy equivalence between finite CW complexes with trivial fundamental group has torsion in Wh(1) = 0. So K is simple-homotopy equivalent to a point.

AC moves (0)–(3) and the stable move (4) change K by a homotopy equivalence; in fact they are realised by 3-deformations. So the simple homotopy type is constant on the whole of BT and equals that of a point.

Hence any invariant I of finite 2-complexes that depends only on the simple homotopy type (homotopy groups, homology of covers, torsions, and so on) takes the same value on every P ∈ BT and on I_n. Such an I can never show that P is not AC-trivial, not even stably. A certificate of a counterexample must be an invariant of the finer 3-deformation (AC) class that is not a simple-homotopy invariant. ∎

## Result 6 (reduction to the thickenable class)

A presentation is thickenable if K_P embeds in some 3-manifold. Lackenby (2606.06122, Theorem 1.3, opened; first stated by Guo, completed by Lackenby) proves that every thickenable P ∈ BT is AC-trivial.

- (⇒) If ACC holds, P is AC-equivalent to I_n. Its complex is a wedge of n circles with n discs glued along the circles, which embeds in ℝ³, so I_n is thickenable.
- (⇐) If P is AC-equivalent to a thickenable Q, then Q ∈ BT, since AC moves preserve the group. So Q is AC-trivial by Theorem 1.3. AC-equivalence is an equivalence relation, because every move is invertible by moves, so P is AC-trivial.

The stable statement is the same argument with SAC. Lackenby (§1) states it, using the stable AC-triviality of thickenable presentations, which follows from Perelman's theorem. ∎

Thickenability is decidable (Neuwirth's algorithm, as cited by Lackenby). So Result 6 turns ACC into a statement about reaching a decidable class.

## Result 7 (status of AK(3)) — correction

AK(n) = ⟨x, y | xyx = yxy, x^{n+1} = y^n⟩ (Lackenby's indexing; other papers shift n).

- **AK(2)** is AC-trivial (Myasnikov 1999/2003, cited as [Mia03] in 2408.15332 and as [13] in 2501.18601).
- **AK(3), AC-triviality:** open. This is stated as open in 2501.18601 §1 and treated as open throughout 2408.15332 v2.
- **AK(3), stable AC-triviality.** 2408.15332 v1 (Aug 2024) announced it. The argument was:
  1. an AC path, found by search, from a length-25 presentation (1) to AK(3);
  2. the claim of Myasnikov–Myasnikov–Shpilrain 2002 that (1) is stably AC-trivial.
  
  Version 2 (11 Feb 2025, text opened) says that "a subtle misprint" in that paper, at p. 10, "undermines the claim that (1) is stably AC-trivial". It notes that the corrected presentations "are not necessarily stably AC-trivial". Lisitsa (2501.18601, Jan 2025) gives Prover9-found AC paths P → AK(3) and takes stable triviality of P from the same source [2] = MMS02. Its conclusion therefore rests on the same misprinted input. Lackenby (2606.06122, June 2026) lists AK(k), k ≥ 3, among potential counterexamples to the *stable* conjecture.

What remains proved: presentation (1) and AK(3) are AC-equivalent, by an explicit path in both papers, so they stand or fall together. The statement "AK(3) has been resolved as trivial" is false in both the unstable and the stable sense, on the sources opened.

Caveat: we did not re-derive the MMS02 step ourselves; the status is as the authors report it.

## Result 8 (Σ¹₁ encoding: barrier)

Let c be any computable map from presentations to instances of a Diophantine problem (over ℤ, over O(ℂ²) in the language {z₁, z₂, e^{2πiz₁}, e^{2πiz₂}}, or over W(ℤ) with a Frobenius) such that P ∈ AT ⇔ c(P) is solvable. Such maps exist: use MRDP over ℤ and compose with a Diophantine definition of ℤ in the bigger ring.

- Solvability restricted to the image of c is many-one equivalent to AT. So no invariant of compiled instances decides solvability on the image unless AT is decidable. If ACC holds, AT = BT and this is Magnus's problem.
- A proof that c(P) is unsolvable for some P ∈ BT is a proof that P ∉ AT, so it refutes ACC. By Result 5, the information that refutes it cannot be of homotopy type.
- ACC is Π⁰₂ and therefore lies far below the Σ¹₁ level these rings reach. Nothing in it uses an infinite witness.

So the encoding is correct but adds nothing to the original problem. ∎
