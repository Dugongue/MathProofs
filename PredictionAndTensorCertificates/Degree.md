# Exponential degree for exact decomposition equations at the border

For every $n\ge1$ there is an explicit binary three-tensor $T_n$ of linear mode dimensions, with at most four ones per third slice, and $r=\Theta(n)$ with the following properties.

* Real and complex rank are $r+1$. Real Euclidean and complex border rank are $r$.
* The standard equations for $r$ ordered terms require Nullstellensatz degree at least $3\cdot 2^n+3$ over the complex numbers. Real equality plus sum-of-squares refutations require the same degree, including for the split real and imaginary equations of a complex list.
* Write $\delta_n(H)$ for the least Frobenius error of an $r$-term approximation with **each factor vector** of Euclidean norm at most $H$. Over either field, for large $H$,
$$
 c_n H^{-3\cdot 2^n-3}\ \le\ \delta_n(H)\ \le\ C_n H^{-3\cdot 2^n}.
$$
The constants can depend on $n$. This estimates the exponent to within three. It does not assert an exact asymptotic constant.

The equations here are the cubic coordinate equations $\sum_{a=1}^r u_{ia}v_{ja}w_{ka}-T_{ijk}=0$ in unrestricted factor entries. Degree measures the maximum degree of an individual product in a static ideal identity, including each square if present. No Boolean axioms, normalization constraints, extension variables or circuit size measure are implicit.

## 1. Construction and attribution

Use the construction of [D. Ganz, Changing the Domain of a Mathematical Problem, v1, §§8.3–8.5, Theorem 8.1](https://hexagonmath.org/pdf/2612.03193v1) directly on the normalized gates
$$
 e=1,\qquad a=0,\qquad a=x_1^2,\qquad
 x_i=x_{i+1}^2\ (1\le i<n),\qquad e=y x_n .
$$
These equations are inconsistent over every field. The cited theorem gives the rank statements. We spell out the tensor to specify the quantitative estimates. The iterated squaring obstruction is classical in effective algebraic proof complexity, compare [Grigoriev and Vorobjov](https://logic.pdmi.ras.ru/~grigorev/pub/positive_journal.pdf). For the geometry of diverging approximations see [de Silva and Lim](https://doi.org/10.1137/06066518X).

Take disjoint coordinate groups in the first space of dimension $N$. Each has an anchor $A$ and spare $D$. There is one special group with anchor $A_0$, one group with an extra $U_v$ for each wire $v$ and anchor $A_v$, and one group per multiplication $u=vw$ with anchor $B$ and extras $X,Y,W$. Write $b$ for the number of groups. Make the following pairs $(g_i,h_i)$.

1. In each group use $(A,V)$ for each nonanchor $V$, $(V,D)$ for each extra, and $(A',D)$ with one anchor from another group.
2. For each multiplication use
$$
 (X+W,Y),\quad(Y,W),\quad(X+Y,W),\quad
 (B+A_v,X+U_v),\quad(B+A_u,Y+U_u),\quad
 (A_0,W),\quad(X+A_w,Y+U_w).
$$
3. Use $(A_0,U_a)$ and $(A_0+A_e,A_0+U_e)$.

With $m$ pairs, independent coordinates $f_1,\ldots,f_m,z$ and third basis $c_i$, take
$$
 T=\sum_i (g_i\otimes f_i+h_i\otimes z)\otimes c_i,\qquad r=m+N-b.
$$
Order the final multiplication as written, with $w=x_n$.

## 2. A curve of lists with two residual entries

Let $t>0$, set $a=0,e=1,y=t^{-1}$ and $x_i=t^{2^{n-i}}$. Project to the anchors by $\pi$, fixing them, killing spares, mapping $U_v$ to $vA_v$ and $(X,Y,W)$ to $(vB,uB,0)$. Choose $\lambda_i$ in $\pi h_i=\lambda_i\pi g_i$ by taking the coordinate for anchor pairs, zero for spare outputs, and respectively
$$
 w,0,0,v,u,0,w
$$
for the seven multiplication pairs. Use zero and one for the pins. Only the multiplication $a=x_1^2$ fails, in the first and seventh pairs, with the **same** residual $-t^{2^n} B$ in each. Thus the residual tensor has a single scalar scale, supported on two slices.

Take the first $m$ terms $g_i\otimes(f_i+\lambda_i z)\otimes c_i$. For each nonanchor basis vector $V$ add
$$
 (V-\pi V)\otimes z\otimes\sum_i [h_i-\lambda_i g_i]_V c_i .
$$
Subtracting this list from $T$ leaves exactly the projected residuals in the common $z$ direction. Every unbounded multiplier occurs with $g_i$ entirely in the anchor space. Hence the last displayed third factors are bounded, and in each term only one designated factor can grow as $O(t^{-1})$. Put $t=s^3$ and rescale that factor by $s^2$, the other two by $s^{-1}$. All entries are $O_n(s^{-1})$ and residuals are $O_n(s^{3\cdot 2^n})$. This gives the upper estimate after choosing $s$ a sufficiently large constant times $1/H$.

## 3. Static refutations

In $1=\sum_j P_j F_j$ of degree $D$ every multiplier of a cubic equation has degree at most $D-3$. On this curve its product with the equation tends to zero if $D<3\cdot2^n+3$. This contradicts the identity. In $-1=\sum_k Q_k^2+\sum_j P_jF_j$ the squares are nonnegative on the real curve, again impossible. For split equations take imaginary parts of the factors zero. The same argument works. More generally a curve with factor growth $O(s^{-a})$ and residual $O(s^b)$, $a,b>0$, forces $D\ge 3+b/a$ here.

## 4. A bound in the other direction for arbitrary approximations

Fix $n$. Suppose along a sequence $H\to\infty$ there are lists with error $\delta=o(H^{-3\cdot 2^n-3})$. All constants below may depend on $n$. Let $F$ be the matrix of their second factors modulo $z$. The private part of the approximating flattening is $FC$, where rows of $C$ are vectorized outer products of first and third factors. Its smallest row singular value is at least $1/2$ eventually, since the target rows $g_i\otimes c_i$ are orthogonal with norms at least one. Choose $m$ columns $F_I$ maximizing absolute determinant. By Cramer's rule $F=F_I R$ with entries of $R$ bounded by one. Since $\|RC\|=O(H^2)$, the inverse of $F_I$ has norm $O(H^2)$.

Take the functional killing those $m$ second factors and taking $z$ to one. Its values $-\lambda_i$ on the $f_i$ are $O(H^3)$. Kill the remaining $N-b$ first factors by a coisometry $P$ onto a $b$-space, meaning $PP^*=I$. Contracting the approximation now yields
$$
 P h_i-\lambda_i P g_i=O(H^3\delta)
$$
for all pairs. Pass to a subsequence with $P$ convergent. In the limit each pair has dependent images, by taking exterior products with $P g_i$ before passing to the limit. Each group spans at most a line. A surviving anchor or spare forces this by the first set of pairs. With both dead, in a multiplication group a surviving $Y$ forces $W$ and $X+W$ onto its line, and if $Y$ dies the third pair forces dependence of $X,W$.

The limit is still onto. Choose one column per group forming an invertible limiting matrix. Before taking limits these columns equal the anchor matrix times a diagonal matrix of norm $O(H^3)$ plus $O(H^3\delta)$ by the anchor pairs. Thus the anchor matrix is invertible with inverse norm $O(H^3)$. Normalize $P$ by this inverse. Coordinates are now $O(H^3)$ and pair residuals $O(H^6\delta)$.

Read each wire from its own anchor coordinate. The anchor pairs bound every off-axis component of an extra by $O(H^6\delta)$. In a copy pair the two anchor coordinates therefore show that the local scalar and the wire agree to $O(H^6\delta)$. In the last multiplication pair the $A_w$ coordinate gives $\lambda=w+O(H^9\delta)$ if one bounds all errors crudely. More precisely the local vectors $X,Y$ may have off-axis errors, so multiplying this estimate again by $v$ could lose another factor. To avoid that loss use the anchor-pair relation for $X$ directly in the $A_w$ coordinate and retain the factor $|\lambda|$ explicitly. Then
$$
 |u-vw|\le C_n(1+|v|)(1+|\lambda|) H^6\delta.
$$

For a square, $v=w$ and the same coordinate gives $|\lambda|\le 2(1+|v|)$ eventually. Thus $|u-v^2|\le C_n(1+|v|)^2 H^6\delta$. The pins give $a=O(H^6\delta)$ and $e=1+O(H^6\delta)$. Inductively all square inputs tend to zero, since $|v|^2\le |u|+o(1)(1+|v|)^2$ whenever $u\to0$. Consequently every square residual is $O(H^6\delta)$ and every square multiplier is bounded.

Write $J$ for the anchor matrix before normalization and $Q=J^{-1}P$. Every row of $Q$ except possibly the rows of the $y$ wire and the inverse multiplication group is bounded. Indeed off-axis extra entries are small, spare columns are small by the two distinct anchor pairs, and in these rows the own-axis values are bounded by the wires, copies and zero pin on $W$ (use its group anchor and the distinct special anchor). Since $PP^*=I$, each such row has exactly the norm of the corresponding row of $J^{-1}$. Thus all normalized pair errors in those rows are $O(H^3\delta)$. The zero pin on $a$ and the square tests involve only these rows and bounded multipliers, including the anchor and copy multipliers by their own coordinates. Repeating the estimates gives $a=O(H^3\delta)$ and square residuals $O(H^3\delta)=o(H^{-3\cdot 2^n})$. Successive square roots give $x_n=o(H^{-3})$. In the inverse gate $w=x_n$ now gives bounded $\lambda$, so $|e-yx_n|=O(H^9\delta)=o(1)$. This contradicts $y=O(H^3)$ and $e\to1$. A sequence with scaled error tending to zero is impossible, proving the lower estimate.

These are bounds on exact-list certificates and bounded factors. No lower bound on general decision time or on equations defining a border-rank variety follows.
