# Isomorphism-reflecting maps from graphs to Cayley-table groups

Status: informal, not independently audited.

## The problem

Group isomorphism for groups given by Cayley tables (GpI-Table) reduces to graph isomorphism (GI) (Miller 1978). Whether GI reduces to GpI-Table has been open since then. The known maps from graphs to groups, such as the Baer–Lovász–Tutte construction X ↦ P_X, are *kernel* maps: each graph is sent to one group, and X ≅ Y ⟺ P_X ≅ P_Y (He–Qiao, arXiv:2003.07200, Theorem 1.1). They produce groups of order p^{n+|E|}, so they are exponential reductions to GpI-Table (and polynomial reductions to the succinct, TI-complete, class-2 model).

The companion package FaithfulGraphToGroupReductionsAreExponential shows that maps carrying graph automorphisms injectively into group automorphisms must be exponential. It leaves open maps that do not respect automorphisms, and it gives nothing for classes with small automorphism groups (bounded-degree graphs, tournaments). This package closes that gap by counting: **any** map that reflects isomorphism must be large, whatever it does to automorphisms, and whether or not it is computable.

## Results

t_𝒞(n) = number of isomorphism classes of n-vertex graphs in the class 𝒞; L = log₂ of the largest output group order.

| # | Statement | Status |
|---|---|---|
| 1.1 | There are at most 2^{L³/2 + L²} solvable groups of order N = 2^L (N ≥ 16), by counting polycyclic presentations. | proved (elementary) |
| 2.1 | For odd p and m ≥ 6 there are at least p^{(2/27)m³ − 2m²} groups of order p^m of class 2 and exponent p, by Baer's construction on quotients of Λ²V. | proved (elementary) |
| 3.1 | **Counting barrier.** Every isomorphism-reflecting map (or disjunctive "one of several candidates" map) from 𝒞_n to solvable groups has L ≥ (2 log₂ t_𝒞(n))^{1/3} − 1. To arbitrary groups: L ≥ ((27/2) log₂ t_𝒞(n))^{1/3}(1 − o(1)). | proved for solvable targets; for arbitrary targets proved modulo Pyber's enumeration theorem (1993) |
| 3.2 | Sharpness: if t_𝒞(n) ≤ p^{(2/27)m³ − 2m²}, an isomorphism-preserving and reflecting map into groups of order p^m exists (as a function). So the least size is 2^{Θ((log t_𝒞)^{1/3})}. | proved |
| 4.2a | Graphs and tournaments: every isomorphism-reflecting map to groups has size ≥ 2^{(1−o(1)) n^{2/3}} (solvable targets; ≈ 2^{1.89 n^{2/3}} for all groups modulo Pyber). | proved |
| 4.2b | Even for disjoint unions of cycles (isomorphism trivial), size ≥ 2^{Ω(n^{1/6})}. | proved |
| 4.2c | **No polynomial-time kernel reduction to GpI-Table exists from isomorphism on any class with log t_𝒞(n) = ω(log³ n)**: GI, tournament isomorphism, and even 2-regular graphs. Unconditional for solvable outputs; for arbitrary outputs modulo Pyber. | proved |
| 4.3 | Conjunctive (truth-table) maps escape counting (bits of a canonical form, coded as Z/2 or Z/3). | remark |
| 5.1 | Kernel routes through 3-tensors: any isomorphism-reflecting map from n-vertex graphs to a × b × c tensors over F_q has q^{a+b+c} ≥ 2^{Ω(n^{2/3})}. So composing a kernel reduction GI → 3-TI with a q^{O(a+b+c)} tensor algorithm (Qiao–Zhang, Thm 1.2, claimed) cannot beat 2^{Ω(n^{2/3})}. | proved |
| 6.1 | A polynomial-time reduction of any language to GpI-Table puts it in n^{O(log n)} (generator enumeration); under the claimed Qiao–Zhang Theorem 1.1, in P. So GI ≤_p GpI-Table ⟺ GI ∈ P modulo Qiao–Zhang. | folklore / modulo Qiao–Zhang (claimed, unrefereed) |

## What this does and does not say

- It does not rule out GI ≤_p GpI-Table. A correct reduction must look at both graphs together (or have a conjunctive shape), and under the claimed Qiao–Zhang theorem it would be a polynomial-time GI algorithm in disguise.
- The obstruction is about representation, not hardness: it applies equally to trivial classes such as 2-regular graphs, where isomorphism is easy but there are too many isomorphism types for small groups to encode.
- It complements the automorphism-faithful barrier: that one needs |Aut X| large; this one needs only many isomorphism types, and so covers tournaments and bounded-degree graphs, where the faithful barrier gives nothing.
- Every gadget in our earlier packages that sends a graph or a bilinear system to one group (Baer correspondence, Baer–Lovász–Tutte groups, height-bounded class-2 groups) is a kernel map, so none of them can give GI ≤_p GpI-Table.

## Prior art

- Pyber's bound (Ann. of Math. 1993), Higman–Sims (p-group counts p^{(2/27)m³ + O(m^{8/3})}): classical. The elementary bounds in Lemmas 1.1 and 2.1 are weaker forms of these, included so that the solvable case is self-contained.
- We did not find the counting barrier for kernel reductions from GI to GpI-Table stated in the literature. It is two lines once the counts are known, so it is probably folklore.
- Babai (STOC 2016) names GpI-Table as an obstacle for GI ∈ P; Qiao–Zhang (manuscript, November 2026) claim GpI-Table ∈ P.

## Open questions

- Is there a polynomial-time computable isomorphism-reflecting map from graphs to groups of order 2^{O(n^{2−ε})}, or even 2^{O(n^{2/3})}, the counting optimum? (Baer–Lovász–Tutte: 2^{Θ(|E|)}.) Equivalently, a polynomial-time injective encoding of graph isomorphism types into alternating bilinear maps of dimension n^{2/3}.
- Conjunctive kernel reductions: does GI reduce to GpI-Table by a polynomial-time conjunctive truth-table reduction of kernel shape? This is a question about polynomial-time complete invariants.

## Credits

G. L. Miller and R. Tarjan (generator enumeration); L. Pyber (enumeration of groups); G. Higman, C. C. Sims (p-group counts); R. Baer; L. Lovász, W. T. Tutte; X. He and Y. Qiao (isomorphism types of Baer–Lovász–Tutte groups); Y. Qiao and C. Zhang (claimed polynomial-time GpI-Table and q^{O(n)} tensor isomorphism); L. Babai.

See [Proof.md](Proof.md).
