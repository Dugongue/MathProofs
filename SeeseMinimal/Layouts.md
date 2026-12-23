# A finite local test without stability

**Theorem.** For each $k\ge 0$ there is a computable $m=m(k)$ with the following property. Suppose a graph class contains induced witnesses of unbounded clique-width such that every induced subgraph of at most $m$ vertices of each witness has linear rank-width at most $k$. Then the ambient class MSO-transduces every nonempty finite simple graph. In particular its ordinary vertex-set MSO theory is undecidable.

The bound on the small subgraphs refers to the minimum, over linear orders, of the maximum binary adjacency rank across a prefix cut. No common order is required. We allow finite copying and finitely many unary parameters in transductions. The [stable argument](Linear.md) uses an exclusion of half-graphs. Here we instead construct orders on the sets that distinguish pairs. The auxiliary linear layout in the proof is never supplied to an MSO formula.

## A finite list of order tests

Put $b=2^{2k}$ and $c=b^2$. Write $\Delta(x,y)$ for the symmetric difference of open neighborhoods. The following finite menu operates on a domain $W$ with a named subset $U$, testing the set $S=U\cap\Delta(x,y)$.

* Choose at most $2k+\binom b2$ point parameters in $W$. Partition $S$ by adjacency vectors to them. Order the vectors lexicographically, or by any fixed order.
* Within each part choose one further point $a$ of $W$, separately for each vector. For distinct $s,t$ in that part, declare $s$ earlier than $t$ when there are at least $2b+1$ distinct $z\in W$ such that
$$
 E(s,z)=E(a,z)\ne E(t,z).
$$
* Accept only if the combined comparison is a strict total order of $S$.

These are first-order tests, including the order axioms. Unused parameters may be omitted. The choice of points is existential, and any valid order suffices. The threshold is fixed. No input order occurs in the tests.

## Impossibility of an infinite sequence

Suppose an infinite graph on $V=\bigcup_{i\ge0}V_i$ with $V_0\subseteq V_1\subseteq\cdots$ satisfies the following conditions.

1. $V_0$ has at least two points, and every finite induced subgraph has linear rank-width at most $k$.
2. For every $i$ and distinct $x,y\in V_i$, infinitely many members of $V_{i+1}$ distinguish $x,y$.
3. For each such pair the menu fails with $U=V_{i+1}$ and $W=V_{i+2}$.

Choose a total order on $V$ in which every finite adjacency rectangle whose rows precede its columns has rank at most $k$. This follows by compactness for the order comparisons. Forbid each separated nonsingular rectangle of size $k+1$ and impose the linear order axioms. Every finite subsystem is satisfied by a layout on the vertices involved. This applies also to uncountable $V$.

As in the [infinite order lemma](Linear.md), classes of points at finite order distance are convex and have size at most $b$. For clarity, on any finite sample in one class there are at most $2^k$ different adjacency vectors toward points strictly before the sample and at most $2^k$ toward points strictly after it. A repeated pair of vectors would leave only finitely many distinguishers, since the interval spanned by the sample is finite. The bounds on vectors follow from the rank bounds on finite rectangles, since any finite list of distinct vectors can be separated on finitely many coordinates.

Choose lists $L,R$ with all of $L$ before all of $R$, of maximum common size $r$ giving a nonsingular adjacency matrix $M=E[L,R]$ with an infinite open gap $I$ between the lists. The empty lists and whole order are allowed. For $s<t$ in different finite-distance classes in $I$, adjoining $s$ as row and $t$ as column leaves an infinite gap. By maximality and elimination,
$$
 E(s,t)=E[s,R]M^{-1}E[L,t].
$$
For $r=0$ the value is zero. Thus adjacency between different classes is determined by the endpoint labels $(E[s,R],E[L,s])$ in order. The rule need not be symmetric in the labels.

Refine each label by the full neighborhood outside $I$. There are at most $b$ different exterior patterns by the two rank bounds at the ends of $I$. Choose at most $\binom b2$ exterior points distinguishing them, one per pair. Thus the refined labels, at most $c$ in number, are exactly the types on the menu's first point list, using also $L,R$.

The quotient of $I$ by finite distance is infinite and dense because every class is finite. Choose a nonempty open interval of this quotient minimizing the number of refined labels present. Every label there occurs in every nonempty open subinterval. Take one anchor of each such label in a left subinterval. Farther to the right in the chosen interval take $x<y$ in different classes of a single refined label. All points of $\Delta(x,y)$ are in $I$ and in classes between those of $x,y$ inclusive. Indeed exterior patterns agree, and beyond these classes inside $I$ the ordered label rule gives agreement. Thus every distinguisher belongs to a label with a chosen anchor strictly to the left of its class.

Take $i$ large enough to include all these finitely many parameters and $x,y$ in $V_i$. Put $U=V_{i+1}$ and $W=V_{i+2}$. Consider two different members $s,t$ of $S$ with the same refined label. They cannot be in the same finite-distance class, since then they agree off that class and have only finitely many distinguishers. Suppose $s<t$. Off the two endpoint classes all distinguishers lie strictly between them by equal exterior patterns and the ordered label rule. At every such distinguisher $z$, the anchor $a$ of their label satisfies $E(a,z)=E(s,z)$ by the same rule. Infinitely many distinguishers belong to $W$ by condition 2 applied at $i+1$. At most $2b$ points can give the opposite comparison. Consequently the menu reproduces the original order within each part, and concatenating the parts gives a linear order. This contradicts condition 3.

## A uniform finite bound

For each positive integer $n$ consider a finite first-order theory with predicates for $V_0,\ldots,V_n$ in an undirected simple graph. Impose nesting, at least two initial vertices, and forbid every induced graph on at most $n$ vertices with linear rank-width greater than $k$. For $0\le i\le n-2$ impose failure of the menu for distinct $x,y\in V_i$ with $U=V_{i+1}$ and $W=V_{i+2}$, relativizing **all** menu quantifiers and point choices to $W$. Require at least $n$ distinguishers in $V_{i+1}$ for those pairs. The theories increase with $n$.

Some theory is inconsistent even allowing infinite models. Otherwise compactness gives a model of their union. Restrict to the union of the named levels. This preserves all the conditions by relativization and heredity of the forbidden-graph tests. The resulting infinite graph contradicts the preceding argument. For fixed $k$ the finite theories are computable by exhaustive checks of permutations and binary ranks. Dovetail first-order contradiction proofs from them. By completeness this halts, furnishing an inconsistent index $m\ge 2$. This effectivity claim supplies no useful estimate on the running time.

## Applying the bound

In a witness $G$ passing the small-subgraph test at this $m$, start with $V_m=V_{m-1}=V(G)$. Construct $V_i$ for $i=m-2,\ldots,0$ from the two levels already chosen. On $V_{i+1}$ join distinct pairs with fewer than $m$ distinguishers there or for which the menu succeeds using $U=V_{i+1}$ and $W=V_{i+2}$. Keep one arbitrary representative of each connected component as $V_i$. Every two retained vertices are nonadjacent in this auxiliary graph. If two or more survive at level zero this realizes the inconsistent finite theory. Hence at most one survives.

At each step the joined pairs provide the checks of [the principal reduction](Critical.md). A two-element support is orderable. Its image under adjacency on $V_{i+1}$ is the set of distinguishers there, either of bounded size or orderable by the menu. Parameters for each comparison can be guessed and checked locally, using the named superset $V_{i+2}$ in the ambient graph. For parity one can alternate two bits along the selected positions in a verified order. The resulting common kernel consists of vectors constant on components, so the chosen representatives are an information set. If the ambient class were nonuniversal, unbounded rank-width would persist at each of the fixed number of steps. This contradicts the final size bound. Unbounded clique-width and unbounded rank-width are equivalent by the inequalities of Oum and Seymour.

**Consequence for the minimal search.** In [the recurrence theorem](Minimal.md) the eventual pattern class must have unbounded linear rank-width, even in the antichain branch where it has bounded rank-width. Otherwise for its bound $k$ the finitely many forbidden small tests through size $m(k)$ disappear on a common tail, contradicting this theorem. A general rank-decomposition tree does not give a linear layout of the required width. This is where the present argument stops.
