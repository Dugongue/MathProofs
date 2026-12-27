# Positive noise tests for real Grothendieck optimizers

Write $I=1/K$ for the reciprocal real Grothendieck constant. We give necessary conditions for a minimizing Hermite game, including games formed from real noise operators alone. A positive noise operator obtained from the shifted coefficients suffices for the main estimates. There need not be any way to isolate the constant coefficient by shifts.

## 1. Statement

On graded Gaussian space each independent standard normal coordinate has a positive integer grade. Reversal changes the signs of the odd-grade coordinates. Write $\Pi_j$ for projection to Hermite products of total index weighted by the grades equal to $j$, and put
$$
 T_t=\sum_{j\ge0}t^j\Pi_j,\qquad Q=\sum_{j\ {\rm odd}}q_j\Pi_j.
$$
Thus $T_t$ averages over a copy with corresponding inputs of grade $r$ correlated by $t^r$. Use [Heilman, Jones and Malavolta, Theorem 2.2 and Lemmas 3.3–3.5](https://arxiv.org/pdf/2610.10477). There exist minimizing profiles $q_1=1$, $|q_j|\le1$ with $\sup_{f,g}\langle f,Qg\rangle=I$ over odd signs on arbitrarily many graded inputs. There are also exact linear mixtures $\mu$ of odd sign pairs on countably many such inputs, meaning
$$
 \mathbb E_\mu\langle f,T_zg\rangle=Iz\qquad (-1\le z\le1).
$$
The same game bound applies to odd tests bounded by one, by taking successive sign best responses.

Fix any minimizing $q$ and any such $\mu$. For $h=f$ or $g$, write
$$
 D_h(\theta)=\mathbb E_\mu(1-\langle h,T_{\cos\theta}h\rangle),\qquad
 P_h(\epsilon)=\mathbb E_\mu\mathbb P_X(|Qh|\le\epsilon).
$$
The first quantity is twice the averaged probability of sign disagreement.

**Theorem 1.** Suppose there are real coefficients $\beta_r$ indexed by positive odd $r$, with $B=\sum|\beta_r|<\infty$, and a probability measure $\pi$ on $[0,1]$ such that
$$
 \sum_{r\ {\rm odd}}\beta_r q_{r+2k}=\int t^{2k}\,d\pi(t)\qquad(k\ge0).          \tag{1}
$$
For $k=0$ the integrand is one everywhere. Suppose $\pi([0,u])>0$ for some $0<u<1$. For every $0<p<1-u^2$,
$$
 D_h(\theta)=O(\theta^p).
$$
If $M=\sup_{j\ {\rm odd}}j|q_j|<\infty$, then also
$$
 P_h(\epsilon)=O(\epsilon^{p/(2-p)}).
$$
When $\pi([0,u])\ge c u^\alpha$ for all sufficiently small $u>0$ with $c>0$, $\alpha\ge0$, the respective estimates improve to
$$
 D_h(\theta)=O\big(\theta\log^{\alpha/2}(2/\theta)\big),\qquad
 P_h(\epsilon)=O\big(\epsilon\log^\alpha(2/\epsilon)\big)
$$
with the same assumption on $M$ for the second bound. The estimates are uniform over the exact mixtures, with constants allowed to depend on the displayed parameters and coefficient bounds.

One example for (1) is $q_j=\int_{(0,1]}t^j\,d\nu(t)$ for a finite signed measure such that $tP(t^2)\,d\nu(t)$ is nonnegative and nonzero for some polynomial $P$. Normalize that measure to get $\pi$ and divide the coefficients of $P$ by the same normalizing mass. This includes densities with finitely many sign changes. For instance a density of absolute value bounded below near zero and supported away from one, with finitely many sign changes, allows $P(0)\ne0$ and $\alpha=2$. No summable signed combination of these shifts can isolate the constant sequence position. Such a combination would produce a finite signed measure on $(0,1]$ with mass one and all positive even moments zero, impossible by integrating $1-(1-t^2)^n$ and passing to the limit.

**Theorem 2.** Suppose
$$
 q_j=\sum_{i=1}^m b_i t_i^j,\qquad 0<t_1<\cdots<t_m<1,\qquad b_i\ne0.
$$
Then Theorem 1 applies with $u=t_1$. If in addition
$$
 \Delta=\min_{\sigma_i=\pm1}\left|\sum_i b_i\sigma_i\right|>0,
$$
then
$$
 D_h(\theta)=O(\theta),\qquad P_h(\epsilon)=O(\epsilon).           \tag{2}
$$
In particular, with this noncancellation condition, both signs have averaged Hermite tail mass $O(N^{-1/2})$ in grades $j\ge N$. This follows by taking $\theta=1/\sqrt N$ and using $(\cos\theta)^N\le e^{-1/2}$.

The conclusions are conditional. The proofs neither establish that a minimizing profile admits (1) nor evaluate $K$.

## 2. The comparison with fresh signs

Let $0<\theta\le1$, $\rho=\sqrt{\cos\theta}$. For each pair set
$$
 a=1-|T_\rho f|,\quad b=1-|T_\rho g|,\quad A=Qg,\quad A_\rho=T_\rho A.
$$
Use $\mathbb E$ without subscripts for the joint average over the original mixture and Gaussian inputs. We claim
$$
 \mathbb E\left[a\int T_t b\,d\pi(t)\right]\le B\theta^2,\qquad
 \mathbb E[a |A_\rho|]\le I\theta^2.                              \tag{3}
$$
For any even event $E$ in the inputs, allowed to depend measurably on the pair,
$$
 I\mathbb E\left[\mathbf1_E\int T_t b\,d\pi(t)\right]
 \le B\left(I(1-\rho)+\mathbb E[\mathbf1_E |A_\rho|]\right).       \tag{4}
$$

For the first comparison take a fresh independent pair $(\xi,\eta)$ from the exact linear mixture with all its grades multiplied by odd $r$. Its averaged correlation is $Iz^r$. The two tests
$$
 T_\rho f\pm a\xi,\qquad T_\rho g+b\eta
$$
are odd and bounded by one. Pair them against $Q$, averaging over the fresh mixture. The mixed terms vanish by centering. The extra term is
$$
 \pm I\sum_{k\ge0}q_{r+2k}\langle\Pi_{2k}a,\Pi_{2k}b\rangle,
$$
since the correlations of products on independent inputs multiply. The series are absolutely summable by Parseval and Cauchy–Schwarz. Its absolute value is at most $I-\langle T_\rho f,Q T_\rho g\rangle$. Combine with weights $\beta_r$ and apply (1). The average of the last deficit is $I(1-\rho^2)$ by coefficient comparison in the exact linear mixture. This proves the first inequality in (3). The second follows by replacing the first smoothed sign by a best response to the second, since $|A_\rho|-(T_\rho f) A_\rho\ge a|A_\rho|$.

For (4) instead take the first test to be $f$ off $E$ and $\pm\xi$ on $E$. The same proof replaces $a$ by $\mathbf1_E$ in the extra term and gives the deficit $I-\langle f,A_\rho\rangle+\mathbb E_X[\mathbf1_E f A_\rho]$. Averaging proves (4).

Under the bound on $M$, let $E=\{|A|\le\epsilon\}$ and $s=\mathbb P(E)$ including the mixture average. Since $1-\rho^j\le j(1-\rho)$,
$$
 \|A-A_\rho\|_2\le M(1-\rho)\le M\theta^2,
$$
so (4) implies
$$
 \mathbb E\left[\mathbf1_E\int T_t b\,d\pi(t)\right]
 \le C B\big((1+M)\theta^2+\epsilon s\big).                      \tag{5}
$$
Here $C$ is absolute since $I>1/2$ by Krivine's bound.

## 3. A conditional angular estimate

For each $0\le t<1$,
$$
 T_t b\ \ge\ \frac{\theta}{2\pi}\big(1-(T_{t\rho}g)^2\big).        \tag{6}
$$
To prove it, $b\ge(1-(T_\rho g)^2)/2$. Conditional on $X$, sample $Y$ by noise $t$ from $X$, and then independently $Y_1,Y_2$ by noise $\rho$ from $Y$. In each grade $r$, conditional on $X$ the two final inputs have common mean $(t\rho)^r X_a$, common variance $1-(t\rho)^{2r}$ and correlation
$$
 \frac{\rho^{2r}(1-t^{2r})}{1-(t\rho)^{2r}}\le\cos\theta .
$$
After standardizing, their sign disagreement dominates disagreement using common correlation $\cos\theta$ in every coordinate. This follows from the ordinary Hermite expansion of the conditional sign and nonnegativity of its autocorrelation coefficients. For clarity the sign tested on the standardized input $Z$ is $g$ evaluated on the common conditional mean plus the diagonal matrix of conditional standard deviations times $Z$.

Connect two independent standard Gaussian inputs by the path $Z\cos v+Z'\sin v$, $0\le v\le\pi/2$. Their signs disagree with probability $(1-(T_{t\rho}g)^2)/2$ conditionally on $X$. Divide the path into $m=\lceil\pi/(2\theta)\rceil\le\pi/\theta$ equal pieces and use the union bound. Each step has disagreement at most that of the conditional pair, again by nonnegative Hermite weights. This proves (6). All conditional assertions may be taken almost everywhere, including on countable products.

## 4. The lower tail of the conditional variance

For $t\le u<1$ put $J_t=1-(T_{t\rho}g)^2$. For $0<p<1-u^2$,
$$
 \mathbb E_X J_t^{-p/(1-p)}\le C_{u,p}                             \tag{7}
$$
uniformly in the sign, the grades and the parameters $t,\rho$. Also for $0<u\le1/2$,
$$
 \mathbb P_X(J_t<1/2)\le 2e^{-c_0/u^2}                            \tag{8}
$$
for an absolute $c_0>0$.

Here is a derivation. Write $\Phi$ for the standard normal distribution function. In finite dimension the function
$$
 H=\Phi^{-1}\left(\frac{1+T_{t\rho}g}{2}\right)
$$
has Lipschitz constant at most $L=u/\sqrt{1-u^2}$ and median zero. Indeed the sign is balanced by graded oddness, and the smoothed probability is strictly between zero and one. Differentiating the Gaussian density in a unit direction gives the expectation of the indicator against a centered Gaussian linear form with standard deviation at most $L$. At fixed probability $v$ the absolute value is at most $L\Phi'(\Phi^{-1}(v))$ by choosing the top or bottom tail of that linear form. Apply the chain rule, and use graded oddness for the median. Gaussian isoperimetry, as reviewed in [Mossel and Neeman, Section 1](https://arxiv.org/pdf/1202.4124), yields
$$
 \mathbb P_X(|H|\ge y)\le 2\big(1-\Phi(y/L)\big)\qquad(y>0).
$$
Since $J_t=4\Phi(H)\Phi(-H)\ge2\Phi(-|H|)$ and $\Phi(-y)\ge c(1+y)^{-1}e^{-y^2/2}$ for $y\ge0$, this proves (7) whenever $p/(1-p)<1/L^2$, as well as (8). The Gaussian tail lower bound follows by integration over $[y,y+1/(1+y)]$. To pass to countably many variables, approximate the sign by odd signs on finite blocks using conditional expectations and odd tie breaking. The smoothed functions converge in $L^2$ and along a subsequence almost surely. Apply Fatou's lemma for (7) and the open-set lower bound for probabilities in (8).

## 5. Proof of Theorem 1

Write $w=\pi([0,u])$ and $J=w^{-1}\int_{[0,u]} J_t\,d\pi(t)$. For any measurable $0\le D\le1$ on the original mixture and Gaussian inputs, Hölder's inequality and (7) give
$$
 \mathbb E D\le (\mathbb E[D J])^p
                 \big(\mathbb E[J^{-p/(1-p)}]\big)^{1-p}
 \le C_{u,p}'(\mathbb E[D J])^p
$$
using Jensen for the inverse moment. Since $T_t b\ge0$, (6) gives $\int T_t b\,d\pi(t)\ge w\theta J/(2\pi)$. Take $D=a$ in this bound and (3). Then $\mathbb E a\le C\theta^p$ and
$$
 D_f(\theta)=\mathbb E[1-(T_\rho f)^2]\le2\mathbb E a .
$$
Take $D=\mathbf1_E$ and use (5) to get $s^{1/p}\le C(\theta+\epsilon s/\theta)$. Choosing $\theta=\sqrt{\epsilon s}$ for $s>0$ and $\epsilon\le1$ gives $s\le C'\epsilon^{p/(2-p)}$.

Under the lower mass condition use instead $\mathbb E D\le 2\mathbb E[D J]+2e^{-c_0/u^2}$, by applying (8) before averaging over $t\le u$. For $D=a$ choose $u^2=c_0/\log(2/\theta)$ for small $\theta$. This yields $\mathbb E a=O(\theta\log^{\alpha/2}(2/\theta))$. For $D=\mathbf1_E$ choose $u^2=c_0/\log(2/\epsilon)$ and $\theta=\epsilon\log^{\alpha/2}(2/\epsilon)$ for small $\epsilon$. From (5) we have
$$
 s\le C\log^{\alpha/2}(2/\epsilon)\left(\theta+\epsilon s/\theta\right)+\epsilon.
$$
Increase $\theta$ by a fixed factor greater than $2C$ to absorb the term containing $s$. This gives $s=O(\epsilon\log^\alpha(2/\epsilon))$. Interchanging $f,g$ completes the proof.

## 6. Finite noise mixtures

For Theorem 2 choose a polynomial $P_i$ with $b_j t_j P_i(t_j^2)=\mathbf1_{i=j}$ by interpolation. The coefficients of $P_i$ in ascending powers give the $\beta_1,\beta_3,\ldots$ in (1), with $\pi$ the point mass at $t_i$. Also $M<\infty$ by exponential decay.

Suppose $\Delta>0$. Abbreviate $z_i=T_{t_i\rho}g$. Then
$$
 A_\rho=\sum_i b_i z_i,\qquad
 \Delta\le |A_\rho|+\sum_i|b_i|(1-z_i^2)
 \le |A_\rho|+\frac{2\pi}{\theta}\sum_i |b_i| T_{t_i} b.
$$
The first inequality uses the signs nearest to the $z_i$, the second uses (6). Multiplying by $a$ and applying (3) for each atom proves $\mathbb E a=O(\theta)$. For $E=\{|A|\le\epsilon\}$ multiply instead by $\mathbf1_E$ and apply (5). This gives
$$
 \Delta s\le \epsilon s+M\theta^2+C'\big(\theta+\epsilon s/\theta\big).
$$
For small $\epsilon$ choose $\theta=4(1+C')\epsilon/\Delta$ and absorb both terms containing $s$. Thus $s=O(\epsilon)$. The argument applies on both sides.

For completeness, in this discrete case the impossibility of isolating the constant term can also be seen by linear algebra. In the finite mixture of Theorem 2 a signed summable combination of shifts equal to $(1,0,0,\ldots)$ would give $\sum_i c_i(t_i^2)^k=\mathbf1_{k=0}$ for suitable $c_i$. The equations $1\le k\le m$ form a nonsingular Vandermonde system and force all $c_i=0$, a contradiction.
