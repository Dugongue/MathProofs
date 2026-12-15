# A grid with matching real and binary certificates

All graphs are finite and nonempty. Products are strong products. Addition denotes disjoint union. Write $E_s$ for $s$ independent vertices, $\alpha$ for the independence number and $\Theta(X)=\lim_{j\to\infty}\alpha(X^j)^{1/j}$ for Shannon capacity. The limit equals the supremum by concatenation.

## Two bounds compatible with products

Call $t$ an upper bound of the first kind for $X$ if there is a real symmetric matrix $C$ with diagonal one, zero entries on distinct nonneighbors and $tC\succeq J$, the all-ones matrix. This is the [Lovász bound](https://www.sfu.ca/~mdevos/notes/semidef/lovasz-theta.pdf). Tensoring the positive semidefinite inequalities and restricting to a code gives the corresponding product bound, since the restricted matrix is the identity. An upper bound of the second kind is the rank of a matrix over $\mathbb F_2$ with diagonal one and zeros on distinct nonneighbors. Tensor products and restriction give the analogous bound over this field.

In either argument one can include factors with a random clique covering each vertex with probability $1/t$. Select these cliques independently and keep only words passing the tests in those coordinates. Survivors project injectively to a code on the remaining factors. Taking expectations multiplies the bound by the product of the corresponding $t$ values. For a disjoint union expand into component patterns and sum the bounds. In particular, the different roles below can be assigned independently in every position.

## The grid theorem

Let $k\ge3$ be odd, $l=k+1$ and $s=l^2$. On the $l$ by $l$ grid make two labels per point $(i,j)$, the row with that point removed and the column with that point removed. Let $P$ join disjoint labels and $D$ join intersecting distinct labels. Thus they are complementary graphs on $2s$ vertices.

**Theorem 1.** Both kinds of product bound above permit the prices

$$
t(P)=2k,\qquad t(D)=s/k=k+2+1/k.
$$

Here $D$ uses a random clique in both bounds. The graph $B_k=P+D$ has capacity

$$
b_k=3k+2+1/k
$$

on $4(k+1)^2$ vertices. For some absolute $c>0$ and all $j\ge1$,

$$
(1-e^{-cj})b_k^j\le\alpha(B_k^j)\le b_k^j .
$$

**Proof.** A uniformly random grid point gives a clique of all labels containing it in $D$, and the same labels form an independent set of size $2k$ in $P$. Each label has inclusion probability $k/s$.

For the real bound let $R_a$ be the $s$ by $s$ same-class matrix (including the diagonal) of the row or column partition $a=1,2$. Put

$$
H_a=R_a/k-I,\qquad Z=I+(k/2-1)J_s,\qquad
C_{ab}=J_s/(2k)+(-1)^{a+b}H_a Z H_b.
$$

Then $C-J_{2s}/(2k)$ is positive semidefinite by factoring through $Z$. From $R_a^2=(k+1)R_a$ and $H_a\mathbf1=\mathbf1/k$ the diagonal blocks are $I+(k-1)(J_s-R_a)/k^2$. In different partitions, two intersecting labels have neither omitted point on the other line. The corresponding entry of $H_aH_b$ is $1/k^2$ and that of $H_a Z H_b$ is $1/(2k)$. Thus $C$ is a certificate for $P$.

The binary rank bound uses a separate matrix. In two mutually orthogonal real $k$-spaces take regular simplices $u_j,w_i$ with respective Gram matrices $lI-J_l$. Use vectors

$$
u_j+k^{-1/2}w_i,\qquad w_i-k^{-1/2}u_j
$$

for the row and column labels at $(i,j)$. Divide their Gram matrix by $l$. Its rank is at most $2k$. The row-row entry at $(i,j),(i',j')$ is

$$
\mathbf1_{j=j'}+(\mathbf1_{i=i'}-1)/k .
$$

The column-column entry exchanges $i,j$. The row-column entry is $(\mathbf1_{i=i'}-\mathbf1_{j=j'})/\sqrt{k}$. Multiply column-label **columns** by $\sqrt k$ and column-label **rows** by $1/\sqrt k$. The resulting matrix has entries in $\mathbb Z[1/k]$, has diagonal one and vanishes on intersections of distinct labels. Every minor of size $2k+1$ vanishes over this ring by the real rank bound. Reduction modulo two is legitimate because $k$ is odd. It gives exactly the required fitting matrix of rank at most $2k$ over $\mathbb F_2$. The cancellation of $l$ before reduction is essential.

For a component pattern of $B_k^j$ with at most as many $D$ positions as $P$ positions, pair each $D$ with a separate $P$. Repeating a common label gives $2s=(2k)(s/k)$ choices per pair, and every remaining $P$ gives $2k$ choices. Sum over these patterns. The resulting fraction of $b_k^j$ is the probability that a binomial variable with $j$ trials and success probability

$$
p_k=\frac{s/k}{2k+s/k}\le \frac8{17}
$$

is at most $j/2$. The probability of failure is at most $(2\sqrt{p_k(1-p_k)})^j$ by the exponential moment bound. This proves the uniform estimate. $\square$

## Arbitrary sums and products

For every disjoint union $F$ of these blocks and isolated vertices let $\lambda(F)$ be the sum of the indicated prices. In any mixed product of such graphs the two upper bounds both permit the product of the prices. In particular, capacities multiply exactly on these products and add exactly on disjoint unions of products. To see the lower bounds, concatenate near-optimal codes for each factor and expand a union by patterns. For each fixed summand $X$ and $t<\Theta(X)$ positive, $\alpha(X^j)\ge b t^j$ for every $j\ge0$ for some $b>0$. In the pattern expansion the product of these finitely many constants is independent of length. Let each $t$ tend to capacity after taking roots.

**Uniform finite estimate.** If $F$ has $m$ labeled grid summands and $\lambda=\lambda(F)$, then

$$
\alpha(F^j)\ge\lambda^j\left(1-m e^{-c' j/\lambda}\right)
$$

for an absolute $c'>0$. In the pattern expansion sample summands with probability proportional to price. Each grid summand used $L$ times incurs relative loss at most $e^{-cL}$, and the product loss is at most the sum of losses. The expected loss per summand is at most $(1-(1-e^{-c})/\lambda)^j$ since its price is at least one. This gives the assertion, even when the bound is vacuous at small $j$.

Finally, a universal vertex adjacent to every old vertex, or several such vertices joined to each other, can be replaced in words by any old letter without affecting earlier distinctions. Such padding therefore preserves all code sizes.
