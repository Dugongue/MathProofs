# Rank selection need not preserve UMEL-shellability

The answer to [Coron, Ferroni and Li, Question 7.3](https://arxiv.org/pdf/2511.13819v3#page=32) is **no**. There are examples in rank four, the minimum possible rank. We use a path of atoms with alternating numbers of shared coatoms. The point is to realize this obstruction after deleting just one rank from a poset with a monotonic rank-uniform EL-labeling.

For related rank-three obstructions and atom insertion see [Hadi Al Aithan, §§5–6](https://arxiv.org/pdf/2609.30323#page=11). We give the details of the ordering criterion we need, including the case of ties.

## An ordering criterion

Use finite bounded graded posets. In an EL-labeling each interval has a unique maximal chain with weakly increasing labels, and that chain is lexicographically first. At each element order the distinct outgoing labels increasingly. The width at index $i$ is the multiplicity of the $i$th label, zero beyond the list. The descent count of an edge is the number of distinct labels leaving its upper endpoint strictly below the edge label. A UMEL-labeling requires widths to depend only on rank and index. Descent counts must depend only on the lower rank and the edge's index there, weakly increasingly in that index.

**Lemma.** In rank three suppose each atom has the same number of upper covers. For an ordering $x_1,\ldots,x_N$ of the atoms, call a coatom above $x_i$ old if it lies above an earlier atom, and let $a_i$ count the old coatoms at $x_i$. The poset admits a UMEL-labeling if and only if some ordering satisfies

$$
0=a_1<a_2\le\cdots\le a_N,
$$

where for one atom only $a_1=0$ is required.

Order the atoms by increasing bottom-edge labels of a UMEL-labeling, breaking ties arbitrarily. In each interval from the bottom to a coatom the rising chain uses a smallest bottom label by lexicographic priority. A tie for this smallest label would force the competing chain to descend on its second edge, making it lexicographically earlier than the rising chain. Thus the minimum is unique.

It follows that the edges from $x_i$ to old coatoms are exactly the descents after its incoming edge. Hence $a_i$ is the sum of the uniform widths over the initial segment specified by the descent count. These sums are nondecreasing. If $a_i=0$, the rising chain from $x_i$ to the top extends downwards to a rising chain of the whole poset. Only one such atom is possible.

Conversely, label the edges into the top by 0. Label the incoming edge of $x_1$ by $-2$ and that of $x_i$ for $i>1$ by $i$. At $x_1$ label one outgoing edge $-1$ and the rest by distinct positive numbers. At each subsequent atom label one old edge $-1$, the other old edges by distinct numbers in $(0,i)$ and the new edges by distinct numbers greater than $i$.

Every bottom-to-coatom interval rises exactly through its earliest atom. Each atom-to-top interval rises via its unique negative outgoing edge. The whole poset rises via the first atom and its negative edge. These choices are lexicographically first. All nonzero widths are one, the bottom descent counts are the $a_i$, and at each atom the counts are $0,1,\ldots,1$. This proves the lemma.

## An infinite family in rank four

Fix $h\ge2$. Between the bottom and top take elements $u_1,\ldots,u_h$ at rank one, $v_1,\ldots,v_{2h+1}$ at rank two, and $a,b,c,p_i,q_i,r_i$ at rank three, with $1\le i\le h$ indexing the last three symbols. The complete lists of upper covers at the two intermediate steps are

$$
\begin{aligned}
u_i&\longrightarrow (v_{2i-1},v_{2i},v_{2i+1}),\\
v_1&\longrightarrow(a,b,p_1),\\
v_{2i}&\longrightarrow(p_i,q_i,r_i),\\
v_{2i+1}&\longrightarrow(q_i,r_i,p_{i+1})\quad(i<h),\\
v_{2h+1}&\longrightarrow(q_h,r_h,c).
\end{aligned}
$$

In every displayed triple use labels $1,3,5$ in order. Give every edge into the top label 2. The bottom edge to $u_1$ gets label 0 and that to $u_i$ for $i>1$ gets $2+i/(h+1)$. All positive widths are one, and the descent counts in rank order are

$$
(0,1,\ldots,1),\qquad (0,1,2),\qquad (0,1,1),\qquad (0).
$$

To check the EL property, from any $v_j$ to the top only the first coatom gives a rise. Within the triple over $u_i$, the middle vertex shares exactly its first coatom with the first vertex. The last shares exactly its first two coatoms with earlier vertices of the triple. These repeated occurrences correspond precisely to descents after the edge out of $u_i$. Thus every interval from $u_i$ to a coatom rises uniquely through the earliest possible vertex. To reach the top by a rising chain from $u_i$ one must take the first choice twice.

Each triple after the first shares just its first vertex with previous triples. The coatoms it shares with their union are precisely those above this first vertex. After the bottom edge to $u_i$ for $i>1$, exactly the edge to that first vertex is a descent. Thus for a target vertex of rank two or three, the earliest triple containing the target above it gives the unique rising chain from the bottom. In any later eligible triple the unique rising continuation would begin with the forbidden first vertex. The whole poset rises uniquely through $u_1$ and the first choices above it. Each described chain is lexicographically first, completing the check.

## Removing rank one

Retain ranks $\{2,3\}$ and the endpoints. Join two new atoms when they share a coatom, weighting that edge by the number shared. This gives the path $v_1,\ldots,v_{2h+1}$ with successive weights $1,2,1,2,\ldots,1,2$. All atoms have three upper covers.

In an ordering as in the lemma, every prefix is connected because every atom after the first shares a coatom with an earlier atom. Each prefix is therefore an interval on the path. Each addition attaches by one edge whose weight is the old-coatom count. The weights must be used in nondecreasing order, so the first two attachments must both have weight one. This is impossible since the weight-one edges form a matching. This rules out every UMEL-labeling on the selection.

Any proper selection from rank at most three has rank at most two. In rank two give the bottom edges labels $0,1,\ldots$ and the top edges label 0. Lower ranks are immediate. This proves minimality.
