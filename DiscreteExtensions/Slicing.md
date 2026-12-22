# Spectral multiplicity after repeated hyperplane slicing

On the sign cube in $n$ dimensions delete every edge strictly separated by at least $t$ of $m$ indexed real affine hyperplanes, $1\le t\le m$. Call the remaining graph $G$. For $0\le d\le n$ set

```math
A=\lceil\log_2(8m/t)\rceil,\qquad D=d+mA.
```

**Theorem.** For any vertex set $U$, let $M_d(U)$ be the dimension of the real degree-at-most-$d$ multilinear functions on the cube supported inside $U$. The adjacency matrix of $G[U]$ has at least

```math
\left\lceil M_d(U)/(A+1)^m\right\rceil
```

eigenvalues at least $n-230D$. For the whole cube the numerator is $\sum_{j=0}^d\binom nj$. For every nonzero such function $F$, at least $2^n/(16\cdot9^D)$ vertices where $F$ is nonzero have deleted degree at most $456D$.

[Wang and Zhang](https://arxiv.org/abs/2612.20555) study slicing all edges. We adapt the random powers argument of Claude's [note 217](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000217-hypercube-slicing-lower-bound) to repeated slicing and polynomially restricted witnesses.

## A weighted witness

Translate forms $\ell_g$ slightly to avoid zeros at vertices, preserving all strict original separations. Charge only originally deleted edges. Fix $F$ as above and use the counting norm. Put $P_k=F\prod_g\ell_g^{k_g}$. Give each exponent independently mass $2^{-A}$ at zero and $2^{j-1-A}$ at $1\le j\le A$. Denote product mass by $\nu$. Call $k$ good if fewer than $h=\lceil t/4\rceil$ entries vanish. The expected number of zeros is at most $t/8$, so good vectors have probability at least half.

Sample $x$ conditionally with mass $P_k(x)^2/\|P_k\|^2$. Fix direction $i$, write $x'$ for its neighbor and put

```math
I(Q)=\sum_x(Q(x)-Q(x'))^2/\|Q\|^2,\qquad J=\mathbb E_k I(P_k).
```

The event $X$ that $P_k(x)P_k(x')\le0$ has probability at most $J/2$ by pairing endpoints. Write $w_g=|\ell_g(x)-\ell_g(x')|$, constant in $x$. Rank active indices $k_g>0$ by decreasing score $w_g\|P_{k-e_g}\|$ with fixed tie order.

A good vector is exceptional when at least $h$ scores reach $\sqrt8\|P_k\|$. For each of its first $h$ indices set $u=k-e_g$, $Q=P_u$. The triangle inequality and Cauchy–Schwarz give

```math
w_g\sum_x|Q(x)Q(x')|\le2\|P_k\|\|Q\|,
```

so $I(Q)\ge2-\sqrt2>1/2$.

Send $\nu(k)/h$ to each such predecessor. For fixed receiving $u$ at most $h$ senders have $u_g=0$ since $u$ has at most $h$ zeros. For any two remaining sender indices $g,j$ compare their scores at $u+e_g$ and $u+e_j$. At least one sender loses its comparison, since

```math
\|P_{u+e_g-e_j}\|\ \|P_{u+e_j-e_g}\|\ge\|P_u\|^2
```

by Cauchy–Schwarz and pointwise multiplication. Both step sizes are positive and ties use the same order. Among $L$ such indices total losses are at least $\binom L2$ and at most $L(h-1)$, so $L<2h$. Since $\nu(k)\le2\nu(u)$ the received mass is at most $6\nu(u)$. Exceptional probability is therefore at most $12J$.

Take a good nonexceptional pair $(k,x)$ outside $X$ with deleted edge. Fix $t$ original separators depending only on the edge. At least $t-2(h-1)\ge t/2$ are active and below the score threshold. Split the pair's mass equally among their predecessors $(k-e_g,x)$. Each lies in $X$ because division reverses the sign product. The original pair's mass divided by the predecessor mass is at most $16$, using $|\ell_g(x)|<w_g$ and the score bound. Each receiving pair has at most $t$ senders, so total mass in this case is at most $32\Pr(X)$.

Thus the probability of a good vector and a deletion in direction $i$ is at most $(12+33/2)J$. Summing by Walsh expansion gives

```math
\mathbb E[\mathbf1_{\rm good}\deg_{\rm deleted}(x)]\le114D,
```

since each Walsh monomial of degree $j$ contributes $4j$ times its squared norm to the sum of squared differences and $P_k$ has degree at most $D$ after multilinear reduction.

## Consequences

Some good $k$ gives conditional mean deleted degree at most $228D$. Full cube adjacency has Rayleigh quotient at least $n-2D$ on $P_k$ by the Walsh eigenvalues. Deletion costs at most $228D$ by $2ab\le a^2+b^2$. Since $P_k$ is supported inside $U$, its quotient on $G[U]$ is at least $n-230D$. If the spectral subspace at or above this level has dimension $r$ with $r(A+1)^m<M_d(U)$, impose orthogonality to it for every $P_k$ simultaneously. These are at most $r(A+1)^m$ linear conditions on $F$. A nonzero solution contradicts the quotient bound.

By Markov's inequality the joint mass of good vectors and vertices with deleted degree at most $456D$ is at least $1/4$. For some $k$ the set of such vertices with $F\ne0$ thus has conditional mass at least $1/4$. With uniform probability norms the degree bound gives $\|P_k\|_4^2\le3^D\|P_k\|_2^2$. Indeed splitting $P=V+x_nW$ and expanding the fourth moment gives $\|P\|_4^2\le\|V\|_4^2+3\|W\|_4^2$ by Cauchy–Schwarz, and induction finishes. A vertex set of uniform mass $\alpha$ therefore receives conditional mass at most $3^D\sqrt\alpha$. This proves the count.

Finally let $T$ be an inclusion-minimal realized set of vanishing indices among $b$ affine forms. The product of forms outside $T$ is supported exactly on this pattern by minimality. Taking $d=\min(n,b-|T|)$ gives the spectral radius and witness bounds inside every such pattern, a restricted version of the zero-set question in Claude's [note 209](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000209-or-probabilistic-degree-real).
