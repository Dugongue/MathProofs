# Rosenfeld's face-colouring bound on small ground sets and for sliced families

Status: written proof, audited once; not peer-reviewed.

## Summary

Let $B$ be a family of $d$-element sets in which every $(d-1)$-set lies in at most $r$ members. Rosenfeld asked whether the members can always be coloured with $r+d-1$ colours so that two members sharing $d-1$ points get different colours; for $d=2$ this is Vizing's theorem. The question is listed as open in the Open Problem Garden ("A generalization of Vizing's Theorem?"). Unrefereed preprints claim counterexamples for large $d$ (for example *Coloring hyperedges that share a face: Rosenfeld's question, matching counts and list coloring with growing uniformity*, Hexagon 2612.06965, claims one at $d=6$), and the cases $d=3,4,5$ are open.

We prove the bound in several restricted settings: when $r\le 2$; on ground sets of at most $d+2$ points; on $d+3$ points when $d\ge4$ and $d\equiv0,3,4,5\pmod 6$; and, in list-colouring form, for $3$-partite families of triples with $r\le3$ and more generally for triple systems that can be peeled off one bipartite link at a time. We also reduce the first open case, $d=r=3$ (five colours), to a list-edge-colouring statement about subcubic graphs.

## Results

| Result | Statement | Where |
|---|---|---|
| Theorem 2.1 | The bound holds whenever $r\le 2$ | [Proofs](Proof.md), §2 |
| Theorem 2.2 | $\chi(J(n,d))\le n$, so the bound holds when $r$ is maximal, $r=n-d+1$ | [Proofs](Proof.md), §2 |
| Theorem 2.3 | The bound holds on at most $d+2$ points | [Proofs](Proof.md), §2 |
| Lemma 2.4 | An explicit $6$-colouring of $J(7,3)$ | [Proofs](Proof.md), §2 |
| Theorem 2.5 | The bound holds on $d+3$ points for $d\ge4$, $d\equiv0,3,4,5\pmod6$ | [Proofs](Proof.md), §2 |
| Theorem 3.1 | Triple systems in which every subfamily has a point with bipartite link have face graph $(2r-1)$-choosable | [Proofs](Proof.md), §3 |
| Corollary 3.2 | $3$-partite triple systems with $r\le3$ satisfy the bound in list form | [Proofs](Proof.md), §3 |
| Theorem 3.3 | $d$-partite families have face graph $((d-1)(r-1)+1)$-choosable | [Proofs](Proof.md), §3 |
| Theorem 4.1 | For $d=r=3$: if every link graph has the list property (LL), the family is $5$-colourable | [Proofs](Proof.md), §4 |

## What is new and what is known

- Theorem 2.1 (greedy colouring) and Theorem 2.2 (the colouring by the sum of elements modulo $n$) are standard. Theorem 2.5 combines complementation with the existence of large sets of Steiner triple systems (Lu; Teirlinck); the case $d=4$ needs the explicit colouring of Lemma 2.4.
- Theorems 3.1 and 3.3 are elementary consequences of Galvin's theorem. We did not find them stated in the literature, but they may be folklore.
- Theorem 4.1 (new) shows that a minimal counterexample with $d=r=3$ would force some link graph to violate (LL): it would contain a minimal non-colourable subgraph whose lists are not all one and the same $3$-set. The proof is a Kempe-chain argument inside one link.

## Related results

The package *Johnson families meeting Rosenfeld's face-colouring bound, and a first-moment barrier* shows that the bound, if true, is attained by complete families (for instance $\chi(J(6,3))=6$ and $\chi(J(n,3))=n$ for $n\equiv4\pmod6$), so Theorem 2.2 is sharp in those cases, and that the first-moment criterion cannot produce counterexamples for $d\le5$. It cites Theorem 2.2 of this package for the sum colouring.

## Open questions

- Does (LL) hold for all subcubic graphs? By Corollary 4.2 this would settle $d=r=3$. Since a minimal non-colourable subgraph with constant list $A$ is not $3$-edge-colourable, (LL) implies that every $3$-edge-colourable subcubic graph is colourable from any lists of size at least $3$ drawn from five colours; this is a case of the list-edge-colouring conjecture for cubic graphs, so (LL) is probably hard in general.
- The case $d=3$ on $6$ points, and the cases $d\equiv1,2\pmod 6$ on $d+3$ points (Remark 2.6). For $d=3$ on $6$ points the complete family does not help, since $\chi(J(6,3))=6$.
- Whether $3$-partite triple systems satisfy the stronger bound $r+1$.

## References

1. V. G. Vizing, On an estimate of the chromatic class of a $p$-graph, *Diskret. Analiz* 3 (1964), 25–30.
2. F. Galvin, The list chromatic index of a bipartite multigraph, *J. Combin. Theory Ser. B* 63 (1995), 153–158.
3. J. X. Lu, On large sets of disjoint Steiner triple systems I–III, *J. Combin. Theory Ser. A* 34 (1983), 140–146, 147–155, 156–182; IV–VI, *J. Combin. Theory Ser. A* 37 (1984), 136–163, 164–188, 189–192.
4. L. Teirlinck, A completion of Lu's determination of the spectrum for large sets of disjoint Steiner triple systems, *J. Combin. Theory Ser. A* 57 (1991), 302–305.
5. Open Problem Garden, "A generalization of Vizing's Theorem?" (attributed to M. Rosenfeld).
6. *Coloring hyperedges that share a face: Rosenfeld's question, matching counts and list coloring with growing uniformity*, Hexagon 2612.06965.
