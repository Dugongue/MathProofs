# Arbitrary polynomial limits for consecutive zeta derivatives

The sharp transition in *A sharp transition for the horizontal motion of high zeta derivatives* concerns separation on a scale of order $M$. Here we resolve motion on the much smaller scale $1/\log M$. We prove a realization theorem for finite strings of consecutive derivatives. It also applies to real orders between them.

The correspondence discussed by [Binder, Pauli and Saidak, Remark 7](https://arxiv.org/pdf/1002.0362#page=6) suggests looking for paths moving by approximately $q_M$ per increment in order. In the regime of isolated strips this behavior holds uniformly by the motion theorem. The next results exclude two possible uniform extensions and give explicit examples of what replaces them.

## 1. The local operators

Write
$$
 F_k(s)=\sum_{n\ge2}(\log n)^k n^{-s},\quad
 l=\log M,\quad h=\log(1+1/M),\quad
 a=k/(M^2 l^2),\quad \sigma=k/l .
$$
For complex $k$ use the real logarithm of $\log n$ to define the powers. Let $D=d/dy$. For a polynomial $P$ of degree $r$ put
$$
                 \mathcal T_\lambda P
            = \sum_{d=0}^r(-1)^d{\lambda\choose d}D^dP.
                                                        \tag{1}
$$

**Polynomial realization theorem.** For each $r\ge1$ there is $\alpha_r>0$ with the following property. Let $M\to\infty$ through integers and $a\to\alpha\in(0,\alpha_r)$. For every monic complex polynomial $P$ of degree $r$ one can choose arbitrarily large positive heights $t=t_M$ and nonzero scalars $b_M$ such that
$$
   b_M\frac{M^s}{l^{k+\lambda}} F_{k+\lambda}(s)
       \longrightarrow \mathcal T_\lambda P(y),\qquad
                s=\sigma+it+y/l ,                       \tag{2}
$$
locally uniformly in complex $(\lambda,y)$. For $r=2$ this holds throughout $0<\alpha<a_*$, with the sharp separation threshold $2\sum_{j\ge1}e^{-a_*j^2/2}=1$ from the motion theorem. The heights can be required to exceed any prescribed sequence. For integer orders this concerns the ordinary derivatives of $\zeta$ up to their signs.

**Consequences.** In this statement $q_M=\log(1+h/l)/h\sim1/l$.

* For $P=y^r$, the limiting polynomial at order $k+1$ is $y^{r-1}(y-r)$. Thus $r$ zeros within $o(q_M)$ of a point become $r-1$ zeros within $o(q_M)$ of it and one at displacement $(r+o(1))q_M$, counting multiplicity. There are no other zeros at bounded scaled distance. Already for $r=2$ this precludes a uniform relative-error $q_M(1+o(1))$ correspondence below the separation threshold.
* Even a pairing with strictly increasing real parts and distances bounded by a fixed multiple of $q_M$ can fail. Choose $P(y)=\delta^3 Q(y/\delta)$, $Q(v)=v((v-1)^2+1)$, for a small fixed $\delta>0$. At order $k$, two of the three zeros have scaled real part $\delta+o(1)$. At the next order the two small roots solve $\delta Q(v)-Q'(v)=0$ near the distinct roots of $3v^2-4v+2$, which have real part $2/3$. For $\delta$ sufficiently small both have scaled real part below $5\delta/6$. The third root is near $3$ in the $y$ coordinate. Thus only one target is available for the two rightmost starting points, no matter which fixed distance bound is proposed.
* At simple zeros of $P$ the paths have limiting scaled order velocity
$$
     l\,\frac{ds}{dk}\ \longrightarrow\
            \frac{1}{P'(y)}\sum_{d=1}^r\frac{P^{(d)}(y)}{d}.
                                                        \tag{3}
$$
For $P=y(y-c)$ at $y=0$ this equals $1-1/c$. In particular arbitrarily large negative velocities in these units occur at simple zeros throughout the open subcritical regime.

Indeed (2) transfers finite zero counts on disks with zero-free boundaries by Rouché. At simple roots, implicit differentiation and locally uniform convergence of derivatives give (3) since $(-1)^d(d/d\lambda){\lambda\choose d}|_{\lambda=0}=-1/d$ for $d\ge1$. The base point $\sigma+it$ is fixed as $\lambda$ varies. These statements concern uniform motion on the indicated scale. They do not exclude pairings that allow substantially larger displacements.

## 2. The moments to prescribe

Set $\epsilon=h/l$, $d_j=\log(1+j/M)/h$ for $j\ge2-M$, and
$$
 w_{j,M}=\exp\{k(\log(1+\epsilon d_j)-\epsilon d_j)\}.
$$
Before scalar multiplication the left side of (2) is
$$
 \sum_{j\ge2-M} w_{j,M}\, u_{j,M}
                   (1+\epsilon d_j)^\lambda e^{-\epsilon d_j y},
       \qquad u_{j,M}=\exp(-it\log(1+j/M)).             \tag{4}
$$
For each fixed $j$, $d_j\to j$ and $w_{j,M}\to e^{-\alpha j^2/2}$. For each fixed $K>0$ the exponent defining $w_{j,M}$ is at most $C_K-K|d_j|$ uniformly for large $M$. This follows from concavity and the two tangents at fixed sufficiently large positive and negative $d$, since the exponent and its derivative converge locally uniformly to those of $-\alpha d^2/2$. As in §2 of the motion chapter, $\sum_j e^{-|d_j|}$ is bounded. Thus all fixed polynomial moments have uniformly vanishing tails as the index cutoff grows.

For arbitrary phases of modulus one there is a uniform Taylor estimate on compact $(\lambda,y)$ sets. Put
$$
                  m_d=\sum_j w_{j,M}u_{j,M}(-d_j)^d.
$$
Then (4) equals
$$
        \mathcal T_\lambda
             \left(\sum_{d=0}^r \epsilon^d m_d\,y^d/d!\right)
                           +O(\epsilon^{r+1}).          \tag{5}
$$
Indeed the coefficient of $v^d$ in $(1-v)^\lambda e^{vy}$ is $\mathcal T_\lambda(y^d/d!)$. For $|\epsilon d_j|\le1/2$ the Taylor remainder is bounded by a constant times $|\epsilon d_j|^{r+1}$. For $|\epsilon d_j|>1/2$ we have $1+\epsilon d_j\ge\log 2/l$, and the tangent bounds give an exponentially small total even with the additional factors $O(l^C(1+|d_j|)^C e^{C\epsilon |d_j|})$. This proves (5).

It suffices to arrange, up to a common phase, for some fixed $c\ne0$ and $P=\sum_{d=0}^r p_d y^d$,
$$
                  m_d=c\,d!\,p_d\,\epsilon^{r-d}
                               +o(\epsilon^r),\qquad 0\le d\le r.
                                                        \tag{6}
$$
For the quadratic case it also suffices that $m_2\to2c$ while the other conditions hold to the stated precision. We allow $c$ to vary in a compact annulus in that case.

## 3. Controlling Gaussian moments

First allow completely independent phases $u_j$, including $u_0$. The limiting moment map is
$$
               m_d^\infty=\sum_{j\in\mathbb Z}
                        e^{-\alpha j^2/2}u_j(-j)^d .
$$
We give two constructions. In each, only finitely many real parameters are varied.

**Small $\alpha$, arbitrary fixed $r$.** Write $\tau=\sqrt\alpha$ and rescale the moment outputs by $\tau^{d+1}$. Start with phases $i^j$. All rescaled moments tend to zero as $\tau\downarrow0$, by Riemann sums in each of the four residue classes. Choose $r+1$ distinct real numbers and small disjoint bounded intervals about them. In each interval of the variable $\tau j$, vary by a common angle all phases with $j\equiv0\bmod4$ and by a separate angle those with $j\equiv1\bmod4$. This gives $2(r+1)$ real parameters. The map and its first derivatives converge uniformly on bounded parameter boxes to the corresponding integral expressions. At zero the two columns for an interval $I$ are $i$ and $-1$ times the real vector
$$
        \frac14\left(\int_I e^{-x^2/2}(-x)^d\,dx\right)_{d=0}^r.
$$
The vectors are independent for sufficiently small intervals by the Vandermonde determinant after dividing by the interval lengths. Thus the limiting map takes zero to zero with invertible real derivative. By the inverse function theorem and stability on a sufficiently small closed ball, for all sufficiently small fixed $\alpha>0$ the map covers a neighborhood of zero, robustly under small uniform perturbations. Undoing the rescaling for that fixed $\alpha$, we may choose a small nonzero $c$ and prescribe (6).

For clarity, the stability used here requires only continuity of the perturbation. In local coordinates given by the invertible limiting map on a closed output ball, the perturbed map has the form $v+E(v)$. For any target $b$ in the concentric ball of half the radius, if $\sup|E|$ is smaller than half the radius, Brouwer's fixed point theorem applied to $v\mapsto b-E(v)$ gives a preimage. The estimates may depend on $\alpha$ after rescaling.

**Quadratic case, $0<\alpha<a_*$.** Take $u_{-j}=u_j$. The lengths $1,2v,2v^4,2v^9,\ldots$ for $v=e^{-\alpha/2}$ satisfy the strict polygon inequalities since $2\sum_{j\ge1}v^{j^2}>1$ and $2v<1+2v^4$. Aggregate a sufficiently small tail and form a noncollinear polygon with these lengths, then align the tail. To see existence, inscribe the finite lengths as chords on a circle. At radius half the largest length, if the sum of minor angles is at least $2\pi$, increase the radius until equality. Otherwise use the major arc on the largest side. The sum then exceeds $2\pi$ at sufficiently large radius by the strict polygon inequality, so again equality occurs.

This gives $m_0^\infty=m_1^\infty=0$, with two distinct positive indices $j,p$ whose phases are nonparallel. We can require $m_2^\infty\ne0$. If it vanishes, reflect just those two grouped vectors about their resultant. Their sum is unchanged, while their weighted sum with weights $j^2,p^2$ changes. Now vary the four angles at $\pm j,\pm p$ independently. Equal changes within a pair span the complex zeroth moment and opposite changes span the complex first moment, by nonparallelism. The derivative to $(m_0^\infty,m_1^\infty)$ is invertible. In a neighborhood where $m_2^\infty$ stays bounded away from zero we can robustly solve
$$
              m_0-\tfrac12 m_2 p_0\epsilon^2=0,\qquad
              m_1-\tfrac12 m_2 p_1\epsilon=0.            \tag{7}
$$
These are small perturbations of the two limiting equations. Here $c=m_2/2$.

## 4. From a finite phase box to multiplicative twists

The precision required by (6) is much finer than the small fixed error allowed in the stability argument. We first solve the equations exactly for completely multiplicative twists, retaining their entire tails, and only then approximate by vertical translations.

Choose a fixed $J$ large enough that the phase variations in §3 are supported on $|j|\le J$, and that all moment tails beyond $J$ are uniformly smaller than the stability margin, independently of their phases. For all sufficiently large $M$, the phases of the integers $M-J,\ldots,M+J$ can be assigned arbitrarily by a completely multiplicative function $\chi$ of modulus one. They can also be assigned continuously over the angle box used above.

Indeed for each $n=M+j$ choose a prime $p_j$ with $p_j^{v_{p_j}(n)}$ maximal among the prime powers exactly dividing $n$. These maxima tend to infinity since bounded prime powers allow only finitely many integers. The selected primes are distinct for large $M$, as a shared prime with both powers greater than $2J$ would force their smaller power to divide a nonzero difference of size at most $2J$. The matrix
$$
       \left(\frac{v_{p_j}(M+i)}{v_{p_j}(M+j)}\right)_{|i|,|j|\le J}
$$
tends to the identity. For $i\ne j$ the numerator is zero if $p_j>2J$, and otherwise it is bounded while the denominator tends to infinity along that subsequence. Inverting the matrix on real angle lifts assigns continuous angles at the selected primes, with the denominators in the matrix absorbed by dividing the prime angles accordingly. Put all other prime phases equal to one.

Use $u_{j,M}=\chi(M+j)$ in the moment equations. The moments are continuous on the entire parameter box by uniform summability. Their central blocks converge to the desired Gaussian blocks, and their tails stay within the stability margin. Hence the stability argument solves the exact targets in (6) or (7). This step remains valid regardless of how rapidly the tail varies with the parameters.

Finally for each fixed $M$ the phases $n^{-it}$ approximate $\chi(n)$ on any finite set of positive integers for arbitrarily large positive $t$. The prime logarithms in a finite set have no nontrivial integer relation by unique factorization. Integration of characters over long intervals and trigonometric polynomial approximation therefore give density on the corresponding torus. Take a second, possibly much larger, cutoff so the total moment tails are $o(\epsilon^r)$ and approximate to this precision. The phases in (4) differ from $n^{-it}$ by the common factor $M^{it}$, absorbed into $b_M$. Now (5) gives (2) upon division by the common phase times $c\epsilon^r$. $\square$
