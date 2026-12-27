# Neighbour-EFX with n + α(G) goods, stable compression from intersection-closed hulls, and the simplex class

## Headline

The simplex class H_k has an unlabeled sample compression scheme of size exactly k for every k. The scheme is also stable, so the question in UniversalEngineOnFourProofAtlasProblems (Open question 1) is settled. The size-k scheme itself was already published, as an appendix proposition of arXiv 2612.23478; what we add is the stability, the extension to every affine class, and an exhaustive check at k = 4. Two other results are new: a stable compression bound for every class that sits inside an intersection-closed class of VC dimension D, and neighbour-EFX on every graph G whenever there are at most n + α(G) goods, which gives at most ⌊3n/2⌋ goods on the cycle C_n. The two EFX questions on the complete graph (Q6, Q7) remain open.

## Results

| # | What we got | Status |
|---|---|---|
| Q8 | H_k has an unlabeled scheme of size k (with improper reconstruction), and no unlabeled scheme of smaller size. The scheme is stable. The same holds for every affine class of VC dimension d. The size-k scheme is in arXiv 2612.23478 (appendix, class P_m); stability and the affine extension are ours. | PROVED (answer: yes, size exactly k) |
| Q9 | Two results. (a) If C is contained, after XOR with a fixed function, in a class closed under intersections with VC dimension D, then C has a stable unlabeled scheme of size D. This covers every class with an AND, OR, majority or minority polymorphism, with D = d. (b) Stable O(d²) for all classes is equivalent to stable O(d²) for classes with only essentially unary polymorphisms. It also follows from embedding every class into a maximum class of VC dimension O(d²). Consequence: the Ω(d²) classes of arXiv 2612.23478 have intersection-closed hulls, under every XOR shift, and maximum-class hulls of VC dimension Ω(d²). | PARTIAL / CONDITIONAL; the general question is OPEN |
| Q10 | For every graph G, every monotone valuation profile and every m ≤ n + α(G) goods, a complete G-EFX allocation exists. For C_n this means m ≤ ⌊3n/2⌋, which beats the complete-graph bound n + 4 once n ≥ 10. For all m on C_n with n ≥ 5 the question is still open. | PROVED (partial range); general case OPEN |
| Q6 | Settled for n ≤ 4 by published results, so the first open case is n = 5 with 10 goods. Random search over 20,000 additive instances with n = 5 and 10 goods found EFX every time. No proof for n ≥ 5. | OPEN |
| Q7 | Random search over 20,000 additive instances with 4 players and 11 goods found EFX every time. No proof. | OPEN |

Notation used throughout: X is a domain, a concept is a function X → {0,1}, and a sample is a set of labeled points (x, c(x)) for one concept c. In fair division we write *player* for a participant who receives a bundle.

---

## Q8. Unlabeled compression of the simplex class (PROVED)

**Definitions.**
- P_k = F_2^k ∖ {0}, and f_a(x) = ⟨a, x⟩ mod 2.
- H_k = {f_a : a ∈ F_2^k} is a class on P_k with VC dimension k.
- An *unlabeled scheme of size s* has a compressor κ, which sends each realizable sample on Y to a set κ(Y, s) ⊆ Y with |κ| ≤ s, and a reconstructor ρ, which sends each such set to an arbitrary function on the domain. The requirement is ρ(κ(Y, s))|_Y = s.
- The scheme is *stable* (Hanneke–Kontorovich, Definition 8, as used in arXiv 2612.23478, display (stability)) if κ(S) ⊆ S' ⊆ S implies ρ(κ(S')) = ρ(κ(S)). Here S' is a subsample of S with the same labels.
- For Z ⊆ F_2^k, aff(Z) is the set of sums of odd-size subsets of Z, and aff(∅) = ∅.

**Theorem A.** For every k ≥ 1, H_k has a stable unlabeled scheme of size k, and no unlabeled scheme of size less than k. The scheme is improper, and by the repository note's Theorem 2 it must be improper when k ≥ 4.

*Proof.*

1. **Compressor.** Fix the order 1 < 2 < … < 2^k − 1 on P_k, reading vectors as binary numbers. For a sample with positive set P, let T = κ(P) be the greedy basis of P: scan P in order and keep a point when it is not in the span of the points already kept. Then T is linearly independent, span T = span P, and |T| ≤ k.
2. **Reconstructor.** ρ(T) is the indicator function of aff(T).
3. **Consistency.**
   - If P = ∅, the output is the zero function, which is correct.
   - Otherwise let f_a realize the sample. Then a ≠ 0, and H = {x : ⟨a, x⟩ = 1} is an affine hyperplane containing P.
   - Every odd sum of points of T ⊆ H lies in H. So aff(T) ⊆ H, and no negative point of the sample is labeled 1.
   - Let y ∈ P. Then y lies in span T, so y = Σ_{t∈R} t for some R ⊆ T. Applying ⟨a, ·⟩ gives 1 = |R| mod 2. So |R| is odd and y ∈ aff(T).
4. **Stability.** Let T ⊆ S' ⊆ S, and let P' be the positive set of S', so T ⊆ P' ⊆ P. Run the greedy scan on P'. By induction along the order, it keeps exactly T:
   - A point of T was independent of the earlier points of T in the scan of P, so it is kept again.
   - A point of P' ∖ T was rejected in the scan of P because it lay in the span of the earlier points of T. Those points are the ones kept so far in the scan of P', so it is rejected again.

   So κ(S') = κ(S). This is the stronger stability of Bousquet–Hanneke–Moran–Zhivotovskiy, in which the compressed set itself does not change.
5. **Lower bound.** Let B be a basis. All 2^k labelings of B are realizable, and their compressed sets are subsets of B that must be pairwise distinct, since the reconstructions differ on B. So some labeling needs all of B, and the size is at least k. ∎

**Priority.** The scheme in steps 1–3 and the lower bound appear as the proposition on the class P_m in the appendix "proper pure unlabeled" of arXiv 2612.23478, "Refuting the RTD, NCTD, and Stable Sample Compression Conjectures". That proposition also reproves the repository note's Theorem 2. So the answer to Q8 is in the literature. What we add is stability (step 4) and Theorem A′ below.

**Theorem A′ (every affine class).** Let C = c0 ⊕ V be a class closed under x ⊕ y ⊕ z, with VC(C) = d. Then C has a stable unlabeled scheme of size d, and d is optimal.

*Proof.*

1. Take c0 ∈ C. As in the repository note (Corollary 4.1), V = C ⊕ c0 is an F_2-space of dimension d.
2. Fix a basis v_1, …, v_d of V and the type map τ(x) = (v_i(x))_i ∈ F_2^d. Then V = {x ↦ ⟨λ, τ(x)⟩}.
3. Compressor: let P be the set of sample points where the label differs from c0. Keep the greedy subset T of P whose types are linearly independent and span span τ(P), scanning a fixed well-order of X.
4. Reconstructor: ρ(T)(x) = c0(x) ⊕ [τ(x) ∈ aff(τ(T))].
5. Consistency and stability follow from the proof of Theorem A applied to the types. A point of type 0 is never in aff(τ(T)), and it is never in P, because ⟨λ, 0⟩ = 0.
6. Optimality is step 5 of Theorem A, applied to a shattered set of size d. ∎

**Check.** The program `simplex_scheme_check.cpp` (described under "Enumeration-only data" below) runs the whole scheme at k = 4. No sample is inconsistent, no compressed set exceeds 4 points, and κ never changes along a chain T ⊆ S' ⊆ S.

---

## Q9. Stable sample compression of size O(d²) (PARTIAL; general case OPEN)

**Statement (arXiv 2612.23478, Open Question 1).** Does every binary class of VC dimension d have a stable scheme of size O(d²), possibly improper? The same paper proves that Ω(d²) is necessary for some classes.

**Theorem B (intersection-closed hulls).** Let C be a class on X and let c0 be any function X → {0,1}. Suppose C ⊕ c0 is contained in a class C̄ that is closed under intersections of arbitrary nonempty subfamilies, and VC(C̄) = D. Then C has a stable unlabeled scheme of size D.

*Proof.* Write C̄-members as sets.

1. Shifting the labels by c0 maps the samples of C bijectively to samples of C ⊕ c0 on the same points, and it preserves stability. So assume c0 = 0 and C ⊆ C̄.
2. For A ⊆ X contained in some member of C̄, put cl(A) = ∩{c ∈ C̄ : A ⊆ c}. This is a member of C̄.
3. Let S be a sample realized by c* ∈ C, with positive set P. Then P ⊆ c*, so cl(B) is defined for every B ⊆ P, and cl(B) ⊆ c*.
4. Let κ(S) = T be an inclusion-minimal subset of P with cl(T) = cl(P). Put ρ(T) = cl(T), or ∅ when T = ∅ and no closure is defined.
5. **Size.** For t ∈ T, minimality gives t ∉ cl(T ∖ {t}). So for each T' ⊆ T, cl(T') ∩ T = T'. Thus C̄ shatters T and |T| ≤ D.
6. **Consistency.** P ⊆ cl(P) = cl(T) ⊆ c*, so the positives get 1 and the negatives, which lie outside c*, get 0.
7. **Stability.** Let T ⊆ S' ⊆ S with positive set P'. Then T ⊆ P' ⊆ P, so cl(T) ⊆ cl(P') ⊆ cl(P) = cl(T). Whatever T' = κ(S') is, cl(T') = cl(P') = cl(T). So ρ(κ(S')) = ρ(κ(S)). ∎

The same holds with union-closed hulls, by complementing labels.

**Corollary B1.** Every class C with an AND, OR or majority polymorphism has a stable unlabeled scheme of size VC(C). So does every class with a minority polymorphism (Theorem A′).

*Proof.* AND: C is itself intersection-closed. OR: complement the labels. Majority: C ⊕ c0 is AND-closed by the repository note, Theorem 1(b). Minority: Theorem A′. Its affine-hull reconstruction is the closure for the intersection-closed class of affine subspaces of types avoiding 0, whose VC dimension is d. ∎

**Corollary B2.** Let 𝓗_d be the classes of arXiv 2612.23478, Theorem 2(i), for which every stable scheme has size Ω(d²). Then:
- for every c0, every intersection-closed (or union-closed) class containing 𝓗_d ⊕ c0 has VC dimension Ω(d²);
- every maximum class containing 𝓗_d on the same finite domain has VC dimension Ω(d²).

*Proof.*

1. A stable scheme for a superclass, applied to samples of the subclass, is a stable scheme for the subclass. Every sample of the subclass is a sample of the superclass, and the stability condition only gets weaker.
2. Apply this to Theorem B, and to the stable schemes of size equal to the VC dimension for maximum classes (Bousquet–Hanneke–Moran–Zhivotovskiy 2020; Chalopin–Chepoi–Moran–Warmuth, arXiv 1812.02099, as cited in arXiv 2612.23478, §1). ∎

**Proposition B3 (reductions of the open question).**

(i) If every class of VC dimension d on a finite domain embeds in a maximum class of VC dimension O(d²) on the same domain, then Q9 has a positive answer for finite classes. This follows from the superclass principle in the proof of B2.

(ii) Let R = {100, 010, 001} on three new points. Then Q9 for all classes is equivalent to Q9 for classes whose polymorphisms are all essentially unary.

*Proof of (ii).* By the repository note, Theorem 1(e), C × R has only essentially unary polymorphisms and VC dimension d + 1. Samples of C are samples of C × R, so a stable scheme for C × R restricts to a stable scheme for C. ∎

**Where it stops.** Neither an O(d²) bound nor any bound depending only on d is proved for general classes. Theorem B fails in general: the class of complements of singletons has VC dimension 1, but its intersection closure is the full power set. Some shifts repair this example, but no shift-and-close argument is known to work for all classes.

---

## Q10. Neighbour-EFX on graphs and cycles (PROVED for m ≤ n + α(G); general case OPEN)

**Definitions.**
- There are n players on the vertices of a graph G and a set M of m goods. Valuations v_i : 2^M → ℝ_{≥0} are monotone.
- An allocation (X_1, …, X_n) is a partition of M, and bundles may be empty.
- It is *G-EFX* if for every edge ij and every g ∈ X_j we have v_i(X_i) ≥ v_i(X_j ∖ {g}), and the same in the direction ji. Goods of value zero are included, as in the EFX_0 convention of Cui–Wang–Wei (arXiv 2612.20620, eq. (1)).
- α(G) is the independence number of G.

**Theorem C.** For every graph G on n vertices, every monotone valuation profile and every m ≤ n + α(G), a complete G-EFX allocation exists.

*Proof.*

1. Let A be an independent set with |A| = α(G), and let B = V(G) ∖ A.
2. **Picking.** The players of B, in any order, each take a favorite remaining good. If goods run out, the later players of B get ∅.
3. **Filling.** At most m − |B| ≤ 2|A| goods remain. Distribute them among the players of A so that every bundle in A has at most 2 goods.
4. Check every edge. Because A is independent, each edge is BB or AB.
   - *Toward a bundle of at most one good.* Deleting any good leaves ∅, and v_i(X_i) ≥ v_i(∅) by monotonicity. This covers every comparison toward a B-player and toward an A-player holding at most one good.
   - *A B-player b toward an A-neighbor a with X_a = {x, y}.* The remainders are {x} and {y}. Both goods were still available when b picked, so v_b(X_b) ≥ v_b({x}), v_b({y}).

     This needs X_b ≠ ∅. If b received nothing, every good was already taken when b's turn came, so the filling had no goods and every A-bundle is empty. In that case there is nothing to check.
5. All goods are allocated, so the allocation is complete. ∎

**Corollary C1 (cycles).** α(C_n) = ⌊n/2⌋, so C_n-EFX exists for monotone valuations with m ≤ ⌊3n/2⌋.

Cui–Wang–Wei (arXiv 2612.20620, Theorem 1.1) give EFX on the complete graph, hence on C_n, for m ≤ n + 4. Together these give C_n-EFX for every m ≤ max(n + 4, ⌊3n/2⌋).

The monotone counterexamples at m ≥ n + 5 (arXiv 2604.18216) concern the complete graph, so they do not limit Corollary C1. On C_n, monotone C_n-EFX survives well past n + 5 goods for large n.

**Where it stops.** The method gives every player of B a single good, so it cannot reach m > n + α(G). For instance, once every bundle must hold two goods, one good valued above everything else together defeats any allocation into pairs. The holder of that good must be a singleton, and then the counting above runs out. Unrestricted C_n-EFX for additive valuations, n ≥ 5, remains open. The two tools of the complete-graph proofs, rotating envy cycles and the n + 4 priority argument, both move bundles to positions with different neighbors.

**Check.** `efx_search.cpp`, mode 1, builds the allocation of Theorem C on 20,000 random instances for each of (n, m) = (5, 7), (6, 9) and (7, 10). It confirms C_n-EFX every time. A heuristic search also found C_n-EFX on 5,000 random instances each for (5, 15) and (6, 16).

---

## Q6. Additive EFX with at most n + 5 goods (OPEN)

**Statement.** For every n and every additive profile with m ≤ n + 5 goods, does a complete EFX allocation exist?

**What is settled, from published results.**
- m ≤ n + 4: monotone EFX, Cui–Wang–Wei (arXiv 2612.20620, Theorem 1.1). The additive case is due to Bratby, as cited there.
- n ≤ 2: Plaut–Roughgarden.
- n = 3: additive EFX for any m, Chaudhury–Garg–Mehlhorn.
- n = 4: m ≤ 10 = n + 6, Li (arXiv 2612.36871, Theorem 1.2; partly computer-assisted, unrefereed).

So the first open case is **n = 5, m = 10**.

**Reduction (repository note UniversalEngineExistence/Progress.md).** That note runs the active-set method with outside singletons. At excess 5 it leaves exactly two configurations without a progress rule:
- three inside bundles of sizes 2, 2, 3 and one spare;
- four inside pairs and one spare.

Each can have arbitrarily many outside observers. We checked the arithmetic of that table (t + u + h = 5 with u ≥ 1, u < t, t ≥ 3, sizes ≥ 2) and found no error.

A progress lemma for either configuration would be an eight- or nine-good analogue of Cui–Wang–Wei's seven-good Lemma 2.1, which takes the whole of their Sections 3–6. We did not obtain one. The monotone counterexample shows that additivity must enter essentially.

**Status.** OPEN. Random search data is below.

---

## Q7. Four additive players, 11 goods (OPEN)

Li's proof for 10 goods (arXiv 2612.36871, §§7–9) depends on the count of goods in two ways:
- the favorite offer of each chooser has two or three goods;
- at least seven goods lie outside it.

The proof then closes 26 + 814 linear-arithmetic cases. With 11 goods, an offer of four goods becomes possible, and the case split must be redone. We did not attempt that finite verification, which would need an exact LP-feasibility checker over the new configurations. **Status: OPEN.**

---

## What is new relative to the sources

- Q8: stability of the affine-hull scheme for H_k, and the extension to every affine class. The size-k scheme itself is due to arXiv 2612.23478.
- Q9: Theorem B (stable scheme of size D from any intersection-closed hull after an XOR shift); Corollary B2 (the Ω(d²) classes have no intersection-closed or maximum hull of VC dimension o(d²)); the polymorphism reduction B3(ii).
- Q10: Theorem C (G-EFX on every graph for m ≤ n + α(G), monotone valuations), and C_n-EFX for m ≤ max(n + 4, ⌊3n/2⌋).
- Q6, Q7: no new theorem; the first open case is identified as n = 5, m = 10.

## Enumeration-only data

None of these runs is used in any proof.

- `simplex_scheme_check.cpp` (k = 4, exhaustive):
  - 524,288 (concept, subset) samples, with 0 inconsistent and largest compressed set 4;
  - 30,128,112 chain checks T ⊆ S' ⊆ S, with 0 changes of κ.

  For k = 3: 1,024 samples, 5,400 chain checks, 0 failures.
- `efx_search.cpp`, mode 0 (complete graph):
  - 20,000 random additive instances with n = 4, m = 11;
  - 20,000 random additive instances with n = 5, m = 10.

  The instances are drawn in four families: uniform, near-bivalued, near-identical ordinal and heavy-tailed. A local search found an EFX allocation for every instance, so the exhaustive fallback was never needed. The output is in `efx_search_output.txt`. This is weak evidence, since random instances are far from extremal.
- `efx_search.cpp`, mode 1 (cycles): see the check under Q10.

## Questions that remain open, stated precisely

1. (Q6) Does every additive instance with 5 players and 10 goods admit a complete EFX allocation? Is there a progress lemma for "3 pairs plus a triple plus one spare" and for "4 pairs plus one spare" with arbitrarily many outside observers holding singletons?
2. (Q7) Does every additive instance with 4 players and 11 goods admit a complete EFX allocation?
3. (Q9) Does every class of VC dimension d have a stable scheme, possibly improper, of size O(d²)? Does it have one of any size bounded by a function of d? Does every finite class of VC dimension d embed in a maximum class, or an intersection-closed class after an XOR shift, of VC dimension O(d²)?
4. (Q10) For n ≥ 5 and additive valuations, does C_n-EFX exist for every number of goods? A first step: does C_n-EFX exist for m = ⌊3n/2⌋ + 1 under monotone valuations?

Authored by AI; not verified by humans.
