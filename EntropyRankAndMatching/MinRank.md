# A rank gap over every field from complementary Boolean restrictions

## Abstract

Given a nonzero linear space of symmetric matrices, distinguish the existence of a rank-one matrix from minimum nonzero rank greater than $k$. We give a deterministic reduction from 3-SAT in time $n^{O(\log(k+1))}$ valid over every field, with the same integer equations in every characteristic. This answers the question in Remark 3.13 of Guruswami, Ren and Tang. The key estimate is exponential in the degree of a Boolean moment matrix. Conditioning on the two values of a variable produces two orthogonal blocks. When both are nonzero, their ranks add. When no variable splits, either the lower moments give an assignment or the top moments alone force large rank. Keeping the exact binomial matrix size also excludes a polynomial-time $N^{o(1)}$ gap algorithm in matrix dimension $N$ under the positive-exponent Exponential Time Hypothesis. There is no positivity assumption.

## 1. Problem and scope

For a nonzero linear subspace $L$ of $N$ by $N$ matrices over a field $K$, put

$$
\mu_K(L)=\min_{0\ne A\in L}\operatorname{rank}_K A.
$$

We consider a promise problem with alternatives $\mu=1$ and $\mu>k$. This homogeneous minimum-rank problem concerns nonzero elements of a matrix space. It differs from optimizing a matrix subject to specified nonzero entries.

[Guruswami, Ren and Tang, APPROX/RANDOM 2026](https://doi.org/10.4230/LIPIcs.APPROX/RANDOM.2026.19) obtain an $n^{O(\log k)}$ construction over fixed finite fields of characteristic two using superposition soundness. Their Section 4 gives a direct $n^{O(k)}$ construction over any fixed finite field. [Remark 3.13](https://drops.dagstuhl.de/storage/00lipics/lipics-vol392-approx-random2026/html/LIPIcs.APPROX-RANDOM.2026.19/LIPIcs.APPROX-RANDOM.2026.19.html) asks for the first running time over arbitrary fixed finite fields. We retain the Boolean moment matrices of the second construction and replace the step seeking consecutive levels of identical rank. The argument works over odd characteristic and characteristic zero as well.

**Theorem 1.** Given a 3-CNF formula on $n\ge 2$ variables and an integer $2\le d\le n$, one can write homogeneous linear equations with integer coefficients for a nonzero symmetric matrix space of side

$$
N=\sum_{j=0}^{d}\binom{n+2d}{j}.
$$

The following hold simultaneously over all fields, including all field extensions.

* If the formula is satisfiable, the space contains a nonzero rank-one matrix with entries in $\{0,1\}$.
* Otherwise every nonzero matrix has rank at least $2^{d-1}$.
* From any nonzero feasible matrix of rank strictly below $2^{d-1}$ one can recover a satisfying assignment using polynomially many field operations and zero tests in $N$ and the formula size.

After removing repeated clauses, the equations take polynomial time in $N$ to write. The bound includes the cost of an explicit list of coefficients. In fixed finite fields or over the rationals a basis can also be computed in polynomial bit time. In characteristic zero a rational basis works over any extension of the rationals.

The input equations are uniform in the field. Reduction of coordinates of a basis computed in one characteristic to a different characteristic is unnecessary.

## 2. The rank estimate

Work in the algebra

$$
B=K[x_1,\dots,x_m]/(x_i^2-x_i:1\le i\le m).
$$

Its monomial basis consists of $x^S=\prod_{i\in S}x_i$ for $S\subseteq[m]$. Reduction gives spanning and evaluation on Boolean inputs gives the triangular inclusion matrix, proving independence. Write $B_{\le t}$ for their span with $|S|\le t$. Products are taken in $B$, where multiplying monomials takes the union of their supports.

Let $\Lambda:B_{\le 2d}\to K$ be linear. Allow $\Lambda(1)=0$. Its moment matrix $H_d$ is the matrix of $(u,v)\mapsto\Lambda(uv)$ on $B_{\le d}$. All its entries have the form

$$
(H_d)_{S,T}=y_{S\cup T},\qquad y_U=\Lambda(x^U).
$$

Every $U$ of size at most $2d$ occurs, since it can be split into two sets of size at most $d$. Thus $H_d=0$ exactly when $\Lambda=0$.

For a list of polynomials $f_j\in B_{\le3}$, require

$$
\Lambda(x^S f_j)=0\qquad(|S|\le 2d-3,\ \text{all }j). \tag{1}
$$

Call such a functional feasible at level $d$. At level one the list of tests is empty. A common Boolean zero of the polynomials gives a feasible evaluation functional of rank one at every level.

**Lemma 2 (complementary restrictions).** For $d\ge2$ and an index $i$ define $e_1=x_i$, $e_0=1-x_i$, and

$$
\Lambda_{i,b}(p)=\Lambda(e_b p),\qquad p\in B_{\le 2d-2}.
$$

Both restrictions are feasible at level $d-1$ when $\Lambda$ is feasible at level $d$. Moreover

$$
\operatorname{rank} H_d(\Lambda)\ \ge\
\operatorname{rank} H_{d-1}(\Lambda_{i,0})
+\operatorname{rank} H_{d-1}(\Lambda_{i,1}).\tag{2}
$$

*Proof.* The polynomials $f_j$ and the full list of variables are retained. In (1) at the smaller level, multiplying the monomial multiplier by $e_b$ raises its degree by at most one, within the original multiplier allowance. Pull back the moment form along

$$
B_{\le d-1}\oplus B_{\le d-1}\longrightarrow B_{\le d},
\qquad(p,q)\longmapsto e_0p+e_1q.
$$

The identities $e_0e_1=0$ and $e_b^2=e_b$ make the pullback block diagonal with exactly the two stated matrices. The map need not be injective. A pullback $P^{\mathsf T}H_dP$ has rank at most that of $H_d$. This proves (2), also in characteristic two. $\square$

**Lemma 3 (absence of a split).** Suppose $d\ge2$, $\Lambda$ is feasible and nonzero, and for each $i$ at least one of the two restrictions is zero. Either a Boolean solution is obtained directly from $\Lambda$, or

$$
\operatorname{rank}H_d\ge\binom{2d}{d}.
$$

*Proof.* For each $i$ pick $a_i\in\{0,1\}$ such that $\Lambda_{i,1-a_i}=0$. Both choices are allowed when both restrictions vanish. It follows that

$$
\Lambda(x_i p)=a_i\Lambda(p)\qquad(p\in B_{\le2d-2}).
$$

Stripping one variable at a time yields $y_S=y_\varnothing a^S$ for $|S|\le 2d-1$. If $y_\varnothing\ne0$, (1) with the constant multiplier now gives $f_j(a)=0$ since $3\le2d-1$.

Otherwise all these lower moments vanish. Nonzeroness gives some $U$ of size $2d$ with $y_U\ne0$. On the $d$-subsets of $U$, an entry is zero unless its two indices are complements in $U$. In that case the entry is $y_U$. This square submatrix is an invertible scalar multiple of a permutation matrix. $\square$

The last step is the complementary-subset argument used in the moment literature, including [Guruswami, Ren and Tang, Lemma 3.10 and Section 4.2](https://arxiv.org/abs/2605.11545). Here the absence of branching places every possible unsupported nonzero moment at precisely the last degree.

**Proposition 4.** If the system has no Boolean solution, every nonzero feasible level-$d$ functional satisfies $\operatorname{rank}H_d\ge 2^{d-1}$ for $d\ge1$.

*Proof.* At level one a nonzero moment matrix has rank at least one. At higher levels, if any variable has two nonzero restrictions, induction on those restrictions and (2) give the bound. If none does, Lemma 3 gives at least $\binom{2d}{d}\ge2^d$, since a $d$-subset of $2d$ elements can be formed by choosing one from each of $d$ fixed pairs. $\square$

For recovery start below the rank threshold. If there is a split, descend to a nonzero child of smaller or equal rank than the other child. Its rank is strictly below the new threshold by (2). One cannot reach level one, since a nonzero matrix cannot have rank less than one. A nonsplitting step must therefore supply the solution from Lemma 3. The variables were retained and the same equations were tested at each level, so there is no compatibility condition to impose on returning. Computing the two child matrices and their ranks for each variable uses polynomially many operations. On rational input the moment entries along the path are signed sums of original entries with at most $2^d$ summands, so their bit sizes are polynomial in the input size here.

## 3. Construction and complexity

For each literal let its false indicator be $1-x_i$ for a positive occurrence and $x_i$ for a negative occurrence. Take $f_j$ to be the product of the false indicators of clause $j$. An empty clause uses the product one. Their common Boolean zeros are precisely the satisfying assignments over every field.

Add $2d$ variables not occurring in the clauses, giving $m=n+2d$. Use the equations equating entries with the same union of index sets and then impose (1), expressed in these entries. One can use a single representative entry per union. Each clause expands to at most eight signed terms. An honest assignment, extended arbitrarily on the unused variables, gives $H_d=vv^{\mathsf T}$ with $v_S=a^S$ and $v_\varnothing=1$. Even on an inconsistent formula there is a nonzero legal matrix. Take only the moment indexed by the full set of added variables to be one and every other moment zero. No multiplier in (1) can supply all those unused variables. Proposition 4 and recovery now give Theorem 1.

There are at most $N^2$ moment indices and at most that many multipliers per clause. Removing duplicate clauses leaves $O(n^3)$ choices. This gives polynomial construction cost in $N$ after reading the formula. Standard exact elimination suffices for converting linear equations to a basis. For integral coefficient matrices of the sizes above, minors have polynomial bit length by the determinant bound.

**Corollary 5.** For every fixed integer $k\ge1$, the promise $\mu=1$ versus $\mu>k$ is NP-hard by deterministic polynomial-time many-one reductions over every fixed finite field, over the rationals, and for real or complex minimum rank on rational inputs. More generally, for $d=1+\lceil\log_2(k+1)\rceil\le n$ the construction takes $n^{O(\log(k+1))}$ time and gives this gap.

*Proof.* Use Theorem 1 and $N\le(n+2d+1)^d$. The remaining case $d>n$ can be handled by enumerating assignments and outputting the span of a single rank-one matrix or of the identity of size $k+1$ according to the answer. For $d>n$ this enumeration is polynomial in $k+1$. $\square$

The result also rules out efficient guaranteed search on the positive promise in ordinary bit models supporting polynomial-time verification of output. Run the putative search procedure up to its promised polynomial bound and accept only if it returns a nonzero matrix in the space of rank at most $k$. The negative promise precludes any such output.

## 4. Keeping the binomial coefficient

Use base-two logarithms. Suppose 3-SAT on $n$ variables has positive exponential rate, in the sense that the infimum of achievable constants $s$ in deterministic $2^{sn}\operatorname{poly}(\text{input length})$ time is positive. This is the $s_3>0$ formulation of the [Exponential Time Hypothesis of Impagliazzo and Paturi](https://www.sciencedirect.com/science/article/pii/S0022000000917276).

**Corollary 6.** Under that hypothesis, for every gap function $\gamma(N)\ge1$ with $\log\gamma(N)=o(\log N)$, no polynomial-time algorithm distinguishes $\mu=1$ from $\mu>\gamma(N)$ on the explicit spaces of Theorem 1. The same holds for either equations or basis input in the bit models of Corollary 5.

*Proof.* Suppose an algorithm exists. Its composition with construction and any basis conversion costs at most $N^C\operatorname{poly}(\text{input length})$ for an absolute constant $C$ independent of $d$. Choose a small fixed rational $c>0$ and take $d=\lfloor cn\rfloor$ for sufficiently large $n$. With $m=n+2d$, the binomial bound gives

$$
\log N\le d\log(e m/d)=\big[c\log(e(1+2c)/c)+o(1)\big]n .
$$

Indeed $(1+d/m)^m\ge(d/m)^dN$ and the left side is at most $\exp(d)$. For each fixed $c$, $\log\gamma(N)=o(n)$, so $\gamma(N)<2^{d-1}$ eventually. The algorithm therefore decides the formula. The rate $Cc\log(e(1+2c)/c)$ tends to zero as $c$ decreases. Any finite initial range can be dealt with by enumeration. This contradicts the positive infimum. $\square$

This quantification rules out any one polynomial-time algorithm with a subpolynomial gap guarantee. It does not choose a universal fixed positive exponent for all polynomial running times. A two-sided multiplicative approximation with factor $N^{o(1)}$ would also contradict the result, by squaring the factor to separate the two cases, or directly comparing its output with $2^{(d-1)/2}$ on the constructed instances.

## 5. Further interpretation

Over the complex numbers, identify an $N$ by $N$ matrix with its vector of coefficients in a bipartite space. Matrix rank equals Schmidt rank by factoring rank-one summands in either direction. The positive spaces contain a product vector. On the negative side every nonzero vector has Schmidt rank at least $2^{d-1}$. Every density operator supported on such a space has Schmidt number at least that large. Indeed in a convex decomposition into pure states, testing any vector orthogonal to the space forces every positive-weight component to be orthogonal to it as well.

These conclusions concern the least Schmidt rank in an explicitly given subspace. They give no metric separation from nearly product vectors. They also make no claim about symmetric border rank of a single cubic. The field-independent argument isolates the gain in a single operation, the direct sum obtained from complementary idempotents.
