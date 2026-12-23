# A power bound for terminal matching in Seese's problem

**Status.** Informal mathematical proofs for review. The finite conjecture that decidability of the common ordinary vertex-set MSO theory forces bounded clique-width remains unresolved here. No priority claim is made.

## Main result

On a class that cannot transduce all finite graphs by ordinary MSO, fix a supply of acyclic networks of nonsingular binary matrices. A gate replaces equally many incoming wires by outgoing wires. No logical test of its linear action is assumed. With $k$ input wires the volume is the sum of the gate sizes. There is $\delta>0$ and one fixed MSO procedure with unary parameters such that failure to extract $s$ terminal pairs forces volume at least $c_s k^{1+\delta}$ for all sufficiently large $k$.

* [Transport through disjoint blocks](Networks.md) replaces all but a marked list of gate matrices by rank-one matrices. Either selected paths can be read through the replacements, or the minimum forward cut locates a further gate carrying a large restriction.
* [Power bound](Growth.md) uses the impossibility of long high-rank transfers between named blocks. A determinant expansion keeps the unused wires as a separate invertible system at each split. Repeating the argument in disjoint intervals forces a power gain in total volume.
* [Graph applications](Linkages.md) gives a polynomial range for layers without names. For example let a nonsingular mixed matrix have $k$ terminals on each side, distance $D$ and at most $k(D-1+C)$ internal points with $C$ fixed. For some $\epsilon>0$ depending on the host, supply and $C$, distance $D\le k^\epsilon$ suffices for uniformly growing terminal matchings. Grouping path systems by length supplies the layers.

The previous [short-system argument](../SeeseLinks/Sparse.md) allows a sufficiently slowly growing ratio of interior size to terminal order for general mixed matrices. The power bound uses additional structure. It does not assert a power bound for arbitrary mixed matrices.

## Complementary results

* [Comparison arrays](Arrays.md) bounds the number of distinct off-diagonal profiles in connected systems of comparison tables and recovers the whole track partition with one fixed formula.
* [Prefix expansion](Prefixes.md) extracts a sequence of disjoint square nonsingular matrices and an invertible remainder from a linkage of large distance. The array argument also applies on the original graph when the distance is obtained by a hidden perturbation of bounded rank.
* [Separation by two parity tests](Separation.md) certifies individual inverse bits using tests that can depend on the target bit and the challenged subset. A second result converts a span of accessible output vectors of codimension $b$ into an inverse approximation of rank error at most $b$.
* [Independent diagonal choices](Diagonals.md) permits a different diagonal change at each source and target in a minimal linkage. Only the intersection of the resulting correction with the target row needs an extra parity test. A separate variant permits missing sources.

## Scope for Seese's conjecture

The [terminal synchronization lemma](../SeeseTransfer/Terminals.md) turns a uniform supply of growing matchings on every sufficiently large split of arbitrarily large fully linked terminal sets into universality. Each result above can therefore be applied with different witnesses and advice for different splits. A single fixed procedure, or a fixed finite menu, must work at all target matching sizes.

An arbitrary minimal linkage has an acyclic internal **inverse** support by the [flow criterion](../SeeseBalance/Flow.md). The network theorem needs acyclic wiring of supplied local matrices. Identifying an internal row with its column in a single large mixed matrix can instead create feedback. The prefix expansion does not control the remaining length or the extra edges between far-apart steps, and the parity tests require witnesses. No general argument forcing one of these conditions is known from these proofs.
