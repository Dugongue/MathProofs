# From pointwise random formulas to a single output division

Let $B>1$ be fixed and $0<\epsilon\le1/2$. Consider all the partial matching polynomials $P_k$ of [the coefficient theorem](AllSizes.md), including the permanent or hafnian at $k=n$.

**Theorem 3.** On the entire box $[1,B]^m$, there is a deterministic **nonuniform** circuit of size polynomial in $n$ and $1/\epsilon$ producing a relative-$\epsilon$ approximation to $P_k$ using binary addition, multiplication, nonnegative rational constants and **a single division at the output**. The same conclusion holds for
$$
\sum_{k=0}^n z^k P_k(x)
$$
simultaneously for all $z\ge0$, with one division for the whole sum. The numerator and denominator are polynomials with nonnegative coefficients. For $P_k$ they can be chosen homogeneous with degrees differing by exactly $k$.

There is also a distribution supported on polynomially many nonnegative circuits of polynomial size such that at any given input a uniformly chosen circuit is simultaneously accurate for every $P_k$ with probability at least $1-\epsilon$. For the permanent and hafnian alone one can use formulas of depth $O_B(\log(n+1)+\log(1/\epsilon))$.

## 1. A finite list uniform over the box

Set $\eta=\epsilon/32$. By independent averaging in Theorem 2 obtain a random circuit with simultaneous relative error $\eta/4$ at any specified input except with probability at most $\eta/4$. This uses $O((n+1)\eta^{-3})$ repetitions. The perfect-only version uses Theorem 1.

Place a grid in log coordinates on $[0,\log B]^m$ of mesh at most $\eta/(16n)$ in each coordinate, including both endpoints. Its cardinality $G$ is at most $(2+16n\log B/\eta)^m$. Draw $L$ independent circuits, where $L$ is a power of two and
$$
L=O(\eta^{-1}\log(2G))
$$
with a sufficiently large constant. At a fixed grid point the probability that more than an $\eta$ fraction of the list fails is at most $\exp(-c\eta L)$ for an absolute $c>0$. For example the exponential moment of the failure count at argument one is at most $\exp((e-1)\eta L/4)$. The union bound shows that a particular list works at every grid point.

For a general input take a neighboring grid point. Each positive homogeneous polynomial of degree $k$ with nonnegative coefficients changes by a factor between $e^{-\eta/16}$ and $e^{\eta/16}$, by the bound on every monomial. Both the estimate and the target have this property. Thus a fraction at least $1-\eta$ of the list gives all answers in $[(1-\eta)P_k,(1+\eta)P_k]$ at the input. The good indices may depend on the input. The chosen list is hardwired advice, with no uniform procedure for finding it asserted.

## 2. An order-statistic estimate using positive polynomials

For nonnegative values $y_1,\ldots,y_L$ write $e_j$ for their elementary symmetric polynomials and put $j=L/2$, taking $L\ge2$. Use the normalized ratio
$$
\mathcal R(y)=\frac{j e_j(y)}{(L-j+1)e_{j-1}(y)}.
$$
If at most $b\le\eta L$ values lie outside $[(1-\eta)P,(1+\eta)P]$ for some $P>0$, then
$$
(1-\eta)\frac{L-b-j+1}{L-j+1}
\le\frac{\mathcal R(y)}P\le
(1+\eta)\frac{j}{j-b}. \tag{1}
$$
Indeed at least $j$ values are positive. Sum the weight of each $(j-1)$-set times the sum of values outside that set. This gives $j e_j$, and there are at least $L-b-j+1$ good outside values. For the upper bound count only additions of good values. Each $j$-set is counted at least $j-b$ times, while each $(j-1)$-set can add at most $L-j+1$ good values. These two counts give (1) without any bound on the size of the outliers. With the chosen parameters the interval lies inside $[1-\epsilon,1+\epsilon]$.

Compute both elementary symmetric polynomials by the recurrence $e_i^{(t)}=e_i^{(t-1)}+y_t e_{i-1}^{(t-1)}$ with $e_0=1$ and unavailable coefficients zero. The $O(L^2)$ gates require no intermediate division. Applying this to the selected list for each $k$ gives $N_k/D_k$ with $D_k>0$ on the box. Since the estimates have degree $k$, the numerator degree is $jk$ and the denominator degree is $(j-1)k$.

For the simultaneous activity assertion use
$$
\frac{\displaystyle\sum_{k=0}^n z^k N_k\prod_{i\ne k}D_i}
{\displaystyle\prod_{i=0}^n D_i}.
$$
This still has polynomial size and a single output division. Relative error is preserved by addition with nonnegative weights. All constants used in the circuits are counts, reciprocals of positive integers or ratios of counts with polynomial bit length. The grid serves only in the existence proof. $\square$

## 3. Consequences and limitations

A second way to use the list is to select its median by comparisons. This version needs no division but has access to order operations. The ratio proof shows that even comparisons can be removed at the price of one final division.

The randomized circuits of the finite list use $O_B(\log(n+1)+\log(1/\epsilon))$ unbiased bits to select an index. Their mean need not approximate the target. The unpruned distribution in Theorems 1 and 2 has the exact mean. Replacing it by a small list preserves the required success probabilities and can lose control of the mean. This distinction is essential to the [lower bounds](Separation.md).

For background on how division changes subtraction-free computation, see [Fomin, Grigoriev and Koshevoy](https://arxiv.org/abs/1307.8425). The construction above is an approximation on a bounded positive box. It makes no exact rational representation claim for the permanent.
