# An adaptive linear transfer theorem

Use the supplied blocks and local advice convention of [counter verification](Counters.md). Identify a subset of $V$ with a vector in $\mathbb F_2^V$. A linear relation $R$ between $U,W$ is a subspace of $U\oplus W$. Put
$$
 K_U=\{u:(u,0)\in R\},\qquad K_W=\{w:(0,w)\in R\},
 \qquad r(R)=\dim R-\dim K_U-\dim K_W .
$$
This is the dimension of the isomorphism between the projections modulo their respective kernels. Composition uses existentially quantified intermediate vectors.

**Theorem.** Suppose there are sequences of distinct supplied disjoint blocks $V_0,\ldots,V_m$, with linear relations $L_i$ between consecutive vector spaces. Membership in each relation has an ordinary MSO test from a fixed finite menu with independently chosen unary parameters per edge. If
$$
 \min\{m,r(L_{m-1}\circ\cdots\circ L_0)\}
$$
is unbounded, the host has undecidable common ordinary MSO theory and the quantitative lower bound of the counter theorem.

No order on the blocks needs to be given to the logic. We do not require a definable choice of the sequence or the individual relations. The expressions below using linear algebra concern completeness on intended examples. The soundness test on arbitrary guesses uses only bijective projections.

## Reducing to a nonsingular boundary problem

Fix $t\ge1$ and use a sequence with $m,r\ge t$. A prefix of $t$ steps has rank at least $t$. Indeed lift $r$ independent pairs modulo the endpoint kernels to trajectories. An input combination in the kernel of the shorter relation can be extended by a zero tail and would lie in the original kernel, so the input classes remain independent. Work with this prefix.

We normalize the chain with the following properties.

1. There is a first and a last space of dimension $t$. Every first vector extends to exactly one full trajectory, and the resulting map to the last vector is an isomorphism.
2. Taking a basis of the annihilator of each local relation gives, in the full list of variables, independent equation rows.
3. Only constantly many local substeps per original edge and a bounded number of tagged copies are needed.

Here are the details. In the composite relation choose a coordinate information set on each endpoint kernel, meaning a set of coordinates on which projection of the kernel is bijective. Such sets exist by matrix rank. Set these coordinates to zero on the corresponding end. Each class has one resulting representative since the single-end kernels can be subtracted independently. This gives an isomorphism of subspaces. Reduce its dimension to $t$ by setting additional independent input coordinates to zero. Take $t$ coordinates at either end identifying the two resulting spaces bijectively. Use copies of those subsets as two external ports, with projection and zero constraints at the ends. Keep the original variables as internal spaces.

The kernel of the trajectory space over the two ports may still be nonzero. Choose an information set for it among the internal coordinates and require zeros there. Every trajectory can be uniquely corrected by a kernel vector to meet these requirements, so property 1 holds. Such pins may be imposed on either incident relation.

Now duplicate each internal space, with its left occurrence used only by the incoming relation and the right occurrence only by the outgoing relation. Require equality of duplicates by a new link. Bases of the equations of the old relations are independent together since they have disjoint variable pairs. Extend these equations to a basis of all equations by adding just a subset of the individual equality rows. Retain only those equalities on the new links. Their consequences still include every discarded equality, so the solution space has not changed. This proves property 2. All operations used at a link are restrictions to marked coordinate sets, equality on selected coordinates, or tests of a given relation, proving property 3. Choices of information sets are external.

## Exterior propagation

Denote the normalized spaces by $W_0,\ldots,W_b$ and their relations by $R_j$. For a subspace $S\subseteq W_0$ write $U_j(S)$ for the vectors at position $j$ reachable by prefix trajectories starting in $S$. Projection of a prefix trajectory onto its last vector is injective. A zero there extends by a zero suffix to a trajectory ending in zero, necessarily the zero trajectory. Since every input has a full extension,
$$
 \dim U_j(S)=\dim U_j(0)+\dim S.
$$
Also $U_j(S)+\operatorname{dom} R_j=W_j$ for $j<b$. Otherwise a nonzero functional at position $j$ annihilates both $U_j(0)$ and the domain. Extended by zero elsewhere it belongs both to the span of the prefix equations with the initial zero constraints and to the span of the equations for $R_j$. These spans meet trivially by property 2, which persists after adjoining the initial zero constraints because all input vectors are attainable.

Write $\omega_D$ for the product in the exterior algebra of any basis of a subspace $D$, with $\omega_0=1$. Over the binary field this is independent of the basis since every nonzero determinant equals one. Define $T_j$ from the exterior algebra of $W_j$ to that of $W_{j+1}$ by taking the coefficient of the full source volume in $\xi\wedge\omega_{R_j}$, leaving the target exterior factor. Then
$$
 T_j\omega_{U_j(S)}=\omega_{U_{j+1}(S)}.
$$
Indeed the map from $U_j(S)\oplus R_j$ to the source taking $(u,(x,y))$ to $u+x$ is onto by the preceding sum property. Its kernel projects under $y$ onto $U_{j+1}(S)$, and injectively since a prefix ending in zero is zero. Choose lifts of a basis of the source and then a basis of this kernel. In their product mapped to source plus target, the full source coefficient must take every source part of the lifts. The remaining target product is precisely the asserted kernel image.

For coordinate exterior monomials indexed by a subset $P$ of the source coordinates and a subset $Q$ of the target coordinates, the coefficient of $Q$ in $T_j(P)$ is one exactly if
$$
 R_j\longrightarrow \mathbb F_2^{\bar P}\oplus\mathbb F_2^Q
$$
is bijective by coordinate projection. Indeed the requisite coefficient in the product of a basis of $R_j$ is its minor on $\bar P,Q$. A non-square selection has coefficient zero. This includes the empty minor.

## Obtaining changes of one unit

Choose a flag $S_0\subset\cdots\subset S_t=W_0$ with $\dim S_i=i$. Start with the scalar $1$ in the first exterior algebra. Designate one update position per original step, in increasing order, for example just before its old relation. All remaining transfers have update zero.

For a word with partial sums in $[0,t]$, maintain $\omega_{U_j(S_i)}$ when the current sum is $i$. For a positive change wedge by a vector extending $U_j(S_i)$ to $U_j(S_{i+1})$. For a negative change contract by a linear functional whose restriction to $U_j(S_i)$ has kernel $U_j(S_{i-1})$. Such choices exist by the dimension identity and nesting. Contraction deletes one basis vector in each term, with coefficient its functional value. In a basis adapted to the kernel this gives exactly the desired smaller product. A zero change uses the identity. Apply $T_j$ after the update. The final product is nonzero, of degree the final sum, since the port relation is an isomorphism.

Expanding the product of all operators in coordinate monomials gives at least one nonzero path of coefficients. Thus a sequence of actual coordinate subsets exists, starting empty, updated by one insertion, one deletion or no change, then crossing each relation by the bijective projection test. Apply the argument again to the all-zero word. This second sequence starts and ends empty, although its intermediate subsets can be large.

## Why arbitrary advice cannot certify a false count

At a block store two coordinate subsets $P,A$, for the word and the all-zero comparison respectively. The value is $|P|-|A|$. On a substep update $P$ to $P'$ by the indicated operation. For a guessed relation require both projections onto $(\bar P',Q)$ and $(\bar A,B)$ bijective, using the **same** guessed relation for both. This is an ordinary MSO test by asking for unique completion of every pair of subset restrictions. For any relation whatsoever the two bijections imply
$$
 2^{\dim W_j-|P'|+|Q|}=|R_j|=2^{\dim W_j-|A|+|B|}.
$$
Hence $|Q|-|B|=|P|-|A|+\delta$. No linearity assumption on bad guesses occurs in this argument.

Store at each original name only the pair before its outgoing group of substeps, using the external input port at the first name and the output port at the last. The first group includes the input link, intermediate equality links can be grouped with the next original relation, and the last group includes the output link. All unrecorded intermediate pairs and masks are quantified locally. Require identical coordinate domains for the two tracks at every substep. At the initial name require both sets empty. At the last require the comparison set empty, and also the word set empty when testing zero. This implements all guarantees of [the counter theorem](Counters.md). The preceding construction proves adequacy and finishes the proof.

## Allowing overlap

The result still holds if each point occurs in at most a fixed $d$ of the selected blocks. Under nonuniversality, their supplied contact graph on names has bounded treewidth. To see this, a complete bipartite subgraph with two sides of size $n$ would give one intersection witness per cross pair. Select each name independently with probability $n^{-2/3}$. Each shore has expected size $n^{1/3}$ and variance at most its mean, while the expected number of selected cross pairs whose witness also meets an extra selected name is at most $d$. By Chebyshev and Markov there are selections growing on both shores with boundedly many bad pairs. Delete one endpoint per bad pair. Now arbitrary bipartite incidence can be marked on the witnesses, contradicting nonuniversality. The [sparse graph lemma](../SeeseOverlap/Foundations.md) gives bounded treewidth. A proper coloring of names by a fixed palette separates overlapping blocks into disjoint tagged copies. In the universal case undecidability already follows.

Even initially unbounded multiplicity is allowed if the following residual rank is unbounded jointly with length. Delete all sites occurring in more than $d$ selected blocks, imposing zeros there. Let $e$ be the dimension of the projection of the whole trajectory space on the deleted occurrences and let $r$ be the original composite rank. At least $r-e$ rank remains. Take a subspace of $r$ trajectories independent modulo both endpoint kernels. Intersecting with the zero constraints loses at most $e$ dimensions, and a new endpoint kernel lifts by zeros into the original one. The remaining blocks and the local restrictions are supplied after marking the selected names. Apply the bounded multiplicity case.
