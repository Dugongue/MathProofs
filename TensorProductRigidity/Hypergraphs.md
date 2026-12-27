# A uniform finite bound for hypergraph sums

Fix $d\ge2$. Work over $\mathbb C$. A wire is a diagonal tensor on a subset of at least two of the $d$ parties. Let $T=\bigoplus_i T_i$ be a nonempty finite direct sum of products of wires, grouping by party. Combine parallel wires by multiplying dimensions. Write $c_i(C)$ for the log product of dimensions split by the nontrivial bipartition $C$. Put
$$
S_N=\sum_{w}\exp\left(\min_C\sum_{j=1}^N c_{w_j}(C)\right)
$$
over all length-$N$ words in the summands.

**Theorem.** There is a positive constant $\eta_d$ depending only on the order such that at every positive power
$$
\eta_d S_N\le \underline Q(T^{\otimes N})\le \mathrm{GR}(T^{\otimes N})
\le \mathrm{prank}(T^{\otimes N})\le S_N.
$$
Here the first invariant is border subrank. No corresponding uniform lower bound for ordinary subrank is claimed.

## Upper bounds

Partition rank counts terms simple across arbitrary nontrivial cuts. Use a cheapest flattening separately on each word. Geometric rank is the codimension of the vanishing locus of the contraction in all slots except the last. For each partition term set the scalar factor on the side avoiding the last slot equal to zero. These equations have a common origin and kill the contraction, giving the bound by the height theorem. Geometric rank cannot increase under restriction: intersect the input variety with linear subspaces through zero (use the dimension inequality for cones), pull back along surjections, then project outputs. Nor can it increase under degeneration, by upper semicontinuity of fiber dimension on the projectivized common zero locus with its proper projection, with empty projectivization corresponding to just the origin. On a diagonal of size $r$ the conditions are $r$ monomials on disjoint variable sets, giving codimension $r$. These are the usual geometric-rank arguments, compare [higher-order geometric rank and border subrank](https://arxiv.org/abs/2604.19872).

## One fixed multihypergraph

Take $p$ edges with common dimension $m$ and edge connectivity $\lambda$ counting multiplicity. We recall the finite degeneration in [Vrana and Christandl, Theorems 2 and 3](https://arxiv.org/abs/1603.03964). Disconnected graphs require only size one. Full-party edges factor out as diagonals, adding one each to connectivity. If only those remain the result is exact.

Otherwise take their general-position integer orthogonal representation $v_e$ of the line graph in dimension $p-\lambda$, with disjoint edges orthogonal, for the remaining connected multihypergraph (renumber $p,\lambda$ after factoring). Among labels $0\le i_e<m$ choose a most frequent value $g$ of $\sum_e i_e v_e$. Its range lies in a box of side at most $(2p\max_e\|v_e\|_\infty+1)m$, giving at least $c m^\lambda$ preimages for a fixed positive $c$. The weight
$$
\left\|\sum_e i_e v_e-g\right\|^2
$$
is a sum of integer local functions: assign each nonzero cross term to a common vertex, each single-edge term to an incident vertex and the constant anywhere. Diagonal Laurent scalings with these exponents and parameter tending to zero retain exactly this fiber. At any vertex its labels determine the remaining ones since at most $p-\lambda$ edges avoid it and their vectors are independent. Thus the fiber is diagonal up to local bases. This proves the finite border lower bound with a constant depending on the multihypergraph.

## Removing dependence on relative edge sizes

Index all possible subsets by $e$, put $x_e=\log_2 n_e$ for the bond dimensions, and write $L_C(x)$ for the sum over split edges. For each fixed minimizing cut the cone
$$
x\ge0,\qquad L_C(x)\le L_{C'}(x)\quad\text{for all }C'
$$
is rational polyhedral and pointed. Choose finitely many nonnegative integral generating rays $u_j$ once per cone. Write $x=\sum_j\alpha_j u_j$ with nonnegative coefficients. Replacing coefficients by their floors reduces $L_C$ by at most $\sum_j L_C(u_j)$. The minimizing cut remains common.

Restrict each wire to the resulting power-of-two dimension. The restricted product is the grouped product of the fixed ray multihypergraphs with multiplicities $u_{je}$ and respective common dimensions $2^{\lfloor\alpha_j\rfloor}$. Multiply the finite border lower bounds. Each ray constant occurs once, independently of the size of the original dimensions. The common minimizing cut makes the exponents add exactly. Including rounding and minimizing over the finitely many cones gives $\eta_d>0$. Apply this estimate to each word as a single product, then take the direct sum of the border restrictions. This order of operations keeps the constant independent of $N$.

## Polynomial correction

Let $P$ be the convex hull of the columns $(c_i(C))_i$ over all cuts. Let $x$ minimize $\sum_i e^{x_i}$ there, $Z=\sum_i e^{x_i}$ and $r$ the dimension of the minimal face containing $x$. All three invariants above are
$$
\Theta(Z^N N^{-r/2}).
$$
Indeed make a path with one edge per cut and, in summand $i$, bond dimension $\exp c_i(C)$ on the corresponding edge. These are positive integers. The word sum $S_N$ is exactly the finite tree subrank of this auxiliary direct sum. Apply the minimal-face estimate of *The polynomial correction to tree subrank*, revision 6f7b9d109b01b83c0d849b58662112ddc8c56430. The constants in this last asymptotic estimate can depend on the fixed tensor.
