# A single-exponential parity algorithm

All sums of Boolean values in this chapter are in $\mathbb F_2$.

**Theorem 1.** Let an indicator on $n$ bits be
$$
 I(x)=\prod_{i=1}^g\big(P_i(A_{i1}(x),\ldots,A_{ir_i}(x))+C_i(x)\big)
                  \prod_{\nu=1}^c L_\nu(x),\qquad r_i\ge2 .
$$
Here $A_{ij},C_i,L_\nu$ are affine and the $P_i$ are arbitrary Boolean functions given by truth tables or explicit squarefree monomial lists. Define $e=\sum_i r_i+c-n$. With $N$ the explicit description length including variables and slots, the parity $\sum_x I(x)$ is deterministically computable in time
$$
                  2^{O(\max(0,e))}\operatorname{poly}(N).
$$
The same bound computes all first moments $\sum_x x I(x)$. Neither uniqueness nor sparsity of solutions is required.

The earlier [affine-product expansion](../RankOnePopulationsAndUniqueMaxima/Moments.md) for binary products enumerated subsets of size at most $e$ for parity. The new bound gives polynomial time for $e=O(\log N)$, including unbounded fan-in with the stated input representation. For broader background see [Dinur on multiple parity counting](https://arxiv.org/abs/2005.04800).

## 1. Separating dependencies

Solve all $L_\nu=1$, returning zero for inconsistency. Use free coordinates, update $n$ to the remaining dimension, put $c=0$ and recompute $e$. This cannot increase $e$. Write $m=\sum_i r_i$. Send $x$ to the list $y=(A_{ij}(x))$ of $m$ slots. If the linear part has kernel dimension $k$, affine elimination gives a bijection
$$
        x\ \longleftrightarrow\ (y,u),\qquad
           H_1(y)=\cdots=H_h(y)=1,\quad u\in\mathbb F_2^k,\quad
                       h=m-n+k=e+k.
$$
The $H_j$ are affine. Each $C_i$ becomes affine in $(y,u)$, extended by any affine formula off the image.

A Boolean polynomial on $n$ bits has parity sum equal to the coefficient of the full squarefree monomial. Every proper monomial sums to zero. If $k>e$ the answer is zero. Indeed expand each parenthesis by choosing either $P_i$ or $C_i$ in the original free variables. With $s$ affine alternatives the degree is at most $m-s$. An odd contribution requires $s\le e$. It also requires $s\ge k$ since otherwise the selected affine alternatives have a common nonzero direction in the hidden kernel on which the whole term is translation invariant. This handles negative excess too.

Call $i$ exceptional if $P_i$ lacks the full monomial on its slots. Its whole factor then has degree at most $r_i-1$. If more than $e$ indices are exceptional the answer is again zero. A truth table can be converted to its squarefree expansion in polynomial time in the table length by subset summation. Henceforth $h\le 2e$ and there are at most $e$ exceptional indices.

## 2. Square-zero variables

Introduce commuting marks $z_1,\ldots,z_g,t_1,\ldots,t_h$, each of square zero. Write $[z_*t_*]$ for the coefficient of their product in the quotient ring. The answer is
$$
 [z_*t_*]\sum_{y,u}\prod_i(1+z_i P_i(y_i))
               \prod_i(1+z_i C_i(y,u))\prod_j(1+t_j H_j(y)).       \tag{1}
$$
The sum is unrestricted. Extracting each mark selects the associated sum of terms, enforcing all image equations and original tests.

For a mark $\xi$ one has $1+\xi(a+b)=(1+\xi a)(1+\xi b)$. Apply this to the last two products in (1). Their product becomes
$$
             E_0\prod_{i,j} E_{ij}^{y_{ij}}\prod_{\ell} G_\ell^{u_\ell}.
$$
Each $E$ or $G$ is a product of factors $1+\xi$ from the relevant affine coefficient, with $E_0$ using the constants. All have constant term one and square one. Each $u_\ell$ sums out to $1+G_\ell$.

Write $\mathcal P_i$ for the monomial supports of $P_i$. Put
$$
    F_i=\prod_j(1+E_{ij}),\qquad
    D_i=\sum_{J\in\mathcal P_i}\prod_{j\notin J}(1+E_{ij}).
$$
Summing the bits in block $i$ gives
$$
 \sum_{y_i}(1+z_iP_i(y_i))\prod_j E_{ij}^{y_{ij}}
              =\left(\prod_j E_{ij}\right)(F_i+z_iD_i).             \tag{2}
$$
For a monomial on $J$, the raw sum is $\prod_{j\in J}E_{ij}\prod_{j\notin J}(1+E_{ij})$. Use $E(1+E)=1+E$ to obtain (2).

Every $F_i$ has minimum total degree at least two unless zero. For a nonexceptional $i$, $D_i$ has constant one and $F_iD_i=F_i$, since each summand from a proper support contributes a repeated square-zero factor $1+E_{ij}$. Thus $F_i+z_iD_i=D_i(z_i+F_i)$. Keep all exceptional marks together with the $t$ marks in a list $v$ of length at most $3e$. In the rest of the proof $z$ denotes only nonexceptional marks. With $H$ absorbing $E_0$, all the $E_{ij}$, all hidden factors $1+G_\ell$, the nonexceptional $D_i$ and the exceptional parentheses from (2), we need
$$
                        [z_*v_*]\, H(z,v)\prod_i(z_i+F_i(z,v)).    \tag{3}
$$
The last product is over nonexceptional indices. This expression has a polynomial-size arithmetic circuit. We never form a coefficient table in all the $z$ variables.

## 3. Turning almost all marks into a determinant

Work over $R=\mathbb F_2[v]/(v_j^2)$, with the squares taken individually, and let $J$ be its ideal of zero-constant elements. Every element of $J$ squares to zero. With $b$ marks in $v$, $J^{b+1}=0$.

There is a unique vector $T$ over $J$ satisfying
$$
                              T=F(T,v).
$$
Start from zero and iterate. If two vectors in $J$ agree modulo $J^s$, their images agree modulo $J^{s+1}$ since each monomial of $F$ has at least two factors in the combined marks. This proves convergence in at most $b+1$ iterations and uniqueness.

Translate $z_i$ to $z_i+T_i$. This preserves the ring relations and the top $z$ coefficient of every element, as is seen on squarefree monomials in $z$. Now every translated factor $z_i+T_i+F_i(z+T,v)$ has zero constant term in $z$. There are just as many such factors as $z$ marks. To obtain the full monomial one must take the linear term from every factor and the constant term from the translated $H$. In characteristic two the permanent of their linear coefficients equals their determinant. Thus the answer is exactly
$$
                [v_*]\ H(T,v)\det\big(I+\partial_z F(T,v)\big).    \tag{4}
$$
Formal derivatives descend to the quotient since the derivatives of squares vanish. Equivalently compute the coefficients of single marks by retaining just the constant and linear parts in the translated circuit.

The matrix reduces to the identity modulo $J$. Ordinary elimination works because each successive pivot has constant one and is a unit, in fact its own inverse. Each operation over $R$ takes $2^{O(b)}$ bit operations by subset arithmetic. This proves the time bound. Append $x_j$ as one affine indicator to compute its moment, increasing the initial excess by one. This proves Theorem 1.

## 4. Shared gates and application to a unique score maximum

For $q$ simultaneous equations in $n$ bits, suppose each is an affine combination of the inputs and of $g$ common gate outputs. Gate $i$ is any $P_i$ as above applied to affine combinations of inputs and earlier outputs. The gates need not be disjoint. Give each output its own bit, impose its equation by the indicator $P_i+1+\text{output bit}$ and append the $q$ affine output checks. Evaluation is unique. Thus Theorem 1 applies with
$$
                         e=q+\sum_i(r_i-1)-n.
$$
This includes arbitrary quadratic systems given by a pool of $g$ shared products of affine forms, with $e=q+g-n$. No rank-two condition is imposed on the individual resulting equations.

For a score row on $w$ variable bits checked by an affine circuit with $g$ binary AND gates and one output test, $e=g+1-w$. Suppose the highest occupied row, if any, has $g\le w+O(\log N)$ and exactly one word. All row circuits must be constructed uniformly in polynomial time, including score verification, canonical encodings and padding. Skip rows exceeding a fixed logarithmic excess budget that includes the winning row. Compute parities on the remaining rows and use the highest odd one. All rows above the winner are empty. At the winner the first moments give its word. If there is no word there is no odd row. Thus the decision and the optimal word are obtainable in deterministic polynomial time under this condition, regardless of lower ties.

In particular the computation distinguishes the two promised cases of a tagged row with a known free direction by fixing the tag to one and the free coordinates to zero, whenever its residual circuit satisfies the bound. [Support recovery](Support.md) gives a version without a prescribed direction. No logarithmic excess bound on general tensor verifiers follows just from membership in $M$.
