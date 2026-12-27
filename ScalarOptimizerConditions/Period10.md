# Cubic sign changes on alternating parts of scalar Grothendieck games

Let $K$ denote the real Grothendieck constant and $I=1/K$. For a bounded real profile $q$ on positive odd indices put
$$
 v(q)=\sup_{f,g}\sum_n q_n\langle\Pi_n f,\Pi_n g\rangle
$$
over odd measurable functions bounded by one on any finite standard Gaussian space. Here $\Pi_n$ projects onto total Hermite degree $n$. By [Heilman, Jones and Malavolta](https://arxiv.org/pdf/2610.10477), minimizing $v$ with $q_1=1$ and $|q_j|\le1$ gives $I$. We study a necessary condition that also applies to positive-period profiles.

Fix a positive even integer $r$ and take any simultaneous subsequential limits
$$
 D_j=\lim_{N\to\infty}\frac{1}{\log N}
 \sum_{k=0}^{N-1}\frac{(-1)^k q_{j+kr}}{k+1},\qquad j\ {\rm odd}.
$$
Such subsequences exist by boundedness. The profile $D$ satisfies $D_{j+r}=-D_j$ by shifting the series. If $q$ has period $2r$ this gives $D_j=(q_j-q_{j+r})/2$.

**Theorem.** Let $\chi_j=(-1)^{(j-1)/2}$. Then
$$
 v(\chi D)\le v(D)\le v(q).
$$
The first inequality is equality when $4$ divides $r$. More generally the norm of the operator on any finite number of coordinates with diagonal entries
$$
 D_{\sum_i a_i n_i}\,(-1)^{P(n)}
 \tag{1}
$$
is at most $v(q)$ in the same scalar game. Here the $a_i$ are arbitrary positive odd integers and $n=(n_i)$ records the Hermite degrees in individual coordinates. The exponent $P(n)$ may be the sum of **any subset** of the expressions
$$
 \binom{n_i}3,\qquad \binom{n_i}2 n_j\ (i\ne j),\qquad n_i n_j n_k\ (i<j<k).
$$
Thus the test can change signs according to which three coordinate labels occur together, even among terms at one and the same total degree.

For every positive odd $j$ one numerical consequence is
$$
 \boxed{\frac{2}{\pi}
 \left(0.94259|D_j|+
 |0.13954D_{3j}+0.00472D_{7j}+0.00013D_{11j}|\right)
 \le v(q).} \tag{2}
$$
In particular $v(q)>0.60007$ for every profile with $q_1=1$ and antiperiod $r$. If $q$ is a minimizing profile of period $2r$ then
$$
 q_{1+r}>-0.88,
$$
using the cited estimate $I\le1000/1773$. Indeed the first term in (2) alone gives $0.60007(1-q_{1+r})/2\le I$. These constraints leave open the existence of periodic minimizers and the exact value of $K$.

## Grading and coefficient norm

For real $t\in[-1,1]$ let the standard normal inputs on opposite sides have coordinatewise correlation $t$. The expected product of $f$ and $g$ expands as $\sum_n c_n t^{|n|}$ where $c_n$ is the product of their two coefficients at multi-index $n$ in the orthonormal Hermite basis. By Parseval and Cauchy–Schwarz $\sum_n|c_n|\le1$. The ordinary monomial series therefore has finite coefficient norm $\|\cdot\|_1$, the sum of absolute coefficients. We use $q$ on odd series by coefficient pairing. For Euclidean vector outputs bounded by one in norm the same estimates hold using inner products.

We can use extra independent coordinates of positive integer grade $s$, with cross correlation $t^s$. Oddness then means negating the odd-grade variables changes the sign. Indeed replace a coordinate by the normalized sum of many independent products of $s$ ordinary coordinates, with distinct input blocks for different coordinates. The joint central limit theorem gives convergence of correlations for bounded continuous tests. The uniform coefficient norm bound gives coordinatewise coefficient convergence by subsequence extraction and uniqueness inside the disk. Autocorrelations have nonnegative coefficients with sums converging by evaluation at one. This controls their tails uniformly and hence also the cross tails by Cauchy–Schwarz. We get convergence in coefficient norm. The result extends to bounded measurable tests by Gaussian $L^2$ approximation respecting the symmetry, since the graded Hermite expansion is grouped by weighted degree and obeys the same norm bound.

In particular we may prescribe any odd series $p(t)$ of coefficient norm at most one as the cross correlation of an input pair. Use a sum of independent graded coordinates with weights equal to square roots of the absolute coefficients, placing signs on one side and padding to unit variance with independent Gaussians. Polynomial truncation suffices by absolute convergence. All resulting scalar correlations have game score at most $v(q)$, including after mixtures and coefficient norm limits.

## Direction blocks selected by triples

We adapt the quadratic phases and determinant computation of [Xie and Zhang, Sections 2–4](https://arxiv.org/pdf/2608.14817). For each input coordinate $i$ use $m$ channels with labels $(i,s)$ for $1\le s\le m$. Choose triples of distinct channels according to the desired exponent $P$. For example, choose every triple with exactly two labels from coordinate $i$ and the third from coordinate $j$ if $\binom{n_i}{2}n_j$ is included. Use triples within a coordinate for $\binom{n_i}3$, and triples from three specified coordinates for $n_i n_j n_k$.

Start all angles at zero. To each chosen triple in a fixed order assign $d$ independent three-dimensional standard Gaussian blocks, all of grade $r/2$. Put $\varepsilon=(2\pi/d)^{1/3}$. For each copy $(x,y,w)$ add $\varepsilon(yw,xw,xy)/2$ to its three channel angles. Call the entire auxiliary input $U$. Define unit vectors $A_i(U)$ with two entries per channel of coordinate $i$,
$$
 m^{-1/2}(\cos\theta,\sin\theta).
$$
Use $B_i(V)$ on the opposite side with the second entry negated, using the corresponding auxiliary input $V$. Write $\rho_i=\langle A_i(U),B_i(V)\rangle$.

For a fixed multi-index $n$ consider
$$
 \mathbb E_s\prod_i\rho_i^{n_i}=B_n^*(s^2),
$$
where $\mathbb E_s$ uses auxiliary correlation $s$ before grading. This is an even series because the angles are quadratic. It is the correlation of the tensor products of the unit vectors with multiplicities $n_i$, so $\|B_n^*\|_1\le1$. We need the identity
$$
 \lim_{m\to\infty}\lim_{d\to\infty} B_n^*(-1)=(-1)^{P(n)}. \tag{3}
$$

To verify it, expand each $\rho_i^{n_i}$ by independent uniform channel choices within coordinate $i$, each with an independent sign from the cosine expansion. Write $\mu$ for the vector of signed channel counts. For a triple with signed counts $a,b,c$ put
$$
 T=\begin{pmatrix}0&c&b\\c&0&a\\b&a&0\end{pmatrix}.
$$
Its block contributes the exponential with phase $\varepsilon(U^\top T U+V^\top T V)/4$, using the block variables. For real $s$ the square of its expectation is
$$
 \prod_{\lambda\in\operatorname{spec}T}
 \big[(1-i\varepsilon(1+s)\lambda/2)
      (1-i\varepsilon(1-s)\lambda/2)\big]^{-1}
$$
with multiplicities, by diagonalizing the sum and difference variables. This extends to $s=i$ by the absolutely convergent Hermite expansion and the branch near one for small $\varepsilon$ at fixed $n,m$. At $s=i$ each bracket is $1-i\varepsilon\lambda-\varepsilon^2\lambda^2/2$. Its logarithm has cubic term $-i\varepsilon^3\lambda^3/6$ and no quadratic term. Since $\operatorname{tr} T=0$ and $\operatorname{tr}T^3=6abc$, the $d$ copies give limit $\exp(i\pi abc)=(-1)^{abc}$. Multiply over the chosen triples. When no channel is sampled twice, the number of triples with nonzero product of counts is exactly the selected sum $P(n)$. All limiting products have absolute value one, and the collision probability tends to zero as $m$ grows. This proves (3).

## Transferring the signed averages

Let $p_u(t)=(1-u)/(1+ut^r)$ for $0\le u<1$. Project fresh matched blocks of $2m$ input normals onto $A_i(U)$ and $B_i(V)$, prescribing cross correlation $t^{a_i}p_u(t)$ for each matched scalar in block $i$. These are odd series of norm one, admissible by the grading argument. Conditional on the auxiliaries, the projected pairs are independent across coordinates with correlations $t^{a_i}p_u(t)\rho_i$. The input projections remain odd under grade reversal because the angles are quadratic.

Take any scalar pair with coefficients $c_n$ as above and write $J(n)=\sum_i a_i n_i$. Its new correlation is
$$
 \sum_n c_n\, t^{J(n)}p_u(t)^{|n|}B_n^*(t^r).
$$
The sum converges in coefficient norm, uniformly in $u$, because the norm of each multiplier of $c_n$ is at most one. Average with respect to $du/((1-u)\log N)$ on $[0,1-1/N]$. Each score is at most $v(q)$.

For fixed odd $j$ and positive integer $l$, averaging the score of $t^jp_u(t)^l$ gives
$$
 \frac{1}{\log N}\sum_{k<N}\frac{(-1)^k q_{j+kr}}{k+l}
 +O_l(\|q\|_\infty/\log N).
$$
In fact the weight before normalization is $\binom{k+l-1}{l-1}\int_0^{1-1/N}u^k(1-u)^{l-1}\,du$. Completing the integral to one gives $1/(k+l)$. For $k<N$ the total missing weight is at most $\binom{N+l-1}{l}/(lN^l)$ and the tail is bounded since the actual total weight equals $\log N$. Along our subsequence the result tends to $D_j$, as replacing $k+l$ by $k+1$ in the denominator costs a summable difference before normalization.

Consequently the term $t^{J(n)}p_u^{|n|}B_n^*(t^r)$ has limiting averaged score $D_{J(n)}B_n^*(-1)$, by $D_{J(n)+kr}=(-1)^kD_{J(n)}$. The absolute sums justify this passage for the series and then the sum over $n$. Now send $d$ then $m$ to infinity by (3), with the same domination. This proves the bound for (1).

Taking $a_i=1$ and selecting no triples gives $v(D)\le v(q)$. Selecting every triple gives $P(n)=\binom{|n|}3$ whose parity is $(|n|-1)/2$ modulo two for odd $|n|$. This gives $v(\chi D)\le v(q)$. Applying this last inequality with input profile $D$ gives $v(\chi D)\le v(D)$, since its signed averages at spacing $r$ are $D$. The reverse follows by using $\chi D$ as input when it has antiperiod $r$, that is when $4$ divides $r$.

When $r$ is twice an odd integer, $\chi D$ has period $r$, and the reverse inequality is left open by this argument.

## An explicit test

Take
$$
 P_0(t)=0.94259t+0.13954t^3+0.00472t^7+0.00013t^{11}.
$$
The coefficient norm of $\sin P_0$ is below $0.99997$. To check, collect powers through Taylor order nineteen and bound the remaining norm by $2P_0(1)^{21}/21!$, as in the [rational verification](period10.py). Since $P_0(1)<\pi/2$, substituting $\sin P_0$ into the correlation $2\arcsin(t)/\pi$ of common hyperplane signs realizes $2P_0/\pi$ in the coefficient closure.

Use all $a_i=j$, selecting either no triples or all triples. The two scores differ by reversing the signs of exactly the three nonlinear terms. Negating one output allows absolute values. Taking the larger proves (2).
