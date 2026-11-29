# Hamiltonian-cycle circuits from acyclic path segments

Let \(G=(V,E)\) be a directed graph on \(n\ge1\) vertices, with an independent variable \(X_e\) for each permitted arc. Write \(\operatorname{HC}_G\) for the sum of arc monomials of its directed Hamiltonian cycles, with each cycle counted once. Let \(F\subseteq V\) be a nonempty directed feedback vertex set of size \(k\), and let \(D=V\setminus F\), \(d=|D|\). Suppose \(W\subseteq D\) has size \(a\) and satisfies the following condition.

> Every length-\(n\) closed walk visiting each vertex of \(F\cup W\) exactly once visits every vertex exactly once.

Visits count the tail of each step. The condition tests only the indicated walks in the given host.

**Theorem.** Given \(G,F,W\) satisfying this condition, there is a uniform division-free circuit construction for \(\operatorname{HC}_G\) over every field. Its arithmetic size is

\[
O\!\left(k|E|(d+1)2^a+
k^2(a+1)^2(d+1)^2\,2^{k+a}+1\right).
\]

In particular \(k+a=O(\log n)\) suffices for polynomial size. Under \(P=NP\), the pair \(F,W\) can be found in polynomial time on any family admitting such a pair under a fixed logarithmic size bound.

## A direct compiler and validator without acyclicity

More generally, let \(S\) be any nonempty set of \(q\) vertices such that every length-\(n\) closed walk visiting each member of \(S\) exactly once is Hamiltonian. Fix \(s_0\in S\). At each step \(0,\ldots,n\), keep a weighted walk sum for each current vertex and subset of marked vertices already used as tails. Start at \(s_0\) with the empty subset and unit weight. Every arc transition marks its tail if the tail is in \(S\), discards a transition that repeats a mark, and multiplies by the arc variable. Take the final entry at \(s_0\) with every mark used. The hypotheses give exactly the Hamiltonian walks rooted at \(s_0\), one per Hamiltonian cycle. This yields \(O(n|E|2^q+1)\) arithmetic gates over every field.

For validation, for each \(v\notin S\) run the recurrence over Boolean existence states with a three-state counter recording \(0,1,\) or at least \(2\) uses of \(v\) as a tail. A violation exists exactly when some run ends at \(s_0\) with every mark used and the counter at least \(2\). A non-Hamiltonian length-\(n\) closed walk has a repeated vertex, and one under test has no repeated marked vertex. A violating walk can be rotated to the fixed root because it visits \(s_0\) exactly once. This costs \(O(n^2(n+|E|)2^q)\) table operations with polynomial bit overhead. For a fixed logarithmic budget, searching for \(S\) with a prescribed encoding prefix is in NP. Under \(P=NP\), recover the set bit by bit.

## Eliminate the acyclic part

Work over the coefficient algebra

\[
R=K[X][z,(y_v)_{v\in W}]\big/\left(z^{d+1},(y_v^2)_{v\in W}\right).
\]

For \(s,t\in F\), let \(B_{st}\) be the sum of weights of nonempty paths from \(s\) to \(t\) with every interior vertex in \(D\). If \(s=t\), the word “path” allows the endpoints to coincide. Every interior sequence in \(D\) is simple. Multiply the arc weights \(X_e\), and on visiting each interior vertex put a factor \(z\), with an additional factor \(y_v\) if that vertex belongs to \(W\).

For fixed \(s\), initialize the sum at every \(v\in D\) with the term for \(s\to v\) if that arc exists. Process \(D\) in topological order. Send the current sum at \(u\) along each arc \(u\to v\) in \(D\) with the arc and arrival-vertex factors. Send it along arcs \(u\to t\) into \(F\) with the arc factor alone. Include direct arcs \(s\to t\) separately in \(B_{st}\). Each update is a sum and multiplication by a monomial with one arc variable. In a coefficient representation with basis \(z^j y_S\), \(0\le j\le d,\ S\subseteq W\), this costs \(O(k|E|(d+1)2^a)\) scalar gates for all origins. Zero coefficients and direct arc variables can be inserted as inputs.

## Connect the feedback vertices in one cycle

Fix one start \(s_0\in F\). Apply the Held–Karp subset recurrence to the terminal matrix \(B\) over \(R\), using sums of products. The empty path starts at \(s_0\) with weight one. A state records the visited terminal subset and its last terminal. Append any unvisited terminal using the corresponding \(B_{st}\). Once all terminals have been visited, sum the last-to-start products. For \(k=1\) the result is \(B_{s_0s_0}\). This uses \(O(k^2 2^k)\) operations in \(R\). [Held–Karp](https://doi.org/10.1137/0110015)

The result enumerates concatenations of the acyclic segments for closed walks in \(G\) which visit every terminal once, anchored at \(s_0\). The coefficient of \(z^d\prod_{v\in W}y_v\) selects precisely those of total length \(n\) which also visit every marked vertex once. The hypothesis forces every selected walk to be Hamiltonian. Conversely each Hamiltonian cycle has a unique rotation starting at \(s_0\) and a unique segmentation by its successive terminals. Its two markers therefore contribute exactly the requested coefficient, with its arc monomial appearing once.

Truncation discards only terms with too many interior visits, and the square-zero relations discard terms repeating a marked vertex. All marker exponents are nonnegative, so such terms cannot contribute to the selected coefficient later. Coefficient extraction means reading the corresponding scalar output wire.

Multiplication of the marker-indexed arrays is disjoint subset convolution over \(K[X][z]/(z^{d+1})\). The ranked zeta transform, multiplication by total rank, and Möbius inversion use \(O((a+1)^2 2^a)\) operations over that ring. For the inversion, the term for index \(S\) and total rank \(|S|\) requires a union equal to \(S\) and a sum of sizes equal to \(|S|\), so precisely the disjoint pairs survive. A multiplication of degree-truncated \(z\)-polynomials costs \(O((d+1)^2)\) scalar gates by ordinary convolution. This gives the displayed circuit size and uses only ring operations. [Björklund–Husfeldt–Kaski–Koivisto](https://doi.org/10.1145/1250790.1250801)

## Checking the condition and finding the sets

There is a direct reachability condition. For \(v\in D\), let \(L(v)\subseteq F\) be the set of possible sources of a segment reaching \(v\) and \(R(v)\subseteq F\) its possible targets. Both are found by acyclic reachability with no internal vertices of \(F\). For \(k>1\), mark every vertex for which there are pairs \((s,t),(s',t')\in L(v)\times R(v)\) with \(s\ne t\), \(s'\ne t'\), distinct sources, and distinct targets. One may omit a pair of opposite transitions when \(k>2\), since these cannot both lie in a cyclic ordering of all the terminals. For \(k=1\) no marking is needed.

To justify this test, a repetition in \(D\) must occur in two distinct segments, since each individual segment is a path in an acyclic graph. Their sources and their targets are distinct because each terminal occurs once in the terminal cycle. With the stated choice of markers, this repetition contradicts visiting every marked vertex once. A length-\(n\) walk with no repetitions already covers \(V\).

For the feedback setting use \(S=F\cup W\) in the direct validity test. With a fixed logarithmic total budget, a prescribed-prefix query for \(F,W\) is therefore in NP, using additionally a deterministic acyclicity test. This permits search under \(P=NP\) even when the reachability test supplies more marks than the budget.

## A family with a short circuit and a long determinant-partition expression

For each \(k\ge2\), give every terminal \(s_i\) a private room of \(L=2^k\) acyclic vertices, labeled in order. Put all forward arcs within each room, give \(s_i\) an arc only to its own first room vertex, and give the last vertex of each room arcs to every terminal. There are no other arcs.

The room interiors are reachable from only one terminal as segments, so \(W=\varnothing\) works. The total vertex count is \(N=k(L+1)\), and the circuit has size polynomial in \(N\) because \(2^k=L\). The underlying undirected room contains a clique of size \(L\), so the host's undirected treewidth is at least \(L-1\).

Each cycle cover must traverse all vertices of each room in their full increasing order. Any skipped room vertex has no other terminal source and cannot occur in a cycle confined to the acyclic remainder. The only free choices are the exit arcs, which give a permutation of the \(k\) terminals. Thus the host has \((k-1)!\) Hamiltonian cycles, and every partition of the terminal set occurs as a cycle partition of a cover after replacing each terminal by its entire room and that terminal.

For the determinant-partition dictionary on the full host, a partition splitting a terminal and its room across different blocks gives a zero term, since no supported cycle cover refines it. The remaining partitions are in bijection with the partitions of the terminals. On these columns and their realized rows the coefficient comparison is the zeta matrix of the partition lattice. In characteristic zero its uniquely required coefficients are all nonzero. Indeed for a column of \(j\) blocks the coefficient, before the common Hamiltonian sign, is \((-1)^{j-1}(j-1)!\), by partition-lattice Möbius inversion. The dictionary needs the Bell number \(B_k\) of terms. Along even \(k\), pairing the first half of the terminals bijectively with the second already gives \((k/2)!\) partitions, which is superpolynomial in \(N\). The path compiler therefore gives polynomial circuits on this family even though its characteristic-zero determinant-partition expression needs superpolynomially many terms. [Lin–Sturmfels, Proposition 4](https://arxiv.org/abs/0812.0601)

A cyclic variant keeps the same terminals and entry and exit arcs. Inside each room keep only consecutive forward arcs and add every backward arc. Any segment between terminals has at least \(L+1\) steps, since it must reach the last room vertex from the first and advances at most one per interior step. Hence every length-\(N\) walk visiting all \(k\) terminals exactly once takes the unique shortest segment in each room and is Hamiltonian. The terminal set \(S\) suffices for the direct compiler. In any supported cycle cover its terminal-containing cycles already consume all vertices by the same length bound. The cycle-cover partitions and the characteristic-zero dictionary size stay the same. The disjoint directed two-cycles on consecutive pairs give directed feedback vertex number at least \(k\lfloor L/2\rfloor\).

## Scope

Decomposition into acyclic segments and the subset recurrence are standard tools. The additional condition is the limited set of visit constraints needed to enforce coverage and disjointness, together with its reachability criterion and exact symbolic implementation. The feedback vertex set size alone does not supply that condition. Directed Hamiltonicity parameterized by feedback vertex set size is W[1]-hard. The compiler is a written sufficient theorem for the quantified host families, with no inference about unrestricted Hamiltonicity from \(P=NP\). [Jacob, Włodarczyk and Zehavi](https://arxiv.org/abs/2308.06145)
