# Local degree of faithful graph diagrams

Call a graph map a function on vertices sending adjacent vertices to adjacent or equal vertices. For a nonempty finite category $\mathcal A$ let
$$
\delta(\mathcal A)=\min_H\max_{p\in\mathcal A}\Delta(H_p),
$$
where $H$ ranges over faithful **contravariant** functors to finite connected nonempty graphs with these maps. Degree counts distinct neighbors other than the vertex itself. Faithfulness requires distinct maps for distinct parallel arrows. We do not require fullness. Complete graphs on the arrows out of each object, acting by precomposition, show existence.

The number of graph vertices is unrestricted. Can additional vertices spread the action over a graph of small maximum degree? We give an exact exponential law for all transformations and a subgroup test accurate to one degree above the range of small degrees for categories in which every endomorphism is invertible.

## 1. Results

Compose arrows by $ba=b\circ a$. Denote by $\mathcal T_n$ the one-object category of all self-maps of $[n]$, and by $\mathcal S_n$ the category of the sets $[1],\dots,[n]$ and all functions between them.

**Theorem 1.** For $n\ge3$,
$$
\delta(\mathcal T_n)=\delta(\mathcal S_n)=2^{n-1}.
$$
For $n=1,2$ the values are zero and three, respectively, for both categories.

For comparison, the minimum **cardinality** of a faithful right transformation action of the monoid of all self-maps on $n$ points is $2^n$ for $n\ge2$, see [Margolis and Steinberg](https://doi.org/10.1016/j.jalgebra.2023.06.032) and [Margolis's description](https://sites.fct.unl.pt/tca2023/pages/stuart-margolis). A large cardinality alone gives no lower bound on local degree. We find the necessary branching at a single fixed vertex using transformations with image of size at most two.

For subgroups $K\le L$ of a finite group let $b(L,K)$ be the least possible largest step index in a subgroup chain from $L$ down to $K$, with $b(L,L)=0$. For an arrow $u:p\to q$ define the right stabilizer
$$
G_u=\{g\in\operatorname{Aut}(p)\mid ug=u\}.
$$
In particular $G_u\le G_{au}$ for $a:q\to r$. Put
$$
b(\mathcal A)=\max_{u,a} b(G_{au},G_u)
$$
over all composable pairs including identities. This notation concerns subgroup chains throughout this article.

**Theorem 2.** For every finite category, $b(\mathcal A)\le\delta(\mathcal A)$. If every endomorphism is invertible, that is, $\mathcal A$ is an EI category, then
$$
b(\mathcal A)\ \le\ \delta(\mathcal A)\ \le\
\max\{3,b(\mathcal A)+1\}.
$$
In particular this gives a finite group criterion for a family of finite EI categories to admit uniformly bounded degree. Every finite category with only identity endomorphisms admits degree at most three, even with arbitrarily many arrows merging under composition.

A graph invariant from *A single finite test for persistent realization of diagrams* is exactly $1+\delta$. Thus these results give cost bounds also for geometric diagrams of minima. We spell out the consequence in Section 5.

## 2. The exponential law

Write $x f$ for the image of a vertex under the contravariant map for $f\in\mathcal T_n$. Thus $(x f)h=x(fh)$. Suppose $n\ge2$.

For a constant transformation $c_i$ with value $i$, each $x c_i$ is fixed by **all** transformations since $c_i h=c_i$. The common fixed subgraph has at least two vertices, since distinct constant transformations act differently. Moreover this subgraph is connected. The map for any $c_i$ retracts the connected graph onto it.

There exists a vertex $x$ for which $x f$ is nonconstant as $f$ ranges over the functions with image of size at most two, since some vertex distinguishes two constants. Along a path from a common fixed point take the first vertex $x$ with this property. Its predecessor $y$ has $y f=z$ for one common fixed vertex $z$ throughout this range.

There must be a pair of distinct values $i,j$ such that $x f$ is nonconstant over functions with image **contained** in $\{i,j\}$. Otherwise equality on each pair would give equality on all the constants and hence throughout the range. Index the functions on this pair by subsets $A$ of $[n]$, writing $f_A$ for the function equal to $i$ on $A$ and to $j$ off it.

For any nonempty proper $A$, the vertex $x f_A$ is not a common fixed point. Otherwise precomposition by all functions would show that $x f_B$ is the same for every $B$. Also for nonempty proper $A,B$,
$$
x f_A=x f_B\quad\Longrightarrow\quad B=A\text{ or }B=[n]\setminus A.
$$
Indeed if the two cuts have different partitions into sides, some two elements are on the same side of one cut and opposite sides of the other. Precompose with any function onto those two elements. This would identify a common fixed point with a point that is not fixed.

The $2^{n-1}-1$ nontrivial unordered cuts therefore give at least that many distinct neighbors of $z$ outside the fixed subgraph, by applying their maps to the edge from $y$ to $x$. The connected fixed subgraph gives at least one further neighbor. This proves $\Delta\ge2^{n-1}$. When $n=2$ a graph of degree at most two is impossible. Its nonidentity automorphism given by the transposition would fix the two ends of an edge pointwise, which forces the identity by propagation through a connected graph of maximum degree two.

For the upper bound work simultaneously on all nonempty sets $V$ of size at most $n$. Write $[A]$ for the unordered cut $\{A,V\setminus A\}$, including the trivial cut $0=[\varnothing]$. Use two vertices $p_c,q_c$ per cut $c$ and a separate vertex $s_A$ for every subset $A$. Join
$$
p_0\sim p_c\quad(c\ne0),\qquad
p_c\sim q_c,\qquad q_{[A]}\sim s_A .
$$
These are connected graphs. Inverse image on the subset and cut labels gives graph maps since an inverse image of a trivial cut is trivial. The $s_A$ distinguish different functions, so the diagram is faithful. Degrees are bounded by $\max(3,2^{n-1})$. For $n=1$ use a single vertex instead. Restricting to the largest set recovers the one-object assertion, completing the proof of Theorem 1.

## 3. A local obstruction that also gives a construction

Let $u:p\to q$ and $a:q\to r$. For any faithful diagram $H$ let $B$ be the image of $H_q$ in $H_p$ under $H(u)$. This is a connected set of vertices, with induced edges. Its pointwise stabilizer in $\operatorname{Aut}(p)$ is exactly $G_u$, by faithfulness. It contains a vertex fixed by $G_{au}$, since the nonempty image of $H(au)$ lies inside $B$. Order the vertices of $B$ starting with such a vertex and always taking a vertex adjacent to an earlier one. Starting with $G_{au}$, successively take stabilizers of these vertices. At each genuine decrease the index is at most $\Delta(H_p)$ since the subgroup already fixes a neighbor. The final subgroup is $G_u$. This proves the lower bound in Theorem 2. The set $B$ need not be invariant under $G_{au}$.

We recall an elementary tree construction. Suppose a finite group $L$ acts on the right on a nonempty finite set $U$, and that $b(L,L_x)\le B_0$ for every stabilizer $L_x$. Then $U$ is equivariantly the leaf set of a finite rooted tree with branching at most $\max(2,B_0)$. For one orbit take a chain
$$
L=L_0>L_1>\cdots>L_m=L_x
$$
realizing the bound. Use the right cosets $L_i g$ at level $i$, connecting each to the coset containing it one level earlier. The leaves are identified with $xg$. To combine orbits start with a binary tree with one leaf for each orbit, on which $L$ acts trivially, and attach the orbit trees there. Elongate terminal branches by unary paths if needed to give all leaves any prescribed common depth sufficiently large. This can be done equivariantly since depth is constant on each orbit.

## 4. Compatible graphs for EI categories

Assume every endomorphism is invertible. Work in a skeleton. Choosing an isomorphism of every object to its representative gives a faithful functor to the skeleton. Pulling back its graph diagram preserves the degree bound, and the stabilizer maximum in the skeleton is no larger. Distinct skeletal objects cannot have arrows in both directions, since their two composites would be invertible, giving isomorphisms after adjustment. Thus arrows between distinct objects follow a strict partial order.

For object $p$, give every arrow $v$ out of $p$ a vertex $r_v$. Put a path label at $p$ for every triple
$$
(u,a,b),\qquad u:p\to q,\quad
a,b\text{ any arrows out of }q.
$$
Its ends are prescribed to be $r_{au},r_{bu}$ in that order, allowing equal ends. The purpose of $u$ is to keep track of an entire precomposition history by one arrow. An automorphism $g$ of $p$ acts on the right by
$$
v\mapsto vg,\qquad(u,a,b)\mapsto(ug,a,b).
$$

At $r_v$ take the finite set of end incidences of these labels, remembering the label and whether it starts or ends there, even if both apply. The set is nonempty by the labels with $u=1_p$. Its right action by $G_v$ has stabilizer $G_u$ at the incidence of $(u,a,b)$, since fixing the first coordinate suffices and the choice of end is retained. Thus the tree construction in Section 3 applies with $B_0=b(\mathcal A)$. Make $r_v$ the root of such a tree.

Choose the trees equivariantly over each orbit of roots. Explicitly use one root representative, and for each root in its orbit choose a transporter $s$ from the representative to it. Copy the representative tree and label its leaves by transport with $s$. For an element $g$ taking that root to the root with transporter $s'$, use the tree action of $sg(s')^{-1}$ in the representative stabilizer. This gives the desired right action by cancellation of the intermediate transporters. Take one common positive leaf depth $M$ across the finitely many trees and objects.

Choose integers $t_p\ge0$ satisfying
$$
t_{p'}\ge t_p+M\qquad\text{whenever there is a noninvertible arrow }p'\to p.
$$
For example multiply the longest strict chain length starting at the object by $M$. Choose a common integer $N$ with $N>2\max_p(t_p+M)+1$.

At each object $p$ connect the two indicated leaves of every path label by a fresh path of length $N-2(t_p+M)$, disjoint from all other connecting paths, using no other tree vertices. The two leaves are distinct even if the roots coincide. This gives a connected graph since the labels with $u=1_p$ connect every pair of roots. Its maximum degree is bounded by $\max(3,b(\mathcal A)+1)$ from the branching bound. The automorphism actions extend to the connecting paths by preserving positions.

To specify the remaining maps, view a label as a walk of common length $N$. Wait at the initial root for $t_p$ steps, descend to the indicated leaf in $M$ steps, follow the connecting path, ascend to the final root in $M$ steps and wait there for $t_p$ steps. For $c:p'\to p$ send roots by $v\mapsto vc$ and each position of the walk for $(u,a,b)$ to the **same time position** in the walk for $(uc,a,b)$ at $p'$.

For automorphisms this is the action already constructed. For a noninvertible arrow every position on a source tree, even a vertex shared by many walks, still corresponds to waiting at its transported root in the target graph. This uses the delay inequality at both ends. All remaining interior path vertices have a unique label and position. Every edge occurs in a walk and consecutive positions have adjacent or equal images. The rules compose literally by associativity, including when a position has collapsed to a root. Finally the image of $r_{1_p}$ under precomposition by $c$ is $r_c$. This proves faithfulness and completes Theorem 2. $\square$

## 5. Consequences for geometry

Consider exact planar minimum spaces of normalized incidence matrices. Each matrix has entries zero or $1/C$, with exactly $C^2$ nonzeros per column, a private singleton row per column, and row widths at most $L$. The variables are unit vectors in the plane, the cost is the largest norm of a row sum with its coefficients, and we require minimum $1/C$. Divide by simultaneous orthogonal transformations. Maps read columns contravariantly with composition respected literally and each nonsingleton row carried injectively onto a row.

The single-test theorem cited in Section 1 identifies two costs up to absolute factors with $1+\delta$. One is the minimum $1+C^2(L-1)$ realizing just the discrete diagram of all incoming arrows at each object under postcomposition. The other is the worst minimum cost over diagrams of finite nonempty flag complexes and simplicial maps, requiring in addition the persistent retractions of that theorem. In the upper bound $L$ is absolute. It follows that:

* Both costs for $\mathcal T_n$ and $\mathcal S_n$ are of order $2^n$. The lower bound already applies in any finite category having a faithful copy of the full transformation monoid at one object. This follows by restricting the graph action.
* For all finite EI categories both costs are of order $1+b(\mathcal A)$. The subgroup test uses only finite subgroup inclusions and composition of arrows. Thus uniformity of the geometric realization over any family of such categories is exactly uniform boundedness of those chain indices.

For the transformation monoids the fixed-subgraph argument is what gives the exact exponential lower bound without needing a classification of subgroups.
