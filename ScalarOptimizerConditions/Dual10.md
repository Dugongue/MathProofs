# Noise sensitivity and shifted multipliers at a scalar Grothendieck optimum

Write $I=1/K$ for the reciprocal real Grothendieck constant. Use independent Gaussian coordinates of arbitrary positive integer grades. The projection $\Pi_j$ retains products of Hermite polynomials with total index weighted by the grades equal to $j$. Reversal negates precisely the odd-grade coordinates. On this space let
$$
 Q_q=\sum_{j\ {\rm odd}} q_j\Pi_j,\qquad
 T_\rho=\sum_{j\ge0}\rho^j\Pi_j .
$$
A minimizing profile means $q_1=1$, $|q_j|\le1$ and
$$
 \sup_{f,g}\langle f,Q_q g\rangle=I
$$
over graded odd signs. We use [Heilman, Jones and Malavolta, Theorem 2.2 and Lemmas 3.3–3.5](https://arxiv.org/pdf/2610.10477). Such profiles exist, and there is an **exact linear mixture** of pairs of odd signs, on countably many graded inputs, satisfying
$$
 \mathbb E_\mu\langle f,T_z g\rangle=Iz,\qquad -1\le z\le1.             \tag{1}
$$
We write $\mu$ for any such mixture. By coefficient comparison it attains every minimizing profile almost surely for each fixed profile. The game bound holds also for odd tests bounded by one, by taking odd sign best responses.

## A test on the entire family of minimizing profiles

For a minimizing $q$ and positive odd $r$, form the sequence
$$
 L(q,r)_k=q_{r+2k}\qquad(k\ge0).
$$
Assume that there are minimizing profiles $q^{(i)}$, shifts $r_i$ and real weights $\beta_i$ such that
$$
 \sum_i\beta_i L(q^{(i)},r_i)= (1,0,0,\ldots),\qquad
 B=\sum_i|\beta_i|<\infty.                                      \tag{2}
$$
Finite and countable lists are allowed. In particular $B\ge1$.

**Theorem.** Under (2), for either sign $h=f,g$ of **every** exact linear mixture (1) we have, for $0<\theta\le1$,
$$
 \mathbb E_\mu[1-\langle h,T_{\cos\theta}h\rangle]\le 4\pi B\theta,\qquad
 \mathbb E_\mu\sum_{j\ge N}\|\Pi_j h\|_2^2
 \le \frac{4\pi B}{(1-e^{-1/2})\sqrt N}.                           \tag{3}
$$
The first left side is twice the averaged probability that the sign changes when each input of grade $a$ is coupled with correlation $(\cos\theta)^a$. This bounds the noise sensitivity of each side separately, even though (1) specifies only the cross correlation.

Let $q=B^{-1}\sum_i|\beta_i|q^{(i)}$, also a minimizing profile by convexity. If it satisfies $M=\sup_j\sqrt j\,|q_j|<\infty$ we then have
$$
 \mathbb E_\mu\mathbb P\{|Q_q h|\le \epsilon\}
 \le C B^3 M^2\epsilon\qquad(\epsilon>0)                          \tag{4}
$$
for an absolute constant $C$. If (2) uses just one minimizing profile at several shifts, (4) concerns that profile itself. The averages concern exact linear mixtures. The underlying estimates below apply to individual pairs as well, with their own deficits.

Condition (2) holds if a finite signed combination of shifts of minimizers is nonzero and finitely supported. Shift the combination again to bring its last nonzero entry to index zero, then rescale. Examples include

* a finite-support minimizing game, with $B=1/|q_D|$ at its top grade $D$,
* any two distinct minimizers whose coefficients agree eventually,
* a minimizing sequence of coefficients satisfying a fixed linear recurrence eventually but failing it at some earlier index. Here the recurrence acts on the sequence $(q_{1+2k})_{k\ge0}$ by a fixed polynomial in its forward shift.

For example, consider a finite sum of geometric sequences with nonzero ratios plus a nonzero finitely supported correction. A polynomial vanishing at the ratios with nonzero constant term kills the geometric terms and preserves a nonzero last coefficient of the correction. Thus an optimizer of this form would imply (3), even with an infinite tail. Conversely, if some exact linear mixture violates the order $O(\theta)$ in (3), then any two minimizers agreeing eventually are identical, and every eventual recurrence for any one of them must hold from the beginning.

## The perturbation

Fix a pair and let $\rho=\sqrt{\cos\theta}$. Put
$$
 a=1-|T_\rho f|,\quad b=1-|T_\rho g|,\qquad
 U=\mathbb E_X a,\quad W=\mathbb E_X b
$$
where $X$ denotes the original Gaussian inputs. The nonnegative functions $a,b$ are even. For each positive odd $r$, take a fresh independent copy $(\xi,\eta)$ of the linear mixture on new coordinates, multiplying all its grades by $r$. Its averaged correlation is $Iz^r$. If $s,t$ are arbitrary even tests bounded by one on the old inputs, then
$$
 T_\rho f+as\xi,\qquad T_\rho g+bt\eta
$$
are odd tests bounded by one. Pair them against any minimizing $q$ and average over the fresh mixture. The mixed terms vanish by centering. The remaining extra term is
$$
 I\sum_{k\ge0}q_{r+2k}\langle\Pi_{2k}(as),\Pi_{2k}(bt)\rangle.
$$
Indeed correlations of products on independent coordinates multiply, and coefficient sums are absolutely convergent by Cauchy–Schwarz. Reversing one fresh sign gives
$$
 I\left|\sum_{k\ge0}q_{r+2k}\langle\Pi_{2k}(as),\Pi_{2k}(bt)\rangle\right|
 \le I-\langle T_\rho f,Q_q T_\rho g\rangle .                      \tag{5}
$$
This uses neither a finite cutoff nor decay of $q$. The right side averaged over the original mixture is exactly $I(1-\rho^2)$ by (1).

Take $s=t=1$ and combine (5) using (2). Only the constant term $UW$ remains inside the signed combination. Hence
$$
 \mathbb E_\mu UW\le B(1-\rho^2)\le B\theta^2.                      \tag{6}
$$
In fact if the left sequence of (2) differs from the target by at most $\delta$ in sup norm, then
$$
 \mathbb E_\mu UW\le 2B\theta^2+\delta^2.
$$
The error is bounded by $\delta\|a\|_2\|b\|_2\le\delta\sqrt{UW}$ and one uses $2\delta\sqrt{UW}\le UW+\delta^2$.

## A lower bound for both factors

For any balanced sign $h$ put $U_h=1-\|T_\rho h\|_1$. Since $|T_\rho h|\le1$,
$$
 U_h\le 1-\langle h,T_{\cos\theta}h\rangle\le 2U_h.                \tag{7}
$$
The middle term dominates the corresponding ordinary Gaussian noise loss with all grades replaced by one, by comparing squared Hermite coefficients. The latter is twice the probability of sign disagreement under rotation by angle $\theta$. To bound it from below let $m=\lceil\pi/(2\theta)\rceil$ and take an ordinary Gaussian path $X\cos u+Y\sin u$ from $u=0$ to $\pi/2$, with $X,Y$ independent. Its endpoint signs disagree with probability $1/2$. A union bound over $m$ equal steps shows that disagreement at a single step is at least $1/(2m)$. This probability is nondecreasing in the angle up to $\pi/2$ by the ordinary autocorrelation expansion. Since $m\le\pi/\theta$, (7) gives $U_h\ge\theta/(2\pi)$. Graded oddness ensures balance. Thus (6) implies $\mathbb E_\mu U,\mathbb E_\mu W\le 2\pi B\theta$, proving the first bound in (3). For the second take $\theta=1/\sqrt N$ and use $\cos\theta\le e^{-\theta^2/2}$.

## Small values of the response

For each profile $q^{(i)}$ put $A_i=Q_{q^{(i)}}g$ and $A_{i,\rho}=T_\rho A_i$. In the perturbation use the original $f$ on the complement of an even event $E$, replacing it by $\xi$ on $E$. Keep the second test $T_\rho g+b\eta$. The same comparison with both choices of fresh sign gives
$$
 I\left|\sum_{k\ge0}q^{(i)}_{r_i+2k}\langle\Pi_{2k}\mathbf1_E,\Pi_{2k}b\rangle\right|
 \le I-\langle f,A_{i,\rho}\rangle+\mathbb E_X[\mathbf1_E f A_{i,\rho}].     \tag{8}
$$
Write $A=Q_qg$ for the stated convex combination and $A_\rho=T_\rho A$. Combining as before yields
$$
 I W\mathbb P(E)\le B\left(I-\langle f,A_\rho\rangle+
 \mathbb E_X[\mathbf1_E f A_\rho]\right).
$$

For the even event $E=\{|A_\rho|\le I\theta/(4\pi B)\}$, use $W\ge\theta/(2\pi)$ and average over the original mixture. Since $\mathbb E_\mu\langle f,A_\rho\rangle=I\rho$, we obtain
$$
 \mathbb E_\mu \mathbb P(E)
 \le \frac{4\pi B}{\theta}(1-\rho)\le4\pi B\theta .                \tag{9}
$$
This smoothed estimate does not require a decay assumption.

Under the stated assumption on $M$,
$$
 \begin{aligned}
 \|A-A_\rho\|_2^2
 &\le M^2\sum_{d\ {\rm odd}}\frac{(1-\rho^d)^2}{d}\|\Pi_dg\|_2^2\\
 &\le M^2(1-\rho)(1-\langle g,T_{\rho^2}g\rangle).
 \end{aligned}
$$
Here $1-\rho^d\le d(1-\rho)$ and $1-\rho^d\le1-\rho^{2d}$. Keep the bound for each pair separately. By (7) the right side is at most $2M^2\theta^2 W$. In the combined inequality preceding (9) now choose $E=\{|A|\le\epsilon\}$ with $\epsilon=I\theta/(4\pi B)$. Write $p=\mathbb P_X(E)$ and $\delta=I-\langle f,A_\rho\rangle\ge0$. Cauchy–Schwarz gives
$$
 I W p\le B\delta+B\epsilon p+\sqrt2 BM\theta\sqrt{Wp}.
$$
The middle term is at most $IWp/2$ by $W\ge\theta/(2\pi)$. Bound the last term by $IWp/4+2B^2M^2\theta^2/I$. Averaging and using $\mathbb E_\mu\delta=I(1-\rho)$ gives $\mathbb E_\mu Wp\le C B^2M^2\theta^2$, since $I>1/2$ by the Krivine bound and $B,M\ge1$. Divide using $W\ge\theta/(2\pi)$ and substitute $\theta=4\pi B\epsilon/I$ to obtain (4). For larger $\epsilon$ increase the absolute constant. Interchange the sides for the other sign.

The estimate also transfers from this $q$ to any minimizing $q'=\lambda q+(1-\lambda)q''$, $0<\lambda\le1$, with $q''$ minimizing. Indeed almost every original pair attains both games, so $fQ_qg=|Q_qg|$ and $fQ_{q''}g=|Q_{q''}g|$ almost everywhere. Thus $|Q_{q'}g|\ge\lambda|Q_qg|$, giving (4) with a factor $1/\lambda$.

No assertion that (2) holds for all optimizers is needed for (5) or (8). Resolving that condition in general and determining the exact value of $K$ remain open here.
