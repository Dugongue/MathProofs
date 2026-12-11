# Bondy's longest-cycle conjecture for all orders: audit, reconstruction, exact sharpness

**Status: written proof, not independently audited.** The main theorem is a Lean-checked result of @zaileron, accepted on Left to Solve ("Proof accepted · statement being verified"). This package audits that statement, reconstructs the proof in ordinary mathematics, and adds two small new results.

## Summary

Bondy's conjecture (1980), in the minimum-degree form that is Conjecture 1 of Ma–Ning–Zhao (arXiv 2606.03696):

> If G is k-connected on n vertices and (k+1)δ(G) ≥ n + k(k−1), then for every longest cycle C, every path in G − V(C) has at most k − 1 vertices.

Ma, Ning and Zhao proved this for n ≥ 5k² + 7k. The Lean proof in Left to Solve PR #197934 covers every n.

## Main results

1. **Statement audit.** The Lean statement matches MNZ Conjecture 1 exactly: `IsKConnected`, `circumference = sSup cycleLengths`, `offWalk`, the real-valued bound, and k = 1. It is the minimum-degree specialization. **Bondy's original conjecture was Ore-type (degree sum)**, and that form is not settled by this proof. The fidelity gap is in the headline, not in the formal statement.
2. **Reconstruction.** For k ≥ 4 the proof splits on δ, not on n:
   - δ ≤ 2k − 2: B(k) implies B(k−1), so the case descends to k − 1 (a three-line lemma).
   - δ ≥ 5k − 8: a dense counting core. MNZ needed δ ≥ 6k here.
   - 2k − 1 ≤ δ ≤ 5k − 9, which forces n < 4k²: a new "path bill" lemma. In a connected graph whose cycles all have fewer than j vertices but which has a path on j vertices, some j-vertex path has disjoint arms whose tips satisfy Σ d(u_i) + d(u_t) < |H| + j(j−1). The proof uses Woodall–Kopylov deletion orders in blocks, plus induction over cut vertices.
3. **New: exact integer sharpness for every n ≥ k(k+2).** The integer threshold ⌈(n + k(k−1))/(k+1)⌉ cannot be lowered by one for any such n. The known example covers only n ≡ k (mod k+1). We use K_k ∨ (k+1 cliques of orders t, t+1).
4. **New, and small: complexity.** For each fixed k ≥ 2, Hamiltonicity on the class covered by the theorem is NP-complete. The reduction from Hamiltonian path has linear blow-up (1 + 2/(k−1))m + O(k). So the structure theorem does not make longest cycles easy. Its one algorithmic consequence: the components left by a longest cycle have treedepth ≤ k − 1.

## Comparison

| question | previous best | ours | status |
|---|---|---|---|
| Bondy (min-degree form), all n | n ≥ 5k²+7k (MNZ); k ≤ 4 all n | all n, k (Lean, @zaileron), reconstructed here | Lean-accepted; written reconstruction |
| Bondy, Ore-type original | k ≤ 3 | not settled by this proof | open |
| dense regime needed | δ ≥ 6k (MNZ, via n large) | δ ≥ 5k − 8 (Lean core) | Lean-accepted |
| integer sharpness | n ≡ k mod (k+1) only | every n ≥ k(k+2) | written proof |
| Hamiltonicity on the class | NP-complete for δ ≥ (1/2−ε)n (Dahlhaus–Hajnal–Karpinski) | NP-complete at the exact B(k) threshold, k-connected, linear blow-up | written proof (small) |

## Open questions

- Bondy's Ore-type original for k ≥ 4 and all n.
- Is the threshold sharp for k + 1 ≤ n < k(k+2)?
- Is there a polynomial-time way to find some cycle C with no k-vertex path in G − V(C)?
- Jung's conjecture (k ≥ 7). MNZ Problems 1 and 2.

## Credits

- Lean proof: @zaileron, Left to Solve, https://github.com/lefttosolve2/open-math-agents/pull/197934 (page: lefttosolve.com/p/Arxiv.2606.03696.bondy_conjecture).
- J. Ma, B. Ning, Z. Zhao, *Longest cycles and Dirac-type results in highly connected graphs*, arXiv 2606.03696.
- J. A. Bondy, *Longest paths and cycles in graphs of high degree*, CORR 80-16 (1980).
- G. Fan, *Long cycles and the codiameter of a graph I*, JCTB 49 (1990).
- Formal statement: google-deepmind/formal-conjectures, `FormalConjectures/Arxiv/2606.03696/BondyLongestCycles.lean`.
- Also relevant: the Left to Solve results by @deetilya / bufoproover (PR #252142, Rosenfeld's Vizing generalization, Open Problem Garden) and by @aleph-rho (PR #252005, superpermutations beating Egan's bound, building on Pantone–Raudvere).

Full statements and proofs: [Proof.md](Proof.md).
