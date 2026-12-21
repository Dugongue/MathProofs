# Exact cost of compiling adaptive edge tests into tensors

A universal challenge selects an edge. The response may choose either endpoint after seeing the challenge. We determine the full profile of bond dimensions required to compile the resulting Boolean function into a contraction with one input site per vertex. We allow negative coefficients and cancellations, and the cut bound allows arbitrary sharing on either side.

## 1. Model and theorem

Let $G=(V,E)$ be a finite simple graph with at least two vertices. Site $v$ holds $b_v\ge1$ input bits. Obtain $H$ on the individual bits by placing a complete bipartite graph between the positions at $u$ and $v$ whenever $uv\in E$. A public mask $z$ installs an arbitrary subset of $E(H)$. Given a challenge $ij$ in the subset, the response must point to an endpoint bearing a one. Thus truth is the tensor

$$
 F_z(x)=\prod_{ij\in E(H)}(1-z_{ij}(1-x_i)(1-x_j)).
$$

An empty installation is true. Formal mask variables over any field interpolate the Boolean family.

A layout is a finite tree $T$ with leaves indexed by $V$. Each node carries an array indexed by the incident edge indices and, at a leaf, its local input. Sum the product over edge indices of dimensions $D_e$. The arrays may depend on the public mask. Different masks use the same layout and dimensions.

Deleting $e$ bipartitions the sites. Let $m_e$ be the maximum number of disjoint crossing bit edges. Equivalently maximize the sum of nonnegative integer loads on crossing site edges, each site having aggregate capacity $b_v$. A disjoint set projects to such loads, and conversely assign distinct local bits to the incident load units.

**Theorem 1.** The feasible profiles are precisely

$$
 D_e\ge 2^{m_e}\qquad(e\in E(T)).
$$

This holds even for separately chosen arrays per Boolean mask and under algebraic border degeneration. The simultaneous upper bound uses integer polynomial entries and places each mask variable at a single node. On Boolean masks exactly one summand survives per accepted input and none on rejected inputs. The construction also works for arbitrary public pair factors on $H$.

For one bit per site, minimizing the largest required number of index bits over subcubic trees gives maximum matching width. The graph ingredient is the coherent minimum-cover construction of [Jeong, Sæther and Telle](https://arxiv.org/abs/1507.02384). We give its argument to specify the application to bit capacities. For tensor network ranks see [Ye and Lim](https://www.stat.uchicago.edu/~lekheng/work/tnr.pdf).

## 2. Proof

For the lower bound fix the cut and install only a maximum crossing matching. Fix unused bits to one. The flattening contains, up to permutations, the matrix

$$
 \begin{pmatrix}0&1\\1&1\end{pmatrix}^{\otimes m_e},
$$

invertible in every characteristic. A contraction through dimension $D_e$ gives at most $D_e$ outer products. All larger minors vanish, including on the algebraic closure of this class of tensors by polynomiality. Thus the lower bound also holds with border approximation in the Zariski sense. In any network, including networks with cycles, the same proof gives a lower bound of $2^{m_e}$ on the product of dimensions across a cut inducing this partition. More generally a sum of arbitrary separated computations across the cut requires that many summands, even with cancellations and shared intermediate results within either side.

For the construction root the layout by subdividing an edge. For the bit set $A$ below any tree edge take a minimum vertex cover $C_A$ of the bipartite crossing graph, maximizing $|C_A\cap A|$ among minima. Its size equals the maximum matching size. Indeed start alternating paths from unmatched left vertices of a maximum matching, following unmatched edges to the right and matched edges back. Take unreached left and reached right vertices. No edge is uncovered, no unmatched right vertex is reached by maximality of matching size, and each matched edge contributes exactly one vertex.

For disjoint subtrees on sets $A,B$, every bit of $B$ in $C_A$ belongs to $C_B$. Otherwise transfer all bits in $B\cap(C_A\setminus C_B)$ to $C_B$, simultaneously transferring all in $A\cap(C_B\setminus C_A)$ to $C_A$. Only crossing edges between $A$ and $B$ can lose coverage. For any transferred endpoint, the other endpoint covered the edge in the receiving cover before transfer and is now present in the donating cover. Total size stays fixed, so both covers remain minimum, and at least one gains inside vertices with neither losing any. This contradicts the choice.

For nested sets $A\subset B$, every bit in $A\cap C_B$ belongs to $C_A$, and every bit in $C_A\setminus B$ belongs to $C_B$. Transfer $A\cap(C_B\setminus C_A)$ to $C_A$ and $(C_A\setminus C_B)\setminus B$ to $C_B$. Now only edges between $A$ and the exterior of $B$ are at risk, and the same pairing argument preserves coverage. Both sizes must stay fixed, so any transfers increase the inside count for $A$, again impossible. Equal sets use identical covers.

Hence for each bit $i$ the edges carrying it in their covers, together with its home leaf, form a connected subtree. Indeed from a carrying edge toward home, descendant edges containing the home in their descendant sets inherit the bit by nesting. So do ancestor edges excluding the home. On passing into a disjoint branch containing the home, use the disjoint case. For $ij\in E(H)$ these two subtrees intersect, since every edge on the home-to-home path carries at least one endpoint.

Use assignments on $C_A$ as the index of that edge. At each node require all incident copies of each bit to agree, including with its home input when present. Put each pair factor at any intersection node of its two subtrees. The agreement tests force a unique consistent assignment for every input. Thus the contraction is exactly the desired product. The degree-two subdivision node can be absorbed into its neighbor by array multiplication since the two bond dimensions there coincide. This proves the theorem.

## 3. Permission removal and pricing

Suppose one permission enables each bit edge, with permissions possibly repeated. At a fixed installation the compiler must handle every submask of the permitted edges. Apply the proof to the remaining graph on the same positions. Set $k_e=\lfloor\log_2 D_e\rfloor$. For each cut collect the sets of permissions of its crossing matchings of size $k_e+1$. The minimal deletions restoring feasibility are exactly the minimal transversals of this family over all cuts, since these are precisely the obstructions of Theorem 1. The simultaneous minimum also minimizes every coordinatewise nondecreasing price of the profile.

## 4. One fixed mask against every layout

**Theorem 2.** There are simple graphs on $n$ sites with one bit per site and maximum degree at most $48$ for which the single all-edges mask requires dimension $2^{\Omega(n)}$ on every subcubic tree, in every characteristic and in the border model.

For large $n$ take 24 independent uniform permutations of $n$ vertices and draw the undirected edges from each point to its images, suppressing loops and repetitions. For any subset $A$ of size between $n/3$ and $n/2$, if fewer than $n/12$ outside neighbors occur, all images lie in $A\cup B$ for some $B$ of size at most $n/12$. For given $A,B$ this has probability at most $(7/12)^{24n/3}$ by sampling without replacement. There are at most $4^n$ pairs, so some choice rules out every such event.

Every subcubic layout has an edge with this smaller-side size. Walk toward any component containing more than half the leaves until none exists. There is no backtracking. At the stopping node the largest component has at least one third of the leaves and at most half. Across the resulting cut take an induced matching greedily. After choosing an edge remove every crossing edge incident to the closed neighborhoods of its endpoints, at most $2(48+1)48$ edges. Thus linearly many selected edges survive and no two have adjacent endpoints. Fixing all bits off this matching to one gives the same invertible minor as before for the **full** graph.

The proof uses a familiar induced-matching device from graph CNF lower bounds, compare [On Compiling Structured CNFs to OBDDs](https://link.springer.com/article/10.1007/s00224-016-9715-z). It gives existence, with no efficient graph construction required. With graph and input supplied explicitly, the original game is decidable by a linear scan through the edges with indexed access. Consequently its exponential tensor cost cannot by itself imply a superpolynomial lower bound on general deterministic time.

## 5. Two costs of eliminating the adaptive response

Fix a mask. A static plan points to one endpoint of every installed edge. A menu accepts an input if at least one listed plan wins every challenge. The minimum number of plans that reproduce truth on **all** inputs is exactly the number of inclusion-minimal vertex covers of the installed bit graph.

Indeed the endpoints named by a plan form a cover. On the indicator of a minimal cover a winning plan must name precisely that cover. Conversely for each minimal cover choose a plan pointing into it on every edge. Every accepting input contains such a cover among its one bits. This proves equality.

For $r$ disjoint edges the menu needs $2^r$ plans, whereas a layout grouping endpoints in sibling pairs needs only dimension two by Theorem 1. For the complete graph on $n$ bits the all-edges menu has just $n$ plans, while compilation supporting arbitrary submasks requires a bond of dimension at least $2^{n/3}$ in every subcubic layout by the balanced edge argument. These comparisons distinguish a cost for fixed-mask plan enumeration from the cost of supporting all installations on one layout. Even on a fixed graph with a fixed mask, changing the permissible organization of the computation can change exponential cost into constant width.


## 6. Different layouts inside a signed expansion

A different conclusion becomes possible when one bounds the description of each term and prices cancellation. This application uses the weighted sign theorem of [One polynomial-space language against many weighted tests](Space.md). Here the output tensor is a language sign table, rather than the preceding graph predicate.

Fix $s=n^d$ with $d\ge1$ an integer and $r\ge2$ a fixed integer. Let $a=(r-1)/(2r)$. Consider any fixed evaluator that, from $1^n$, an $s$-bit description and an $n$-bit input, returns an integer of $O(s)$ bits in $O(s)$ space. Descriptions may encode separated tensor terms over **different** partitions. For instance each can specify a variable permutation and integer-valued local factors by circuits of total encoding length at most $s$ and aggregate output length at most $s$. Evaluating the circuits and multiplying their outputs meets the bounds. Invalid descriptions can return zero.

Write $N=2^n$. There is one language in deterministic space $O(s)$ whose length-$n$ sign table $h$ has the following property. For any expansion $g=\sum_j c_j v_j$ by the evaluator's tables, allowing arbitrary real coefficients, put

$$
 B=\sum_j |c_j|\frac{\|v_j\|_2}{\sqrt N}.
$$

If $\|g-h\|_2\le\eta\sqrt N$ for $0\le\eta<1$, then

$$
 B\ge\frac{1-\eta}{4r}\left(\frac{N}{s}\right)^a.
$$

Indeed the weighted theorem gives, for every nonzero available term,

$$
 |\langle v,h\rangle|
 \le 4r s^a \|v\|_1^{1-2a}\|v\|_2^{2a}
 \le 4r s^a N^{1/2-a}\|v\|_2.
$$

Sum using absolute coefficients and use $\langle g,h\rangle\ge (1-\eta)N$. This proves the estimate. If the terms including their coefficients have root mean square at most one, the same lower bound holds on their number. With unlimited coefficients it bounds only the displayed mass. Limits of bounded-mass expansions satisfy the same inequality by continuity of correlation. This argument permits layouts to vary from term to term, while the earlier cut argument permits arbitrary coefficients on a common network. Neither assertion gives an unrestricted polynomial-time separation from polynomial space.

