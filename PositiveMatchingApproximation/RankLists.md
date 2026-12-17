# Exact permutation-list rates on the rank-two box

Use the nonnegative weighted list model of [Permutation lists](Lists.md), with fixed factor $K>1$ and pointwise randomized success at least $2/3$. On **all matrices of ordinary rank at most two** in $[e^{-h},e^h]^{n\times n}$, $0<h\le1$, the minimum lengths satisfy
$$
\begin{aligned}
\log L_{\rm det}&=n(h-\log\cosh h)+O_K(\log(n+1)),\\
\log L_{\rm rand}&=n(h\tanh h-\log\cosh h)+o(nh^2)\qquad(nh^2\to\infty).
\end{aligned}
$$
Both lower bounds use just the center and matrices $A_{ij}=e^{hs_i t_j}$ for signs $s_i,t_j$. On rank one a single permutation is exact. The randomized exponent is $h^2/2+O(h^4)$ near zero.

## A binary entropy bound

Suppose a positive joint probability table has rank at most two and every two-by-two odds ratio is at most $e^{4h}$ in either orientation. Its mutual information is at most $I(h)=h\tanh h-\log\cosh h$.

Indeed the conditional distributions given the row lie on a line segment since the row space has dimension at most two and their sums are one. If they coincide the information is zero. Otherwise use the two extreme observed rows as distributions of the column given a binary variable. Generate that variable from the row by the convex mixing weights. By data processing mutual information can only increase when the row is replaced by the binary variable. The resulting table satisfies the same odds bound since it uses two actual conditional rows. Now reverse the roles, repeating the argument on the conditional columns of the new table. This leaves a binary pair. The data processing step also follows directly from concavity of entropy under mixing.

Fix the two binary margins. After a possible flip the odds ratio is $e^{4u}$ with $0\le u\le h$. Starting at independence, vary the top-left probability $a$ keeping margins fixed. In table order let the other entries be $b,c,d$, with derivatives $-1,-1,1$ in $a$. The log odds $\log(ad/bc)$ increase continuously from zero to infinity on this path. Differentiating mutual information in $a$ gives the log odds. Consequently
$$
\frac{dI_{\rm pair}}{du}=\frac{16u}{1/a+1/b+1/c+1/d}\le u/\cosh^2 u .
$$
Indeed with $x=\sqrt{ad}$ and $y=\sqrt{bc}$ we have $x/y=e^{2u}$ and $x+y\le1/2$. The denominator is at least $2/x+2/y\ge16\cosh^2 u$. Integrate from zero. Uniform margins give equality.

## Deterministic lists

Scale $A$ by positive row and column multipliers to a doubly stochastic $B$ as in [Lists](Lists.md). This preserves rank, odds ratios and all ratios $Z_\pi/Y$ of a permutation product to the normalized permanent. Write $P,Q$ for extreme probability rows of $B$. Then
$$
Z_\pi/Y\le n^n\prod_j\max(P_j,Q_j)
\le(1+\operatorname{TV}(P,Q))^n\le(1+\tanh h)^n .
$$
Use van der Waerden and arithmetic-geometric mean. For the last inequality suppose $P\ne Q$. The likelihood ratio $P_j/Q_j$ lies in $[l,r]$ of mean one under $Q$, with $r/l\le e^{4h}$. The chord bound for the positive part above one gives total variation at most $(1-l)(r-1)/(r-l)$. At fixed $r/l=k$ this is maximized at $l=1/\sqrt k$, giving $(\sqrt k-1)/(\sqrt k+1)$.

Since $\log(1+\tanh h)=h-\log\cosh h$, multiplicative Chernoff applied to the normalized products gives the upper rate by a net. In log coordinates partition the box into cubes of side $\log K/(4n)$ and take one representative of rank at most two from each occupied cube. The log number of cubes is $O_K(n^2\log(n+1))$. Use factor $\sqrt K$ at representatives. Each log sum changes by at most $\log K/4$ within its cube.

For each listed permutation choose signs with $t_{\pi(i)}=s_i$ and $\lfloor n/2\rfloor$ plus signs on each side. Its product is $e^{nh}$. For fixed row signs, independent fair column signs give $\mathbb E Y=(\cosh h)^n$. Conditioning on the chosen column count costs at most $n+1$, since it is a mode. All matrices with these counts have the same permanent. Thus every weight is at most $K(n+1)(\cosh h)^n e^{-nh}$. They sum to at least $1/K$ at the center.

## Randomized lists

Use $F(s),G(s),B_s$ from the [uniform moment argument](Lists.md), where $B_s$ is the doubly stochastic scaling of $A^{\circ s}$. Entrywise powers need not preserve rank. We only use the binary entropy bound at $s=1$. Since $B_1/n$ has uniform margins, $G'(1)-G(1)$ equals $n$ times its mutual information and is at most $nI(h)$.

Let $D_s=\|B_s-B_1\|_1$ be the sum of absolute entry differences. Subtract the log scaling equations and pair with $B_s-B_1$. Row and column terms cancel. Pinsker's inequality applied in both directions to the tables divided by $n$ gives
$$
D_s^2/n\le\langle B_s-B_1,\log B_s-\log B_1\rangle
=(s-1)\langle B_s-B_1,\log A\rangle\le (s-1)h D_s
$$
for $1\le s\le2$. Thus $G'(s)-G'(1)\le n(s-1)h^2$. Integrating and using $0\le F-G=O(1+h\log n)=o(nh^2)$ gives for uniform permutation ratio $T=Z_\pi/Y$
$$
\log\mathbb E T^{1+\delta}\le n\delta I(h)+n\delta^2 h^2/2+o(nh^2)
$$
for fixed $0<\delta\le1$. For each $\epsilon>0$ choose $\delta<\epsilon$. The expected contribution above log threshold $n(I(h)+\epsilon h^2)$ tends uniformly to zero by the moment bound. Truncation in the analysis and Chebyshev below that threshold as in [Lists](Lists.md) show that $\lceil e^{n(I(h)+2\epsilon h^2)}\rceil$ plain samples suffice.

For the converse choose independent fair row and column signs. For any fixed permutation the matched sign products are independent fair signs. Thus $R_\pi=Z_\pi/(\cosh h)^n$ has mean one. Under tilting by $R_\pi$ they remain independent with mean $\tanh h$, giving mean log ratio $n I(h)$. With $b=n(I(h)-\epsilon h^2)$, Hoeffding under the tilt and Markov under the original law give
$$
\mathbb E[R_\pi\mathbf1_{\log R_\pi<b}]\le e^{-\epsilon^2nh^2/2},\qquad
\Pr(\log R_\pi\ge b)\le e^{-b}.
$$

We must ensure $V=Y/(\cosh h)^n$ stays appreciable. Put $\rho=\tanh h$. Expanding the product of the two normalized monomials for a pair of permutations gives one factor $1+\rho s_i t_j$ per edge, with parallel edges retained. Only even subgraphs survive the sign average. Each component is an alternating cycle with $2k$ edges contributing $1+\rho^{2k}$, including doubled edges. The half-lengths correspond to cycle lengths of a uniform relative permutation. Therefore
$$
\mathbb E V^2=[z^n]\exp\left(\sum_{k\ge1}(1+\rho^{2k})z^k/k\right)
=[z^n]\frac1{(1-z)(1-\rho^2z)}\le\cosh^2 h.
$$
The identity follows by counting permutations with $m_k$ cycles of each length, whose probability is $\prod_k(k^{m_k}m_k!)^{-1}$ when $\sum k m_k=n$. Since $\mathbb E V=1$, Cauchy–Schwarz gives $\Pr(V\ge1/2)\ge1/(4\cosh^2 1)$.

A fixed list of mass at most $K$ and length at most $e^{b-\epsilon nh^2}$ has probability $o(1)$ of normalized output at least $1/(2K)$ by the two tail bounds, summing high-event probabilities and using Markov for the weighted low terms. For a randomized list the mass exceeds $K$ with probability at most $1/3$ by the center guarantee, independently of $V$. Joint success with $V\ge1/2$ is at most $\Pr(V\ge1/2)/3+o(1)$, contradicting the pointwise guarantee. This proves the result. $\square$
