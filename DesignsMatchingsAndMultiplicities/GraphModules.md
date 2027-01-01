# Comparing filtered graph multiplicities is equivalent to comparing clique counts

We address [Grochow and Urisman, Open Question 1.10](https://arxiv.org/pdf/2606.26244v2#page=10) by giving reductions in both directions. They concern decision problems, including when a separator could be specified compactly. In fact comparing just the standard representation suffices.

Use complex coefficients, simple undirected graphs and the action of $S_n$ by relabeling. Let $R_d$ be the Boolean polynomial space in adjacency entries of degree at most $d$, $I_d(G)$ the subspace vanishing on all relabelings of $G$, and $V_d(G)=R_d/I_d(G)$. All results also hold if $d$ bounds support degree, the number of vertices touched by each monomial. Opposite orientations can be identified and loops set to zero, since this equivariant quotient of the ambient space has a graph-independent kernel and preserves both bounds.

## 1. The comparisons

Consider two $k$-partite graphs with specified parts. A colorful clique chooses one vertex in each part. Let the comparison problem ask whether their numbers of colorful cliques **differ**, with parameter $k$. The following problems on two graphs $G,H$ of the same order, with parameter $d$, are each equivalent to this comparison under fixed-parameter nonadaptive oracle reductions.

1. Is there a separating module of degree at most $d$ vanishing on the orbit of $H$ but not on that of $G$?
2. Do the irreducible multiplicities in $V_d(G),V_d(H)$ differ?
3. Do just the multiplicities of $S^{(n-1,1)}$ in those modules differ?

A nonadaptive reduction here makes its list of queries before seeing any answers. It uses $f(d)n^{O(1)}$ time outside the oracle and query parameters bounded by a function of $d$, with computable functions. The result holds separately for support degree and ordinary degree. It also holds if question 2 or 3 asks for a difference at **any** cutoff up to $d$. Multiplicities in the vanishing spaces give the same comparisons with signs reversed. For question 1, the condition is exactly $I_d(H)\not\subseteq I_d(G)$ because a witnessing polynomial generates a separating module under relabeling.

The direction from colorful clique comparison is a **single many-one reduction** to all three problems simultaneously. Two inputs with equal counts yield identical vanishing spaces at every cutoff through $d$. Unequal counts give a strictly larger standard multiplicity on $G$ at $d$. The same conclusions hold for comparing colorful copies of any prescribed connected pattern $P$ on $k\ge2$ vertices with $e$ edges, using

$$
d=2e+13\quad\text{for ordinary degree},\qquad
d=3k+3\quad\text{for support degree}.
\tag{1}
$$

A colorful copy chooses a vertex in each part indexed by $V(P)$ and requires adjacency on every edge of $P$. In particular, all three decision problems are $\mathrm W[1]$-hard. Using [the completeness of clique](https://homepages.ecs.vuw.ac.nz/~downey/publications/1.pdf#page=27), the reduction is direct. Namely, take $k$ copies of the vertex set of an ordinary graph as the parts, joining vertices from distinct parts when their originals are adjacent. Compare against zero. In support degree any $f(d)n^{o(d)}$ algorithm for one of the three decisions would therefore give an $f'(k)n^{o(k)}$ algorithm for clique. For ordinary degree the linear transfer is in the number of pattern edges, so it gives the corresponding implication for sparse colorful patterns.

These are unconditional reductions. They do not rule out a sublinear exponent for ordinary degree. For example, the count-based upper approach can use [Nguyen, Theorem 1.2](https://hexagonmath.org/2611.00004v1) for an exponent $O(1+d/\sqrt{\log(d+2)})$ in ordinary degree, as explained in §6. The reductions distinguish fixed-parameter tractability from such an exponent improvement.

## 2. Isolating one connected count

Write $\operatorname{hom}(Q,X)$ for ordinary graph homomorphism counts. We use a finite version of the homomorphism matrix argument in [Curticapean, Dell and Marx, Lemma 3.3](https://arxiv.org/pdf/1705.01595#page=13).

Given a connected pattern $F$ with at least one edge, fix a bound $b$ on edges or vertices containing $F$ in the chosen range. Let $\mathcal L$ contain one representative of every nonempty connected simple graph in that range, including the single vertex. The matrix
$$
(\operatorname{hom}(Q,J))_{Q,J\in\mathcal L}
$$
is invertible over the rationals. Indeed factor each map through its image, using only image edges. Summing over image types gives the product of the matrix counting maps surjective on both vertices and edges, the diagonal matrix of reciprocal automorphism orders, and the matrix counting injective homomorphisms. Every image type remains in the list. The outer matrices are lower and upper triangular respectively in lexicographic order of vertex and edge counts, with nonzero diagonals. Hence there are integers $w_J$ and a positive integer $c$ satisfying
$$
\sum_J w_J\operatorname{hom}(Q,J)=c\,\mathbf 1_{Q\simeq F}
\qquad(Q\in\mathcal L).
\tag{2}
$$

Let $X,Y$ be two hosts partitioned into classes indexed by $V(F)$, with edges only between classes corresponding to edges of $F$. Write $X[S]$ for the union of the classes in $S$ with the induced edges. Consider the signed formal sum of graphs
$$
\sum_{J\in\mathcal L}\sum_{S\subseteq V(F)}
w_J(-1)^{|V(F)|-|S|}\big( X[S]\times J-Y[S]\times J\big).
\tag{3}
$$
The graph product uses ordered pairs of vertices, adjacent exactly when both coordinates are adjacent. Let $A$ be the disjoint union of the positive copies and $B$ that of the absolute negative copies. All coefficients and numbers of template graphs depend only on $F,b$.

For connected $Q$ the homomorphism count is additive on disjoint unions and multiplicative on these products. Equation (2) therefore makes the counts into $A,B$ equal for $Q\in\mathcal L$ except possibly $F$. In particular $|A|=|B|$. For $Q=F$, inclusion-exclusion on $S$ retains precisely maps hitting every class. Their class assignment is a bijective endomorphism of $F$, hence an automorphism. Thus
$$
\operatorname{hom}(F,A)-\operatorname{hom}(F,B)
=c|\operatorname{Aut}(F)|\,(\operatorname{col}(F,X)-\operatorname{col}(F,Y)),
\tag{4}
$$
where $\operatorname{col}$ counts colorful choices. Any common bound on the clique numbers of $X,Y$ holds for $A,B$ as projection of a clique into a factor is injective.

In the support version use $F=P$ and discard all host edges not required by the pattern classes. The host clique number is at most $k$. In the ordinary version subdivide each edge of $P$ once to get $F$. For each edge of $P$ its new host class consists of the allowed host edges across that pair of classes, each joined just to its two endpoints. Keep only the resulting incidence edges. This makes the hosts bipartite and preserves the colorful counts exactly, as the subdivision choices are forced. Use $b=2d$ in (2) in the selected measure, with $d$ from (1).

## 3. Comparing counts by a single rooted evaluation

Take $a=4$ in ordinary degree and $a=k+2$ in support degree. For a graph $Z$ define $C(Z)$ by adjoining a universal apex $z$ to $Z$ and attaching two copies of $K_a$ meeting only at $z$. Thus away from the apex the graph is the disjoint union of $Z$ and two copies of $K_{a-1}$. Put
$$
\begin{aligned}
G&=2C(A\sqcup B)\ \sqcup\ C(A\sqcup A)\ \sqcup\ C(B\sqcup B),\\
H&=4C(A\sqcup B),
\end{aligned}
\tag{5}
$$
where multiples denote disjoint copies. The orders agree. In every component in (5), $Z$ has clique number at most $a-2$. The only $a$-cliques are the two attached ones. Consequently, for the rooted graph consisting of two $K_a$ sharing just their root, its rooted injective count $J(v)$ at a vertex of either graph vanishes except at the four apices and has the same positive value there.

For a vertex $v$ let $T(v)$ count homomorphisms from $F$ with the image of one specified vertex adjacent to $v$. Equivalently add one new root joined to that specified vertex. For $v=z$ in $C(Z)$ the count is
$$
T(z)=\operatorname{hom}(F,Z)+\text{a common constant}
\tag{6}
$$
across the three choices of $Z$. Indeed the maps avoiding the apex land in one component off the apex by connectedness. Those going to the two attached cliques give a common term. If the preimage of the apex is nonempty, it is an independent set avoiding the specified vertex. After prescribing that set, count arbitrary homomorphisms of the remaining graph into $Z\sqcup 2K_{a-1}$. Every remaining component has fewer vertices and fewer edges than $F$, since $F$ is connected with an edge. Each such component has the same count in $A$ and $B$ by (2)–(3), so its count in $Z$ is common. Multiplication over components proves (6).

Write $t_0$ for $T$ at an apex of $C(A\sqcup B)$. The rooted expression
$$
J(v)\big(T(v)-t_0\big)
\tag{7}
$$
vanishes throughout $H$, but is nonzero somewhere in $G$ if the colorful counts differ, by (4) and (6). It is a polynomial in the adjacency variables with one label fixed. For ordinary degree it uses at most $12$ edges in the two cliques and $2e+1$ in the second factor. For support degree the two factors together touch at most $1+2(a-1)+k=3k+3$ vertices. These are precisely the budgets in (1).

## 4. Why the multiplicity must change

An individual witness such as (7) need not generally force a rank difference. Here the common components in (5) ensure it does.

For a graph $L$ on $n$ vertices, the fixed space $V_d(L)^{S_{n-1}}$ for the stabilizer of one label has dimension equal to the rank of the following matrix. Its columns are vertices of $L$. Its rows are rooted injective counts of connected simple patterns within the selected budget, including the constant from a single root. Indeed fix label $1$ and average a polynomial representative over the permutations fixing it. Evaluation on relabelings gives a function of the vertex sent to label $1$. Averaged monomials give scalar multiples of rooted injective counts, possibly with unrooted components, adding an isolated root if absent. Conversely each such count is realized by a sum of monomials. An isolated root contributes no monomial support.

To remove an unrooted component, multiply the rooted count for the rest by the total injective count of this component. Subtract all terms where the two injections share some labels. Grouping by the exact partial identification of the two vertex sets gives rooted injective counts on strictly fewer vertices. The pattern with the unrooted component disjoint is what remains. This induction preserves the budget since identification and simplification cannot increase edge count or the number of incident vertices. It proves the rank assertion.

All columns of this matrix for $H$ already occur for $G$, because each rooted connected count only sees the component of the root. When (7) witnesses a difference, it gives a common linear combination of the connected rows on these two graphs. In detail, its two factors are rooted tests joined at the root. Expanding by exact coincidences gives rooted injective counts of connected quotients with graph-independent coefficients, and the constant $t_0$ is the same scalar on both sides. Hence a linear functional zero on every column of $H$ is nonzero on a column of $G$, proving a strict rank increase.

The permutation module on vertices is the sum of the trivial and standard representations. The trivial multiplicity in each $V_d$ is one since the relabeling orbit is transitive and constants occur. Frobenius reciprocity now gives a strict increase of the standard multiplicity.

Conversely suppose the colorful counts agree. Then $A$ and $B$ agree on **all** connected counts through budget $2d$ by (2)–(4). The apex preimage argument of §3, now for any connected test and without a specified vertex, shows that all three component types in (5) agree through that budget. So do $G,H$, first on connected homomorphism counts and then on all counts by multiplication. Injective counts agree by inversion on the equality partitions of vertices, which again preserves both budgets.

In particular the relabeling averages of all products of two admissible monomials agree. Such an average is the injective count of their union divided by the number of injections of its support, after merging repeated edges. Thus the two evaluation Gram matrices agree. Their kernels are the vanishing spaces by the sum of absolute squares over all relabelings. The same argument applies to every smaller cutoff. This proves the claimed many-one reduction, with construction size and time bounded by a function of the pattern times a polynomial in the host size.

The reduction can even require both outputs to be connected of diameter two. Complement both graphs in (5). They are disjoint unions of four nonempty components before complementation. Within each old component, pairs have a common neighbor outside it in the complement. Substituting $1-x_{ij}$ for every off-diagonal variable is an equivariant involution preserving both filtrations, so simultaneous complementation preserves all comparisons above.

## 5. Nonadaptive reduction to equality tests on counts

We give the converse to make the comparison between the two problems precise. The point is that exact numerical graph counts are unnecessary as oracle answers. All queries can be formulated as equality tests.

Let $l=\min(n,2d)$ in ordinary degree or $\min(n,d)$ in support degree. For each partition $\lambda\vdash n$ with $n-\lambda_1\le l$, let $Y_\lambda$ permute the labels independently in blocks of sizes $\lambda_i$. Every constituent of the ambient polynomial space has a shape in this list. Indeed the orbit span of a monomial is a quotient of the permutation representation on injections of its at most $l$ vertices. When $l<n$, its pointwise stabilizer contains a conjugate of $S_{n-l}$, and the assertion follows by Young’s rule. Moreover
$$
\dim V^{Y_\lambda}=\sum_{\mu\unrhd\lambda}K_{\mu\lambda}\operatorname{mult}_\mu(V)
$$
for every $S_n$-module $V$, by the same rule and reciprocity. The list is closed upwards under dominance and the Kostka diagonal is one. The number of shapes depends at most on $d$, and the Kostka numbers can be obtained in fixed-parameter time by filling at most $l$ boxes after the $\lambda_1$ ones, necessarily at the start of the top row.

For a fixed $Y_\lambda$ take the spanning family of invariant polynomials $b_P$ summing a monomial over injections of its support respecting assigned block colors. These are orbit sums up to scalar. Include the empty monomial. The number of patterns is bounded by a function of $d$, since at most $l$ vertices and $l+1$ colors are used. For each graph $L$ take the matrix
$$
M_L(P,Q)=\frac1{n!}\sum_{\sigma\in S_n} b_P(\sigma L)b_Q(\sigma L).
$$
Its rank is $\dim V_d(L)^{Y_\lambda}$, by averaging preimages and using the Gram kernel. Inversion gives the desired multiplicities. To test separation from $H$ to $G$, compare the rank of $M_H$ with that of the vertical stack of $M_H,M_G$. An increase for any subgroup is exactly a witness on that fixed space. If separation holds, the image of $I_d(H)$ in $V_d(G)$ contains some listed irreducible and thus has a nonzero fixed vector for the corresponding subgroup. Averaging a preimage lifts this vector to $I_d(H)^{Y_\lambda}$. Thus the rank tests also suffice for question 1.

We explain the count comparisons for all these ranks. Write $(x)_a=x(x-1)\cdots(x-a+1)$ and $h=\min(n,2l)$. Multiply the matrices by $(n)_h$. In an entry enumerate the possible exact partial identifications of the two supports consistent with their colors. Let $U$ be the resulting union graph, with $s_i$ vertices in color $i$ and $s$ vertices in total. Discard cases violating capacities. The summand is
$$
(n-s)_{h-s}\left(\prod_i(\lambda_i)_{s_i}\right)\operatorname{inj}(U,L).
\tag{8}
$$
Indeed the product counts the labeled realizations of the identification, each equally likely to map under a random permutation to any of the $(n)_s$ injections. The same scaling is used on both halves of a stack.

Test every square minor for zero. Each determinant expansion gives a difference of two sums of products of terms (8), with a number of summands and factors bounded by a function of $d$. Each term has a direct colorful clique interpretation.

* An injection count uses one part per pattern vertex with domain $V(L)$, requiring distinct values across parts and adjacency on pattern edges.
* A falling factorial $(x)_a$ uses $a$ parts with domain $[x]$ requiring distinct values.
* For independent factors, join all vertices across different factors to realize multiplication. For addition, pad each summand with singleton parts joined to everything in that summand until all have a common number of parts, at least two. Then use disjoint union, identifying the names of corresponding parts. A colorful clique cannot mix summands. An empty sum is represented by a graph with no edges.

Empty products contribute one. Each graph has at most a function of $d$ times $n+1$ vertices. Thus zero testing takes one comparison of colorful clique counts per minor. All queries are determined in advance, including any smaller cutoffs desired. The answers suffice even to recover the complete numerical multiplicity profiles, since the ranks are the largest sizes of nonzero minors. This proves the converse and, by composition, fixed-parameter reductions in both directions between existence of separators and existence of multiplicity obstructions.

## 6. Quantitative distinction

The reverse reduction above is for fixed-parameter equivalence. Expanding determinants can increase the query parameter substantially. One can instead use numerical counts directly to obtain compact outputs, as follows.

In ordinary degree, the lists of patterns and identifications in §5 have size $2^{O(d\log(d+2))}$. Each injection count needed in (8) reduces by equality-partition inversion to ordinary homomorphism counts of patterns with at most $2d$ edges. Replace each vertex by one variable per incidence, linked along a path by equality constraints, and impose adjacency between the two incidences of each edge. After setting aside isolated vertices, this has at most $4d$ variables, maximum constraint degree three, domain size $n$, and explicit binary tables. Thus the [bounded-degree table theorem of Nguyen](https://hexagonmath.org/2611.00004v1) gives the total ordinary-degree bound
$$
2^{O(d\log(d+2))} n^{O(1+d/\sqrt{\log(d+2)})}.
$$
Here small numbers of variables can be handled directly. Enumeration of all equality partitions fits the parameter factor. For the ranks and kernels use exact linear algebra in place of minor enumeration. Entries (8) and the sums have $O(d\log(n+d+2))$ bits, and elimination with minor bounds uses time polynomial in the matrix dimensions and input bit lengths. A rational witness for failed kernel inclusion gives a separating module by the orbit span of the indicated combination of pattern sums. This describes a generator compactly, without expanding an entire spanning list.

Consequently the hardness here already applies to decision with no expanded output requirement, while the numerical count method gives an ordinary-degree upper bound with a sublinear exponent. The support-degree transfer in (1) uses a different budget and does not convert this upper bound to the same exponent in support degree.
