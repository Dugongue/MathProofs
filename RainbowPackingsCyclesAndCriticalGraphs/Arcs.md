# Strong spanning packings from a sublinear arc-connectivity threshold

A digraph is $\lambda$-arc-strong if every nonempty proper set of vertices sends at least $\lambda$ arcs to its complement. [Bang-Jensen and Yeo's question](https://www.openproblemgarden.org/op/arc_disjoint_strongly_connected_spanning_subdigraphs) asks whether some absolute arc-connectivity forces two arc-disjoint strong spanning subdigraphs.

**Theorem.** Let $D$ be a loopless digraph of order $n\ge 2$ without parallel arcs. Opposite arcs are allowed. Suppose $D$ is $\lambda$-arc-strong. For any integer $k\ge 2$ with
$$
\lambda^{3/2}\ge 500 k n\log n,
$$
there are $k$ pairwise arc-disjoint strongly connected spanning subdigraphs of $D$. Here $\log$ denotes the natural logarithm.

In particular $\lceil(1000 n\log n)^{2/3}\rceil$ suffices for two subdigraphs. The argument imposes no balance or density condition beyond the given arc-connectivity. It leaves the absolute-constant question open.

The proof builds small strongly connected subgraphs through a common set of terminals. We use a shared terminal set so that vertices not covered by the small subgraphs can be attached afterwards. The crucial size estimate comes from merging pairs of demands for paths rather than building a separate long path to each terminal.

## Reaching terminals

Suppose $J$ is an $n$-vertex digraph without parallel arcs, of arc-connectivity at least $a\ge 1$. Given a root $r$ and $t\ge1$ terminals, there is a subgraph in which $r$ reaches each terminal, with at most
$$
4n(1+\log t)/\sqrt a+4t
\tag{1}
$$
arcs. We can take every chosen vertex on some root-to-terminal walk.

Initially demand paths from $r$ to each terminal. When $q$ distinct demands remain, put
$$
L=2\left\lceil\frac{n}{q\sqrt a}\right\rceil .
$$
Take the reverse distance ball of radius $L$ around each demand $u$, consisting of all vertices reaching $u$ in at most $L$ steps. Either a ball contains the root or two balls intersect.

Indeed, suppose the root is absent from a ball. Write $V_i$ for vertices at distance exactly $i$ to $u$. For $0\le i<L$ at least $a$ arcs enter the ball of radius $i$, all from $V_{i+1}$ to $V_i$ by shortest distances. Hence $|V_i||V_{i+1}|\ge a$. Pairing layers $0,1$ through $L-2,L-1$ gives a total size of at least $L\sqrt a$, even without counting the last layer. If all $q$ balls miss $r$ their summed sizes exceed $n$.

If a ball contains $r$, record the corresponding path and drop that demand. Otherwise choose a common vertex of two balls, record paths from it to their centres and replace both demands by a single demand at the common vertex. Discard duplicates and allow paths of length zero. The demand count strictly decreases. Reading the steps backwards verifies reachability, and unnecessary vertices and arcs may be dropped. Each step costs at most $2L$ arcs, giving (1) by summation over $q$.

## Building the cores

Since $\lambda\le n-1$, our hypothesis implies $\sqrt\lambda\ge500k\log n$. There is a set $W$ of at most $2n/\sqrt\lambda$ vertices such that **every** vertex has at least $2k$ in-neighbours and $2k$ out-neighbours in $W$. To see this, include each vertex independently with probability $1/\sqrt\lambda$. Markov's inequality bounds the probability of excess size by $1/2$. Each neighbour count has mean at least $\sqrt\lambda$ and the probability it is below $2k$ is at most $\exp(-\sqrt\lambda/8)$ by the binomial lower-tail bound. The sum over $2n$ counts is less than $1/2$.

Fix $r\in W$. In any remaining digraph with arc-connectivity at least $\lambda/2$, apply (1) with terminals $W$ in both directions from $r$. The union is a strongly connected subgraph containing $W$, since each vertex on the chosen walks lies on a closed walk through $r$. Overlap of the walks within this subgraph is allowed. The union has at most
$$
\frac{8\sqrt 2 n(1+\log n)}{\sqrt\lambda}
+\frac{16n}{\sqrt\lambda}
\le \frac{60 n\log n}{\sqrt\lambda}
$$
arcs.

Build $k$ such cores in succession, deleting only their arcs after each choice. The total number of arcs consumed is at most $60kn\log n/\sqrt\lambda<\lambda/4$. Each cut loses at most this total, so all applications are justified. Call the union of consumed arcs $F$.

## Attaching the remaining vertices

Call a vertex outside $W$ good if after deleting $F$ it still has at least $k$ neighbours of each direction in $W$. For each good vertex attach it to each core missing it by one incoming and one outgoing arc to $W$, distinct across cores. Arcs used for different vertices are automatically distinct.

Let $B$ be the remaining vertices outside $W$ that were not good. Each lost at least $k$ arcs between itself and $W$, with no double counting. Hence $|B|\le |F|/k<\lambda/4$. Every vertex outside $B$ now belongs to every enlarged core. At each $v\in B$ there are at least
$$
\lambda-|F|-(|B|-1)>\lambda/2\ge k
$$
arcs each way to the outside of $B$ still available, because the preceding attachments use no vertex in $B$ and there are no parallel arcs. Attach $v$ in each missing colour by distinct arcs of these two kinds. The sets of available arcs for different vertices of $B$ are disjoint. This completes the strong spanning packings.
