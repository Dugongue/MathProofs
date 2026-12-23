# From separated terminal sets to uniform interpretations

Here is a local formulation of **universality**, the strong version of the graph question. It uses a different choice of unary parameters for each pair of terminal sets. In the graph-only condition below all graphs used to connect two terminal sets are induced subgraphs of the input.

## A Ramsey synchronization lemma

Consider a fixed finite menu of ordinary MSO tests of binary relations with unary advice on individual vertices. Suppose the host has instances with terminal sets $W$ of unbounded size such that, for every $s$, there is a threshold $u(s)$ with the following property. On disjoint $X,Y\subseteq W$ of size at least $u(s)$ some test with some advice gives a matching of size at least $s$ from $X$ to $Y$ after arbitrary restrictions of the sides. Thresholds can be arbitrary finite numbers. It suffices that the property for each fixed $s$ holds on all sufficiently late instances.

**Lemma.** These assumptions imply that one fixed ordinary MSO transduction gives every finite graph. Conversely universality implies the stated property on a suitable sequence.

For the forward implication consider a target length $p$. Temporarily order $W$ arbitrarily. Color each increasing list of $2p$ terminals by two bits saying whether the first $p$ can be matched onto the last $p$ in increasing or decreasing order, using any test and advice. By finite Ramsey obtain a homogeneous list of size at least $\max(2u(p^2),4p)$. Between its first and last halves a matching of size at least $p^2$ exists. It has a monotone submatching of length $p$ by the increasing or decreasing subsequence lemma. Indeed the lengths of the longest increasing and decreasing subsequences ending at each entry form distinct pairs. The corresponding color bit is therefore one on **every** $2p$-sublist. Any shorter separated sublists within two fixed $p$-element shores can also use the same direction provided room for padding is left. We give the precise application next.

Take a left list and a right list of length $2p$ each with all left points earlier, reversing the order of the right list for a decreasing bit. Any two equal-length sublists of the first $p$ positions of these lists can be matched in the displayed orders. Pad them at the end from the remaining positions to length $p$ and then restrict. All restrictions may use unary marks. The displayed orders are still external.

Set $p=l^2$. Use three independently chosen matchings, from left position $i$ to right position $i$, $i+1$, and $i+l$, respectively, omitting unavailable positions and omitting the $i+1$ step across a row break in a row-major $l$ by $l$ array. Read the first matching as identification of the shores. The other two become horizontal and vertical successors on the left shore. The number of parameter lists is fixed, and the finite menu can be combined by finitely many choice bits. Row and column equivalence are MSO connectivity along these successors. Mark the diagonal and arbitrary entries. The diagonal identifies the two index sorts and the entries encode an arbitrary graph. No global order on the terminals was assumed.

Conversely a universal transduction produces graphs with arbitrarily many terminals and a different vertex for every pair adjacent to precisely its endpoints among the terminals. Keep a large set of terminals on one copy tag. By marking pair vertices, using one predicate per copy, any matching on the corresponding underlying vertices can be selected. This proves the converse.

## Matrix and graph versions

It suffices to replace the matching demand by unbounded binary rank on $X$ by $Y$ submatrices of a fixed menu of supplied relations with arbitrary local parameters. To see this, many independent rows give many distinct rows. Order those rows externally and choose a column distinguishing each pair. By pair and triple Ramsey keep a long list on which the two endpoint bits are fixed and distinct, and the bits strictly before and strictly after a witnessing pair are each fixed. Group disjoint successive pairs. If the exterior bits agree keep the endpoint different from that bit. Each chosen column isolates its endpoint among those kept, up to complementation. If the exterior bits differ keep the endpoint equal to the right bit. The resulting columns give successive suffixes, up to complementation. Inclusion of their supports orders the suffixes and recovers each successive difference, giving a matching. All needed rows and columns can be marked. This extraction uses fixed formulas.

For disjoint subsets $X,Y$ of a graph $H$ put
$$
 \lambda_H(X,Y)=\min_{X\subseteq S\subseteq V(H)\setminus Y}
      \operatorname{rank}_{\mathbb F_2} A_H[S,V(H)\setminus S].
$$

**Graph criterion.** Suppose some fixed $b$ and arbitrarily large terminal sets $W$ have the following property on a sequence of graphs. For every $s$ and all sufficiently large disjoint $X,Y\subseteq W$ there is an induced subgraph $H$ of clique-width at most $b$ with
$$
 \lambda_H(X\cap V(H),Y\cap V(H))\ge s .
$$
The same threshold convention as in the lemma applies. Then the host is universal.

Indeed mark $H$. In the supplied expression tree of [the tree argument](Trees.md), any separator between the two terminal groups gives a cut in $H$ of rank at most $3b'$ times the separator size, with $b'$ depending only on $b$. The proof there uses no assumption on the other leaves. Menger's theorem gives at least $s/(3b')$ vertex-disjoint paths in that tree. Select the paths by child marks and pair their terminal endpoints by connectivity. This supplies the required partial matchings. More generally $H$ can be any locally supplied graph on the same vertices, with an origin-preserving identification of the terminal groups. In this latter version the criterion is also necessary for universality, by taking selected matchings as $H$ in the converse of the lemma.

## The unrestricted part supplied by rank-width alone

Every graph of rank-width greater than $k$ has $k+1$ terminals satisfying
$$
 \lambda_G(X,Y)=\min(|X|,|Y|)\qquad (X,Y\subseteq W,\ X\cap Y=\varnothing).
$$
Here is an elementary proof using the boundary basis of [the terminal test](../SeeseTensors/Cuts.md). The upper bound is immediate by cutting off the smaller side. If no such terminal set exists, every set of $k+1$ vertices has a cut of rank strictly smaller than the numbers of terminals on **both** sides.

Recursively split $S$, starting with all vertices, maintaining cut-rank $\rho(S)\le k$. At size at most $k$ arbitrary binary splits suffice. Otherwise take $Z$ of size $\rho(S)$ outside $S$ whose adjacency columns on $S$ are independent. Complete $Z$ to $k+1$ terminals with vertices of $S$. Use a cut as above, writing $D$ for either side. Neither side contains all of $S$. Otherwise every terminal on the other side lies in $Z$, and independence against $S$ gives cut-rank at least the number of terminals on that other side. We have $\rho(S\cup D)\ge |Z\setminus D|$. Submodularity of cut-rank gives
$$
 \rho(S\cap D)\le |Z|+\rho(D)-|Z\setminus D|
 \le |Z\cap D|+|W\setminus D|-1\le k,
$$
where $W$ here denotes the completed set. For submodularity, the span of unit and adjacency columns indexed by $S$ has dimension $|S|+\rho(S)$, and the dimension identity gives the assertion. Both children are smaller, giving a subcubic rank tree of width at most $k$, a contradiction.

Thus the whole graph always provides full separation rank on a large terminal set. The graph criterion asks that an unbounded portion, at any rate, can still be witnessed inside pieces of one fixed clique-width bound, chosen afresh for each pair of sets. No such extraction on arbitrary high-width graphs is proved here.
