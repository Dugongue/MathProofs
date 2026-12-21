# Simultaneous sparse approximation of graph codes and semidefinite bounds

We show how to replace an auxiliary graph by a connected regular graph of arbitrarily large girth while preserving both exact code values and three semidefinite relaxations on any fixed finite list of strong products. The same replacement allows simultaneous activation of the Lovász number with auxiliaries whose independence numbers already approach their own Lovász numbers.

Write $AX$ for the strong product of two nonempty finite simple graphs. For a graph $Z$ consider positive semidefinite matrices $M$ indexed by $V(Z)$ with trace at most one, maximizing the sum of all entries. Use the following additional constraints.

| Parameter | Constraints |
|---|---|
| $\vartheta$ | $M_{xy}=0$ on edges |
| $\vartheta'$ | $M_{xy}=0$ on edges and all entries nonnegative |
| $\vartheta^+$ | $M_{xy}\le0$ on edges |

These are the Lovász, Schrijver and Szegedy bounds, respectively. In a Gram representation the objective is the squared norm of the sum of the vectors. Put $\mathcal Q=\{\alpha,\vartheta',\vartheta,\vartheta^+\}$, where $\alpha$ is the independence number.

**Theorem 1.** For any nonempty graph $X$, finite list of nonempty graphs $A$, and $\delta>0$, there is a degree $d$ such that for every prescribed girth there is a connected $d$-regular graph $Y$ exceeding that girth and a positive integer $N$ with

$$
\left|N^{-1}Q(AY)-Q(AX)\right|<\delta
\qquad(Q\in\mathcal Q,\; A\text{ on the list}).
$$

**Theorem 2.** Given any finite list of nonempty graphs $A$ and $\epsilon>0$, one can fix a degree $d$ and choose connected $d$-regular graphs $Y$ of arbitrarily large girth such that

$$
\alpha(AY)\ge(1-\epsilon)\vartheta(A)\vartheta(Y)
$$

simultaneously for the entire list, with $\alpha(Y)\ge(1-\epsilon)\vartheta(Y)$ as well.

## A regular graph with mixing between groups

Replace each vertex of $X$ by two adjacent twins, with every edge replaced by all four edges between its two pairs. Denote the result by $W$. Then $Q(AW)=Q(AX)$ for all four parameters. Projection from twins is injective on independent sets of $AW$ and preserves their independence. For a Gram matrix, sum the vectors of each pair of twins at a fixed $A$ coordinate. The trace cannot increase since the two vectors have nonpositive inner product. All required constraints hold across the resulting groups, and the total vector is unchanged. The reverse inequalities follow by taking one representative of each pair.

Assign multiplicity one to edges between different pairs in $W$. Give the edge inside the pair of $x$ multiplicity $D-2\deg_X(x)$ for an even integer $D>2\max_x\deg_X(x)$. The incident sums equal $D$.

For any desired $\eta>0$, multiply these multiplicities by a sufficiently large common integer. With resulting multiplicities $k_{ij}$ and incident sum $d$, construct a simple graph $Y_0$ having $N$ sites per vertex $i$ of $W$ and $k_{ij}$ perfect matchings between groups $i,j$ for each edge $ij$. No other edges occur. For arbitrarily large $N$ we can prescribe any fixed lower bound on girth and require the following mixing estimate for every linked pair of groups and every pair of subsets $S,T$ in those groups.

$$
\left|\frac{e(S,T)}{k_{ij}N}-\frac{|S||T|}{N^2}\right|\le\eta.
\tag{1}
$$

Here $e(S,T)$ counts the edges between the subsets. To prove existence choose all matchings independently and uniformly. For fixed $S,T$, the expected edge count is $k_{ij}|S||T|/N$. Reveal the permutations entry by entry. Changing a possible next image is coupled by a transposition of two images in the remaining completion, changing the final count by at most two. The exposure martingale has increments bounded by two. Azuma's inequality bounds the probability of discrepancy greater than $\eta/2$ in (1) by $2\exp(-\eta^2 k_{ij}N/32)$. Choose all multiplicities large enough to beat $4^N$ possible subset pairs. There are only finitely many linked group pairs.

For any fixed girth threshold $g\ge 2$, the expected number of cycles of length at most $g$, including double edges as cycles of length two, is bounded independently of $N$. Indeed for length $j$ there are at most $|V(W)|d^jN^j$ choices of groups, matching indices and sites, and a simple cycle with distinct edges prescribes $j$ matching entries of joint probability at most $(N-j)^{-j}$ for $N>j$. Thus a realization has the half-tolerance estimate and at most $\sqrt N$ short cycles.

Switch an edge $xy$ on a short cycle with an edge $x'y'$ of the same matching on no short cycle and at distance greater than $g$ from $x,y$. Such an edge exists since only $g\sqrt N$ edges are on short cycles and the two bounded-radius balls meet boundedly many edges. Orient the two edges from the same group and replace them by $xy',x'y$. A new short cycle with one replacement would violate the distance requirement. With both replacements it would require a short path between the remote pairs or a path of length at most $g-2$ between $x',y'$ avoiding the removed edge. The latter would put the old edge on a short cycle. Thus at most $\sqrt N$ switches suffice and (1) survives for large $N$.

## From subset mixing to vector mixing

For a linked pair let $\mu$ be the uniform probability on its matching edges and $\nu$ the independent uniform probability on the two groups. For any families of real vectors $u_s,v_t$ of norm at most one in a common Euclidean space, (1) implies

$$
\left|\mathbb E_\mu\langle u_s,v_t\rangle-
\mathbb E_\nu\langle u_s,v_t\rangle\right|\le \omega(\eta),
\qquad\omega(\eta)\longrightarrow0 .
\tag{2}
$$

For scalar functions in $[-T,T]$ the bound for the product is $4T^2\eta$, by integrating indicators of upper level sets after shifting and using equality of the marginal laws. Project both families on the same standard Gaussian vector and clip each scalar to $[-T,T]$. The expected untruncated product is the inner product. For a projected scalar $Z$ of variance at most one, the mean square clipping error is at most $\mathbb E Z^4/T^2\le 3/T^2$. Cauchy–Schwarz therefore bounds the expected error of each product by $2\sqrt3/T$. This gives (2) with $4T^2\eta+4\sqrt3/T$, taking for example $T=\eta^{-1/4}$.

## Transferring the objectives

Repeating an independent-set fiber at every site of its group gives $\alpha(AY_0)\ge N\alpha(AW)$. For the other three objectives repeat the original vector at each site scaled by $1/\sqrt N$. Trace is unchanged and the objective is multiplied by $N$.

For the reverse independence bound fix $\lambda>0$ with $\lambda^2>\eta$. In each group keep a largest fiber occurring at least $\lambda N$ times, using the empty set if none qualifies. These choices form an independent set in $AW$, since any two frequent fibers in adjacent groups meet an edge of the lift by (1). The total contribution from infrequent fibers is at most $|V(W)|2^{|V(A)|}\lambda N\alpha(A)$. Thus the normalized excess tends to zero by choosing $\lambda$ small and $\eta$ smaller still.

Now consider one of the three matrix objectives on $AY_0$. Denote the Gram vectors by $z_{ais}$, where $a$ is a vertex of $A$, $i$ a group and $s$ its site. Put $m=|V(A)||V(W)|$. The sum of squared norms is at most one. Set vectors of norm above $K/\sqrt N$ equal to zero. At most $N/K^2$ vectors are removed, with sum of norms at most $\sqrt N/K$. All constraints survive. The change in squared norm of the total sum divided by $N$ is at most $2\sqrt m/K$ by Cauchy–Schwarz. Continue with the truncated vectors.

Form the Gram matrix of vectors

$$
u_{ai}=N^{-1/2}\sum_s z_{ais}.
$$

Its total entry sum equals the normalized objective after truncation. In each diagonal group block replace the block by

$$
U^i_{ab}=\sum_s\langle z_{ais},z_{bis}\rangle .
$$

The change in each such block is positive semidefinite by Cauchy–Schwarz applied to all linear combinations of the vectors indexed by $a$. Thus positivity survives and the objective does not decrease. The trace is at most one, and within-group constraints now hold by the original restrictions at individual sites. This replacement is essential because different sites of a group need not respect within-site edge conditions.

For adjacent groups $i,j$ and equal or adjacent $a,b$, the matching-edge average of $\langle z_{ais},z_{bjt}\rangle$ is zero or nonpositive as required. By (2), scaling to unit norms, the cross entry $\langle u_{ai},u_{bj}\rangle$ differs from $N$ times this edge average by at most $K^2\omega(\eta)$. In the entrywise nonnegative program every cross entry remains nonnegative.

Set the offending cross entries to zero, in symmetric pairs. The perturbation has operator norm at most $mK^2\omega(\eta)$ by the absolute row sum bound. Adding this much times the identity restores positivity, increasing trace by at most $m^2 K^2\omega(\eta)$. The loss of total entry sum is at most the same bound. Dividing by $1+m^2K^2\omega(\eta)$ gives a feasible matrix on $AW$. In particular

$$
N^{-1}Q(AY_0)\le Q(AW)+2\sqrt m/K
+ m^2K^2\omega(\eta)(1+Q(AW)).
$$

Choose $K$ large and then $\eta$ small. The choices can be made for the whole finite list at once.

## Connecting the lift

Within each connected component of $W$, every connected component of its lift occupies equal numbers of sites in all its groups, by the perfect matchings. For $0<\lambda<1/3$ with $\lambda^2>\eta$, one lifted component occupies more than $(1-\lambda)N$ sites per group. Indeed any union occupying between $\lambda N$ and $(1-\lambda)N$ violates (1) by testing the union in one group against its complement in a neighboring group. If all components occupy fewer than $\lambda N$, add them until first reaching $\lambda N$ to obtain just such a union.

Keep one large component for each original component. Each has even degree and hence no bridge. Merge two components at a time by removing one edge in each and reconnecting their endpoints across the components. This preserves degree and connectedness of the merged component. It preserves the girth bound because any new cycle uses both cross edges and an alternative path for each removed edge.

Between the initial and final graphs, at most $\lambda N|V(W)|+4|V(W)|$ sites are discarded or incident with a changed edge. Outside those sites the graphs coincide. For independence, discarding their fibers changes normalized values by at most $(\lambda+4/N)|V(W)|\alpha(A)$. For any matrix objective, setting all corresponding vectors to zero changes normalized values by at most $2m\sqrt{\lambda+4/N}$, by the same sum-of-norms argument as for truncation. This comparison works in either direction using zero extension. Choosing $\lambda$ sufficiently small before $\eta$ and $N$ sufficiently large proves Theorem 1.

## Activation

Include the singleton in the list and let $B$ be the disjoint sum of the listed graphs. The [Lovász-number activation theorem of Acín, Duan, Roberson, Sainz and Winter](https://arxiv.org/abs/1505.01265) gives, for every $\xi>0$, a graph $X$ with

$$
\alpha(BX)>(\vartheta(B)-\xi)\vartheta(X).
$$

By additivity over disjoint sums and multiplicativity of $\vartheta$ under strong products, each nonnegative deficit $\vartheta(A)\vartheta(X)-\alpha(AX)$ is then less than $\xi\vartheta(X)$. Taking $\xi<\epsilon$ and using $\vartheta(A)\ge1$ yields all the desired inequalities strictly at $X$. Apply Theorem 1 with sufficiently small tolerance to preserve these finitely many strict inequalities, canceling the common scaling factor $N$. This proves Theorem 2.
