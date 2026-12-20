# Exact partition ranks at the first modular order of the rectangular permanent

Let $p$ be an odd prime, let $k$ be any field of characteristic $p$, and let $m\ge p+1$. On $p+1$ copies of $k^m$ consider the multilinear form $E_{p+1,m}$ whose coefficient is one on tuples of pairwise distinct indices and zero otherwise.

**Theorem.** The geometric rank, geometric border partition rank and ordinary partition rank over $k$ all equal

$$
\min\big\{m-\mathbf 1_{p\mid m},\ 2^p-1\big\}.
$$

Thus at the first order where the full diagonal coefficient of the partition-indicator expansion vanishes, the ranks have an exact saturation threshold. For example in characteristic three and order four they are $4,5,5,7,7,\ldots$ starting at width four.

We first prove a uniform squarefree moment estimate, which prevents the loss of the last factorial in a column induction from lowering the rank any further.

## Uniform codimension of squarefree moment fibres

Over an algebraically closed field of characteristic different from two, consider $m$ points $z_i$ of affine $q$-space. Prescribe arbitrary values of

$$
M_A=\sum_{i=1}^m\prod_{a\in A}(z_i)_a,\qquad
\varnothing\ne A\subseteq[q].
$$

Every nonempty fibre has codimension at least $\min(m+q-1,2^q-1)$ for $m,q\ge1$.

**Proof.** The case $q=1$ is immediate, as is $m=1$. For $m=2$ and $q\ge2$, the singleton sums eliminate the second point. At least one pair moment imposes a nonzero polynomial on the first point since its mixed coefficient is two. This gives codimension at least $q+1$.

Take $m\ge3$ and induct on $q$. Write $z_i=(y_i,x_i)$ with $y_i$ in dimension $n=q-1$. Let $\phi(y)$ be the vector of all $2^n$ squarefree monomials including one. Let $r$ be the rank of the columns $\phi(y_i)$. The equations involving the last coordinate are linear in the $x_i$ and cost exactly $r$ dimensions if consistent.

For $r=2^n$ induction on the $y$-moments gives total codimension at least $2^n+\min(m+n-1,2^n-1)$, as required. For $r=m$ induction likewise suffices, since $\min(m+n-1,2^n-1)\ge n$. For $n=1$ the remaining case $r=1$ forces the $y_i$ equal and costs at least $m-1$ dimensions, sufficient together with the last coordinate.

Now assume $n\ge2$ and $r<\min(2^n,m)$. Fix $r$ pivot columns, say the first $r$, and put $t=m-r$. With the pivots fixed, each remaining $y_i$ lies on every multiaffine hypersurface through the pivot points, since $\phi(y_i)$ belongs to their linear span. At least one such nonzero equation exists. In addition the singleton moments prescribe the sum of the $y_i$, so the last point is determined. This allows at most $(t-1)(n-1)$ parameters beyond the pivots. We need to save one more dimension. Pivots outside a dense open set already lose that dimension. We claim that for generic pivots one can choose an irreducible multiaffine hypersurface $H$ through them such that

$$
c-y_1-\cdots-y_r-u_1-\cdots-u_{t-1}\in H
$$

is a proper condition on $H^{t-1}$, where $c$ is the prescribed sum. For $t=1$ this means the determined point is outside $H$.

To justify the claim consider the incidence of independent pivots and a projective multiaffine equation vanishing on them. This is an irreducible projective bundle over the open pivot space, because each independent pivot imposes one linear condition. Restrict to equations of full multidegree $(1,\ldots,1)$ that are irreducible. This is open, since any factorization uses disjoint variable sets and the associated rank-one coefficient conditions are closed. The asserted properness is also open here. Indeed substitute the displayed expression into the defining polynomial and take its class modulo the equations of $H$ in the separate groups $u_i$. Nonvanishing of this class is open, as seen by polynomial division using the full monomial as leading term on the chart where its coefficient is nonzero. The equations have disjoint variables and their ideal is radical because the product of the irreducible varieties over an algebraically closed field is reduced. It suffices to use this full-monomial chart.

For nonemptiness take $H$ given by $\prod_{j=1}^n y_j=1$. On this torus the squarefree monomials have exactly one linear relation, by eliminating the last variable and comparing Laurent monomials. Thus $r$ general points give independent pivots. Furthermore a sum of two general points of $H$ is dense in affine $n$-space. The differential of addition is surjective at any pair with distinct tangent hyperplanes after translation to the origin, and such a pair exists by varying two reciprocal coordinates over the infinite field. Since $r+t-1=m-1\ge2$, the displayed condition fails for a general choice of all these points. The open property therefore holds on a nonempty open subset of the incidence, and its projection contains a dense open subset of the pivot space.

We have proved that the $y$-tuples have dimension at most $rn+(t-1)(n-1)-1$, hence codimension at least $t+n$. Adding $r$ gives $m+q-1$, completing the proof. $\square$

## Equations for the permanent

Work over an algebraic closure. View the first $p$ row inputs as a matrix $X$ with $m$ columns. Let $E_A$ denote the rectangular permanent on row set $A\subseteq[p]$, with $E_\varnothing=1$, and $E_A^{(i)}$ the result of omitting column $i$. The last-row contraction has entries $E_{[p]}^{(i)}$, with sum $(m-p)E_{[p]}$.

For $0\le j\le p-1$ let $W_m^j$ be the zero locus of all contraction entries together with

$$
E_A=0\qquad(p-j\le |A|\le p).
$$

Put $K=2^p-1$. We prove
$\operatorname{codim} W_m^j\ge\min(m+j,K)$.

At the last level $j=p-1$, vanishing of the $E_A$ on every nonempty set forces vanishing of every squarefree moment. Indeed for a column $z_i$ the identity

$$
E_A^{(i)}
=\sum_{J\subseteq A}(-1)^{|J|}|J|!\,(z_i)_J E_{A\setminus J},
\qquad z_J=\prod_{a\in J}z_a,
$$

follows by iterating the recursion according to whether column $i$ is used. For fixed $a\in A$ substitute this identity into $E_A=\sum_i(z_i)_a E_{A\setminus\{a\}}^{(i)}$. All terms but $(-1)^{|A|-1}(|A|-1)!M_A$ vanish on the last level. This scalar is invertible even for $|A|=p$. The moment estimate proves the claim at that level for every width.

## Initial width and propagation

At $m=p+1$ the omitted-column equations are precisely the maximal permanents. By Theorem 1.1 of Ying Xie, [Dimensions of permanental varieties in arbitrary size](https://arxiv.org/abs/2609.27320), their zero locus has codimension $m$. The locus where all square permanents of size $p-1$ vanish has codimension $2m$, already sufficient.

Off the latter locus fix a nonzero permanent of size $p-1$ on columns $I$. Scale these columns independently by nonzero parameters. This preserves the open set inside the maximal-permanent locus. For each fixed matrix the additional row equations of sizes $p-j,\ldots,p-1$ impose codimension at least $j$ on the parameters. Indeed their homogeneous parts of the designated row degree use just the scaled columns. If a parameter vector has support $J\subseteq I$ of size $h\ge p-j$, expansion of the fixed nonzero permanent along $J$ gives some $h$ rows with nonzero permanent there. Their top equation evaluates to that permanent times the product of the nonzero parameters. Hence the top system has dimension at most $p-1-j$. The original system has at most this dimension by homogenization and intersection with the hyperplane at infinity. Zero top parts may simply be omitted. The case $j=0$ is immediate.

The incidence of a matrix in the open set and a scaling that satisfies the extra equations therefore loses at least $j$ dimensions in the scaling fibres. Changing variables to the scaled matrix and the same parameters identifies this incidence with the desired sublocus times the torus. This proves the initial estimate on every open set.

Suppose the claim holds at width $m$ for all levels. For $j<p-1$ write the enlarged matrix as $Y=(X,tz)$ and take the closure of the family $Y\in W_{m+1}^j$ for $t\ne0$ in coordinates $(X,z,t)$. Its zero fibre has dimension at least $\dim W_{m+1}^j$. A maximal-dimensional component times the punctured parameter line in rescaled coordinates has closure meeting the zero fibre at the origin by homogeneity, and cutting by $t=0$ costs at most one dimension.

At zero one has $X\in W_m^j$. Moreover, omitting the new column gives $E_{[p]}(X)=0$. Expand this by the omitted-column identity in terms of $Y$. The terms through degree $j$ in the explicit powers of $t$ vanish individually by the equations on $Y$. Divide by $t^{j+1}$ and specialize at zero. Cancelling the invertible signed factorial $(j+1)!$ gives

$$
\sum_{|J|=j+1} z_J E_{[p]\setminus J}(X)=0.
$$

Outside $W_m^{j+1}$ this saves one dimension in $z$, while on $W_m^{j+1}$ use the stronger induction bound on $X$. The codimension at width $m+1$ is therefore at least $\min(m+j+1,K)$. The last level was handled by moments, so this closes the induction.

## The three ranks

If $p\nmid m$, summing the contraction equations gives $E_{[p]}=0$, so the geometric rank, the codimension of their zero set, is at least $\min(m,K)$. If $p\mid m$, translating each row by an arbitrary constant preserves every contraction entry, since the extra coefficient has the factor $m-p$. Translate the final column to zero and use it as a free parameter. The remaining equations give exactly $W_{m-1}^0$, since omitting the final column gives the full rectangular permanent of the other columns. This yields the bound $\min(m-1,K)$.

For a partition-rank decomposition into $r$ products on complementary nonempty mode sets, choose from each product the factor missing the final mode. Their common zeros lie in the contraction zero locus and have codimension at most $r$ by the height theorem. This dimension bound persists in the geometric border by projectivizing the homogeneous equations and applying upper semicontinuity of projective fibre dimension. Thus geometric rank is a lower bound for both partition ranks.

Expansion in the last row gives $m$ ordinary terms, reduced to $m-1$ when $p\mid m$ by the sum relation. Finally the omitted-column identity with $A=[p]$ has zero coefficient for $J=[p]$. After multiplication by the last-row entry and summation over columns, each proper subset $J$ gives one product

$$
(-1)^{|J|}|J|!\,
E_{[p]\setminus J}
\left(\sum_i x_i^{p+1}(z_i)_J\right),
$$

where $x^{p+1}$ denotes the final row. These $2^p-1$ products use complementary nonempty sets of rows. The resulting matching upper bound finishes the proof. $\square$
