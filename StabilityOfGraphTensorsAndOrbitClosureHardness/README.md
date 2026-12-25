# Stability of graph tensors and orbit-closure hardness of graph isomorphism

Status: written proof, audited once; not peer-reviewed.

## Summary

A graph $X$ on $n$ vertices can be encoded as the $3$-tensor $T_X\in\mathbb C^n\otimes\mathbb C^n\otimes\mathbb C^{n+1}$ whose slices are the diagonal matrix units and the adjacency matrix; for graphs with a fractional perfect matching, $T_X$ determines $X$ up to isomorphism. We study $T_X$ from the point of view of geometric invariant theory for $\mathrm{SL}_n\times\mathrm{SL}_n\times\mathrm{SL}_{n+1}$. If $X$ has no fractional perfect matching, $T_X$ lies in the null cone, so invariant-theoretic methods see nothing; this covers every graph with a component isomorphic to the path $P_3$. If $X$ has a fractional perfect matching but some edge lies in no perfect matching of the bipartite double cover, the orbit of $T_X$ is not closed: an explicit one-parameter subgroup degenerates $T_X$ to the tensor of the subgraph of allowed edges. On the positive side, a different encoding, the vertex–edge incidence tensor of a regular graph, always has a closed orbit, and for it orbit-closure intersection is exactly isomorphism. Hence graph isomorphism reduces in polynomial time to orbit closure intersection for $3$-tensors under products of three special linear groups.

## Results

| Result | Statement | Where proved |
|---|---|---|
| Theorem 2.1 | No fractional perfect matching $\Rightarrow$ $T_X$ is unstable. | [Proof](Proof.md), §2 |
| Corollary 2.2 | $T_{Y\sqcup P_3}$ is unstable for every graph $Y$. | [Proof](Proof.md), §2 |
| Lemma 3.1 | For graphs with fractional perfect matchings, $T_X\sim T_Y$ under $\mathrm{GL}^3$ iff $X\cong Y$. | [Proof](Proof.md), §3 |
| Theorem 4.2 | If $X$ has a fractional perfect matching and some arc is not allowed, then $T_{X'}$ (allowed arcs only) is in the orbit closure of $T_X$ and the orbit is not closed. | [Proof](Proof.md), §4 |
| Proposition 5.2 | $T_X$ is polystable when $X$ is a perfect matching. | [Proof](Proof.md), §5 |
| Theorem 5.3 | For $d$-regular $X,Y$ with $d\ge3$, the incidence tensors of $X\sqcup X$, $Y\sqcup Y$ have closed orbits, and their orbit closures meet iff $X\cong Y$. | [Proof](Proof.md), §5 |
| Corollary 5.4 | Graph isomorphism $\le_p$ orbit closure intersection for $\mathrm{SL}_a\times\mathrm{SL}_b\times\mathrm{SL}_c$ on $3$-tensors. | [Proof](Proof.md), §5 |
| Corollary 5.5 | Invariant polynomials separate incidence tensors of non-isomorphic regular graphs of degree at least $3$. | [Proof](Proof.md), §5 |

## What is new and what is known

* The instability criterion, the degeneration to allowed edges and the incidence-tensor reduction are, as far as we know, not stated in this form in the literature. They are elementary consequences of the Hilbert–Mumford one-parameter-subgroup technique, of the Dulmage–Mendelsohn description of allowed edges, and of the Kempf–Ness theorem. Lysikov and Walter (*On the complexity of orbit problems*, arXiv:2411.04639) study the complexity of orbit closure intersection and related reductions; we did not find Corollary 5.4 there, but it is close in spirit and may be known.
* The recovery Lemma 3.1 is an elementary rank-one argument of the type used in linear-algebraic encodings of graph isomorphism (Grochow–Qiao).
* Kempf–Ness, the separation of closed orbits by invariants, the Birkhoff–von Neumann theorem and the polynomial-time equivalence of graph isomorphism and regular-graph isomorphism (Booth–Colbourn) are cited.

## Open questions

* If every arc of $X$ is allowed (for example if $X$ is regular), is $T_X$ polystable? This is proved here only for perfect matchings. A positive answer would give: $T_X$ is semistable iff $X$ has a fractional perfect matching, and orbit-closure intersection of $T_X,T_Y$ holds iff both lack a fractional perfect matching or $X'\cong Y'$.
* Do invariant polynomials of polynomially bounded degree, or efficiently computable invariants, separate incidence tensors of non-isomorphic regular graphs? Corollary 5.5 gives separation only without degree or complexity bounds.
* Is there an efficient algorithm for orbit closure intersection of $3$-tensors under $\mathrm{SL}^3$? By Corollary 5.4 it would put graph isomorphism in polynomial time.

## References

* K. S. Booth, C. J. Colbourn, Problems polynomially equivalent to graph isomorphism, Technical Report CS-77-04, University of Waterloo, 1977.
* J. A. Grochow, Y. Qiao, Isomorphism problems for tensors, groups, and cubic forms: completeness and reductions, arXiv:1907.00309.
* G. Kempf, L. Ness, The length of vectors in representation spaces, Lecture Notes in Math. 732, Springer 1979, 233–243.
* V. Lysikov, M. Walter, On the complexity of orbit problems, arXiv:2411.04639.
* D. Mumford, J. Fogarty, F. Kirwan, Geometric Invariant Theory, 3rd ed., Springer 1994.
