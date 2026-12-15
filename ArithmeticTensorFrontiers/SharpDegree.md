# The first degree that rejects a negative coloring pencil

*Mathematical proof for review. No claim of priority or formal verification.*

## Statement

[David Ganz, Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/pdf/2612.02001v1), Theorem 5.1 and §5.4, gives degree $m+1$ for the binary selector construction and leaves minimality unspecified. For its test $h_T(d)<r$ we prove that **every negative instance first fails at exactly that degree**. The same conclusion holds for the constrained-corner variant below. The prime dichotomy in the penultimate section gives the positive-characteristic answer. It is an assertion about the raw homogeneous quotient before saturation. It is not a lower bound on all methods of deciding border rank, or on degrees in the tensor entries.

Begin in characteristic zero. Let $G$ be a simple graph on $m$ vertices. Take two copies of its vertex list. Each ordinary part, one per vertex in each copy, has three colors and a dummy. Between distinct parts of a copy allow all pairs except coinciding genuine colors at adjacent vertices. Join the copies completely. A final part consists of two selectors. Selector $b$ joins all ordinary symbols except dummies in copy $b$. No two symbols of the same part are adjacent. The resulting graph has $k=2m+1$ parts, $a=8m+2$ vertices and $e$ edges. A full clique exists exactly when $G$ is three-colorable. We assume a negative instance, so $m\ge4$.

On the indices zero and the vertices take a symmetric matrix $X$ with corner $c$, entries $X_{ii}=X_{0i}=X_{i0}=u_i$, edge entries $v_{ij}$, and remaining entries zero. Put $q_i=u_i-\sum_{j\sim i}v_{ij}$ and require the sums $z_P=\sum_{i\in P}q_i$ to be equal over parts. In the free version these are all the constraints. In the constrained version require also

$$
c=\sum_{\{i,j\}\text{ edge}}v_{ij}+\frac{k+1}{2}z_{P_0}
$$

for a fixed part $P_0$. Let $\epsilon=1$ for the free version and 0 otherwise. Free parameters are the edge entries, one common sum, all but one $q_i$ in each part, and the corner when free. Thus the slice count is $r=e+6m+2+\epsilon$. Use a basis of this matrix space as slices of $T$. Write $h_T(d)$ for dimension in degree $d$ of the polynomial ring on those parameters modulo the ideal of two-by-two minors of $X$.

**Theorem.** We have $h_T(1)=r$, and for $2\le d\le m$,

$$
h_T(d)\ \ge\ e+\epsilon+36\binom m2^2\binom{2m-4}{2d-4}>r.
$$

For $d\ge m+1$, $h_T(d)=e+\epsilon$. Thus one step takes the dimension from at least order $m^4$ to order $m^2$. In fact $h_T(m)$ is at least of order $m^6$.

## Support coordinates

First treat $c,u,v$ as independent. Impose only the minors. In degree $d$ a basis consists of products $P_d(S)$ indexed by cliques $S$ of size at most $2d$, including the empty clique. To form one, pad $S$ by zeros to $2d$ indices and take the product of entries along any pairing. The minors permit switching partners, and symmetry permits either orientation. Pairing nonadjacent distinct nonzero labels kills the product. Repeats collapse by $X_{ii}=X_{0i}$. This proves spanning. At the square of the indicator of $\{0\}\cup C$, evaluation gives $1_{S\subseteq C}$. Restrict to cliques $C$ of size at most $2d$. The evaluation matrix is triangular by size with diagonal ones. Thus evaluation identifies this degree with all functions on those cliques.

The linear equations now impose the products of each equation $f$ with every $P_{d-1}(S)$. At a clique $C$ of size $s$ write $b_C$ for the indicator square and $I_P(C)$ for the indicator that $P$ is occupied. Every equation satisfies

$$
f(b_C)=(2-s)L_f(C),
$$

where $L_f$ is affine linear in the vertex indicators. For a part difference use $I_P-I_{P_0}$, since $q_i=(2-s)1_{i\in C}$. For the additional corner equation use $(s+1-(k+1)I_{P_0})/2$ by expanding $1-\binom s2$. On a clique, $I_P$ is the sum of the vertex indicators in its part.

## Lower degrees by signed sums

Fix $2\le d\le m$ and write $t=2d$. Pick two active ordinary parts in each copy. Give them distinct genuine colors within each copy, in $6^2$ ways. Choose $t-4$ further ordinary parts from those remaining, with dummy symbols. This specifies a clique of size $t$. Replace any subset of the four active symbols by dummies. These sixteen cliques $F$ are all valid. Give them signs $\alpha_F=(-1)^{\#\text{ replacements}}$.

For each clique $C$ of size at most $t$ form

$$
y_C=\sum_{F\supseteq C}\alpha_F(-1)^{t-|C|}.
$$

When $|C|\le3$, some active part is absent and flipping it pairs all summands with opposite signs. In particular the coefficients vanish at size two. For every $S$ with $|S|\le t-2$,

$$
\sum_C y_C\,1_{S\subseteq C}L_f(C)=0.
$$

Indeed for each $F$ separately the inner alternating sum over subsets of $F$ kills all monomials on fewer than $t$ indicators, by pairing along an unused element. The integrand has degree at most $t-1$.

Weight evaluations by $y_C/(2-|C|)$, using zero at size two. By the last identity their sum annihilates all the required products $fP_{d-1}(S)$. It therefore defines a functional on the desired degree. Its top coordinate at the original clique with four genuine colors is nonzero and occurs for no other choice. That coordinate reveals both the active parts and their colors as well as all additional dummy parts. Independence follows from the evaluation basis. Evaluations at edge squares, and at the empty square in the free version, also descend and are independent of these functionals by the same coordinates. This proves the bound since $36\binom m2^2>6m+2$ for $m\ge4$. At $d=m$ we may instead choose three active parts in each copy, using each color once there. The same argument gives $36\binom m3^2$ independent functionals in addition to the edge and optional empty evaluations. At degree one the minors impose no equations.

## Stable degrees and all characteristics

At $d\ge m+1$ every clique fits into $2d-2$ labels since a full clique is absent. Evaluation before the linear constraints gives all functions both in degrees $d-1$ and $d$, even over the integers by the unit triangular matrix. Multiplying by an indicator of a single clique in degree $d-1$ isolates that coordinate. The remaining group there is cyclic of order the gcd of the equation values, with order zero denoting a free copy of $\mathbb Z$.

Every nonempty clique misses a part. The differences of part sums therefore generate the ideal $(2-s)$. At $s=2$ all constraints vanish. At $s\ne2$ and $s>0$ the order is $|s-2|$ in the free case. In the constrained case take its gcd with $1-\binom{s}{2}$, since the term involving $z_{P_0}$ is a multiple of $2-s$. At the empty clique only the free version survives. This proves the characteristic-zero equality.

**Prime dichotomy.** For the indicated integral bases over a field of characteristic $p$, the first positive degree with $h_T(d)<r$ is $m+1$ when $p>2m-2$. For $p\le2m-2$ there is **no such degree** on any negative instance.

Indeed reduction modulo any prime can only decrease the rank of the integral relation matrix in the solved parameters. The lower bounds through degree $m$ survive. The orders just computed prove the large-prime assertion. For an odd small prime take $s=p+2$. Then $p$ divides both $s-2$ and $1-\binom{s}{2}$. For $p=2$ take $s=6$, which works for both versions. In either case $3\le s\le2m$. There are at least $6m+2$ such cliques. On each choice of $s$ ordinary parts one may use all dummies, a single genuine symbol in $3s$ ways, or two distinct colors on the first two parts. Now $s\binom{2m}s\ge2m$. Each such clique contributes a dimension in addition to the edges and optional empty clique. This proves the dichotomy.

## What rejection certifies

Over an algebraically closed field a sum of $r$ simple tensors with independent third factors has $r$ dual coordinate points at which contraction yields a matrix of rank at most one. In any positive degree their evaluations are independent by coordinate powers. Thus $h_T(d)\ge r$. Such sums are dense in the border-rank-at-most-$r$ locus when the third dimension is $r$, by perturbing the third factors to an invertible list. The inequality persists under closure because it bounds the rank of a matrix with polynomial entries from above. This explains why a strict dimension deficit rejects. Failure to reject in small characteristic gives no converse. The argument concerns this particular sequence of tests. It supplies neither a proportional gap in border rank nor a general degree lower bound for separating equations.
