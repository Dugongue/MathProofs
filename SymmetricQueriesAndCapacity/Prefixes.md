# One induced-subgraph deck can hide a continuum of Shannon capacity exponents

The independence numbers of the first strong powers of a graph give lower bounds on its Shannon capacity. Suppose one also knows how often **every small induced graph occurs**, can delete specified vertices, and can request **all nearly largest codes** in short products with auxiliary channels. These observations together can still be consistent with capacities ranging from subpolynomial to nearly the square root of the order.

The main tool is a general completion theorem. Every graph on $N$ vertices can be enlarged to one with small induced-subgraph counts common to **all** inputs of that order. For deck size $s$ the order grows by a factor depending only on $s$, and the extra vertices can be partitioned into at most $s$ cliques. This is useful because adding a clique increases Shannon capacity by at most one.

We combine the modular channels of *A square-root gap after any fixed prefix of the independence series* with the polynomial representation of adaptive oracle computations in Lance Fortnow, *An Oracle Where No #P Function f Has P^f = P^NP* (December 2026, crediting an AI proof in Kolin Huang's open-math-results archive). The modular approach goes back to Alon and Lubetzky, *Privileged Users in Zero-Error Transmission over a Noisy Channel*. The oracle here is graph adjacency. We include the channel and oracle arguments.

## 1. Simultaneous completion

All graphs are finite, simple and undirected. The deck through $s$ records the number of vertex **subsets** inducing each isomorphism type of order at most $s$. A join takes a disjoint union and adds all edges between parts.

**Completion theorem.** For every $s\ge1$ there is a constant $c_s$ with the following property. For each $N\ge 2$ there is one deck through $s$ such that every graph $F$ on $N$ vertices has an extension $E(F)$ with that deck. All extensions have the same order $M\le c_sN$. The extension joins $F$ to a graph partitionable into at most $s$ cliques. In particular $0\le\Theta(E(F))-\Theta(F)\le s$.

**Proof.** Work with complements, starting from the complement of each input. In this paragraph $J$ is a connected graph on $r$ vertices. For positive integers $x_1,\ldots,x_r$ replace vertex $i$ by an independent class of size $x_i$, using all edges across classes corresponding to edges of $J$. For $B\subseteq[r]$ let $J_B$ retain just the classes in $B$. Consider the signed list
$$
 \sum_{B\subseteq[r]}(-1)^{r-|B|} J_B .
$$
For each induced type of size at most $r$, sum its counts with these signs. A subset meeting the classes indexed by $A$ contributes the sum of signs over $B\supseteq A$, zero unless $A=[r]$. Thus the sole nonzero count through order $r$ is $\prod_i x_i$ copies of type $J$.

Construct the extensions simultaneously by increasing $r=1,\ldots,s$. Counts of **connected** induced graphs add on disjoint unions. Suppose at the start of stage $r$ all current orders are at most $CN$. Initially $C=1$. For each connected $r$-vertex type $J$ choose a common target equal to the maximum of its current counts. Every deficit is a nonnegative integer at most $(CN)^r$.

Use the same lists for every input. For each connected type $J$ and each $j=0,\ldots,\lfloor\log_2(CN)\rfloor$, include $2^r-1$ identical lists with $x_1=\cdots=x_r=2^j$. Write the deficit of type $J$ in base $2^r$. The digit at position $j$ tells how many of these lists to select. The available positions suffice by the deficit bound. Append by disjoint union the positive terms of each selected list and the negative terms, taken with positive multiplicity, of each unselected list.

Relative to appending the negative terms of every list, this adds precisely the deficit to each connected count of size $r$ and leaves the smaller connected counts unchanged. The reference additions are common to all inputs. Thus after this stage every connected count through $r$ agrees. The total number of vertices added is at most
$$
 2^{\binom r2}(2^r-1)2^r r \sum_{j=0}^{\lfloor\log_2(CN)\rfloor}2^j
 \le 2^{\binom r2+2r+1}rCN .
$$
Consequently the order is at most $c_s N$ for a constant depending only on $s$. Each added piece is $r$-colorable, and all pieces across all stages are mutually disjoint with no edges between them. One can reuse the same $s$ colors throughout.

Connected counts suffice. For a disconnected pattern $J$ split it as the disjoint union of a component and the rest. Multiply their induced counts. Group the ordered pairs of subsets by the type of graph on their union. Overlaps contribute counts at smaller sizes. Disjoint pairs with some cross edge contribute counts at the same size with fewer components. Disjoint pairs without cross edges give the desired type with a fixed positive multiplicity. Induction on size and then component count recovers all deck entries. Order is common by the singleton count. Complementing back proves the theorem. $\square$

## 2. An alphabet with small short codes and a large long code

Write $\alpha_j(F)$ for the independence number of the strong power $F^{\boxtimes j}$ and $\Theta(F)=\sup_{j\ge1}\alpha_j(F)^{1/j}$. A code is independent when each two different words have some coordinate with distinct nonadjacent letters. We use $\alpha_0=1$. If we add a clique of arbitrary size to $F$, the new capacity is at most $\Theta(F)+1$. Indeed group codewords by the positions in that clique. The other positions must alone distinguish all words in each group, so the binomial theorem gives the bound at every length. This proves the capacity assertion in the completion theorem. The same counting gives
$$
 \alpha_j(F')\le(A+c)^j\quad(1\le j\le k)
$$
when $\alpha_j(F)\le A^j$ through $k$ and the added vertices are partitioned into $c$ cliques. Edges from those vertices to the rest are unrestricted.

We need the following input for each fixed $k\ge3$. For arbitrarily large orders $N$ there are graphs $F$ with
$$
 \max_{1\le j\le k}\alpha_j(F)^{1/j}\le N^{o(1)},\qquad
 \Theta(F)\ge N^{1/2-1/k}.
 \tag{1}
$$
Here and below the small exponent at fixed $k$ tends to zero as $N$ grows. We give details to specify the dependence on classical arithmetic.

Fix $d,Q\ge2$, set $D=2d-1$, $m=k+D$, and choose $D/(D+1)<a<1$. For each $k$-subset $S$ of $[m]$ use a different fixed prime $p_S$ and its least power $M_S$ at least $L^a$.

For every fixed $C$, once $L$ is sufficiently large, there is no nonzero integer polynomial $f$ of degree below $D$ and coefficient magnitudes at most $CL$ such that for every $i\in[m]$ some $S\ni i$ satisfies $M_S\mid f(i)$. Indeed if there were examples for unbounded $L$, pass to one fixed assignment of indices to sets. Each group $I_S$ of indices assigned to $S$ has size at most $k$. Deleting any group leaves enough evaluations to span the dual space by interpolation.

Choose a rational subspace of coefficient vectors of least dimension $t$ supporting such examples for unbounded $L$, and use a lattice basis for its integer points. Their coordinate vectors $z$ have maximum norm $O(L)$. If $r_S$ is the rank of the evaluation forms of $I_S$ restricted to this subspace, then $\sum_S r_S\ge t+1$, since deleting a positive-rank group leaves rank $t$. At $p_S$ use $r_S$ independent evaluations and complete to $t$ independent forms with coordinate projections. At infinity take the coordinates. The product of absolute values of these forms, using $|p|_p=p^{-1}$, is
$$
 O(L^{t-a(t+1)})<\|z\|_\infty^{-\epsilon}
$$
for some fixed $\epsilon>0$ and sufficiently large $L$. For $t=1$ this contradicts the product formula up to fixed nonzero factors. For $t\ge2$ Schlickewei's Subspace Theorem in the integer form of Yuri Bilu, *The Many Faces of the Subspace Theorem*, Theorem 2.3 (arXiv 0907.2098), puts the vectors in finitely many proper rational subspaces, contradicting minimality.

Take $m$ disjoint channels, each on words in $\{0,\ldots,B-1\}^L$ where $B=1+(Q-1)\sum_{h=0}^{d-1}m^h$. In channel $i$ join distinct words if the squared Euclidean distance $R$ is divisible by some $M_S$ with $i\in S$. For such $S$ the matrix indicating divisibility by $M=M_S$, diagonal included, has rank at most $\binom{L+2(M-1)}{2(M-1)}$ in characteristic $p_S$. Indeed its entries are the reductions of the integers $\binom{R+M-1}{M-1}$, as seen by taking the coefficient of $z^{M-1}$ in $(1+z)^{R+M-1}$ using $(1+z)^M=1+z^M$ in that field. The binomial is a rational polynomial of degree at most $2(M-1)$ in the first word for fixed second word. Count monomials and then reduce the integral matrix modulo the prime, which cannot raise rank by the minor criterion.

In any fixed channel sequence of length $j\le k$ take $S$ containing the channels. The tensor product of these matrices restricts to an identity on independent words in that sequence. The logarithm of every single rank is $O(L^a\log L)=o(L)$. There are at most $m^j$ sequences, proving the short bound for $N=mB^L$.

For length $m$ choose $L$ polynomials of degree below $d$ with coefficients in $\{0,\ldots,Q-1\}$. In channel $i$ send their evaluations at $i$. For distinct choices the sum of squares of corresponding polynomial differences is nonzero, of degree below $D$, with coefficients $O(L)$. The divisibility assertion therefore guarantees separation. The $Q^{dL}$ messages yield limiting lower exponent $(d/m)\log Q/\log B$, exceeding $1/2-1/k$ for $d$ then $Q$ sufficiently large. This proves (1).

## 3. Common answers even after arbitrary deletions

Here is the simultaneous result. For orders $n$ tending to infinity along a sequence there are families $\mathcal G_n$ of graphs on the same labeled vertex set, numbers $k=k(n)\to\infty$ and a common distinguished independent set $P$ of size $T=n^{o(1)}$ with these properties.

1. Each graph has diameter two. All have the same deck through $k$, even with membership in $P$ marked.
2. For each real $\gamma\in[0,1/2]$ one can choose $G_n\in\mathcal G_n$ with $\Theta(G_n)=n^{\gamma+o(1)}$. The smallest capacity in each family is exactly $T$.
3. Take any $1\le j\le k$ members, allowing repetition, and in each retain any induced subgraph $G_i[U_i]$ with $t_i=|P\cap U_i|\ge T/2$. For any auxiliary graph $K$ as specified below,
$$
 \alpha\left(K\boxtimes\mathop{\boxtimes}_{i=1}^j G_i[U_i]\right)
       =\alpha(K)\prod_{i=1}^j t_i .
 \tag{2}
$$
Every code of size **strictly greater** than this answer minus $T/4$ uses only the distinguished letters in the last $j$ coordinates. In particular the complete labeled lists of all these codes are independent of the family members chosen.

The allowance for $K$ is as follows. For every induced subgraph $D$ of $K$ require a fractional clique cover of weight at most $(1+\log n)\alpha(D)$. A fractional cover assigns nonnegative weights to cliques so that every vertex is covered to total weight at least one. This allows graphs of any order with every induced subgraph partitionable into $\alpha(D)$ cliques, in particular perfect graphs by the Weak Perfect Graph Theorem. All graphs of order at most $1+\log n$ qualify as well. The choices of deletions and auxiliary graph may depend on preceding replies.

**Construction.** Fix $k$ and take (1). To get many capacities, order the vertices of $F$ arbitrarily and keep its first $b$ vertices for each $1\le b\le N$, filling the other positions to order $N$ with universal vertices forming a clique. The capacities of the induced prefixes rise from one to at least $N^{1/2-1/k}$ in steps at most one, by the clique bound. Apply simultaneous completion with $s=k$ to these inputs. For the moment let $X$ denote any of the resulting graphs, possibly enlarged by joining a common additional clique of at most $N^2$ vertices. The marked set $P$ will be added separately.

For fixed $k$ the clique bound gives a common $A=N^{o(1)}$, $A\ge1$, with $\alpha_r(X)\le A^r$ through $k$, uniformly in the extra clique size. We can use $A$ at least the bound from (1) plus the maximum number of added cliques, including the filler and any extra clique. In particular for $b=1$ the whole of $X$ partitions into at most $A$ cliques. Put
$$
 T=\left\lceil 16 k A (1+4\log N)\right\rceil
$$
and join each $X$ to the same independent set $P$ of size $T$. Marked decks coincide by disjoint-union counting in the complements. The graphs have diameter two. For $b=1$ the capacity is $T$ since each clique in the partition can take one different vertex of $P$, and a clique partition of size $T$ bounds every code by $T^r$ in length $r$.

Without the optional extra clique, $\log n\sim\log N$ for fixed $k$. The increase in capacity from any induced prefix to its completed and joined graph is at most $A+T$ by adding the distinguished vertices one at a time. Take $k\to\infty$ and for each $k$ choose $N$ sufficiently large to have $\log_N(A+T)<1/k$ and $\log_N n<1+1/k$, with orders increasing. For $\gamma>0$ take the first prefix reaching $N^{\min(\gamma,1/2-1/k)}$, and for $\gamma=0$ take the smallest. This proves the capacity assertion simultaneously.

**Proof of (2).** All hidden factors on any $r$ coordinates have product independence at most $A^r$ even when different prefixes were used. Write $A=A_0+c$ where $A_0$ bounds the short roots in (1) and $c$ bounds the added clique count. For every coordinate fix a clique partition of the added part. Group words according to which coordinates are original letters and which added clique is used at every other coordinate. With $h$ original coordinates, the corresponding projections are independent in $F^{\boxtimes h}$ because the other coordinates cannot separate two words of that group. Summing gives $\sum_{h=0}^r\binom rh c^{r-h}A_0^h=A^r$. Deletions only restrict the available words.

Fix a tuple $z$ of retained distinguished letters. Count words of a code agreeing with $z$ wherever they use distinguished letters, with weight $\prod_{i\in I}t_i^{-1}$ if $I$ is the set of hidden positions. Each word is counted to total weight one over all $z$. At fixed $z$ the words with $I$ empty have $K$-letters forming an independent set $B$. If any mixed word is counted, its $K$-letter must be distinct and nonadjacent to every member of $B$ because the join prevents any separation from those pure words on the last $j$ coordinates. Let $D$ be the induced graph on all such letters. Thus $\alpha(D)\le\alpha(K)-|B|$, and this deficit is at least one in the mixed case.

For each fixed nonempty $I$ and each clique of $D$, at most $A^{|I|}$ compatible words have that support and $K$-letter in the clique, by the product bound. Summing with fractional cover weights bounds the total mixed weight for this $z$ by
$$
 (\alpha(K)-|B|)(1+\log n)\left((1+2A/T)^j-1\right)
 \le \tfrac12(\alpha(K)-|B|).
$$
Indeed $n\le N^4$ for large $N$ and $\exp(x)-1\le2x$ for $0\le x\le1$, applied at $2kA/T$. The total weight is therefore at most $\alpha(K)$ and falls short by at least $1/2$ whenever a mixed word is counted. Any one mixed word is counted at at least $T/2$ tuples $z$. This proves the deficit bound. Taking all distinguished tuples along with any maximum independent set of $K$ attains (2). Pure code membership can be checked solely from $K$ and the distinguished letters, proving the assertion about lists. $\square$

## 4. Oracle consequences

Give an observer the marked deck, the names in $P$, and all the operations in (2), including the near-optimal lists. In addition let the observer query individual adjacency bits. Randomly permute the labels outside $P$ uniformly before the experiment.

**Exact indistinguishability.** For any two family members, the distributions of any classical output after at most $\lfloor k/2\rfloor$ adaptive bit queries agree exactly. For quantum queries the same holds through $\lfloor k/4\rfloor$ queries. Both conclusions allow arbitrary interleaving with the preceding common operations, since for each request their answers are fixed functions independent of the hidden graph.

Indeed every monomial of degree at most $\lfloor k/2\rfloor$ in adjacency bits has the same expectation in both experiments. Its edges involve at most $k$ vertices and the induced law on these labels is fixed by the marked deck, by averaging over all orderings within each color. In the classical case a path indicator is a product of queried bits or their complements as in Fortnow's polynomial form argument. Sum over accepting paths, then average over the random seed. For a quantum algorithm in the usual bit oracle model, a query replaces each amplitude by a linear combination of two amplitudes with weights the queried bit and its complement. Starting from constant amplitudes this gives degree at most the number of queries. Fixed linear transformations preserve the bound. Squared moduli and summation over an output event at most double it. Intermediate measurements may be recorded coherently, or one may sum squared norms over unnormalized branches. The two expectations are equal by the same moment argument. This is the quantum polynomial method of Beals, Buhrman, Cleve, Mosca and de Wolf, *Quantum Lower Bounds by Polynomials*.

**A quantitative tradeoff.** For any fixed $0<\rho<1$ enlarge $X$ by the optional clique so that $n=\lceil N^{1/\rho}\rceil$, allowing the extra clique to exceed $N^2$ when needed. Replace $4\log N$ in $T$ by $(4+2/\rho)\log N$, which suffices in the weight proof. The graph before this extra clique and outside $P$ has order $M=N^{1+o(1)}=n^{\rho+o(1)}$ by the same diagonal choice. The two extreme graphs still have capacities $n^{o(1)}$ and at least $n^{\rho/2-o(1)}$. Distinguishing them with success at least $2/3$ on each requires
$$
 n^{2-2\rho-o(1)}\ \text{classical adjacency queries},\qquad
 n^{1-\rho-o(1)}\ \text{quantum adjacency queries}.
$$

Compare to a reference oracle with a complete graph outside $P$, keeping all common side information unchanged. A pair answer can differ only when both endpoints are in the uniformly hidden $M$-set. On the reference path each fixed pair has probability at most $p=(M/(n-T))^2$ of that event. A union bound on that path gives output variation at most $qp$ for $q$ classical queries against either graph. For quantum queries, at each step on the reference state, the expected squared norm on addresses inside the hidden pair set is at most $p$ for distinct endpoints. Diagonal pairs never differ. The norm of the query difference applied to that state is at most twice the norm on the differing addresses. By Cauchy–Schwarz and telescoping, using real queries after the differing step and reference queries before it, the expected final state distance is at most $2q\sqrt p$. Any measurement probability differs by at most twice the state distance by expanding the two quadratic forms. Comparing the two graphs via the reference proves the bounds.

Thus access to complete short-code data need not make even a coarse capacity comparison easy. The conclusions concern oracle access and growing finite graphs. They impose no complexity claim for a fully supplied adjacency matrix.

## 5. A small locating tuple can coexist with the gap

In *Reconstructing a graph from a small locating set and an unlabeled deck*, a tuple locates if the vertices outside it have pairwise distinct neighborhoods within it. The **three conclusions of Section 3**, and hence the exact indistinguishability in Section 4, hold along another sequence on which **every** member admits a locating tuple of size $n^{o(1)}$. The deck length tends to infinity. We make no claim that it reaches the larger reconstruction threshold associated with the tuple.

Fix $k\ge3$ and put $t=k$. In Section 3 take the base construction through length $kt$ in (1) and through deck size $kt$ in the completion theorem. Use no extra clique there. Let $Y_b$ be the completed graph before adjoining $P$, of common order $M$. All mixed products of at most $kt$ such graphs have independence number at most $A^r$ in length $r$ for a common $A=N^{o(1)}$, by the grouping proof of (2). Enlarge $A$ if necessary so that $Y_1$ partitions into at most $A$ cliques.

Replace $Y_b$ by its $t$th strong power and add a clique of $tM$ selectors indexed by $(i,v)$ with $1\le i\le t$ and $v\in V(Y_b)$. A selector is adjacent to a word exactly when that word has letter $v$ in position $i$. Finally join a distinguished independent set $P$ as before. The selectors together with $P$ locate the whole graph, since a word identifies all its letters by its neighbors among the selectors.

The new hidden parts have mixed independence bound $(A^t+1)^r$ for $r\le k$. Indeed group by selector positions, discard these clique coordinates and expand every remaining word into $t$ coordinates. The hidden part for $b=1$ has a clique partition of size at most $A^t+1$ by taking products of cliques. Use
$$
 T=\left\lceil16 k (A^t+1)(1+4t\log N)\right\rceil .
$$
For fixed $k$ and large $N$ this is subpolynomial in $N$, and $n=M^t+tM+T\le N^{4t}$. The weight proof applies verbatim, and the graph for $b=1$ has capacity $T$.

To see that the deck is common, count ordered tuples of at most $k$ distinct vertices in the new graph. First prescribe their kinds, the selector positions and any distinguished labels. All remaining choices are a list of at most $kt$ underlying vertices, allowing coincidences. Partition by their equality pattern and the labeled induced graph on the distinct entries. The common base deck determines each count by ordering the vertices of each card. These data decide distinctness of the new vertices and every adjacency, so all the desired counts agree.

For a finite graph $Y$, the capacity of its $t$th strong power equals $\Theta(Y)^t$. The upper bound is immediate and repeating a length-$j$ code $t$ times realizes its $t$th power in length $jt$. Thus before adding the selectors and $P$, capacities are exactly $\Theta(Y_b)^t$, and the total increase is at most $1+T$. For fixed $k$ we have $\log n\sim t\log N$. As in Section 3 take the first prefix reaching $N^{\min(\gamma,1/2-1/(kt))}$ for positive $\gamma$ and use $b=1$ for zero. Taking $N$ sufficiently large at each $k$ gives the desired exponents, while
$$
 \frac{\log(tM+T)}{\log n}=\frac1t+o(1)\longrightarrow0 .
$$
This proves the assertion. The locating tuple is an existence property. An observer given its full incidence matrix would also learn the coordinate labels of the words, which is additional information outside the stated oracle model.
