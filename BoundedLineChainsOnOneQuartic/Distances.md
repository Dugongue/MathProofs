# Exact line distances for projective group actions

The smooth quartic construction in *A smooth Fano quartic with undecidable line chains and direct conics* works for **every** finite symmetric list $H$ of invertible rational linear transformations on a vector space $V$, with the identity included. The rest of that construction depends only on the representation and these generators.

For rational projective points $[v],[w]\in\mathbb P(V)$, write $d_H(v,w)$ for their shortest generator distance, taking infinity if their orbits differ. Put $p(v)$ on the left Veronese of the quartic by using $x^0=r(v)$ and $s=1$ as in that construction. Let $d_X$ denote shortest rational line-chain length, counting each line as one step.

**Proposition.** The exact formula is

$$
 d_X(p(v),p(w))=4\left\lceil\frac{d_H(v,w)}2\right\rceil
$$

with the usual convention for infinity.

## The graph of states

Use symbols $A_0(u), A_1(u), B_h(u)$ with $u\in\mathbb P(W)(\mathbb Q)$, where $W=V\otimes V$. The only edges are

$$
 A_0(u)\ \text{---}\ B_h(u)\ \text{---}\ A_1(T_h u).
$$

At any rational point on a rational line of the quartic, form the set of symbols obtained by taking the projective direction of each nonzero state block $x^0,x^1,y_h$ with its corresponding label. The set is nonempty by the splitting proof. For any one line, all symbols appearing on it are among the symbols of its two coordinate endpoints, and every $A$-symbol of this line is adjacent to every $B$-symbol of this line, by the equations $L=0$.

We need a lower bound that counts lines even when successive lines meet at an interior point. Call a point pure if it has only one of $x,y$ nonzero. For a point with both nonzero, every line through it has exactly the same two sets of endpoint symbols. Indeed the projections to the two blocks recover the projective directions of both endpoints, even when the roles of $s,t$ are exchanged. Consequently a consecutive run of lines whose internal junctions all have both blocks nonzero has constant sets of endpoint symbols.

Split a chain between marked points at its pure junctions. In each resulting run, if the two bounding pure points are on opposite sides, any choice of a symbol at each of them gives one graph edge. If they are on the same side, their sets of symbols are identical. Starting at the first marked symbol, keep the same symbol in this latter case, and choose any allowed next symbol in the former case. The final mark has just one symbol. Thus a $k$-line chain gives a graph walk of length at most $k$.

## Computing the distance

A shortest graph walk between two $A_0$ vertices alternates between $A_0$ and $A_1$ every two steps. Otherwise it immediately retraces an edge at a $B$ vertex. Each such two-step move acts by one generator or its inverse. The number of moves is even, and on the Veronese the original projective action is recovered faithfully. Hence the graph distance is bounded below by twice the smallest even integer at least $d_H(v,w)$.

Conversely, if $d_H(v,w)$ is finite, take a shortest generator word and pad it by the identity if its length is odd. For each two-step move from $A_0$ use its designated generator, and from $A_1$ use the inverse generator to traverse the edges backwards. The intermediate directions remain on the Veronese, so unit-norm representatives exist over $\mathbb Q$. Every edge is realized by a rational line between the corresponding pure points with zero auxiliary coordinates. This gives the required upper bound.

For the group used in the quartic construction, testing $d_X\le k$ on the marked Veronese is therefore a finite search, uniformly in $k$. For fixed $k$ it takes polynomial time in the binary length of the rational coordinates. Yet testing $d_X<\infty$ is computably enumerable complete, and no total computable function bounds the finite distances in terms of those coordinate lengths.
