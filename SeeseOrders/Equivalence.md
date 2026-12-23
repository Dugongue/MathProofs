# An equivalent linear description under nonuniversality

Fix a class of finite graphs from which ordinary vertex-set MSO with unary parameters and bounded copying does not transduce every finite graph. The following are equivalent.

1. Clique-width is bounded.
2. There is an MSO transduction supplying coordinates and equations over the binary field on each input. Two distinguished lists of coordinates are input and output copies of the original vertices. Each equation is homogeneous. Its support is given by a definable incidence between an equation vertex and the coordinates. The equations split into two sorts. In the first, each coordinate occurs in boundedly many equations. In the second, each equation uses boundedly many coordinates. Projecting the solution space onto the two lists gives exactly the graph of the original adjacency operator.
3. The graph of the adjacency operator has a description by the fixed subspace expressions of [the span theorem](Span.md), allowing generators indexed by tuples of sets and ordered lists of stable sets.

As throughout, a correct parameter assignment must exist on each input. The descriptions need not include an MSO test for correctness. In 2 even a coordinate occurring in only one equation can participate in a sum of unbounded length. Ordinary MSO need not be able to evaluate that sum.

For 2 implies 3 the first family of equation supports has bounded Littlestone dimension. A first positive query leaves only boundedly many possible supports, so the depth on that branch is bounded by the binary logarithm of their number. The second family also has bounded dimension since an all-positive path on distinct queries has length at most the support bound. Use one stable set per generator, taking the sum of the two spans. Take the orthogonal complement of their span and project. The implication from 3 to 1 is the span theorem.

## Constructing the equations

For 1 implies 2 use [Siebertz, Theorem 2.2](https://arxiv.org/abs/2611.36387) to supply a bounded-width clique expression with the vertices as leaves, retaining their origins. We spell out how to handle unordered unions of unbounded arity. Use the usual operations of vertex creation, disjoint union, recoloring and addition of all edges between designated labels. For a leaf below a node its current label at that node is MSO-definable by running the label updates on the path. Each child $s$ of $t$ has a map $\rho_s$ taking child labels to parent labels. At a disjoint union it is the identity.

For each union node $t$ let $J_t(i,j)$ indicate whether the remaining operations from that node to the root put an edge between two initially nonadjacent vertices of current labels $i,j$. This is definable by tracking the two labels and a single edge bit on the path. It works for hypothetical label pairs too. In particular every pair of leaves from different children of $t$ has final adjacency given by this table. Put $J_t=0$ at unary nodes.

For each node and label use a coordinate $u_t(i)$ for the sum of inputs at leaves currently bearing that label below the node. Initialize the vector at a leaf to the input in the created label and zero elsewhere. Use one equation per parent label to impose
$$
 u_t(i)=\sum_{s\text{ child of }t}\ \sum_{j : \rho_s(j)=i}u_s(j).
$$
For each nonroot node write $w_s$ for the vector obtained by applying this label aggregation just to that child, so $w_s(i)=\sum_{j : \rho_s(j)=i}u_s(j)$. This can be inlined.

Use a second vector $v_t(i)$ for the external contribution to a leaf of current label $i$ below $t$. Initialize it to zero at the root. Impose
$$
 v_s(j)=v_t(\rho_s(j))+
 \sum_i J_t(\rho_s(j),i)\big(u_t(i)+w_s(i)\big).
$$
The parent sum with the child contribution removed counts exactly the leaves below other children, as addition is binary. These other leaves first meet the given leaf at the union. The inherited term accounts for all leaves outside the parent. At a unary node there are no other children. By induction the output at a leaf is $v$ in its created label. All input assignments have unique internal solutions by the two traversals.

Put the upward equations in the first sort. Each upward coordinate occurs in its own defining equation and in at most one equation of its parent. Each input occurs just once at initialization. Put the downward equations and output equalities in the second sort. With a fixed number of labels their individual supports have bounded size, even though a parent coordinate can be used by arbitrarily many children. The displayed formulas describe incidence by tree adjacency and finite label tests. Repeated occurrences of a coordinate in a downward equation cancel in pairs by a bounded truth table. Empty graphs have the empty system. This proves 2.

The implications from 1 to 2 to 3 hold without nonuniversality. The converse uses nonuniversality essentially. Thus the full transduction conjecture would follow if every nonuniversal class admitted description 3. No such existence result for arbitrary inputs is assumed or proved here.
