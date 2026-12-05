# Sharp weighted stability for three Lens observations

Three gluing observations control weighted distance to block rank one without an entrywise lower bound. The exponent is sharp under normalization by the maximum entry. For rational graph templates the same construction repairs actual marked Manin extension-count programs by changing just the fixed data marking of a common probe.

## The sharp weighted bound

Let $M\in[0,\Lambda]^{A\times B}$, where $\Lambda>0$, and let $\alpha,\beta$ be probability masses on the two finite alphabets. For rows $a,u$ and columns $b,v$ write $x=M_{ab}$, $y=M_{uv}$, $z=M_{av}$ and $w=M_{ub}$. Define the measured deficiency and the weighted norm by
$$
D(M)=\sum_{a,u,b,v}\alpha_a\alpha_u\beta_b\beta_v xzw(xy-zw)^2,\qquad
\|M\|_1=\sum_{a,b}\alpha_a\beta_b|M_{ab}|.
$$
A nonnegative matrix is block rank one if its positive support is a disjoint union of complete bipartite blocks, each of rank one. The preceding Lens result uses the same $D$ and proves that $D=0$ characterizes the face on the positive-mass rows and columns. Its observations are the three gluing coordinates for $3211,2122,1033$ with coefficients $1,-2,1$. [Quantitative Lens face](https://github.com/Dugongue/MathProofs/blob/main/ManinLensCombinatorialTransfers/QuantitativeLensFace.md)

**Theorem.** There exists a block-rank-one $M'$ with
$$
 \|M-M'\|_1\le 10\Lambda\bigl(D(M)/\Lambda^7\bigr)^{1/7}.
$$
For rational input, $M'$ can be chosen rational with constant $12$. The exponent $1/7$ is best possible even with fixed uniform masses, a fixed alphabet of size three per side and $\max M=1$.

Scale to $\Lambda=1$ and discard zero masses. If $D=0$ take $M'=M$. Otherwise let $t=D^{1/7}\le1$. Repeatedly remove any row or column whose remaining weighted sum of entries is less than $t$, and leave their entries zero in the output. Their total mass of entries is at most $2t$, since at deletion it is at most $t$ times the mass of the removed vertex. If no core remains this proves the bound. On the core, every row sum and column sum is at least $t$, with the original masses. The core deficiency is at most $D$ because its nonnegative rectangle terms form a subset of the original ones.

### Column coupling and a rank-one reconstruction

For each remaining column put $c_b=(\sum_a\alpha_a M_{ab}^2)^{1/2}$, so $c_b\ge t$ by Cauchy–Schwarz, and set $f_b=M_{\bullet b}/c_b$. The probability profile of column $b$ is $(\alpha_u f_b(u)^2)_u$. Give each column the ordered pair of winners from two independent shared exponential races. In one race use independent mean-one exponentials $E_u$, with winner for profile $P$ minimizing $E_u/P_u$ over positive $P_u$.

For two profiles $P,Q$, the probability they both select row $u$ is
$$
\biggl(\sum_j\max(P_j/P_u,Q_j/Q_u)\biggr)^{-1}
$$
when $P_u,Q_u>0$, and zero otherwise. Condition on $E_u$ and integrate the product of the other survival probabilities to obtain this formula. Summing its bound below by $\min(P_u,Q_u)/\sum_j\max(P_j,Q_j)$ shows one-race mismatch probability at most $\|P-Q\|_1$. One-race collision probability is at most $\sum_u\min(P_u,Q_u)$ by the two marginals. For columns $b,v$ put $f=f_b$, $g=f_v$, $O=\sum_u\alpha_u f(u)g(u)$, and $d=\|f-g\|_{2,\alpha}$. The two-race collision probability $H_{bv}$ satisfies
$$
 1-H_{bv}\le 4d,\qquad H_{bv}\le O^2,\qquad 0\le O\le 1 .
$$
Indeed $\|f^2-g^2\|_{1,\alpha}\le 2d$ by Cauchy–Schwarz, and $\min(f^2,g^2)\le fg$. This is a shared weighted exponential coupling. [Angel–Spinka, Proposition 6](https://arxiv.org/abs/1903.00632)

Independently, row $a$ chooses a column $v$ with probability $\beta_v M_{av}/r_a$, where $r_a=\sum_v\beta_v M_{av}$, and uses that column's label. The output is zero between different labels. Where the labels agree, set $M'_{ab}=M_{av}c_b/c_v$. Inside each block this is the product of the row factor $M_{av}/c_v$ and the column factor $c_b$, so it is block rank one.

For a fixed pair $b,v$, the expected weighted error, omitting the outer factor $\beta_b\beta_v$, is bounded by
$$
 \frac{c_bc_v}{t}\left[(1-H_{bv})\sum_a\alpha_a f(a)g(a)+
 H_{bv}\sum_a\alpha_a g(a)|f(a)-g(a)|\right]
 \ \le\ \frac{5c_bc_v}{t}O d.
\tag{1}
$$
Here $1/r_a\le1/t$ and $\sum_a\alpha_a g(a)|f(a)-g(a)|\le d$. Independence allows the collision probability to be taken outside the row sum.

### Rectangle energy controls the reconstruction

For fixed $b,v$ let $D_{bv}$ be the sum over the ordered rows in the deficiency, without the column weights. With $p=f(a)$, $q=g(a)$ and $\Delta(u)=p g(u)-q f(u)$, the symmetrized energy satisfies
$$
 D_{bv}+D_{vb}\ \ge\
 c_b^3c_v^3\min(c_b,c_v)
 \sum_a\alpha_a p q\sum_u\alpha_u(f(u)+g(u))\Delta(u)^2.
$$
This follows by multiplying the factors in $xzw(xy-zw)^2$ in both orientations. The coefficient of $f(u)$ is $c_b^4c_v^3$, and that of $g(u)$ is $c_b^3c_v^4$.

For each $a$,
$$
 \sum_u\alpha_u\Delta(u)^2
 =p^2+q^2-2pq O\ \ge\ \tfrac12(p^2+q^2)d^2,
$$
using $d^2=2(1-O)$. Also $|\Delta(u)|\le(p+q)(f(u)+g(u))$. When $p+q>0$, Jensen's inequality gives
$$
 \sum_u\alpha_u(f(u)+g(u))\Delta(u)^2
 \ \ge\ \frac{(\sum_u\alpha_u\Delta(u)^2)^{3/2}}{p+q}
 \ \ge\ \tfrac14(p^2+q^2)d^3.
$$
The case $p=q=0$ is immediate. Multiply by $pq$ and sum over $a$. Since $pq(p^2+q^2)\ge 2p^2q^2$ and $\sum_a\alpha_a p^2q^2\ge O^2$, the symmetrized energy is at least
$$
 \tfrac12 c_b^3c_v^3\min(c_b,c_v) O^2d^3.
\tag{2}
$$

Cubing $Od$ and using $O\le1$, (1) and (2) bound the pair cost by $5\cdot2^{1/3}t^{-4/3}(D_{bv}+D_{vb})^{1/3}$. Summing with the column weights and using concavity, the expected core error is at most $5\cdot4^{1/3}t^{-4/3}D^{1/3}<8t$. Some outcome therefore costs at most $10t$ including the pruning.

For rational repair keep the same race probabilities, which are rational because they use squared norms. In the reconstruction replace each $c_b$ by its upward dyadic rounding $\widehat c_b$ at mesh at most $t^2/8$. Since $c_b\ge t$, any ratio $\widehat c_b/\widehat c_v$ differs from $c_b/c_v$ by a relative amount at most $t/8$. The expected core output mass before rounding is at most $1+8t$. The additional expected error of rounding is at most $t(1+8t)/8$. Hence a rational outcome has cost at most $12t$. This is an existence proof using a finite family of output choices. With rational input one may enumerate all possible column labels and row-neighbor choices and select the least-cost candidate using exact arithmetic.

For sharpness use the diagonal block sum of the $1\times1$ matrix $(1)$ and $\epsilon$ times the $2\times2$ path matrix with three ones. Use uniform masses on the three rows and columns. The only nonzero rectangle terms lie in the path block, so $D=\epsilon^7/81$. A repair restricted to that block is still block rank one. If its weighted error were less than $\epsilon/36$, each of the four entries would differ by less than $\epsilon/4$. Three entries would then exceed $3\epsilon/4$, the missing one would be below $\epsilon/4$, and the minor could not vanish: the product of the two positive off-diagonal entries exceeds $9\epsilon^2/16$, while the other product is below $5\epsilon^2/16$. A block-rank-one matrix with three positive corners must have zero minor on this rectangle. Thus the weighted error is at least $\epsilon/36$, proving the claimed exponent.

## Changing only a data marking in Manin's extension problem

The rational repair can be applied to an actual weighted counting program made from marked four-dimensional probes. Use the earlier integral-coordinate Boolean compiler over $\mathbb F_2$ and take the Postnikov $3$-truncation of its fixed Whitehead target. Denote this fixed pointed finite homotopy type by $Y$. It has $\pi_2=(\mathbb F_2)^4$ and $\pi_3=\mathbb F_2$, with the same bracket as the compiler. The Boolean wire and gate constraints are imposed by attaching four-cells to a wedge of two-spheres under the fixed anchor marking. [Whitehead point-count compiler](https://github.com/Dugongue/MathProofs/blob/main/ManinLensCombinatorialTransfers/WhiteheadPointCounts.md)

For $a,b>0$ and a fixed bit length $L$, build one Boolean circuit with row index, column index and a free $L$-bit counter, with the $ab$ table values as additional input bits. Reject invalid indices. Select the indexed table entry using Boolean gates and accept precisely when the counter is less than that entry. Compile this circuit once. Mark the two input-index sphere wedges separately and mark the data-bit spheres with the chosen table. Each marking bit fixes the first-coordinate Boolean value in its corresponding left wire sphere, and the gates determine its right wire value. For an integer table $N$ with $0\le N_{ij}<2^L$, the ordinary relative extension count at marks $i,j$ is exactly $N_{ij}$. Every accepted counter assignment gives one extension class because the remaining wires are forced and $\pi_4(Y)=0$.

For the weighted interpretation, before imposing the four-cell constraints the relative mapping space is a product of copies of $\Omega^2Y$, one per free sphere, with fixed anchor, index and data spheres. The attaching spheres give a map to a product of $\Omega^3Y$, which is homotopically discrete. Attaching the disks selects the zero components of these attaching classes. Every selected component is therefore $K((\mathbb F_2)^s,1)$, where $s$ is the number of free sphere maps in the fixed probe. Consequently its mass is $2^{-s}$, and the weighted kernel is exactly $2^{-s}N$. The admissible index marks have equal component masses on each side. Restricting to these finite families, or discarding all other zero rows and columns, gives the uniform conditional measures of the stability theorem. [Marked graph-count realization](https://github.com/Dugongue/MathProofs/blob/main/ManinLensCombinatorialTransfers/MarkedMotifCountsAllFields.md)

Glue one compiled probe per edge of a named bipartite graph $F$, identifying the index marks at each vertex on its side and sharing the fixed anchor and data marks. The result counts exactly the ordinary partition function
$$
 \sum_{\sigma,\tau}\prod_{uv\in E(F)}N_{\sigma(u),\tau(v)}
$$
when all vertices are incident to edges, since edge counters and their auxiliary wires then extend independently given the common index values. Isolated vertices multiply this expression by their alphabet sizes and can be treated separately. The weighted version differs by a known power of two from the number of free sphere maps. All compiled probes have dimension at most four. The fixed target can be replaced by a finite simplicial representative in the range needed for ordinary relative classes by retaining its five-skeleton in a degreewise finite model. Weighted components use the full finite homotopy type above.

Clear denominators first for any rational table and absorb the common scale into the kernel normalization. Let the resulting original integer table be $B$ with maximum $H>0$, and use uniform masses on its $a,b$ indices. Apply rational rounding to $M=B/H$. For any nonzero $D(M)$ its numerator over $a^2b^2H^7$ is a positive integer. Thus a dyadic mesh satisfying the rounding requirement can be chosen with a number $m$ of bits polynomial in $\log(a b H)$, using just this denominator bound. After deterministic pruning, write the rounded core column norms as $k_b/2^m$. The integer $Q=\prod_b k_b$ over the retained columns has bit length polynomial in $b$ and $m$, and is determined before choosing any random labels. The original integer table $QB$ and the repaired integer table with entries $Q B_{av}k_b/k_v$ on matched labels fit in one common polynomial bit length $L$, since $k_b\le 2^m+1$. For an empty core or zero deficiency one can take $Q=1$. Use these two tables as data markings on the same compiled probe, and divide the ordinary kernel by $Q$, or the weighted kernel by $2^{-s}Q$. This gives the original $B$ and its rational weighted repair with unchanged target and probe shape. Thus the same three gluing observations, after their known normalizations, bound a repair inside this family of actual extension-count programs.

For the repaired marking, all graph-probe counting is polynomial time. For each connected input component with an edge, choose the image block. Inside a block with entries $s_i t_j$, the contribution factors into one sum of $s_i^{\deg(u)}$ per left vertex and one sum of $t_j^{\deg(v)}$ per right vertex. Add over blocks and multiply over connected components. This conclusion concerns the specified family of glued graph probes.


## An expected-polynomial construction for rational input

The rational repair with constant $12$ proves existence. A randomized algorithm with exact verification and expected polynomial running time achieves constant $24$. Normalize to $\Lambda=1$. A zero deficiency requires no change. All positive-deficiency pruning decisions and dyadic mesh choices can be made by comparing seventh powers of rationals. For the chosen mesh, test a dyadic upper bound on $c_b$ by squaring, and compute the smallest valid numerator by integer search. The two race profiles and all row-choice probabilities are rational. The least positive race probability has polynomial bit length, because every normalized probability is a quotient of rational weighted sums of squared entries.

Simulate two finite-precision exponential races. To control the comparisons, couple each sampled dyadic uniform number $U'$ to an ideal uniform $U$ by taking $U'$ as the midpoint of the binary-prefix interval containing $U$. The ideal exponential is $-\log U$. If the core has $r$ rows, take the cutoff $u_0=1/(64(r+1))$. With probability at least $1-2r u_0$ all $2r$ ideal uniform variables exceed $u_0$. Choose the prefix length so each $U'$ differs from its ideal $U$ by at most $u_0/2$ and so the error in $-\log U$ from discretizing $U$ is less than $p_{\min}\delta/4$, where $p_{\min}$ is the least positive profile probability and $\delta$ is specified below. This follows from the derivative bound $2/u_0$ on $[u_0/2,1]$. Compute $-\log U'$ with error at most $p_{\min}\delta/4$. To do so, reduce its argument by powers of two into $[1/2,1]$ and use the geometrically convergent series $\sum_{j\ge1}(1-x)^j/j$, also at $x=1/2$ for $\log 2$. The required prefix and series lengths are polynomial in the input bit length.

Each scaled race score then differs from its ideal score by at most $\delta/2$. A pair of ideal scores in a given column and race are independent exponential variables of rates at most one, so the probability of their gap being at most $2\delta$ is at most $4\delta$ by conditioning on one score and bounding the density of the other. With $R=1+2r^2 c$ for $c$ core columns, choose $\delta=1/(64R)$. By the union bound all ideal winners agree with the finite-precision winners except on an event of probability below $1/4$. The row draws can be made exactly from rational probabilities by random bits and rejection, with expected polynomial cost.

The ideal rational reconstruction has expected cost at most $12t$ so it passes the bound $24t$ with probability at least $1/2$. Hence the finite-precision reconstruction has probability at least $1/4$ of passing. The candidate is block rank one for every outcome, including ties resolved arbitrarily. Accept when its exact rational weighted cost $C$ satisfies $C^7\le24^7D$. Otherwise resample. This gives the stated expected running time and a verified bound on the actual output.
The weighting and topological probe assertions above are written proofs. The finite scalar inequalities used in the rectangle-energy estimate have a separate Lean check.
