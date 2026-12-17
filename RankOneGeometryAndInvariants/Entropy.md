# A weighted bound for pairs on Segre rulings

Use the [pair criterion](Segre.md). Let $S$ consist of $n>0$ distinct projective pure points in $d$ modes. Write $e_i$ for the number of unordered pairs differing only in coordinate $i$. Suppose each ruling in direction $i$ contains at most $r_i$ selected points, with integer $r_i\ge2$. Put $c_i=\log(r_i)/(r_i-1)$ using natural logarithms.

## Bound and equality

$$
\Delta=\log n-\frac{2}{n}\sum_i c_i e_i\ge0.
$$

Equality holds exactly for Cartesian products whose side in each direction has size $1$ or $r_i$. With a common cap $r$ the number of bad pairs thus satisfies

$$
b\ge\binom n2-\frac{n(r-1)}2\log_r n.
$$

For $n=64$ and $r=2$, at least **1,824 of 2,016** pairs are bad. A six-dimensional binary box attains equality. For $n=r+1$ the single-ruling argument gives the sharp bound $r-1$.

## Exact deficit formula

Take $X$ uniform on $S$. Let $K_i$ count points agreeing with $X$ outside coordinate $i$, and set $g_i(k)=\log k-c_i(k-1)$. For every ordering, let $P_i,F_i$ denote the tuples of coordinates before and after $i$. Then

$$
\Delta=\sum_i I(X_i;F_i\mid P_i)+\sum_i\mathbb E g_i(K_i).
$$

Here $H$ denotes entropy in nats and $I(A;B\mid C)=H(A\mid C)-H(A\mid B,C)$. Factor the joint probability into successive conditional probabilities and average its negative logarithm to get $\log n=\sum_i H(X_i\mid P_i)$. Given all other coordinates the point is uniform on its fiber, so $H(X_i\mid P_i,F_i)=\mathbb E\log K_i$. Counting ordered neighbors gives $\mathbb E(K_i-1)=2e_i/n$. Substitution proves the identity.

Strict concavity gives $g_i\ge0$ on the permitted interval with zeros only at its endpoints. Expanding conditional information gives an average of relative entropies of conditional joint laws against the corresponding products of marginals. Each relative entropy $D(p\Vert q)=\sum p\log(p/q)$ is nonnegative by $-\log t\ge1-t$ on the support of $p$, with equality only for identical laws. At zero deficit, putting each coordinate first shows that it is independent of the entire rest. Successive factorization gives the product law. Its support is the Cartesian product of the marginal supports, and the endpoint condition gives the claimed sizes. Conversely such boxes make both sums vanish.

## Near equality

For $r_i>2$ the fraction of points in direction-$i$ fibers of intermediate size is at most $\Delta/\min\{g_i(2),g_i(r_i-1)\}$ by concavity.

Independently resample each coordinate from its empirical marginal. The resulting law $Q$ satisfies

$$
Q(S)\ge\exp(-(d-1)\Delta).
$$

Indeed $D(\mathcal L(X)\Vert Q)=\sum_i I(X_i;P_i)$ by the chain rule. The first term vanishes. Each remaining term is bounded by the information between $X_i$ and all other coordinates by nonnegativity of conditional information, hence by $\Delta$ using the order starting with $i$. Finally the divergence equals $D(\mathcal L(X)\Vert Q(\cdot\mid S))-\log Q(S)$.

## Exact checks

| Grid sizes | Subsets with actual maximum $r\ge2$ | Equalities in the common-cap bound |
|---|---:|---:|
| 3 × 3 | 478 | 34 |
| 2 × 2 × 3 | 3,975 | 46 |
| 2 × 2 × 2 × 2 | 64,793 | 65 |

For each nonempty bit mask on the grid, group selected tuples by deletion of each coordinate in turn. Sum the binomial coefficients of the group sizes taken two at a time to obtain $e_i$. Take the largest group size across all directions for $r$. For $r\ge2$ the integer comparison $n^{n(r-1)}\ge r^{2\sum_i e_i}$ and the single-ruling bound both passed. Equality in the integer comparison agreed exactly with the test that the coordinate projection sizes belong to $\{1,r\}$ and multiply to $n$.
