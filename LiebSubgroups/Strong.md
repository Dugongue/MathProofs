# Strong modulus Marcus inequalities for all block counts in large block size

Let $A$ be a complex Hermitian positive semidefinite matrix with $m$ principal blocks of size $d$. Write $P=\operatorname{per}$.

**Theorem.** There is an absolute integer $d_*$ such that for every $d\ge d_*$, every $m$ and every such $A$,
$$
 P\left(\left[\max\{|P(A_{ij})|,|\det A_{ij}|\}\right]_{i,j=1}^m\right)
                         \le P(A).                               \tag{1}
$$
In particular the absolute block-permanent inequality holds without any restriction on rank, on the conditioning of the principal blocks or on the growth of $m$ relative to $d$. For (1) one may take $d_*=10^6$ by Section 5. The extension to general tall types below has an unspecified threshold. This leaves open the general problem for smaller block sizes.

The proof combines [the pair estimates](Blocks.md), [the two weighted graphs](Density.md), [the derivative and logarithmic estimates](Amplification.md) and [the near-sign argument](Wreath.md). In particular the spectral hypothesis in [Density](Density.md) will be dispensed with. That note develops the weighted graph argument separately for use here.

There is a stronger character version. For $K=S_d$ and an irreducible representation $\tau$ of degree $r$, write
$$
 L^\tau_{ij}=\frac1r\sum_{k\in S_d}\tau(k^{-1})
                  \prod_{a=1}^d A_{(i,a),(j,k(a))}.
$$
In (1) one may also include in the maximum the trace norms $\|L^\tau_{ij}\|_1$ for **all** types whose Young diagrams have height at least $d-d/(10^5\log d)$. The sign type gives the determinant. The trivial type gives the permanent and will be treated separately from these tall diagrams.

## 1. Uniform pair information

We use unit Gram vectors $v_{ia}$, since positive diagonal scaling is homogeneous on both sides and zero vectors are immediate. Use $P_i,f_i,\rho_i,\Pi_i,F$ as in [Blocks](Blocks.md). Set $S=\log F([m])$. Let $W$ be the matrix of the enlarged maxima divided entrywise by $\sqrt{P_iP_j}$. It has diagonal one and entries $w_{ij}\in[0,1]$ for all sufficiently large $d$. Indeed $L^\tau_{ij}=X_i^*X_j$ as in [Wreath, Section 2](Wreath.md), so its trace norm is at most the geometric mean of the two diagonal traces. The latter are at most $P_i,P_j$ by [the large-order ordinary comparison](Characters.md). The trivial type attains equality on the diagonal. Also $W$ is symmetric. We need $P(W)\le e^S$.

For $i\ne j$ put
$$
 \begin{aligned}
 R_i&=d^{-1}\sum_a v_{ia}v_{ia}^*, &
 b_{ij}&=\operatorname{Tr}(R_iR_j),\\
 c_{ij}&=\operatorname{Tr}(\rho_i\rho_j), &
 h_{ij}&=w_{ij}^{2/d}.
 \end{aligned}
$$
Set the three edge weights to zero on the diagonal. Then
$$
 h_{ij}\le d^4 b_{ij},\qquad
 w_{ij}^2\le \frac{d!}{P_i}\prod_a\|\Pi_j v_{ia}\|^2.           \tag{2}
$$
For the first inequality use $P_i\ge1$, $\|\tau(k^{-1})\|_1=r$ and
$\max_{a,a'}|\langle v_{ia},v_{ja'}\rangle|\le d\sqrt{b_{ij}}$. This gives $w_{ij}\le d!(d\sqrt{b_{ij}})^d$.
 For the second, project every vector of block $i$ onto the span of block $j$. The cross operators do not change. Apply the same trace-norm estimate on the modified lists, whose first diagonal permanent is at most $d!\prod_a\|\Pi_j v_{ia}\|^2$ by termwise Cauchy–Schwarz.

We will use two further inequalities for all sufficiently large $d$:
$$
 \begin{split}
 F(\{i,j\})&\ge 1+e^{d/20}w_{ij}^2,                             \tag{3}\\
 c_{ij}&\ge e^{-d/1000}w_{ij}^{6/d}
          \quad\text{if a tall type attains the maximum}.      \tag{4}
 \end{split}
$$
For a maximizing trivial type, (3) is the bound with $2^d-1$ in [Blocks, Section 7](Blocks.md). For a tall type, denote its height by $p=d-t$, put $l=p-2t$, $J=d!/p!$ and
$$
 \omega=[d^{-8t-2tp}(2p)^{-6p}]^{1/l}.
$$
Then $\log J\le d/10^5$, $l\ge 2d/3$ for large $d$ and $\log\omega\ge-d/10000$ eventually, by substitution of $t\le d/(10^5\log d)$. In [Wreath, Sections 3–5](Wreath.md) the base $27e^{-2-2\gamma}$ has logarithm greater than $0.08$. Hence the coefficient $r\beta/J^2$ in its (6) is at least $e^{d/20}$ for large $d$, proving (3).

For (4), let $\delta$ be the largest squared modulus of a $p$-rowed cross minor divided by $P_iP_j$. The sign-line estimate in [Wreath, Section 5](Wreath.md) before substituting the permanent bound gives $w_{ij}\le J\sqrt{\delta/r}$. In Section 4 of that note the rank perturbation estimate bounds the normalized **first exchange itself** from below by $\omega\delta^{2/l}$, since the lower bound on $\mu_{2t+1}$ applies to $\|Z_X^*Z_Y\|_{\rm HS}^2/(P_iP_j)$. This first exchange equals $d^2 c_{ij}$. Thus
$$
        c_{ij}\ge d^{-2}\omega J^{-4/l} w_{ij}^{4/l},
$$
which implies (4), including when the maximum is zero.

## 2. A weighted graph on the original vectors

Use the core numbers $\lambda_i$ of $b$ and $\mu_i$ of $h$, as defined in [Density, Section 1](Density.md). Here the normalization on the first graph changes. Put
$$
  L_i=\max(1,\lambda_i/(e^2d)),\qquad
  M_i=\max(1,\mu_i/(e^2d)).
$$
Then
$$
                \sum_i\log L_i\le S,\qquad d\sum_i\log M_i\le S. \tag{5}
$$
The second proof in Section 1 of that note applies verbatim by (2). For the first, on $I=\{i:L_i>1\}$ select one original vector uniformly and independently from each block. Split off the selected list and keep all remaining vectors in their separate blocks. Lieb's block inequality and the fact that multiplying a homogeneous polynomial of degree $d-1$ by a unit linear form increases squared Fischer norm by at most $d$ give
$$
         e^S\ge F(I)\ge d^{-|I|}
                       \mathbb E_g\prod_{i\in I} g^*R_i g .
$$
Here $g$ is standard complex Gaussian. As in [Density](Density.md), covariance $1+\sum_{i\in I} R_i$ gives the first bound in (5).

The Hilbert–Schmidt estimate of [Density, Section 2](Density.md) gives
$$
                 \sup_i\sum_{j\ne i}\frac{b_{ij}^3}{(L_iL_j)^{3/5}}
                        \le C d                                      \tag{6}
$$
for an absolute $C$. Indeed use $R_i$ in place of $\rho_i$. The count in the band $2^k\le L_j<2^{k+1}$ at threshold $s$ is now at most a constant times $d\min(2^k,L_i)/s^2$ and the rest is unchanged.

Take the greedy matching charges $y_i$ of [Density, Section 3](Density.md). As before
$$
 \sum_i y_i\le S,\quad Y_{ij}:=y_i+y_j\ge\tfrac12\log F(\{i,j\})
 \ge\max\{c_{ij}/4,\ \tfrac12\log(1+e^{d/20} w_{ij}^2)\}.        \tag{7}
$$
Set $z_i=\frac35\log L_i+\log M_i+\frac15 y_i$ and $V_{ij}=w_{ij}e^{-(z_i+z_j)/2}$ off the diagonal, $V_{ii}=0$. Then
$$
 w_{ij} e^{-Y_{ij}/10}
     \le e^{-d/400} w_{ij}^{9/10}
     \le e^{-d/400}d^8\sqrt{h_{ij}}\,b_{ij}^2 .                    \tag{8}
$$
The last step uses $w_{ij}^{9/10}\le w_{ij}^{5/d}$ and (2). Orient $h$ by successively removing a vertex of minimum weighted degree. As in the operator bound of [Density](Density.md), each outgoing sum of $h_{ij}/M_i$ is at most $e^2d$ and (6) bounds each incoming sum of $b_{ij}^4/(L_iL_j)^{3/5}$ by $Cd$.
 Cauchy–Schwarz on directed edges gives
$$
                    \|V\|\le 2e\sqrt C\,d^9 e^{-d/400}.          \tag{9}
$$

## 3. Bounding the sum of squared entries

We claim
$$
                         \|V\|_{\rm HS}^2=o(1)S                  \tag{10}
$$
as $d\to\infty$, uniformly in $m,A$. The uniformity matters even when $S$ is arbitrarily small.

**Tall types.** Choose one maximizing type for each unordered pair. For a tall type, squaring the first step of (8), using (4) and $h_{ij}^3\le d^{12} b_{ij}^3$, gives
$$
      V_{ij}^2\le
          d^{12}e^{-d/250}\,
             \frac{c_{ij} b_{ij}^3}{(L_i L_j)^{3/5}} .
$$
Indeed $w_{ij}^{9/5}\le w_{ij}^{12/d}$ for large $d$. These terms sum to $o(1)S$ by $c_{ij}\le4Y_{ij}$, (6) and (7).

**Vertices of high core number.** At most $S/\log2$ vertices have $L_i\ge2$ by (5). Each row has squared norm at most $\|V\|^2$. Thus all pairs touching these vertices cost $o(1)S$ by (9), counting both orders.

**Large derivative-space overlaps.** Now suppose the trivial type attains the maximum and $L_i,L_j<2$. Let $Q_i$ project onto the span of symmetric products obtained by omitting one vector in block $i$, and write $D_i$ for the sum of the $d-1$ one-slot partial traces of $Q_i$. Thus $\operatorname{Tr}D_i\le d^2$. By [the derivative-space estimate](Amplification.md),
$$
 w_{ij}^2\le c_{ij}\operatorname{Tr}(Q_iQ_j),\qquad
 \operatorname{Tr}(Q_iQ_j)\le1+\operatorname{Tr}(D_iR_j).
$$
For each fixed $i$ the set $J$ of these neighbors with $\operatorname{Tr}(Q_iQ_j)>2$ has size at most $d^4(1+4e^2d)$. Indeed
$$
 |J|^2\le\left(\operatorname{Tr}\left(D_i\sum_{j\in J}R_j\right)\right)^2
   \le d^4\left\|\sum_{j\in J}R_j\right\|_{\rm HS}^2
   \le d^4(1+4e^2d)|J|.
$$
In the middle expression the trace is of the product. The last bound uses $\lambda_j<2e^2d$ and the orientation by minimum weighted degree in the $b$ graph. For $Y_{ij}\le1$, (7) gives
$V_{ij}^2\le w_{ij}^2\le (e^2-1)e^{-d/20}Y_{ij}$.
For $Y_{ij}>1$ use $V_{ij}^2\le e^{-d/200}Y_{ij}$ by (8). The polynomial degree bound and (7) show that these entries also cost $o(1)S$.

**Small derivative-space overlaps.** The remaining pairs have $V_{ij}^2\le2c_{ij}$. Put $a_{ij}=V_{ij}^2/c_{ij}$ on these pairs when $c_{ij}>0$ and zero elsewhere. Then $0\le a_{ij}\le2$ and
$$
                    \sum_j a_{ij}c_{ij}\le\|V\|^2\le1
$$
for all sufficiently large $d$. The logarithmic amplification bound of [Amplification](Amplification.md) yields
$$
                 \sum_{i\ne j} a_{ij}c_{ij}\le C' S/\log d
$$
with an absolute constant $C'$. This proves (10).

## 4. Conclusion and subgroup applications

For sufficiently large $d$, (9) is at most $1/2$. Using the cycle expansion of [Density, Section 3](Density.md), followed by (5), (7) and (10), gives
$$
 \log P(W)\le\sum_i z_i+\log P(1+V)
     \le (4/5+1/d)S+\|V\|_{\rm HS}^2\le S ,
$$
where $1$ inside the permanent denotes the identity matrix. This proves the theorem, including at $S=0$.

**Wreath products.** For arbitrary $Q\le S_m$, the character bound now holds on $S_d\wr Q$ for every irreducible whose restriction to $S_d^m$ contains a tensor product of the allowed types, in any combination. Indeed, in the stabilizer of a coloring by types, the cycle formula of [Wreath, Sections 1 and 2](Wreath.md) bounds the contribution at a given permutation by a product of trace norms since the outer character ratio has modulus at most one. Summing is bounded by the permanent of the enlarged maxima. Average over translates as there. In particular the entire comparison for characters inflated from $Q$ follows just from the trivial inner type.

**Coupled parities.** Suppose
$$
                  A_d^m\le H\le S_d\wr S_m
$$
with $A_d$ here the alternating group. Dominance holds for every character of $H$ trivial on $A_d^m$, even for a nonsplit action on the blocks. To see this, write the image modulo $A_d^m$ in $\mathbb F_2^m\rtimes S_m$ using signs attached to the destination blocks. For each allowed block permutation $\pi$ the possible sign vectors form a coset of a subgroup of $\mathbb F_2^m$.

For destination $j$ and source $i=\pi^{-1}(j)$ the sum of monomials of internal parity $s_j$ is
$$
        \big(P(A_{ij})+(-1)^{s_j}\det A_{ij}\big)/2 .
$$
On the allowed coset the normalized character is a linear combination of characters of the sign subgroup translated to that coset, with sum of absolute coefficients at most one. Indeed decompose the representation under that subgroup into orthogonal character spaces. The coefficient for each space is the trace of the corresponding diagonal compression of the unitary lift of $\pi$, divided by the total dimension. Its modulus is at most the dimension fraction.

For one such term, extend the character of the subgroup to the full sign space. Up to a constant phase the required sum is the average over all binary vectors of the product of the displayed numerators, times that sign character and the coset indicator. The latter is the average of the characters trivial on the subgroup with the appropriate translating phases. The full average against each resulting character selects a single product of permanents and determinants. Its modulus is bounded by the product of the corresponding maxima in (1). This bounds the sum at $\pi$ and summing over $\pi$ proves the assertion.

Neither application controls every irreducible representation on the base group. In particular this proof does not establish Lieb's conjecture for all subgroups.

## 5. An explicit range for the permanent and determinant

For (1) alone one can take $d_*=10^6$. This coarse value is meant to make the uniformity effective. We give the details to separate it from the asymptotic ordinary-immanant input for general tall types.

Use just the trivial and sign types. The local comparisons then follow from Hadamard's inequality and the block lower bound. In (3) and (4) for the sign type use $t=0$, $J=1$, $\omega=(2d)^{-6}$ and $l=d$. For $d\ge10^6$,
$$
               \log(2d)\le d/60000 .
$$
Indeed the ratio decreases, and $\log(2\cdot10^6)<15$ by $e>27/10$ from the exponential series. In particular $\omega\ge e^{-d/10000}$. Both terms defining $\beta$ in [Wreath](Wreath.md) have logarithm at least $d/20$, since $\log(27e^{-2-2\gamma})>0.08$. Also $d^{-2}\omega\ge e^{-d/1000}$. Thus (3) and (4) apply throughout the explicit range.

In (6) we may take $C=10^4$. The all-neighbor count at threshold $s$ is at most $128dL_i/s^2$, and the count in band $k$ is at most $33d\,2^k/s^2$. Integrating gives $384d\min(2^k,L_i)$ as a bound on the sum of cubes in that band. After weighting by $2^{-3k/5}$, the geometric series on the two sides of $2^k=L_i$ sum to at most $10 L_i^{2/5}$ times $384d$.

Consequently the bound in (9) is less than $e^{-d/500}$, so the weighted row sums for the last case in Section 3 are at most $1/d$. The first three contributions to $\|V\|_{\rm HS}^2$ there are bounded respectively by
$$
      8C d^{13}e^{-d/250}S,\quad
      (2/\log2)e^{-d/250}S,\quad
      2(e^2-1)d^4(1+4e^2d)e^{-d/200}S.
$$
Each is at most $S/100$ by $\log(2d)\le d/60000$. The sparse-row estimate of [Amplification, Section 6](Amplification.md) bounds the remaining ordered sum by $512S/d<S/100$. Hence the coefficient $4/5+1/d$ in Section 4 plus these four losses is less than one. This proves the explicit range for (1), including its application to coupled parities.
