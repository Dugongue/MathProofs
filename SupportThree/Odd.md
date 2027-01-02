# Odd characteristic recovers the linear triple system

**Theorem.** Let $k$ be a field of odd characteristic. List all coordinate axes in $k^m$ and one point $[e_a+e_b+e_c]$ per triple $\{a,b,c\}$ of a linear triple system $\mathcal T$. Each coordinate pair belongs to at most one triple. Use linear projective equivalence of the quadratic completions as in [Graphs, §§1–5](Graphs.md). Then the following are equivalent.

1. The completions are projectively equivalent.
2. The original lists are projectively equivalent.
3. The underlying triple systems are isomorphic, including isolated vertices.

Every equivalence in 1 carries the original list onto the original list. The axes themselves can mix with triple points. The theorem allows arbitrary vertex degrees and arbitrary Steiner subsystems, with no bound on their number or on their generators.

Thus the comparison is GI-complete under polynomial-time many-one reductions, even for a fixed odd prime and also for odd primes specified in binary. The result includes lists that can be put in the displayed form by a diagonal change on each input, as described in [Graphs](Graphs.md).

## 1. Four-point circuits are partitions

Write $v_S$ for the indicator vector of a nonempty coordinate set $S$. A subsystem is a nonempty set containing a triple through each of its pairs. This includes singletons. The completed points are precisely $[v_S]$ for subsystems $S$. Indeed the span $B$ of the symmetric matrices $vv^{\mathsf T}$ on the list contains all diagonal matrices. Its off-diagonal entries vanish on absent pairs and are constant on the three pairs of each triple, with independent constants by linearity. Thus $vv^{\mathsf T}\in B$ for nonzero $v$ exactly when its support is a subsystem and all nonzero coordinates agree. In particular

$$
\dim B=m+|\mathcal T|.
$$

Every nonempty intersection of subsystems is a subsystem. Each subsystem has odd size, by pairing its other points through a fixed point. A proper nonempty subsystem $A$ of $S$ has size at most $(|S|-1)/2$. Completing its points with a fixed point in $S\setminus A$ gives distinct further points in $S\setminus A$.

**Lemma 1.** Every four-point circuit of completed points consists of a subsystem $S$ and three disjoint subsystems partitioning $S$ into equal parts. Conversely every such partition gives a four-point circuit. Call $S$ the parent of this circuit and the three parts its children.

*Proof.* Take a largest support $S$ in the circuit. With the other supports $T_1,T_2,T_3$ we have

$$
v_S=\lambda_1 v_{T_1}+\lambda_2 v_{T_2}+\lambda_3 v_{T_3}
$$

with all coefficients nonzero. The intersections $A_i=T_i\cap S$ are proper and cover $S$. No two can cover $S$ by the size bound, so each has a nonempty part $X_i$ exclusive to it. Reading the relation there forces all three coefficients to be one. At each point of $S$ the multiplicity on the right must then be exactly one, since neither two nor three equals one in odd characteristic. Hence $A_i=X_i$.

Outside $S$ a positive multiplicity could only be three and only in characteristic three. Such exterior points would constitute a common set $C$ with $T_i=X_i\sqcup C$. If nonempty, $C=T_1\cap T_2$ has odd size. Since $X_i$ also has odd size, $T_i$ would have even size. Thus $C$ is empty.

Completing a pair from two different parts yields a point of the third, since each part is closed. Fixing one point in one part therefore gives injections both ways between the other two. This proves equality of sizes. Conversely the three indicators of disjoint nonempty parts are independent, and their sum is the parent indicator, proving minimal dependence. $\square$

## 2. Two partitions force nine disjoint cells

**Lemma 2.** Under any projective equivalence of completions, a point that is the parent of two distinct circuits has image supported on at least nine coordinates.

*Proof.* Label the parts of each partition by the elements of $\mathbb F_3$. This auxiliary field is used only for labels. On any internal triple of $S$, a partition has either a single label or three distinct labels, since its parts are subsystems. The labels therefore sum to zero. With both partitions together this gives a map

$$
f:S\longrightarrow\mathbb F_3^2
$$

such that the label completing a pair with labels $x,y$ is $-x-y$. The image is closed under this operation, including equal labels since $-2x=x$. Translating the image to contain zero preserves closure, which then gives negation and addition. Hence the image is an affine subspace. Both projections are onto. If the image were a line, one partition would be a relabeling of the other. Thus the image is the whole plane.

Each of the nine cells $f^{-1}(x)$ is a subsystem. The inverse image of any affine line is also a subsystem partitioned by its three cells, giving a circuit by Lemma 1. The three parallel line preimages in any direction partition $S$, giving a further circuit.

Consider the supports of the images of the nine cell points. Every pair occurs in a common four-point circuit by the line through the two labels. Lemma 1 in the target implies that each pair of supports is either disjoint of equal size or nested with size ratio three. There can be at most two sizes. If there are two, any large support contains every small one, and two large supports would be disjoint. There is then only one large support, which cannot contain eight disjoint small ones. Hence all nine supports are disjoint of equal size.

In each line circuit the three cell images must consequently be the children. The line image is their union. Applying the same argument to three parallel lines shows that the image of the parent $S$ has support the union of the nine cell supports. $\square$

**Lemma 3.** A subsystem of size nine partitioned into three triples has two distinct partitions into subsystems.

*Proof.* Write the triples as $A,B,C$. Through a fixed point $a\in A$ there are three triples joining it to $B$ and $C$, defining a bijection $B\to C$. Label $B,C$ by $\mathbb F_3$ so this bijection is the identity. For another point of $A$ the bijection has no fixed point by pair uniqueness, so it is translation by $1$ or $-1$. The third point gives the remaining translation. Label each point of $A$ by its translation amount. The three triples with labels $(i,i,2i)$ in $A,B,C$, for $i\in\mathbb F_3$, form the second partition. $\square$

## 3. A basis forced by the squares

Let $g$ be a linear representative of an equivalence from the first completion to the second. Write $R$ for the image of the first original list, viewed as a family of target supports. The matrices $v_S v_S^{\mathsf T}$ for $S\in R$ span the target square space $B'$ because the span on a completion equals that on its list and $M\mapsto gMg^{\mathsf T}$ transports the spans.

Keep just the $|\mathcal T|$ circuits in $R$ obtained from the relations between each source triple and its three axes. Orient each of these circuits by its target partition from Lemma 1. No member of $R$ can be a parent of two distinct circuits, even in the entire target completion. Otherwise Lemma 2 for $g^{-1}$ would give a source support of size at least nine, whereas all original supports have size at most three.

Consequently there are exactly $|\mathcal T|$ distinct parents among the chosen circuits. The remaining $m$ members $D_1,\ldots,D_m$ of $R$ span the target vector space by their indicators. In fact every chosen parent splits into three strictly smaller disjoint members of $R$, so recursive splitting expresses every member of $R$ as a disjoint union of some $D_i$. The indicators of $R$ span since the source list contains a basis. Thus $v_{D_1},\ldots,v_{D_m}$ form a basis.

Let $z_i$ be the coordinate functionals in this basis. Whenever $D_i$ and $D_j$ intersect for $i\ne j$, no disjoint union in the preceding paragraph uses both. Hence

$$
z_i(v_S)z_j(v_S)=0\qquad(S\in R).
$$

The left side is the value of a linear functional on $v_S v_S^{\mathsf T}$, so it vanishes on every target square in $B'$, in particular on every target axis square. For any target coordinate $a$, the expansion

$$
e_a=\sum_i z_i(e_a)v_{D_i}
$$

therefore uses pairwise disjoint supports. Its nonzero terms cannot cancel on their supports. The union must be $\{a\}$, so one of the $D_i$ is $\{a\}$. This accounts for all $m$ of them.

Suppose some member of $R$ has size greater than three. Take one of least such size. It is a chosen parent, and all three children have size at most three. Their equal sizes force three triples and a parent of size nine. Lemma 3 gives two partitions, contradicting Lemma 2 for the inverse. Thus $R$ lies in the target original list. Equality follows from the square-space dimension formula, since both lists have the same size. This proves the asserted preservation of the lists.

## 4. Recovering the triple system and all witnesses

On the original list Lemma 1 gives exactly one four-point circuit for each triple, with its three axes. Thus the circuit hypergraph has one added vertex of degree one on each triple. Delete one degree-one vertex from each edge, keeping the other vertices including isolated ones. The choices give isomorphic results since degree-one vertices of the same edge are interchangeable. This recovers the original triple system up to isomorphism. Conversely a triple-system isomorphism gives a coordinate permutation carrying lists to lists and hence completions to completions. This proves the theorem.

In fact each isomorphism of the four-point circuit hypergraphs lifts. Choose coefficients $+1$ for axes and $-1$ for the triple point of each circuit. Vertices of degree at least two are axes on both sides. Map their representatives to the prescribed representatives without scaling. On each degree-one vertex use as multiplier the target coefficient divided by the source coefficient at its unique incidence. Then every defining relation maps to the target relation. These relations span all dependencies by elimination of triple points. The map extends to a linear isomorphism, taking isolated axes to their prescribed images. Any two lifts differ by one nonzero scalar per connected component, because all four entries of each relation are nonzero and the relation space there is one-dimensional. Mod out by a common scalar for projective witnesses. Undo any initial diagonal normalizations.

The incidence graph with distinct types for vertices and triples now gives the GI upper bound, using the ordinary graph encoding of [Graphs, §5](Graphs.md). Only the listed data are needed. The construction in [Graphs, §6](Graphs.md) gives the lower bound with unit entries. Even for the decision lower bound alone, one may replace each simple graph edge by a triple with its own new vertex. Deleting a degree-one vertex of each triple recovers the graph up to isomorphism by the same interchangeability argument. Four extra isolated vertices on both sides ensure the dimension convention, and their common multiplicity can be canceled.
