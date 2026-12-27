# A uniform logarithmic estimate for Hadamard gaps and the absence of finite deficient values

## Result

Fix $q>1$. Let $1\le n_1<\cdots<n_p$ be integers with $n_{i+1}\ge q n_i$, let $A,a_i$ be complex numbers, and set

$$
F(z)=A+\sum_{i=1}^p a_i z^{n_i},\qquad
\sigma=\left(\sum_{i=1}^p|a_i|^2\right)^{1/2}>0.
$$

**Theorem.** With a constant depending only on $q$,

$$
\frac1{2\pi}\int_0^{2\pi}\log^+\frac{\sigma}{|F(e^{it})|}\,dt\le C_q. \tag{1}
$$

In particular, for every analytic Hadamard gap series $f$ in the unit disc with $T(r,f)\to\infty$ as $r\uparrow1$, the Nevanlinna deficiency $\delta(w,f)$ is zero at every finite $w$. This answers T. Murai's Problem 5.71 in Hayman and Lingham.

The strategy of a uniform logarithmic estimate, Jensen's inequality and a recursion on intervals was suggested in *Solved conjectures*, issue 3335. The main point in implementing the recursion is to follow the tail norm until the first term that is large compared with its own tail. Before this happens the earlier terms vary little on the current scale, even if the original norm greatly exceeds the current tail norm. At that first large term a localized integral detects it on every remaining interval.

Write $P(t)=F(e^{it})$, including for complex $t$ in the closed upper half-plane. Write $\fint_I$ for the integral divided by the interval length. We view all boundary functions periodically on the real line.

## Local bounds for a tail

For $G(t)=\sum_{i\ge j} b_i e^{in_i t}$, write $s^2=\sum_{i\ge j}|b_i|^2$ with all sums finite. On every interval $I$ of length at least $1/n_j$,

$$
\fint_I |G|^2\le C_q s^2,\qquad \fint_I |G|^4\le C_q s^4. \tag{2}
$$

To see this, majorize the interval indicator by a fixed nonnegative smooth compactly supported bump translated and rescaled to length $|I|$. For the square of an exponential sum with frequencies $\xi_\alpha$ and coefficients $c_\alpha$, the resulting normalized integral is bounded by

$$
C\sum_{\alpha,\beta}
\frac{|c_\alpha c_\beta|}{(1+|I||\xi_\alpha-\xi_\beta|)^2}.
$$

This follows by integrating the bump by parts twice. If every frequency interval of length $n_j$ contains at most $B$ frequencies counted with multiplicity, each row of the kernel has sum $O(B)$ by grouping in intervals of length $n_j$. The inequality $2|uv|\le |u|^2+|v|^2$ now gives a bound $O(B)\sum_\alpha|c_\alpha|^2$. The single frequencies are separated by at least $(q-1)n_j$. For $G^2$ the frequencies are ordered sums $n_i+n_l$. In a window $[u,u+n_j]$ containing such a sum, $u\ge n_j$, so the larger summand lies between $u/2$ and $2u$. There are $O_q(1)$ choices for it by the gap condition and then $O_q(1)$ choices for the other by separation. This proves (2).

There is also a constant $D=D(q)\ge1$ such that for $|I|\ge D/n_j$ and every constant $c$,

$$
\fint_I |c+G|^2\ge \tfrac12(|c|^2+s^2). \tag{3}
$$

Indeed use frequencies $0,n_j,n_{j+1},\ldots$. For distinct frequencies the absolute normalized integral of the corresponding cross exponential is at most $2/(|I||\xi_\alpha-\xi_\beta|)$. Each row sum off the diagonal is $O_q(1/(|I|n_j))$. For the row at $n_i$ the preceding frequencies give at most $C_q(i-j+1)/(|I|n_i)$, and the following ones at most $C_q\sum_{l>i}1/(|I|n_l)$. The zero row has the same bound by geometric summation. Take $D$ large and apply the same product inequality.

## The first large term

Ignore zero coefficients and write

$$
\sigma_j^2=\sum_{i=j}^p|a_i|^2,\qquad
L_j(t)=A+\sum_{i<j}a_i e^{in_it}.
$$

Fix a small $\epsilon>0$ depending only on $q$, to be specified below. Let $J$ be the first index with $|a_J|\ge\epsilon\sigma_J$. It exists since the last term qualifies. For $j\le J$,

$$
\sum_{i<j}|a_i|n_i \le C_q\epsilon\sigma_j n_j. \tag{4}
$$

Indeed $\sigma_{i+1}\ge\sqrt{1-\epsilon^2}\,\sigma_i$ for $i<J$, so the bound follows by summing successive powers of $1/(q\sqrt{1-\epsilon^2})$. Take $\epsilon$ sufficiently small that this ratio is at most $q^{-1/2}$, so the constant is independent of further decreases of $\epsilon$. In particular $|L_j'|$ satisfies (4) on the closed upper half-plane.

For each $j\le J$ set $h_j=1/n_j$. At height $h_j$ the tail is bounded by

$$
|P(x+ih_j)-L_j(x+ih_j)|
\le \sigma_j\left(\sum_{r\ge0}e^{-2q^r}\right)^{1/2}. \tag{5}
$$

## Stopping an interval

Use intervals at level $j$ of length in $[Dh_j,2Dh_j)$. Fix constants $\alpha>0$ and $H\ge1$ depending only on $q$. Call such an interval $I$ stopped if at some real $x$ with $\operatorname{dist}(x,I)\le Hh_j$ one has

$$
|P(x+ih_j)|\ge\alpha\sigma_j.
$$

We first show that every stopped interval satisfies

$$
\fint_I\log^+\frac{\sigma_j}{|P(t)|}\,dt\le C_{q,H,\alpha}. \tag{6}
$$

Put $B=\sigma_j+|L_j(x)|$. Estimates (4) and (5) give $B\le |P(x+ih_j)|+C_q\sigma_j$, so $|P(x+ih_j)|/B$ is bounded below by a positive constant depending only on $q,\alpha$. The Poisson integral in the upper half-plane of $\log(|P|/B)$ at $x+ih_j$ is at least $\log(|P(x+ih_j)|/B)$ by the subharmonic inequality. Equivalently one can periodize the kernel $h_j/(\pi(h_j^2+(t-x)^2))$ to obtain the disc Poisson kernel at radius $e^{-h_j}$. The logarithmic singularities of boundary zeros are integrable.

The positive part in that integral is bounded uniformly. Indeed by (4) we have $|L_j(t)|/B\le 1+C_q|t-x|/h_j$. For $R\ge1$ estimate (2) applied to the remaining terms then gives

$$
\fint_{x-Rh_j}^{x+Rh_j}|P(t)|^2/B^2\,dt\le C_q(1+R)^2.
$$

By concavity of the logarithm applied to $1+|P|^2/B^2$, the average of $\log^+(|P|/B)$ there is $O_q(1+\log R)$. The Poisson integral is bounded by summing over the central interval and dyadic annuli, with summable bounds $O_q((1+l)2^{-l})$ at radius $2^l h_j$. The negative part therefore has bounded Poisson integral as well. On $I$ the kernel is bounded below by a positive constant depending only on $D,H$ times $1/h_j$. Since $\sigma_j\le B$, this proves (6).

At the final level $J$ every interval is stopped for suitable $\alpha,H$. We prove this uniformly in its center $x$. Write $h=h_J$ and choose a smooth function $\rho$ supported in $[-1,1]$ with integral one. For $H\ge1$ use the test function

$$
K_H(u)=i\,\frac{d}{du}\big(H^{-1}\rho(u/H)e^{-iu}\big).
$$

Its $L^1$ norm is bounded by a constant $C_\rho$ independent of $H$. With $\widehat\rho(s)=\int\rho(v)e^{-isv}\,dv$ we have

$$
\int K_H(u)e^{i\beta u}\,du=\beta\widehat\rho(H(1-\beta)).
$$

Integrate $P(x+hu+ih)$ against $K_H(u)$. The constant vanishes, and the term at $\beta=n_J h=1$ contributes $a_J e^{in_J x-1}$, of modulus at least $\epsilon\sigma_J/e$. Every other frequency ratio $\beta=n_i h$ has $|1-\beta|\ge1-1/q$. Thus $|\widehat\rho(H(1-\beta))|\le C_{q,\rho}H^{-2}$. For the lower terms the sum of $|a_i|\beta$ is at most $C_q\epsilon\sigma_J$ by (4). For the higher terms the sum of $|a_i|\beta e^{-\beta}$ is at most $C_q\sigma_J$ by geometric growth of the ratios and Cauchy–Schwarz. Choosing $H$ sufficiently large after $\epsilon$ makes the total error at most $\epsilon\sigma_J/(2e)$. Some point within $Hh$ of the center thus gives modulus at least $\epsilon\sigma_J/(2e C_\rho)$.

## A fixed proportion stops at each new level

Starting with $j=1$, whenever $j<J$ take as next level $k$ the earliest index in $(j,J]$ at which $\sigma_k\le\sigma_j/2$, or $J$ if none exists. We have

$$
\sigma_k\ge\tfrac12\sqrt{1-\epsilon^2}\,\sigma_j\ge\sigma_j/3 \tag{7}
$$

by minimality and the definition of $J$. If $k<J$, then $\sigma_k\le\sigma_j/2$. For any current interval $I$ split it by repeated bisection into equal children of lengths in $[Dh_k,2Dh_k)$, allowing zero bisections.

When $k<J$ let $x_0$ be the midpoint of $I$, $c=L_j(x_0)$, and put $B_0^2=|c|^2+\sigma_j^2$. On $I$ write

$$
P(t+ih_k)=c+\sum_{i\ge j}a_i e^{-n_i h_k}e^{in_i t}+E(t),
\quad
|E(t)|\le C_q\epsilon(D+1)\sigma_j .
$$

This is (4) on the segment from $x_0$ to $t+ih_k$. The squared norm of the coefficient list in the sum is at least

$$
e^{-2}\sum_{i=j}^{k-1}|a_i|^2
\ge \tfrac34 e^{-2}\sigma_j^2.
$$

By (3) the normalized $L^2$ norm before adding $E$ is at least $\sqrt{3/8}\,e^{-1} B_0$. Fix $\epsilon$ so small that the error costs at most half this amount, in addition to the earlier restrictions. By (2) the normalized fourth moment after adding $E$ is at most $C_q B_0^4$. It follows that for positive constants $\alpha_0,\theta$ depending only on $q$,

$$
|\{t\in I: |P(t+ih_k)|\ge\alpha_0 B_0\}|\ge\theta |I|.
$$

Indeed take $\alpha_0$ small enough that the complement contributes at most half the second moment, and apply Cauchy–Schwarz on the indicated set. Choose $H$ as in the final-level argument and $\alpha$ positive no larger than both $\alpha_0$ and $\epsilon/(2e C_\rho)$. Every child meeting the indicated set is stopped since $B_0\ge\sigma_k$. When $k=J$ all children are stopped anyway. Thus the proportion of length still continuing is at most $1-\theta$ at each step.

## Summation and deficiency

Begin on an arbitrary interval of length $Dh_1$. Retain stopped intervals and subdivide only the others as above. All points except possibly endpoints are accounted for by the finite stopping partition. At depth $l$ the sum of lengths of intervals reached is at most $(1-\theta)^l$ times the original length. On each interval stopped at this depth, (7) gives $\log(\sigma/\sigma_j)\le l\log 3$. Thus (6) bounds its average of $\log^+(\sigma/|P|)$ by $C_q+l\log 3$. The resulting sum over all depths is bounded in terms of $q$ alone. Average the bound over all starting points in one period to obtain (1).

For an infinite gap series $f(z)=\sum_i a_i z^{n_i}$ take $0<r<1$ and apply (1) to the partial sums at radius $r$ with constant term $-w$. By Fatou's lemma,

$$
\frac1{2\pi}\int_0^{2\pi}
\log^+\frac{\sigma(r)}{|f(re^{it})-w|}\,dt\le C_q,\qquad
\sigma(r)^2=\sum_i|a_i|^2r^{2n_i}.
$$

Since $f$ is analytic, $T(r,f)$ equals the mean of $\log^+ |f|$ on the circle of radius $r$. By Parseval and concavity, $T(r,f)\le\tfrac12\log(1+\sigma(r)^2)$. Thus if $T(r,f)\to\infty$, eventually $\sigma(r)\ge1$. The proximity function $m(r,1/(f-w))$ is then at most $C_q$. Its ratio to $T(r,f)$ tends to zero, proving the assertion on every finite deficiency. Equivalently, the first main theorem gives $N(r,1/(f-w))/T(r,f)\to1$.

## Context

* W. K. Hayman and E. F. Lingham, *Research Problems in Function Theory*, arXiv:1809.07200, Problem 5.71, proposed by T. Murai.
* For earlier sufficient conditions see the 2017 article of Tsuboi in *Tokyo Journal of Mathematics*, DOI 10.3836/tjm/1502179223.
* *Solved conjectures*, issue 3335, “Murai's question on deficiencies of Hadamard gap series in the disc”, for the problem and the suggested approach.

This is a written mathematical argument without formal verification or a priority claim.
