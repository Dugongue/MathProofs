# Decision-tree depth for bipartite pseudoforests and biclique cores

Status: informal mathematical proof for review. No Lean audit. The result covers a sufficient graph class within the broader bipartite question.

Let G be a finite simple graph with vertex set V, and S a subset of V. Define the quadratic Boolean function f(x)=sum_{ij in E(G)}x_i x_j + sum_{i in S}x_i over F_2. Assume every connected component of G is a tree or has exactly one cycle, and every cycle is even. Then

  D(f)=C(f)=bs(f),

where D is deterministic decision-tree depth, C is certificate complexity, and bs is block sensitivity.

## Local formulas

At an input x, put y=Ax+1_S, where A is the F_2 adjacency matrix. Flipping bit i changes f exactly when y_i=1. Let Z={i:y_i=0}. The minimal sensitive blocks at x are the singletons {i} with y_i=1 and the edges {i,j} of G[Z]. To see this, the change on any block B is sum_{i in B}y_i+|E(G[B])| modulo 2. If B contains a sensitive singleton it need not be minimal; if B lies in Z and is sensitive, it contains an edge, whose two-bit flip is sensitive. Therefore

  bs_x(f)=|V\Z|+nu(G[Z]),

where nu is maximum matching size. A certificate must fix every sensitive singleton and a vertex cover of G[Z]; conversely those fixed bits suffice because the remaining free vertices are independent and have y_i=0. Thus

  C_x(f)=|V\Z|+tau(G[Z]),

where tau is minimum vertex-cover size. As G is bipartite, so is G[Z], and König's matching theorem gives C_x=bs_x for every x, hence C=bs.

## Pivot lemma

If the standard basis vector e_p belongs to col(A), then for either restriction f_b=f|_{x_p=b},

  bs(f_b)<=bs(f)-1.

Indeed fix an input of the branch, extend it with x_p=b, and let y,Z be as above. Restricting deletes p from the sensitive set and from G[Z]. If p is sensitive, the local bs drops by one. If p is not sensitive and deleting p lowers the maximum matching size, the same holds. Otherwise y+e_p is another attainable sensitive vector because e_p is in col(A). It has one more sensitive coordinate and zero set Z\{p}; its local bs is one more than the branch's local bs, so the latter is at most bs(f)-1. Taking maxima over branch inputs proves the lemma.

If v is a leaf with neighbor p, column v of A is e_p, so the lemma applies to p.

## Even-cycle base

Let G=C_{2k} with color classes E and O, each of size k. From (Ah)_i=h_{i-1}+h_{i+1}, ker A is spanned by 1_E and 1_O. Consequently the attainable vectors y are exactly those satisfying parity(y|E)=parity(1_S|E) and parity(y|O)=parity(1_S|O). Put phi_X=[k+|S∩X| odd] for X=E,O. If both defects vanish, y=1 is attainable, so bs=D=2k. If at least one defect is present, every attainable y has a zero; the local formula gives bs<=2k-1. With one defect, y=1 minus one coordinate of its class is attainable and has bs=2k-1. With two defects, choose adjacent i∈E,j∈O and y=1 minus those two coordinates; their zero set induces an edge, giving bs=(2k-2)+1=2k-1.

For the matching decision tree when a defect is present, choose a defective class X and query all k bits in the opposite class first. The residual function is a linear parity on X. Its coefficient vector has parity |S∩X|, because every queried opposite-class vertex has two neighbors in X. Since phi_X=1, that coefficient vector cannot be all ones, so at most k-1 further queries suffice. Hence D<=2k-1=bs. This also covers C_4.

## Induction

For an edgeless graph, f is parity on S and D=C=bs=|S|. A nontrivial forest has a leaf; applying the pivot lemma at its neighbor and inducting on G-p gives D<=bs, hence equality. Now consider a connected graph with one even cycle and at least one vertex off the cycle. It has a leaf v with neighbor p. Deleting p leaves components that are trees or have one even cycle, so by induction both restrictions have D=bs. The pivot lemma gives

  D(f)<=1+max_b D(f_b)<=bs(f).

The reverse inequality bs<=D holds for every Boolean function. Finally, for disconnected G, f is the XOR of component functions on disjoint variables. Certificate complexity adds because a certificate must determine each component separately; block sensitivity adds by assigning each disjoint sensitive block to one component it changes; and sequential decision trees give D at most the sum of component depths. These facts extend equality to all stated graphs.

A bipartite graph with multiple cycles in one component is outside this argument: a cyclic core may have no leaf, and the pivot step no longer applies. The theorem makes no claim about that class.

## Linear-time evaluation of the common value

The common value D=C=bs above is computable in O(|V|+|E|) integer operations from G and S. The following dynamic program also supplies an optimal block-sensitivity witness.

By the local formula, maximize over x∈F_2^V and a matching M of G the score

  sum_i y_i + |M|,  where y_i=s_i+sum_{j∼i}x_j mod 2,

subject to every endpoint of M having y_i=0. On a rooted tree, for a vertex v with parent p define F_v(a,b,z) as the maximum contribution of the subtree at v, excluding the parent edge's matching score, conditional on x_p=a, x_v=b, and the parent edge being selected in M exactly when z=1. For each child w, choose its x_w=b_w and edge choice z_w and add F_w(b,b_w,z_w)+z_w. Combine children one at a time while retaining only the parity P=sum_w b_w mod 2 and the number of selected child edges clipped at 2. At v require z+sum_w z_w<=1, set y_v=s_v+a+P mod 2, and require y_v=0 if v is matched. Add y_v. This gives every F_v state in O(deg v) operations, with eight boundary states. At a tree root maximize F_v(0,b,0) over b.

For a unicyclic component, root every tree attached to its cycle. At each cycle vertex v_i, combine those tree messages into a constant-size table indexed by x_i, the parity P_i of attached-neighbor x-values, and whether one attachment edge is matched. For the cycle edges let z_i record whether v_i v_{i+1} is in M. The local score adds the table value, y_i, and z_i, where y_i=s_i+x_{i-1}+x_{i+1}+P_i mod 2. Require at most one of the two incident cycle edges and an attachment edge to be matched, and require y_i=0 if any is. A cyclic transfer dynamic program uses the constant-size boundary state (x_{i-1},x_i,z_{i-1}); enumerate its constant number of initial states and close the cycle. Each cycle vertex takes constant work. Summing over components proves the stated linear bound. Backtracking the maximizing states reconstructs x and M.


## Extension: biclique cores with attached trees

The equality D=C=bs also holds when each connected component of G is obtained by attaching any finite collection of rooted trees to distinct or repeated vertices of one complete bipartite graph K_{a,b}; forest components are allowed. A component may have many cycles. This statement does not include a linear-time evaluation claim.

For the bare K_{a,b}, let c=|S∩L| and d=|S∩R| for its two sides, and put u=max(c,a-c), v=max(d,b-d). If p and q are the input parities on L and R, the sensitive-coordinate counts on the two sides are X∈{c,a-c} and Y∈{d,b-d}, chosen independently by q and p. The nonsensitive subgraph is K_{a-X,b-Y}. The local formulas above and König's theorem give

  bs_x=C_x=X+Y+min(a-X,b-Y)=min(a+Y,b+X).

Maximizing gives bs=C=min(a+v,b+u). Query all a left bits first: their parity fixes the right-side residual linear form, which uses at most v bits, so D<=a+v. Querying the right side first gives D<=b+u. Thus D<=min(a+v,b+u)=bs and equality follows.

For a component with attached trees, induct on its number of vertices. If an attached tree is nonempty, choose a leaf v and its neighbor p. The pivot lemma applies because column v of A is e_p. Deleting p leaves components of the same type: a vertex deletion of a biclique leaves a biclique or forest, and deleted tree pieces remain trees. Both restrictions have D=bs by induction, so D<=1+max_b bs(f_b)<=bs(f). The universal reverse bound completes the proof. Disconnected components combine as above.

More generally the same leaf argument works for any vertex-deletion-closed class of bipartite core graphs on which D=bs holds for all linear terms. The two base classes used here are even cycles with their path deletions and complete bipartite graphs. This is a transfer principle, not a proof for arbitrary bipartite graphs.
