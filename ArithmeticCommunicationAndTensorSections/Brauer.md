# Exact communication across a cut of an algebra product

Here communication is measured in coordinates over a division algebra. This is a linear factorization model, distinct from the bit model in [Exchange](Exchange.md).

Let $A$ be a central simple rational algebra of degree $a$, and $D$ a central division algebra of degree $\delta$. Fix $m$ ordered inputs from $A$ and partition their positions between Alice and Bob. Write $c$ for the number of adjacent changes of owner. For a rational linear observation $h:A\to D$ with $h(1)\ne0$, compute

$$
 h(x_1\cdots x_m)=\sum_{\ell=1}^w U_\ell(x_{\rm A})V_\ell(x_{\rm B}).
$$

The local functions may be nonlinear. The product order shown is essential. We minimize the number of transmitted $D$ coordinates over the local functions and the observation. Alice sends the $U$ values and Bob multiplies on the right.

## All cuts

| First owner | Last owner | Minimum width |
|---|---|---|
| Alice | Bob | $a^c\,\operatorname{ind}(A^{\rm op}\otimes D)/\delta$ |
| Bob | Alice | $a^c\,\operatorname{ind}(A\otimes D)/\delta$ |
| Same | Same | $a^c$ |

For each fixed endpoint orientation one observation attains the optimum simultaneously for all interior partitions. Different orientations may need different observations.

### Proof

Take the matrix of values on tuples of rational basis elements on each side. Its right column rank over $D$ is the minimum width. Restriction to basis inputs proves necessity and multilinear extension with central coefficients gives sufficiency. Collapse every same-owner run to its product. This preserves the minimum since multiplication is local and every run value can be realized by filling all other positions in that run with 1.

Choose a rational basis $d_i$ of $D$. By nondegeneracy of reduced trace there are unique $C_i\in A$ with $h(x)=\sum_i\operatorname{Trd}(C_i x)d_i$. Pass to a common splitting field and replace each $D$ entry by a $\delta$ by $\delta$ block. This multiplies rank by $\delta$, by reducing a matrix over the division ring to an identity block before scalar extension. Change the basis on each run to matrix units in the split algebra of degree $a$.

The product of the units is zero unless neighboring indices match. Every crossing contributes a separate identity matrix of size $a$, up to independent permutations of the row and column indices. The remaining two indices are the start $u$ and end $v$ of the product $E_{uv}$. The output block is $\sum_i(C_i)_{vu}d_i$. With $u$ on Alice's side and $v$ on Bob's side, the endpoint matrix is the split realization of
$$
 C=\sum_i C_i^{\rm op}\otimes d_i\in A^{\rm op}\otimes D.
$$
In the other orientation it is the realization of $\sum_i C_i\otimes d_i$ in $A\otimes D$. When endpoints lie on the same side there are only $\delta$ rows or only $\delta$ columns after grouping the endpoint indices. Summing the diagonal endpoint blocks gives the invertible matrix of $h(1)$, proving rank exactly $\delta$ there.

In a central simple algebra of index $j$, split matrix ranks of rational elements are multiples of $j$ and the minimum nonzero rank is $j$. Indeed a rank-one matrix over the division factor becomes rank $j$ upon splitting. Such elements span the algebra, so some element of that rank survives the nonzero linear map $C\mapsto h(1)$. This proves the table and simultaneous attainment.

## Returning several observations

Suppose the first owner is Alice and the last Bob. Require $t$ rationally independent observations $h_\nu:A\to D$ with one common Alice message and separate right coefficients for Bob. Put $n=a\delta$, $j=\operatorname{ind}(A^{\rm op}\otimes D)$, and $1\le t\le n^2$. The optimal width is

$$
 \frac{a^c}{\delta}\,j\left\lceil\frac{t}{nj}\right\rceil .
$$

Indeed concatenate the output matrices horizontally. The endpoint rank $R$ is the dimension of the sum of the column spaces of the split $C_\nu$. The right ideal they generate has rational dimension $nR$ by splitting. In the division matrix presentation, $R$ is a multiple of $j$, and independence requires $nR\ge t$. Conversely take a right ideal of the smallest allowed dimension on which the partial trace is nonzero. Such an ideal exists by enlarging a minimal one containing a surviving element. Choose $t$ independent elements with nonzero values at 1, possible by avoiding proper subspaces over an infinite field. The stacked rank gives the stated optimum. Reverse the algebra for the other orientation.

In particular for scalar observations of a division algebra every nonzero linear observation costs as much as returning the full product when the endpoints are split. For $A=D$ of odd degree $a$ and just two letters, the forward minimum is 1 while the reversed minimum is $a$, since the class $2[D]$ still has order $a$.

## An arithmetic gap invisible to every completion

Set $D=\mathbb Q$. For opposite endpoints the minimum is $a^c\operatorname{ind}(A)$. Over a completion $\mathbb Q_v$ with scalar observations the same proof gives $a^c d_v$ with $d_v$ the local index. Thus

$$
 w_{\mathbb Q}=\operatorname{lcm}_v w_{\mathbb Q_v}.
$$

This uses the classical Brauer–Hasse–Noether theorem and equality of period and index over number fields, as in [Gille and Szamuely](https://www.math.ens.psl.eu/~benoist/refs/Gille-Szamuely.pdf). The observation may be chosen independently over each field. A **fixed** rational scalar observation has unchanged matrix rank under field extension.

For distinct primes $p_1,\ldots,p_l$, prescribe local invariants $1/p_i,-1/p_i$ at separate pairs of finite places and zero elsewhere. Reciprocity gives a Brauer class and its division representative has degree $a=\prod_i p_i$. Every completion admits width at most $a^c\max_i p_i$, but the rational minimum is $a^{c+1}$. The ratio is unbounded. A proposed rational protocol below this threshold would force an element of the central simple algebra with forbidden split rank. This is the arithmetic obstruction behind the communication bound.

For $k$ grouped copies, taking a new optimal scalar observation on $A^{\otimes k}$, the width is $a^{kc}d/\gcd(d,k)$ for opposite endpoints, $d=\operatorname{ind}(A)$. Local invariants multiply by $k$, so exactly the same least-common-multiple law holds at each power.