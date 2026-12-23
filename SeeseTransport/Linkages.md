# A polynomial range for terminal matchings

All graphs are finite and undirected. Use fixed ordinary MSO transductions with bounded copying and unary parameters. A matching may ignore edges, as in the [terminal synchronization lemma](../SeeseTransfer/Terminals.md). The constants below are uniform for the fixed host and supply.

## Layers with no given names

**Theorem 1.** Suppose a nonuniversal host supplies a graph with disjoint vertex sets $L_0,\dots,L_d$ of equal size $r$, where $d\ge1$. The sets and their order are external. Suppose consecutive adjacency rectangles are nonsingular, and no edge of their union of vertices joins levels whose indices differ by more than a fixed $w\ge1$. There is $\delta>0$ and a fixed ordinary MSO matching procedure such that if $r\to\infty$ and $d=o(r^\delta)$, the number of pairs it can supply between restrictions of $L_0,L_d$ tends to infinity. In particular one can take $d\le r^{\delta/2}$.

**Proof.** Mark the level union, both ends and the level index modulo $w+2$. Keep and orient an edge when the head residue is the tail residue plus one. The bandwidth assumption makes the index increase exactly one. Use an outgoing and an incoming copy of each vertex, so each connected component of this bipartite incidence belongs to a single interface. Mark one representative per component. Connectivity supplies gate names and membership. By nonsingularity the components have square nonsingular matrices. Indeed the matrix becomes block diagonal with possibly rectangular blocks, and full row and column ranks force each to be square of full rank.

Each selected vertex is a wire linking its incoming gate to its outgoing gate, with the initial vertices external inputs and the last vertices external outputs. More precisely the component on the incoming copy produces the wire, and the component on the outgoing copy receives it. Use only the relevant copy at either end. This gives an acyclic [network](Networks.md) with volume $rd$. Its supply is independent of $r,d$. The [power bound](Growth.md) gives the claim. $\square$

## A small number of vertices with arbitrary extra edges

The same conclusion holds if at most $(1-\epsilon)r$ vertices in total must be discarded to obtain the bandwidth bound, for fixed $\epsilon>0$. The full consecutive matrices are assumed nonsingular **before** the deletions. Indeed in their product insert a diagonal projection killing the discarded vertices on each level, including the ends. The product loses at most the sum of the nullities of those projections. Expand a nonzero minor by Cauchy–Binet to obtain equally sized surviving sublists with nonsingular consecutive minors of size at least $\epsilon r$. Their union may be marked directly. No numerical test for the ranks or for $\epsilon$ is required.

More generally the same allowance may be shared between discarded vertices and deficits in the ranks of the consecutive matrices. The rank of a product of square maps is at least their common size minus the sum of all the nullities. The implied threshold can depend on $\epsilon$ while the matching procedure remains fixed.

## From the mixed matrix to a nearly shortest family

**Theorem 2.** Let $X,Y$ be terminal sets of equal size $k\ge1$, let $I$ be the remaining vertices and suppose the mixed adjacency $A[X\cup I,Y\cup I]$ is nonsingular. Put $D=\operatorname{dist}(X,Y)$. For each fixed $C\ge0$ assume
$$
 |I|\le k(D-1+C).
$$
On a nonuniversal host there are a constant $\delta>0$ and a fixed matching procedure such that terminal matchings of unbounded size are supplied as $k\to\infty$ with $D=o(k^\delta)$. More precisely every fixed target size works on every sufficiently late member of any such sequence.

**Proof.** Partition the nonzero terms in the mixed determinant by the following data. In their directed path decompositions, for each positive length $\ell$ record the sets of vertices at steps $0,\ldots,\ell$ on paths of precisely that length. Record also the unused internal vertices $J$, which lie on cycles. These records are external and do not include the pairings. All recorded sets at different steps or lengths are disjoint. For fixed data, arbitrary allowed bijections on consecutive sets of each length and a permutation on $J$ reconstruct exactly the terms in this group. No path can switch length groups under such choices. Hence the parity of the group is
$$
 \det A[J,J]\prod_\ell\prod_{p=0}^{\ell-1}
 \det A[L_{\ell,p},L_{\ell,p+1}].
$$
The empty determinant is one. As the full determinant is one, some group has every indicated factor nonsingular. Write $k_\ell$ for the common list size at length $\ell$. Every occurring $\ell$ is at least $D$, and
$$
 \sum_\ell k_\ell=k,\qquad
 \sum_\ell k_\ell(\ell-D)=|I|-|J|-k(D-1)\le Ck .
$$

Put $B=\lceil2C\rceil$. At most $Ck/(B+1)\le k/2$ paths have length greater than $D+B$. Thus at some $\ell\in[D,D+B]$ there are $r\ge k/(2(B+1))$ paths. For a vertex at step $p$ of this group its distance to $X$ lies in $[p-B,p]$. The upper bound follows from the prefix, and the lower bound follows by concatenating a shortest route from $X$ with the remaining suffix to $Y$. Distances to $X$ differ by at most one across an edge. Hence any edge among the selected points has step difference at most $B+1$. Apply Theorem 1 with $w=B+1$ and $d=\ell$. The bound on $r$ transfers the asymptotic condition. All marks concern just the chosen lists and residues. $\square$

The length grouping is also sufficient whenever **some** odd group contains an unbounded number $r$ of paths at one length $\ell=o(r^\delta)$ with bounded step difference across the edges on these lists. Other length groups and cycles may occupy arbitrarily much space. The group of a single chosen path cover need not have odd parity.

## A sufficient condition for the finite Seese implication

Let a finite graph class have decidable common ordinary MSO theory. It is nonuniversal by backward translation of finite satisfiability. If it has unbounded width, it has arbitrarily large fully linked sets by the [terminal theorem](../SeeseTransfer/Terminals.md). Consider a fixed supply, including the possibility of just taking induced subgraphs. Suppose for every sufficiently large disjoint split of those sets into two subshores one can choose witnesses as in Theorem 2 with terminals retained on the respective subshores, with $k$ tending uniformly to infinity with the smaller shore and $D=k^{o(1)}$. This is impossible. Indeed the uniform matching procedure gives the hypotheses of terminal synchronization, contradicting nonuniversality. The same conclusion holds with the polynomial bound $D\le k^{\delta/2}$ for the exponent of Theorem 2. One may use Theorem 1 directly as well.

Equivalently, forcing this geometric condition in the unbounded-width case would suffice for Seese. Existence of minimal linkages alone provides no bound on mean excess length or on $D$. Even a union of long disjoint paths illustrates why the distance can be arbitrary. Those paths admit a direct matching by connectivity, so large distance by itself is no obstruction to matching.
