# Counting perfect matchings and Hamiltonian cycles by monotone projections

**Theorem.** Both lower bounds in [Grochow, Open Question 5.2](https://arxiv.org/pdf/1510.08417#page=9) hold, even for monotone affine projections. Suppose a permanent of order $m$ with entries affine linear in the target variables and all coefficients nonnegative real numbers agrees on the Boolean cube with either of the following polynomials.

- The undirected perfect matching polynomial on the complete graph on $2n$ vertices.
- The directed Hamiltonian cycle polynomial on $n$ vertices.

Then $m=2^{\Omega(n)}$. There is no bound on individual exponents after substitution. Any strictly positive reweighting of the target monomials is allowed. The hypothesis requires exact counts on bit inputs. It leaves [Question 5.1](https://arxiv.org/pdf/1510.08417#page=9) on Boolean existence separate.

A monomial using an edge repeatedly records multiplicity in its exponent vector, while evaluation on bits sees only presence. We recover presence by an affine function on the source matching polytope, using the mutually exclusive choices at each target vertex.

## 1. A coloring lemma for bipartite perfect matchings

Let $G$ be a bipartite multigraph with equally large parts, admitting a perfect matching. Delete edges belonging to no perfect matching. Each remaining edge $e$ has a finite nonempty set of allowed marks, consisting of colors and possibly a blank. For **every** perfect matching and **every** choice of one allowed mark on each of its edges, assume the set of distinct nonblank colors has cardinality one. Multiple occurrences of that color are allowed. Assume at least three different colors occur over all choices and matchings.

Give each edge an arbitrary probability distribution on its allowed marks, permitting zero probabilities. In each matching sample the marks independently. The resulting color has a probability vector $h(M)$.

**Lemma.** There is an affine map $H$ on edge incidence vectors such that $h(M)=H(\mathbf 1_M)$ for every perfect matching $M$.

We prove this by induction on the number of vertices. Distributions make the induction closed under contraction. The application requires only deterministic marks.

### When disjoint edges are compatible

Suppose any two edges with disjoint endpoints occur together in some perfect matching. Group parallel edges into classes with the same endpoints. Call a class active if it allows a nonblank color on some copy. Disjoint active classes must each allow exactly one nonblank color across all their copies, the same for both classes.

If all active classes share a vertex, every matching picks one edge there. Its mark cannot be blank, since all other selected edges are necessarily blank. Thus summing the distributions of the edges at that vertex times their indicators works.

If each active class has only one nonblank color, choose three classes of different colors. They meet pairwise and therefore form a star with three distinct leaves by bipartiteness. Every other active class meets at least two of these, so contains the center. This gives the preceding case.

Otherwise take a class with endpoints $u,v$ allowing at least two nonblank colors. Every other active class touches $u$ or $v$. Unless we are in the star case, there are active classes on both sides. Each active class at $u$ other than $uv$ is disjoint from each active class at $v$ other than $uv$. They must therefore all have the same single nonblank color $c$. The output is $c$ unless a copy of $uv$ is used, and then it is distributed according to that copy alone. This gives an affine formula using the indicators of those copies.

### Decomposition

If the graph is disconnected, every component admits a perfect matching and choices in distinct components can be combined arbitrarily. Only one component can have any active class. Otherwise compatibility across components forces all active colors to be identical. Apply induction to that component.

Now suppose the graph is connected with part size $m$, and two disjoint edges cannot be extended together to a perfect matching. After deleting their endpoints, Hall's theorem supplies a nonempty set $U$ of remaining left vertices with fewer than $|U|$ remaining neighbors. In the original graph its neighborhood $V$ has size at most $|U|+1$. Equality $|V|=|U|$ is impossible since then no edge from outside $U$ into $V$ can belong to a perfect matching, contradicting connectedness after the deletion of unused edges. Hence $|V|=|U|+1$, with $1\le|U|\le m-2$.

Every matching uses exactly one crossing edge from the left vertices outside $U$ into $V$. Form two smaller graphs.

- Keep $U,V$ and replace the outside left vertices by one new left vertex with the crossing edges.
- Keep the two complements and replace $V$ by one new right vertex with the crossing edges.

Retain crossing edge identities, including parallel copies. Each side is balanced and smaller, and every edge is allowed in some perfect matching. An original perfect matching is exactly a pair of side matchings choosing the same crossing edge $e$. Subject to this condition the two matchings are independent choices.

### Reassembling the affine functions

Fix $e$. There are three independent sources of marks, namely $e$ itself and the two internal matchings after discarding $e$. Each internal choice with marks yields either a single color or blank, since it can be completed. Any triple of possible outcomes at these three sources is allowed and yields exactly one common nonblank color.

If a source can supply two different colors, both the others must always be blank. Otherwise the final color for this $e$ is constant, since distinct nonblank colors from different sources would conflict. In particular, writing $h_e(P,Q)$ for the expected vector for side matchings $P,Q$ through $e$, this function is constant or depends on only one of the two matchings. For fixed reference matchings $P_e,Q_e$ through $e$ we have

$$
h_e(P,Q)=h_e(P,Q_e)+h_e(P_e,Q)-h_e(P_e,Q_e).
\tag{1}
$$

To apply induction to the first side, give each crossing edge $e$ the allowed marks obtained by combining its old mark with those of **any** opposite internal matching through $e$. Use blank if all those marks are blank. Give it the particular distribution obtained from its original distribution and the reference opposite internal matching $Q_e$, sampled independently. Internal edges retain their original marks and distributions.

Every permitted marking of a side matching now comes from an original marking, and conversely every original marking gives one on that side. In particular the full set of at least three colors is retained even if the reference distributions omit some of them. The induction hypothesis gives a single affine formula on this side for $h_e(P,Q_e)$ simultaneously for all $e$. Apply the symmetric construction on the other side to $h_e(P_e,Q)$. Both side incidence vectors are restrictions of the original incidence vector. The correction term in (1) equals the sum over crossing edges of their indicators times the fixed vectors $h_e(P_e,Q_e)$. This proves the lemma.

The three-color threshold is necessary for this lemma. In $K_{3,3}$ color the two diagonal positions of the upper left two-by-two square red and the other two blue. Leave all else blank. Each permutation hits just one distinct color. The three even permutations sum to the same incidence vector as the three odd ones, but the numbers of red outcomes differ. Indeed the identity alone is red among the even permutations, while both transpositions moving the third label are red among the odd ones.

## 2. From counts to a polytope projection

Expand each positive summand of an affine entry as a separate parallel edge between the corresponding row and column. A positive constant gives an unlabelled edge, and a positive multiple of a variable gives an edge labelled by that variable. Write $G$ for the resulting bipartite multigraph after deleting unused edges. There are at most $m^2(1+s)$ edges for $s$ target variables by collecting equal labels in each entry.

Every perfect matching contributes a monomial with strictly positive coefficient. On the Boolean cube its squarefree reduction uses exactly the set of labels on that matching. The multilinear representative of any function on the cube is unique, by triangular evaluation on subsets. Since the target is multilinear and there is no cancellation, **each** source matching has label set equal to a target perfect matching or Hamiltonian cycle, respectively, and every target object occurs.

For a fixed target vertex retain as colors only the labels incident to it in the undirected case, or leaving it in the directed case, making every other mark blank. Each source matching now sees exactly one distinct color. Every possible incident edge or outgoing arc occurs somewhere. There are at least three colors for all sufficiently large $n$. The lemma gives every such presence indicator as an affine function of the incidence vector in $G$. Repeat for each vertex, retaining one formula per target coordinate. This defines a simultaneous affine map onto the desired incidence vectors, with no requirement that the formulas themselves have nonnegative coefficients.

Taking convex hulls gives an affine projection from the bipartite perfect matching polytope of $G$ onto the target polytope. The former needs at most $m^2(1+s)$ inequalities, by nonnegativity and the equations giving degree one at each vertex. Indeed Hall's theorem yields a perfect matching on the positive entries of each fractional solution, and subtracting its minimum selected entry and rescaling gives a convex decomposition by induction. The argument permits parallel edges.

The target polytopes have extension complexity $2^{\Omega(n)}$ by [Rothvoss, Theorem 1 and Corollary 2](https://arxiv.org/abs/1311.2369). For directed cycles one may forget orientation by summing the opposite arc coordinates to project onto the undirected traveling salesman polytope. With $s=O(n^2)$ this forces $m=2^{\Omega(n)}$. The same proof needs only that the multilinear representative have exactly the indicated support. Merely accepting positive inputs would permit extra monomials with larger supports and would lose the unique-color hypothesis.
