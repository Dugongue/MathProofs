# Deterministic sharp Lens repair and symmetric Manin graph probes

The sharp weighted Lens bound can be attained deterministically in polynomial bit time. The same three observations also give a sharp repair theorem on a single symmetric state space. A symmetric repair changes only the data marking of a fixed Manin probe and gives polynomial-time counts on the glued probes of arbitrary finite graphs.

## Statement

Let $M$ be a finite nonnegative rational matrix with rational probability masses $\alpha_a,\beta_b$ on its row and column sets. Write $\Lambda=\max M$ and
$$
D(M)=\sum_{a,u,b,v}\alpha_a\alpha_u\beta_b\beta_v\,xzw(xy-zw)^2,
\qquad x=M_{ab},\quad y=M_{uv},\quad z=M_{av},\quad w=M_{ub}.
$$
This is the deficiency given by the previous three Lens gluing observations. Measure errors by the weighted entrywise $\ell^1$ norm. A nonnegative matrix has block rank one when its positive support is a union of complete bipartite blocks on disjoint sets of rows and columns, with rank one in each block. Zero rows and columns are allowed.

**Theorem.** There is a deterministic polynomial-time algorithm returning a rational block-rank-one matrix $R$ with
$$
\|M-R\|_1\le 12D(M)^{1/7}.
$$
If $M$ is symmetric and $\alpha=\beta$ on its common state space, a deterministic polynomial-time algorithm returns a symmetric rational block-rank-one matrix $S$ with
$$
\|M-S\|_1\le25D(M)^{1/7}.
$$
The exponent in the symmetric assertion is optimal even for three states, uniform masses and $\Lambda=1$. The repaired symmetric kernel belongs to the same fixed-target, fixed-probe family of marked Manin graph-count programs as the original kernel. The repair is a change of the table data marking, with input and output tables encoded at one common scale and bit length.

The weighted bound used below is the sharp rectangle-energy argument of the earlier proof. The new step is to make every pairwise conditional collision exactly computable. The uncolored graph consequence also requires a symmetric rounding that retains block rank one. [Earlier weighted Lens bound](https://github.com/Dugongue/MathProofs/blob/main/ManinLensCombinatorialAdvances/SharpWeightedLensRepair.md)

## An explicit weighted atom universe

For $\Lambda=0$ return zero. Otherwise normalize to $\Lambda=1$, which divides $D$ by the seventh power of the scale. Work on positive-mass indices, and extend by zeros on discarded indices. Zero deficiency already characterizes block rank one on these indices. In the positive case put $t=D(M)^{1/7}\le1$. Repeatedly remove any row or column of current weighted sum less than $t$. In total the deleted entry mass is at most $2t$. On the surviving core every weighted row sum $r_a=\sum_b\beta_b M_{ab}$ and column sum is at least $t$. If the core is empty the deletion already suffices. Define
$$
c_b=\left(\sum_a\alpha_a M_{ab}^2\right)^{1/2},\qquad
f_b(a)=M_{ab}/c_b,\qquad P_b(a)=\alpha_a f_b(a)^2.
$$
Here $c_b\ge t$ by Cauchy–Schwarz and each $P_b$ is a probability profile. In particular $P_b$ is rational even when $c_b$ is irrational.

At each row coordinate $a$, split the interval from zero to $\max_b P_b(a)$ at all distinct breakpoints $P_b(a)$, including zero. The resulting positive-length intervals are distinct atoms for that coordinate, with weights equal to their lengths. Column $b$ takes the set $A_b$ of all atoms lying below its breakpoint at their respective coordinates. There are at most the number of retained matrix entries many atoms, $A_b$ has total weight one, and
$$
\mu(A_b\cap A_v)=\sum_a\min(P_b(a),P_v(a)),\qquad
\mu(A_b\cup A_v)=\sum_a\max(P_b(a),P_v(a)).
$$

Use a random weighted permutation of the atoms, drawing the next atom from those still available with probability proportional to weight. For any nonempty subset $U$ of available atoms, its first hit is weight-proportional on $U$. This follows by induction on the available atoms. A first draw outside $U$ leaves its first-hit probability unchanged by the induction hypothesis, and the first draw inside $U$ already has the desired proportions. The winner for column $b$ is the first atom in $A_b$. Two columns have the same winner exactly when the first hit of their union belongs to their intersection. Thus the one-permutation collision probability is the weighted Jaccard ratio $J_{bv}=\mu(A_b\cap A_v)/\mu(A_b\cup A_v)$. Use two independent permutations and give each column the ordered pair of winners as its label. [Consistent weighted sampling](https://www.microsoft.com/en-us/research/wp-content/uploads/2010/06/ConsistentWeightedSampling2.pdf)

For $f=f_b$, $g=f_v$, put $O=\sum_a\alpha_a f(a)g(a)$ and $d=\|f-g\|_{2,\alpha}$. If $h=\sum_a\min(P_b(a),P_v(a))$, then $J_{bv}=h/(2-h)$ and $h\le O\le1$. Indeed, $\min(f^2,g^2)\le fg$. Also $\|P_b-P_v\|_1=2(1-h)$, and Cauchy–Schwarz gives $\|P_b-P_v\|_1\le2d$. Consequently
$$
 H_{bv}=J_{bv}^2\le O^2,\qquad 1-H_{bv}\le 4d.
$$
These are the two collision bounds required by the previous rectangle-energy proof.

## Rational objective and conditional choices

A row independently chooses a column $v$ with probability $\beta_v M_{av}/r_a$ and takes that column's label. For matching labels output $M_{av}c_b/c_v$ at entry $(a,b)$, and use zero otherwise. Matching blocks have row factors $M_{av}/c_v$ and column factors $c_b$.

For a fixed column pair $b,v$, divide its expected error by the outer weight $\beta_b\beta_v$. The bound is
$$
\frac{c_bc_v}{t}\left[(1-H_{bv})O+H_{bv}\sum_a\alpha_a g(a)|f(a)-g(a)|\right]
\le \frac{5c_bc_v}{t}Od.
$$
Here $\sum_a\alpha_a g(a)|f(a)-g(a)|\le d$. Write $D_{bv}$ for the sum of the core deficiency over the ordered rows, without the outer column weights. The earlier energy calculation gives
$$
D_{bv}+D_{vb}\ge \frac12 c_b^3c_v^3\min(c_b,c_v)O^2d^3.
$$
Hence the pair bound is at most $5\cdot2^{1/3}t^{-4/3}(D_{bv}+D_{vb})^{1/3}$. Weighted summation and concavity bound expected core cost by $5\cdot4^{1/3}t^{-4/3}D^{1/3}<8t$. The expected output mass before rounding is at most $1+8t$.

Choose a common dyadic mesh at most $t^2/8$ and round every $c_b$ up to $\widehat c_b$ on this mesh. The ratio $\widehat c_b/\widehat c_v$ differs from $c_b/c_v$ by at most a relative factor of $t/8$, since $c_b,c_v\ge t$. Thus rounding adds at most expected cost $t(1+8t)/8$, and the total expected cost including the deletions is less than $12t$. The mesh can be selected by rational comparisons using $t^7=D$. The rounded square roots are found by integer search comparing squares. Their bit lengths are polynomial because a positive rational deficiency has polynomial bit length.

Keep these rounded norms fixed throughout the deterministic algorithm. For each column pair precompute the rational costs
$$
 A_{bv}=\beta_b\beta_v\sum_a\alpha_a\frac{M_{av}}{r_a}M_{ab},
\qquad
 B_{bv}=\beta_b\beta_v\sum_a\alpha_a\frac{M_{av}}{r_a}
       \left|M_{ab}-M_{av}\frac{\widehat c_b}{\widehat c_v}\right|.
$$
They incorporate the expectation over row choices, conditional on a label disagreement or agreement, respectively. If the exposed prefixes of the two atom permutations are fixed, the one-permutation collision probability for a pair is exactly known. In a prefix already meeting the union, the probability is zero or one according as its first union atom misses or belongs to the intersection. For a prefix not yet meeting the union it is the unchanged rational $J_{bv}$. The two conditional one-permutation probabilities multiply across the independent remaining permutations. Therefore the exact conditional objective is the sum, over all pairs, of $A_{bv}(1-H_{bv})+B_{bv}H_{bv}$ with these updated collision probabilities, plus the pruning cost.

Expose a prefix by testing all possible next atoms and taking one minimizing this conditional objective, first for one permutation and then for the other. The current conditional objective is a positive weighted average of the options, so the minimum is no greater. When both labels are fixed, optimize the neighbor choice of each row separately. The output cost is at most the original expectation. This procedure takes polynomial bit time: there are linearly many prefix steps in the number of atoms, at most that many branches per step, and polynomially many rational terms of polynomial bit length per branch. Exact sums of these terms also have polynomial bit length, by taking products of their denominators. No exponential-size nonuniform sample space is enumerated.

## Symmetry on a common state space

Assume now that $M$ is symmetric with equal marginal masses. In the rectangular output $R$ let its row factor at state $i$ be $s_i$ with row label $r_i$, and its column factor $u_i$ with column label $c_i$. Give absent rows or columns a zero factor. The symmetric array
$$
S^0_{ij}=\sqrt{R_{ij}R_{ji}}
$$
has the following block form. A state has ordered label type $(r_i,c_i)$ and factor $z_i=\sqrt{s_i u_i}$. There is an entry $z_i z_j$ precisely when the type at $j$ is the reverse of the type at $i$ and both factors are positive. Thus a type equal to its reverse gives a full symmetric rank-one block, including the diagonal. Distinct reverse types give one complete bipartite support component, with entries equal to the product of the vertex factors. This is block rank one after a possibly different ordering of the columns.

The geometric mean of two nonnegative numbers is between them. For each entry its error against $M_{ij}=M_{ji}$ is at most $|R_{ij}-M_{ij}|+|R_{ji}-M_{ji}|$. Thus $\|S^0-M\|_1\le24t$. The arithmetic-geometric mean inequality also gives $\|S^0\|_1\le\|R\|_1\le1+12t$, using the same weights on both sides.

To maintain rationality, round each positive $z_i$ up with relative error at most $t/64$, using a common dyadic mesh; leave zero factors zero. This is possible in polynomial bit time by comparing rational squares. More explicitly, let $\lambda_0$ be the smallest positive entry of the normalized input and choose a positive rational $t_0\le t$ of polynomial bit length, for instance $D$ when $0<D\le1$. Every positive $s_i u_i$ in the rectangular algorithm is at least $\lambda_0 t/2$, since $\widehat c_i\ge t$ and $\widehat c_v\le2$. Therefore every positive $z_i\ge\lambda_0t/2$. A mesh at most $\lambda_0 t_0^2/128$ suffices and can be chosen before labeling. If the core is empty this step is unnecessary. The product rounding increases each positive entry by a relative amount at most $t/30$, so it adds at most $(1+12t)t/30<t$. The final rational symmetric output satisfies the claimed bound. Scaling back restores the assertion for arbitrary $\Lambda$.

For sharpness take uniform weights on three states and the direct sum of $(1)$ with $\epsilon\begin{pmatrix}1&1\\1&0\end{pmatrix}$. The sole contributing rectangle is in the second block, and the deficiency is $\epsilon^7/81$. If any block-rank-one repair has weighted error below $\epsilon/36$, each of the four entries in that block differs by less than $\epsilon/4$. The three positive corners remain positive and force a vanishing minor in the repair block. Yet the product of its off-diagonal entries exceeds $9\epsilon^2/16$ and the other product is below $5\epsilon^2/16$. This contradicts the zero minor. Therefore no exponent greater than $1/7$ works even for symmetric inputs and outputs.

## One Manin probe on arbitrary graphs

Use the earlier fixed pointed finite $3$-type Boolean compiler. A probe under two index marks and one table data marking has one ordinary relative extension class per accepted counter value. Its kernel is the table of nonnegative integers loaded into the data marking. A state uses the same bit representation on both index marks: the marked bit spheres lie in the same scalar wire coordinates of the fixed target. For a symmetric kernel, choose any orientation of the edges of an arbitrary finite graph and glue indexed edge probes at their appropriate state marks, identifying one state marking per vertex and sharing the fixed data marking. Each edge counter and its forced wires are private. Given the vertex indices, the counts therefore multiply over the edges. Summing over the indices yields exactly the symmetric graph partition function. If homotopy cardinalities are desired, the common factor from the free sphere maps is computed in the earlier probe theorem. [Fixed-target Whitehead data-mark realization](https://github.com/Dugongue/MathProofs/blob/main/ManinLensCombinatorialAdvances/SharpWeightedLensRepair.md)

For rational original input, clear denominators to start with an integral matrix $T$ of maximum entry $H$, then conduct the rounding on $M=T/H$. The common dyadic factors of the symmetric output have polynomial bit length and a mesh chosen before labeling. If their denominator divides $2^m$, then the integer tables $2^{2m}T$ and $2^{2m}H S$ share a common polynomial bit bound, computable from the input before the label choices. For example the factors before rounding are at most $\sqrt{2/t}$, which can be bounded using $t_0$. Zero-defect and empty-core cases need no extra denominator. Compile a single probe at this common bit length. Replacing the table marking changes that integer table alone, and dividing out the known scale gives the original and the repaired kernels. The number and dimensions of all topological targets and allowed probe dimensions remain as in the earlier compiler.

Counting in the repaired graph-probe family takes polynomial time for arbitrary graphs. In each connected source component with an edge, choose a support component of the repaired kernel. A self-dual label block accepts every graph and contributes the product of $\sum_i z_i^{\deg(v)}$ over its vertices, with the sum over that block and the rational output factors in place of $z_i$. A pair of distinct reverse types accepts just bipartite components. The bipartition, if it exists, has two orientations into the two types, and for each orientation the same product uses the indicated state set on each side. Isolated vertices contribute the number of states. Sum over the target support components and multiply across source components. This is the exact tractable output on the specified family of glued probes.

The mathematical repair and topological realization are written proofs. The Lean companion checks the first-hit recursion identity, the conditional minimum inequality, the Jaccard estimate and the geometric-mean error bound.
