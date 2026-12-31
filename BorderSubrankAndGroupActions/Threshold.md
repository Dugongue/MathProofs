# A fourth-order criterion for threshold graphs

Let $G$ be a finite simple graph and let $W^-_G(X,T)$ be its alternating ask zeta function. We answer [Rossmann and Voll, Question 10.5](https://arxiv.org/pdf/1908.09589#page=110).

**Theorem.** The graph $G$ is threshold if and only if $W^-_G$ is a finite product of factors $(1-X^A T^B)^{\pm1}$ with $A\in\mathbb Z$ and $B$ a positive integer.

In fact, write $n=|V(G)|$, let $N_H(G)$ count vertex subsets inducing a copy of $H$, and define

$$
L_j(G)=[z^4 T^j]\log W^-_G(e^z,e^{-nz}T)\qquad(j\ge1).
$$

We will prove the identity

$$
L_2(G)-8L_1(G)=
-4N_{2K_2}(G)-2N_{P_4}(G)-4N_{C_4}(G).
\tag{1}
$$

The coefficient extraction is formal, with the logarithm expanded in $T$. The three graphs are two disjoint edges, the four-vertex path and the four-cycle. Their exclusion as induced subgraphs characterizes threshold graphs, as recalled by [Rossmann and Voll, §8.3](https://arxiv.org/pdf/1908.09589#page=95). The forward implication of the theorem is their [Theorem 8.18](https://arxiv.org/pdf/1908.09589#page=98). We use that implication below for graphs with very few edges.

## 1. Only small supports enter the fourth coefficient

Let $\mathcal O$ be a compact discrete valuation ring with uniformizer $\pi$ and residue field of size $q$, and set $R_k=\mathcal O/(\pi^k)$. By the [definition and uniformity theorem](https://arxiv.org/pdf/1908.09589#page=9), $[T^k]W^-_G(q,T)$ is the mean kernel size of the alternating matrix with independent uniform entries on the edges above the diagonal and zeros on nonedges. Therefore

$$
C_k(q)=[T^k]W^-_G(q,q^{-n}T)
$$

is the probability that this matrix kills an independent uniform $x\in R_k^n$. We have $C_0=1$.

Set $b_i=k-\min(k,v(x_i))$, taking $v(0)=\infty$, and $S=\{i:b_i>0\}$. A given label vector $b\in\{0,\ldots,k\}^n$ has probability

$$
p_b(q)=(1-q^{-1})^{|S|}q^{\sum_i b_i-nk}.
$$

The linear map from edge entries to the product of the matrix with $x$ is, up to signs, the transpose of

$$
y\longmapsto (x_i y_j-x_j y_i)_{ij\in E(G)}.
$$

A matrix and its transpose have the same image size over $R_k$ by Smith form. Write the image size as $q^{h_G(b)}$. This depends only on the labels. Indeed, we can take $x_i$ equal to $\pi^{k-b_i}$ times a unit, using any unit for a zero coordinate. Rescaling each $y_i$ by the same unit and each edge output by the corresponding product removes those units. Independence of the exponent from the ring also follows directly from minors. Lift all coordinates to these nonzero elements of $\mathcal O$. Over its fraction field the displayed matrix factors as the oriented incidence matrix multiplied on the left by the diagonal of $x_ix_j$ and on the right by the diagonal of $1/x_i$. Every square incidence minor is zero or $\pm1$, by expansion along rows with at most one nonzero entry, or by the zero row sums when all rows have two entries. Thus the valuations of nonzero minors are determined by $b,k$ alone. The minimum valuation of an $r$-minor is the sum of the first $r$ Smith valuations, since invertible operations preserve the ideals of minors. Reducing a Smith entry of valuation $a$ modulo $\pi^k$ contributes $\max(0,k-a)$ to the image exponent.

The conditional probability of a zero output is the reciprocal image size. Summing and subtracting the total probability one gives the Laurent polynomial identity

$$
C_k(X)=1+\sum_{b\ne0}p_b(X)\big(X^{-h_G(b)}-1\big).
\tag{2}
$$

It holds at every residue size and hence identically. At $X=e^z$ a summand with $s=|S|$ has order at least $s+1$. In particular we need only $s\le3$.

For any support the exponent splits as

$$
h_G(b)=h_{G[S]}(b|_S)+
\sum_{v\notin S}\max\big(\{b_i:i\in S,\ iv\in E(G)\}\cup\{0\}\big).
\tag{3}
$$

Indeed, the edges internal to $S$ use only $y_i$ for $i\in S$. For each outside vertex $v$ the crossing edges use just $y_v$, giving the indicated maximum, and all other outputs vanish.

For $s\le3$ the internal contribution is given by the following table. Put $M=\max_{i\in S} b_i$.

| Edges in $G[S]$ | Internal exponent |
|---|---|
| None | $0$ |
| A single edge $ij$ | $\max(b_i,b_j)$ |
| Two edges with common vertex $i$ | $b_i+M$ |
| A triangle | $2M$ |

For the two-edge path the smallest entry valuation is $k-M$ and the two-row minors are, up to sign, $x_i x_j$ for $j\in S$, including $j=i$. The second Smith valuation is therefore $k-b_i$. For the triangle the rank over the fraction field is two and there is a minor $x_j^2$ up to sign for each vertex $j$, giving both Smith valuations $k-M$. The single-edge case follows from the entries.

## 2. A constraint on finite binomial products

Expand

$$
C_k(e^z)=1+c_k z^2+d_k z^3+e_k z^4+O(z^5).
$$

If $m=|E(G)|$, singleton supports in (2) give

$$
c_k=-\sum_i \deg_G(i)\sum_{t=1}^k t=-m k(k+1).
$$

Also $e_k$ is polynomial in $k$ for $k\ge0$. To see this, fix $S$ with $1\le s\le3$ and the weak order of its positive labels. By (3) and the table, $h_G(b)$ is linear on these labels for that order. The coefficient of $z^4$ in each summand of (2) is therefore a polynomial in $k$ and the distinct positive label values. The sum over $1\le t_1<\cdots<t_\ell\le k$ is polynomial in $k$ by successive sums of powers, also when there are no available tuples. Summing over the finitely many supports and orders proves the assertion.

Multiply $\sum_{k\ge0} C_k(e^z)T^k$ by $1-T$ before taking its logarithm. This leaves all positive $z$ degrees in the logarithm unchanged. The constant in $z$ is now one and there is no linear term. Thus

$$
L_j=e_j-e_{j-1}
-\frac12\sum_{a=1}^{j-1}(c_a-c_{a-1})(c_{j-a}-c_{j-a-1}).
$$

In particular $L_j$ is polynomial in $j\ge1$ and

$$
L_2-8L_1=e_2-9e_1-2m^2.
\tag{4}
$$

If the claimed finite product exists, a factor $(1-X^A T^B)^\epsilon$ contributes

$$
-\epsilon\sum_{\ell\ge1}
\frac{e^{(A-nB)\ell z}T^{B\ell}}{\ell}
$$

to the normalized logarithm. For a prime $p$ greater than all the exponents $B$, only $B=1$ can contribute to $L_p$, and the fourth coefficient gives $L_p=p^3L_1$. Since $L_j$ is polynomial in $j$, this holds for every positive integer $j$ in place of $p$. Hence (4) vanishes. This argument allows arbitrary powers $T^B$ in the factors.

## 3. Locating the graph terms in (4)

Fix the vertex set and write $a_{ij}\in\{0,1\}$ for the edge indicators. Every function on graphs has a unique multilinear expansion in these variables, by inclusion-exclusion over edge subsets. Call the support of a monomial the set of endpoints of its edge variables.

In (2) a support $S$ of size $s$ gives terms containing powers $h_G(b)^j$ with $1\le j\le4-s$ at order four. Each factor of (3) in a product uses edges inside $S$ or edges from one outside vertex to $S$. Consequently every monomial in (4) has support of size at most four, including the term $-2m^2$.

Write $D(G)=L_2(G)-8L_1(G)$. Its multilinear coefficient on any edge set supported on at most three vertices is zero. Indeed, all graphs using only those edges, with the remaining vertices isolated, are threshold and hence give $D=0$ by the known forward implication and Section 2. The same argument applies to every edge set contained in a star.

For a monomial supported on four vertices to arise from (2), we must use $4-s$ factors of $h_G(b)$ and take a distinct outside vertex in each one. In particular, no internal edge can occur in those factors. When $s=1$ or $s=3$, all edges in such a monomial are incident with one common vertex, so its total coefficient has already been shown to vanish. Only $s=2$ can contribute a nonstar monomial. The term $-2m^2$ contributes $-4$ per pair of disjoint edges.

Fix $S=\{i,j\}$ with labels $t,u$ and write $v,w$ for the two outside vertices. Set $l=\min(t,u)$. The outside term for $v$ is

$$
H_v=t a_{iv}+u a_{jv}-l a_{iv}a_{jv}.
$$

The term for $w$ is defined in the same way. Since $p_b(e^z)$ has leading term $z^2$, the relevant cross term from $h_G(b)^2/2$ in (2) is precisely $H_v H_w$. For $e_2-9e_1$ the weights of the resulting edge sets are as follows, up to exchanging $t,u$.

| Edge pattern across the split | Weight at $(t,u)$ | Sum over $\{1,2\}^2$ | Sum minus nine times the value at $(1,1)$ |
|---|---|---|---|
| Two disjoint edges | $tu$ | $9$ | $0$ |
| Three edges forming a path | $-tl$ | $-8$ | $1$ |
| All four edges | $l^2$ | $7$ | $-2$ |

For example the four values of $tl$ are $1,1,2,4$ and those of $l^2$ are $1,1,1,4$. Each three-edge path or four-cycle has precisely two choices of $S$, the two sides of its bipartition. Thus in the ordinary edge-monomial expansion, $D$ has coefficient $-4$ on each matching of size two, $2$ on each three-edge path and $-4$ on each four-cycle, with all other coefficients zero.

Finally group monomials by their four endpoints. The contribution on those endpoints is $D$ of the graph induced there with all other vertices made isolated, since all smaller supports contribute zero. It vanishes when the induced graph is threshold. An induced $2K_2$ gives $-4$. An induced $P_4$ contains one matching and one path and gives $-4+2=-2$. An induced $C_4$ contains two matchings, four paths and one cycle and gives $-8+8-4=-4$. This proves (1). A finite product therefore excludes all three induced obstructions, proving the converse.
