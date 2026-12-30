# Anchors from directed residuals

Take the binary adjacency matrix $A$ of a simple undirected graph. At a nonroot node $S$ let $r_S$ be the rank of $A[S,\bar S]$. Choose row and column bases $R_S\subseteq S$, $C_S\subseteq\bar S$ of the cut. Put $M=A[R_S,C_S]$, an invertible square, and form the directed residual

$$
D_S=A-A[:,C_S]M^{-1}A[R_S,:].
$$

At rank zero use zero prediction. On a target tuple require the ordered pivot matrix to equal the source matrix $M$ entry by entry. Every genuine map passes this test. Include $M$ in every mark so the same prediction function applies on both sides, even on parts containing no anchors. Use the strongly connected components of the directed support as parts. The outgoing rectangle from $S$ to its exterior is zero, so $S$ is a union of parts. Mark each vertex $x$ by original color, pin names, $A[x,C_S]$, $A[R_S,x]$ and the height of its part in the condensation, measured by longest incoming path length.

If $x,y$ lie in different parts and the height of $x$ is at least that of $y$, then $D_S[x,y]=0$. Thus the marks give $A[x,y]$ by the prediction formula. In the opposite order use symmetry. For equal heights either prediction works.

## Refining at a fork

At the root use a single part with $r_S=0$ and empty anchors. At any other parent choose a total topological order of its parts with the row pivots last. This is possible since pivot rows of $D_S$ vanish, giving singleton sinks. The order is used only for source basis selection.

In each child $L$ choose independent rows of its cut greedily from the latest parent part backwards. For $x,y\in L$ with $x$ strictly later than $y$, the row of $x$ on $\bar L$ is a combination of chosen rows no earlier than $x$. The same combination holds on $C_S\subseteq\bar L$. Since the parent residual vanishes toward $y$ from all these rows and from $x$, the parent prediction gives the identical combination at $y$. Its coefficients are $A[x,C_L]A[R_L,C_L]^{-1}$ by restriction to the child pivots. Therefore $D_L[x,y]=0$. Paths inside $L$ are nondecreasing in the parent order, and none can leave $L$. This proves the required refinement. At the root refinement is automatic.

Each old row pivot in $L$ is retained because those rows are considered first and are independent already on $C_S$. Likewise for the other child $R$. Choose $C_L$ from $C_S\cup R_R$. Indeed the old exterior columns are spanned on $L$ by $C_S$, and columns from $R$ are spanned there by $R_R$ by symmetry. Choose $C_R$ analogously. Hence across the entire fork the distinct anchors lie in $C_S\cup R_L\cup R_R$, at most $r_S+r_L+r_R$ vertices.

## Bootstrap using the true tuple orbit count

Suppose all cut ranks are at most $k$. Let $\tau_j$ count the orbits of the full source group $G$ on ordered $j$-tuples allowing repetitions. Then the source group can be computed in time polynomial in $n$ and $\tau_{5k}$ without generators as input. If both trees are given with this width bound, use the computed group as the target group and the other tree for the comparison.

First compute bottom up the groups $H_S$ supported inside $S$, equivalently the automorphisms of the induced graph colored also by the full exterior rows. There are at most $\tau_{5k}$ orbits of $H_S$ on tuples in $S$ of any given length $j\le3k$. Indeed if two such tuples are equivalent under $G$ fixing the node anchors, the witnessing map permutes marked parts, and takes every part meeting the first tuple to a part inside $S$. Keep these arrows inside $S$. They form disjoint paths and cycles on parts. Close open paths using the inverse of the composed map and leave unused parts unchanged. The marks force every crossing adjacency, including to the fixed exterior. This gives an element of $H_S$. The tuple stabilizer orbit count is bounded by appending at most $2k$ fixed anchors and padding.

For a self-comparison on $S$ use its subtree with a single root part and the additional exterior colors. Retain original global partition rules by adjoining the fixed exterior when evaluating them. Outside anchors have prescribed images and can be omitted from the tuple lists. The rules remain equivariant since all colored isomorphisms of these induced instances extend by identity. The known subgroup $H_L\times H_R$ gives at most $2^j\tau_{5k}^2$ orbits on $j$-tuples by assigning positions to sides. This is polynomial in the claimed bound since for $n\ge2$ equality patterns already give $\tau_{5k}\ge2^{5k-1}$ for $k>0$. Leaves and $k=0$ are immediate. Apply [assembly](Assembly.md) at each step.

For comparison when only the source tree is given, the above computation alone gives no target group. One may instead use the unpruned target injection bound $n^{3k}$, or supply a target group independently. The orbit-count bootstrap as proved here applies to the group problem and to comparison when both trees are available.

For related rank-width methods see [Curticapean](https://hexagonmath.org/pdf/2612.07401v1) and [Siebertz](https://hexagonmath.org/pdf/2612.11549v1).
