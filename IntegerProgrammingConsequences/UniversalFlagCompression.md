# Nearly square-root vertex bounds for arbitrary presentation complexes

**Theorem 1.** Let $P$ be any finite group presentation and let $L\ge 2$ bound the sum of its numbers of generators, relators and letters in all relators. Its standard presentation complex is homotopy equivalent to a flag complex of dimension at most two on

$$
\sqrt L\,\exp\!\big(O(\sqrt{\log L})\big)
$$

vertices. Its graph can be constructed in polynomial time and has chromatic number at most eight. In particular the same bound holds for every connected finite two-dimensional simplicial complex with at most $L$ simplices.

Here a presentation complex has a single vertex, a directed loop for each generator and a disk for each relator, attached along the corresponding word. A flag complex contains precisely the cliques in its graph. The proof controls all cliques after identifying many vertices of an auxiliary complex.

**Consequences.**

* Every finite abelian group $A$ occurs as the entire first homology of a two-dimensional flag complex on $\sqrt{\log(2|A|)}\exp(O(\sqrt{\log\log(4|A|)}))$ vertices, with zero higher homology. For cyclic $A$, the fundamental group can also be taken to be $A$.
* The maximum order of a single torsion element in first homology of an $n$-vertex flag complex is $2^{n^{2+o(1)}}$, already in dimension two. The numbers of first homology types, fundamental groups and homotopy types of connected two-dimensional flag complexes on $n$ vertices have the same asymptotic form.
* Among finite solvable groups of order at most $B$, the maximum of the minimum number of vertices in a connected two-dimensional flag complex with that fundamental group is $(\log B)^{3/2+o(1)}$. The lower bound already holds for groups of class two and exponent three.

For comparison see [Newman on prescribed torsion in general simplicial complexes](https://arxiv.org/abs/1707.09271), [Adamaszek on small flag complexes with torsion](https://arxiv.org/abs/1208.3892) and the [Karoubi–Weibel complexity of groups](https://ems.press/content/serial-article-files/47666). The proof combines a [Beneš permutation network](https://onlinelibrary.wiley.com/doi/abs/10.1002/j.1538-7305.1964.tb04102.x) and the sphere idea of [Behrend's construction](https://www.cs.bgu.ac.il/~elkinm/progfree.cam_ready.pdf). We give all details of both ingredients needed here.

## 1. Collapsing designated edges

Suppose a graph $G$ has no four-clique. Its vertices are partitioned into $h$ independent classes. For each pair of classes designate either all or none of the edges between them as zero. We can form a flag complex of dimension at most two with $O(h^2)$ extra vertices that is homotopy equivalent to the following presentation complex.

* Each oriented nonzero edge gives a generator, with the reverse orientation denoting its inverse.
* Each triangle gives a relator read around its boundary, omitting the zero edges.

For each class $a$ add a vertex $u_a$ joined to its class. For each designated pair $a,b$ add a vertex $v_{ab}$ joined to both classes and to $u_a,u_b$. Finally add a vertex $z$ joined to all the new vertices and to no old vertices. Add exactly these edges to $G$ and take the flag complex. There is no four-clique. In particular a triangle of old vertices cannot have a common new neighbor, and an old edge has at most one common new neighbor.

Let $T$ contain the old vertices, old zero edges, and all simplices involving a new vertex, with their faces. It includes no all-old triangle, even one with three zero edges. Each zero edge is a free face in $T$ of its triangle with $v_{ab}$. After collapsing those pairs, the link in $T$ of each old vertex in class $a$ is a star centered at $u_a$ or the single vertex $u_a$. Deleting these vertices preserves homotopy type and leaves the cone with apex $z$. Thus $T$ is contractible. Collapsing $T$ to one point is a homotopy equivalence and gives precisely the stated presentation complex. The auxiliary vertices need at most three extra colors.

## 2. Triangles and copies of letters

Replace each relator of length greater than three by a chain of relators of length at most three using successive prefix products as fresh generators. This increases size by at most a constant factor and preserves homotopy type. Each defining relation introduces a new generator equal to a word in the previous ones. Adding such a generator and disk is an elementary expansion, and substituting the word in other attaching maps is a homotopy of those maps.

Use a separate triangle for each relator, orienting its sides in cyclic order for positive letters and against this order for negative letters. Pad short relators with zero sides. Use an isolated edge for each generator absent from all relators. Call these triangles and edges the initial pieces. Each occurrence of a letter now has its own directed edge, directed to represent the positive generator. For each generator put its occurrences in any linear order and request equality of consecutive copies along this path. Each occurrence is the source of at most one request and the destination of at most one.

Equality from the edge $AB$ to $CD$ can be imposed by adding the zero sides $AC,BD$ and the nonzero diagonal $AD$. The two triangles $ABD$ and $ACD$ identify both directed edges with $AD$. Call these two triangles a strip. A chain of strips works equally well, with every intermediate edge a fresh generator. The defining relations along a path of copies and their intermediate generators can all be removed by the inverse of the expansions above. It is important that we close no cycle of redundant equalities.

We will route these paths so that even after compression each edge is unambiguously represented and the only triangles are the prescribed ones. In Section 1 the edges described as zero will vanish in the quotient.

## 3. Routing the requests

Choose an integer $d\ge 2$, put $q=2^d$ and let

$$
\Omega=\{0,\ldots,q-1\}^{2d}.
$$

Take $d$ minimal so that $|\Omega|=2^{2d^2}$ accommodates all initial pieces. Assign distinct addresses to them. The three corner labels of a triangle are $0,1,2$, and isolated edges use two labels. A piece type records whether it is an edge or triangle and the orientations and zero status of its slots. There are constantly many types.

Partition requests by the ordered types of their source and destination pieces and the ordered corner labels of their two directed edges. In each of these constantly many networks we have a partial bijection of addresses, since its source slot and destination slot are fixed. Extend it arbitrarily to a permutation of $\Omega$.

Any permutation of words of length $m$ on $q$ letters can be routed by $2m-1$ stages, each stage applying a bijection changing only one prescribed coordinate. The coordinate sequence is $1,2,\ldots,m,m-1,\ldots,1$. To see this, make a bipartite multigraph on the input and output suffixes of length $m-1$, one edge for each word and its image. This graph is $q$-regular. Decompose it into $q$ perfect matchings by Hall's theorem and successive deletion. In the first stage send the initial letter to the matching index, which is a permutation within each input suffix. Recursively route the suffixes separately for each matching index and in the last stage send that index to the desired initial letter. The case $m=1$ is immediate.

Use this construction with $m=2d$ and retain only the actual requests. At each stage boundary except the two ends, give every retained path a fresh directed edge at its current address. At the ends use the specified initial edges. At every stage introduce a further directed edge, called the middle edge, at the source address of the stage. Use a strip from the current edge to this middle edge and one from the middle edge to the next edge. All positions at internal boundaries and middles are private to their network and layer. At every such position the addresses of retained paths are distinct. There are at least two stages, so no middle edge of a stage is adjacent by strips to two initial pieces.

## 4. Identifying vertices without creating extra triangles

Write an address as $(x,y)$ with $x,y$ integer vectors of length $d$. Let $R=\|y\|^2$. Assign slopes to endpoints as follows.

* Initial corner labels are their slopes, in $\{0,1,2\}$.
* Internal stage boundary edges have slopes $0,1$ in directed order.
* Middle edges have slopes $3,4$ in directed order.

Give each vertex a class label specifying its role, including the slope, and its radius value $R$. For an initial piece the role includes its piece type. For other vertices it includes the network, layer and whether it is a middle or boundary vertex. **Both endpoints of a middle edge also record the address change $(\delta_x,\delta_y)$ of that stage.** Only one coordinate can change, and the network and stage fix which one. In a stage acting on a $y$ coordinate, the two middle labels additionally record the old value of this coordinate, and both labels of the output edge record its new value. Since the last stage acts on the first coordinate of $x$, no initial piece needs any of these extra coordinate values.

Identify precisely the vertices with the same class label and the same vector

$$
p=x+s y
$$

where $s$ is the slope. Retain all specified edges. We verify the resulting graph in detail.

**Edge recovery.** Every edge has distinct endpoint slopes. Edges within a piece or an individual directed edge position are determined by their two labels and vectors since $x+s y$ and $x+t y$ determine $x,y$ for $s\ne t$. For an edge between positions, one endpoint is a middle vertex. Its label specifies the change of address. On the output side subtract $\delta_x+t\delta_y$ from the vector of the boundary endpoint of slope $t$. The two vectors are then at a common source address and again determine that address uniquely. The input and output roles are distinct even at a network end. This proves that no two different edges were merged. Moreover a pair of labels determines whether its edges are zero. Initial pieces record this explicitly, and each side or diagonal between positions is distinguished by its endpoint roles.

**Possible triangle patterns.** Ignore vector coordinates temporarily. Outside the initial pieces, the positions of each network form a path alternating middle and boundary positions, with no edges between different networks except through the initial pieces. There are no edges between distinct middle positions. The two positions neighboring a middle position have no edges between them, since they are in distinct layers and at most one is initial. Thus a triangle must be an initial triangle or lie in two positions of a single strip. In a strip only the two specified triangles are possible by the choice of diagonal. These arguments still hold with different labels for different radii or shifts. Likewise any four-clique would need to lie in an initial piece or in a single strip, both impossible. In particular the five slopes give a proper coloring.

**Address agreement.** In an initial triangle all three labels have the same radius by pairwise incidence. In a triangle of one strip all middle labels present agree on the shift and radius, because two middle vertices in it must be endpoints of the same middle edge. Recenter any output boundary vectors by subtracting the recorded shift as above. After this step, every pair of vertices of the triangle is at a common address for that pair, of the same source radius $R$ for all three pairs. Indeed this is immediate for any edge meeting a middle vertex or lying at the input. For an edge entirely at the output boundary, let the output radius be $R'$. When the stage acts on $x$ we have $R'=R$. When it acts on $y$ with old and new coordinate values $u,v$, any middle-to-output incidence ensures $R'=R-u^2+v^2$. The address recovered from the output edge has the specified coordinate $v$ by the boundary labels. Undoing the change therefore gives exactly the source radius $R$ in this case too.

Now write the three recentered vectors as $p_a,p_b,p_c$ in increasing slope order $a<b<c$. The vectors

$$
y_{ab}=\frac{p_b-p_a}{b-a},\quad
y_{bc}=\frac{p_c-p_b}{c-b},\quad
y_{ac}=\frac{p_c-p_a}{c-a}
$$

have equal squared norm $R$. The last is a strict convex combination of the first two, so they agree by strict convexity of squared norm. Thus there is a single common address for the whole triangle after recentering. In an initial piece that address determines the piece. In a strip the middle address determines the path there, and the middle label fixes the change of address. The triangle is exactly the intended one. This completes the verification.

## 5. Size and homotopy type

There are $O(d)$ roles, at most $1+d(q-1)^2$ radius values, and $O(q^2)$ possible shift and old value records per middle role. Boundary labels require at most one additional coordinate value. The total number $h$ of classes is $\exp(O(d))$. For each label there are at most $(5q)^d$ vectors. The auxiliary construction of Section 1 adds $O(h^2)$ vertices, so the total is at most

$$
q^d\exp(O(d))\le\sqrt L\exp(O(\sqrt{\log L})).
$$

Here the number of initial pieces is $O(L)$ and $d$ was minimal. All permutations and matchings can be constructed in polynomial time because $|\Omega|$ is polynomial in $L$. After collapsing the auxiliary subcomplex, the presentation consists exactly of the initial relators and the chains of defining equalities of Section 2. Thus it has the original homotopy type. To treat a connected simplicial two-complex first collapse a maximal tree in its graph. The resulting presentation size is linear in the number of simplices. This proves Theorem 1.

## 6. First homology and enumeration

For a cyclic order $N\ge2$ start with $\langle x\mid x^N\rangle$. Introduce generators for the powers $x^{2^i}$ through the highest binary digit, each by a squaring relation. Replace the last word by the product of the selected powers. This preserves the homotopy type and takes $O(\log N)$ letters and generators. The presentation complex is the mapping cone of a map of degree $N$ on the circle. Take wedges over the cyclic summands of $A$, using disjoint generators. This gives the stated first homology with no higher homology in a presentation of size $O(\log(2|A|))$.

Consequently every integer up to $2^{n^2\exp(-C\sqrt{\log n})}$ occurs as a cyclic order for all large $n$ and a sufficiently large absolute constant $C$. Attaching leaves pads to exactly $n$ vertices. Distinct cyclic orders give distinct first homology groups, fundamental groups and homotopy types. The upper count follows from the number of graphs. For the upper bound on torsion order, the triangle boundary matrix has column norms $\sqrt 3$ and at most $\binom n2$ rows. Its cokernel has the same torsion as first homology, and the product of nonzero Smith entries divides any nonzero minor of full rank. Hadamard's inequality gives the required $2^{O(n^2)}$ bound.

## 7. Finite solvable groups

Put $b=\log_2 B$. For a solvable group of order at most $B$, take a composition series with cyclic factors of prime orders $p_1,\ldots,p_m$, listed from the top. Choose lifts $g_i$ of the generators in the corresponding terms. Every element has a normal form $g_1^{a_1}\cdots g_m^{a_m}$ with $0\le a_i<p_i$. Prescribe the powers $g_i^{p_i}$ and the conjugates $g_i^{-1}g_jg_i$ for $i<j$ by their normal forms in the tail strictly after $i$. These relations present the group. Indeed by descending induction the subgroup generated by the tail is finite of order at most the product of the tail orders. Conjugation by $g_i$ carries it into itself and hence onto itself by finiteness. The enlarged subgroup has at most $p_i$ times that order. The resulting upper bound on the presented group equals the order of its given quotient.

Introduce binary powers of each generator by squaring as above. This costs $O(b)$ letters in definitions and each normal form now costs $O(b)$ letters. There are $O(b^2)$ relations, yielding a presentation of size $O(b^3)$. Theorem 1 gives the upper bound.

For the matching exponent take $V=\mathbb F_3^{2t}$ and $W=\mathbb F_3^t$. Every surjective linear map $\beta: \bigwedge^2 V\to W$ defines a group on $V\times W$ by

$$
(v,w)(v',w')=(v+v',w+w'+\tfrac12\beta(v\wedge v')).
$$

Bilinearity gives associativity, alternation gives exponent three, and the commutator map is $\beta$ with image the central subgroup $W$. Any isomorphism therefore induces linear maps on the quotient $V$ and the derived subgroup $W$ intertwining the two alternating maps. Fixing images of $t$ independent basis elements of $\bigwedge^2 V$ to be a basis of $W$ leaves $3^{t(\binom{2t}2-t)}$ choices. Each isomorphism type accounts for at most $|\operatorname{GL}(V)||\operatorname{GL}(W)|\le 3^{5t^2}$ of them. With $t=\lfloor\log_3(B)/3\rfloor$ this gives $2^{\Omega(b^3)}$ different groups. Graphs on at most $n$ vertices can account for at most $2^{O(n^2)}$ groups, forcing $n=\Omega(b^{3/2})$ in the worst case.
