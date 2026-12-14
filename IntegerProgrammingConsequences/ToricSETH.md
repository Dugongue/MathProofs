# A base-two barrier at the parity bound for toric syzygies

**Theorem 1.** Assume the [strong exponential time hypothesis](https://www.sciencedirect.com/science/article/pii/S0022000000917276). For every $\epsilon>0$ with $\epsilon<1$, there is no deterministic algorithm deciding whether a single multigraded Betti number of a homogeneous toric ring is nonzero in time

$$
(2-\epsilon)^{2^r}\operatorname{poly}(\text{input length}),
$$

where $r$ is the codimension. This holds over any fixed field, even when the homological order is **exactly $2^{r-1}$**, the degree matrix has distinct binary columns and an all-ones row, and the entire list of $2^r$ factorizations in the queried degree is supplied.

The parity bound of [Peeva and Sturmfels](https://doi.org/10.1007/PL00004645) places at most $2^r$ vertices in a nerve computing this invariant. The result excludes a base strictly below two in that parameter. It does not assert a matching base-two algorithm for computing ranks. The [single-exponential integer programming result](https://hexagonmath.org/2612.01564v1) is relevant to constructing the nerve's vertex supports, as described in [Polynomial space in a single toric Betti number](ToricSyzygies.md). The lower bound here applies even after the supports have been given.

## 1. A geometric encoding lemma

Fix a positive integer $k$ and a real $\eta>0$. For all sufficiently large $r$, put $m=2^r$. We construct $m$ lattice points in dimension $r$, partitioned into equal groups of constant size depending only on $k,\eta$. At least $(1-\eta)m$ points are available. **Every set of at most $k$ available points from distinct groups is exposed** by a nonnegative integral affine form whose zero set on the configuration is precisely the set.

Moreover, suppose we specify a list of such nonempty sets, together with singleton forbidden sets for all unavailable points and possibly further singletons. Then in polynomial time in $m$ and the list size we can construct a binary degree matrix of codimension $r$ as in Theorem 1, with a fiber of exactly these $m$ points in affine coordinates. Its support nerve is the combinatorial Alexander dual of the complex avoiding the forbidden sets. Constants in polynomial bounds may depend on $k,\eta$.

### Local points and their projection

Choose a constant $p\ge2$ with $2^{1-p}<\eta/2$. Put

$$
D=2k+(p+1)k,\qquad q=D+1+p.
$$

A local point is specified by $D+1$ bits $b_0,\ldots,b_D$ and $p$ bits $z_1,\ldots,z_p$. Use coordinates

$$
T=\sum_{j=0}^D2^j b_j,\qquad W_j=T^2+z_j,\qquad
\pi=(T,W_1,\ldots,W_p)
$$

and the $D$ remaining bits $b_1,\ldots,b_D$. Replacing $b_0$ by $T$ is an integral unimodular change of coordinates. Reserve as unavailable every point with $z$ all zeros or all ones.

Every other point has a projection $\pi_*$ strictly exposed among the projections by minimizing an integral linear form $\lambda\cdot\pi$. Indeed at that point choose coefficients $c_j=p$ when $z_j=0$ and $c_j=-1$ when $z_j=1$. Their sum $c$ is positive. The expression

$$
\sum_{j=1}^p c_jW_j-2cT_*T
$$

is minimized uniquely at the chosen point, since the $T$ contribution is $c(T-T_*)^2$ up to a constant and every $z$ bit is selected by its sign. The gap is at least one.

### Global coordinates

Index the groups by binary vectors $x$ of length $r-q$, identified with integers $X$ from $0$ through $m/2^q-1$. Within each group take all $2^q$ local points. Partition the $D$ remaining bits into $u_j$ for $1\le j\le 2k$ and $v_{aj}$ for $0\le a\le p$, $0\le j<k$. For positive integers $L,M$ to be chosen, use the global coordinates

$$
x,\quad \pi,\quad
Y_j=u_j+MX^j,\quad
Z_{aj}=v_{aj}+L X^j\pi_a,
$$

where $\pi_0=T$ and $X^0=1$. At fixed $x$ these translations and shears have an integral affine inverse.

We verify the exposure property with $L,M$ polynomially bounded in $m$. Take $h\le k$ selected points with distinct group indices $X_i$, and let $\lambda_i$ expose their respective local projections. Interpolate polynomials $P_a$ of degree less than $h$ with $P_a(X_i)=(\lambda_i)_a$. Put

$$
H(X)=\prod_{i=1}^h(X-X_i)^2=\sum_j H_j X^j.
$$

Write $P_{aj}$ for coefficients and put $\widehat X_0=1$, $\widehat X_j=Y_j/M$ for $1\le j\le 2k$. Consider

$$
F=M\sum_j H_j\widehat X_j
+\sum_{a,j} P_{aj}Z_{aj}
+\sum_{j=0}^{h-1} g_j\widehat X_j.
$$

Choose $g_j$ to make $F$ zero at the selected points. The evaluation matrix for these unknowns differs entrywise from the Vandermonde matrix of $X_i$ by at most $1/M$. Its determinant tends to a nonzero integer as $M$ grows. We detail uniform bounds to ensure a single choice of $L,M$ works for all selections.

All coefficients $H_j,P_{aj}$ and all their evaluations at group indices are at most $m^{O_k(1)}$ in magnitude for large $m$, with constants also depending on $p$. This follows by the product formula and Lagrange interpolation at distinct integers. The first term of $F$ differs from $MH(X)$ by $\sum_{j\ge1} H_j u_j$, and the second differs from $L\sum_a P_a(X)\pi_a$ by $\sum_{a,j}P_{aj}v_{aj}$. Choose $L$ larger than four times a uniform bound on the sum of absolute values of both errors, plus one. This is polynomial in $m$. The right-hand sides for the system defining $g$ are now bounded by a polynomial independent of $M$ since $H(X_i)=0$.

The determinant error in the perturbed Vandermonde matrix is at most a polynomial in $m$ divided by $M$ by expansion in products. For $M$ above a polynomial threshold its absolute determinant is at least $1/2$, so the adjugate formula bounds all $g_j$ by a polynomial independent of $M$. Increase that threshold so that $\sum_{j\ge1}|g_j|/M<1/4$ and the sum of the absolute bounds on all terms other than $MH(X)$ is less than $M$. These uniform thresholds are effective by the given formulas, or one can double $L$ for the error bounds and then $M$ until all tests pass over the $m^{O(k)}$ choices.

In any unselected group $H(X)\ge1$, so $F>0$. Within a selected group the main varying term is $L\lambda_i\cdot\pi$, with gap at least $L$. The remaining variation is less than $L$ by the chosen bounds. Thus only the chosen point minimizes $F$ in that group. Clearing denominators gives the required integral affine form, with polynomial magnitude by the fixed-size interpolation systems.

### Restricting the integer points without adding forbidden sets

We explain how to impose precisely the displayed lattice configuration by nonnegative affine forms. Each additional coordinate zero set must contain a forbidden singleton or other prescribed forbidden set.

Include $x_i,1-x_i$. For each of the remaining global coordinates include its distances to its minimum and maximum on the configuration. Declare one minimizer and one maximizer of each of these $q$ coordinates unavailable. This removes at most $2q$ further points. The $x$ bounds already vanish at reserved points, so the available fraction is at least $1-\eta$ for large $m$.

At a fixed group $x=x^*$ the inverse formulas give integral affine expressions for every bit $b_i$, including $b_0$. Impose $0\le b_i\le1$ conditionally by adding a sufficiently large constant times the Hamming distance from $x^*$ to each of the two nonnegative forms. For each fixed bit string $b^*$ also impose $0\le W_j-T(b^*)^2\le1$ when the bits equal $b^*$. First add to each of these forms a large multiple of the Hamming distance in $b$ from $b^*$, then a larger multiple of the distance in $x$ from $x^*$. All distances to fixed strings here are affine sums of bits and complements. Choose the multiples to make the forms positive at all configuration points outside the requested condition. This is possible with polynomial magnitude by enumerating the points. At the matching group the bit bounds hold, and at matching bits the $W$ bounds hold, so these inequalities admit exactly the listed integral points. Every bit bound is tight at a reserved point, and each $W$ bound is tight at an all-zero or all-one $z$.

Every unavailable or further specified singleton is itself exposed. At a fixed group and fixed $b$ use Hamming distance to the desired $z$, replacing each $z_j$ by $W_j-T(b)^2$ with this fixed value of $T(b)$. Add the two successive distance penalties just described. This gives a form vanishing on that point alone.

Use one coordinate per prescribed forbidden set and the additional forms just constructed. After translating global coordinates by their minima, the individual parameters and their complements occur among the forms. Thus the binary conversion in [Section 4 of the toric entropy construction](ToricBettiEntropy.md) applies. In brief, cancel every linear part using nonnegative combinations of the basic pairs, make enough copies to replace all multiplicities by binary rows, enforce equality of copies by swapping them in rows, and balance the total sum with further copies of basic forms. At least three copies of each coordinate ensure distinct columns. The solution space before nonnegativity has dimension $r$ and integrality of parameters is forced by their own coordinates. All sizes are polynomial, and every factorization can be listed. A subset of the $m$ points lies in the nerve exactly when its complement contains one of the forbidden sets. This proves the geometric encoding lemma.

## 2. Storing assignments in top-dimensional cycles

Fix a clause width $w\ge1$ and a bound on occurrences per variable. We describe a reduction for formulas satisfying these bounds. Partition the variables into $P$ packets of $g$ bits each. Use $s+1$ points per packet, one called the root and $s$ others. Take integers $1\le l_j<s$ for which $\binom{s}{l_j}\ge 2^g$. Encode the $2^g$ assignments to packet $j$ by distinct $l_j$-subsets of its nonroot points.

Begin with the join of the complexes of subsets of size at most $l_j$ on the packets. Its minimal forbidden sets are the $(l_j+1)$-subsets within each packet. Let $R=\sum_j l_j$. This join has dimension $R-1$. In packet $j$ a basis of top reduced cycles consists of the oriented boundaries of the simplices on the root and an $l_j$-subset of nonroot points. Indeed each has its own unique nonroot facet with coefficient one after orientation, and the dimension is $\binom{s}{l_j}$ by the augmented full simplex chains. Taking tensor products of these bases gives a basis of top cycles of the join by the join formula. Every basis cycle has exactly one facet avoiding all roots, and these facets distinguish the basis cycles.

Forbid every unused nonroot $l_j$-subset. For each clause, consider the packets containing its variables and enumerate the assignments to those packets falsifying the clause. For each one forbid the union of the corresponding nonroot subsets. Denote the resulting subcomplex by $J$, also forbidding all singleton points outside the packets. A basis cycle encoding a satisfying assignment survives in full. Indeed a facet containing the specified nonroot subset of a packet must use that exact subset there. Every invalid tuple loses its unique all-nonroot facet. A cycle of the subcomplex is a cycle of the original join, and the coefficient of every deleted all-nonroot facet must vanish. Thus the top homology of $J$ has dimension exactly the number of satisfying assignments, over every field. The same dimension holds for cohomology.

The forbidden sets have size at most $k=\max(s+1,ws)$, a constant. Connect two packet points in an auxiliary graph when they lie in the same packet or their packets are involved together in some clause. Its degree is bounded by a constant depending on the fixed parameters, since the occurrence bound is fixed. Suppose

$$
P(s+1)\le (1-2\eta)m.
$$

Apply Section 1 with $k,\eta$. Assign packet points greedily to distinct available points of the lattice configuration, requiring adjacent packet points to lie in different groups. At every step at least $\eta m$ unused points are available, and the already assigned neighbors rule out only constantly many groups of constant size. This works for all sufficiently large $m$. Thus every forbidden set of size greater than one has the required distinct groups.

The nerve in the geometric encoding is the combinatorial Alexander dual of $J$ on $m$ points. By [combinatorial Alexander duality](https://arxiv.org/abs/0710.1172), the nerve lemma and the [squarefree divisor complex formula](https://doi.org/10.1016/S0022-4049(97)00051-0), we have

$$
\beta_{m-1-R,b}=\dim_K\widetilde H^{R-1}(J;K)
=\#\{\text{satisfying assignments}\}.
$$

All operations have polynomial size and time in $m$ for fixed parameters.

## 3. Choosing the central order with almost one bit per point

For any fixed $0<\delta<1/4$ and all sufficiently large powers of two $m$, we can choose the parameters of Section 2 so that

$$
R=m/2-1,\qquad (1-\delta)m\le Pg\le m.
$$

Here $s,g,\eta$ are independent of $m$. To see this, choose $\eta>0$ small, put $P=\lfloor(1-2\eta)m/(s+1)\rfloor$ and use the two nearest integers bracketing $(m/2-1)/P$ as the values $l_j$, with multiplicities making the sum exact. For fixed $\eta$ and large $s$, followed by large $m$, the ratios $l_j/s$ differ from $1/(2(1-2\eta))$ by $O(1/s)$. By continuity of binary entropy at $1/2$ and the binomial estimate $\log_2\binom{s}{l}=sH_2(l/s)+O(\log s)$, we may first take $\eta$ sufficiently small and then $s$ sufficiently large that a single integer $g$ satisfies

$$
g\le\log_2\binom{s}{l_j}\quad\text{for every }j,\qquad
(1-2\eta)g/(s+1)>1-\delta.
$$

For instance use the floor of the minimum log binomial over integers within two of $(s+1)/(2(1-2\eta))$. This proves the assertion, with $m-1-R=m/2$ exactly.

## 4. The fine-grained contradiction

Suppose the algorithm of Theorem 1 existed and put $a=1-\log_2(2-\epsilon)>0$. Choose $0<\delta<\min(a/2,1/4)$. Given a fixed-width $w$-CNF on $n$ variables, use the [sparsification lemma of Impagliazzo, Paturi and Zane](https://cseweb.ucsd.edu/~paturi/myPapers/pubs/ImpagliazzoPaturiZane_1998_focs.pdf) to express it as a disjunction of at most $2^{an/8}$ formulas of bounded occurrences in time $2^{an/8}\operatorname{poly}(n)$ for fixed width. The bound on occurrences may depend on $w,a$. Repeated clauses can be removed at the start.

Take $m$ the largest power of two at most $n$, so $m>n/2$. For each sparse formula branch on $n-Pg$ variables and apply the reduction to every residual formula on $Pg$ variables, retaining unused variables if necessary. The order is exactly $2^{r-1}$ for $r=\log_2 m$. The total running time up to polynomial factors is bounded by

$$
2^{an/8+n-Pg+(1-a)m}
\le 2^{an/8+n-(a-\delta)m}
\le 2^{(1-a/8)n}.
$$

The exponent saving is independent of the clause width. This contradicts the strong exponential time hypothesis and proves the theorem.
