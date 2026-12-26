# Polynomial-delay enumeration of least common standard multiples

We answer the enumeration question in [Grochow and Natarajan, Section 9.1, after Open Question 9.2](https://arxiv.org/pdf/2510.11212#page=94) for the generic leading algebra of bideterminants.

**Theorem 1.** Given any nonempty finite list of standard bitableaux of an $n\times m$ matrix, one can enumerate all their divisibility-minimal common standard multiples in $A^{\rm bd}_{\rm gen}$ without repetition, with polynomial delay and polynomial space. The bounds are polynomial in $n+m$ and the total input size, including the time to first output and from last output to termination. The result also holds when row multiplicities are given and returned in binary.

For two bitableaux of degree polynomial in $n$ in a square matrix this gives the requested polynomial delay in $n$. Exponentially many outputs are possible, even for a single tableau row. The algorithm uses a tree on the outputs. Each parent is obtained by decreasing a uniquely determined set of counts. To enumerate children we solve an extension problem for subsets by trying only one extra vertex at a time.

## 1. The potential model

In the generic leading algebra the product merges the two row multisets at every row of each tableau and sorts each union. This is the rule in [Grochow and Natarajan, Theorem 7.12(II), attributed to Désarménien](https://arxiv.org/pdf/2510.11212#page=76). We draw minors as columns, so that standard means rows weakly increasing and columns strictly increasing. A common standard multiple is least in the sense used here when no distinct common standard multiple divides it.

Take $h=\min(n,m)$ for positive matrix sizes. For each of the two tableaux introduce the counts $z_{r,a}$ in row $r$ through label $a$, including all zero rows up to $h$. The label range is $0,\ldots,n$ on the first side and $0,\ldots,m$ on the second. Identify all counts at label zero with an anchor $o$ of value 0. Identify final counts of matching rows on the two sides. The conditions are precisely
$$
 z_{r,a-1}\le z_{r,a},\qquad
 z_{r+1,a}\le z_{r,a-1}
 \tag{1}
$$
where indices exist and $a\ge1$. Indeed each lower entry through $a$ needs a strictly smaller entry above it. Conversely apply the inequality at the label of each lower entry in the sorted lists. This also forces the shape inequalities. Taking successive differences recovers the two tableaux. Equation (1) thus realizes the monoid as integral potentials on a directed graph, with an arc from the smaller side to the larger side of each inequality. Products add potentials.

The anchor reaches all vertices by the horizontal arcs. Every vertex reaches the common final count in row one, by moving to a row end, then moving up one row by the second inequality and right again, as often as needed.

For input potentials $f^i$ write
$$
 \ell_{uv}=\max_i(f^i_v-f^i_u)
$$
on each arc. A potential $z$ with $z_o=0$ is a common multiple precisely if
$$
 z_v-z_u\ge\ell_{uv}\quad\text{on each arc }u\to v .
 \tag{2}
$$
This checks all the quotients $z-f^i$ by (1), including strict column inequalities in the sorted residuals. A feasible potential is minimal precisely when subtracting any nonzero anchored integral potential nondecreasing on the original arcs violates (2).

For an example of output size, take $x_{11}^n,x_{12}^n$ in a square matrix with $n\ge2$. Their one-row common multiples with second tableau $1^n2^n$ and first tableau consisting of $n$ copies of 1 and any $n$ additional labels, sorted, are all minimal. Both quotients exist and the second tableau already requires degree at least $2n$. This gives $\binom{2n-1}{n}$ outputs.

## 2. The enumeration theorem on graphs

**Theorem 2.** Let a finite digraph have an anchor $o$ reaching every vertex and a vertex $t$ reachable from every vertex. Give the arcs nonnegative binary integer lengths $\ell$. All minimal integral solutions of (2) with $z_o=0$, for the preceding notion of minimality, can be enumerated with polynomial space and polynomial delay in the bit size of the graph with lengths.

Positive-length cycles give infeasibility, and zero-length cycles can be contracted since solutions and decrements must be constant on them. We work on the resulting acyclic graph $G=(V,E)$ with $N=|V|$ and maximum length $L$ (zero if there are no arcs). For a feasible $z$, let $T_z$ be the tight arcs, those with equality in (2). Write $G_z$ for $G$ with the reverse of each tight arc added.

**Minimality test.** A feasible $z$ is minimal exactly when $t$ reaches $o$ in $G_z$.

Indeed an allowable decrement $d$ must satisfy
$$
 0\le d_v-d_u\le z_v-z_u-\ell_{uv},\qquad d_o=0 .
$$
Thus it is nondecreasing on $G_z$. If $t$ reaches $o$, the graph is strongly connected and $d$ is zero. Otherwise the indicator of all vertices reachable from $t$ in $G_z$ gives a legal nonzero decrement. Each original arc where the indicator increases must have at least one unit of slack.

Every minimal $z$ satisfies $0\le z_v\le(N-1)L$, by taking a simple path from $v$ to $o$ in $G_z$. A forward step never decreases the value and a reversed tight step decreases it by at most $L$. This gives finite search and polynomial-bit coordinates.

### The parent

Call a vertex active at $z$ if reachable from $o$ using only forward tight arcs, and let $D_z$ be the set of all other vertices. The longest path values from $o$ are feasible, all active and minimal. They are the only all-active solution, since feasibility bounds each value below by the longest path distance and a tight path attains the bound.

For any other minimal $z$ define
$$
 y=z-\mathbf1_{D_z}.
 \tag{3}
$$
This is feasible, since no tight arc enters $D_z$ from outside. It is also minimal. Outside $D_z$ every vertex still has its reversed tight path to $o$. From any vertex in $D_z$ follow a path in $G_z$ until first leaving $D_z$. The internal steps remain allowed in $G_y$, and the exit must be an original forward step since no tight arc enters $D_z$. This proves the claim. The sum of values decreases at every parent step. Hence (3) defines a rooted tree of the minimal solutions.

### The possible children

Fix a minimal solution $y$ and a subset $D$ of vertices. Put $z=y+\mathbf1_D$. Then $z$ is a child with $D_z=D$ exactly under the following conditions.

1. $D$ is nonempty, contains $D_y$, and omits $o$.
2. $D$ is forward closed under $T_y$.
3. $z$ is minimal.

Necessity of forward closure follows from feasibility of $z$. Every active vertex at $z$ has a forward tight path outside $D_z$, preserved at its parent, so $D_y\subseteq D_z$. Conversely the first two conditions ensure feasibility. Every vertex outside $D$ was active at $y$, and its tight path avoided $D$ by forward closure. Such paths persist, and no tight arc at $z$ enters $D$ from outside, since differences on entering arcs increased. Thus $D_z=D$.

### Extending a partial choice

Given vertices required in $D$ and vertices required out, add $D_y$ to the required set $I$ and $o$ to the forbidden set $O$. For every $v\in V$ form
$$
 D(v)=V\setminus\{u\mid u\text{ can reach a vertex of }O\cup\{v\}
                 \text{ using }T_y\}.
$$
Paths of length zero are allowed. This is the greatest forward closed subset avoiding $O$ and $v$. Test the three child conditions for each $D(v)$ containing $I$. A passing test certifies extendibility.

To prove completeness, suppose some child set $D$ meets the requirements. If $t\notin D$, try $v=t$. Then $D(t)$ contains $D$, is nonempty and meets the first two conditions. Since $t$ lies outside, it is active at the resulting solution, proving minimality.

Otherwise take a path from $t$ to $o$ in $G_z$, $z=y+\mathbf1_D$. Let $v$ be the first vertex outside $D$ on this path. The exit step is an original forward step because no tight arc enters $D$ in $z$. Now $D(v)$ contains $D$, so the internal part of this path persists for $y+\mathbf1_{D(v)}$. All its vertices increase together from $y$, preserving all tight differences there. The exit step still works and $v$ is active, giving a reversed tight path to $o$. Thus this choice passes. This proves a polynomial-time extension test by graph searches alone.

### Delay and space

Order the vertices and use the resulting lexicographic order on the indicator words of child sets. The first child is found by choosing the first feasible bit successively with the extension test. The child after a given one is found by trying to change a zero to a one from right to left while keeping the earlier prefix, completing the first extendible such prefix greedily. These routines also detect absence of a first or next child in polynomial time.

Use depth-first traversal by [reverse search, in the sense of Avis and Fukuda](https://cgm.cs.mcgill.ca/~avis/doc/rsold/rsorigins.html). Store the current node, depth parity, and whether we have just entered it or returned from a child. On a return, (3) computes the parent and the indicator word of the child just completed. This suffices for finding the next child. There is no stack proportional to depth.

Output even-depth vertices on entry and odd-depth vertices on exit, the root having depth zero. To check delay, an unprinted entry at odd depth leads to an even entry or to its own exit. An unprinted exit at even depth leads to a return to an odd parent, which either starts another even child or exits itself. Thus only a bounded number of edge traversals can occur between outputs or after the last output. Each costs polynomial time and space, even when binary lengths allow exponentially deep trees. This proves Theorem 2.

Applying the graph theorem to (1) proves Theorem 1. There are $O(h(n+m))$ vertices and arcs. In the ordinary explicit input model $L$ is at most the total input degree, so the coordinate bound also allows expanding each output explicitly in polynomial time. In binary multiplicity form it suffices to return the successive differences.

**Extension.** The same algorithm works if the contracted graph has any fixed number of sinks. Require each sink to reach $o$ in $G_z$, which is equivalent to strong connectivity since every vertex reaches a sink. The parent proof is unchanged. For the extension test try one forbidden vertex per sink simultaneously, using the sink itself when outside $D$ and the first exit head otherwise. Enlarging $D$ as far as all these exclusions allow preserves all of the chosen internal paths and all their exits. For a fixed number of sinks the number of tuples remains polynomial.
