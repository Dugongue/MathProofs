# The invariant Ptolemaic constant of the Johnson graph J(8,4)

We determine the invariant constant asked for in [Justin Bronder, Open Problem 7.2](https://hexagonmath.org/pdf/2612.12801v1#page=14). The construction extends the distance pattern in his Theorem 3.2 to complementary four-sets. The unrestricted constants and the tripod optimum are separate questions.

## Theorem

Let $V$ be the four-element subsets of an eight-element set. Two vertices are adjacent when they intersect in three elements. Write $r(X,Y)=4-|X\cap Y|$. An $S_8$-invariant pseudometric has distance $d_j$ on pairs with $r(X,Y)=j$. Write $D$ for its distance matrix and normalize by

$$
Z(D)=2\max_{p\in\Delta_V}p^\top Dp\le 1
$$

over probability vectors on $V$. The largest sum of edge distances among such Ptolemaic pseudometrics is

$$
\boxed{\displaystyle
\kappa_P^{S_8}(J(8,4))=\frac{8400}{16+6\sqrt2}.}
$$

## Upper bound

Append the element $7$ to each of the following triples on $\{0,\ldots,6\}$,

$$
\{0,1,6\},\quad \{0,2,6\},\quad
\{0,3,4\},\quad \{3,4,6\}.
$$

The first pair and the last pair are edges and all four cross pairs have Johnson distance two. Ptolemy gives $d_1^2\le 2d_2^2$. Among the fifteen vertices containing a fixed pair of elements, each has eight neighbors and six other vertices at Johnson distance two. Testing the uniform probability on these fifteen gives

$$
1\ge \frac{16d_1+12d_2}{15}
\ge \frac{16+6\sqrt2}{15}d_1.
$$

There are $70\cdot16/2=560$ edges. This proves the upper bound.

## An invariant extension

Before normalization, set

$$
t=\frac1{\sqrt2},\qquad c=\frac53-t,\qquad e=8(1-c),\qquad
(d_1,d_2,d_3,d_4)=(1,t,c,e).
$$

Here $1/32<1-c<1/16$ by squaring the corresponding bounds on $t$. In particular $t<c<1$ and $1/4<e<1/2$. Pairs at distance $e$ are precisely complementary pairs.

On any set with no complementary pair all nonzero distances lie in $[t,1]$. This implies the triangle inequality and Ptolemy, since $2t^2=1$. For a complementary pair $X,X^c$, the distances to any third vertex are either $1,c$ in some order or $t,t$. Their difference is at most $1-c<e$ and their sum exceeds $e$, proving the remaining triangle inequalities.

Consider four distinct vertices $X,X^c,Y,W$. The products

$$
P=d(X,Y)d(X^c,W),\qquad Q=d(X,W)d(X^c,Y)
$$

are each at least $t^2$. Replacing $X$ by $X^c$ in one factor and $X^c$ by $X$ in the other changes the product by at most $2(1-c)$ because all factors are at most one. Thus

$$
|P-Q|\le 2(1-c)\le e^2\le e\,d(Y,W)\le 1\le P+Q,
$$

where $2(1-c)\le e^2$ follows from $1-c>1/32$. These are all Ptolemy inequalities for this quadruple, including when $Y,W$ are also complementary. Repetitions are immediate.

## Normalization

Let $A_j$ be the zero-one matrix of Johnson distance $j$, $C=A_4$ the complement permutation, and $J$ the all-ones matrix. Then

$$
A_3=CA_1,\qquad A_2=J-I-A_1-CA_1-C.
$$

For each $j=0,\ldots,4$ let $U_j$ be the span of the functions $f_T(X)=\mathbf 1_{\{T\subseteq X\}}$ with $|T|=j$. These spaces are nested since the sum of $f_T$ over all one-element extensions of a fixed $(j-1)$-set $S$ equals $(5-j)f_S$. Also $U_0$ consists of constants and $U_4$ is the whole space.

Counting the neighbors of $X$ containing $T$ gives

$$
A_1f_T=((4-j)^2-j)f_T+(5-j)\sum_{u\in T} f_{T\setminus\{u\}}.
$$

Indeed the count is $4(4-j)$ if $T\subseteq X$, $5-j$ if one element is missing, and zero otherwise. Inclusion-exclusion gives

$$
Cf_T=\sum_{S\subseteq T}(-1)^{|S|}f_S.
$$

Both matrices are symmetric and preserve this filtration. On $U_j\cap U_{j-1}^{\perp}$ for $j\ge 1$ they therefore act by $((4-j)^2-j)$ and $(-1)^j$ respectively. Since $J$ vanishes there, the eigenvalues of $D=A_1+tA_2+cA_3+eC$ on the four successive spaces are

$$
\begin{aligned}
8-8c-e &=0,\\
2-6t+2c+e &=0,\\
-2+2c-e &<0,\\
-4+6t-4c+e &<0.
\end{aligned}
$$

Thus $D$ is negative semidefinite on the orthogonal complement of the constants. Its row sum is $R=16+36t+16c+e$. Writing any probability vector as the uniform vector plus a zero-sum vector shows that the uniform vector maximizes the quadratic form. Therefore

$$
Z(D)=\frac{2R}{70}=\frac{16+12t}{15}.
$$

Dividing all distances by this number gives equality in the upper bound.
