# Repeated neighborhoods in an edge deck

## A necessary staircase for 407

Consider a finite simple graph with at least four edges. Strip original isolates, let $L$ be the vertices of minimum degree $d$, let $K$ be the induced graph on the others and let $W$ be the vertices of degree greater than $d$ in $K$. The [minimum layer and movable attachment arguments](https://itsdavis.com/solved-conjectures/results/edge-reconstruction/) of OpenAI Codex for Cinna Davis supply the starting point. We include the reduction.

Assume a nonisomorphic mate with the same multiset of edge deletions exists. Take the $p$ vertices in $L$ with a neighbor in $W$, and assume $p\ge3$. Each gives a row, its entire neighborhood in $K$. Let $A$ be the automorphism group of $K$ preserving the multiset of neighborhoods of the other low vertices. Color all possible rows ($d$-subsets meeting $W$) in any way fixed by $A$. For each color $b$ let $h_{bj}$ count possible rows of that color occurring exactly $j$ times, including unused rows at zero.

**Theorem.** Each sequence $h_{b0},h_{b1},\ldots$ is weakly decreasing and

$$
2|A|\ \ge\ \prod_b\prod_{j\ge1}\big[1+j(2^{h_{bj}}-1)\big].
$$

For example start with a clique of any order at least five. Add independent vertices with neighborhoods given by three distinct pairs with multiplicities $2,2,1$. The single color already fails $h_1\ge h_2$. This gives reconstruction even with arbitrarily large symmetry on the untouched vertices. The earlier group size test $|A|\ge p$ alone allows such examples. Distinct rows recover the exponential bound. The general conjecture remains open.

## Reduction to a signed distribution

The deck determines counts of all proper edge subsets of each isomorphism type by summing card counts and dividing by the number of missing edges. In particular it gives the binomial moments of degrees up to order $m-1$ for $m$ edges, counting centered stars (use twice the edge count at order one). The missing order $m$ occurs only for a star with isolates, recognized by pairwise intersection of the edges since $m\ge4$. Binomial inversion gives all degrees. Comparing card and graph degree histograms recovers the two original endpoint degrees for each card, hence also the joint degree counts.

There can be no edge inside $L$, since its deletion forces both deficient endpoints. A vertex of degree $d+t$ has at most $t$ low neighbors. Induct from independence at $t=0$. Otherwise delete an edge to a low neighbor. In a completion of the other type the deficient endpoint must be reattached elsewhere, leaving at least $t$ low neighbors on the old vertex of degree $d+t-1$, impossible by induction in both types simultaneously. Thus $K$ has minimum degree at least $d$ when nonempty.

On labelled graphs put weight $+|\mathrm{Aut}(G)|$ on the first type and $-|\mathrm{Aut}(H)|$ on its mate and zero elsewhere. The sum over completions of any labelled card vanishes by counting isomorphisms from deletions onto that card. Delete an edge from a low vertex to $y\in W$ of full degree $j\ge d+2$. A supported completion must join the deficient vertex to a current degree $j-1$ vertex $z$. The low set is unchanged. If $z\ne y$, conservation of the count of edges from low to degree $j$ gives $r_y=r_z+1$ for the original numbers of low neighbors. Thus $z$ has the same core degree as $y$ and lies in $W$.

Fix the labelled core, the inactive rows and the set of active row positions as in the first graph. For any assignment of all active rows but one, the sum of weights over the last row is zero. Indeed partition by its neighbors outside $W$, sum the card identities deleting a single edge to $W$, and divide by the fixed positive number of such edges in the row. Only cards with supported completions matter, and the move just proved keeps every completion inside the sum.

Push these weights to the word of multiplicities indexed by possible rows. Distinct types cannot collide because the word and fixed data determine the graph up to permuting active vertices. Each sign occupies at most one $A$-orbit. Indeed any isomorphism preserves the low set and the active distinction. Every polynomial in the multiplicities of total degree below $p$ sums to zero against this distribution, since each expanded monomial inspects fewer than $p$ positions. In particular the histograms agree across signs. To see this, sum the binomial polynomials of orders $0$ through $p-1$ within each color, constant on each orbit. Order $p-1$ globally distinguishes a row of multiplicity $p$ from every other case since $p\ge3$. Its color is then known too. Otherwise invert the moments through $p-1$.

## A support lemma for the engine

The rest applies to any nonzero real signed distribution on words of nonnegative integers of total $p$ with fixed histograms per color and these vanishing moments. Regard it as a vector $f$ with words as orthonormal basis. For a fixed color let $E_{ij}$ sum all ways of changing a single letter $j$ to $i$ there.

Every $E_{j-1,j}$ kills $f$. For a candidate output word $v$ of total $p-1$, test the polynomial $\prod_s\binom{x_s}{v_s}$. Only words obtained by increasing one entry contribute. The histogram change specifies the color and level uniquely, and every contribution has factor $j$. Commuting adjacent changes gives all $E_{ij}f=0$ for $i<j$, since changes on different sites commute and $[E_{ik},E_{kj}]=E_{ij}$ for $i<k<j$. Taking the squared norm of $E_{ji}f$ now gives $(h_i-h_j)\|f\|^2$ by adjointness and the diagonal commutator. This proves the staircase.

Take the highest occupied level $j>0$ of one color and its set $S$ of sites in a supported word. For each $i<j$, freeze everything except the sites carrying $i,j$ in that color. The restricted weights on $h_j$-subsets of these sites sum to zero over supersets of every proper subset of $S$, by applying positive powers of $E_{ij}$ and dividing by the factorial of the number of changes. Inclusion and exclusion gives total weight $(-1)^{|S|-|T|}f(\text{word})$ on subsets intersecting $S$ exactly in $T$, for every $T\subseteq S$. For proper $T$ the new $j$ sites outside $S$ come from the original $i$ sites, disjoint for different choices of $i$. Hence at least $1+j(2^{h_j}-1)$ different top sets occur. Fixing any such top set leaves all lower changes and all other colors available, since those operators preserve that set. Recurse to obtain the product bound.

## Computation

Call decks.solve with vertices equal to the number of vertices and edges a list of unordered pairs numbered from zero. The program refines core degrees by repeated neighbor color multisets, colors rows by their multiset of core colors and uses the product of factorials of core class sizes as an upper bound on $|A|$. A true answer certifies reconstruction. A false answer leaves the input undecided. A zero support field marks an impossible histogram.

## An exchange test beyond group size

For any occupied row $x$ at level $k$ and any $0\le j<k$, some row $y$ at level $j$ of the same color must exchange multiplicities with $x$ to give the opposite graph type. Indeed take the coefficient in $E_{jk}f$ of the word obtained by lowering $x$. The contributions are the original word and exactly these exchanges. Since the sum is zero, an opposite sign occurs.

In particular, if every such exchange is realized by a core symmetry preserving the inactive rows, reconstruction follows even if the staircase and size tests pass. For two intersecting pairs of multiplicities two and one on a clique of order at least five, the transposition of the two unshared vertices does this. The implementation tries positive $j$ and uses a single vertex transposition for each proposed exchange. It checks the core, inactive rows and all remaining active multiplicities. Zero-level exchanges can also be used mathematically.
