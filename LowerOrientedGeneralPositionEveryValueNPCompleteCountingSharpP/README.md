# Lower oriented general position: every fixed value is NP-complete, counting is #P-complete

**Status: written proof, not independently audited.**

The lower oriented general position number gp→(G) is the least general position number of an orientation of G (Chandran, Di Stefano, Erskine, Haritha, Thomas, Tuite, *The general position number of digraphs*, arXiv 2604.15909). The solved-conjectures entry proves their Conjecture 5.3: deciding gp→(G) = 2 is NP-complete, because on graphs with two leaves an orientation of value two exists exactly when there is a Hamilton path. We extend the equivalence to graphs with any number of leaves hung at one end: if G has two leaves a, b and G_m is G with m extra pendant vertices at a, then gp→(G_m) ≥ m+1 always, with equality exactly when G is traceable, and the optimal orientations are counted exactly as 2(2^m − 1)·hp(G). The key new step is that an optimal orientation must point the first edge of G away from a, which makes the extra sink leaves unreachable from G and lets a distance-level argument go through for mixed leaf types. Consequences: NP-completeness for every fixed value k on connected graphs, #P-completeness of counting optimal orientations for every k, and a 3/2 approximation barrier.

## Main theorems

1. **Gadget theorem.** For G with exactly two leaves and ≥ 3 vertices, and m ≥ 1: gp→(G_m) ≥ m+1; gp→(G_m) = m+1 iff G has a Hamilton path; and the number of orientations attaining m+1 is exactly 2(2^m − 1)·hp(G).
2. **Every fixed value.** For each fixed k ≥ 2, "gp→(G) ≤ k?" and "gp→(G) = k?" are NP-complete on connected planar bipartite graphs with exactly k leaves, one vertex of degree k and all others cubic.
3. **Approximation.** Unless P = NP, gp→ has no polynomial-time approximation within a factor below 3/2, even on connected planar bipartite subcubic graphs.
4. **Counting.** For each fixed k ≥ 2, counting orientations D with gp(D) = k is #P-complete, already on connected graphs with exactly k leaves.
5. **Uniform problem.** "gp→(G) ≤ k" with k in the input lies in Σ₂^p and is NP-hard.

## Relation to the collection

- Entry: *The lower oriented general position NP-hardness conjecture*, results/lower-oriented-general-position-np-hardness, github.com/1337isnot1337/solved-conjectures/tree/main/results/lower-oriented-general-position-np-hardness. Credited in the collection to the project directed by Cinna Davis. Verification label: ⬜ written proof only (with a finite regression; no Lean). Theorem used: on graphs with ≥ 2 leaves, gp→(G) = 2 iff G has a Hamilton path; deciding gp→(G) = 2 is NP-complete on planar bipartite graphs with two leaves and all other vertices cubic. We reprove the parts we use (Theorem 2.1 with m = 1 is that equivalence).
- Source paper: arXiv 2604.15909 (Lemma 2.7 extreme vertices, Lemma 4.9 path-cover upper bound, Theorem 2.18 NP-completeness of gp for a fixed orientation, Conjecture 5.3 and the informal conjecture that computing gp→ is hard).
- Source NP-complete problem: A. Munaro, *The VC-dimension of graphs with respect to k-connected subgraphs*, Theorem 23 (Hamiltonian Path on planar bipartite graphs with two leaves, others cubic).
- #P-completeness of counting Hamiltonian cycles: M. Liśkiewicz, M. Ogihara, S. Toda, Theoret. Comput. Sci. 304 (2003).
- Companion result in this repository: the exact min–max formula for gp of oriented trees (oriented-tree part of Problem 5.2 of 2604.15909).

## Results table

| Statement | Status |
|---|---|
| gp→(G_m) ≥ m+1, with equality iff G traceable | PROVED |
| Exact count 2(2^m−1)·hp(G) of optimal orientations of G_m | PROVED |
| gp→(G) ≤ k and gp→(G) = k NP-complete for each fixed k ≥ 2, connected planar bipartite inputs | PROVED (k = 2 is the collection entry) |
| No (3/2 − ε)-approximation for gp→ unless P = NP | PROVED |
| Counting orientations with gp = k is #P-complete, each fixed k ≥ 2 | PROVED |
| Uniform problem (k in input) in Σ₂^p and NP-hard | PROVED |
| Uniform problem Σ₂^p-complete? | OPEN |
| gp→(G) = 2 NP-hard on graphs of minimum degree ≥ 2 / 2-connected graphs? | OPEN |
| Best approximation ratio for gp→ (anything between 3/2 and the trivial bounds) | OPEN |

## Open questions

1. Is "gp→(G) ≤ k" (k part of the input) Σ₂^p-complete?
2. Is gp→(G) = 2 still NP-hard without leaves, e.g. on 2-connected cubic graphs? (A smallest counterexample to Conjecture 4.3 of 2604.15909 is 2-connected, so the leafless regime is the relevant one there.)
3. Does gp→ admit a constant-factor approximation at all?

## Credits

Problem and definitions: U. Chandran, G. Di Stefano, G. Erskine, S. Haritha, E. J. Thomas, J. Tuite (arXiv 2604.15909). Two-leaf equivalence and NP-completeness at value two: solved-conjectures entry above. Hard source class: A. Munaro. Counting source: Liśkiewicz, Ogihara, Toda. The extension to m pendant leaves, the counting formula and the complexity consequences are written here, not independently audited.
