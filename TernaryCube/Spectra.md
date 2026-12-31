# Prescribed vertex spectra for the sharp cube inequality

Let $T$ be the inverse of the infimum generalized visibility over finite-dimensional triples of ternary measurements. Equivalently, $T$ is the supremum of the [twelve-edge cube score](../TernaryIncidenceBounds/Cubes.md), Section 3. Its square root is the supremum in the [incidence trace norm problem](../TernaryPhaseOptimum/Incidence.md), Section 4.

We remove all free vertex weights in both formulations. Even **the number of distinct eigenvalues needed for a given accuracy is independent of the matrix size**. Multiplicities can grow, but only through a single common integer factor. The proof uses a smooth window on a geometric progression of eigenvalues. The key estimate damps interactions between distant eigenvalues before bounding the window error.

The shifted tensor powers in Section 4 and the sine weights come from the coherent state exchange method. See [Leung, Toner and Watrous, pp. 4–5](https://arxiv.org/abs/0804.4118), who credit the sine weighting to Shor via Harrow. We use the same weights for shifts of arbitrary lengths, with box dimensions chosen to implement a prescribed density exactly after rounding and compression.

## 1. Two tests with no choice of densities

Fix $N\ge1$ and rational $q>1$. Write $\delta=\log q$. Take any positive integer $M$ for which all $m_j=Mq^j$ are integers, $0\le j<N$. On the space $\mathcal H=\bigoplus_{j=0}^{N-1}\mathbb C^{m_j}$ prescribe the density
$$
 \Omega=\bigoplus_{j=0}^{N-1}\frac{w_j^2}{m_j}I_{m_j},
 \qquad w_j=\sqrt{\frac{2}{N+1}}\sin\frac{\pi(j+1)}{N+1}.
$$
Extend $w$ by zero outside this interval. The sum of its squares is one by the geometric series for the roots of unity.

* Let $B_{N,q}$ be the supremum of the cube score with the usual constraints and with the following fixed vertex data for every $S\subseteq\{1,2,3\}$, where $d_S=2^{|S|}$.
$$
 K_S=\ell^2((\mathbb Z/2)^3)\otimes\mathbb C^{d_S}\otimes\mathcal H,\qquad
 Z_S=I_8\otimes I_{d_S}\otimes\Omega/216 .
$$
For $i\in S$, $J_{S,i}$ flips bit $i$ in the first factor. In particular the vertex trace is $d_S/27$.
* Let $C_{N,q}$ be the supremum over incidence-supported block contractions $X$ on the ternary point-line graph of
$$
 \frac1{27}\sum_{v\sim L}\|\Omega^{1/2}X_{vL}\Omega^{1/2}\|_1 ,
$$
where all blocks act on $\mathcal H$.

Both suprema include all admissible $M$. Put
$$
 c_q=\frac{(1+\sqrt q)^2}{4\sqrt q},\qquad
 b_{N,q}=\frac{4\pi^2}{(N+1)^2\delta^2}.
$$

**Theorem.** Uniformly over all matrix sizes,
$$
 \begin{aligned}
 B_{N,q}&\le T\le c_q\big(B_{N,q}+3b_{N,q}\big),\\
 C_{N,q}&\le\sqrt T\le c_q\big(C_{N,q}+\sqrt3\, b_{N,q}\big).
 \end{aligned} \tag{1}
$$
For $N=n^2$, $q=(1+1/n)^2$ one has $c_q-1=1/(4n(n+1))$ and $\delta\ge1/n$. Thus $B_{N,q}=T+O(1/N)$ and $C_{N,q}=\sqrt T+O(1/N)$. These quantitative bounds control the spreads of the spectra even for inputs of increasing ranks, complementing the [finite group tower](../TernaryIncidenceBounds/Covers.md), whose approximation estimate fixes the input size.

In particular, the unrestricted inequality at the [six-dimensional comparison value](../TernaryPhaseOptimum/Root.md) is equivalent to $B_{n^2,(1+1/n)^2}\le1+s_*$ for all $n$, or even along any unbounded subsequence. The analogous statement holds for $C$ with the square root on the right. A bound with an additive error tending to zero along such a subsequence also suffices. The lower bounds in (1) follow immediately by restricting the unrestricted problems.

## 2. Two elementary estimates

**Rounding.** A unit vector $a$ with nonnegative entries can be rounded by replacing each positive $a_i$ independently by one of the two neighboring powers of $q^{1/2}$, retaining its expectation. Leave zero unchanged. The resulting vector $r$ satisfies
$$
 \mathbb E r=a,\qquad \mathbb E\|r\|^2\le c_q .
$$
Indeed between $\alpha$ and $\beta=\alpha\sqrt q$ the second moment at mean $u$ is $(\alpha+\beta)u-\alpha\beta\le c_q u^2$ by completing the square. For a matrix $A$ with real nonnegative diagonal,
$$
 \mathbb E\operatorname{Re}(r^*Ar)\ge\operatorname{Re}(a^*Aa).
$$
For two unit vectors $a,b$ rounded independently to $r,s$, one has $\mathbb E(r^*As)=a^*Ab$ and $\mathbb E(\|r\|\|s\|)\le c_q$. It follows by averaging with weights $\|r\|^2$ or $\|r\|\|s\|$ that after normalizing the rounded vectors there is a choice giving at least $1/c_q$ times the original nonnegative real score. Only finite convex combinations are involved.

**Shifts.** Set $W(l)=\sum_h w_h w_{h+l}$ for integer $l$. The sine addition formula gives $W(1)=\cos(\pi/(N+1))$. By telescoping translates in $\ell^2$,
$$
 0\le1-W(l)\le l^2(1-W(1))\le\frac{\pi^2 l^2}{2(N+1)^2}.
$$
If $a_i=q^{-k_i/2}/\sqrt D$, $D=\sum_i q^{-k_i}$, with integers $k_i$, then
$$
 a_i a_j\big(1-W(k_i-k_j)\big)
 \ \le\ b_{N,q}\,\frac{a_i^2+a_j^2}{2}. \tag{2}
$$
Indeed the ratio of the arithmetic mean on the right to $a_i a_j$ is $\cosh((k_i-k_j)\delta/2)$, at least $(k_i-k_j)^2\delta^2/8$. Thus for any $A$ with absolute row and column sums bounded by $R$, multiplying each entry in the quadratic score by $W(k_i-k_j)$ changes its value by at most $Rb_{N,q}$.

There is an exact dimension identity behind these shifts. Split each box $j$ of $\mathcal H$ into parts indexed by $i$ of dimensions $m_j a_i^2$. This is possible after choosing $M$ sufficiently divisible since the squares are rational. Collect parts with the same $h=j-k_i$. Their dimensions are equal to
$$
 r_h=M q^h/D
$$
for every $i$ in $I_h=\{i: 0\le h+k_i<N\}$. Only nonempty sets are used. Consequently $\mathcal H$ is a direct sum of $r_h$ copies of the coordinate space on $I_h$, over these $h$. On each copy the square root of $\Omega$ is diagonal with entries
$$
 w_{h+k_i}\, a_i/\sqrt{r_h}. \tag{3}
$$
This permits a realization of the shifted score by direct sums of compressions.

## 3. Proof for the cube

By [visibility duality](../PhysicalTernary/Symmetry.md), $T$ is the supremum of
$$
 \sum_\alpha\operatorname{Tr}\big(P_\alpha\sqrt Z F_\alpha\sqrt Z\big),\qquad
 Z\ge0,\quad\operatorname{Tr}Z=1,\quad F_\alpha\ge0,\quad
 \sum_{\alpha\in C}F_\alpha\le I
$$
for every selection $C$ of one outcome from each setting. The $P_\alpha$ are the effects of three arbitrary ternary POVMs. Indeed each dual test is bounded above by $Z$ and hence can be written as $\sqrt Z F_\alpha\sqrt Z$ using the inverse on its support. We may compress all data to that support and diagonalize $\sqrt Z$ with entries $a_i$.

The score is $a^*Aa$ for
$$
 A_{ij}=\sum_\alpha (P_\alpha)_{ij}(F_\alpha)_{ji}.
$$
This Hermitian matrix has nonnegative diagonal and absolute row and column sums bounded by three. For each $i$ use Cauchy-Schwarz over $j,\alpha$ and
$$
 \sum_\alpha P_\alpha^2\le3I,\qquad
 \sum_\alpha F_\alpha^2\le\sum_\alpha F_\alpha\le3I ,
$$
where the last estimate follows by averaging selections. Round and normalize $a$ by Section 2, obtaining entries $q^{-k_i/2}/\sqrt D$. Denote the normalized rounded vector again by $a$.

On each copy in (3) take the principal compressions of all $P_\alpha,F_\alpha$ to $I_h$. These are still POVMs and admissible tests. Taking their direct sums and using $\Omega$ as the new density gives the exact score
$$
 \sum_{ij}a_i A_{ij} a_j W(k_i-k_j)
$$
because the $r_h$ copies cancel the divisor in (3) after squaring. This is at least the original score divided by $c_q$, less $3b_{N,q}$.

We justify explicitly that the resulting score is bounded by $B_{N,q}$, even though compression can destroy projectivity. Use the regular direct sum over the $216$ outcome permutations in [the cube argument](../TernaryIncidenceBounds/Cubes.md), Section 2. Put the relabeled input on each summand and the corresponding relabeled unwhitened dual tests divided by $216$ there. The total bound is $I_{216}\otimes\Omega/216$, and the score is unchanged. In each isotypic component the multiplicity space is $\mathbb C^{d_S}\otimes\mathcal H$ and the bound there is $I_{d_S}\otimes\Omega/216$, where $S$ is the set of standard factors.

For the input block of outcome zero in the two sign sectors, use the notation of that argument. Covariance and completeness still give
$$
 \begin{pmatrix}I/3&T_s^*\\T_s&C_s\end{pmatrix}\ge0,
 \qquad C_++C_-=2I/3 .
$$
Put $E_s=3C_s/2$. The Schur complement gives $T_sT_s^*\le 2E_s/9$, hence $T_s=(\sqrt2/3)\sqrt{E_s}U_s$ for a contraction $U_s$ by factoring on the support. Against an edge test with blocks $A_s,D_s,B_s$, the three labels contribute before multiplicity at most
$$
 \operatorname{Tr}A_s+2\operatorname{Tr}(E_s B_s)
 +2\sqrt2\,\|D_s\sqrt{E_s}\|_1 ,
$$
by trace norm duality. This is exactly the corresponding term of the binary objective, with the same feasible dual blocks. Finally the eight sign flips in Section 3 of the cube argument give the stated factor $\ell^2((\mathbb Z/2)^3)$ and bit reflections at the representative vertices. The scale $1/8$ in that direct sum is canceled by the scale $8$ on restricting to one cube. This gives the exact prescribed $Z_S$ and proves the first upper estimate.

**Linear dependence on the original dimension.** If $T_d$ denotes the unrestricted dual supremum in dimension $d$ and $B_{N,q,M}$ the cube score supremum with a single admissible $M$, then
$$
 T_d\le c_q(B_{N,q,M}+3b_{N,q}+3d/M).
$$
Indeed in the decomposition of Section 2 keep only $\lfloor r_h\rfloor$ copies, retaining the entries (3) with the original real $r_h$ in their denominators. At each box $j$ this leaves fewer than $d$ slots unused, since each index $i$ loses less than one slot. Fill them with arbitrary POVMs and zero tests. Relative to the ideal sum with real multiplicities, the lost trace weight is at most $\sum_j w_j^2d/m_j\le d/M$. The loss in score is at most three times that weight by the row and column bounds applied to each compressed quadratic form. The same cube conversion now proves the estimate.

## 4. Proof for the incidence formulation

In the incidence trace norm formula one can require all point densities to coincide and all line densities to coincide within each side. Indeed first equalize the traces to $1/27$ by transitive direct sums as in [the incidence formula](../TernaryPhaseOptimum/Incidence.md), Section 4. Then take another direct sum of all graph translates, dividing the densities by the number of translates. Every point now has the same list of summands up to reordering, and the same holds for lines. Change bases separately at points and lines, absorbing the changes into the block rows and columns of $X$. We have reduced to densities $\operatorname{diag}(a_i^2)/27$ and $\operatorname{diag}(b_j^2)/27$ with two nonnegative unit vectors $a,b$. Zero coordinates can be dropped on either side, allowing rectangular blocks.

Choose edge contractions $U_{vL}$ by trace norm duality so the score is $\operatorname{Re}(a^* A b)$, where
$$
 A_{ij}=\frac1{27}\sum_{v\sim L}
 (X_{vL})_{ij}\overline{(U_{vL})_{ij}} .
$$
The absolute row sums of $A$ are bounded by $\sqrt3$. Indeed at fixed $v,i$ the squared row entries of $X$ sum to at most one, and the corresponding squared entries of the three $U$ blocks sum to at most three. Apply Cauchy-Schwarz and average over $v$. The absolute column sums have the same bound.

We first arrange that the two vectors are identical up to arbitrarily small score loss. Pad by zeros to equal lengths and for an integer $m$ use the unit vector
$$
 e=\frac1{\sqrt m}\bigoplus_{h=0}^{m-1}
       a^{\otimes h}\otimes b^{\otimes(m-1-h)} .
$$
Tensor all $X,U$ blocks with the identity on this extra space and use $a\otimes e,b\otimes e$. The score is unchanged. After separate coordinate permutations the two vectors agree on $m-1$ summands, because the tensor powers in one list are shifted by one in the other. Apply those permutations to the rows and columns of both $X,U$. The vectors are now within $\sqrt{2/m}$ of each other, so replacing the second by the first costs at most $\sqrt{6/m}$ by $\|A\|\le\sqrt3$ from the row and column bounds. The new $A$ here is always formed from the new blocks.

Finally tensor the common vector with $(1,1)/\sqrt2$ and all $X,U$ blocks with the two-by-two swap. This keeps the score while forcing the diagonal of $A$ to vanish. Drop common zero coordinates. The quadratic rounding of Section 2 now applies to the common vector, retaining at least the nonnegative score divided by $c_q$.

Use (3) simultaneously at every point and every line. Compress $X$ to the indicated coordinates on each side, and compress each $U_{vL}$ likewise. The direct sums remain contractions with the required support. Pairing these edge contractions against the new weighted blocks gives the shifted quadratic score exactly as in Section 3. The trace norms can only increase that score. By (2) the shift costs at most $\sqrt3\,b_{N,q}$. Letting $m$ tend to infinity proves the second upper estimate in (1). $\square$

The estimates give no uniform bound on $M$, and no assertion that the comparison value is the unrestricted optimum.
