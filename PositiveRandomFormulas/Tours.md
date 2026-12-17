# Directed Hamilton paths and cycles on a fixed positive interval

**Theorem 4.** There is an absolute $\epsilon_0>0$ with the following property. On a complete loopless directed graph with independent arc weights in $[1,1+\epsilon_0]$, the Hamilton path polynomial and directed Hamilton cycle polynomial have unbiased random monotone formulas of polynomial size, logarithmic depth and relative second moment at most two. Each formula is homogeneous and syntactically multilinear. For every inverse-polynomial relative tolerance they therefore have a deterministic nonuniform polynomial-size approximation by nonnegative arithmetic with one division at the output.

The path result allows weights on the two endpoints as well. The theorem concerns complete directed graphs with both directions available. A missing arc cannot be modeled by an allowed weight. The interval in this proof is smaller than the arbitrary fixed positive range in the matching theorems.

## 1. A local permanent estimate

Write $J$ for the all-ones matrix. If the $m$ by $m$ real matrix $E$ has zero row and column sums and $|E_{ij}|\le d$ for a sufficiently small absolute $d$, then
$$
\frac12 m!\le \operatorname{per}(J+E)\le2m!. \tag{1}
$$
Here is an elementary estimate uniform in $m$. The term of degree $k$ in $E$ after division by $m!$ is
$$
\frac1{k!(m)_k}\sum_{i_1,\ldots,i_k\ {\rm distinct}}
\sum_{j_1,\ldots,j_k\ {\rm distinct}}\prod_{t=1}^k E_{i_t j_t},
$$
with $(m)_k=m!/(m-k)!$. Enforce distinctness of each list separately by summing over permutations of its positions with signs, equating indices around each cycle. Indeed for any list the sum of signs of permutations preserving it is one if distinct and zero otherwise. Any permutation with a fixed point on either side contributes zero by a row or column sum. In absolute value the term is therefore at most
$$
\frac{d^k}{k!(m)_k}
\left(\sum_{\pi\in S_k\text{ without fixed points}}m^{\#\mathrm{cycles}(\pi)}\right)^2.
$$
The sum in parentheses equals $k![z^k]\exp(m\sum_{j\ge2}z^j/j)$ by enumerating cycles. At $z=\sqrt{k/m}/2$ the exponential is at most $e^{k/4}$ since $\sum_{j\ge2}z^j/j\le z^2$ for $z\le1/2$. With $k!\le k^k$ and $(m)_k\ge(m/e)^k$ this gives $(4e^{3/2}d)^k$. The latter falling factorial inequality follows by comparing the geometric mean of the largest $k$ factors with that of all $m$ and integrating $\log x$. Taking $d$ sufficiently small and summing from $k=2$ proves (1).

Every positive matrix $A$ can be scaled to $D_{ij}=a_i A_{ij}b_j$ with row and column sums $m$, by [Sinkhorn's theorem](https://arxiv.org/abs/1609.06349). If the ratio of largest to smallest entry of $A$ is $R$, the ratios within the $a_i$ and within the $b_j$ are each at most $R$ by the scaling equations. Thus $R^{-3}\le D_{ij}\le R^3$. If $\mu$ is the mean entry of $A$, Jensen applied to weights $D_{ij}/m^2$ gives
$$
\mu=\sum_{ij}(D_{ij}/m^2)(a_i b_j)^{-1}
\ge \left(\prod_i a_i b_i\right)^{-1/m}.
$$
Consequently $\operatorname{per}(A)\le 2m!\mu^m$ for all $R$ sufficiently close to one. We will use this estimate also on submatrices. All scalings are in the analysis only.

## 2. Passing between cycles, paths and permutations

For a positive square matrix $A$ of bounded entry ratio $R$, the probability of a single cycle in the weighted permutation law lies between $c_R/m$ and $C_R/m$. To see this divide all entries by their minimum, and freeze a random partial permutation as in [the matching proof](RandomFormulas.md), fixing the identity as the reference first matching. Let $C$ be the number of frozen directed cycles and $M$ the number of unassigned rows. On $C=0$ the components are directed paths, including isolated points. Their uniform completion makes a single cycle with probability $1/M$. If $C>0$ a single cycle is impossible except when the full permutation is frozen. The domination by a uniform initial segment in the matching proof gives $\Pr(M<m/(2R))\le e^{-m/(8R)}$. These observations prove the upper bound.

For the lower bound let $p=1-1/R$. Given a full permutation, the conditional probabilities $p_i$ that its cycles freeze completely are at most $p$, and the events are independent. Hence
$$
\Pr(C=0)\ge\mathbb E \exp(-R\sum_i p_i)
\ge \exp(-R\mathbb EC)\ge c_R>0.
$$
The last inequality uses the uniform bound on $\mathbb E 2^C$ from the matching proof. This proves the lower bound as well. For related comparisons of dense weighted cycle covers and Hamilton cycles see [Barvinok](https://arxiv.org/abs/1305.2533).

Let $H(A)$ be the sum of weights over linear orders of all vertices, with the product taken over successive steps. When the entries of $A$ are bounded above and below by positive constants, closing an order changes its weight by a bounded factor and each cycle gives $m$ openings. Thus $H(A)$ is comparable to $\operatorname{per}(A)$ with uniform constants. Use $H(A)=1$ for a singleton. Positive diagonal entries can always be filled in for the analysis since a path uses none. Combining with Section 1 gives
$$
H(D)\ge c\,m!,\qquad H(A)\le C\,m!\mu^m \tag{2}
$$
for scaled $D$ and for matrices $A$ with entries in a sufficiently small fixed neighborhood of one.

## 3. A quadratic fluctuation of a balanced cut

Let $D=J+E$ with zero row and column sums for $E$ and $\max|E_{ij}|\le d$. Take a uniform subset $S$ of $a=\lfloor m/2\rfloor$ vertices and its complement $T$ of size $b=m-a$. Put $W=\sum_{i,j\in S}E_{ij}$. Then $\sum_{i,j\in T}E_{ij}=W$. For $m\ge2$ we claim
$$
\mathbb E\exp(2(1/a+1/b)W)\le C \tag{3}
$$
for a sufficiently small absolute $d$.

Replace $E$ by its symmetric part without changing $W$. Pair the vertices uniformly, leaving one uniformly chosen vertex unpaired for odd $m$. Flip a fair independent sign in each pair to put one vertex in $S$. The singleton, if present, belongs to $T$. This gives the uniform balanced split. Write the vector equal to $1$ on $S$ and $-1$ elsewhere as $U\xi+v$, where the columns of $U$ are the pair differences, $\xi$ are independent signs and $v$ is zero or minus the singleton basis vector. Then $4W=(U\xi+v)^t E (U\xi+v)$. The terms involving $v$ are bounded in absolute value by $3md$. The matrix $M=U^t E U$ has entries at most $4d$ in absolute value, trace at most $4md$ in absolute value and Frobenius and operator norms at most $4md$.

For completeness, the [Hanson–Wright inequality](https://arxiv.org/abs/1306.2872) for independent signs gives, conditional on the pairing,
$$
\Pr\{|\xi^t M\xi-\operatorname{tr}M|\ge tmd\}
\le 2\exp(-c\min(t^2,t))
$$
for an absolute $c>0$ and $d>0$. Since $m(1/a+1/b)$ is bounded, integrating this tail gives (3) by taking $d$ small enough. The case $d=0$ is immediate.

## 4. The split and the recursive formula

On a set of $m$ vertices consider the order sum with a left factor $L_i$ at the first vertex and a right factor $R_j$ at the last, all data in $[1,1+\epsilon_0]$. For brevity write its value as $P$. For $m\ge2$ draw the split above and independently given the split choose $i$ uniformly in $S$ and $j$ uniformly in $T$. Let $P_S^i$ be the order sum on $S$ ending at $i$ with the left weights only, and $P_T^j$ the order sum on $T$ starting at $j$ with the right weights only. Then
$$
Y=\binom ma ab\,P_S^i A_{ij}P_T^j
$$
is unbiased for $P$ since each order has exactly one cut after position $a$.

To bound the relative second moment, scale $A$ as in Section 1, filling diagonals by one before scaling. Replace $L_u$ by $b_uL_u$ and $R_v$ by $a_vR_v$. Every complete order, including each order contributing to $Y$, is multiplied by the same $\prod_i a_i b_i$. Thus the ratio $Y/P$ is unchanged. Normalize the scale factors by setting the minimum $a_i$ to one. The row and column equations then bound both sets of factors above and below by absolute constants. Choose $\epsilon_0$ so small that the scaled matrix obeys (2) and (3), and each principal submatrix has small enough entry ratio for the upper bound of (2).

The total scaled sum is at least $c m!$. In a block of size $a$, imposing the last vertex costs a factor at most $C/a$ relative to the free order sum. Indeed swapping two vertex names bijects the endpoint classes and changes at most four successive weights and the initial factor, all by bounded ratios. The same argument applies to the first vertex in the other block. The principal block means are $1+W/a^2$ and $1+W/b^2$. Applying (2) gives
$$
Y/P\le C(1+W/a^2)^a(1+W/b^2)^b
\le C\exp((1/a+1/b)W).
$$
By (3) its second moment is bounded by a fixed constant $D_0$.

To implement the conditional factors, remove $i$ from $S$ and use the column $A_{\cdot i}$ as the new right weights on the remaining vertices, retaining the original left weights. If $S$ is a singleton use $L_i$. Remove $j$ from $T$ and use $A_{j\cdot}$ as the new left weights, or use $R_j$ if $T$ is a singleton. Thus every recursive input still lies in the original interval. At a singleton with both boundary factors return their product.

Use independent recursive estimates of the two factors and average $\lceil4D_0\rceil$ independent repetitions, exactly as in Theorem 1. The relative second moment stays at most two, and the subproblem sizes at least halve at each level. The arc groups in a product are disjoint, including the boundary arcs. Every term corresponds to a full order with its two boundary factors. This gives the claimed polynomial size and homogeneity.

Finally set both endpoint factors to one for free paths. For cycles on at least two vertices fix one root, remove it, and use its outgoing row and incoming column as the boundary weights. This counts each directed cycle once. The [one-division construction](OneDivision.md) applies because its only inputs are the pointwise relative variance guarantee, positivity, homogeneity and polynomial size. $\square$
