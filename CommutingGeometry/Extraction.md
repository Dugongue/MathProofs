# Finite extraction, spectral stability and exchange

Use the [guide](README.md) for spectral duality and the rectangular bound. Let $Q(T)$ be the largest matrix rank obtainable by contracting the third leg of a nonzero three-tensor. Equivalently this is the largest size of a bipartite identity $E_{12}$ obtainable by restriction. Write $Q_{\rm alg}$ for the maximum over an algebraic closure.

## 10. A sharp finite-field loss persisting in every power

**Theorem.** Over $\mathbb F_q$ with third local dimension $h$,

$$
Q(T)\ge\frac{q^{h-1}(q-1)}{q^h-1}Q_{\rm alg}(T).
$$

For every $q,h$ there is a single tensor with exactly this ratio at every positive power, where the ratio uses the original $h$.

**Proof.** For $r=Q_{\rm alg}(T)$ take a nonzero minor polynomial of size $r$ in the $h$ contraction coordinates. Its multiplicity at a point is at least $r$ minus the evaluated matrix rank by multilinearity of the determinant. A nonzero polynomial of degree $r$ has total multiplicity over the grid at most $rq^{h-1}$. For a proof, write its leading term in the last variable as $P(x)t^j$. At a fixed base point $x_0$ take a coefficient of order $\operatorname{mult}_{x_0}P$ in the translated base variables with nonzero leading coefficient in $t$. The resulting univariate polynomial has degree $j$. Each full multiplicity over $x_0$ is bounded by that base order plus the corresponding univariate multiplicity. Sum over the fiber and apply induction to $P$ of degree at most $r-j$, starting with the univariate root bound.

Thus the sum of all contraction ranks is at least $r(q^h-q^{h-1})$. The zero contraction contributes zero. Average over the others.

For sharpness choose representatives $v_L$ of the $N=(q^h-1)/(q-1)$ projective lines in $\mathbb F_q^h$, and put

$$
P=\sum_L e_L\otimes e_L\otimes v_L .
$$

A contraction of the $k$th power evaluates a multilinear form on tuples of representatives, with the evaluations on the diagonal. Over the algebraic closure all $N^k$ diagonal entries can be simultaneously nonzero by avoiding finitely many hyperplanes. Over the base field, fixing all arguments except the first gives at most $q^{h-1}$ nonzero entries per fiber. Identify the space with $\mathbb F_{q^h}$ and use the trace of the product of the arguments. Each specialization in the first argument is a nonzero linear functional by nondegeneracy of the trace pairing. Hence $Q(P^{\boxtimes k})=q^{h-1}N^{k-1}$. $\square$

## Matrix-space preliminaries for Theorems 11–13

Compress to local supports and write the contraction space as $\mathcal M$ of maps from the second dual space to the first space. For a domain subspace $U$ let $\mathcal M U$ denote the span of its images. Repeatedly choose the largest nonzero minimizer of $\dim\mathcal M U/\dim U$ and pass to the quotient by that domain and its image. Write $(a_i,b_i)$ for the successive image and domain dimensions. The minimizer is unique by submodularity of image dimension and closure of minimizers under sums. Slopes increase strictly, since a smaller or equal next slope would contradict minimality or maximality on taking the preimage. They are positive by compression. The resulting matrices are upper block triangular. Each diagonal block is semistable, meaning that all domain subspaces expand in dimension by at least its slope.

For any triangular flag with semistable diagonal blocks in nondecreasing slope order,

$$
g_T(s)=\min_U(\dim\mathcal M U+s\operatorname{codim}U)
=\sum_i\min(a_i,sb_i)\qquad(s>0).
$$

Indeed if $U$ gains $u_i$ dimensions at step $i$ of the domain flag, projecting the images of the intersection to the row quotient gives at least $(a_i/b_i)u_i$ new dimensions. Minimize this linear bound. A prefix with slopes at most $s$ realizes equality. In particular a triangular flag of equal slopes is semistable, even when the block parameters are shared.

Semistability tensors: tensoring with an identity preserves the expansion bound by the equal-slope argument, then applying $\mathcal M\otimes I$ followed by $I\otimes\mathcal N$ multiplies the bounds and gives the same span as $\mathcal M\otimes\mathcal N$. Thus products have a triangular flag ordered by product slopes, with dimensions multiplied, since a contributing block requires weak increase in both indices. Direct sums merge the lists.

The functions
$$
Z_\lambda(T)=\sum_i a_i^\lambda b_i^{1-\lambda}\quad(0\le\lambda\le1),\qquad Z_\lambda(0)=0
$$
are spectral points. For interior parameters use
$$
Z_\lambda=\lambda(1-\lambda)\int_0^\infty g_T(s)s^{\lambda-2}\,ds .
$$
This proves independence from the chosen ordered flag, and monotonicity because shrinking the matrix space or projecting its outputs only reduces image dimensions, while precomposition allows pulling back $U$ with no larger codimension. The sum and product flags give additivity and multiplicativity. The endpoints are flattening ranks, and the scalar has value one.

## 11. A universal second-order dichotomy

**Theorem.** Put $Z(\lambda)=Z_\lambda(T)$ and $L=\min_{[0,1]}Z$. Over any field,

$$
Q(T^{\boxtimes k})=
\begin{cases}
\Theta_T(L^k/\sqrt{k})&\text{if the minimum is strict and interior},\\
\Theta_T(L^k)&\text{otherwise}.
\end{cases}
$$

**Proof.** For every tensor $g_T(1)/4\le Q(T)\le g_T(1)$. The upper bound follows by splitting off any domain complement. Over an infinite field choose a maximum rank matrix of rank $r$ and put it in identity-block form. Every other matrix has zero complementary bottom-right block, or else an $(r+1)$-minor of a linear perturbation has nonzero linear coefficient. Its kernel therefore has collective image dimension at most $r$, giving $g_T(1)\le2r$. For a finite field the filtration is unchanged over the algebraic closure. The unique largest minimizer there is Frobenius invariant and descends by uniqueness of a reduced echelon basis. Image dimensions of descended spaces commute with extension. Repeat on quotients. Apply Theorem 10, whose factor is at least one half.

The product flag gives
$$
G_k=g_{T^{\boxtimes k}}(1)=
\sum_{i_1,\ldots,i_k}\min\left(\prod_j a_{i_j},\prod_j b_{i_j}\right).
$$
At a minimizing $\lambda$ give $X=\log(a_i/b_i)$ probability $a_i^\lambda b_i^{1-\lambda}/L$ for each index $i$. For $S_k$ the sum of $k$ independent copies, expansion gives
$$
G_k/L^k=\mathbb E\left[e^{(1-\lambda)S_k}\mathbf1_{S_k\le0}
+e^{-\lambda S_k}\mathbf1_{S_k>0}\right].
$$

At a strict interior minimum the mean is zero by differentiation and the variance is positive. The Berry–Esseen theorem bounds the probability of any interval of length one by $O_T(k^{-1/2})$. Sum over unit intervals against the two exponential tails. Conversely, for a sufficiently large fixed $C$, the probability of $[-C,C]$ is at least $c_T/\sqrt k$ for large $k$, since the Gaussian mass has leading coefficient proportional to $C$ and the error coefficient is fixed. On this interval the integrand is bounded below by a positive constant.

At $\lambda=0$ the mean is nonnegative and the integrand is one on $S_k\ge0$. Use the law of large numbers for positive mean and the central limit theorem for zero mean with positive variance. For zero mean and zero variance it is identically one. The other endpoint is symmetric. The uniform factor-four comparison proves the claim. $\square$

## 12. Quantitative stability at a saturated identity edge

**Theorem.** Write the edge values of any spectral point $F$ as
$$
F(E_{12}(d))=d^{1-\delta},\quad F(E_{13}(d))=d^\lambda,\quad
F(E_{23}(d))=d^\mu .
$$
For every nonzero tensor $T$ of maximum local dimension $D$,

$$
-3\sqrt\delta\log D\le\log F(T)-\log Z_\lambda(T)
\le2\sqrt\delta\log D.
$$

Thus near saturation on one identity gives a simultaneous estimate on every tensor, using a single filtration functional.

**Proof.** The exponents belong to $[0,1]$ by multiplicativity, monotonicity and comparison of powers with consecutive powers of two. Two incident identities restrict to a diagonal by keeping equal labels at their common site, so $s=\lambda+\mu-1\ge0$. Apply the rectangular bound to the edge network with log sizes proportional to $(1-t/2,t/2,t/2)$, first for rational $t$ using common scaling and then by continuity. For $0<t\le1$,
$$
1-\delta+\tfrac t2(s+\delta)
\le 2/\sqrt{4-t^2}\le1+t^2/4 .
$$
The last inequality follows by squaring. Put $\eta=\sqrt\delta$. If $0<\eta\le1/2$ take $t=2\eta$ to get $s+\delta\le2\eta$. Otherwise $s\le1\le2\eta$ for $\eta>1/2$. When $\eta=0$ let $t$ tend to zero. Thus $s\le2\eta$ in all cases.

Let a tensor have log dimensions $A,B,C\le M$, $M>0$. All log-size manipulations below can be implemented on large powers by rounding auxiliary log sizes to multiples of $\log2$, dividing by the power and using continuity of the rectangular bound. For $A\ge B$ balance with a $23$ identity of log size $A-B$, then add a $12$ identity of log size $m=M/\eta$ when $\eta>0$. The first two log dimensions are $A+m$ and the third is $C+A-B\le A+m$ and at most $2M$. Hence
$$
\log F(T)+\mu(A-B)+(1-\delta)m
\le A+m+M^2/(A+m).
$$
Since $\mu\ge1-\lambda$, this gives the required upper estimate relative to $\lambda A+(1-\lambda)B$ with error $2\eta M$. If $B>A$ use a $13$ identity of size in logs $B-A$ instead, giving the same bound. At $\eta=0$ let $m$ tend to infinity.

For semistable spaces, balancing gives a square semistable space because the auxiliary matrix spaces are full rectangular spaces. To make the balance exact for $A\ge B$ at power $l$, multiply by a $23$ identity of size $\lceil e^{l(A-B)}\rceil$. The resulting space is semistable with smaller dimension $e^{lA}$, so its extraction rank is at least $e^{lA}/4$ by the comparison of Theorem 11. Monotonicity and division by $l$ give
$$
\log F(T)+\mu(A-B)\ge(1-\delta)A .
$$
The loss relative to $\lambda A+(1-\lambda)B$ is at most $\delta A+s(A-B)\le3\eta M$. The other orientation uses $\lambda(B-A)$ and loses at most $\delta B$.

To pass to arbitrary tensors, split the rows and columns of the $l$th power by filtration types $p,q$. A nonzero type pair admits a coupling supported on $i\le j$ by triangularity. The upper estimate and multinomial bounds give log value per position at most
$$
\lambda(H(p)+\sum p_i\log a_i)+(1-\lambda)(H(q)+\sum q_i\log b_i)+2\eta\log D .
$$
With $w_i=a_i^\lambda b_i^{1-\lambda}$ the first two terms equal the weighted average of $H(p)+\sum p_i\log w_i$ and its $q$ analogue plus
$\lambda(1-\lambda)\sum_i(p_i-q_i)\log(a_i/b_i)$. This correction is nonpositive by the coupling and slope order. The average is at most $\log\sum_i w_i$. Summing polynomially many type blocks costs $o(1)$ per position.

For matching types the supporting row and column words agree positionwise by triangularity and equality of their index sums. Such a restriction is semistable by the equal-slope argument, with row and column dimensions given by the word products times their common multinomial multiplicity. Thus its value is at least that multiplicity times the product of the $w_i$ for the word, times $\exp(-3l\eta\log D)$. The unpenalized quantities sum over the types to $Z_\lambda(T)^l$. Choose the largest and take roots. The scalar case $D=1$ is immediate. $\square$

## 13. Finite exchange between diagonal and bipartite resources

**Theorem.** For nonzero $T,S$ and $N>1$ let $c_N$ be the infimum extra nonnegative log diagonal cost per copy for asymptotically restricting $T\boxtimes\Delta_N$ to $S\boxtimes E_{12}(N)$ at unit rate. With $D_T,D_S$ the maximum local dimensions, put
$$
b=\max_{\lambda\in[0,1]}\log\frac{Z_\lambda(S)}{Z_\lambda(T)},\qquad
a=2\log D_S+3\log D_T .
$$
Then
$$
\max(0,b)\le c_N\le\max\left(0,b+\frac{a^2}{4\log N}\right).
$$
In particular strict uniform dominance $b<0$ makes every $\log N>a^2/(-4b)$ sufficient without extra assistance.

**Proof.** Log cost $c$ means allowing diagonal factors of size $\exp(lc+o(l))$ over $l$ copies. Spectral comparison gives the positive part of
$$
\sup_F\big(\log F(S)-\log F(T)-\delta_F\log N\big)
$$
as the infimum. Indeed necessity follows by evaluation, and for sufficiency approximate a strictly larger allowance by a rational number of binary diagonals per copy and apply comparison to a common power. At zero allowance the spectral inequalities themselves suffice for asymptotic comparison. The input diagonal absorbs subexponential overhead at a vanishing proportional cost in copies. Each $Z_\lambda$ saturates the $12$ identity, giving the lower bound. Theorem 12 bounds the expression by $b+a\sqrt{\delta_F}-\delta_F\log N$. Complete the square. $\square$
