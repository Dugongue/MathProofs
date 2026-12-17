# A path certificate for evasiveness and the number of hard inputs

[ProofAtlas 368](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks if every nonconstant monotone graph property requires all edge queries in the worst case. We work with increasing properties by reversing the output if needed. A full input makes the algorithm inspect every pair. We count distinct labelled inputs. We can assume the algorithm never repeats a query and stops when the answer is determined.

## A family at every multiple of twice the scale

Take $s\ge2$, $t\ge1$ and $n=2st$. Suppose an increasing graph property satisfies both tests.

* It rejects every disjoint union of $t$ pairs of paths where the two orders in each pair sum to $2s$. A single vertex counts as a path.
* It accepts every graph with two disjoint connected sets of $s$ vertices and an edge between them.

Then **every decision tree** has at least

$$
\frac{n!}{(2t)!\,s^{2t}}
$$

full negative inputs with $n-2t$ edges and as many full positive inputs with one more edge. In particular the property is evasive. The two tests can leave other inputs arbitrary subject to monotonicity and invariance. For example, take the second test itself, or add an alternative of containing any graph of degree at least three from a chosen family, where degree here means maximum degree. One may also accept whenever a component has order at least $2s$. The star on $2s$ vertices illustrates the difference between the two connected sets test and the size test. For $n=12,s=3$ the bound gives 246400 inputs on each side.

The scale may grow with the input order. For $n=4s$ even the number of admissible properties is doubly exponential in a constant times $n^2$. On $2s-1$ vertices keep a fixed spanning star and choose half the possible leaf edges, rounding down. There are at least the central binomial coefficient for those edges divided by $(2s-1)!$ distinct isomorphism types. For $s\ge3$ all have degree at least three. Choose any subset as additional sufficient subgraphs. Testing a chosen type padded by isolates distinguishes it from every other type by connectivity and equal edge counts. This proves the count.

For context see [Miller on topological fixed points](https://arxiv.org/abs/1306.0110), [Jonsson on simplicial complexes of graphs](https://doi.org/10.1007/978-3-540-75859-4) and [eventual evasiveness of subgraph containment](https://hexagonmath.org/2612.02780v1). The method below uses explicit cycles and dual tests. It leaves arbitrary monotone properties open.

## General cut certificate

Let $2\le k<n$. Partition the edges of a path on $n$ vertices into $k-1$ nonempty groups. Delete one edge in each group in every possible way. Require that all resulting forests are negative. Choose one distinguished deletion and let $\lambda$ be the multiset of its $k$ component orders. Require that whenever one takes arbitrary disjoint trees of those orders covering the vertices and adds any one edge between distinct trees the result is positive.

Let $H$ count the deletion choices giving that same multiset. With $m_a$ the multiplicities of the parts put

$$
N=\frac{n!}{\prod_a (a!)^{m_a}m_a!},\qquad
R=\prod_a ((a-1)!)^{m_a}.
$$

**Theorem.** At least $\lceil NR/H\rceil$ full inputs occur on each side at edge counts $n-k$ and $n-k+1$ respectively.

### Counting full leaves by homology

Use augmented simplicial chains over the field of two elements, graded by face cardinality. The empty face is in degree zero and the void family has zero chains. Negative inputs form a simplicial complex. Its degree $r$ homology dimension bounds from below the number of full negative inputs of size $r$. Indeed a constant with variables remaining gives a simplex or void family, and with no variables the assertion is immediate. At the first query the chains on negatives omitting that variable form a subcomplex. The quotient is the chain complex of the branch including the variable, shifted up one. Exactness bounds the dimension by the two corresponding branch dimensions added together, proving the assertion by induction. Each full negative leaf has a distinct positive sibling because the final question is necessary.

### Cycles and dual tests

The sum of all the indicated negative forests is a cycle in degree $n-k$. Deleting an extra edge leaves two omissions in one group and the same face arises twice. Use any relabelling of the path to obtain another cycle.

For each set partition of the vertices of shape $\lambda$ order the vertices in each block starting with its least element. Define a test taking value one on forests formed by joining each noninitial vertex to exactly one earlier vertex of its own block, and zero elsewhere. This is a cocycle. Indeed a negative face one edge larger that contributes to its coboundary must extend a tested forest. A crossing edge is forbidden by hypothesis. An internal extra edge gives its later endpoint two choices of parent, with exactly two deletions contributing. These cancel.

For every set partition choose the $R$ paths obtained by writing the blocks in the distinguished order of lengths, breaking ties consistently, and within each block using each order starting with its least vertex. The distinguished deletions give the identity pairing with the $R$ tests of this partition. A path starting at the least element passes a test only when its successive vertices are in test order. No other deletion on that path gives the very same set partition, since each component is an interval and its boundaries determine the cuts.

Other deletions of shape $\lambda$ give at most $H-1$ other partitions **per path**. These can depend on the internal orders. To keep the rank bound, randomly order the $N$ partitions. Retain each individual cycle when its own partition comes before every other partition of its shape it can meet. Each survives with probability at least $1/H$. The expected number retained is at least $NR/H$, with no independence assumption. The resulting pairing with the corresponding tests is triangular with unit diagonal. This gives rank at least $\lceil NR/H\rceil$.

### Equal blocks

Divide the path into $t$ consecutive segments of $2s$ vertices. Each segment has its own group of all internal edges. Each intervening edge forms a singleton group. Cutting the middles gives the only deletion with all parts equal to $s$. The two tests at the start now imply the two hypotheses and $H=1$ gives the stated bound.

## Engine search

The [solver](evasion.py) treats increasing properties of component orders. Specify an ordered list of distinguished parts. Its sum gives the vertex count. A graph is positive if its largest component reaches the optional threshold or its component partition is obtained from an entry of the optional forbidden list by zero or more mergers. These rules are monotone under adding edges. The same certificate works if the property is changed while preserving both tests of the general theorem.

Number the path edges from one. Assign the distinguished cuts at the proper partial sums different group numbers from zero. Give each remaining edge a variable ranging over those group numbers. For every set of $k-1$ cuts producing a positive graph, forbid assignments giving those cuts all different numbers. Thus the constraints are exactly the required condition on all deletion choices. The Universal Engine finite-domain eliminator solves these constraints, checks its tables and supplies the groups. The program then counts the hits directly. The equal-block construction bypasses enumeration. An explicit groups list tests just that grouping. A false answer never asserts nonevasiveness. The general search can be exponential.

~~~python
import evasion
assert evasion.solve(dict(parts=[3]*4, threshold=6))["rank"] == 246400
p = dict(parts=[4,1,1,1,1,1], forbidden=[[5,1,1,1,1],[4,2,1,1,1],[3,2,2,2]])
assert evasion.solve(p)["rank"] >= 378
~~~

The latter case illustrates cancellation. Use one group of the first four edges and singleton groups thereafter. Exactly two cuts give the distinguished shape. The ordinary signed sum of all negative graphs vanishes. Indeed for a component of order $a$ the connected signed sum is $(-1)^{a-1}(a-1)!$ by taking the formal logarithm of the all-graphs exponential generating function $1+x$ at edge weight minus one. Summing the products over negative set partitions gives zero, as checked in [the tests](test_evasion.py). Prime-power evasiveness already applies at order nine. The additional conclusion here counts hard inputs in two specified layers. The tests also minimize the number of full negative inputs by branching on every available question on small instances.
