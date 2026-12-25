# Periodic patch extension for integer flows and perfect matchings

Status: written proof, audited once; not peer-reviewed.

## Summary

Take an infinite graph with a free cocompact group action, put integer lower and upper bounds on the edges and integer demands on the vertices, and look at integer flows. Domino tilings, perfect matchings of bipartite graphs and Eulerian orientations are all of this kind. We ask: if you look at a finite piece of a flow, is there a *periodic* flow (one with a finite-index stabiliser) containing exactly that piece?

For flows the answer is governed by the symmetry group. Under a non-degeneracy condition (*strictness*: some invariant real flow stays strictly inside all bounds), every finite piece occurs in a periodic flow exactly when the group is residually finite, for connected networks, and exactly when it is cyclic subgroup separable, for all networks. Over $\mathbb{Z}^d$ the period can be any integer that is at least a constant times the radius of the piece, and the bounds are respected exactly. Without strictness we describe the closure of the periodic flows.

For the simplest case, bounded integer divergence-free fields on $\mathbb{Z}^d$ (the conservation law $\sum_i(U_i-1)u_i=0$), we determine the period almost exactly in dimension two: a window of radius $R$ of a solution of sup-norm $H$ extends to an $M$-periodic solution of the same norm for every $M\ge4R+2$, and period $4R+1$ is necessary; an extension of norm $H'$ needs period at least $2R+1+2RH/H'$, so bounded norm and period $2R+O(1)$ are incompatible.

For perfect matchings of non-bipartite graphs the naive analogue fails, already for a cubic bridgeless graph over $\mathbb{Z}$: a triangle can send three edges out in a matching, but never in a periodic one. The correct condition is slack in Edmonds' odd-set inequalities; under it, and a parity condition, every finite piece of a perfect matching occurs in a periodic one. When the odd sets with no slack are pairwise disjoint, they are exactly the obstruction.

## Results

| Result | Statement | Where |
|---|---|---|
| Theorem 1 | Strict networks: periodic flows dense for connected networks iff the group is residually finite; for all networks iff cyclic subgroup separable | [Integer flows on periodic networks](IntegerFlowsOnPeriodicNetworks.md), Sections 5–6 |
| Theorem 2 | Without strictness, over cyclic subgroup separable groups: closure of periodic flows is cut out by the edge classes saturated by every invariant real flow | same, Section 7 |
| Theorem 3 | Over $\mathbb{Z}^d$, connected strict networks: a patch in a box of radius $R$ extends to an $M\mathbb{Z}^d$-periodic flow for every $M\ge\kappa(R+1)$ | same, Section 8 |
| Corollaries A, B | Bipartite perfect matchings ($k$-regular, $k\ge2$) and Eulerian orientations: patch extension for residually finite cocompact groups | same, Section 9 |
| Corollary C | Convolution systems $Fa=0$ of network type over $\mathbb{Z}^d$: periodic extension with period $O(R+1)$ and the same sup-norm | same, Section 9 |
| Corollaries D, E | A single finite torus decides patch occurrence; automorphism groups are residually finite and the flow spaces surjunctive | same, Section 9 |
| Proposition 4 | Explicit reflection extension for the conservation law $\sum_i(U_i-1)a_i=0$, every even period $\ge4R+2$, same values up to sign | same, Section 10 |
| Theorem 9 | Conservation law, $d=2$: every period $M\ge4R+2$ (odd or even) admits an extension of the window with the same sup-norm | [The conservation law: exact periods and the role of the norm](ConservationLawPeriodsAndNorms.md), Section 2 |
| Theorem 10 | Conservation law, all $d\ge2$: the same for every period $M>2d(2R+1)^d+2R+2$ (explicit threshold) | same, Section 3 |
| Theorem 11 (new) | Conservation law, $d=2$: an explicit solution all of whose norm-$H'$ $M$-periodic extensions have $M\ge2R+1+2RH/H'$; for $H'=H$, $M\ge4R+1$ | same, Section 4 |
| Proposition 12 | The window maximum cannot replace the global norm | same, Section 5 |
| Theorem 4 | Obstructions: triangle chain over $\mathbb{Z}$, blown-up honeycomb over $\mathbb{Z}^2$; an amenable residually finite group with a Cayley graph having a perfect matching but no periodic one | [Perfect matchings in non-bipartite periodic graphs](PerfectMatchingsInNonBipartitePeriodicGraphs.md), Section 5 |
| Theorem 5 | Non-bipartite, strict for the odd-set inequalities, parity condition, residually finite group: patch extension; period linear over $\mathbb{Z}$, polynomial over $\mathbb{Z}^d$ | same, Sections 6–7 |
| Theorem 6 | If the periodically tight odd sets are pairwise disjoint: a perfect matching is a limit of periodic ones iff it crosses each of them exactly once | same, Section 8 |
| Corollary 7 | Triangular lattice, $\{7,3\}$, $3.12.12$, regular graphs with large odd cuts; closure for the two obstruction examples | same, Section 9 |
| Proposition 8 | $T$-joins: only parity obstructs | same, Section 10 |

## What is new and what is known

*Known, used or cited for context.* Existence of a single invariant perfect matching for amenable groups in the bipartite case, and its failure for non-amenable groups: J. Fricke, arXiv:1607.07426. Density of periodic points of the full shift over a group is equivalent to residual finiteness, and strongly irreducible subshifts of finite type with a periodic point have dense periodic points over residually finite groups (T. Ceccherini-Silberstein and M. Coornaert, *On the density of periodic configurations in strongly irreducible subshifts*, Nonlinearity 25 (2012) 2119–2131); flow spaces need not be strongly irreducible (over $\mathbb{Z}$, one edge class $n\to n+1$ with bounds $[0,1]$ has just two flows), so this does not apply. Density of periodic points for group shifts over $\mathbb{Z}^d$ is classical (Kitchens–Schmidt), so Proposition 8 is folklore at least for $\mathbb{Z}^d$. A reflection argument like Proposition 4 is probably folklore for domino tilings; the norm constant $1$ for the conservation law was also asked about in *Periodic interpolation for integer lattice equations* (Hexagon 2612.05183), which studies periodic interpolation for integer convolution equations and raises questions about the size of periods and norms.

*To our knowledge new.* Theorems 1–3 and Corollaries A–E for flows; Theorems 4–6, Corollary 7 for non-bipartite perfect matchings; for the conservation law, the matching lower bound of Theorem 11. Theorems 9 and 10 use classical tools (the McShane extension of Lipschitz functions, and Hoffman's theorem with a topological unwrapping of cuts on the torus); for the conservation example of Hexagon 2612.05183 (its §14.4), that paper constructs extensions of norm $\le4(R+1)H$, and Corollary C, Proposition 4 and Theorems 9–10 give the constant $1$. Novelty rests on a literature search only.

*Not proved here.* The converse of Corollary E (that the automorphism group fails to be residually finite for some strict network when the group is not cyclic subgroup separable) would need an outside theorem and is not claimed.

## Open questions

1. For residually finite groups that are not cyclic subgroup separable, describe the closure of the periodic flows of a connected network that has invariant real flows but no strict one (deleting saturated classes can disconnect the graph).
2. The least period in Theorem 3 as a function of $K/\varepsilon$ (it must grow at least linearly, Section 8).
3. Theorem 3 for disconnected networks, with $M$ restricted to multiples of a fixed integer.
4. For general integer convolution systems (not of network type), are linear periods and a bounded norm constant always possible?
5. Drop disjointness in Theorem 6: is the closure of the periodic perfect matchings $\{x: x_e=0$ on edges forced to $0$ by every invariant fractional perfect matching, $|x\cap\delta(S)|=1$ for all periodically tight $S\}$, at least when the graph minus the forced-zero edges is connected?
6. Linear periods over $\mathbb{Z}^d$ in Theorem 5 (the proof gives $(R+1)^{d^2/(d-1)}$).
7. The analogue of Theorem 5 for $b$-factors, with Tutte's $f$-factor theorem in place of Tutte's theorem.
8. For the conservation law with $d=2$ and $R\ge1$: is period $4R+1$ always enough for norm-$H$ extensions? For $d\ge3$: does the lower bound $4R+1$ of Theorem 11 persist (flows can be rerouted through the extra dimensions), and which odd periods below the threshold of Theorem 10 work?

## References

* R. Lyons, A. Mann, R. Tessera, M. Tointon, *Explicit universal minimal constants for polynomial growth of groups*, arXiv:2010.05346.
* L. Bartholdi, V. Kaimanovich, V. Nekrashevych, *On amenability of automata groups*, Duke Math. J. 154 (2010) 575–598.
* T. Ceccherini-Silberstein, M. Coornaert, *On the density of periodic configurations in strongly irreducible subshifts*, Nonlinearity 25 (2012) 2119–2131 (arXiv:1110.4921).
* J. Edmonds, *Maximum matching and a polyhedron with 0,1-vertices*, J. Res. Nat. Bur. Standards 69B (1965) 125–130.
* J. Fricke, *Symmetric graphs have symmetric matchings*, arXiv:1607.07426.
* N. Gupta, S. Sidki, *On the Burnside problem for periodic groups*, Math. Z. 182 (1983) 385–388.
* A. J. Hoffman, *Some recent applications of the theory of linear inequalities to extremal combinatorial analysis*, Proc. Sympos. Appl. Math. 10 (1960) 113–127.
* E. J. McShane, *Extension of range of functions*, Bull. Amer. Math. Soc. 40 (1934) 837–842.
* B. Kitchens, K. Schmidt, *Automorphisms of compact groups*, Ergodic Theory Dynam. Systems 9 (1989) 691–735.
* A. I. Mal'cev, *On isomorphic matrix representations of infinite groups*, Mat. Sb. 8 (1940) 405–422.
* *Periodic interpolation for integer lattice equations*, Hexagon 2612.05183.
* B. Seward, *Burnside's problem, spanning trees and tilings*, Geom. Topol. 18 (2014) 179–210.
* W. T. Tutte, *The factorization of linear graphs*, J. London Math. Soc. 22 (1947) 107–111.
* A. J. Wilkie, L. van den Dries, *An effective bound for groups of linear growth*, Arch. Math. 42 (1984) 391–396.
