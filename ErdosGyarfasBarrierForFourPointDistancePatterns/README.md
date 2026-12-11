# The Erdős–Gyárfás barrier for four-point distance patterns

Status: informal, not independently audited.

## Question

Erdős Problem #135 asks about a planar set A of n points in which every 4 points determine at least 5 distinct distances (a **(4,5)-set**). Must A determine ≫ n² distances? Tao (arXiv 2409.01343) answered no: there are (4,5)-sets with O(n²/√log n) distances. The lower-bound side is open. Dumitrescu's Problem 3, recalled in Tao's Remark 1.9, asks whether h(n,4,5), the least number of distances of an n-point (4,5)-set, grows faster than linearly. Tao's remark records two lower bounds: the bound (n−1)/2, which holds because the 3-star pattern is forbidden, and Guth–Katz's n/log n.

This package does three things. It pins down what the purely combinatorial part of the hypothesis gives, and shows that this part can give nothing more. It lists the extra geometric axioms. It shows that over finite fields those axioms allow a power saving that is easy to construct.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Every (4,5)-set of n ≥ 4 points determines at least **5(n−1)/6** distances. This holds in ℝ², and in every plane over a field whose distance form is anisotropic. It improves the (n−1)/2 recorded by Tao. | proved. It follows at once from the Erdős–Gyárfás lower bound for #136, whose proof is reproduced. We found no place where the link is written down. |
| Thm 2 | **Colouring barrier.** An argument that uses only the fact that every K₄ of the distance colouring of K_n sees at least 5 colours cannot prove more than (5/6 + o(1))n. | proved modulo Bennett–Cushman–Dudek–Prałat, f(n) ~ 5n/6 (as recorded at erdosproblems.com/136) |
| Prop 3 | **Geometric axioms.** A (4,5)-set is weak Sidon: no four distinct points satisfy a + d = b + c. Distinct pairs have distinct perpendicular bisectors. Each bisector contains at most one point of the set. Every distance graph is a disjoint union of single edges and 2-edge paths ("cherries"), and the base of a cherry is an isolated edge of its own distance graph. | proved, over every field of characteristic ≠ 2 with anisotropic distance form |
| Thm 4 | **Finite fields.** Let q ≡ 3 (mod 4) and let F(q) be the largest (4,5)-set in F_q² with the distance Q(x − y) = (x₁−y₁)² + (x₂−y₂)². Then **0.15·q^{2/3} ≤ F(q) ≤ 6(q−1)/5 + 1**. In particular F_q² contains (4,5)-sets with D ≤ q − 1 ≤ 18·n^{3/2}. | proved |
| Cor 5 | **Transfer barrier.** A lower bound D ≥ g(n) whose proof uses only axioms that also hold in anisotropic planes over F_q (Thm 1, Prop 3, two circles meet in ≤ 2 points, and so on) must have g(n) ≤ 35·n^{3/2} for large n. If F(q) ≥ cq for infinitely many q, such a proof cannot even give a superlinear bound. | proved, as stated |
| Rem 6 | Over ℝ it is open, as far as we found, whether some (4,5)-sets have only n^{2−δ} distances. Counting the distances of an ambient grid cannot show it, because weak Sidon subsets of [N]² have O(N) points, so that count is always ≥ c·n²/√log n. Over F_q the power saving δ = 1/2 is elementary (Thm 4). | observation |

## What the theorems mean

- The bound 5(n−1)/6 is the best that colouring axioms can give. Superlinear growth (Dumitrescu's Problem 3) needs geometry.
- The natural geometric axioms (Prop 3) do not need the real numbers. In anisotropic planes over F_q they all hold, and there (4,5)-sets with D = O(n^{3/2}) exist. So any proof of D ≥ n^{3/2+ε} over ℝ has to use order or topology, as polynomial partitioning does. Szemerédi–Trotter-type bounds fail over F_q for the same reason.
- The finite-field shadow of Problem 3 is the gap q^{2/3} ≲ F(q) ≲ q. Is F(q) = o(q)? Is F(q) ≫ q^{2/3+δ}?

## Relation to the Δ = 3 theorem and projective duality

None. None of the eight forbidden patterns of Dumitrescu (equilateral triangle plus a point, parallelogram, isosceles trapezoid, 3-star, 3-path, kite, two isosceles-plus-base-edge patterns) is invariant under projective maps. The companion package ProjectiveInvarianceAndTheDualityTable shows that the only projectively invariant 4-point conditions are Boolean combinations of collinearity and cross-ratio data. So projective duality has nothing to transport, and neither does the Δ = 3 realisability theorem (DesarguesForcingAndTheConcurrenceWallAtThree, faithful realisability of 3-point-line schemes ≡ Th_∃⁰(K)). One natural complexity question remains open. Is it ∃ℝ-hard to recognise which Erdős–Gyárfás (4,5)-colourings of K_n are distance colourings of planar sets? Encoding incidences by perpendicular bisectors fails, because Prop 3 allows at most one point on each bisector (the kite pattern).

## Routes tried that failed (recorded)

- **Guth–Katz energy.** D ≤ Kn forces distance energy Q ≳ n³/K, close to the Guth–Katz maximum. The (4,5) condition caps rich translations at 2 pairs. It puts the source points of a rich rotation on distinct circles about its centre. It keeps them off the lines through the centre and the other source points. It does not bound the 2-rich rotations, which carry the energy. An inverse Guth–Katz theorem would be needed.
- **Improving 5/6 by geometry.** Every cherry (b; a, c) makes b an isolated vertex of the class of |ac|. That would add to the count, but one apex can serve many cherries with equal base lengths, and we found no geometric bound on the multiplicity.

## Prior art

- P. Erdős; Erdős–Gyárfás for #136: 5(n−1)/6 < f(n) < n. Bennett, Cushman, Dudek, Prałat: f(n) ~ 5n/6. Joos and Mubayi gave a shorter proof. All of these as recorded at erdosproblems.com/136.
- A. Dumitrescu (Discrete Math. 343 (2020) 111967): the eight patterns and Problems 1–3, as recalled in Tao, arXiv 2409.01343.
- T. Tao, arXiv 2409.01343, Theorem 1.2 and Remark 1.9.
- Pohoata–Sheffer, arXiv 1709.06696: higher distance energies for φ(n,k,l) at larger k. They do not treat (4,5).
- The finite-field statement Thm 4 is ours. We found no earlier version.

## Open

1. Dumitrescu's Problem 3: is h(n,4,5)/n → ∞? Even h(n,4,5) ≥ (5/6 + c)n is open.
2. Over ℝ, is h(n,4,5) ≤ n^{2−δ} for some δ > 0?
3. Over F_q: what is the order of F(q)?
4. Is recognising distance colourings among Erdős–Gyárfás (4,5)-colourings ∃ℝ-hard?

## Credits

P. Erdős, A. Gyárfás, P. Bennett, R. Cushman, A. Dudek, P. Prałat, F. Joos, D. Mubayi, A. Dumitrescu, T. Tao, L. Guth, N. Katz, C. Pohoata, A. Sheffer, T. Bloom (erdosproblems.com).
