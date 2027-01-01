# Counting assignments from the distinct values of a violation sum

Let $F$ be a CNF on $n$ bits with clause width at most $k$, where $k\ge 1$. Give its clauses positive weights and write

$$
W(x)=\sum_j w_j[\text{clause }j\text{ is false at }x],\qquad
V=\{W(x):W(x)>0\},\qquad r=|V|.
$$

Thus $F(x)=[W(x)=0]$. The parameter $r$ counts distinct **values**, even when many clauses fail together. We measure time in bit operations, with $n$ and the explicit encoding size included in the polynomial factor. Unused variables can also be removed and their contribution restored at the end.

**Theorem 1.** With positive rational weights supplied, there is a deterministic algorithm that recovers every attained value, the exact count of its preimages, and the Walsh expansion of its indicator in time $2^{O(kr)}\operatorname{poly}(\text{input size})$. It needs no bound on $r$. With only a promise that some positive real weights give $r\le R$, a deterministic algorithm counts the satisfying assignments in time $2^{O(kR)}\operatorname{poly}(\text{input size})$ using the bound $R$ alone. In particular, both statements give polynomial time when the corresponding exponent parameter is logarithmic in the input size.

We prove the two assertions separately. We then classify the smallest possible nonempty solution sets, give an extension to affine constraints and establish a conditional lower bound on the exponent. These results leave the general P versus NP question open.

## Degree, denominators and total support

For $S\subseteq\{1,\ldots,n\}$ let $\chi_S(x)=(-1)^{\sum_{i\in S}x_i}$ and $\widehat f(S)=\mathbb E_x f(x)\chi_S(x)$ under the uniform measure. Characters form an orthonormal basis. We use indicators valued in $\{0,1\}$. Call $g$ a granularity bound if every coefficient is in $2^{-g}\mathbb Z$. This uses the Fourier granularity convention with the output alphabet specified explicitly. See [Chistopolskaya and Podolskii](https://arxiv.org/abs/1810.08668).

If $f$ has real multilinear degree at most $d$, then $d$ is a granularity bound. Indeed, each monomial coefficient is an integer by inclusion and exclusion on the values at cube vertices. Substitute $x_i=(1-\chi_{\{i\}})/2$. This also shows that $\widehat f(S)=0$ for $|S|>d$. For any granularity bound $g$, Parseval gives

$$
|\operatorname{supp}\widehat f|\le 4^g\mathbb E f,\qquad
\sum_S |\widehat f(S)|\le 2^g\mathbb E f.
$$

The first inequality uses the minimum squared magnitude of a nonzero coefficient. The second uses $|a|\le 2^g a^2$ on the coefficient grid. In particular the mean belongs to $2^{-g}\mathbb Z$.

Write $L=\{W(x):x\in\{0,1\}^n\}$, $h=|L|$ and $f_v=[W=v]$ for $v\in L$. Since each clause violation has degree at most $k$, interpolation gives

$$
f_v=\prod_{u\in L\setminus\{v\}}\frac{W-u}{v-u},
\qquad \deg f_v\le k(h-1)\le kr.
$$

Here and below polynomials on the cube are reduced by $x_i^2=x_i$. Put $d=\min(n,k(h-1))$. The indicator means sum to one, so

$$
\left|\bigcup_{v\in L}\operatorname{supp}\widehat{f_v}\right|
\le \sum_{v\in L}|\operatorname{supp}\widehat{f_v}|\le 4^d.
$$

Every power $W^j$ lies in the span of these indicators, including $W^0=1$. Consequently the *same* support bound controls all powers, however large the exponent.

## Supplied weights and unknown levels

Clear denominators by a common positive multiplier. Its bit length is bounded by the total input length. Retain the multiplier to rescale the reported values. If there are no nontautological clauses, the answer is immediate. Otherwise $r\ge1$. Write the integer function $W$ in the character basis by expanding each violation as a product of at most $k$ literal indicators. This takes at most $2^k$ terms per clause before collection. Successively multiply by $W$ using $\chi_S\chi_T=\chi_{S\mathbin{\triangle}T}$, collecting equal indices and removing zeros after each multiplication.

Take the constant coefficients $\mu_j=\mathbb E W^j$ and form the moment matrices

$$
H_a=(\mu_{i+j})_{0\le i,j\le a}.
$$

Stop at the first singular matrix. For a real polynomial $p$ of degree at most $a$ with coefficient vector $c$, one has $c^T H_a c=\mathbb E[p(W)^2]$. This vanishes precisely when $p$ vanishes on $L$. The first singular index is therefore $a=h$, and its one-dimensional nullspace yields the monic polynomial $P(t)=\prod_{v\in L}(t-v)$.

For the zero level alone, if $P(0)\ne0$ the solution set is empty. Otherwise $Q(t)=P(t)/t$ gives $F=Q(W)/Q(0)$. To recover all levels one can find the integer roots without polynomial factorization. At a half-integer $b$, the matrix

$$
(\mu_{i+j+1}-b\mu_{i+j})_{0\le i,j<h}
$$

is congruent via the invertible evaluation matrix on $L$ to the diagonal matrix with entries $(v-b)\mathbb E f_v$. Its number of negative eigenvalues counts the roots below $b$. Rational symmetric elimination computes this inertia. If all remaining diagonal entries vanish and some off-diagonal entry is nonzero, use the corresponding two-by-two principal pivot, which has one sign of each kind. Bisect the integer interval from zero to the sum of the scaled weights at half-integers and discard empty subintervals. This needs $O(h\log(2+\sum_j w_j))$ inertia queries with scaled weights. Now use the interpolation formula above and the stored powers to recover the indicators. Their constant coefficients multiplied by $2^n$ are the counts.

Only powers up to $2h$ are required. Each has at most $4^d$ terms after collection. At order $j$ its normalized coefficients have denominator dividing $2^n$ and magnitude at most $(1+\sum_j w_j)^j$. Intermediate convolution sums likewise have polynomial bit length in $n,h$ and the scaled input length. Exact linear algebra has polynomial bit cost in those parameters, for example by fraction-free elimination with intermediate minors bounded by the determinant inequality. Interpolation products have polynomial bit length by the same root bound. Since $h\le r+1$, the claimed time follows. The argument also works for any explicitly given sparse rational Walsh expansion of $W$ with a common granularity bound $g$ on its level indicators. For signed values, after clearing denominators bisect the interval from $-\sum_S|\widehat W(S)|$ to $\sum_S|\widehat W(S)|$. The support bound is then $4^g$ and $h\le 2^g$ because each attained level has mass at least $2^{-g}$.

## Hidden weights and exact counting

Only the indicator $F$ needs to be evaluated. The promise gives the identity

$$
F(x)=\prod_{v\in V}(1-W(x)/v)
$$

even if zero is unattained. Thus $g=\min(n,kR)$ is a granularity bound. The following argument needs just a supplied granularity bound for the target indicator. In particular it also works if a degree bound holds only after an unknown invertible affine change of binary coordinates, which permutes the characters up to signs.

Use the finite-field small-bias construction of [Alon, Goldreich, Håstad and Peralta](https://doi.org/10.1002/rsa.3240030308). For $n\ge1$, take the smallest power of two $q\ge n/\varepsilon$ and enumerate $a,b\in\mathbb F_q$. The sampled vector has entries $\operatorname{Tr}_{q/2}(ab^i)$ for $0\le i<n$. For a nonempty index set the parity character has average over $a$ equal to zero unless $\sum_i b^i=0$, with the sum over that set. This follows from the nondegenerate trace pairing. The nonzero polynomial has at most $n-1$ roots, giving absolute bias at most $\varepsilon$. A field representation can be found deterministically in time polynomial in $q$ by trying monic binary polynomials of degree $\log_2 q$ and testing divisibility by monic polynomials up to half that degree. The case $n=0$ needs one evaluation.

The sample mean differs from the true mean by at most $\varepsilon 2^g\mathbb E F$. With $\varepsilon=2^{-g-1}$ every nonempty solution set is hit. With $\varepsilon=2^{-2g-2}$ the error is at most $2^{-g-2}$, so rounding to the nearest multiple of $2^{-g}$ gives the exact mean. Multiplication by $2^n$ finishes the count. This proves Theorem 1. One cannot use an unverified guess for $R$ in this rounding argument.

The same reasoning accommodates several penalties $W_i$ of degrees $k_i$ in a common affine coordinate system. If a polynomial $Q$ equals one on the desired joint levels and zero elsewhere on the attained joint image, the weighted degree $\max_{\alpha\in\operatorname{supp}Q}\sum_i k_i\alpha_i$ suffices. Only a bound on this number is needed when the desired predicate itself is evaluable.

## The smallest solution sets

**Theorem 2.** Suppose a nonempty Boolean solution set has indicator of degree at most $d\le n$. Its size is a multiple of $2^{n-d}$. If it has fewer than $2^{n-d+1}$ points, it has exactly $2^{n-d}$ points. Up to complementing coordinates and permuting them, it is a product of fixed bits, free bits and disjoint odd-sized blocks on each of which all bits must agree. Its codimension is $d$. Conversely all such products of codimension $d$ have degree exactly $d$ and this minimum size.

Indeed, the grid for the mean gives the size assertion. At the minimum every nonzero Fourier coefficient has magnitude $2^{-d}$, since its magnitude is at most the mean. A character attains this bound exactly when it is constant on the solution set. These characters form a subgroup $H$ of size $2^d$ by Parseval. They constrain the set to a single coset of $H^\perp$ of the same size, so equality holds. This affine conclusion needs only the granularity bound.

For the stronger product description, every member of $H$ has Hamming weight at most $d$ by the degree bound. Put a binary generator matrix in systematic form $[I_d\mid A]$. Summing all rows already gives $d$ pivot ones, so each column of $A$ has even weight. Omitting row $i$ from that sum leaves $d-1$ pivot ones and the $i$th row of $A$ in the remaining positions. Each row of $A$ thus has weight at most one. Translate a solution to zero by complementing bits. A zero row of $A$ fixes one pivot bit. A nonzero column makes its free coordinate equal to a disjoint even number of pivot bits. Zero columns are unrestricted. This proves the description, including the trivial case $d=0$.

Conversely the parity constraints defining such a product have a generator matrix of that form. Any sum of rows has at most one nonpivot one per omitted row, since each column is even and each omitted row meets at most one column. Hence its weight is at most $d$, and summing all rows attains $d$. The indicator of the coset has precisely this annihilator as its Fourier support, giving the converse.

**Sharp realization for even width.** For every nonempty product in Theorem 2 of codimension $d$ and every positive even $k$, the minimum possible number of distinct positive violation values over width-at-most-$k$ CNF representations with positive weights is exactly $\lceil d/k\rceil$. Repeated unweighted clauses suffice.

The lower bound follows by degree. For the upper bound split the nonanchor bits in each odd block into pairs and require each pair to agree with the anchor. Each resulting triple test costs two, and each fixed-bit test costs one. The costs sum to $d$. Place the cost-two tests first, then the units, filling groups of capacity $k$. Even capacity gives $\lceil d/k\rceil$ groups.

For a triple test let $P$ be the average of the three pair-equality indicators and put $Q=1-P$. Its success indicator is $P-Q/2$, since a nonconstant triple has just one equal pair. For a unit test take $P$ to be its success indicator and $Q=1-P$. Thus success is $P-cQ$ with $c=1/2$ or $0$. Group failure has the expansion

$$
\prod_i(P_i+Q_i)-\prod_i(P_i-c_iQ_i).
$$

After collecting terms the coefficient for choosing $Q_i$ on a subset $J$ is $1-\prod_{i\in J}(-c_i)\ge0$. Each factor is a nonnegative rational combination of indicators fixing at most its cost in bits. Expanding products gives indicators of partial assignments on at most $k$ bits, discarding inconsistent products. Each is precisely a clause violation. Omit zero coefficients. The sum over groups is an integer between zero and $\lceil d/k\rceil$, vanishing exactly on the product. Clear all denominators by one common multiplier and repeat clauses accordingly. This is an existence assertion about representations, with no promise of short expansions.

For every width $k\ge1$, a unique solution requires at least $\lceil n/k\rceil$ positive values. This is attained by partitioning the bits into groups of size at most $k$ and forbidding every incorrect pattern within each group by one clause. Each incorrect group contributes exactly one violation.

## Affine violations and a factorial bound

Let $A_i$ be arbitrary affine subspaces of the binary cube, let $w_i$ be positive integers and put $W=\sum_i w_i[A_i]$. For nonempty intersections put $c(I)=\operatorname{codim}\bigcap_{i\in I} A_i$, including $c(\varnothing)=0$. Let $\nu_2$ denote the exponent of two dividing a nonzero integer.

**Theorem 3.** For the indicator $[W=0]$ a granularity bound is

$$
\sum_{v\in V}\nu_2(v)+
\max_{|I|\le r,\ \bigcap_{i\in I}A_i\ne\varnothing}
\bigl(c(I)-\nu_2(|I|!)\bigr).
$$

One may cap the bound at $n$. For an attained level $u$, replace $V$ by $L\setminus\{u\}$ in the product argument, use $\sum_{v\ne u}\nu_2(v-u)$ over $v\in L$, and replace $r$ by $h-1$.

To prove it, take $p(t)=\prod_{v\in V}(v-t)$. Multilinearize $p(\sum_i w_i z_i)$ in Boolean variables $z_i$. The coefficient indexed by $I$ is $(\prod_{i\in I}\Delta_{w_i})p(0)$, where $\Delta_w p(t)=p(t+w)-p(t)$. For positive integers $w$, $\Delta_w$ is $\Delta_1$ times a sum of commuting integral translations. Moreover $\Delta_1^j$ sends $\mathbb Z[t]$ into $j!\mathbb Z[t]$. Indeed the falling factorials form an integral basis by their monic triangular form, and the $j$th difference of the falling factorial of order $m\ge j$ is $j!\binom mj$ times that of order $m-j$, with smaller orders killed. Thus the coefficient is divisible by $|I|!$ and vanishes for $|I|>r$.

Substitute $z_i=[A_i]$. Each surviving monomial is the indicator of an affine subspace of codimension $c(I)$, with Fourier coefficients zero or $\pm 2^{-c(I)}$ by character orthogonality. Dividing by $p(0)$ now gives the claimed power-of-two denominator bound. Any odd factors in that denominator cancel because every Boolean Fourier coefficient is dyadic. For the other levels use $p(t)=\prod_{v\in L\setminus\{u\}}(v-t)$ and divide by $p(u)$.

There is also a bound independent of the weights. If no point belongs to more than $b$ events, ordinary inclusion and exclusion gives granularity at most the maximum $c(I)$ over nonempty intersections with $|I|\le b$. Both bounds can be used for the sampling argument above, without a common change of coordinates making all events coordinate subcubes.

## Conditional lower bound for the product of width and level count

Assume the sparse form of the exponential time hypothesis, that for some constant $C$ there is no deterministic $2^{o(n)}$-time algorithm for 3-SAT with at most $Cn$ clauses. The connection with the usual formulation is the sparsification lemma of [Impagliazzo, Paturi and Zane](https://doi.org/10.1006/jcss.2001.1774). Then even unweighted decision cannot in general take time $2^{o(kr)}$ times a polynomial in the explicit input size.

Indeed, partition $m\ge1$ clauses into $b=\lceil\sqrt m\rceil$ groups of size at most $\lceil m/b\rceil$. On the variables touched by a group, forbid each local assignment that fails the group by a single clause. The new clauses within one group have mutually exclusive violation events. Each original assignment is preserved and the new count of violations is exactly the number of failed groups. Width is at most $3\lceil m/b\rceil$, and at most $b$ distinct positive levels occur, giving $kr=O(m)$. The construction and output size cost at most $2^{O(\sqrt m)}\operatorname{poly}(n+m)$. Composing with the proposed time bound contradicts the hypothesis. The same argument works with the supplied upper bound $R=b$ in place of the actual number of levels. It claims no unconditional exponential lower bound.
