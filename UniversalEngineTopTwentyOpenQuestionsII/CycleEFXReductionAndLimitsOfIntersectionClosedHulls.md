# Neighbour-EFX on cycles past ⌊3n/2⌋ goods, and a limit of the intersection-closed-hull method

## Headline

Q9: the method of Theorem B in the repository note UniversalEngineTopTwentyOpenQuestions/GraphEFXAndStableCompressionFromHulls.md cannot give any bound in terms of d alone. We give an explicit class of VC dimension 3 on n points: for every XOR shift, every intersection-closed superclass and every union-closed superclass has VC dimension at least ⌈n/2⌉. For VC dimension 1 the method always works, with D = 1.

Q10: C_n-EFX with ⌊3n/2⌋ + 1 goods, under monotone valuations, reduces to one lemma about three agents on a path who may throw goods away (Lemma P′). We prove Lemma P′ in its main case. Without the option of throwing goods away the lemma is false, by an explicit additive instance. Q6 and Q7 remain open.

## Results

| Question | What we got | Status |
| :--- | :--- | :--- |
| Q9 (a) | Proposition 9.1: the class C_n of singletons and co-singletons has VC dimension 3, and for every shift c0, every intersection-closed (or union-closed) class containing C_n ⊕ c0 has VC dimension ≥ ⌈n/2⌉. So Theorem B gives no bound depending only on d. | PROVED (a negative result about the method) |
| Q9 (b) | Proposition 9.2: if VC(C) = 1 and c0 ∈ C, the intersection closure of C ⊕ c0 has VC dimension ≤ 1. So every class of VC dimension 1 has a stable unlabeled scheme of size 1. | PROVED (probably folklore) |
| Q9 (main) | Stable compression of size O(d²) in general; embedding into a maximum class of VC dimension O(d²) | OPEN |
| Q10 (a) | Theorem 10.1: for n ≥ 6, C_n-EFX with m = ⌊3n/2⌋ + 1 goods (monotone) follows from Lemma P′ for pools of 2⌊n/2⌋ + 2 goods | PROVED (reduction) |
| Q10 (b) | Proposition 10.2: Lemma P′ holds whenever the middle agent has an EFX partition of some six pool goods into three pairs. Proposition 10.3: it also holds in two further cases, defined by picking orders. | PROVED in those cases |
| Q10 (c) | Proposition 10.4: the version of Lemma P′ without discarding (exactly six goods) is false: an explicit additive instance with no allocation | DISPROVED |
| Q10 (d) | Corollary 10.5: if Lemma P′ holds, C_{2k}-EFX holds for every m ≤ 3k + ⌊(k−1)/2⌋, about 7n/4 | CONDITIONAL on Lemma P′ |
| Q10 (first step) | C_n-EFX for m = ⌊3n/2⌋ + 1 | PARTIAL: missing exactly the residual case of Lemma P′ (stated in §10.6) |
| Q6 | Additive EFX, 5 agents and 10 goods; n + 5 goods | OPEN, no progress |
| Q7 | EFX, 4 additive agents, 11 goods | OPEN, no progress |

Conventions. A concept is a subset of the domain X (identified with its indicator function), and ⊕ is symmetric difference. For fair division: valuations v_i : 2^M → ℝ_{≥0} are monotone with v_i(∅) = 0. For a graph G on the agents, an allocation (X_i) is G-EFX if v_i(X_i) ≥ v_i(X_j ∖ {g}) for every edge ij (both directions) and every g ∈ X_j. This includes goods of value zero (the EFX_0 convention of the repository note).

---

## Q9. Stable compression and intersection-closed hulls

### Background (repository note, Theorem B)

If C ⊕ c0 ⊆ C̄, where C̄ is closed under intersections of nonempty subfamilies and VC(C̄) = D, then C has a stable unlabeled scheme of size D. The intersection closure ⟨F⟩_∩ of a family F is the set of all intersections of nonempty subfamilies of F. It is the smallest intersection-closed family containing F. VC dimension is monotone under inclusion. So the best size this method gives for C is

  D_∩(C) := min over c0 ⊆ X of VC(⟨C ⊕ c0⟩_∩).

The union version is analogous, giving D_∪(C).

### Proposition 9.1 (the method has no bound in d)

Let |X| = n ≥ 4 and C_n = {{x} : x ∈ X} ∪ {X ∖ {x} : x ∈ X}. Then:

(i) VC(C_n) = 3.

(ii) D_∩(C_n) ≥ ⌈n/2⌉ and D_∪(C_n) ≥ ⌈n/2⌉.

*Proof.*

(i) Take distinct a, b, c and a fourth point d.
- The empty pattern on {a, b, c} comes from {d}, and the full pattern from X ∖ {d}.
- The three patterns with exactly one point in come from the singletons, and the three with exactly two points in come from the co-singletons X ∖ {·}.

So {a, b, c} is shattered. On a 4-set, a singleton picks out at most one point and a co-singleton at least three. So no member picks out exactly two of the four points, and VC(C_n) = 3.

(ii) Fix a shift S = c0 ⊆ X and an intersection-closed family D ⊇ C_n ⊕ S. Two identities are used:
- {x} ⊕ S = S ∖ {x} if x ∈ S, and S ∪ {x} if x ∉ S;
- (X ∖ {x}) ⊕ S = X ∖ ({x} ⊕ S), which is (X∖S) ∖ {x} if x ∉ S, and (X∖S) ∪ {x} if x ∈ S.

*Case ∅ ≠ S ≠ X.*
- For nonempty T ⊆ S, the set ∩_{x∈T} (S ∖ {x}) = S ∖ T lies in D. Pick z ∉ S. Then S ∪ {z} ∈ D, and its trace on S is S. So D cuts out every subset of S, which means D shatters S.
- In the same way, the sets (X∖S) ∖ {x} with x ∉ S and their intersections give every proper subset of X∖S. A set (X∖S) ∪ {y} with y ∈ S gives X∖S itself. So D shatters X∖S.
- Hence VC(D) ≥ max(|S|, n − |S|) ≥ ⌈n/2⌉.

*Case S = ∅.* The co-singletons and their intersections give X ∖ T for every nonempty T. Fix z. On Y = X ∖ {z} these traces give every subset of Y, using T ∋ z for Y itself. So VC(D) ≥ n − 1.

*Case S = X.* Here C_n ⊕ X is the family of complements of C_n, which is C_n again, so this is the case S = ∅.

*Union-closed hulls.* Complementation maps union-closed families to intersection-closed ones and preserves VC dimension. It sends C_n ⊕ S to C_n ⊕ (X ∖ S), so the bound transfers. ∎

**Remarks.**
1. C_n is a union of two classes that are each fine for the method. With shift ∅, the singletons together with ∅ form an intersection-closed class of VC dimension 1. With shift X, the co-singletons become the singletons. So any extension of Theorem B to all classes must handle unions of classes whose good shifts differ. A single global shift cannot work.
2. Over an infinite domain the same class gives D_∩ = D_∪ = ∞ at VC dimension 3.
3. The proposition shows that Theorem B is weak on C_n. It says nothing about whether C_n itself has a small stable scheme.

### Proposition 9.2 (VC dimension 1)

Let VC(C) ≤ 1 and c0 ∈ C. Then VC(⟨C ⊕ c0⟩_∩) ≤ 1. So C has a stable unlabeled scheme of size 1, by Theorem B of the repository note.

*Proof.*
1. Put F = C ⊕ c0. Then ∅ ∈ F and VC(F) = VC(C) ≤ 1.
2. Take x ≠ y. Since ∅ ∈ F gives the empty pattern on {x, y}, one of the other three patterns is missing in F:
   - (11) no member contains both x and y;
   - (10) every member containing x contains y;
   - (01) the same with x and y exchanged.
3. Each of these properties survives intersections of nonempty subfamilies:
   - an intersection is contained in each member, so it cannot contain both x and y if no member does;
   - if x lies in an intersection, x lies in every member intersected, so y does too.
4. So the closure misses the same pattern on {x, y}, and it shatters no 2-set. ∎

The argument fails from dimension 2 on, because a missing pattern on three points need not be of this "Horn" type. Proposition 9.1 shows that it fails badly at dimension 3. We do not know whether D_∩ is bounded for VC dimension 2.

### Where Q9 stands

Nothing above gives a stable scheme for a new class. The O(d²) question and the maximum-class embedding question are unchanged. Proposition 9.1 rules out one route, a single shift followed by intersection closure, as a general proof method.

---

## Q10. Neighbour-EFX on cycles beyond ⌊3n/2⌋ goods

### 10.1 The local lemma

**Lemma P′ (pool size N).** Three agents r1 – m – r2 form a path, where m is adjacent to r1 and r2 and r1, r2 are not adjacent. Their valuations are monotone. P is a pool of N goods. Then there are pairwise disjoint X_{r1}, X_m, X_{r2} ⊆ P such that:
- |X_{r1}| ≤ 2, |X_{r2}| ≤ 2, and |X_{r1}| + |X_m| + |X_{r2}| = 6;
- the allocation is P_3-EFX among the three: v_{ri}(X_{ri}) ≥ v_{ri}(X_m ∖ {g}) for g ∈ X_m, and v_m(X_m) ≥ v_m(X_{ri} ∖ {g}) for g ∈ X_{ri}.

The other N − 6 goods are discarded (in the application they go to agents who impose no constraint on them).

### 10.2 Theorem 10.1 (reduction)

Let n ≥ 6, k = ⌊n/2⌋ and m = ⌊3n/2⌋ + 1. If Lemma P′ holds for pools of size N = 2k + 2, then every monotone profile on C_n with at most m goods has a complete C_n-EFX allocation.

*Proof.* For fewer goods, use Theorem C of the repository note (m ≤ n + α(C_n) = ⌊3n/2⌋). So let there be exactly m goods.

**Even n = 2k.** Label the vertices 0, …, 2k − 1 cyclically.
1. The middle agent is 0, the endpoints are 1 and 2k − 1, the pickers are the even vertices 2, 4, …, 2k − 2 (there are k − 1), and the sinks are the odd vertices 3, 5, …, 2k − 3 (there are k − 2).
2. The pickers, in any order, each take a favorite remaining good (a single good of largest value). This leaves a pool P of 3k + 1 − (k − 1) = 2k + 2 goods.
3. Apply Lemma P′ to (1, 0, 2k − 1) and P. The N − 6 = 2(k − 2) discarded goods are split into pairs, one pair per sink.
4. Check every edge.
   - *Picker b with an endpoint or sink neighbor a.* |X_a| ≤ 2, and every good of X_a was in P, so it was available when b picked. Hence v_b(X_b) ≥ v_b(h) for each h ∈ X_a, and X_a ∖ {g} is empty or a single good h. In the other direction X_b ∖ {g} = ∅.
   - *Edges 0–1 and 0–(2k − 1).* Lemma P′.
   - *Other edges.* There are none. The odd vertices are pairwise non-adjacent. A sink's neighbors are pickers. Each endpoint's other neighbor, 2 or 2k − 2, is a picker. The middle's neighbors are exactly the two endpoints.

**Odd n = 2k + 1.** Label the vertices 0, …, 2k.
1. The middle is 0, the endpoints are 1 and 2k, the pickers are 2, 4, …, 2k − 2 and also 2k − 1 (k pickers in all), and the sinks are 3, 5, …, 2k − 3 (k − 2 sinks).
2. The pool has 3k + 2 − k = 2k + 2 goods. The same steps apply.
3. The only new kind of edge is (2k − 2, 2k − 1), between two pickers holding single goods. There X ∖ {g} = ∅ in both directions. ∎

For n ≤ 7 we have ⌊3n/2⌋ + 1 ≤ n + 4, so Theorem 10.1 is new only from n = 8 on. There the pool has N ≥ 10 goods, so at least four may be discarded.

### 10.3 Proposition 10.2 (Lemma P′ when m can split six goods into three fair pairs)

Suppose some six goods of P split into three pairs B1, B2, B3 that form an EFX partition for m. That is, v_m(B_j) ≥ v_m(g) for all j ≠ l and g ∈ B_l. Then Lemma P′ holds. This needs only N ≥ 6.

*Proof.* Cut and choose.
1. r1 takes its favorite of B1, B2, B3. Then r2 takes its favorite of the two that remain, and m gets the last one. Discard the rest of P.
2. All three bundles have size 2.
3. *r1 toward m.* r1 could have taken X_m, so v_{r1}(X_{r1}) ≥ v_{r1}(X_m) ≥ v_{r1}(X_m ∖ {g}) by monotonicity.
4. *r2 toward m.* X_m was still available when r2 chose, so the same argument applies.
5. *m toward r_i.* X_m is one of the B_j, so this is the EFX property of the partition. ∎

For example, an additive m satisfies the hypothesis whenever six pool goods have values within a factor 2 of one another. Then each pair is worth at least twice the minimum, which is at least the maximum.

### 10.4 Proposition 10.3 (two picking orders)

Let N ≥ 7, and let β_i(S) be the largest value v_i(T) over pairs T ⊆ S.

(a) Let y1 be a favorite good of r1 in P, and let y2 be a favorite good of r2 in P ∖ {y1}. Put R = P ∖ {y1, y2}. If v_m(y1) ≤ β_m(R) and v_m(y2) ≤ β_m(R), Lemma P′ holds. The same holds with r1 and r2 exchanged.

(b) Let x be a favorite good of m in P. Then r1 takes a favorite y1 in P ∖ {x}, r2 a favorite y2 in what remains, m a favorite x′ in what remains, and then r1 and r2 each take one more good, z1 and z2. If v_{ri}({y_i, z_i}) ≥ v_{ri}(x) for i = 1, 2, Lemma P′ holds. The same holds with r1 and r2 exchanged.

*Proof.*

(a)
1. Let X_m be a pair in R of value β_m(R). Then r1 and r2 each take one more good, z1 and z2, from R ∖ X_m. This needs |R| ≥ 4, which holds since N ≥ 6. Put X_{ri} = {y_i, z_i}.
2. *r1 toward m.* y1 is a favorite of r1 in all of P, so v_{r1}(X_{r1}) ≥ v_{r1}(y1) ≥ v_{r1}(g) for g ∈ X_m.
3. *r2 toward m.* y2 is a favorite of r2 in P ∖ {y1}, which contains X_m, so the same argument applies.
4. *m toward r_i.* v_m(X_m) = β_m(R) ≥ v_m(y_i) by hypothesis. Also z_i lies in R, and X_m is a best pair in R, so v_m(X_m) ≥ v_m({z_i, h}) ≥ v_m(z_i) for any other h ∈ R.

(b)
1. Put X_m = {x, x′}. Since x is m's favorite in P, v_m(X_m) ≥ v_m(x) ≥ every single good, so m is satisfied.
2. Each y_i was chosen while x′ was available, so v_{ri}(X_{ri}) ≥ v_{ri}(y_i) ≥ v_{ri}(x′).
3. The remaining condition is the hypothesis v_{ri}(X_{ri}) ≥ v_{ri}(x). Six goods are used; discard the rest. ∎

### 10.5 Proposition 10.4 (discarding is necessary)

With N = 6 and no discarding, Lemma P′ is false, even for additive valuations.

*Instance.* The goods are t, g1, …, g5, with additive values:

| | t | g1 | g2 | g3 | g4 | g5 |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: |
| r1 | 100 | 1 | 1 | 10 | 1 | 1 |
| m | 100 | 1 | 1 | 10 | 1 | 1 |
| r2 | 1 | 1 | 1 | 2 | 1 | 1 |

*Proof that no allocation exists.* Consider who holds t.

1. *m holds t.*
   - If |X_m| ≥ 2, then X_m ∖ {g} still contains t for some g, and r1 needs v_{r1}(X_{r1}) ≥ 100. But all of r1's other goods together are worth 14.
   - If X_m = {t}, then r1 and r2 must hold five goods with at most two each, which is impossible.
2. *r2 holds t.*
   - If X_{r2} = {t, s}, then m needs v_m(X_m) ≥ v_m(t) = 100, but m's other goods total 14.
   - So X_{r2} = {t}, and g1, …, g5 are split between r1 (at most two goods) and m.
   - If g3 ∈ X_{r1}, then m needs v_m(X_m) ≥ 10 from {g1, g2, g4, g5}, which is worth 4 to m. So g3 ∈ X_m.
   - Then X_m has at least three goods, and X_m ∖ {g} contains a pair {g3, h} for some g. Its value to r1 is 11, but r1 holds at most two goods of value 1.
3. *r1 holds t.*
   - If X_{r1} = {t, s}, then m needs v_m(X_m) ≥ 100, which is impossible. So X_{r1} = {t}.
   - m and r2 split g1, …, g5, with |X_{r2}| ≤ 2 and so |X_m| ≥ 3.
   - If |X_{r2}| = 1, then r2 holds a good of value at most 2, while X_m ∖ {g} has at least three goods, worth at least 3 to r2.
   - So |X_{r2}| = 2 and |X_m| = 3.
     - If g3 ∈ X_m, then X_m ∖ {g} = {g3, h} for some g, worth 3 to r2, more than X_{r2}, which is worth 2.
     - If g3 ∈ X_{r2}, then m needs v_m(X_m) ≥ 10 from three goods of value 1.

Every case fails. ∎

If one more good of value 1 to everyone is added (N = 7), discarding t gives an allocation; see the sanity checks. So the counterexample is to the rigid six-good version only. In the cycle construction of Theorem 10.1 the disposal is free, and that is what the construction relies on.

### 10.6 What is missing for the first step of Q10

Theorem 10.1 and Propositions 10.2–10.3 leave exactly the following case of Lemma P′ (N ≥ 10) unproved:

- m has no three-pair EFX partition on any six pool goods ("m is top-heavy on every six-set": for every six goods with m-top t, no two disjoint pairs among the other five are each worth at least v_m(t) to m);
- both orders in 10.4(a) fail, so m values r1's or r2's favorite good above every pair of the rest;
- both orders in 10.4(b) fail, so some endpoint values m's favorite good above the pair it collects.

A random search found no counterexample to Lemma P′ for N = 7 and N = 8 (see the sanity checks). We expect the lemma to be true, but have no proof of this residual case.

### 10.7 Corollary 10.5 (conditional: up to about 7n/4 goods)

Let n = 2k. Assume Lemma P′ for all pool sizes N ≥ 7. Then C_{2k}-EFX holds for monotone valuations with every m ≤ 3k + s, where s = ⌊(k−1)/2⌋.

*Proof.*
1. Choose s middles among the even vertices, with any two at cyclic distance at least 4. This is possible since s ≤ k/2.
2. Their 2s odd neighbors are the endpoints. The other k − s even vertices are pickers, and the remaining k − 2s odd vertices are sinks.
3. After the pickers take one good each, the pool has 3k + s − (k − s) = 2k + 2s goods.
4. Apply Lemma P′ to the segments one at a time, removing the six goods each one uses. Segment j sees a pool of 2k + 2s − 6(j − 1) ≥ 2k − 4s + 6 ≥ 7 goods.
5. The 2(k − 2s) goods left at the end go to the sinks in pairs.
6. The edge checks are those of Theorem 10.1. Endpoints are odd vertices and pairwise non-adjacent. Each endpoint's other neighbor is a picker, because middles are at distance at least 4. ∎

---

## Q6 and Q7

No new result. The first open case of Q6 (5 additive agents, 10 goods) and Q7 (4 additive agents, 11 goods) stand as in the repository note. One remark: G-EFX on a graph G is implied by K_n-EFX. So any counterexample to C_n-EFX would also be a counterexample to complete-graph EFX with the same valuations, and Q10 cannot be settled negatively by additive instances without settling the additive EFX problem for n agents.

---

## What is new relative to the sources

- Proposition 9.1: an explicit VC-3 class for which every shifted intersection-closed or union-closed hull has VC dimension ≥ ⌈n/2⌉. This shows that Theorem B of the repository note gives no bound depending only on d.
- Proposition 9.2: for VC dimension 1, shifting by a member and closing under intersection keeps VC dimension 1 (stable scheme of size 1). This is probably folklore, and the proof is three lines.
- Theorem 10.1: C_n-EFX at ⌊3n/2⌋ + 1 goods reduced to the three-agent Lemma P′ with free disposal.
- Propositions 10.2 and 10.3: Lemma P′ in the cut-and-choose case and in two picking-order cases.
- Proposition 10.4: the six-good rigid version of the lemma is false (explicit additive instance).
- Corollary 10.5: conditional C_{2k}-EFX up to 3k + ⌊(k−1)/2⌋ goods.

## Sanity checks

None of these runs is used in any proof. Programs compile with `g++ -O2 -std=c++17`.

- `p3check.cpp` (Lemma P′ without discarding, exactly six goods): 200,000 additive instances gave 192 with no allocation. 200,000 random monotone instances gave 1 with no allocation. This is consistent with Proposition 10.4.
- `p3instance.cpp`:
  - on the instance of Proposition 10.4 it finds 0 feasible allocations;
  - with a seventh good of value 1 added it finds 30, for example r1 = {g5, extra}, m = {g1, g2, g4}, r2 = {g3}, with t discarded.
- `p3pool.cpp` (Lemma P′ with discarding):
  - 100,000 additive instances with N = 7 and 50,000 with N = 8: no failure;
  - 20,000 random monotone instances with N = 7 and 3,000 with N = 8: no failure.

  The additive families are uniform, two-valued, heavy-tailed, near-identical and powers of two.

## Questions that remain open, stated precisely

1. (Lemma P′, residual case) Let r1 – m – r2 be a path of three agents with monotone valuations and a pool of N ≥ 7 goods. Suppose m has no three-pair EFX partition on any six of them. Is there always a P_3-EFX allocation of exactly six of the goods with |X_{r1}|, |X_{r2}| ≤ 2? A yes answer gives C_n-EFX for ⌊3n/2⌋ + 1 goods (Theorem 10.1), and up to 3k + ⌊(k−1)/2⌋ goods on C_{2k} (Corollary 10.5).
2. (Q10) For additive valuations and n ≥ 5, does C_n-EFX exist for every number of goods? This is at least as hard as G-EFX on paths, which is also open (Payan–Sengupta–Viswanathan, arXiv 2202.10946, report only experiments for paths). EFX for four agents along a cycle is claimed by Li, arXiv 2612.36871.
3. (Q9) Is D_∩(C), the best shifted intersection-closed hull dimension, bounded for classes of VC dimension 2? Does every class of VC dimension d have a stable scheme of size O(d²)? Does every finite class of VC dimension d embed in a maximum class of VC dimension O(d²)?
4. (Q6, Q7) Additive EFX for 5 agents with 10 goods, and for 4 agents with 11 goods.

Authored by AI; not verified by humans.
