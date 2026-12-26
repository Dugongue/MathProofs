# The sharp quartic repetition period in mixed orientations

Let $R=k[x,y]/(x,y)^h$ with $h\ge5$. The first attaining repetition of a matrix $M$ is the least $l>0$ at which $\operatorname{irank}(M^{\oplus l})/l$ equals its limit, where inner rank means minimum free factorization size.

**Theorem.** For the critical quotient mixtures defined below, allowing both orientations, the largest first attaining repetition is exactly
$$
\boxed{2(h+1)(h+2)\bigl(2(h+1)^2-1\bigr)}.
$$
For every $h$ a single block diagonal matrix over the integers attains this period after reduction over **every** field, with $O(h^3)$ blocks of size three.

The individual orientations have quadratic periods. The extra issue is finding a second near-maximal period relatively prime to the largest one. We construct a family whose contraction space misses exactly one dimension at the penultimate degree and use integral basis exchanges to keep the same active rank constraints in every characteristic.

## 1. Setup

Put $t=h+1$, $D=t+1$, $N=2t$ and $S_j=k[x,y]_j$. The class of matrices is that of [critical quotient mixtures](../CriticalQuotientMixtures/README.md). A critical matrix has the same nonzero Smith orders on every direction $x=\alpha z,y=\beta z$ modulo $z^h$ over the algebraic closure, with sum $D$ and count $\rho$ smaller than its inner rank. Orient it so that the leading row space is constant. Require $\rho+1$ rows in this orientation. The allowed sums take arbitrary multiplicities of such matrices and their transposes.

We recall the needed rank facts. Each oriented type has a corresponding functional $\ell$ on $S_{2t}$ with nondegenerate middle pairing $\ell(pq)$ on $S_t$. Conversely every such functional gives a three-by-three critical matrix with orders $3,h-1$ by [the binary-form construction](../HeterogeneousSmithRanks/README.md). On a list of types define $m(I)$ as the total multiplicity in a subset $I$, with $m$ the grand total. For an integer $x$ between $1$ and $2t+1$ let $f_I(x)$ be the dimension of the space of functionals on $S_{x-1}$ spanned by
$$
g\longmapsto\ell_i(pg),\quad p\in S_{2t+1-x},\quad i\in I .
$$
Interpolate linearly. The letter $x$ in this function is a dimension index. These functions are concave and have integral slopes at most one.

By [the one-orientation period formula](../CriticalRankPeriods/README.md), the asymptotic inner rank for a single orientation is the sum of the directional ranks plus the least $q$ such that some $x\in[D,2t+1]$ satisfies
$$
q f_I(x)\ge m(I)\qquad\text{for every }I. \tag{1}
$$
The rank at every repetition is the ceiling of the corresponding asymptotic total. By [the mixed ceiling theorem](../ConcaveCriticalRanks/README.md), the two orientations' asymptotic costs add. Therefore the first mixed attainment is at most the least common multiple of the two reduced denominators, since at that repetition the two separate ranks already attain their averages. It is at least the denominator of their sum, so equality holds when the denominators are coprime.

## 2. The sharp arithmetic upper bound

Define
$$
P=2t(t+1),\qquad Q=2t^2-1.
$$
We show that each single-orientation denominator is either $P$ or at most $2t^2$. From the maximum formula of the one-orientation period theorem it divides $2t+1$ or a number
$$
f_I(x)+cx,\quad D\le x\le2t,\qquad c=f_I(x)-f_I(x+1)\ge0 .
$$
Writing $p=f_I(2t+1)$, concavity gives $c\le p$ because the last height before $p$ is at most $2p$ by contraction in two variables. Also $c\le x-p$ by $f_I(x)\le x$ and monotonicity on this final nonincreasing part. Thus $c\le x/2$. When $x<2t$ the displayed number is at most $(2t-1)t$. At $x=2t$ it is at most $2t^2$ unless $c=t$, which forces $p=t$ and $f_I(2t)=2t$. In that case the number is $P$, whose proper divisors are at most $2t^2$.

If both denominators are at most $2t^2$, their product is below $PQ$. If one equals $P$, a second at most $Q$ suffices for the same bound. The remaining cases of a second denominator $P$ or $2t^2$ give least common multiple at most $2t^2(t+1)$, again below $PQ$. Finally $P$ and $Q$ are coprime since $Q$ is odd and is congruent to $-1$ modulo $t$ and to $1$ modulo $t+1$.

## 3. The second period over every field

The [integral period construction](../UniversalCriticalPeriods/README.md) realizes denominator $P$ uniformly. We next construct a second one-orientation family realizing $Q$.

Let $\eta_j$ extract the coefficient of $x^j y^{2t-j}$ and $f=\eta_t$. Choose an index set $E$ of size $t$ by
$$
E=
\begin{cases}
\{0,2,4,\ldots,2t-2\},&t\text{ even},\\
\{0,3,5,\ldots,2t-1\},&t\text{ odd}.
\end{cases}
$$
Its span $W=\operatorname{span}\{\eta_j:j\in E\}$ contains $f$. Its two variable contractions together have dimension $2t-1$. Indeed contraction maps an index $j$ to $j-1$ or $j$ when within range. In the even case only $2t-1$ is missing, and in the odd case only $1$.

For the first list take the basis $f$ and $f+\eta_j$ for $j\in E$ other than $t$. Connect indices below $t$ by a path in increasing order and do likewise above $t$, excluding $t$ itself. For every edge $i,j$ add $f+\eta_i+\eta_j$. The basis expansion of each added vector is $(f+\eta_i)+(f+\eta_j)-f$. Both sides have at least two indices.

For the second list use lifts of a quotient basis of $S_{2t}^*/W$ given by $f+\eta_j$ for $j\notin E$. Connect the indices below and above $t$ separately as before and join the two paths by an edge from $1$ to $2t$. Include $f+\eta_i+\eta_j$ on every edge. In the quotient each added element is the sum of its endpoint basis elements.


All listed middle pairings are unimodular over the integers. Reversing the second monomial basis makes $f$ the identity and the other coefficient extractions single shifted diagonals. The matrices with shifts on a single side are triangular. The bridge from $1$ to $2t$ adds a corner and the opposite shift of distance $t-1$. The corner does not change the determinant since the corresponding opposite corner of the inverse unitriangular matrix is zero, as $t-1$ does not divide $t$.

## 4. Multiplicities and exact optimization

In either list use its displayed basis, taking the second in the quotient. Form a graph with an edge between an added member and every basis member with nonzero coefficient in it. Both graphs are connected. Exchanging the two ends of any graph edge in the basis gives another basis in all characteristics, because the coefficient is $\pm1$.

In each list take the base and all single-edge exchanges. Equalize the two numbers of bases by repeating the displayed base on the shorter list. Then repeat both collections $2t+1$ times, obtaining $B=O(t^2)$ bases on each side. Assign each functional the number of bases containing it as preliminary multiplicity. If a sublist has rank $r$ in its respective space, its preliminary demand is at most $Br$. For a nonempty proper sublist the bound improves to $Br-(2t+1)$. Indeed equality in every base before repetition would make membership identical at both ends of each graph edge and so constant throughout the connected graph.

Add $t+1$ further copies of one first-list member and $t$ further copies of one second-list member. All weights are positive. The totals are
$$
m_1=tB+t+1,\qquad m_2=(t+1)B+t,\qquad m=m_1+m_2 .
$$
We claim that the least mass in (1) is
$$
q=B+1+\frac1Q.
$$

For necessity the first list has final heights $2t-1,t$. Concavity gives the supporting line
$$
f_{\rm first}(x)\le (2t-1)+(t-1)(2t-x)=Q-(t-1)x .
$$
Any feasible mass $q'$ and point $x$ satisfy $q'x\ge m$ by the full list. Thus
$$
q'Q\ge m_1+(t-1)m=t m_1+(t-1)m_2=Q(B+1)+1.
$$

For sufficiency place masses
$$
\alpha=\frac{2t+1}{Q},\qquad B+\delta=B+1-\frac{2t}{Q}
$$
at the final two indices $2t,2t+1$. Their sum is $q$. They realize (1) at their weighted mean since all functions are linear between these indices. For a subset meeting the two lists in ranks $r_1,r_2$, the last height is at least $r_1+r_2$ by projection to the quotient. If either sublist is nonempty and proper, the $B$ units at this last height already cover all preliminary demand and all extra copies by the improved bound.

It remains to test unions of whole lists. The two identities
$$
(2t-1)\alpha+t\delta=t+1,\qquad
\alpha+(t+1)\delta=t
$$
follow from $Q=2t^2-1$. The first identity supplies precisely the added demand on the first list. The second suffices for the second list alone, whose penultimate height is at least one. Together they give precisely the added demand for the union, since the combined lists span $S_{2t}^*$ and hence have penultimate height $2t$. This proves the claim. Its reduced denominator is $Q$.

## 5. Uniform integral realization

Use the integral binary-form construction of Section 5 of [the common-orientation family](../UniversalCriticalPeriods/README.md). Briefly the unimodular middle pairing makes the pairing map from degree $D$ to the dual of degree $D-2$ split surjective over the integers. An integral basis $P_1,P_2$ of the kernel remains a basis over every field. Express each as $x^3 B_{i2}-y^3 B_{i1}$ with integral homogeneous entries of degree $h-1$. The block with first row $(x^3,y^3,x^2y^2)$ and remaining rows $(B_{i1},B_{i2},0)$ has the required critical type in every characteristic.

Use these blocks with the multiplicities just constructed and transpose the resulting family. Take its direct sum with the common-orientation integral family of period $P$. The latter uses $O(t^2)$ blocks and the new family $O(t^3)$. By Section 1 and coprimality the least attaining repetition is exactly $PQ$ over every field. This proves the theorem. $\square$
