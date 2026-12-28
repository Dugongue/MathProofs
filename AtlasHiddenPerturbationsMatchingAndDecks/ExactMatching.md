# Exact bipartite matching with hidden overlapping rectangles

**Theorem.** In a bipartite graph with red and blue edges suppose that after removal of at most $c$ exceptional vertices the red graph is a union of at most $b$ complete bipartite rectangles with a graph of maximum degree at most $d$ deleted from that union. The rectangles may overlap. The blue graph is arbitrary. There is a deterministic algorithm of time $f(b,c,d)n^{O(1)}$ with computable parameter factor deciding every requested red count and recovering witnesses. The exceptional vertices, rectangles and missing pairs need not be supplied. The parameters are given. Here $n$ is the common side size. Reject unequal sizes and counts outside $[0,n]$ first.

This is a restricted result for ProofAtlas rank 203. It also covers any ideal red adjacency matrix with at most $2^b$ distinct rows in place of the rectangle union, including binary rank at most $b$. To handle the latter statement one may replace the parameter $b$ by $2^b$, since each distinct neighborhood gives one rectangle. The proof keeps all endpoint choices coupled through a single integral flow.

## Recovering a usable cover

Use the actual red neighborhoods as binary rows. On the left join rows at Hamming distance at most $a=2d+c$. Nonexceptional rows with the same ideal neighborhood off the exceptional columns form a clique. With exceptional rows as singletons this covers the auxiliary graph by at most $p=2^b+c$ cliques, because a row belongs to a subset of the rectangles. Therefore there are at most $p$ components, each of Hamming diameter at most $2pa$ by shortest paths.

For each component $I$ form the rectangle $I\times\bigcup_{x\in I}N(x)$. Put a column in $Q$ if in any such rectangle it has more than $d+c$ missing incidences. We claim
$$
|Q|\le c+pd+2p^2a.
$$
For the proof only, take one representative per ideal type, including exceptional singletons as their own types with actual rows as ideal. Within each component compare every representative with its first representative. All differences together involve at most $2p^2a$ columns. Add the at most $pd$ columns missing from any representative relative to its ideal row outside exceptional columns, and add the exceptional columns. Outside this set all representatives in a component have the same ideal bit, and actual rows can only lose ones. Any column in the union there must have common ideal bit one and has at most $d+c$ omissions. This proves the claim. It also shows that each row has at most $c+pd+2p^2a+d$ omissions in its rectangle.

Remove $Q$ from those rectangles and add the actual red star at each column of $Q$. We obtain at most $B=p+c+pd+2p^2a$ rectangles covering every red edge, with at most $D=2p^2a+pd+2c+2d$ missing red incidences at any vertex in each rectangle. All actual cover properties are checked. Failure can give a decline outside the hypothesis. No exact recognition of the original presentation is needed.

## Small and large uses of a rectangle

In any solution assign each red matched edge to a covering rectangle. Guess the rectangles assigned at most $2D$ edges and their exact counts. For each other rectangle allow a transfer channel with load between $2D+1$ and $n$. Any two chosen endpoint sets of the same such size admit a perfect red matching inside that rectangle. The induced minimum degree exceeds half the size, so Hall's condition follows by considering sets on either side of half size.

For small counts create that many forced unit channels, at most $2BD$ in total. Use a deterministic family of colorings of the right vertices injective on each prescribed set of at most $L=2BD(D+1)$ vertices for at least one coloring. For example use all projections of binary indices onto at most $\binom L2$ bit positions. One differing bit per pair suffices. The palette size is parameter bounded, and so is the family size up to a polynomial in $n$ of absolute degree since $(1+\log n)^j\le f(j)(n+1)$.

For each forced unit guess its right color. Permit only right vertices of this color in its rectangle and left vertices of the rectangle having no missing red partner of that color there. Every possible pair is red. A true solution survives some branch by separating the small-channel right endpoints from the at most $D$ forbidden partners per corresponding left endpoint. Only designated right endpoints require prescribed colors. Large-channel endpoints carry no color restrictions.

## Exact load search

Connect a source to each left vertex and each right vertex to a sink with unit capacity and require flow $n$. Blue edges are direct left-to-right unit arcs. Each channel consists of left incidence arcs into its entrance, one central arc carrying the load bounds, and right incidence arcs from its exit. Each incidence arc has unit capacity. Give cost one to each large central arc and zero elsewhere. Subtract the number of forced units from the requested total. Integral flows correspond to attainable totals by pairing each channel internally as above. The network enforces endpoint compatibility simultaneously across all channels.

Find integral minimum and maximum costs by ordinary flow algorithms, rejecting infeasibility or an out-of-range target. Decompose the difference from a minimum to a maximum flow into conformal simple residual cycles of one unit, meaning each arc is used only in the direction of its net change. Every subcollection gives a feasible change by the capacity bounds. Each cycle has cost between zero and $B$ by minimality and simplicity. Thus some prefix yields an integral flow $f_0$ within $B$ of the target. Capacities are polynomial, so this decomposition is polynomial.

Suppose an integral target flow exists. Consider a conformal decomposition of its difference from $f_0$. Its cycle costs are in $[-B,B]$ and their sum also lies there. Delete nonempty zero-sum sublists until none remain. Order the remaining costs by choosing a negative term when the running sum is positive and a positive one otherwise, while both signs remain. The partial sums lie in $[-B,B]$ and the one-sign tail stays in this interval since the final sum does. No two partial sums including zero can agree. Thus at most $2B$ cycles remain. Their sum gives a feasible target flow differing from $f_0$ by at most $2B$ on each large central arc.

It suffices to enumerate at most $(4B+1)^B$ load vectors in those windows with the correct total, fixing each by lower and upper bounds and using integral flow feasibility. This proof of proximity does not require knowing any target flow. Success supplies actual matchings by the within-channel Hall argument. The dependence on the individual unbounded loads has disappeared from the exponent of $n$.

This argument uses the cycle viewpoint of *From fractional slices to arithmetic progressions* and the hidden-row recovery method. Bounded maximum degree of the holes is used on both sides. With only a degeneracy bound, many selected vertices can share a forbidden partner, so the large-load Hall step would require a different proof.
