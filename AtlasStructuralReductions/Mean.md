# 309 · A sharp mean-error threshold for complementarity on cubic graphs

On a strongly connected orientation of a simple cubic graph put

$$
 x_v=\max\{0,1-\sum_{u\to v}x_u\}.
$$

Assume $I+A$ is a P-matrix, where $A_{vu}=1$ for an arc $u\to v$.
This means that every principal minor is strictly positive. The
solution is unique. Write $N$ for the number of vertices and
$\mu=N^{-1}\sum_v x_v$.

**Theorem.** For every fixed rational $0<\delta<1/12$, distinguishing
$$
 \mu\le 1/3+\delta\qquad\text{from}\qquad \mu\ge1/2-\delta
$$
on this promise class is polynomial-time equivalent to solving arbitrary
rational P-matrix linear complementarity. The reduction from search makes
at most one nonadaptive query per original coordinate. Conversely an
exact complementarity algorithm needs just one call to solve the gap
problem.

In particular the constant $5/12$ approximates every such mean within
$1/12$. **Improving that worst-case additive error by any fixed positive
amount is equivalent to the full search problem.** This gives a threshold
for the reduction, without assuming that the full problem is hard.
Recognition of the P-matrix promise on these cubic orientations is
coNP-complete. The polynomial bit time question for promised search
remains unresolved here.

Indeed, strong connectivity gives outdegree at most two. Summing
$1\le x_v+\sum_{u\to v}x_u$ yields $\mu\ge1/3$. Each edge has
$x_u+x_v\le1$, even when its head has value zero. Summing over edges
gives $\mu\le1/2$ by regularity. An estimator with error $c<1/12$
decides the gap at threshold $5/12$ by choosing $\delta<1/12-c$.
The exact solution of the graph problem is obtained with matrix $I+A$
and right hand side $-\mathbf1$.

## 1. Start with one support bit

Use the [sparse graph construction](Sparse.md), Sections 2–5. We include
the starting reduction for reproducibility. For a rational input $M,q$
clear denominators as there. On a P input its solution $z$ is represented
by principal signals $x_i=\zeta z_i$ with a common denominator at most
$F=2^K D$. This follows by solving on the positive support by Cramer's
rule. A coordinate is either zero or at least $1/F$.

Choose a queried coordinate and provide a copied output port before
its first tap, as in Section 6 of the appendix. Subtract the center
and repeatedly double with saturation until the multiplier is at
least $F$. The terminal value is $b=\mathbf1_{z_i>0}$. Signs,
subtraction and saturation use the feedforward gates of the appendix.
Finish with a pair of complements so that the terminal has no outgoing
arc. No observations of previously computed bits are required.
All the support bits identify a nonsingular principal system on the
positive coordinates. Solving it and setting the others to zero recovers
the full rational solution in polynomial bit time.

Choose the lengthening in Section 5 after adding the readout. Leave
the protected tap arcs and triangle feedback arcs intact. For every other
arc use a path with two fresh internal vertices. The short protected
edges form a matching, as the sending and receiving ports of each
tap are distinct and the triangle feedback ends are private. Readout
doublings can use private copies. Even if one omits a protected edge
designation on a feedforward wire, there is no feedback into the
principal computation.

Call this graph $G$ and write $n=|V(G)|$. It has maximum undirected
degree three and both directed degrees at most two. For every long path
mark its first internal vertex for an extra incoming arc and its second
for an extra outgoing arc. Mark every original source for an incoming
arc and every original sink for an outgoing arc. These marks respect
the degree bounds. Every vertex can be reached from an incoming mark
and can reach an outgoing mark. In fact a source or sink strongly
connected component with more than one vertex contains a cycle, hence
a long path, and a singleton component of either kind has its own mark.

## 2. A cubic circuit separating the two extreme densities

On bits a gate with one or two predecessors computes NOR. The following
six-vertex circuit has two input arcs carrying $(b,0)$ from indices
$-2,-1$. Its two output arcs leave vertices $4,5$.

| Vertex | Predecessors | Value |
| --- | --- | --- |
| 0 | $-1$ | 1 |
| 1 | 0 | 0 |
| 2 | $-2$ | $1-b$ |
| 3 | 1, 2 | $b$ |
| 4 | 1, 2 | $b$ |
| 5 | 0, 3 | 0 |

Every vertex has total degree three counting the ports. The output
is again $(b,0)$, and the sum is $2+b$. These two identities allow
arbitrarily many consecutive copies. The [synthesis check](Checks.md)
finds the table from the degree constraints, the signal invariant
and the two prescribed masses.

One branch starts from $b$ and forms $a=1-b$, then $c=1-a$ and
$d=\max(0,1-a-c)=0$. Feed $(c,d)$ to $L$ consecutive copies of the
circuit. Close the two outputs with a single NOR gate. Each of the three
initial gates and the final gate has degree three including ports.

Use the outgoing mark of the queried terminal to supply a binary tree
of splitters, each a gate with one incoming and two outgoing arcs.
Use $B=4^j$ branches with $j\ge1$ so the splitter depth is even.
After the branches use a balanced binary tree of two-input gates
to merge the outputs. Each branch has the same bit at its entrance.
Thus $6BL$ vertices already have mean $1/3$ or $1/2$ according to
the queried bit. Only the mean on these vertices matters.

## 3. Feedback without changing the answer or the promise

Merge the branch tree output and all other outgoing marks by a binary
tree of gates into one output $H$. If there is only one signal, use it
directly. Feed this into a chain of $T$ identical attenuators. An
attenuator with input $s$ has arcs $s\to a\to b'\to c'\to a$, and
the output is $c'$. Its actual solution is
$a=c'=(1-s)/2,\ b'=1-a$. Turn the last output into a zero signal.
Complement it, producing a signal of at least $1/2$, make two copies
by two disjoint pairs of complements, and take their NOR. Distribute
the zero to all incoming marks by a binary tree, using two successive
complements whenever splitting a signal into two. Use direct arcs
at the leaves. All gates have at least one predecessor and successor,
degree at most three, and each directed degree at most two.

At the intended solution the added inputs to $G$ are all zero. The
solution on $G$ therefore extends exactly. The graph is strongly
connected by the two reachability properties of the marks. Every
added gate lies on a directed route through this return network,
and the construction uses distinct vertices and no opposite arcs.

For a principal restriction use the **homogeneous** equations, with
omitted vertices transmitting zero. Cut the single arc out of $H$
into the first attenuator. The remaining restricted determinant is a
product of a principal determinant of $I+A_G$, factors one from
acyclic gates and factors one or two from the attenuators. This follows
by ordering the attenuators and distributing tree before $G$ and the
measuring circuits after $G$. It is strictly positive.

Supply a formal unit value on the cut input and measure the homogeneous
response $r$ at $H$, using zero if an endpoint is absent. Reconnecting
multiplies the restricted determinant by $1-r$. Indeed if the cut
matrix is $C$, the supplied input gives solution $-C^{-1}e_a$ and
reconnection adds $e_a e_H^T$ to $C$. The matrix determinant lemma
gives the claimed factor.

Each attenuator contributes gain $-1/2$ or zero. Any deleted vertex
breaks the entire input-output path. The distributing circuit can
amplify an absolute input by at most two, since the zero-generating
NOR has two branches and all further paths just copy. For a surviving
block in $G$, the right hand side therefore has entries at most
$2^{1-T}$ in absolute value. The determinant is a positive integer,
and the permutation bound on cofactors gives maximum output at most
$n!\,2^{1-T}$. An acyclic gate can at most double the maximum absolute
signal, even on a restriction. The depth from $G$ to $H$ is at most
$$
 D_* = 2\log_2 B +6L+4+n .
$$
This counts splitter and merger levels, one branch, and a final tree
with at most $n$ inputs. Consequently
$$
 |r|\le n!\,2^{1+D_*-T}<1
$$
when $T=3+D_*+n\lceil\log_2(n+1)\rceil$. All principal determinants
remain positive. Conversely a nonpositive principal minor of $G$
is still present by deleting all additions. Together with the
recognition argument in the appendix this also handles inputs outside
the search promise.

## 4. Removing all degree-two vertices

Replace any vertex having one predecessor and one successor by four
vertices $l,x,y,r$ with arcs
$$
 l\to x,\quad l\to y,\quad x\to y,\quad x\to r,\quad y\to r .
$$
Enter at $l$ and leave at $r$. All four vertices have degree three.
For actual input $s\in[0,1]$ the four values in order are
$(1-s,s,0,1-s)$. The original gate is simulated exactly.

In a principal restriction the internal matrix is triangular with unit
diagonal. If either end is missing the homogeneous transfer is zero.
With both ends present and at least one middle vertex present it
is $-1$, as the direct two-step paths and the longer path have
opposite signs. With neither middle vertex it is zero. Eliminating
the retained internal vertices therefore gives exactly the same
determinant as retaining or deleting the replaced gate. Both choices
are possible. Iteration establishes equivalence of the P promises.
Strong connectivity persists because every internal vertex lies
on an entry-to-exit path.

## 5. Precision and size

All $6BL$ measuring vertices are already cubic. The number of other
vertices after replacements is $O(n\log(n+1)+B+L)$, since every
replacement costs at most a factor four. Take $B$ the first power
of four at least $(n+2)^2$, and initially take $L=n+2$. Double
$L$ and quadruple $B$ together until the final fraction of vertices
outside the measuring circuits is at most $\delta$. Recompute $T$
each time using the displayed formula. Only a bounded number of
iterations depending on $\delta$ is needed, by the size estimate.
All coordinates belong to $[0,1]$, so these vertices shift the mean
by at most $\delta$. This proves the two promises, with polynomial
construction size and polynomial bit decoding.

The threshold is about **estimating one scalar**. It supplies no
polynomial algorithm for the unrestricted problem and no NP-hardness
claim for promised search.

## 6. Boolean postprocessing and a second source domain

The decision version can carry an arbitrary polynomial-size Boolean
circuit on the entire support, using **one** graph. Produce all the
threshold bits in the same sparse core. Attach a feedforward NOR
circuit with binary branching by pairs of complements and use its
last bit as the queried terminal. Inputs used twice at a gate can
be copied on distinct paths. Fixed bits can be generated by a source
and complements. The additional acyclic vertices have triangular
principal blocks, so the same construction and estimates apply after
updating $n$. Conversely the gap question itself is a one-solve
decision on a P-matrix, followed by a rational mean comparison.

In particular any deterministic polynomial-time binary decision
procedure using one exact P-LCP solution, with the instance computed
beforehand, reduces to this single mean gap under the same promises.
Given the support, solve the principal system exactly and run the
postprocessing. The common determinant bound gives polynomial bit
length throughout using exact polynomial-time elimination. Unrolling
the polynomial-time decoder gives the required Boolean circuit with
the original input fixed. The same argument handles a polynomial
list of nonadaptive solves by taking a block diagonal P-matrix.

For example [Haslebacher, Hoang and Skomra](https://arxiv.org/abs/2612.20560)
give a reduction from the alternating-walk problem ARRIVAL through
P-Lin-Bellman to P-LCP. Composing with the search reduction here
allows one to decide ARRIVAL using mean-gap decisions. The dependence
on their reduction is separate from the proof for P-LCP itself.
