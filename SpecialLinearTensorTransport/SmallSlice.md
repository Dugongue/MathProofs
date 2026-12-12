# Tensor comparisons from overlapping restrictions of small slice rank

Let $k=\mathbb F_q$ be fixed and let $T:X\times Y\times Z\to k$ be trilinear. A comparison satisfies $T'(fx,gy,hz)=T(x,y,z)$. We seek the exact set of simultaneous determinant triples. The assertion is an informal sufficient result for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/abs/2306.03135).

**Theorem.** In each mode suppose we have a polynomial-size spanning list of subspaces
$$
 X=\sum_i X_i,\qquad Y=\sum_j Y_j,\qquad Z=\sum_l Z_l.
$$
The lists may have arbitrary overlaps and repeated occurrences. Allow the entire space as a one-member list in any mode. Suppose all genuine comparisons admit bijections of the corresponding lists. The lists may be supplied or computed covariantly. Let $s$ be the maximum slice rank of a restriction $T|_{X_i\times Y_j\times Z_l}$. Then the exact simultaneous determinant set is computable with ordinary TI queries in deterministic time $q^{O(s)}\operatorname{poly}(N)$, where $N$ counts the explicit input including the lists.

There is no bound on the slice rank of the whole tensor. Section 3 gives a test on raw entries with an infinite family having analytic rank linear in the mode dimensions, arbitrarily large local spaces and arbitrary high-rank bilinear forms coupled through common spaces. A fixed logarithmic bound on the local slice ranks suffices for polynomial time.

## 1. Assembling the restrictions

Mark the lists as unordered families in the comparison. A coordinate algebra with one idempotent per index acts by projections on the external sum of the listed spaces. Include the summation map from this external sum to the mode. A map of the coordinate algebra permutes the idempotents and the summation map enforces the specified subspace matches. In particular independence of the summands in the mode is unnecessary. Individual index matches can be prescribed by marking their idempotents. For repeats one works in this extended comparison group, whose projection preserves all determinant information.

Apply the three rounds of [frequent contraction values](Heavy.md) separately on each rectangle. For a common trial bound $s\ge1$ the result on rectangle $(i,j,l)$ is a triple of subspaces
$$
 A_{ijl}\subseteq X_i,\qquad B_{ijl}\subseteq Y_j,\qquad C_{ijl}\subseteq Z_l
$$
on which the local tensor vanishes if its slice rank is at most $s$. Check every local vanishing directly. Each local subspace is at the bottom of a three-step flag obtained by taking common kernels of transported polynomial-size covector lists. No chosen decomposition is used.

For precision, the numerical thresholds can be made common over all rectangles, so no target permutation has to be guessed in computing the flags. At a given round and output mode let $M$ be the total number of histograms on the two sides. Use $\tau=q^{-2s}$ and $\epsilon=\tau^2/(256(M+1))$. The small-bias samples in the cited construction give additive error at most $\epsilon$ on every point. In $[\tau/2,\tau]$ use spacing $5\epsilon$ and discard grid points within $2\epsilon$ of any empirical probability. A contributing empirical probability exceeds $\tau/3$, so each histogram discards at most $3/\tau$ points. There are more grid points than $3M/\tau$. Any survivor gives exactly the true upper-level lists, each containing every value of probability at least $\tau$. Use the same survivor throughout that round and mode. The lists therefore transport under every extended comparison and every source self-comparison. The price of the finer threshold is polynomial in $M$.

In each block first intersect, and only then sum inside the ambient mode. Thus set
$$
 A_i=\bigcap_{j,l} A_{ijl},\qquad W_X=\sum_i A_i,
$$
and similarly $B_j=\bigcap_{i,l}B_{ijl}$, $C_l=\bigcap_{i,j}C_{ijl}$ and $W_Y=\sum_jB_j$, $W_Z=\sum_lC_l$. By construction
$$
                         T(W_X,W_Y,W_Z)=0 .
$$
Indeed after expanding three sums, each term belongs to the vanishing restriction at its own triple of indices. The spaces $W_X,W_Y,W_Z$ are preserved by all extended comparisons. For an ordinarily isomorphic pair they are matched on the two sides.

## 2. The quotient maps must be chosen jointly

First pin index matches one at a time. After a full index matching, each rectangle has a specified partner. As in [the frequent-value argument, Section 4](Heavy.md), pin the three successive graded maps of each local flag by prescribing images of dual basis members chosen from its lists. Once these graded maps are fixed the remaining local quotient maps are upper unitriangular in matched bases. Pin their entries by columns in successive quotients of the known coordinate flags. Each such step has at most $q$ choices. Equivalently, pin the entries in order of increasing superdiagonal by prescribing the full map on the corresponding flag interval, whose other entries are already fixed. Do this for all rectangles in the **same ambient tensor comparison**, retaining all earlier pins. A successful choice is required to extend to the entire diagram. Independent combinations of locally feasible maps need not extend.

At the end of these choices the map on $X/W_X$ is forced and can be computed. The natural map
$$
 X_i/A_i \longrightarrow \bigoplus_{j,l} X_i/A_{ijl}
$$
is injective by the definition of $A_i$. Hence the pinned local quotient maps determine the map on $X_i/A_i$ by linear equations. The natural map $\bigoplus_i X_i/A_i\to X/W_X$ is surjective by spanning. Therefore the induced map on $X/W_X$ is determined by the maps just computed, again by linear equations. Feasibility guarantees compatibility with every overlap. The same applies to the other modes.

For each completed task retain only the original tensor comparison, the three spaces $W$ and the three maps just forced on their quotients. Apply [the pinned quotient lemma](Pinned.md). All triples returned by it come from genuine comparisons and every determinant triple formerly feasible in the task is still included. This last relaxation is useful because the local conditions may have imposed additional restrictions on the $W$ spaces themselves.

Here are details of the number of tasks and why the relaxation is exact after assembly. First reject if ordinary TI fails. Along the source identity chain try every candidate image of the next mark with all earlier marks fixed. At a given step the feasible images are the orbit under the previous stabilizer, so one lift per image and the next stabilizer generate that group. Complete each feasible image greedily by choosing one feasible continuation at each later step. Also keep the final source identity task and one completed cross-comparison. The number of representative tasks is bounded by the sum of the candidate counts, and each completion takes polynomially many tests in $N,q^s$. Index matches precede local choices, so each subsequent target flag is known. At every source step the preceding identity pins define exactly the subgroup used in that step.

Generate a subgroup from all the relaxed source determinant sets. It is contained in the true image because the original tensor comparison was retained. It contains that image since it contains the determinant image of the final stabilizer and at least one lift for every required orbit point. The extended source group projects onto the original source group when the covering data are covariant. Even if only the nonempty cross-comparison is promised to be covered, every source automorphism is the difference of two extended cross-comparisons and has a lift. Thus a single triple from the completed relaxed cross task translates the subgroup to the exact joint set.

All tests before the last relaxation use only ordinary TI. Expose subspaces and quotients by inclusions and projections, covectors by maps to fixed lines, and tuple pins by maps to pinned coordinate spaces. Named spaces and separate occurrences are packed by a direct sum with projections from a pinned coordinate algebra. Link copies by identity blocks and combine the linear and bilinear maps separately, with mixed terms zero. This uses a constant number of tensors of order at most three, so the [fixed-system compiler](https://arxiv.org/abs/2306.03135) applies. Successively try $s=1,2,\ldots$ until all local vanishings hold. The geometric cost gives the asserted bound.

## 3. A family detected by a fixed degree of the minors

Let $p$ be the characteristic. Fix a power $P$ of $p$ with $P\ge2$, and take $m\ge2$ blocks. Use arbitrary positive-dimensional $U_i$ and spaces $D_i$ of dimension at most $C\log_q(N+2)$. Write
$$
 X_i=U_i\oplus D_i,\qquad X=\bigoplus_i X_i,\qquad
 Y=Y_*\oplus\bigoplus_i H_i,\qquad \dim H_i=P .
$$
Take a surjection $b:Y_*\to H$ with $\dim H=P$. Use the output
$$
 Z^*=Z_*\ \oplus\ \bigoplus_i (X_i\otimes H_i)\
            \oplus\ \bigoplus_i(D_i\otimes H).
$$
Choose maps $R_i:U_i\times Y_*\to Z_*$ of slice rank at most $P-1$ such that every contraction $R_i(u,-)$ has rank at most $P-1$ over the algebraic closure. Require also that
$$
 \bigcap_{j\ne i}\{y\in Y_*: R_j(U_j,y)=0\}=0
                 \qquad\text{for every }i . \tag{1}
$$
There is **no restriction** on bilinear maps $L_i:D_i\times Y_*\to Z_*$. For $x_i=(u_i,d_i)$ and $y=(y_*,(y_i)_i)$ define the contraction by
$$
 T(x,y,-)=
 \left(\sum_i\big(R_i(u_i,y_*)+L_i(d_i,y_*)\big),\
              (x_i\otimes y_i)_i,\ (d_i\otimes b(y_*))_i\right).
$$
The same two large spaces $Y_*,Z_*$ may occur in all the $L_i$ with no independent basis changes allowed. For example each $L_i$ may contain a nonsingular square matrix on those shared spaces. Restricting the first argument to $X_i$ gives slice rank at most
$$
                         (P-1)+P+\dim D_i.
$$
The first contribution is $R_i$, the second uses the coordinates of $y_i$, and all remaining terms use the coordinates of $d_i$. We show how to recover the list of the $X_i$ from raw entries, without the displayed bases.

### Recovering the smaller spaces

Regard $T(x,-,-)$ as a matrix of linear forms in $x$. Take the span $M$ of its $2P$-rowed square minors in the space of **formal** homogeneous polynomials of degree $2P$. Compute
$$
                  B=\{Q\in S^2(X^*):Q^P\in M\}.
$$
This is a linear computation because the power is Frobenius, a field automorphism on coefficients. The minors transform by linear combinations under row and column operations, so the space is transported by all comparisons.

We claim that $B$ is precisely the space of quadrics vanishing identically on every $U_i$. Indeed along a single $U_i$ the contraction rank is at most $P+(P-1)$ over the algebraic closure. All the minors therefore vanish formally on the $U_i$, as does every $Q$ in $B$.

Conversely any product of two coordinates from different $X_i,X_j$ has $P$-th power in $M$. Select the $P$ columns in each of $H_i,H_j$ and the $P$ rows in each marker block corresponding to the chosen coordinate. Their determinant is that power up to sign and a nonzero constant. A product of a coordinate of $X_i$ with a coordinate of $D_i$ also has $P$-th power in $M$. Use the $H_i$ columns and $P$ independent columns for $b$ on $Y_*$, with the corresponding two output marker blocks. This includes squares of $D_i$ coordinates. The indicated monomials span all quadrics with no pure $U_i$ terms. This proves the claim, including in characteristic two.

Compute
$$
         E=\{\lambda\in X^*:\lambda X^*\subseteq B\},\qquad U=E^\perp .
$$
The claim gives $U=\bigoplus_i U_i$. On $U$ the restricted quadrics $B_U$ are precisely the span of cross products between different summands. Compute the space
$$
 \mathcal A=\{a\in\operatorname{End}(U):
           [t]Q(u+t\,a u)\in B_U\text{ as a polynomial in }u,\quad Q\in B_U\}.
$$
Here $[t]$ takes the coefficient of $t$. This is again linear. A block diagonal $a$ satisfies the condition. Conversely, applying it to a product of a coordinate on $U_i$ and a coordinate on $U_j$, then restricting to $U_i$, forces the $U_j$ component of $a|_{U_i}$ to be zero. Polynomial multiplication by the first coordinate is injective. Thus $\mathcal A=\prod_i\operatorname{End}(U_i)$. The primitive central idempotents recover the unordered summands. Its center is split, so they can be computed by joint eigenspaces of a basis at all $q$ scalars, or by ordinary finite algebra algorithms.

### Recovering the full blocks

For every recovered $U_i$ compute
$$
 H'_i=\bigcap_{j\ne i}\{y\in Y:T(U_j,y,-)=0\}.
$$
The independent output markers force $y_j=0$ for $j\ne i$, and (1) forces $y_*=0$. Hence $H'_i=H_i$. Finally
$$
 X'_i=\bigcap_{j\ne i}\{x\in X:T(x,H'_j,-)=0\}=X_i
$$
by the first marker blocks. These operations use only the raw tensor and commute with every genuine comparison. The minor calculation is polynomial because $P$ is fixed. On arbitrary inputs one may check that the construction gives an algebra with transported primitive idempotent images, a spanning family of $X'_i$, and successful local vanishings in the prescribed number of trials. One can decline on any failure. On the displayed family the checks succeed with the one-member lists $Y,Z$ in the other two modes.

## 4. Large global rank

For uniform $x,y$, the probability that $T(x,y,-)=0$ is the mean of $q^{-\operatorname{rank}T(x,-,-)}$. The first marker blocks alone give rank at least $P$ times the number of nonzero $x_i$. Consequently
$$
 \Pr[T(x,y,-)=0]\le
 \prod_i\left(q^{-\dim X_i}+(1-q^{-\dim X_i})q^{-P}\right)
 \le (q^{-1}+q^{-P})^m .
$$
The last base is strictly less than one. Hence the analytic rank is at least a positive constant times $m$. Slice rank is at least this analytic rank directly. For a vanishing triple of codimensions $a,b,c$, with probability $q^{-a-b}$ the first two inputs lie in the indicated subspaces. Conditional on this, for each first input the output on the second subspace has rank at most $c$, giving zero with probability at least $q^{-c}$.

For example take $Y_*=k^m$, $Z_*=k^m$, $m\ge\max(P,3)$, one $U_i$ of dimension $m$ and the others of dimension two. Take $D_i$ one-dimensional. For each $i$ choose two independent coordinate functionals on $U_i$ and set $R_i(u,y)$ equal to their linear combination with coefficients $y_i,y_{i+1}$ from $Y_*$, times a fixed nonzero vector of $Z_*$, with cyclic indexing. After any one block is removed every coordinate of $Y_*$ is still detected, proving (1). All three mode dimensions are $\Theta(m)$, while $L_i$ may be arbitrary $m$-by-$m$ matrices, all acting between the same two spaces. This gives the asserted linear global rank with a local slice bound independent of $m$. One can instead let every $U_i$ grow, preserving the linear lower bound in the number of blocks. The proof neither supplies suitable lists for all tensors nor needs a low global rank on accepted instances.
