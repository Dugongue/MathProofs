# Lattice parity, cancellation and Eulerian edge editing

Write $A$ for membership of bounded lattice-point parity in $\mathsf{UP}$. We use the [lattice parity reduction](../ParitySymmetryAndInterpolation/Lattice.md), which gives

$$
A\quad\Longleftrightarrow\quad\oplus\mathsf P=\mathsf{UP}.
$$

Briefly, on bounded inputs a polynomial bit bound on integer points follows from the vertex determinant bounds. Boundedness can be checked by linear programming. In the reverse direction, take the Boolean circuit for a polynomial-time witness predicate, require Boolean inputs and wires by integer coordinates in $[0,1]$, and require output 1. A NOT gate has $z=1-x$, and an AND gate has $z\le x,y$ and $z\ge x+y-1$. Each accepting input has exactly one extension. This gives a bounded polytope preserving the witness count.

## A cancellation criterion

**Theorem.** $A$ holds exactly when every polynomial-time witness relation $R(x,w)$ with polynomial fixed witness width admits the following two polynomial-time operations.

* A verifier for labels $a$ accepts exactly one polynomially bounded label for every valid $w$, and none for invalid $w$.
* On the resulting labeled witnesses $(w,a)$ a deterministic map is an involution with at most one fixed point for each $x$.

A fixed point is an unambiguous certificate for odd cardinality, since the remaining orbits have size two. This proves sufficiency.

For necessity, parity is closed under complement by adding one accepting branch. Under $A$ every parity query therefore has a unique certificate for its correct signed answer. Pair the valid leaves of the binary witness tree recursively. Each child leaves one unpaired leaf if its count is odd, and none otherwise. When both children leave one, pair the two. At the root leave any surviving leaf fixed.

Given a valid leaf, go up as long as the sibling subtree is even. At the first odd sibling descend into it, taking at each step the unique odd child, until reaching the partner. If no odd sibling occurred, the starting leaf is fixed. Each test is a parity query on completions of a prefix. This computes the involution with polynomially many adaptive queries.

Use a fixed deterministic query order. Label $w$ by its partner $v$ and the complete uniquely certified transcripts for the computations from $w$ to $v$ and from $v$ to $w$, in that order. The verifier replays both computations. The involution exchanges endpoints and swaps transcripts. Both maps use fixed encodings and polynomial time, and a fixed leaf has identical transcripts. This proves the criterion.

## A complete optimization problem

A succinct graph is given by a circuit on two $m$-bit vertex names. Evaluate on the lexicographically ordered pair of distinct names and use no loops. Write $E_{\rm edit}$ for the minimum number of unordered pairs whose adjacency must be toggled to make every vertex degree even. Connectivity is irrelevant to the target condition.

**Theorem.** $E_{\rm edit}$ is complete for $\#\mathsf P^{\oplus\mathsf P}$ under parsimonious polynomial-time reductions. Moreover, the following are equivalent.

1. $A$ holds.
2. $\#\mathsf P^{\oplus\mathsf P}=\#\mathsf P$.
3. $E_{\rm edit}\in\#\mathsf P$.
4. Some $\#\mathsf P$ function gives the minimum number of trails partitioning all edges on every connected succinct graph having an odd-degree vertex.

For the last item, a trail does not repeat edges. No condition is placed on the extension off the stated domain.

### Normal form

Every function in $\#\mathsf P^{\oplus\mathsf P}$ has the form

$$
f(x)=\#\{y : \#\{w : R(x,y,w)\}\equiv 1\pmod 2\}
$$

for a polynomial-time predicate and polynomial fixed widths. Include in $y$ the outer branch choices and all claimed oracle answers, with forced zero padding and deterministic replay. For each claimed yes, use the oracle's number of accepting paths. For a no, use that count plus one. Multiply the factors by guessing all the indicated witnesses independently in sequence. On a syntactically correct accepting transcript the product is odd precisely when all answers are correct. Reject other transcripts. There is exactly one correct transcript per original accepting branch. The converse follows by one parity query.

Under $A$, replacing each signed answer by its unique certificate preserves every accepting branch count. Conversely the characteristic function of any parity language belongs to the oracle counting class, and a Boolean-valued $\#\mathsf P$ function gives a $\mathsf{UP}$ verifier. This proves the first equivalence.

### Membership and the reduction

If there are $2h$ odd-degree vertices then $E_{\rm edit}=h$. A toggle touches only two vertices, and pairing the odd vertices attains the bound. One can count $h$ by guessing an odd vertex of even rank among odd vertices, with ranks starting at one. Both conditions are parity tests. The parity of the rank through $v$ is the parity of the number of ordered incidences $(u,z)$ with $u\le v$ and $uz$ an edge. This proves membership.

For the reduction start with one hub $g$. For each $y$ create vertices $s_y,t_y$. Join $g$ to $s_y$ by two internally disjoint paths of length two and do the same from $s_y$ to $t_y$. For every $(y,w)$ create three private vertices $a,b,c$ and edges forming the path $s_y,a,b,c$. Finish with the edge from $c$ to $t_y$ if $R(x,y,w)$ holds, and to $s_y$ otherwise.

The only possible odd vertices are $s_y,t_y$, and both are odd precisely when $y$ is counted. Indeed a failed test adds a cycle while a successful test changes both endpoint parities. Thus $E_{\rm edit}=f(x)$.

All names can be indexed by consecutive intervals for the indicated types, using the binary widths of $y,w$. Choose a power of two at least eight larger than the required vertex count. Fill the surplus by attaching cycles of length four or six at $g$, adding three or five vertices at a time. Every surplus at least eight is $3a+5b$ with $a,b\ge0$, by choosing $b\in\{0,1,2\}$ modulo three. Interval arithmetic and the single predicate $R$ suffice to decide adjacency in polynomial time in the original input length, hence to produce the circuit. The graph is simple, connected and bipartite. This proves completeness and the third equivalence.

### Trails

In a connected graph with $2h>0$ odd vertices the minimum trail count is $h$. Every odd vertex must occur as an endpoint. Adding a new vertex joined once to each odd vertex, taking an Euler tour and cutting at the new vertex attains the bound. This proves the forward implication for trails.

Conversely take the construction with just one outer index $y$ and an arbitrary inner witness predicate. Add two new leaves adjacent to $g$ before padding. The minimum trail count is now one or two, according as the witness count is even or odd. If the extension in item 4 exists, guessing two distinct accepting paths in strictly increasing order gives a unique certificate exactly in the second case. Thus the optimization statement recovers the unrestricted lattice assertion.
