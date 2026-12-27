# A sub-half bound for ordinary subrank on cycles

Let $C_m(q)$ be the tensor with a dimension-$q$ identity wire on each edge of a cycle on $m\ge4$ labeled vertices, grouped by vertex. Over every field and for each positive $N$, write $s=q^N$. Then ordinary subrank satisfies
$$
Q(C_m(q)^{\otimes N})\ \le\
\frac7{25}s(s+1)+
\left(\frac{77}{200}-\frac3{32}\log\frac{25}{3}\right)(s+1)^2 .
$$
In particular for $q>1$ the limsup of ordinary subrank divided by the minimum cut $q^{2N}$ is at most
$$
\frac{133}{200}-\frac3{32}\log\frac{25}{3}<\frac12.
$$
Here logs are natural. The last strict inequality follows already from $\log(25/3)>\log 8>2$ by the series for $\log((1+x)/(1-x))$ at $x=1/3$. This concerns finite exact restrictions. It does not give an upper bound on border subrank nor a smaller asymptotic subrank after taking roots.

## Recovery from columns

We recall the recovery argument from [Vengrovski, Lemma 3](https://hexagonmath.org/pdf/2612.04515v1). Extend scalars to an infinite field, which preserves any proposed restriction. For an injective linear matrix map on $n$ variables with $b$ rows and $a$ columns, make a generic change of column basis. For a set $I$ of columns let $U_I$ be the span of the entry forms observed there. Its dimension and which variables it recovers (whose coordinate forms lie in $U_I$) depend only on the set size. Indeed maximize the ranks of all these measurement matrices and all single-coordinate augmentations simultaneously on the invertible group. This requires finitely many nonvanishing minors, and permutation symmetry identifies the maxima.

Write $d_k=\dim U_I$ at size $k$, $t_i$ for the first size recovering coordinate $i$, and $m_k$ for the number with $t_i\le k$. For $1\le k<a$, quotient a family of $k+1$ columns by the $m_k$ common coordinate forms. Choose a basis of the resulting span from individual columns, assigning each basis vector a source column. Each belongs to at least $k$ of the subfamilies of size $k$. Thus
$$
(k+1)(d_k-m_k)\ge k(d_{k+1}-m_k).
$$
Telescoping gives
$$
\sum_i 1/t_i=n/a+\sum_{k<a,\ k\ge1}m_k/(k(k+1))\le d_1\le b.
$$
The same proof applies to rows by transposition.

## Recovery from rectangles

The grouped power is $C_m(s)$, the trace of a product of $m$ square matrices. Suppose a restriction gives the diagonal of size $n$. Then the matrix inputs are injective linear functions of independent lists of $n$ variables, giving trace equal to the sum of coordinatewise products. Write three consecutive inputs as $L(l),X(x),R(r)$. Make generic independent changes on the two bonds flanking $X$, using inverse changes on the adjacent inputs. Let $t_i$ be the recovery sizes from columns of $L$ and $u_i$ those from rows of $R$. Both reciprocal sums are at most $s$.

Set $p=s+1$, $a_i=p-t_i$, $b_i=p-u_i$. Every rectangle of $a_i$ rows and $b_i$ columns of $X$ recovers $x_i$. Otherwise choose $x$ with $x_i\ne0$ and zero on the rectangle. Choose $l$ with $l_i\ne0$ annihilating the complementary columns of $L$ and $r$ with $r_i\ne0$ annihilating the complementary rows of $R$. These choices follow by linear duality and the definitions of the recovery sizes. Now $LXR=0$. Setting each remaining party to the $i$th basis vector makes the diagonal value nonzero, a contradiction. At least one remaining party is essential.

For every $1\le k\le s$ retain the first $k$ rows of $X$ and restrict its variables to those with $a_i\le k$, setting others to zero. Every $b_i$ columns still recover $x_i$ in this restricted matrix. In particular the restricted map is injective. The column argument gives
$$
\sum_{a_i\le k}1/b_i\le k.
$$
For precision the original generic bases are chosen simultaneously for these column tests for every $k$ and every possible subset of retained variables, before the recovery sizes are read off. For each fixed subset, maximizing ranks and augmented ranks for the restricted matrices is again a finite open condition, with column permutation symmetry. Thus the actual first recovery sizes in each restricted matrix are at most $b_i$.

## A weighted bound

Put $A_i=a_i/p$, $B_i=b_i/p$, $U_i=1/(1-A_i)$, $V_i=1/(1-B_i)$. We have $\sum U_i,\sum V_i\le sp$. For every decreasing nonnegative function $g$ on $[0,1]$, summation by parts in the prefix inequality gives
$$
\sum_i g(A_i)/B_i\le p\sum_{k=1}^s g(k/p)\le p^2\int_0^1g(y)\,dy .
$$
Use $g(y)=(5/8-3/(40(1-y)))_+^2$ with $g(1)=0$. We claim
$$
1\le 3U_i/25+4V_i/25+g(A_i)/B_i .
$$
Indeed for $D=1-3U_i/25$ the maximum of $B(D-4/(25(1-B)))$ over $0\le B<1$ is $(\sqrt{D_+}-2/5)_+^2$ by differentiation. For $D>0$ the tangent estimate $\sqrt D\le (D+16/25)/(8/5)$ bounds this by $g(A_i)$. For $D\le0$ the maximum is zero. This proves the claim. Integrating the square over $1-y\ge3/25$ gives $77/200-(3/32)\log(25/3)$. Summing the inequality proves the result.

The same estimate applies to any graph that can be partitioned into at least four nonempty groups whose crossing edges run only between consecutive groups cyclically, with product $q$ on each interface. Grouping the parties leaves the cycle tensor with local vectors from the internal edges. A diagonal restriction before grouping yields one of the same size after grouping, by projecting onto the equal-label coordinates.


## A gap between ordinary and border subrank on four parties

For $m=4$ over the complex numbers, [Chang, Gesmundo and Zuiddam, Theorem 4.1](https://arxiv.org/abs/2604.19872) give border subrank at least $s^2/2$ for this four-party tensor (their $k=3$). Consequently for every fixed $q>1$,
$$
\liminf_{N\to\infty}
\frac{\underline Q(C_4(q)^{\otimes N})-Q(C_4(q)^{\otimes N})}{q^{2N}}
\ \ge\ \frac3{32}\log(25/3)-\frac{33}{200}>0.
$$
Both sequences nevertheless have the same exponential rate: the ordinary subrank rate is $q^2$ by [Vrana and Christandl](https://arxiv.org/abs/1603.03964) and the minimum flattening rank bounds border subrank by $q^{2N}$. The displayed gap concerns the unrooted quantities. The same border lower bound is not used for longer cycles.
