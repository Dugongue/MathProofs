# Short balanced walks and the cost of choosing a component

Assign labels from $\mathbb Z^d\oplus T$ to the oriented edges of an undirected graph, with opposite labels on reverse traversals. Here $T$ is a finite abelian group. A walk is balanced if its total label is zero. Vertices and edges may repeat. In the scalar case the labels $1,-1,0$ give the forward, backward and neutral steps of [Kintali and Shapira](https://arxiv.org/abs/1204.0816).

## 1. A sharp length bound with bounded partial sums

Suppose there are $n$ vertices and the integer labels have maximum norm at most $W\ge1$, meaning every coordinate has absolute value at most $W$. Let $r$ be the real dimension spanned by integer parts of closed-walk labels in the component of the starting vertex. Write $D(T)$ for the least number of elements of $T$, repetitions allowed, guaranteeing a nonempty zero-sum subsequence. In particular $D(T)\le |T|$ by comparing prefix sums.

**Theorem.** Whenever a balanced walk exists from $s$ to $t$, one exists with length at most

$$
2nD(T)(4rnW+1)^r
$$

and every integer partial sum of maximum norm at most $(4r+2)nW$. More precisely, the power in the length estimate can be replaced by the number of points of the closed-walk label lattice in the box $[-2rnW,2rnW]^d$, using only the integer parts.

For fixed $r$ and cyclic $T$ of order $m$, the worst shortest length is

$$
\Theta_r\big(m n(nW)^r\big)
$$

for all sufficiently large $n$, uniformly in positive integers $m,W$, already for simple planar graphs of maximum degree three. The linear scale $nW$ of maximum excursion is necessary in general.

**Proof.** Root a spanning tree at $s$. Denote the tree path label to $v$ by $p_v$. For an oriented edge $uv$ of label $g$ take the closed excursion from $s$ along the tree to $u$, across the edge and back along the tree from $v$. Its label is $p_u+g-p_v$. Telescoping on a walk gives the walk label minus the tree label of its endpoint. Thus a balanced walk exists exactly when $-p_t$ is a sum of excursion labels. Both signs of every excursion are available.

Take a shortest list of excursions with that sum and include one distinguished final item of label $p_t$, representing the tree path. The list sums to zero and has no proper nonempty zero-sum sublist, since the part not containing the distinguished item could be removed. All integer parts, including that of the distinguished item, lie in the closed-walk lattice and have norm at most $2nW$.

Partition into minimal nonempty sublists with integer sum zero. The torsion totals of these sublists form a minimal zero-sum list in $T$, so there are at most $D(T)$ sublists. Within each use the [Steinitz rearrangement lemma](https://arxiv.org/abs/1707.00481) in the $r$-dimensional span with the restricted maximum norm. The partial sums have norm at most $2rnW$. Rotate the sublist containing the distinguished item so it ends with that item, and use it last. Rotation changes each partial sum by a translation of norm at most $2rnW$ since the integer total is zero. Each sublist therefore starts afresh at zero in the integer coordinates, and motion within any item adds at most $2nW$. This gives the excursion bound, including when $r=0$.

Before any rotation, the partial sums within each sublist, including the empty sum and excluding the last sum, are distinct by minimality. This proves the lattice count bound. Projection onto some $r$ coordinates is injective on the span by a nonzero minor, giving the displayed power. Each item costs at most $2n$ edges.

For sharpness put $L=\lfloor n/(4r+10)\rfloor$ and $M=2LW$. Take a path of $2L$ edges from $s$ to $t$. Attach $r+1$ disjoint cycles of length $2L+1$ to different internal path vertices by separate zero-labeled bridges. There is room for large $n$ depending only on $r$. Pad with isolated vertices. For $r>0$ give the cycles the following oriented totals, writing the torsion coordinate last.

$$
(M e_1,1),\quad (-e_i+M e_{i+1},0)\quad(1\le i<r),\quad(-e_r,0).
$$

Each total can be distributed over its cycle with at most one nonzero integer coordinate per edge. Put $h=\lfloor m/2\rfloor$, let $\alpha=m/2-h$, and give the path total $(\alpha M e_1,-h)$. This is integral and fits the same edge bounds.

Net traversals of each cycle are constant around it by flow conservation. Write them as $z_0,\ldots,z_r$. Every balanced walk must satisfy

$$
z_0\equiv h\pmod m,\qquad z_1=M(z_0+\alpha),\qquad z_{i+1}=Mz_i\quad(1\le i<r).
$$

Conversely these counts are realizable by taking the indicated detours with signed orientations. The lattice rank is $r$. Since $|z_0+\alpha|\ge m/2$, the last cycle alone costs at least $(2L+1)M^r m/2$ traversals of edges. For $r=0$ use just the torsion cycle and the torsion path requirement. When also $m=1$ the path itself gives the bound. Finally a path with $L$ consecutive steps of label $W$ followed by $L$ steps of label $-W$ forces excursion $LW$ even allowing backtracking. $\square$

For example with elementary binary torsion $T=(\mathbb Z/2)^b$ the upper bound uses $b+1$ in place of $2^b$, since any dependent list has a nonempty zero sum and a basis has none.

## 2. Which decision problems occur on one computable graph?

Use vertices in the natural numbers with a computable finite neighbor list and computable edge labels in a fixed finitely generated abelian group. Ordinary and balanced connectivity are relations on pairs of vertices. Computability on a fixed graph allows a finite program depending on that graph.

**Theorem.** On each such graph with finitely many connected components, balanced connectivity is decidable. With infinitely many components, even on a disjoint union of copies of one fixed planar graph of degree at most three with an explicit component index, the possible Turing degrees of balanced connectivity are exactly the computably enumerable degrees. Labels $0,1,-1$ suffice. Uniformly over connected presentations with these labels, testing a designated pair is already computably enumerable complete under many-one reductions.

**Proof.** For each of finitely many components choose a root and hardcode a finite generating list of its subgroup of closed-walk totals. Such lists exist since subgroups of finitely generated abelian groups are finitely generated. Simultaneous search from the roots locates the two vertices and gives path totals. For vertices in the same component test whether the difference belongs to that subgroup, by integer elimination in a fixed finite presentation. This is equivalent to balance by reversing paths and inserting closed walks at the root. The finite lists need not be uniformly recoverable.

For the converse take a computably enumerable set $A$ with a fixed staged enumeration. In component $i$ take a ray with a pendant triangle attached via a bridge at each positive ray vertex. Orient the first edge of the ray forward with label one. Every other edge has label zero except that at stage vertex $j$ one oriented triangle edge has label one if $i$ has appeared by stage $j$. All labels are computable by bounded simulation. A balanced walk across the first edge exists exactly when $i\in A$. With membership in $A$ one can decide all queries. In an active component the subgroup is the full integer group. Otherwise only pairs separated by the first edge fail. This proves equality of degrees since positive answers can always be enumerated by finite walks. Taking just the component indexed by an input to a complete computably enumerable set gives the uniform connected assertion. $\square$
