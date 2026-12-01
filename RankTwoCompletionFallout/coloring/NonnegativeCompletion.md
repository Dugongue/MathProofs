# Exact nonnegative and Boolean ranks for paired sparse observations

Consider a binary partial matrix with at most two observed positions per column. Distinguish three completion models with the same observation data. In nonnegative real or integer factorization, use ordinary dot products with entries in \(\mathbb R_{\ge0}\) or \(\mathbb Z_{\ge0}\). In Boolean factorization, use binary entries with OR of pairwise ANDs. We ask for the least common factor width, with no restriction on unobserved entries other than the respective factorization. The width measures the number of latent components.

Orient every mixed column from its observed 1 row to its observed 0 row when both are active. A row is active if it has an observed 1. Retain all active rows and suppress duplicate arcs. The resulting directed graph records all mixed constraints on active rows.

**Theorem 1.** The three minimum widths coincide on this class. At width \(r\), each is feasible exactly when every active row can be assigned a nonempty subset \(S_v\subseteq[r]\) with \(S_u\not\subseteq S_v\) for each arc \(u\to v\). The sufficient construction gives binary factors that work both as Boolean products and as ordinary nonnegative products at the observed positions.

In a feasible factorization the row support at an active row is nonempty. Where a column gives a 1, at least one coordinate is positive on both endpoints. If a second row gives a 0, none of those positive column coordinates can lie in that row's support. This gives the condition for both arithmetic and Boolean products. Conversely, take row factor the indicator of its support and inactive rows zero. A mixed column with two active rows can use a single coordinate of \(S_u\setminus S_v\); mixed or single observations involving just one active row with target 1 can also use one coordinate. For two observed 1 entries, choose one coordinate in the intersection when there is one. For disjoint supports select one coordinate from each. In both cases the ordinary dot products equal 1 as required, and the same choices give the Boolean labels. A column with only zero labels can be zero. There is no additional restriction on the supports.

At width two, every active row with an incoming arc must be a singleton, since no nonempty support fails to be contained in \(\{1,2\}\). All other active rows can be assigned \(\{1,2\}\), and arcs between singleton rows require their colors to differ. Thus bipartiteness of the induced undirected graph on rows with incoming arcs decides the width-two problem in polynomial time, even though signed integer width two is NP-complete on this same column class. This conclusion concerns nonnegative factors, where a support characterization is available.

**Theorem 2.** Suppose every arc occurs together with its reverse. Let \(G\) be the undirected conflict graph. If at least one row is active, the common nonnegative and Boolean width is the least positive integer \(r\) with

\[
\chi(G)\le {r\choose \lfloor r/2\rfloor}.
\]

Every proper coloring with at most this many colors assigns the colors distinct subsets of size \(\lceil r/2\rceil\). Those subsets are nonempty and pairwise incomparable, so both arcs are satisfied. Conversely partition the Boolean lattice into exactly \({r\choose\lfloor r/2\rfloor}\) chains using its symmetric chain decomposition. Incomparable supports lie in different chains. The chain of a support gives a proper coloring. One can construct the symmetric chains inductively by taking a chain \(S_a\subset\cdots\subset S_{r-a}\) of consecutive sizes \(a,\ldots,r-a\) and constructing one chain in dimension \(r+1\) by appending \(S_{r-a}\cup\{r+1\}\). Construct the other by adding \(r+1\) to \(S_a,\ldots,S_{r-a-1}\) when that list is nonempty. The chains are disjoint and symmetric and cover both copies of the old chain. Each symmetric chain crosses a middle layer, giving exactly the stated number. [De Bruijn, van Ebbenhorst Tengbergen and Kruyswijk](https://pure.tue.nl/ws/portalfiles/portal/4373475/597494.pdf)

For every \(r\ge3\) the nonnegative and Boolean width-\(r\) decisions are NP-complete even on the bidirected subfamily. Membership follows by supplying the row supports. To encode fixed-palette coloring, use two mixed columns per edge in the graph, one with each orientation, and a single observed 1 where needed for activation. The palette is \({r\choose\lfloor r/2\rfloor}\ge3\). Together with Theorem 1 this gives the full fixed-width complexity boundary on binary two-entry columns for the three nonnegative models. [Garey, Johnson and Stockmeyer](https://doi.org/10.1016/0304-3975%2876%2990059-1)

The same paired instances have signed integer minimum rank \(\lceil\log_2(\chi(G)+1)\rceil\) by the [arithmetic profile](ChromaticCompletion.md). At \(G=K_{2^s-1}\), the signed minimum is exactly \(s\). Stirling's formula gives the nonnegative and Boolean minimum as

\[
s+\tfrac12\log_2 s+O(1).
\]

Indeed the largest antichain has size \(\Theta(2^r/\sqrt r)\). Substituting \(r=s+\tfrac12\log_2 s+C\) with fixed constants on either side bounds the least integer \(r\). This gives an unbounded additive separation between signed integer and nonnegative latent dimension on the same binary observations, with an exact formula for every clique size. Work on nonnegative completion patterns and nonnegative integer factorization of fully specified rank-two matrices treats complementary models. The two-entry hypothesis here makes support sufficient and yields an explicit width formula. [Kubjas and Metsälampi, geometry of low nonnegative rank matrix completion](https://arxiv.org/abs/2601.07658) · [Gouveia and Wiebe, nonnegative integer rank two](https://arxiv.org/abs/2602.05957)
