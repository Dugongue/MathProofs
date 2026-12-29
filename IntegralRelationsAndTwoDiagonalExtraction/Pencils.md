# A stable rank estimate for sums of left and right multiplications

Let $W$ be an $a$ by $b$ complex matrix. Consider
$$
             P(Y)=\sum_{j=1}^J A_j Y B_j
$$
with $d$ by $d$ outputs. Give the matrix spaces Hilbert–Schmidt norms. Use $\|\cdot\|_{\rm op}$ for the usual largest singular value of a matrix.

**Lemma.** Suppose $1\le J\le d/2$ and $\|P(W)-I_d\|_{\rm op}<1/2$. Then $P$ has at least $d^2/(8J^2)$ singular values at least $\tau>0$, where $\tau$ may depend on $a,b,d,J,W$ but is uniform in **all** the local matrices. In particular this holds along sequences of maps with unbounded coefficients.

The order $d^2/J^2$ is sharp up to constants. For $J$ dividing $d$, copying a $d/J$ by $d/J$ input into $J$ diagonal blocks has this rank and sends the smaller identity to $I_d$.

## 1. A bounded evaluation argument

Set $m=\lfloor d/(2J)\rfloor$. For a tuple of $m$ vectors $x_i\in\mathbb C^a$, let $C(x)$ have columns $A_jx_i$ indexed by $(i,j)$. Let $r$ be its maximal rank, so $1\le r\le mJ\le d/2$. Among tuples of vectors of norm at most one, maximize the operator norm of $\wedge^r C(x)$. This positive maximum is attained. Write $C$ for the resulting matrix, $U$ for its image, $\Pi$ for orthogonal projection to $U^\perp$, and $\bar A_j=\Pi A_j$ with codomain $U^\perp$.

For each position $i$ and unit $z$ there is an operator $N_{i,z}$ of norm at most $3r$ with
$$
               N_{i,z} A_jx_l=[i=l]\bar A_j z .
$$
To prove this let $C+tC'$ correspond to replacing $x_i$ by $x_i+tz$. Rank maximality implies $\Pi C'$ kills $\ker C$. Indeed wedge $r$ columns forming an image basis with the image of a kernel vector under $C+tC'$ and take the linear coefficient. Hence $N(Cv)=\Pi C'v$ is well defined. Extend by zero on $U^\perp$.

Choose a matrix $G$ with $r$ columns given by orthonormal right singular vectors for the positive singular values of $C$, divided by those singular values. The columns of $CG$ are orthonormal and
$$
 \left\|\wedge^r((C+tC')G)\right\|
       \le \frac{\|\wedge^r(C+tC')\|_{\rm op}}{\|\wedge^r C\|_{\rm op}}
       \le(1+|t|)^r.
$$
In the last step scale all tuple entries by $1/(1+|t|)$. The norm of the derivative at zero is at most $3r$ by Cauchy's estimate on the circle of radius $1/r$. Its projection to $\wedge^{r-1}U\wedge U^\perp$ has squared norm $\sum_s\|\Pi C'G_s\|^2$ by orthonormality, where $G_s$ are columns. This is the squared Hilbert–Schmidt norm of $N$, proving the bound.

In particular the $x_i$ are independent. A dependence would force $\bar A_j z=0$ for every $j,z$ by these operators, whereas $\Pi P(W)$ has full row rank $d'=d-r$.

## 2. Many stable directions

Define $F$ on row vectors $y\in\mathbb C^{1\times b}$ by sending $y$ to the linear operator $z\mapsto\Pi P(zy)$, giving this operator space Hilbert–Schmidt norm. At least $d'/J$ singular values of $F$ are at least
$$
                \gamma=\frac{1}{4\sqrt a(1+\|W\|_F)} .
$$
Otherwise project each row of $W$ to the large right singular subspace of $F$, obtaining $W_0$ of rank less than $d'/J$. Summing the $a$ row errors and applying Cauchy–Schwarz gives
$\|\Pi P(W-W_0)\|_F\le\sqrt a\,\gamma\|W\|_F<1/4$.
But $\Pi P(W_0)$ has rank less than $d'$ while all $d'$ singular values of $\Pi P(W)$ exceed $1/2$.

Now take $Y=\sum_i x_i y_i$ with every $y_i$ in that large subspace. Then $N_{i,z}P(Y)=\Pi P(zy_i)$ for every unit $z$. By taking $z$ from an orthonormal basis,
$$
     3r\|P(Y)\|_F\ge\frac{\gamma}{\sqrt a}\max_i\|y_i\|
                 \ge\frac{\gamma}{\sqrt a\,m}\|Y\|_F .
$$
This subspace has dimension at least $md'/J\ge d^2/(8J^2)$. The minimax principle proves the lemma, for example with $\tau=\gamma/(3d\sqrt a\,m)$. $\square$

The [application to lists](Lists.md) uses the uniformity in the maps to exclude border restrictions. Ordinary rank alone would give no control of the inverse minors in a limiting sequence.
