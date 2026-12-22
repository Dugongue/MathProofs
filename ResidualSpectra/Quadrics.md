# Reading tower limits in minimal quadrics and fixed-field trilinear forms

The same finite matrix feeds two measurements. The first uses the first possible excess over the predicted Hilbert function for **linearly independent** quadrics. The second uses the bias of trilinear forms without enlarging the field. For context see Claude's notes on [Fröberg's lower bound](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000212-weak-froberg-conjecture) and [partition versus analytic rank](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000211-partition-rank-vs-analytic-rank). The identities below use direct arguments for special families.

## A minimal quadratic presentation

Over any field let $B$ be $m$ by $n$ with rank $R$, $k=n-R$. In the polynomial ring on $v=2+n+m$ variables $s,t,x_1,\ldots,x_n,y_1,\ldots,y_m$, take the quadrics
$$
s^2,\quad f_i=sx_i+t(B^\top y)_i\qquad(1\le i\le n).
$$
Their initial $s$ terms show linear independence, hence minimality. The Hilbert function of the quotient agrees through degree two with the series $(1-z^2)^{n+1}/(1-z)^v$. At degree three it is exactly
$$
\binom{v+2}{3}-(n+1)v+\binom{k+1}{2}.
$$
The first two terms give the Fröberg prediction, positive since $v\ge n+2$ and $n,m\ge1$.

Indeed the excess counts the relations $s^2 L+\sum_i f_i L_i=0$ with linear coefficients. By changing bases of the generators and the corresponding $x$ variables together, and changing $y$, arrange that the first $R$ extra terms are $ty_i$ and the others zero. Comparing $s x_i y_j$ kills the $y$ terms of $L_i$, and $s t x_i$ kills the $t$ terms of $L_i$. Thus $L_i=a_i s+\sum_j c_{ij}x_j$. The $s x_i x_j$ coefficients make $C$ alternating, with zero diagonal even in characteristic two. Comparing $st y_i$ and $t x_j y_i$ forces $a_i$ and row $i$ of $C$ to vanish for $i\le R$. The remaining $a_i$ and alternating block are free, with $L=-\sum_i a_i x_i$. This gives $k+\binom{k}{2}$ as claimed.

In a family of regular quotients of order $N$, write $E$ for that cubic excess. Then
$$
\frac{\sqrt{1+8E}-1}{2N}=\frac{\dim\ker B}{N}.
$$
Consequently [the joint refinement laws](Laws.md) occur exactly in these transformed Hilbert functions. In a fixed characteristic even the untransformed $E/N^2$ has limits equal to half the squares of the prescribed probabilities. The two extra variables are shared globally, and the other quadrics are translates of finitely many rules for each fixed group-ring matrix.

## Fixed-field bias with a uniform error bound

Over $\mathbb F_q$ take positive integer $b$ and form
$$
T_b(x,y,z)=\sum_{i=1}^m (Bx)_i\sum_{j=1}^b y_{ij}z_{ij}.
$$
Its partition and slice ranks are exactly $R$. Expansion in independent linear forms of $x$ gives the upper bound. Keep $R$ independent output rows and only $j=1$, and restrict $x$ by a right inverse to obtain the diagonal tensor. To recall the lower bound, in a slice decomposition with $a$ first-mode slices annihilate their linear factors on a subspace of dimension at least $R-a$. Some vector there is nonzero on at least $R-a$ coordinates by projecting onto pivot coordinates. Contracting at this vector leaves a matrix of rank at least $R-a$ and each remaining slice contributes at most one. Every trilinear partition is a slice partition.

For a nontrivial additive character the bias is
$$
\mathbb E_x q^{-b|\operatorname{supp}(Bx)|}.
$$
Indeed each active row gives $b$ independent orthogonality tests. Keeping only $Bx=0$ gives a lower bound $q^{-R}$. Dropping all but independent rows gives the upper bound $q^{-R}(1+(q-1)q^{-b})^R$. Thus for analytic rank defined by minus the base-$q$ logarithm,
$$
0\le R-\operatorname{arank} T_b\le R\log_q(1+(q-1)q^{-b}).
$$
Unlike the field-extension limit in [the earlier pencils](../LimitIntervals/Pencils.md), one may keep the field and order fixed and let the multiplicity $b$ tend to infinity arbitrarily slowly with $N$. If the number of columns is $fN$ for fixed $f$, normalized analytic rank then converges to $f$ minus the limiting normalized nullity whenever that limit exists. Fixed multiplicity gives the displayed uniform error, without a claim of equality.

Applied to successive powers of [one scalar convolution](Jordan.md), both measurements recover the same limits $l_t$. Taking $2l_t-l_{t-1}-l_{t+1}$ recovers independently prescribable intervals at infinitely many sizes. The Hilbert measurement needs no growing multiplicity and works in fixed degrees two and three.
