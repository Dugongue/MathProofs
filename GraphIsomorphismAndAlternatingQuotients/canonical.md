# Canonizing graphs with hidden flips and exceptional vertices

## 1. Results

All graphs are finite, simple and possibly vertex-colored. Colors have fixed names. A canonical labeling coset consists of all bijections to a chosen numbered copy, represented by one bijection and generators of the automorphism group. The copy must be identical on isomorphic inputs. We give deterministic algorithms. Write $n$ for the graph order and fix a nonnegative integer $d$.

A flip on a partition into $t$ parts chooses an arbitrary symmetric zero-one matrix on the parts. An entry one complements adjacency between those parts, including within a part for a diagonal entry. Loops are never introduced.

**Theorem 1.** Suppose that after deleting at most $k$ vertices, the graph is a flip on at most $t$ parts of a graph of maximum degree at most $d$, with $t\ge1$. A canonical labeling coset can be computed in time
$$
                 2^{O_d(t(k+1))} n^{O_d(1)}.
$$
The deletion set, the partition, the entries of the flip and the sparse graph are all unknown. The exponent on $n$ is independent of both $t$ and $k$. For a version without any parameter input, there is one canonization algorithm with this bound for the minimum feasible product $t(k+1)$.

In particular, a binary symmetric perturbation of rank at most $r$ on the undeleted graph gives the bound $2^{O_d(2^r(k+1))}n^{O_d(1)}$. Its diagonal may be arbitrary. Indeed a rank-$r$ matrix has at most $2^r$ row types, and symmetry makes it constant on pairs of row types. A second bound for the same case is given in Section 6.

We use the following separate result, which does not require a perturbation.

**Theorem 2.** Given a distinguished set $D$ such that the graph outside $D$ has maximum degree at most $d$, let $b$ be the largest multiplicity in $D$ of a vertex color, with $b=0$ for $D=\varnothing$. Canonization respecting $D$ takes time
$$
                      2^{O(b)} n^{O_d(1)} .
$$
Edges inside $D$ and across the cut are unrestricted. Without a distinguished set, canonization takes $2^{O_d(k)}n^{O_d(1)}$ time for deletion distance $k$ to maximum degree $d$.

Thus a distinguished interface may contain arbitrarily many vertices even when $b$ is small. With no colors the second conclusion is polynomial for $k=O(\log n)$. For a fixed sparse degree the first theorem is polynomial whenever $t(k+1)=O(\log n)$.

**Context.** [Bouland, Dawar and Kopczyński, Section 4](https://arxiv.org/pdf/1406.4718#page=6) already treat deletion to bounded degree and also establish fixed-parameter tractability for elimination distance. We address the explicit single-exponential dependence for deletion and the additional unknown dense perturbation. We do not obtain this dependence for elimination distance. The use of similarity of neighborhoods to recover a sparse description has precedent in [A New Perspective on FO Model Checking of Dense Graph Classes](https://arxiv.org/abs/1805.01823). The issue for canonization is to obtain a construction invariant under every isomorphism, allowing arbitrary incidences to deleted vertices. The proofs below give a quantitative reduction with a bounded exceptional set, followed by a way of treating all the incidences jointly.

## 2. Canonizing an unordered collection of strings

We use two established algorithms.

* [Babai and Luks, Theorem 3.5 and Corollary 3.6](https://ix.cs.uoregon.edu/~luks/CanLabel.pdf#page=6) give polynomial-time string placement and graph canonization under permutation groups of bounded composition width. The group is supplied by generators. We use a canonical string representative on a fixed ordered coordinate set and its entire transporting coset. We need no assertion of ordinary lexicographic minimality.
* [Schweitzer and Wiebking, Theorem 17](https://arxiv.org/pdf/1806.07466#page=23) canonize combinatorial objects built by tuples and sets with vertices and labeling cosets as atoms. The bound is singly exponential in the largest orbit size of the input labeling group and polynomial in the representation size. This allows many constraints on the same vertices, including constraints represented by different cosets.

We use standard polynomial-time permutation group algorithms for orbits, stabilizer chains, generator reduction, images and lifting through induced actions. Where an algorithm depends on a choice of generators of a group already on ordered points, a deterministic generating list depending only on the group suffices. For example use the chain fixing successive points and for each point orbit take the lexicographically first permutation in each transversal coset. This permutation is obtained by greedily fixing images of successive points via point orbits and stabilizers. These transversals generate by the chain. This also gives an unambiguous serialization of any labeling coset in ordered coordinates by recording its least member and its group in this format.

**Lemma 3.** Let $B$ be an ordered coordinate set, and $\Gamma\le\operatorname{Sym}(B)$ a group for which canonizing a string, with the full transporter, is polynomial-time under every supplied subgroup of $\Gamma$. Let $U$ be a set of names in ordered color classes of size at most $b$. Each name $u$ has a string $s_u$ on $B$. Under the independent initial actions of $\Gamma$ and arbitrary permutations within each name color, one can canonize the array and compute its entire labeling coset in $2^b$ times a polynomial in the input size and the cost of one string call.

**Proof.** Give each name color its own consecutive block of output positions. Process colors in order. For the current color take all subsets $W$ of its names in order of cardinality. The state is a canonical array of all preceding colors followed by the rows in $W$ and the full coset of labelings giving that array. Labelings include a coordinate permutation in $\Gamma$ and a color-preserving bijection of the names currently present to their positions. The empty state for a color is inherited from the preceding full state. Initially retain all of $\Gamma$.

For nonempty $W$ try each $u\in W$ as last row. Use the state for $W\setminus\{u\}$. Apply a representative to the coordinate positions of $s_u$, then canonize this row under the projection to $B$ of the stabilizer of the canonical preceding array. Lift the resulting transporter through the projection, retaining its kernel. Append the row and place $u$ last. The previous rows stay unchanged, since each change of coordinates is accompanied by its allowed permutation of preceding names. Take the lexicographically first of the resulting candidate arrays in the common coordinates.

Each candidate for a fixed last name is independent of the chosen representative, by the subgroup string canonizer. The family of candidates is carried to itself under an input equivalence, so the result is canonical. To see that retaining the ties gives **every** labeling to the result, consider any such labeling with last name $v$. Its prefix equals the winning prefix. This is a canonical prefix for some last choice $u$. The arrays obtained by deleting $u$ and $v$ are equivalent since each admits a labeling onto this prefix. By induction the canonical prefix for deleting $v$ is the very same one and its coset contains the restricted labeling. The last rows are then in the same orbit of the projected prefix stabilizer. Therefore the branch for $v$ also gives the winning row and retains this labeling.

The union over ties is consequently a coset. Generate its output stabilizer by the branch output subgroups and differences of representatives from one fixed representative. Reduce generators before storing the state. The sum of the state counts is at most the number of colors times $2^b$, and every transition uses only polynomial overhead and one string call. $\square$

The projection in this lemma is important. While the preceding names can have a large symmetric group, their permutations are coupled to actual coordinate permutations by the prefix. Only the projected group needs to be tractable for strings.

## 3. A component with moving external names

For a connected graph $C$ of degree at most $d$, attach one binary string on $V(C)$ for each $u\in D$, recording adjacency to $u$. For now omit the edges inside $D$. Include the original colors on $C$ and the ordered color blocks on $D$.

Choose a root of $C$, canonize the rooted colored graph and recover its automorphism group by bounded-valence canonization [Babai and Luks, Section 4](https://ix.cs.uoregon.edu/~luks/CanLabel.pdf). The root stabilizer and every subgroup have bounded composition width in terms of $d$. Indeed the chain fixing consecutive balls pointwise has successive actions embedded in products of symmetric groups on at most $d$ letters by recording the permutations of the neighbors of each fixed vertex. Intersect the chain with any subgroup and refine each product by its coordinate kernels. The resulting factors are subgroups of symmetric groups of bounded order. Thus Lemma 3 applies in the rooted canonical coordinates, even if the unrooted component has additional automorphisms.

Try all roots. Retain the least rooted graph and array code and all labeling cosets giving it, forgetting the root designation on the input. This yields a canonical model of the unrooted component with its incidence array and a full labeling coset on $V(C)\sqcup D$. Indeed an isomorphism to the winning model necessarily takes some root to its distinguished position, and the trial of that root includes this isomorphism by canonicity of the rooted model. Combine ties as in Lemma 3.

Write $R_C$ for the numbered graph and incidence array and $\Lambda_C$ for the projection of its labeling coset to the names $D$, with target the common color-block order. Keep the full coset as auxiliary data. For a specified color-preserving bijection $\eta:D\to D'$ a comparison of two such components extending $\eta$ exists precisely when
$$
             R_C=R_{C'},\qquad
             \Lambda_C=\{\lambda'\circ\eta: \lambda'\in\Lambda_{C'}\}.
             \tag{1}
$$
Necessity follows by composition. For sufficiency choose agreeing name labelings and lift each to the corresponding full coset. Comparing the full labelings gives the desired comparison. All such lifts are computable by permutation group operations.

This is a direct way to implement the component step. [Babai and Luks, Section 4.2](https://ix.cs.uoregon.edu/~luks/CanLabel.pdf#page=8) already discuss a bipartite placement approach exponential in the outward degree and also describe the applicability of Miller's stronger bounded-composition-width method. We do not claim a new bounded-width bipartite complexity bound. The subset proof works with an abstract subgroup string procedure and keeps the external labeling coset available for gluing.

## 4. Simultaneous gluing and unmarked deletion

Build one object on $D$. Include its induced colored graph and the multiset of pairs $(R_C,\Lambda_C)$ over the components outside $D$. The first coordinate is fixed data, including the entire numbered incidence array. The second is a labeling coset atom on $D$. Multiplicities can be recorded as integer tags on distinct records. Fixed data can be encoded by ordered tuples and fixed tags. Their total size is polynomial.

Apply the combinatorial object theorem of Section 2 using all labelings that place colors of $D$ in the specified blocks. The largest orbit has size at most $b$. By (1), comparisons of this object are exactly the restrictions of graph comparisons preserving $D$. For the reverse inclusion match equal records including all multiplicities, lift the matching separately on every component and use the common name comparison throughout. There are no edges between different components outside $D$.

Here are explicit details for the output graph. In the canonical coordinates of $D$, sort the records using the ordered coset serialization. For each record take the least member of its name coset as a map from these coordinates to the external positions of $R_C$. Attach the numbered internal vertices of $R_C$ with incidences pulled back by that map. Use consecutive copies for repeated records. This prescription gives identical adjacency matrices for every input in the same isomorphism class. Lifting the chosen map through the stored coset gives a witnessing labeling.

To obtain all automorphisms lift generators of the name stabilizer via (1). Its kernel consists of the independent internal automorphisms fixing the names and the permutations of components equivalent over fixed names. Generate the former from each full coset by a pointwise stabilizer, and lift swaps of equivalent components by (1), using inverse maps for the return direction. These generate since removing the component permutations leaves independent internal automorphisms. This proves the distinguished-set assertion, also for empty graphs or empty sides by omitting the corresponding data.

For unmarked deletion, branch at any vertex having at least $d+1$ neighbors in the current graph. Choose $d+1$ of them. Every feasible deletion must hit these vertices together with their center. Try deleting each of the $d+2$ vertices in turn. Stop once the degree bound holds or the budget is exceeded. Increasing the budget to the first successful value $k$ takes $(d+2)^{O(k+1)}n^{O(1)}$ time. The family of distinct successes then consists of **all** minimum deletion sets. For any such set one can follow a branch within it until success, which cannot occur before all its elements have been removed. This is why the arbitrary choices of local obstructions cause no dependence on input labels.

Canonize with each such set distinguished. Take the least colored result including the distinction, then forget that extra color. Combine all tied cosets by differences of representatives. Every isomorphism to the resulting graph is included, since the inverse image of the winning distinguished set is again a minimum deletion set and its marked instance attains that same record. This proves Theorem 2.

## 5. Recovering a sparse graph without the hidden partition

We give an invariant construction. The proof refers to a feasible deletion set $D_0$ and feasible partition of its complement only for the estimates. Call the parts true types. Write $F_{ij}$ for the flip entries, and $N(v)$ for open neighborhoods in the **original** graph.

Set
$$
       \ell=k+2d+2,\qquad m=3\ell+2d+2 .
$$
Call vertices close if $|N(u)\triangle N(v)|\le\ell$, including a vertex as close to itself. A vertex is active if it has more than $k$ close vertices. Make an auxiliary graph on active vertices by joining distinct close pairs. Let its connected components be the clusters. Ignore colors in these definitions.

Call a true type large if it has more than $m$ vertices. Call a vertex regular if it is outside $D_0$ and belongs to a large true type. The number of other vertices is at most
$$
                         a=k+tm.
$$
The following three observations control the construction.

1. Vertices outside $D_0$ in the same true type are close. There are at most $k$ exceptional columns in $D_0$, at most $2d$ disagreements from sparse edges and at most two diagonal positions. Thus every regular vertex is active and all vertices of any one large type lie in the same cluster. There are at most $t+k$ clusters, since the active vertices of each true type form a clique and a cluster containing none of these vertices must lie in $D_0$.
2. Two regular vertices in the same cluster have identical flip rows **on all large types**. In a path joining them replace every vertex of $D_0$ by a close vertex outside $D_0$, which exists by activity. This replacement need not itself be active. Consecutive vertices of the resulting sequence outside $D_0$ have neighborhood distance at most $3\ell$ by the triangle inequality. If their flip rows differed at a large type $J$, the distance would be at least $|J|-2d-2>3\ell$ just on its columns. Equality on large types therefore propagates along the sequence. By symmetry the flip bit between two regular vertices depends only on their clusters, including when the clusters agree.
3. Call a cluster good in this proof if at least nine tenths of its vertices are regular. It has more than $m$ vertices because it contains an entire large type. For two good clusters take the majority adjacency bit on their ordered Cartesian product, including the zero diagonal if identical. This bit equals the flip bit for their regular vertices. At least $81/100$ of the pairs have regular endpoints. The fraction of all pairs lost to sparse edges and diagonal exceptions is at most $(d+1)/(m+1)< 1/4$. Hence more than half agree with the asserted bit. The union of clusters failing the nine-tenths condition has size at most $10a$, by counting their nonregular vertices.

For **all** cluster pairs take the majority bit with ties resolved as zero. Complement the indicated pairs of active vertices, skipping loops. Leave all pairs involving inactive vertices alone. Add one marker vertex per cluster in a separate color palette. Join a marker to its cluster, encode its diagonal majority bit in its color and join two distinct markers when their majority bit is one. Keep the original vertex colors on a disjoint palette. Denote the resulting graph by $H$.

The transformation is isomorphism equivariant. It is also reversible by the marker data. Every comparison of $H$ induces a comparison of the original graph, and every original comparison extends uniquely since the clusters and their bits are intrinsic. Thus a canonical labeling of $H$ gives one of the original graph by undoing the complements and retaining original vertices in induced order. The automorphism group projects exactly.

For the estimate delete the markers, the nonregular vertices and the vertices in clusters failing the nine-tenths condition. At most
$$
                        t+k+11a
$$
vertices have been deleted. On the rest the majority bits undo precisely the true flips, so the graph has maximum degree at most $d$. Neither the estimate nor the algorithm needs a test for which clusters are good. Apply Theorem 2 to $H$ with no deletion set supplied. This proves the first bound of Theorem 1.

In fact the construction and its inverse are valid for every choice of $\ell$ on every graph. For a parameter-free version run stages $j=1,2,\ldots$. At stage $j$ take all pairs $0\le k\le n$, $1\le t\le\max(1,n)$ with $t(k+1)=j$. For each construct $H$ and try the degree-deletion algorithm with budget $t+k+11a$, computing the minimum within the budget on success. Stop at the first stage with a success, breaking ties by the ordered pair $(k,t)$. These tests are invariant even when the candidate parameters do not describe any true flip representation. Every success canonizes a reversible encoding and the first stage of success is no later than the optimal feasible product. This proves the claimed running time. Early success does not certify that the guessed flip representation exists.

## 6. A second bound for low binary rank

Suppose that on an unknown set of at least $n-k$ retained vertices the off-diagonal adjacency matrix is the sum over $\mathbb F_2$ of a graph of maximum degree $d$ and a symmetric matrix of rank at most $r$. For this case one also has time
$$
                2^{O_d(k)} n^{O_d(r+1)} .
$$
This alternative can be useful when $r$ is fixed and $k$ is large. It permits exact recognition of the stated representation bound.

For a symmetric matrix $M$ of rank $s$ there is an invertible principal submatrix $P=M[I,I]$ of order $s$. Indeed the images of the coordinate vectors span the quotient by the radical of the associated form. Choose a basis among them and restrict the form to that basis. Then
$$
               M=M[:,I] P^{-1} M[I,:]
$$
by coordinates in the nondegenerate quotient, also in characteristic two.

Try every ordered tuple $I$ of $s\le r$ distinct prospective retained vertices. Guess the diagonal bits there and for each pivot its at most $d$ sparse neighbors among all vertices. This determines a row matrix $W$ on the whole input by toggling the guessed positions of the pivot adjacency rows and supplying the diagonal. Require $P=W[:,I]$ to be symmetric and invertible. Use the empty basis for zero rank. On all vertices form $W^\mathsf{T}P^{-1}W$ and toggle its off-diagonal entries in the graph. In the successful trial for a true representation the matrix is correct on the retained vertices, irrespective of its entries elsewhere.

Test for degree deletion within budget $k$ in this toggled graph with the pivots protected from deletion. Use the same branching proof as before, omitting protected vertices from the deletion choices. Any success gives a representation on the remaining vertices by restricting the computed matrix, and a true representation has a successful trial. For canonization label each vertex additionally by its column of $W$, mark pivot positions in order and include $P$ in the record. Apply the marked part of Theorem 2 to all minimum successful deletions for each trial. These data determine the original graph by undoing the toggles. The whole family of trials is invariant, so the least result and the tied labeling cosets again give a canonical copy and the full automorphism group. There are at most $2^{O(r)}n^{O((d+1)r)}$ trials after replacing $r$ by $\min(r,n)$. This proves the bound.

The algorithms leave the unrestricted graph isomorphism problem open. In particular the degree dependence comes from bounded-composition-width string placement, and the single-exponential dependence in Theorem 1 is on the product $t(k+1)$.
