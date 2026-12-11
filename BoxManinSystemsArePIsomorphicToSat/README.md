# Box Manin systems are polynomially isomorphic to SAT

For a fixed nonzero integral bilinear map B, the Manin box problem BOX_N(B) asks whether a finite system Σ a_ij B(u_i, v_j) = c has a solution with all coordinates in [−N, N]. It is NP-complete for N ≥ N_B (FeasibleManinBilinearSystems, 0eaa0f3). We show that BOX_N(B) is paddable in the sense of Berman and Hartmanis, so **all these problems, for every nonzero B of every format and every N ≥ N_B, are polynomial-time isomorphic to SAT and to each other**. This holds in both the world where the Berman–Hartmanis conjecture is true and the world where it is false. The unbounded problems are the computable shadow: by Manin 7.2 (D. Ganz, Hexagon 2612.00484) and Myhill's theorem they are all computably isomorphic to the halting set. Two more case-free statements are added. On the compiled family the box height is constant, while on all systems it exceeds every computable function infinitely often. Using the proved deterministic #k-SAT algorithm that refutes ETH, box counting runs in time 2^{O(s log log s/√log s)} in the bit size s.

A *hypoworld* below means a hypothesis world: an open hypothesis H together with everything already proved.

## Worlds used
- H_BH: the Berman–Hartmanis conjecture (all NP-complete sets are p-isomorphic), and ¬H_BH.
- H = (P = NP) and ¬H, for the height and core statements.
- The world of proved inputs: ETH false (deterministic #k-SAT in 2^{O_k(n log log n/√log n)}), Manin 7.2.
- Disagreement target: "Manin-ETH in unknowns" (below).

## Results

| # | Statement | Type | Status | Score |
|---|---|---|---|---|
| 1 | BOX_N(B) is paddable (polynomial-time, injective, polynomial-time invertible padding with decidable range) for every nonzero B and every N | A | PROVED | 3 |
| 2 | **For all nonzero B, B′ (any dimensions) and N ≥ N_B, N′ ≥ N_{B′}: BOX_N(B) ≅_p BOX_{N′}(B′) ≅_p SAT.** True in the H_BH-world and in the ¬H_BH-world | A | PROVED (Berman–Hartmanis + 0eaa0f3) | 3.5 |
| 3 | For all nonzero B, B′: B-SYS over ℤ ≅_comp B′-SYS over ℤ ≅_comp K ≅_comp H10(ℤ) (computable bijections) | A | PROVED (Manin 7.2 + Myhill) | 3 |
| 4 | Box height: h(S) = least N with a box-N solution. On the compiled family S_φ of 0eaa0f3, h ≤ N_B. On all B-systems, H_B(n) = max{h(S) : |S| ≤ n, h(S) < ∞} exceeds every computable function infinitely often | A | PROVED | 2.5 |
| 5 | **ETH-false fallout.** Deciding and counting box-N solutions of B-systems runs in deterministic time poly(s)·2^{O(s log log s/√log s)}, s = bit size, via a parsimonious linear-size reduction to 3-SAT | A (from a proved input) | PROVED given the #k-SAT algorithm | 3 |
| 6 | "Manin-ETH in unknowns": BOX_N(B) needs time 2^{Ω(k)} on systems with k unknowns. Consistent with every proved input; not implied by any. A disagreement target for the hypothesis "Circuit-SAT in 2^{o(n)}" (which would refute it if Circuit-SAT reduced to BOX_N(B) with O(n) unknowns) | – | OPEN | – |
| 7 | "BOX_N(B) ≅_p a sparse set" or "BOX_N(B) ≤_m a sparse set" | B with P ≠ NP | KILLED as Mahaney 1982 applied verbatim | – |

Status of the package: **written proof, not independently audited.**

## Open questions
1. Are the isomorphisms of Result 2 computable in AC⁰ and invertible in AC⁰ (the Agrawal–Allender–Impagliazzo–Pitassi–Rudich line)? The reductions of 0eaa0f3 are AC⁰. AC⁰-padding of BOX_N(B) is easy, but the one-way-function obstacles of Kurtz–Mahaney–Royer then apply.
2. For the one-sided box [0, 1] and rank-one B the reduction is parsimonious (0eaa0f3, 3.3). Is the p-isomorphism to SAT parsimonious?
3. Result 6: find a reduction from Circuit-SAT on n inputs to BOX_N(B) with O(n) unknowns, or show none exists relative to an oracle.

## Credits
L. Berman and J. Hartmanis (paddability and p-isomorphism, SIAM J. Comput. 6 (1977)); J. Myhill (creative sets, 1955); S. Mahaney (sparse complete sets, 1982); F. Manin (Conjecture 7.2); D. Ganz, Hexagon 2612.00484 (Manin 7.2); the proved deterministic #k-SAT algorithm refuting ETH (announced 2026-10-25, used as in arXiv 2611.02650); G. S. Tseitin (CNF encoding).
