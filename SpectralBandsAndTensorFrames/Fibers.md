# Strongly regular graphs with sparse changes in every affine fiber

We use the binary fiber construction of [Dbouk, Germany, Mouawad and Najem, Section 10, especially (10.1) and Lemma 10.2](https://arxiv.org/pdf/2612.24914#page=57). Their examples include rigid graphs of high Weisfeiler–Leman dimension and already admit polynomial-time comparison. Here we allow direction changes in every row. A mixed third difference of a new phase recovers the coordinate axes up to a bounded-degree hypergraph action. No assertion about the Weisfeiler–Leman dimension of the new family is made.

## 1. Family and theorem

Let $V=\mathbb F_2^m$, $N=2^m>64$. The vertices are $(i,x)\in V\times V$. For each $i$, let $a_i:V\to V$ be a bijection with $a_i(i)=0$. Let $c$ be a symmetric bit matrix with diagonal zero. Use the following adjacency over $\mathbb F_2$.
$$
 A((i,x),(j,y))=a_i(j)\cdot x+a_j(i)\cdot y+c_{ij}.
$$
Each fiber is independent, and a vertex has $N/2$ neighbors in every other fiber. For two distinct vertices in one fiber the common-neighbor count is $(N/2-1)N/2$ by the nonzero directions orthogonal to their difference. For two in different fibers each third fiber contributes $N/4$ by independence of two distinct nonzero directions. Thus these are strongly regular graphs with parameters
$$
 (N^2,\ N(N-1)/2,\ N(N-2)/4,\ N(N-2)/4).
$$

Let $\mathcal H$ be a connected linear 3-uniform hypergraph on the $m$ coordinate axes, regular of fixed degree $d\ge2$. Linear means that a pair of axes belongs to at most one edge. Write $i_e=\prod_{a\in e}i_a$. Set
$$
 C(i,j)=\sum_{a<b}i_ai_bj_aj_b+\sum_{e\in\mathcal H}i_e j_e .
$$
Let $t\le N/512$. In each row and in each column separately allow at most $t$ discrepancies in the direction array $a_i(j)$ from $i+j$, and at most $t$ discrepancies in $c_{ij}$ from $C(i,j)$. Include diagonal discrepancies in this budget.

**Theorem 1.** Complete comparison on this promise is deterministic polynomial time in the graph size, including recovery of the full automorphism group. No coordinates, hypergraph, clean rows or distinguished fibers are supplied. The two inputs need not have the same hypergraph. There are rigid examples of unbounded order in which every row has exactly two direction discrepancies.

## 2. Finding the fibers

Replace each adjacency row by its sign vector $(-1)^A$. For an unordered pair of different vertices take the pointwise product of the rows. Correlation means the average product over all columns. Declare a pair internal if the absolute correlation with more than $N$ pair products exceeds $7/8$, counting pairs with multiplicity.

For a pair of vertices from the same fiber $i$ with difference $v\ne0$, the product on fiber $k$ is the constant $(-1)^{a_i(k)\cdot v}$. Up to overall sign this agrees with $(-1)^{k\cdot v}$ off at most $t$ fibers. For the same difference in any other fiber the absolute correlation is at least $1-4t/N$. There are $N^2/2$ pairs with this difference.

A pair across $i,j$ has on fiber $k$ the nonzero slope $a_k(i)+a_k(j)$ in the variable of that fiber. Its product is orthogonal to every internal product. Two crossing pairs with different sums of fiber indices have correlation at most $4t/N$ in absolute value since the slopes differ off at most $4t$ fibers.

Consider two different unordered index pairs with the same sum. They consist of four distinct indices $u,u+v,u+w,u+v+w$ with $v,w$ independent. For the unperturbed arrays the slopes cancel and the exponent of the product of the four rows, as a function of $k$, is affine plus the sum of those four rows of $C$. Its coefficient at $k_a k_b$ is $v_a w_b+v_b w_a$, nonzero for some $a,b$. The extra cubic terms have only degree three in $k$. Thus the exponent is nonconstant of degree at most three, and so is its complement. Any nonzero multilinear Boolean polynomial of degree at most three has support at least $N/8$. Indeed fix variables outside a monomial of highest degree arbitrarily. Its coefficient survives, forcing a nonzero value among the remaining assignments. Hence absolute bias is at most $3/4$. Changes to four direction rows, four direction columns and four phase rows affect at most $12t$ fibers. The absolute correlation is at most $3/4+24t/N<7/8$.

Finally, for the same ordered alignment of two crossing fibers, unequal sums of the two vertex coordinates give a nonconstant affine exponent before direction changes. Phases cancel, and the absolute correlation is at most $4t/N$. With a specified sum there are only $N$ pairs in that fiber pair. This proves the test.

## 3. Recovering the affine indices

On fiber $i$ restrict the adjacency column of any vertex of fiber $j$, and take its class modulo constant bit functions. Denote this class by $d_i(j)$. It represents the linear functional $a_i(j)$ independently of origins. The classes as $j$ varies give the whole vector space of linear functionals with no repetitions.

For $x,y,z$ indices take the majority over $i$ of the unique $w$ with
$$
 d_i(w)=d_i(x)+d_i(y)+d_i(z).
$$
In the given coordinates the answer is $w=x+y+z$. Only rows having a direction discrepancy in one of the four columns $x,y,z,x+y+z$ can disagree, at most $4t$ of them. This recovers the affine ternary operation without a single fully correct row. After choosing an origin, the additive group and all differences of indices are therefore known. A change of origin leaves the difference space canonically identified. Any graph isomorphism induces an affine bijection of the indices.

For later use the intrinsic value of the unperturbed direction $i+j$ on fiber $i$ is the majority over $x$ of $d_i(x)+d_i(x+i+j)$, using the ternary operation. At most $2t$ terms disagree. This also detects exactly which directed pairs are changed.

## 4. Recovering the axes

Choose any one vertex in each fiber and write $B(i,j)$ for adjacency of the chosen vertices. In the hidden coordinates let their positions be $z_i$. Except where one of the two directed entries or the phase is changed, this is
$$
 C(i,j)+z_i\cdot(i+j)+z_j\cdot(i+j).
$$
Write $\Delta_v f(i)=f(i+v)+f(i)$. For each triple of difference vectors in each variable, take three differences in $i$ and three in $j$ and take the majority of the resulting bit over all base pairs $(i,j)$. The displayed origin terms disappear identically because each is affine in one variable with the other fixed. A uniform base pair has each of the 64 translated pairs uniform. By the union bound fewer than half the base pairs can encounter a changed entry, since $64\cdot 3t/N\le3/8$. All majorities here are deterministic counts.

Three differences of a squarefree cubic monomial give the determinant of the three directions restricted to its three coordinates, by expansion in characteristic two. The quadratic part vanishes. Thus the recovered form on $\bigwedge^3 V$ is
$$
 B_3(u,v)=\sum_{e\in\mathcal H} u_e v_e,
$$
where now $u_e,v_e$ denote wedge coordinates. It is independent of both the index origin and the chosen vertices. The values on decomposable triples suffice to recover it in any basis.

For a nonzero difference vector $w$ take the rank of the map
$$
 \bigwedge^2V\longrightarrow(\bigwedge^3V)^*,\qquad
 z\longmapsto B_3(w\wedge z,-).
$$
Its nonzero rows correspond exactly to the edges meeting the support of $w$. Different such rows have disjoint column supports since a coordinate pair lies in at most one edge. Thus the rank equals the number of edges met. It is $d$ on the coordinate vectors, and at least $2d-1>d$ on every other nonzero vector. Testing all $N-1$ vectors recovers the axes as the unique minimum-rank set. Evaluating $B_3$ on each basis wedge against itself recovers $\mathcal H$.

## 5. Lifting

Enumerate hypergraph isomorphisms of the recovered axes by the bipartite incidence graphs with the sides distinguished. They are connected of bounded degree on $O_d(m)$ vertices. Choose one start image and extend along a spanning tree, with boundedly many options per edge, checking the full incidence table. The cost is $2^{O_d(m)}$, polynomial in $N$. Try also all $N$ possible images of an index origin. This covers every affine index map that can occur.

For each proposed index matching, every vertex permutation on one fiber must pull the target classes $d'_{i'}(j')$ back to $d_i(j)$. In particular it is affine. Indeed choose a basis of the source functions modulo constants and use their values relative to a chosen vertex as binary coordinates on that fiber. True linear functionals give a bijective coordinate system. The prescribed target functions must form a basis and all linear dependencies must agree. Check these requirements. Aligning the bases leaves exactly a translation on each fiber. Now every adjacency constraint is linear in the two translations, since the original expression is affine in the two vertex coordinates jointly. Its coefficients can be recovered from values at zero and basis vectors in the chosen coordinates. Solve all the binary equations together. A solution and the homogeneous solution space give all lifts for that index map. Taking the generators of the homogeneous actions and differences of representatives relative to one successful map gives the entire transporter. The enumeration and all tests have polynomial size for fixed $d$.

## 6. Fiber translations and a rigidity test

Here the phase is arbitrary and the directions alone satisfy the two sparsity bounds. The result concerns the subgroup fixing each given fiber setwise. Put $L=\mathbb F_2\oplus V$, $p_i=(1,i)$ and $\delta_{ij}=a_i(j)+i+j$. In $\bigwedge^2 L$ form the subspace
$$
 W=\left\langle p_i\wedge (0,\delta_{ij})+p_j\wedge(0,\delta_{ji}):i,j\in V\right\rangle.
$$

**Proposition 2.** The subgroup fixing each fiber setwise has order
$$
 2^{\binom{m+1}{2}-\dim W}.
$$

**Proof.** Section 5 for the identity index map shows such maps are translations $t_i$. They satisfy $a_i(j)\cdot t_i=a_j(i)\cdot t_j$. Let $f_i(j)=(i+j)\cdot t_i$. For each $i$, equality $f_i(j)=f_j(i)$ fails at at most $2t$ values of $j$. For any four indices whose lifted points sum to zero, the sum of the four $f_i$ is affine in $j$ and vanishes except at most $8t$ times, by replacing each term by $f_j(i)$. A nonzero affine function has support at least $N/2$. Hence the sum vanishes identically. This says $i\mapsto f_i$ is affine, by using $0,x,y,x+y$. There is therefore a unique bilinear form $M$ with $f_i(j)=M(p_i,p_j)$. Each $M(p_i,p_i)$ is zero. Over $\mathbb F_2$ these points alone do not immediately test all diagonal values. For each $i$ the affine function $j\mapsto M(p_i,p_j)+M(p_j,p_i)$ is zero off at most $2t$ positions, hence zero everywhere. Thus $M$ is symmetric, and since the $p_i$ span, alternating.

Conversely every alternating $M$ defines unique translations by $v\cdot t_i=M(p_i,(0,v))$. This gives $f_i(j)=M(p_i,p_j)$. Substitution into the actual edge equations says exactly that $M$ annihilates $W$. This proves the order formula. $\square$

In particular, if $D$ is the set of indices with any changed outgoing direction, every alternating form on $L/\langle p_i:i\in D\rangle$ supplies a translation symmetry. Rigidity forces this quotient to have dimension at most one.

## 7. Existence with all counts tied

There are unbounded examples of $\mathcal H$ with $d=2$. Take the edges of a connected simple cubic graph as axes and its three-edge stars as hyperedges, for instance using prism graphs. Take $c=C$ off the diagonal and zero on it.

Independently for every $i$, transpose the values of the baseline direction row at two uniformly chosen distinct positions other than $i$. Write $S_i$ for this unordered pair. Every row now has exactly two changes. A column has a binomial number of changes of mean two, so with probability tending to one every column has at most $\lfloor N/512\rfloor$ changes. For example the probability that some column has at least $b$ changes is at most $N\binom{N-1}{b}(2/(N-1))^b$. The expected number of unordered pairs with mutual changes is $\binom N2(2/(N-1))^2$. Hence with probability tending to one at most $N/16$ rows are incident to a mutual change, by Markov's inequality.

Any automorphism must act affinely on the indices and preserve the array of changed positions by Section 3. A nonidentity affine permutation moves at least $N/2$ points. Among its directed successor edges one can choose at least $N/6$ disjoint pairs by matching in its nontrivial cycles. On each such pair $i,\pi(i)$ the equality $S_{\pi(i)}=\pi(S_i)$ has probability $\binom{N-1}2^{-1}$, independently. A union bound over at most $2^{m^2+m}$ affine maps tends to zero.

Finally fix any nonzero alternating form $M$ of Section 6. The affine function $i\mapsto t_i$ is nonzero somewhere since otherwise $M$ vanishes on $L\times(0,V)$ and factors through a one-dimensional quotient. At least $N/2$ of its values are nonzero. For every such row with $S_i=\{j,k\}$ consider the event $t_i\cdot(j+k)=1$. These events are independent across rows, each with probability $N/(2(N-1))$ by the two half-spaces, one missing a point. Their count has mean at least $N/4$, so the probability of at most $N/16$ successes is $\exp(-\Omega(N))$ by the binomial lower-tail bound. A union bound over fewer than $2^{(m+1)^2}$ forms tends to zero. Thus every nonzero form has a successful row with no mutual change. The two changes there have difference $j+k$, and either changed edge violates the translation equation. No such form survives.

All the properties hold simultaneously for sufficiently large sizes in this sequence. The group on indices is trivial and Proposition 2 leaves only the identity. The proof is by existence and requires no sampled instance.


## 8. Why this tests the comparison criterion

Start [the blockwise test](../RigidGraphStructure/Joint.md) with the constant coloring. Put $n=N^2$. The degree and the common-neighbor count above imply that every two distinct rows have Hamming distance $n/2$. Thus the histogram refinement retains one color, and all balls of radius $3r<n/2$ are singletons. The law in [Paired, Theorem 2](../RigidGraphStructure/Paired.md) at error $1/10$ has approximate positive semidefinite rank at least $0.77n$ in this range.

Also $AA^{\mathsf T}$ is a scalar matrix plus a multiple of the all-ones matrix, with eigenvalue $n/4$ on the orthogonal complement of constants. The singular value $\sqrt n/2$ therefore has multiplicity $n-1$. For the growing parameters in Joint the only possible retained spectral coordinate is constant, the ball condition fails and the final minority valence grows linearly in $n$. Thus even rigid inputs can fail that particular test. Once the fibers are recovered, each individual fiber pair has at most two row types. Sections 3–5 explain how to align those fibers. The distinction is between discovering the partition and determining its permissible permutations.
