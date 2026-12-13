# A Poisson law at the threshold for random cube restrictions

**Research draft for review.** Fix $k=\mathbb F_q$. Let $A$ be a uniform trilinear form on three distinguished $n$-spaces. Restrict it along three independent uniform injections from $k^r$ into these spaces. The planted experiment gives $A$ and this restriction. The independent experiment gives $A$ and a uniform $r$-cube $C$ independent of $A$. This is the balanced model of [Comparing ordinary cubes by detecting a small random restriction, §4](../TensorCubeRestrictions/Restriction.md).

Two triples of injections represent the same **class** if related by three nonzero scalar multiples of product one. Write $N=N(A,C)$ for the number of classes giving restriction $C$. Put
$$
 b=(q-1)^2,\qquad \lambda=b^{-1},\qquad
 \mu=\frac1b q^{3nr-r^3}\prod_{i=0}^{r-1}(1-q^{i-n})^3 .
$$
Under independence $\mathbb E N=\mu$. This also holds given any $A$, averaging over $C$. The density of the planted law with respect to independence is exactly $N/\mu$.

## 1. Result

**Theorem.** Suppose $r\to\infty$ and $r^2/n\to3$. Let $D$ denote the maximum distinguishing advantage, equivalently the total variation distance between the two experiments.

| Regime | Conclusion |
|---|---|
| $r^2\le3n-1$ | $D\le \tfrac12\sqrt{\mu^{-1}+q^{-\Omega(n)}}$ |
| $r^2=3n$ | $D=e^{-\lambda}+q^{-\Omega(r\log r)}$ in the sense of absolute error |
| $r^2\ge3n+1$ | $D\ge 1-\mu$, and under planting $N=1$ except with probability at most $\mu+q^{-\Omega(n)}$ |

At equality the independent count is within $q^{-\Omega(r\log r)}$ in total variation of $\operatorname{Pois}(\lambda)$. The planted count is within the same order of error of $1+\operatorname{Pois}(\lambda)$. In particular the critical advantage over the binary field tends to $1/\mathrm e$.

The critical advantage holds also for **individual large cubes**. Outside a set of $A$ of probability $q^{-\Omega(r\log r)}$, the conditional total variation distance between the planted and independent small arrays is $e^{-\lambda}$ up to $q^{-\Omega(r\log r)}$. For any fixed positive tolerance $\epsilon$, the exceptional probability improves to $q^{-n+O_{q,\epsilon}(\sqrt n)}$ for error greater than $\epsilon$. This conditional distance is invariant under all three changes of basis of $A$.

The conclusions determine the information threshold down to the integer value of $r^2-3n$. They leave the running time of an efficient test open. No efficient procedure to count these classes is assumed.

## 2. Successful frames and extensions

Take one or two independent uniform small cubes $C_j$, independent of $A$, and call $j$ a color. An occurrence is a class with a color. It is successful when its restriction equals $C_j$. An ordered list is **direct** if in each mode the $r$-spaces of all its frames form a direct sum. A fixed direct list of length $m$ succeeds with probability $q^{-mr^3}$, even with the small cubes fixed, by using bases adapted to its three direct sums.

**Extension estimate.** There is an absolute $\alpha>0$ such that for $1\le m\le\alpha r$, conditional on success of any fixed direct list of length $m$, the expected number of distinct further successful occurrences of a prescribed color whose addition breaks directness is at most
$$
                     (1+\mu)q^{-\Omega(n)}.                 \tag{1}
$$
Here the new occurrence must differ from each earlier occurrence. The estimate averages over the small cubes conditional on the specified successes.

Choose bases in which the $m$ triples are the $m$ matching coordinate blocks, using the actual injections as bases. In this conditioning the $C_j$ remain independent uniform. The matching blocks of $A$ equal the corresponding $C_j$. All other entries of $A$ remain independent uniform and independent of those cubes.

Fix an additional triple $F_1,F_2,F_3$. For each $i$ write its projections to blocks $1,\ldots,m$ and the leftover block $0$ as $F_{ij}$. Put $h_i=\operatorname{rank}F_{i0}$ and $u_i=r-h_i$. Denote by $p$ the rank of the linear map from all remaining random data to the new restriction minus its requested small cube. The probability of success is $q^{-p}$. In the estimates we count triples instead of classes for upper bounds.

Take $\delta=10^{-4}$ and $\alpha=10^{-8}$. All dimension estimates below hold for sufficiently large $n$ along the stated regime.

### 2.1. Appreciable projection outside the earlier blocks

Suppose $\sum h_i\ge\delta r$. Then
$$
                       p\ge r^3-u_1u_2u_3 .
$$
Indeed each argument with a leftover row gives completely free entries against both other modes, since the maps in those modes have full column rank. In the small dual spaces the resulting sum has quotient the product of the three quotients by the leftover row spaces.

In mode $i$ the number of candidates with the specified $u_i$ is at most
$$
                 4q^{nr-u_i(n-mr-r+u_i)}.
$$
Choose a kernel of dimension $u_i$ for the leftover projection in at most $4q^{u_i(r-u_i)}$ ways and impose its vanishing. The subspace count follows by counting ordered independent tuples and dividing by the number of bases, using $\prod_{j\ge1}(1-q^{-j})>1/4$.

Relative to $q^{3nr-r^3}$ the expected contribution therefore has exponent at most
$$
 -(n-mr-r)\sum_i u_i+u_1u_2u_3
 \le \left[-n+mr+r+(1-\delta/3)^2 r^2/3\right]\sum_i u_i
$$
up to a constant factor, by arithmetic and geometric means. The bracket is $-\Omega(n)$ and $\sum u_i\ge1$ for any failure of directness. Sum over the rank choices and use $q^{3nr-r^3}=O_q(\mu)$.

### 2.2. Concentration in a single earlier block

Now $\sum h_i<\delta r$. There are at most
$$
         (r+1)^3 q^{3mr^2+(n+r)\delta r}
$$
candidate triples by rank factorization in block zero and unrestricted choices in the other blocks. Hence all cases with $p\ge r^3/200$ together cost $q^{-\Omega(r^3)}$.

Suppose $p<r^3/200$. Select a row basis of each $F_i$ from its blocks and let $d_{ij}$ count the selected rows in block $j$. The selected rows in two modes from different blocks, paired with all selected rows in the third mode, give independent directions from unrestricted entries. In particular
$$
               p\ge r\left(r^2-\sum_{j=0}^m d_{1j}d_{2j}\right).
$$
Thus some $d_{1j_*}>199r/200$, necessarily in a nonzero block. Let $e_i$ be the rank of the projection of $F_i$ outside this one block. Pairing the selected rows in mode one there with a basis of the outside projection of mode two or three gives $p\ge d_{1j_*}e_i r$ for $i=2,3$. Hence $e_2,e_3<r/100$. Using mode two inside the block, of rank at least $r-e_2$, gives $e_1<r/100$ as well. These bounds control all the outside rows, including those not selected in the initial bases.

### 2.3. Near one earlier block

Set $P_i=F_{ij_*}$. The outside rows span an $e_i$-space $U_i$. Select a complement $B_i$ inside the span of the rows of $P_i$ so that $U_i\oplus B_i=(k^r)^*$. Contributions with one outside mode and the two other modes in block $j_*$ give the three direct summands $U_i\otimes B_j\otimes B_l$, with the factors in their natural order. Therefore
$$
                  p\ge (0.99)^2 r^2 \sum_i e_i.              \tag{2}
$$

For each $P_i$ let $z_i$ be the minimum rank of $P_i-\theta I$ over nonzero scalars in the algebraic closure, and $z=\max_i z_i$. Considering just the small cube of the requested color gives a second estimate
$$
                        p\ge zr^2-e_1e_2e_3 .                \tag{3}
$$
If the color at $j_*$ agrees, its principal contribution is $P_1^T\otimes P_2^T\otimes P_3^T-I$. Triangularize the two factors other than a maximizing one over the closure. The $r^2$ diagonal blocks have the form $\theta P_i^T-I$, each of rank at least $z$, including $\theta=0$. If the color differs, the principal contribution is just $-I$. In either case all other matching blocks of that color have combined image in $U_1\otimes U_2\otimes U_3$, proving (3).

The number of matrices of defect $z_i$ is at most $q^{1+2rz_i}$. For $z_i<r/2$ the unique eigenvalue with eigenspace of dimension greater than half is rational by Frobenius, so use rank factorization about that scalar. Otherwise use the trivial count. Thus for fixed block and parameters the number of triples costs at most
$$
                   q^{(n+r)\sum_i e_i+3+6rz}.
$$
Half the sum of (2) and (3) gives at least $0.48r^2\sum_i e_i+zr^2/2$. Since $n/r^2\to1/3$, this pays for the count with $q^{-\Omega(n)}$ to spare whenever $z+\sum e_i>0$. Sum the polynomially many parameter choices.

In the remaining case all three maps are scalar multiples of the same block injections. For the same color and scalar product one the occurrence was already counted and is excluded. Otherwise the required equality of small cubes costs $r^3$ equations, including when the colors differ. This completes (1).

## 3. The second moment and the two sides

For one color, conditional on one specified success, the expected number of other direct extensions is at most $\mu$. By (1) the expected number of remaining extensions is at most $(1+\mu)q^{-\Omega(n)}$. Consequently
$$
             \mathbb E[N(N-1)]\le\mu^2+\mu(1+\mu)q^{-\Omega(n)}.
$$
If $\mu\ge1$, Cauchy–Schwarz applied to $N/\mu-1$ gives the first line of the theorem. If $\mu\le1$, the optimal test accepts exactly when $N>0$ up to ties. Thus $D=\Pr_{\rm ind}(N=0)\ge1-\mu$. Under planting the expected number of additional classes is $\mathbb E_{\rm ind}[N(N-1)]/\mu$, giving the last line.

## 4. Truncated counting at equality

Now $r^2=3n$, so $\mu\le\lambda\le1$ and $|\mu-\lambda|=q^{-\Omega(n)}$. We prove a joint law for either one or two colors. Let $K=\lfloor\alpha r/3\rfloor$. For prescribed ordered colors and $j\le2K$, the expected number of successful direct lists with those colors is
$$
                   \mu^j(1+O(q^{-\Omega(n)})).               \tag{4}
$$
Indeed independent uniform frames are direct with this probability up to the indicated error, by exposing their columns and bounding the chance of hitting previously exposed spans. The exact success probability on direct lists is $q^{-jr^3}$.

Call the outcome bad if any list of at most $K$ distinct successful occurrences fails directness. For **each** fixed ordered color pattern of length $j\le K$, even the expected number of its successful direct lists multiplied by the bad-event indicator is $q^{-\Omega(n)}$. This includes the empty pattern. To see this, start with a successful direct list and append a witnessing bad list, skipping repeated occurrences. At some first step an addition fails directness. There are fewer than $K$ intermediate direct additions, at most $2^K$ choices of their colors, and two choices for the last color. Count the extended direct list by (4), then its first failing addition by (1). Summing gives the assertion. This step prevents rare clusters from affecting the factorial moment argument.

Let $N_i$ denote the counts of the colors. Replace all counts by zero on bad outcomes, obtaining $X_i$. For nonnegative integers $j_i$ of total at most $K$, the preceding argument gives
$$
         \mathbb E\prod_i (X_i)_{j_i}
                       =\lambda^{\sum j_i}+O(q^{-\Omega(n)}), \tag{5}
$$
where $(x)_j=x(x-1)\cdots(x-j+1)$. On good outcomes all distinct lists of those lengths are direct, so no estimate of the untruncated moments on bad outcomes is needed.

For completeness, (5) implies total variation error $q^{-\Omega(r\log r)}$ from independent Poisson counts. Write $S=\sum_i X_i$, let $l$ be the number of colors and $J=\lfloor K/2\rfloor$. By expanding $(S)_J$, the tail $\Pr(S\ge J)$ is at most $[l^J+O(l^Jq^{-\Omega(n)})]/J!$, with the analogous bound for the Poisson variables.

For a cell $v=(v_i)$ with $s=\sum v_i<J$, multiply inclusion-exclusion for the absence of further occurrences by $\prod_i\binom{X_i}{v_i}$. On $X_i\ge v_i$ the terms are
$$
             (-1)^u \prod_i\binom{X_i}{v_i}\binom{S-s}{u},
                   \qquad 0\le u\le J ,
$$
and take them as zero otherwise. Truncations through $J-1$ and $J$ bracket the cell indicator by the alternating binomial identity. The unsigned expectation at index $u$ equals
$$
          \sum_{\sum w_i=u}
             \frac{\mathbb E\prod_i(X_i)_{v_i+w_i}}
                  {\prod_i v_i!\,w_i!}.
$$
Hence its difference from the corresponding Poisson term is at most $q^{-\Omega(n)}l^u/u!$. The last Poisson term is at most $l^J/J!$. Summing over the polynomially many cells, then undoing the exceptional modification, proves the joint assertion.

For one color the planted law weights the independent count by $N/\mu$. Its total variation error from the size-biased Poisson has the same stated exponential order. Indeed the sum of $j$ times the absolute probability differences at $j$ is bounded by Cauchy–Schwarz using the total variation error and the sum of the two second moments, bounded by §3 and the Poisson formula. The normalization error is $O(|\lambda-\mu|)$ with $q$ fixed. The size-biased Poisson is $1+\operatorname{Pois}(\lambda)$ by direct substitution.

## 5. Typical large cubes

For any fixed $A$, let $p(A)$ be the fraction of small cubes with no embedding. Since $\mu\le1$ at equality, the conditional total variation distance is exactly $p(A)$ by the density test. The one-color estimate gives $\mathbb E p(A)=e^{-\lambda}+O(q^{-\Omega(r\log r)})$. Two independent small cubes given the same $A$ give $\mathbb E p(A)^2=e^{-2\lambda}+O(q^{-\Omega(r\log r)})$ by the joint law. Chebyshev's inequality with a smaller exponent proves the asserted concentration.

More generally the same argument on each count cell through $J-1$, with Markov's inequality on the remaining tail, gives the Poisson approximation in total variation for the conditional independent count on all but a $q^{-\Omega(r\log r)}$ fraction of large cubes, with error of that same order after decreasing its constant. This is information about the distribution of restriction counts. Evaluating an embedding test in subexponential time remains a separate task.

## 6. Exponentially small exceptional probability at fixed tolerance

Still assume $r^2=3n$. For each **fixed** positive integer $j$ let $D_j(A)$ be the average over a fresh $C$ of the number of direct ordered successful lists of length $j$ of this one color. We claim
$$
                    \operatorname{Var}_A D_j(A)\le q^{-3n+O_{q,j}(r)}.
                    \tag{6}
$$
In particular no high moments of the raw count $N$ are needed.

For a direct list $E$ of length $j$, let $S_E$ be the space of coefficient tensors testing equality among its $j$ restrictions. In its own coordinate blocks these are the block diagonal arrays with entries $T_1,\dots,T_j$ in the matching blocks, zero elsewhere, subject to $\sum T_i=0$ in common small coordinates. The dimension is $(j-1)r^3$. Averaging success over $C$ gives $q^{-r^3}$ times the indicator that $A$ annihilates $S_E$. For two direct lists $E,F$ the covariance of their two averaged indicators, including those factors $q^{-r^3}$, is therefore
$$
              q^{-2jr^3}(q^{\dim(S_E\cap S_F)}-1).
$$

Let $u_i$ be the dimension of the intersection of the two aggregate $jr$-spaces in mode $i$, and $u=\min_i u_i$. If $u=0$ there is no contribution. Otherwise
$$
           \dim(S_E\cap S_F)\le
                r^2\min\{u-1,(1-1/j)u\}.
$$
Indeed work in a minimizing mode. Every tensor in the intersection is supported there on the common $u$-space. Each individual block of its $E$ description is also supported there, as seen by projecting to that block in a different mode. Intersect the common space with the $j$ individual $E$ blocks of the minimizing mode, getting dimensions $d_l$ of sum at most $u$. Before imposing the zero sum, the block freedoms total $r^2\sum d_l$. Summation has rank at least $r^2\max d_l$ by varying one block. If the sum of dimensions vanishes the claim is automatic. Otherwise the maximum is at least one and at least the average.

For fixed $E$, the fraction of direct lists $F$ with given intersections is at most
$$
                  O(1)q^{-\sum_i u_i(n-2jr+u_i)}.
$$
Their aggregate spaces are independent uniform $jr$-spaces. Count candidate $u_i$-spaces inside the fixed aggregate and bound the probability a random aggregate contains one by the subspace count. The total number of ordered pairs times $q^{-2jr^3}$ is at most $\mu^{2j}\le1$. For $1\le u\le j$ the combined exponent is bounded by $-3(n-2jr)u+3n(u-1)\le -3n+O_j(r)$. For $u\ge j$ it is at most $-3(n/j-2jr)u\le -3n+O_j(r)$. Summing proves (6).

We also need the fixed-length version of (1) at equality with bound $q^{-n+O_{q,m}(r)}$. In §2.1 put $v=\sum u_i\ge1$. For $v=1$ the product is zero. For $2\le v\le r$ the product is at most $v^3/27\le nv/9$. For larger $v$ that section gives $-\Omega(r^3)$ in the exponent. In §2.3 put $e=\sum e_i$. If $e>0$ and $z\le2e$, (2) pays the entire count with at least $n$ to spare since $r^2=3n$ and $6rz=O(re)$. If $z>2e$, (3) suffices since $e_1e_2e_3\le 10^{-4}r^2 e$. All other exceptional terms there and in §2.2 are smaller. This proves the fixed-length estimate.

Choose a constant truncation order $K$ depending on $\epsilon$ so that both consecutive alternating sums through $K-1,K$ of $(-1)^j\lambda^j/j!$ are within $\epsilon/3$ of $e^{-\lambda}$. Use the one-color bad event of §4 at this order. The expected contribution to each $D_j(A)$ from bad small cubes, and the mean bad fraction, are at most $q^{-n+O_{q,K}(r)}$ by the same first-failure argument with the improved extension bound. By Markov's inequality these quantities are all at most $\epsilon/(12(K+1))$ outside an exceptional set of large cubes of probability $q^{-n+O_{q,\epsilon}(r)}$. By (4), (6) and Chebyshev's inequality, with this same exceptional bound each $D_j(A)$ is within $\epsilon/(12(K+1))$ of $\lambda^j$ for $1\le j\le K$.

On the remaining large cubes apply the alternating binomial bounds for $N=0$ only on good small cubes. Their conditional factorial moments with the good-event indicator are exactly the direct counts averaged on the good outcomes, with the zeroth moment equal to the good fraction. The preceding bounds and the bad fraction then give $|p(A)-e^{-\lambda}|\le\epsilon$. This proves the fixed-tolerance assertion. It concerns the optimal membership test itself. An arbitrary test of positive average advantage can have different coverage across orbits.
