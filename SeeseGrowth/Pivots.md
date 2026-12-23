# Reading a pivot through incomplete parity tests

All vector spaces here are over $\mathbb F_2$, and sets denote their indicator vectors. Supplied means given by fixed ordinary MSO formulas on the input graph with a fixed finite list of unary parameters and, where indicated, fixed tagged copies. Good choices of parameters may be made externally. Universality means one such transduction produces all finite simple graphs. On arbitrary choices ensure a simple output by symmetrizing and deleting loops.

## The response identity

Let $A$ be the adjacency matrix on a chosen induced subgraph and let $B$ result from local complementations. Deletions in a vertex-minor construction can be postponed, since a local complementation on a retained vertex commutes with restriction to a vertex set containing it. There are invertible pointwise two-by-two matrices
$$
 M_v=\begin{pmatrix}a_v&b_v\\c_v&d_v\end{pmatrix},
 \qquad M\bigl(\{(x,Ax): x\in\mathbb F_2^V\}\bigr)=\{(y,By): y\in\mathbb F_2^V\},
$$
where both braces range over all vectors. Indeed for a step at $v$ put $s=Ae_v$. The new adjacency is $A'=A+ss^\top+\operatorname{diag}(s)$. If $z=Ax$, then $x'=x+e_v z_v$ and $z'=z+\operatorname{diag}(s)x$ satisfy $A'x'=z'$ by $s_v=0$. These are invertible site maps. Compose them and mark the final choices by finitely many unary predicates. This is the [coordinate calculation](../SeeseBoundaries/Logic.md). In logic with parity, testing $z=Ax$ is immediate by counting $N(v)\cap x$ at each $v$. Thus the final column at $m$ is read by requiring $M(x,z)=(e_m,Y)$ and $z=Ax$.

Define $X_w$ by
$$
 (X_w,AX_w)=M^{-1}(e_w,Be_w).
$$
For **any** trial $M(x,z)=(e_m,Y)$ put $r=z+Ax$. Then
$$
 Y_w=B_{wm}+X_w^\top r. \tag{1}
$$
Indeed the pairing $(x,z),(x',z')\mapsto x^\top z'+z^\top x'$ is preserved by every invertible two-by-two binary matrix on one site, since its determinant is one. Pair the trial with the exact inverse at $w$ and use symmetry of $A,B$. In particular requiring $Y$ to vanish on a guard set $Z$ of true zero coordinates imposes $X_s^\top r=0$ simultaneously for all $s\in Z$.

## Local checks and linear closure

A check indexed by $v$ is an ordinary MSO test $C_v(x,z)$ which implies $u_v^\top r=0$ for a vector $u_v$. The index domain is supplied on a bounded number of copies. The test may fail even on correct trials. The vectors need only serve the mathematical implication when we use checks in [the prefix theorem](Prefixes.md).

For instance take $u_v=e_v$. Mark finitely many anchor sets $U_l$ and their actual images $A U_l$, including the zero pair. For the particular trial choose any $l$ such that $N(v)\cap(x\triangle U_l)$ has a linear order supplied by one of a fixed list of formulas with fresh unary advice. Test total order, alternate two colors along it and compare endpoints to determine parity, treating the empty case separately. Add the marked bit $(AU_l)_v$ and compare with $z_v$. The choice may depend on both the row and the trial. Including the whole domain as an anchor permits testing a complementary intersection instead.

One may likewise use a supplied vector $u_v$ of bounded support, replacing the neighborhood by the support of $Au_v$, computed by a bounded XOR. Test against $u_v^\top z$ with anchor correction $u_v^\top AU_l$. More generally the order test can be replaced by any sound supplied way to determine the indicated parity.

Here is a two-stage sufficient criterion on the circle graph with $n$ terminal chords $W$ and a chord $m_{ij}$ meeting just $i,j$ among the terminals for each pair. Such a drawing uses disjoint small arcs, with one endpoint of the pair chord inside each of the two corresponding arcs. Distinct endpoints can always be chosen. Further crossings between pair chords cause no problem.

For trial $x$, let $Q(x)$ consist of all $u$ of support size at most a fixed $r_0$ for which some anchor and order test as above is available on $\operatorname{supp}(Au)\cap (x\triangle U_l)$. The membership test ignores $z$. Call $x$ certified if $Q(x)$ spans the whole space. This is an ordinary MSO test, since every nonempty set must meet some $u\in Q(x)$ oddly, a bounded-support comparison. On a certified $x$ we recover $Ax$ exactly by requiring the comparisons for every $u\in Q(x)$. The true image works and any difference from it is orthogonal to a spanning set.

Call a subset $S\subseteq W$ of size at most a fixed $s_0$ usable if $M(x,z)=(1_S,Y)$ has a solution with certified $x$ and verified $z$. Then $Y=B1_S$ uniquely. Both usability and the individual bits of this answer have ordinary MSO tests. Put $U=\operatorname{span}\{1_S:S\text{ usable}\}$ in the terminal space.

**Theorem.** If these displays exist with $\dim U$ unbounded for fixed test descriptions, the host is universal and has the [sharp ordinary Busy Beaver lower bound](Tower.md).

For a pair marker $m$ guess a terminal word $t$ and impose
$$
 \sum_{i\in S}t_i=(B1_S)_m
$$
for every usable $S$. The test is ordinary MSO by the size bound. The solutions are $B[W,m]+U^\perp$. Pick $P\subseteq W$ of size $\dim U^\perp$ on which projection of $U^\perp$ is injective, by choosing independent coordinate functionals. Mark $P$ and require $t$ to vanish there. For markers of pairs in $W\setminus P$ the true answer satisfies this condition and is unique. These remaining terminals number $\dim U$. A unary mark on markers now gives arbitrary edges. This proves the theorem. In particular arbitrarily large connected components of the graph of usable pairs suffice, since the edge vectors of a connected graph span the even vectors by summing along paths.

The inner certificate varies with the actual trial. The outside span only uses successful small queries. Neither step requires simultaneous local orders for all queries or orderability of whole neighborhoods.
