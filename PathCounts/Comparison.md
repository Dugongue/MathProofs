# From scalar comparisons to exact integer restrictions

This gives a finite-power counterpart to the scalar test in [D. Ganz, A Finite Test for Universal Inequalities of Asymptotic Tensor Rank, Theorem 5.1](https://hexagonmath.org/pdf/2612.05887v1#page=19). The issue is to pass from real inequalities to actual direct summands, uniformly in the power. All logarithms in the proof are natural.

## A coefficient theorem

Let $A,B_1,\ldots,B_b$ be homogeneous polynomials of the same positive degree $d$ in $m$ variables with nonnegative integer coefficients. Discard zero right sides and suppose at least one remains. Define

* $S=X_1+\cdots+X_m$ and $D$ the affine dimension of the union of the right supports,
* $r=(D+1)\max_j|\mathrm{supp}(B_j)|$ and $M$ the largest right coefficient,
* $C_n=(n+1)^r3^r(3n)^{4r} M^{2r}$.

Then $A(x)\le\max_j B_j(x)$ on the nonnegative orthant **if and only if**, for every $n\ge\max(1,D)$, we have the coefficientwise inequality

$$
A^n\ \le_{\rm coeff}\ C_n S^{dD}
\sum_{\substack{\sum_j b_j=n-D,\ b_j\ge0\\
|\mathrm{supp}(b_\bullet)|\le D+1}}\prod_j B_j^{b_j}.
$$

Here the $b_j$ in the sum are integers. The number of summands is at most $(1+b(n+1))^{D+1}$ by listing the nonzero index-count pairs in order and padding with blanks. Evaluating at a positive point and taking $n$th roots proves the reverse implication by passage to the limit, followed by continuity.

### The exponent of one coefficient

Write $B_j=\sum_\alpha c_{j\alpha}X^\alpha$ over its positive entries. On the convex hull of all right exponents let $F(y)$ be the maximum, over probability arrays $p_{j\alpha}$ of mean exponent $y$, of

$$
\sum p_{j\alpha}\log c_{j\alpha}
+\sum_j p_j\log p_j-\sum p_{j\alpha}\log p_{j\alpha},
\quad p_j=\sum_\alpha p_{j\alpha}.
$$

Use $0\log0=0$. The objective is concave by the perspective formula for entropy (each row contributes its mass times the entropy of its conditional law, plus a linear term). Compactness gives upper semicontinuity of $F$. For any $w$ the supremum of $F(y)+w\cdot y$ is $\max_j\log B_j(e^w)$. Indeed in each row the optimal distribution is proportional to $c_{j\alpha}e^{w\cdot\alpha}$ by nonnegativity of relative entropy. Concentrate the total mass in a maximizing row. Consequently

$$
F(y)=\inf_w\{\max_j\log B_j(e^w)-w\cdot y\}.
$$

For the boundary case, separate the point $(y,F(y)+\epsilon)$ strictly from the closed convex hypograph. The separating normal has positive last coordinate since the hypograph contains $(y,F(y))$ and extends downwards. Normalize that coordinate to one and let $\epsilon$ decrease to zero.

Fix a positive coefficient $a=[X^k]A^n$. Then $a e^{w\cdot k}\le\max_j B_j(e^w)^n$. The point $y=k/n$ belongs to the right convex hull, since otherwise scaling a strictly separating $w$ contradicts this inequality. Thus $\log a\le nF(y)$. In a maximizing array, fix the nonzero rows' conditional laws and optimize only the row masses. This is a linear program with at most $D+1$ independent equality constraints, so some optimum uses at most $D+1$ rows. There are at most $r$ remaining coordinates.

### Rounding while preserving a nonnegative deficit

Scale the optimum by $n$ to obtain $t_i$, with $i$ ranging over the retained colored monomials. Thus $\sum t_i=n$ and $\sum t_i\alpha_i=k$. Intersect these two equalities with the box $\lfloor t_i\rfloor\le z_i\le\lceil t_i\rceil$ and take a vertex. At most $D+1$ entries are fractional, by the rank of the equalities. The sum of their fractional parts is an integer at most $D$. Floor the vertex and remove further units arbitrarily until the resulting nonnegative integers $l_i$ have sum $n-D$. Then

$$
k-\sum_i l_i\alpha_i\ge0,\qquad
\left|k-\sum_i l_i\alpha_i\right|_1=dD,\qquad
\sum_i|l_i-t_i|\le2r .
$$

The last estimate follows from the coordinatewise rounding error of at most one before further removals and $D\le r$. The deficit therefore occurs in $S^{dD}$ with coefficient at least one.

Let $G(t)$ be the same entropy expression as above on unnormalized arrays, so $G(t)=nF(y)$. On $[0,n]$ the function $x\log x$ with the portion below one replaced by zero is $(1+\log n)$-Lipschitz and differs from the original by at most $1/e$. The row totals also change by at most $2r$ in $\ell^1$. Consequently

$$
G(t)-G(l)\le 2r\log M+4r\log(en)+2r/e.
$$

In row $j$ put $b_j=\sum_{i\in j}l_i$. For $b_j>0$ the counts $l_i$ are a mode of the multinomial law with probabilities $l_i/b_j$. Moving a count from a surplus to a deficit increases the probability, as seen from the ratio of consecutive multinomial terms. Zero-probability outcomes can be discarded. There are at most $(n+1)^{|\mathrm{supp}(B_j)|}$ count vectors. Multiplying the mode bounds over used rows gives a contribution at least $\exp(G(l))/(n+1)^r$ in the indicated product of powers. Together with the deficit this proves the stated inequality since $e<3$ and $\exp(2/e)<3$. Each coefficient can use a different product in the same sum.

### Sharpness of the number of replaced factors

For $h=D+1$ take $A=hX_1\cdots X_h$ and $B=\sum_i X_i^h$. The scalar comparison is AM–GM. If $n\equiv h-1\bmod h$, each coordinate in the target exponent $(n,\ldots,n)$ requires a padding contribution at least $h-1$ modulo $h$. Even arbitrary homogeneous padding of degree $hD'$ multiplying $B^{n-D'}$ requires $D'\ge h-1$. This is sharp for the coefficientwise statement. It gives no lower bound for general linear tensor maps.

## Consequences for tensors

Use direct sum for addition and grouped tensor product for multiplication, with the same parties for every variable. Coefficientwise domination is an exact restriction from the right to the left. Expand distributively, select distinct copies of each required monomial, permute factors consistently at each party, and discard surplus coordinates. These maps use only zeros and ones and work over every commutative ring, including after reduction modulo any prime. The outer choice of the product and copy uses at most

$$
\lceil\log_2 C_n\rceil+
\lceil(D+1)\log_2(1+b(n+1))\rceil
$$

bits, in addition to the $dD$ individual $S$ factors and the internal direct sums. This quantity controls the outer label only.

For the weighted test of Ganz, take rational nonnegative weights cleared to integers, and $a$ left polynomials $P_i$ and right polynomials $Q_j$ of common degree. With independent rows of variables $X_i$ put

$$
A=\sum_{i=1}^a u_i P_i(X_i),\qquad
B_\tau=\sum_j v_j Q_j(X_{\tau(j)})
$$

for all maps from right indices to left rows. The scalar test of that theorem implies $A\le\max_\tau B_\tau$. Conversely choose for each left polynomial a maximizing row from the test array and apply the latter inequality to those rows with repetitions. This recovers the scalar test. The identically zero right case just requires an identically zero left side.

Thus, assuming the stated asymptotic-rank characterization, its rationally weighted comparisons admit the finite certificates above on independent rows. The coefficient theorem itself uses no spectral theorem. It supplies integer restrictions in a class where real comparisons suffice, with an explicit cost even when the lists vary. It does not identify different rows, bound the cost of decoding arbitrary local entries, or replace the geometric comparisons of [Cheraghchi and Lyu, §§8–10](https://hexagonmath.org/pdf/2612.12960v1).
