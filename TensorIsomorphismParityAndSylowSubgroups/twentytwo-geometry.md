# Determinant comparison from unmatched diagonal signs

Work over $k=\mathbb F_3$. Let $x,y$ be diagrams of named based spaces, pins, linear maps and bilinear maps. Select any vertices on which determinant signs are wanted. All other vertices and their automorphisms are unrestricted. Use ordinary comparisons as a decision oracle. The ordinary diagram queries reduce to ordinary TI by the packing construction in *From adaptive ordinary decisions to exact counts and signed moments* and recalled in [the alignment proof](twentytwo-algebra.md).

**Theorem.** Suppose that in the supplied bases the source automorphism group contains a subgroup acting diagonally by signs on the selected vertices. Require on **each** selected vertex that its coordinate characters be distinct and that no four distinct coordinate characters sum to zero, writing sign characters additively over $\mathbb F_2$. Suppose the target admits such a subgroup too. They need not be matched, conjugate under a comparison, or even of the same order.

Then deterministic polynomial time with ordinary TI suffices to find the full affine binary space of joint determinant signs, including emptiness. For any attainable vector of signs one can also find the matrices on all selected vertices of a single comparison realizing those signs. No subgroup generators are needed. If all vertices are selected this gives the entire comparison.

On one selected vertex it suffices, for example, that each projected automorphism group contain the even diagonal signs in the given frame in dimension at least five. There is no independence requirement across vertices. In particular **odd** dependencies are allowed. For a three-slot tensor with all slots selected the hypothesis in given bases is testable directly. Solve the homogeneous binary system whose equations sum the three coordinate bits on each nonzero entry. On its solution space test that every two-coordinate and every four-coordinate sum within a slot is a nonzero functional. The theorem gives a reduction for this class of special-linear comparisons.

For example let $\Gamma$ be any simple bipartite graph without a four-cycle. Take spaces on the two vertex sets and the edges, and a tensor with nonzero entries precisely at $(a,b,ab)$ for the edges. Give the two vertex sets independent signs, and each edge the product of its endpoint signs. The edge characters are distinct. Four distinct edges with vanishing character sum would give a four-edge subgraph with every degree even, forcing a four-cycle. This includes bipartite incidence graphs of arbitrary simple graphs. The proof below does not assume that comparisons permute the coordinate lines.

The proof uses the Sylow idea in *Recovering global determinant signs by parity of local sign spaces*, also explained in [the short parity proof](twentytwo-parity.md). Instead of computing an exponential parity, it constructs small coordinate pieces that can be guessed one at a time. A separate argument recovers all signs even though these guesses need only cover some of the comparison matrices.

## A two-group observation

On an $n$-space every two-subgroup of $\mathrm{GL}_n(3)$ permutes a direct sum of planes, with one additional invariant line if $n$ is odd. Indeed for $n=2m+e$, $e=0,1$, a Sylow subgroup is obtained from Sylow subgroups on $m$ planes, a Sylow subgroup permuting the planes and signs on the residual line. The order check follows from $v_2(3^{2j}-1)=3+v_2(j)$ and $v_2(3^{2j-1}-1)=1$, by factoring successive differences of squares. Containment in a conjugate of this subgroup proves the observation.

Let a diagonal sign group $D$ preserve such a decomposition as a set. For an orbit of $s>1$ planes pick a nonzero character $\eta$ of the permutation image of $D$ on the orbit. This image is elementary abelian and acts regularly, since a point stabilizer in a transitive abelian group fixes every point. On the sum of the orbit planes there is an invertible operator intertwining the $D$ action with its twist by $\eta$. Multiply the plane indexed by $a$ in this regular action by the sign $\eta(a)$. Consequently the $2s$ weights there, counted with multiplicity, pair into $s$ pairs of sum $\eta$. These are weights among the original coordinate list, with their multiplicities. Indeed commuting involutions split over $k$ and every invariant subspace splits into its intersections with their common eigenspaces.

In particular under the source hypothesis each plane is individually invariant and is spanned by coordinate vectors. Two disjoint pairs with the same sum would contradict the four-character condition. The invariant line is also a coordinate line.

We need a weaker target condition. Allow at most one repeated weight, occurring twice, with every other weight simple. Require that every nonzero character occur as the sum of at most two unordered pairs of coordinate positions. Then every orbit has at most two planes by the same argument. Each orbit sum is a coordinate subspace except possibly for the repeated weight. If the two-dimensional common eigenspace is split between two different orbit sums, merge those two sums. This gives an upper bound of **eight** on the dimension of a merged sum, from merging at most two sums of dimension at most four. After merging, all sums are coordinate subspaces and so are their complementary sums.

The weaker condition holds upon restricting a group with the original hypothesis by one sign equation. Indeed restriction identifies characters modulo a space of dimension at most one. Before restriction every nonzero sum of two distinct positions occurs at most once, since equal pairs sharing one position would give repeated weights. Thus a single identification produces at most one repeated pair and each remaining nonzero pair sum has at most two preimages in the original character group. The bounds persist on deleting any coordinate positions.

## Finding one comparison on selected spaces

Suppose we have the source hypothesis and the weaker target condition. Use any bases with these properties. We may work with specified direct summands rather than whole vertices, by naming their projections and restricting the selected actions to the summands. A split subspace here means a subspace together with a chosen complementary subspace. Comparing the corresponding projection operators enforces both choices.

If a comparison exists, choose one in the proof only. In the projection of the source automorphism group on the selected spaces, the source diagonal subgroup and the transported target diagonal subgroup are two-subgroups. Conjugate the latter into a common Sylow subgroup with the former, adjusting the comparison by a source automorphism lifting that conjugation. This is possible even if the original groups on unselected vertices have arbitrary order.

Apply the two-group observation on each selected source space to this common Sylow subgroup. All its planes and its possible residual line are source coordinate spaces. Their images under the adjusted comparison form a decomposition permuted by the target diagonal subgroup. Group the images into coordinate sums of dimension at most eight as above. The corresponding source sums are still coordinate spaces. Thus some comparison identifies partitions into split coordinate pieces of size at most eight. No knowledge of these partitions was assumed.

Take the first unprocessed source coordinate. Try all coordinate sets of size at most eight containing it in its current space, and all target coordinate sets of matching size. Use ordinary TI to test the extra marks matching the projections onto these sets along their coordinate complements. Keep any success and put the matched piece aside. The diagonal groups on both sides preserve all these projections. Consequently their restrictions to the unprocessed complements still have the required properties. The existence argument applies anew, even if this successful mark did not belong to the first partitions in the proof.

After polynomially many such steps all selected spaces are split into matched pieces of bounded dimension. Find the actual map on each piece in turn by trying all invertible matrices there and pinning the corresponding vector images in ordinary queries. Each retained choice has a completion. The result is the selected part of a genuine comparison, which suffices to read its signs. Retain all marks during this procedure. The number of tests is polynomial since the piece bound is absolute.

## Recovering the whole sign image

Return to source self-comparison. Write $H$ for its automorphism group and $\sigma$ for the list of selected binary determinant bits. Form a chain $H=H_0\ge H_1\ge\cdots$ by fixing each selected coordinate projection in turn, one line at a time, always with its coordinate complement. At each node the original diagonal group is still present. View the already marked lines and the remaining coordinate complements as separate spaces. Let $E$ be the next rank-one coordinate projection, extended by zero off the remaining complement in its vertex.

Every element of $\sigma(H_i)$ occurs on a Sylow two-subgroup of $H_i$ chosen so that its projection on selected spaces contains the original diagonal group. Indeed a Sylow subgroup in the projected group containing that diagonal group lifts to the image of a Sylow subgroup upstairs by taking the inverse image and comparing orders. The sign image of any Sylow subgroup is full since the index is odd. On the remaining complement the planes of this Sylow action are coordinate planes by the source hypothesis. Hence for every wanted sign there exists a representative $h$ for which
$$
h E h^{-1}
$$
is supported on at most two coordinate positions of the remaining complement, in both rows and columns. This follows because the coordinate projection acts within one plane or the residual line and the group permutes those pieces.

Try every such rank-one idempotent $F$ on one or two positions, zero elsewhere. Test by ordinary comparison whether some $h\in H_i$ takes $E$ to $F$ by conjugation. For each success we need one representative on the selected spaces. The source retains the full diagonal subgroup. On the target restrict the diagonal subgroup by requiring equal signs at the two positions of $F$ if there are two. This preserves $F$ and costs at most one binary equation **in total**, even across all vertices. Thus the weaker target condition holds on every selected space. On the two positions choose a basis of the image and kernel of $F$, which does not change the weights since the restricted action there is scalar. All old marked lines are unchanged. Apply the preceding search to get the selected matrices of one such $h_F$.

The entire branch is $h_F H_{i+1}$ because $H_{i+1}$ centralizes $E$ inside $H_i$. Consequently
$$
\sigma(H_i)=
\bigcup_{F\ \mathrm{successful}}
\big(\sigma(h_F)+\sigma(H_{i+1})\big).
$$
The inclusion from left to right uses the Sylow representatives, and the reverse follows from genuine feasibility. There is just one chain to continue. The temporary restriction on the target signs for a branch is discarded before moving to the next node.

At the end all selected matrices are diagonal signs. Find generators of their joint image by fixing successive diagonal entries to one and testing at each stage whether the next can be minus one. In a successful test complete the remaining entries greedily with ordinary decisions. These representatives generate by the kernel chain. Together with the recorded $h_F$ this gives selected matrices of actual source automorphisms whose sign vectors span $\sigma(H)$. Products realizing any vector follow by binary linear algebra.

Finally find the selected part of one original cross-comparison by the first search, or report emptiness. Its sign vector translates $\sigma(H)$ to the full answer. Right composition with the products just obtained realizes any requested signs on the selected spaces.

## A weaker requirement on the second input

The target of the original cross-comparison only needs the one-comparison search. In particular, on each selected target vertex it suffices that each nonzero pair sum have at most $b$ representations and the total excess of weight multiplicities over one be at most $c$, for absolute constants $b\ge1,c\ge0$. Indeed each plane orbit has size at most $b$. When an eigenspace of dimension $e$ is spread over several orbit sums, merge the sums containing parts of it, treating the residual line as a separate summand. At most $e-1$ mergers are needed. Thus at most $c$ mergers suffice in total and every resulting piece has dimension at most $2b(c+1)$. The conditions persist on coordinate complements. The self-comparison chain still uses the stronger initial hypothesis on the source.

The proof does not require an automorphism search on unselected spaces. It supplies no construction of the initial coordinate systems when the diagonal groups are hidden and does not address arbitrary rigid diagrams where those groups may be trivial.
