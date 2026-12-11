# Graph isomorphism into tensors and class-2 groups of linear dimension

Status: informal, not independently audited.

## The problem

Graph isomorphism (GI) reduces to 3-tensor isomorphism (3-TI) and to isomorphism of p-groups of class 2 and exponent p (Grochow–Qiao, arXiv:1907.00309, Corollary 3.7 and Proposition 7.1). The published reductions have quadratic dimension in the number n of vertices:
- the direct gadget of Grochow–Qiao Proposition 7.1 uses alternating matrices of size n + n²;
- the route through code equivalence (Petrank–Roth) has length O(n + m);
- the Lie-algebra route (Grochow 2012, as listed in arXiv:2306.16317, Theorem 3.2(12)) has size 3n × 9m × 9m;
- the Baer–Lovász–Tutte groups have order p^{n+|E|}.

The counting barrier of the companion package IsomorphismReflectingMapsToCayleyGroups says that any map that reflects isomorphism needs order 2^{Ω(n^{2/3})}. It left open whether order 2^{O(n^{2−ε})} is possible in polynomial time. The automorphism-faithful barrier of FaithfulGraphToGroupReductionsAreExponential gives order 2^{Ω(n)}, but only for maps that carry graph automorphisms into group automorphisms. It was "tight" only in the weak sense that S_n acts on F₂ⁿ, not through an actual GI reduction.

## Results

| # | Statement | Status |
|---|---|---|
| A1 | Fix any field F. For a graph X on [n] that is not a clique plus isolated vertices, let 𝒮_X = D + F·A_X ⊆ M_n(F) (D = diagonal matrices, A_X = adjacency matrix). Then X ≅ Y ⟺ 𝒮_X and 𝒮_Y are equivalent (P𝒮_XQ = 𝒮_Y). The same holds under congruence (P𝒮_XPᵀ) and under conjugacy (P𝒮_XP⁻¹). Equivalently, X ≅ Y ⟺ T_X ≅ T_Y as 3-tensors in Fⁿ ⊗ Fⁿ ⊗ F^{n+1}. | proved |
| A2 | For p an odd prime, there is a class-2, exponent-p group G_X of order p^{3n+1}, given by a polynomial-size presentation, with X ≅ Y ⟺ G_X ≅ G_Y. The construction is functorial and faithful on automorphisms. Applied to X ⊔ P₃ it covers all graphs, with order p^{3n+10}. | proved |
| A3 | **Optimal order of reflecting maps.** For isomorphism-reflecting maps from n-vertex graphs to groups (or to F_q-tensors of format a×b×c, measured by q^{a+b+c}), the least achievable log-order lies between Ω(n^{2/3}) and O(n). The upper end is achieved in polynomial time, by functorial maps. For automorphism-faithful maps the answer is Θ(n). | proved (lower bounds from the companion packages; the classification is used for the faithful Ω(n), as there) |
| A4 | **Kernel-tolerant faithful barrier.** On X ⊔ K_m, any map whose automorphism homomorphisms Aut(X ⊔ K_m) → Aut(G) do not contain A_m in the kernel has \|G\| ≥ 2^{⌊m/4⌋} (classification) and ≥ 2^{(1−o(1))√(m log m)} (unconditionally). This covers, for example, solvable kernels and kernels of order < m!/2. | proved (from the companion theorem) |
| A5 | **Conjunctive reductions.** A polynomial-time conjunctive kernel reduction GI → GpI-Table with groups of bounded order exists if and only if GI has a polynomial-time complete invariant. Modulo Qiao–Zhang Theorem 9.1, every polynomial-time truth-table or Turing reduction GI → GpI-Table puts GI in P. Counting gives no barrier here. | proved; the second sentence is modulo Qiao–Zhang (unrefereed) |

## What this does and does not say

- A1 and A2 give no new GI algorithm. Composed with the claimed q^{O(n)} tensor algorithm (Qiao–Zhang Theorem 1.2), they give GI in 2^{O(n)}.
- What they settle is representational. Graph isomorphism types embed polynomial-time and functorially into class-2 groups whose order is singly exponential in n, independently of the number of edges.
- The remaining window for kernel maps is n^{2/3} ≤ log|G| ≤ n. By A4 and the faithful barrier, any map below the linear end must be blind to the alternating automorphisms of X ⊔ K_m. In practice that means it must break symmetry, much as a canonical form does.

## Prior art

- GI ≤ 3-TI and GI ≤ class-2 exponent-p group isomorphism (succinct model): Grochow–Qiao, arXiv:1907.00309, Corollary 3.7 and Proposition 7.1 (opened; quadratic dimension).
- Linear-length gadgets for TI → alternating spaces and groups: Grochow–Qiao, arXiv:2306.16317. These would turn A1 into a group of order p^{O(n)} by a different route. A2 is a direct construction that avoids them.
- Baer–Lovász–Tutte groups: He–Qiao, arXiv:2003.07200.
- The rank-one rigidity argument in A1 is elementary. We did not find it in print with linear dimension, but it may well be folklore.

## Open questions

- Is there a polynomial-time isomorphism-reflecting map from graphs to groups of order 2^{o(n)}? It would have to be A_m-blind on X ⊔ K_m.
- Can the alternating construction be pushed to p = 2 (class-2 groups of exponent 4) with the same order?

## Credits

J. A. Grochow, Y. Qiao; X. He; L. Lovász, W. T. Tutte, R. Baer; E. Petrank, R. M. Roth; Y. Qiao, C. Zhang (claimed polynomial-time GpI-Table).

See [Proof.md](Proof.md).
