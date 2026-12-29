# Matching entropy, a capacity bound and absolute permutation sums

We use the notation in [Cycles](Cycles.md) for the generalized permanent question [ProofAtlas 205](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). This route also applies to families of permutations without any closure property. It uses the self-product inequality from [Teng Zhang, *A solution to Chollet's permanent conjecture*, equation (1.6)](https://arxiv.org/pdf/2612.07595#page=2). The matching entropy lemma below is independent of the self-product inequality. [Cycles](Cycles.md) uses elementary cycle estimates. [Radial](Radial.md) adapts and proves the radial bounds from Section 3 of the preprint without assuming its main theorem.

## 1. Statement

Let $A$ be a Hermitian positive semidefinite correlation matrix of order $n$. For a nonnegative matrix $B$ define
$$
 \operatorname{cap}(B)=\inf_{u_i>0}\prod_i\frac{(Bu)_i}{u_i}.
$$
Define $B$ by $b_{ii}=1$ and $b_{ij}=2|a_{ij}|^4$ for $i\ne j$. Then
$$
                  \operatorname{per}(A)^8\ge\operatorname{cap}(B).       \tag{1}
$$
Moreover for a finite family $\mathcal F\subseteq S_n$ of distinct permutations, call a subset of the domain determining if different members have different restrictions to it. Suppose some probability distribution on determining sets includes each point with probability at most $1/8$. Then
$$
          \sum_{g\in\mathcal F}\prod_i b_{i,g(i)}^{1/8}
                \ \le\ \operatorname{per}(A).                          \tag{2}
$$
This dominates the absolute sum in Cycles, since the off-diagonal factors in (2) are $2^{1/8}|a_{ij}|^{1/2}\ge|a_{ij}|$. In particular for the ordinary absolute sum one may remove the correlation normalization by diagonal scaling.

## 2. An entropy bound on matchings

All logarithms are natural. Let $Q$ be any symmetric doubly stochastic matrix. Set
$$
 R=-\sum_{i,j}q_{ij}\log q_{ij},\quad
 m_i=1-q_{ii},\quad M=\sum_i m_i,\quad x_{ij}=q_{ij}/2\quad(i<j).
$$
Use $0\log 0=0$. There exists a distribution on undirected matchings with edge marginals $x_{ij}$ and Shannon entropy at least
$$
                         (R+M\log 2)/4 .                              \tag{3}
$$

Discard zero-weight edges. If there are none the assertion is immediate. Put $x_e=x_{ij}$ for $e=\{i,j\}$. For $0<t<1$ the vector $tx$ is interior to the convex hull of incidence vectors of matchings on these edges. Indeed greedily assign to each edge a subset of the unit interval of length $tx_e$ avoiding its previously assigned neighbors. The total length forbidden at $ij$ is at most
$$
 t(m_i+m_j)/2-2tx_{ij}\le t-2tx_{ij}.
$$
A uniform point of the interval realizes the required random matching. Strict slack permits small arbitrary perturbations to all the positive edge lengths.

Thus the maximum entropy law with these marginals assigns a matching $F$ probability proportional to $\prod_{e\in F}\lambda_e(t)$ with all activities positive. To see this, the interior gives a feasible full-support law by subtracting a small multiple of the uniform barycenter and renormalizing. An entropy maximizer must have full support by the infinite right derivative at zero. Lagrange multipliers now give the product formula. As a function of the log activities, the logarithm of the normalizing sum has Hessian equal to the covariance of the incidence vector, positive definite because the empty and one-edge matchings have positive probability. The mean equations thus give smooth log activities locally by the inverse function theorem. Differentiating entropy as log normalizer minus $\sum_e tx_e\log\lambda_e(t)$ gives
$$
                  h'(t)=-\sum_e x_e\log\lambda_e(t).
$$

Adding one edge bijects matchings leaving its endpoints free with matchings containing it. Hence
$$
 \lambda_{ij}(t)=\frac{tx_{ij}}{\Pr(i,j\text{ both free})}
      \le \frac{tx_{ij}}{1-t(m_i+m_j)/2}.
$$
In the logarithm of the denominator use concavity to lower bound by the average of $\log(1-tm_i)$ and $\log(1-tm_j)$. Integrating the derivative bound from zero to one yields
$$
 h(1)\ge\sum_e x_e(1-\log x_e)+\frac14\sum_i m_i I(m_i),\qquad
 I(m)=\int_0^1 \log(1-tm)\,dt .
$$
Here $h(1)$ denotes the maximum at the endpoint. Entropy tends to zero at zero as the law concentrates on the empty matching. At one use any convergent subsequence and continuity of entropy on the finite simplex. Since
$$
           m I(m)=-m-(1-m)\log(1-m)
$$
including at zero and one by continuity, substitution gives exactly (3).

## 3. From matchings to the permanent

Write $C=(|a_{ij}|^2)$. The self-product inequality gives $P(A)^2\ge P(C)$. Keeping only involutions in $P(C)$ leaves the matching partition sum with activities $|a_{ij}|^4$. For any $Q$ as above supported on positive entries of $B$, the log of this sum is at least the entropy of our matching plus the expected log weight. This is the finite log-sum inequality. Therefore
$$
 \begin{aligned}
  2\log P(A)&\ge (R+M\log 2)/4+4\sum_{i<j}x_{ij}\log |a_{ij}|,\\
  8\log P(A)&\ge R+\sum_{ij}q_{ij}\log b_{ij}.
 \end{aligned}
$$
Terms of zero probability are omitted in both lines.

For completeness there is a symmetric stochastic scaling $q_{ij}=u_i b_{ij} u_j$ with all $u_i>0$. Minimize
$$
         \frac12\sum_{ij}b_{ij}e^{s_i+s_j}-\sum_i s_i .
$$
It is coercive since it dominates the sum of the coercive functions $e^{2s_i}/2-s_i$, and the first-order equations give the scaling with $u_i=e^{s_i}$. For this $Q$ the last entropy expression is $-2\sum_i\log u_i=\sum_i\log((Bu)_i/u_i)$. This proves (1). In fact that scaling attains the infimum, since for any positive vector $v$ the rowwise log-sum inequality gives
$$
 \sum_i\log((Bv)_i/v_i)\ge R+\sum_{ij}q_{ij}\log b_{ij}
$$
using the column sums to cancel $\log v$.

## 4. Recovering permutations from restrictions

Use on $\mathcal F$ the probability law proportional to the weights in (2), assuming their sum $Z$ is positive. Write $X$ for the resulting permutation and $D$ for its doubly stochastic matrix of marginals. For each determining set $S$,
$$
              H(X)=H(X|_S)\le\sum_{i\in S}H(X(i)),
$$
where $X|_S$ denotes restriction. Average over the given distribution on sets. Then $8H(X)\le-\sum d_{ij}\log d_{ij}$. Consequently
$$
 8\log Z=8H(X)+\sum d_{ij}\log b_{ij}
                     \le\log\operatorname{cap}(B).
$$
The last step is the rowwise log-sum argument of Section 3, which needs no symmetry of $D$. This proves (2).

For a transitive group of degree $n$ with base size $b\le n/8$, take all translates of one such base with uniform multiplicity. This proves the assertion for any subfamily of the group. By [Halasi, Liebeck and Maróti, Corollary 1.3](https://arxiv.org/pdf/1802.06972#page=2) this applies to every primitive group of degree $n\ge200$ not containing the alternating group. It also permits arbitrary permutations of blocks in the following imprimitive action. Use equally sized blocks and a common within-block group with a random nonempty base of point probabilities at most $1/8$. Take the union of one such base in each block. The images reveal the destination of every block and determine the internal bijections. The point probabilities remain at most $1/8$ independently of the number of blocks.

## 5. A different criterion for coupled orbit actions

Suppose there are two disjoint invariant subsets $S,T$ each determining the permutation in $\mathcal F$. All remaining factors have modulus at most one, so Cauchy–Schwarz and injectivity on the subsets give
$$
 Z_{\mathcal F}(A)\le
    \sqrt{P(C[S])P(C[T])}
    \le P(A[S])P(A[T])\le P(A).
$$
Here $Z_{\mathcal F}$ uses the original absolute weights of [Cycles](Cycles.md). This time the determining sets may cover the domain in just two parts. More generally, give invariant determining sets nonnegative weights totaling two with total charge at each point at most one. With half the weights as probabilities, the geometric mean of the squared restriction weights dominates the full weight pointwise. Hölder and the self-product bound thus give
$$
 Z_{\mathcal F}(A)\le\prod_S P(A[S])^{w_S}.
$$
For this fractional statement we claim only the displayed bound. For two disjoint sets the final comparison follows directly by Lieb's block inequality.

In particular the absolute comparison holds on two disjoint copies of **any** faithful permutation representation with the same group element acting on both. No action of the full symmetric group on a single copy follows from this result.
