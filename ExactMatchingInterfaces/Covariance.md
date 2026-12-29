# A Gaussian test on signed partial matchings

This note applies the polynomial norm viewpoint of [the amplification argument](../LiebSubgroups/Amplification.md) to the coefficient problem. The output is a deterministic test under a concentration hypothesis on **signed sums of completions**. The test does not require the sums as input. It can succeed when the fiber is exponentially large and its signed sum vanishes.

## 1. Which norm?

Give the $m$ distinct edge identities numbers $0,\ldots,m-1$. A red edge contributes one to the quota and a blue edge zero. Write $F_k(X)$ for the coefficient of $z^k$ in the determinant of the bipartite matrix with entry $\sum_{e=ij}z^{[e\ {\rm red}]}X_e$. Then
$$
         F_k(X)=\sum_{M\text{ of quota }k}\operatorname{sgn}(M)
                                         \prod_{e\in M}X_e .
$$
Handle the empty graph and invalid quotas directly. For rational vectors $b,w$ form the degree-$d$ part of $F_k(b+w X)$, using coordinatewise multiplication. Its coefficient at a partial matching $S$ of size $d$ is
$$
  v_S=\prod_{e\in S} w_e
          \sum_{M\supseteq S\text{ of quota }k}
                    \operatorname{sgn}(M)\prod_{e\in M\setminus S} b_e .
$$
Use zero for other sets. Let $Z_e$ be independent centered standard complex Gaussians with second moment one. Expanding the polynomial and using independence and rotation invariance gives
$$
 \mathbb E|F_k(b+\sqrt t\, wZ)|^2
                    =\sum_d t^d\sum_{|S|=d}|v_S|^2 .
$$
Only the first two moments on each edge are used. At $b=0,w=\mathbf1$ the top coefficient is the exact number of witnesses. This removes sign cancellation but gives no efficient expectation algorithm. Gaussian covariance choices can weight the coordinates by $|w_e|^2$.

## 2. Recovering a concentrated layer by a polynomial number of determinants

For $v\ne0$ put $R(v)=\|v\|_1^2/\|v\|_2^2$. Fix an integer $B\ge1$ and a polynomial list of polynomial-bit rational pairs $b,w$. The following promise suffices. Whenever the instance is positive there is a pair on the list and some $d$ with $v\ne0$ and $R(v)\le B$. Neither the pair nor the degree need be known.

**Theorem.** Under that promise there is a deterministic decision and witness algorithm of bit complexity polynomial in the input, the explicit list and $B$. Outside the promise every success remains valid.

Use $J=2mB+1$ distinct primes, taking the first $J$. They can be generated in polynomial time by sieving, by the classical prime number theorem. For prime $p$ set $r_i=2^i\bmod p$, taking least nonnegative residues. Use the substitution $X_i=t u^{r_i}$ inside $F_k(b+wX)$ and reduce powers of $u$ modulo $u^p-1$. Thus at degree $d$ each bin contains a sum of $v_S$ with common index $\sum_{i\in S}2^i\bmod p$. For related sparse polynomial substitutions see [Klivans and Spielman](https://www.cs.yale.edu/homes/spielman/PAPERS/ran3.pdf).

Let $V_p$ be the sum of squares of these bin sums. Distinct binary subset sums differ by a nonzero integer of absolute value below $2^m$, divisible by fewer than $m$ distinct primes. On expanding the squares, the total absolute mixed contribution is therefore bounded by
$$
       \left|\sum_p V_p-J\|v\|_2^2\right|
                    \le m\big(\|v\|_1^2-\|v\|_2^2\big).
$$
Thus for $R(v)\le B$ the average estimates the squared norm within a factor between $1/2$ and $3/2$. In particular at least one bin is nonzero. Even if no promise is available, vanishing in all bins forces every nonzero layer tested to have $R(v)>B$.

For each prime and pair compute the determinant by interpolation before folding, with degrees bounded by $n,n,n(p-1)$ in $z,t,u$ for $n$ rows. Entries at the interpolation grid have polynomial bit length by these bounds. Clearing input denominators, expanding minors and using integer grid interpolation gives polynomial bit length throughout. Keep the successful prime, pair and bin. At a chosen row partition surviving matchings by their incident edge. The same signed bin is the sum of the bins of the graphs retaining just that edge at this row. Some bin remains nonzero. Fix such an edge and continue to a new row without reindexing or changing the determinant order. After all rows are fixed the unique possible surviving assignment has the required quota. This uses polynomially many evaluations and no hereditary concentration hypothesis.

## 3. A weighted criterion and an obstruction

If a set of at most $b_0$ entries carries fraction $\lambda>0$ of $\|v\|_1$, Cauchy–Schwarz gives $R(v)\le b_0/\lambda^2$. The algorithm does not need this set as input. This also explains a limitation of replication. On independent sets of variables with individually fixed quotas and degrees the vectors tensor, so $R$ multiplies. Amplifying a product norm alone need not improve the ratio.

At unit baseline and unit weights take one all-blue four-cycle and any number of disjoint all-blue six-cycles, with target zero. The two alternating matchings on the four-cycle have opposite signs, the two on each six-cycle the same sign. The scalar signed sum is zero, yet the first derivative layer has just four nonzero coordinates of equal magnitude, so $B=4$ works regardless of the number of witnesses. Adding a forced red edge per component shifts the target without changing this conclusion.

On $t$ disjoint all-blue four-cycles at the same baseline, every nonzero derivative must select at least one edge from each component. For local degree one there are four unit entries in absolute value and for degree two there are two. For any nonzero global layer the nonzero entries thus have unit magnitude and number at least $2^t$. The ratio can be exponential even when the graph is trivial to solve component by component. No such conclusion is claimed for optimized weights.

Finally, a pointwise permanent inequality cannot in general be read coefficient by coefficient. Even the positive semidefinite family
$$
 A(t)=\begin{pmatrix}1&1-t\\1-t&1\end{pmatrix},\qquad 0\le t\le1,
$$
has $\operatorname{per}A(t)-\det A(t)=2(1-t)^2$ with negative linear coefficient. Even on the whole nonnegative axis one may replace both diagonal entries by $1+t$ and obtain the same difference. Both eigenvalues are then nonnegative. Consequently a Marcus-type block comparison requires an additional coefficient argument for this application. The [block comparison](../LiebSubgroups/Strong.md) is not a hypothesis in the theorem above.
