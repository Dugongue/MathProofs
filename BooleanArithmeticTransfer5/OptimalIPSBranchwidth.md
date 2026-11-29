# Optimal IPS refutations from bounded branchwidth

A binary affine system of bounded row-matroid branchwidth admits deterministic search for a globally smallest and shallowest unrestricted IPS refutation. The same search counts all minimum contradiction supports and can enumerate them with polynomial delay. It constructs a satisfying assignment when the system is consistent. A decomposition of the coefficient matrix alone suffices for every right-hand side.

## Setup and result

Let \(A\in\mathbb F_2^{m\times n}\) and \(b\in\mathbb F_2^m\). The inputs to IPS are the polynomials \(f_i(x)=a_i\cdot x+b_i\), where \(a_i\) is row \(i\) of \(A\), and the optional Boolean polynomials \(x_j^2-x_j\). An IPS refutation has polynomial identities \(C(x,0)=0\) and \(C(x,F(x))=1\). The gates of the unrestricted division-free arithmetic circuit have fan-in two. Count arithmetic gates and their maximum depth, with constants, variables and polynomial placeholders at depth zero. [Grochow and Pitassi, Definition 1.1](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf).

Give row \(i\) the vector \(v_i=(a_i,b_i)\), and append a distinguished leaf \(*\) with vector \(e=(0,\ldots,0,1)\). Keep leaf identities distinct even when vectors coincide. A branch decomposition is an unrooted subcubic tree whose leaves are in bijection with these vectors. For a cut with sides \(X\) and \(\bar X\), write \(U_X=\operatorname{span}\{v_i:i\in X\}\) and \(B_X=U_X\cap U_{\bar X}\). Its width \(w\) is the maximum of \(\dim B_X\) over edges, using the intersection-dimension convention.

Given a width-\(w\) decomposition, one can find a satisfying assignment or a minimum-size and minimum-depth IPS refutation in \(O^*(4^w)\) time. Here \(O^*\) suppresses polynomial factors in the input bit length. The solver also computes the count of distinct minimum-cardinality supports and can generate one gate-optimal refutation per such support with polynomial delay after preprocessing. It needs no previously supplied refutation. For minimum possible width as the parameter, the algorithm remains fixed-parameter tractable when the decomposition must be found.

More precisely, the dynamic program minimizes any given nonnegative integral row costs over subsets \(S\) satisfying \(\sum_{i\in S}v_i=e\), and counts and enumerates the minimizing subsets for those costs. Use cost one on each row to obtain optimal IPS gate count and depth. For arbitrary costs the output objective is subset cost.

## Why minimum contradiction support gives exact IPS optima

If a subset \(S\) has \(\sum_{i\in S}v_i=e\), the XOR of its affine-polynomial placeholders satisfies both IPS identities. A balanced binary XOR tree has \(|S|-1\) gates and depth \(\lceil\log_2|S|\rceil\). To build the tree, divide a list of \(k\) selected rows into blocks of sizes \(\lfloor k/2\rfloor\) and \(\lceil k/2\rceil\) recursively, with one row as a leaf. The empty subset cannot reach \(e\).

Conversely, take the distinct affine placeholders in the output cone of any valid IPS circuit. The corresponding affine equations have no common solution over \(\mathbb F_2\). A common solution would also satisfy every Boolean polynomial and hence would make the two IPS identities give different values at the same evaluation. An inconsistent affine system over \(\mathbb F_2\) has a row combination with zero coefficient vector and right-hand side one, by Gaussian elimination. Thus the affine leaves contain a subset summing to \(e\).

A binary circuit with \(g\) gates in its output cone has at most \(g+1\) distinct leaves. Indeed, the underlying connected graph has at least \(g+h-1\) edges when there are \(h\) leaves, and there are at most \(2g\) incoming wires. An output of depth \(d\) depends on at most \(2^d\) distinct leaves by induction on depth. If \(k\) is the smallest cardinality of a subset reaching \(e\), every IPS circuit thus has at least \(k-1\) gates and depth at least \(\lceil\log_2 k\rceil\), even with nonlinear uses of placeholders. The balanced XOR tree attains both bounds simultaneously. If no subset reaches \(e\), Gaussian elimination returns a solution of \(Ax=b\).

## Exact search on the decomposition

Suppress degree-two unrooted vertices and subdivide the edge incident to \(*\) with a root, orienting edges away from it. This gives a binary rooted tree. Trivial empty input is solved by returning the zero assignment. For each rooted subtree let \(X\) be its leaf set. A partial selection from \(X\) that extends to a zero sum over all leaves has current sum in \(B_X\), because its sum equals the sum of the complementary selection. Require \(*\) to be selected and charge it cost zero. The resulting full zero-sum selections correspond one-to-one to subsets of real rows summing to \(e\).

At a node with leaves \(X\), store for each \(s\in B_X\) the minimum cost \(D_X(s)\) of a subset of its leaves with sum \(s\) and the required inclusion of \(*\) whenever present. Store \(+\infty\) if the subset does not exist. At a real leaf consider exclusion with sum zero and inclusion with sum \(v_i\), whenever the sum lies in \(B_X\). At the distinguished leaf consider only inclusion. If different choices yield the same sum and minimum cost, keep their counts separately. This includes a zero vector with zero inclusion cost.

Suppose an internal node has children with disjoint leaf sets \(Y,Z\) and has \(X=Y\cup Z\). If a subset of \(X\) has sum \(s\in B_X\), the subset's child sums \(a,b\) belong to \(B_Y,B_Z\). For example \(a=s+b\) belongs to \(U_{\bar X}+U_Z=U_{\bar Y}\), as well as to \(U_Y\). Conversely, combining disjoint subsets from the children with \(a+b=s\) gives the requested parent sum. Induction therefore proves
\[
 D_X(s)=\min_{\substack{a\in B_Y,\ b\in B_Z\\a+b=s}}
               \bigl(D_Y(a)+D_Z(b)\bigr).
\]
For each state count all its minimum-cost subsets by multiplying the two child counts at each minimizing finite pair, then summing over minimizing pairs. The child states of a subset are determined by its restriction to the children, so this counts every subset exactly once. At the root use state zero. All costs and counts fit in polynomially many bits because there are at most \(2^m\) subsets and all input costs are explicit nonnegative integers.

Keep the minimizing pairs for each finite state if enumeration is requested. With the root state fixed, visit internal nodes in a fixed parent-first order. At each node select one of its minimizing pairs, thereby fixing the states at its children, and at each leaf select its minimizing inclusion or exclusion. Each prefix of these choices extends to a full optimum because all recorded transitions have finite compatible subproblems. A depth-first traversal of the choices has depth \(O(m)\), with no dead ends between solutions. For an explicit fixed-order list at each state, moving between outputs takes a polynomial number of operations, including reading the selected rows and writing the balanced XOR proof. This enumerates supports rather than all circuit realizations of the same support.

## Running time and local refinement

Compute all the span and intersection bases by Gaussian elimination. Each table has at most \(2^w\) states. The Cartesian product of two child tables has at most \(4^w\) pairs, giving the stated bound with polynomial overhead for exact integer operations and vector arithmetic. An implementation can enumerate just the linear relation
\[
 R_X=\{(a,b,s)\in B_Y\times B_Z\times B_X:a+b=s\}.
\]
If \(\eta_X=\dim R_X\), a basis obtained by Gaussian elimination enumerates \(2^{\eta_X}\) triples. Thus the exponential work of the transitions is bounded by \(\sum_X2^{\eta_X}\). The relation is also the kernel of the sum map on \(U_Y\oplus U_Z\oplus U_{\bar X}\), with elements viewed as triples and the sum of these three subspaces as codomain. To see this, any zero-sum triple has each component in the intersection of its own span and the sum of the other two spans. Consequently
\[
 \eta_X=\dim U_Y+\dim U_Z+\dim U_{\bar X}
                -\dim U_{Y\cup Z\cup\bar X}.
\]
Projection to the child pair is injective on \(R_X\), so \(\eta_X\le 2w\). The value and count tables use \(O^*(2^w)\) storage. Keeping the transitions for polynomial-delay enumeration may also use storage proportional to the number of enumerated relation triples.

The width parameter can be supplied or discovered. Jeong, Kim and Oum give a fixed-parameter algorithm that finds a branch decomposition of a represented subspace arrangement of width at most a given bound, or determines that no such decomposition exists. Apply it to the spans of the individual vectors, including any zero subspaces. Trying the bounds in increasing order finds a decomposition in time fixed-parameter tractable in the optimal width. The \(O^*(4^w)\) expression describes the search after a decomposition is available and does not include the decomposition finder. [Jeong, Kim and Oum, Theorem 1.1](https://drops.dagstuhl.de/storage/00lipics/lipics-vol107-icalp2018/LIPIcs.ICALP.2018.80/LIPIcs.ICALP.2018.80.pdf).

A branch decomposition of just the coefficient rows \(a_i\) works for every \(b\). Attach \(*\) by subdividing any edge, with the one-row case handled by a two-leaf edge. For each old cut, dropping the last coordinate maps the new intersection into the old intersection and has kernel dimension at most one. Each new edge either lifts an old cut or isolates \(*\). Therefore an original width of \(w_0\) gives augmented width at most \(w_0+1\), uniformly in the right-hand side.

## A width-one family with growing optimum

For \(n\ge1\), take two copies of each row in
\[
 x_1=0,\qquad x_i+x_{i+1}=0\ (1\le i<n),\qquad x_n=1.
\]
The \(n+1\) distinct augmented row vectors are linearly independent. Indeed, the equations for vanishing coefficient coordinates force all row-combination bits equal, and the last coordinate then forces them all zero. They sum to \(e\). Thus these representatives with \(e\) form one minimal dependence. Every genuine split of its classes has intersection dimension one, as the two sides are independently ranked and the union has rank one less than its cardinality. Place each duplicated row pair in a two-leaf subtree of any branch decomposition of the classes and \(*\). Each additional edge isolates a single row, so the width stays one.

To reach \(e\) one must take one copy from each of the \(n+1\) row classes. Hence there are \(2^{n+1}\) optimum supports, the smallest IPS circuit has \(n\) gates, and the shallowest has depth \(\lceil\log_2(n+1)\rceil\). Both the rank of the augmented row matrix and the dimension of its left kernel are \(n+1\). The width parameter allows simultaneous growth of the optimum, rank, kernel dimension and number of optima.

## Prior art and checks

The span-intersection states and local linear constraints are standard tree-realization techniques for linear codes. The result applies them to the distinguished-coordinate coset, then uses the exact affine IPS support identity to recover unrestricted circuit optima and enumerate their minimum supports. [Kashyap, On Minimal Tree Realizations of Linear Codes](https://arxiv.org/abs/0711.1383), [Kashyap and Thangaraj, The Treewidth of MDS and Reed-Muller Codes](https://arxiv.org/abs/1102.2734).

An independent finite control checked 420 randomly seeded systems of at most ten rows on random trees. Each system was tested with unit and arbitrary nonnegative costs, for 840 comparisons with exhaustive subset enumeration. The control covered 165,864 subsets, including 604 feasible and 236 infeasible runs. It verified costs, counts, the full set of 1,181 returned minimizing supports, the local relation's dimension formula and its width bound. Ten doubled-row families of width one agreed with the stated closed forms. The exhaustive comparison took 82 ms in the control environment. A separate test checked the projection estimate at 2,362 cuts, including 1,233 where the width increased by one. The mathematical proof above is written and has no Lean kernel check. It gives a sufficient structural criterion for efficient exact proof search and leaves \(P\) versus \(NP\) open.
