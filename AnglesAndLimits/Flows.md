# The exact growing derivative window for a relative heat profile of Navier–Stokes flow

Consider the unforced incompressible equations at viscosity one on $\mathbb R^3$. Put $H_t=e^{t\Delta}$, $\|v\|_s=\||D|^s v\|_{L^2}$, with $|D|=\sqrt{-\Delta}$, and use real solenoidal data. All logarithms are natural.

**Theorem 1.** Let $W(t)\ge0$ be any nondecreasing finite-valued function for $t\ge2$. The following statements are equivalent.

1. For every finite-energy Leray–Hopf solution $u$ there is a single $g\in L^2$ with bounded Fourier support such that, on the regular tail,
   $$
   \|u(t)-H_tg\|_s\le o(1)\|H_tg\|_s
   \qquad(0\le s\le W(t))
   \tag{1}
   $$
   with one error tending to zero uniformly over these real orders.
2. Even just for all sufficiently small $H^4$ data, (1) holds for integer orders, allowing arbitrary $g\in L^2$.
3. The window satisfies
   $$
   W(t)\le\frac{\log t}{4\log2}
       +\frac{3\log\log t}{2\log2}+O(1).
   \tag{2}
   $$

No lower decay bound or restriction on spectral gaps is imposed. Section 8 proves the same sharp window for all mixed time and space derivatives with total parabolic order at most $W(t)$. For an eventually zero solution take $g=0$. The positive implication also works without monotonicity. Failure of (2) gives arbitrarily small global regular examples that defeat every choice of heat profile.

In fact one can use the same profile for the full estimate
$$
\|u(t)-H_tg\|_s
\le \left[o(1)t^{-1/4}\frac{2^s}{(1+s)^{3/2}}
             +O_u(t^{-1/50})\right]\|H_tg\|_s,
\quad 0\le s\le0.37\log t .
\tag{3}
$$
The little-oh here is uniform. At bounded orders the second term can be replaced by $o(t^{-1/2})$ for a fixed bounded range. Every nonzero prescribed $g\in L^2$ can be realized in these estimates by some global regular solution starting arbitrarily small in $H^4$, dispensing with the bounded Fourier support requirement on that $g$.

**Theorem 2.** On the regular tail there is a convergent expansion in homogeneous terms $U_n(h,t-T)$ of one datum $h$ at a restart time $T$, with $U_1=H_{t-T}h$. For every fixed $N\ge1$ and bounded range of $s\ge0$,
$$
\left\|u(t)-\sum_{n=1}^N U_n(h,t-T)\right\|_s
  \le o(t^{-N/4})\|H_{t-T} h\|_s .
\tag{4}
$$
The same $T,h$ and the same expansion work for all $N$.

For background on estimates from a prescribed energy decay see [Schonbek and Wiegner](https://www.cambridge.org/core/journals/proceedings-of-the-royal-society-of-edinburgh-section-a-mathematics/article/abs/on-the-decay-of-higherorder-norms-of-the-solutions-of-navierstokes-equations/DCF618FD7775D3CE141A7097BBBB64B8). We build on the [relative heat profile](../EverywhereLocal/Heat.md) and [derivative hierarchy](../OneCubicAndOneSensor/Hierarchy.md), using the latter's change of data. The previous growing range there is a small constant times $\log t/\log\log t$. Two additional effects determine (2). In a large interaction tree sufficiently many leaves must occupy thin radial shells. For the remaining quadratic interaction the incompressibility constraint suppresses nearly parallel frequencies, precisely where high derivatives amplify their sum the most. The converse tests consistency at two times on each of a sparse sequence of scales, in the spirit of [late profile sampling](../ProjectiveSchemesAndLimits/Sampling.md). All arguments concern late regular evolution and assert no regularity before the restart.

## 1. Frequency trees

Here are the construction and estimates from Sections 2–3 and 6 of the derivative hierarchy that we will need. Fourier transforms are unitary with phase $-ix\cdot\xi$. Write
$$
B(\eta)=|\widehat h(\eta)|/|\eta|,\quad b=\|B\|_{L^1},\quad
A_s(\eta)=|\eta|^s e^{-t|\eta|^2}|\widehat h(\eta)|,\quad
M_s(t)=\|A_s\|_{L^2}.
$$
Cauchy–Schwarz inside and outside a ball gives $b\lesssim\|h\|_{H^1}$.

Use ordered full binary trees with $n$ input leaves. A leaf at $\eta_i$ has label $\rho_i=|\eta_i|$ and contributes $e^{-t\rho_i^2}\widehat h(\eta_i)$. At an internal vertex the output frequency is the sum of the descendant frequencies. Put $\lambda$ equal to its squared norm, and write $r\ge q$ for the two child labels. Set
$$
\theta=r^2-\frac{q}{8r}(r^2-q^2),\qquad
a_v^2=\begin{cases}\theta&\lambda<2r^2,\\r^2&\lambda\ge2r^2.\end{cases}
$$
With input frequencies held fixed, apply the Fourier multiplier of $-\mathbb P\operatorname{div}$ to the ordered tensor product of the child contributions, absorbing the Fourier normalization into the multiplier. Here $\mathbb P$ is the Leray projection. Integrate the result at time $\tau$ against $e^{-\lambda(t-\tau)}$ from $0$ to $t$ for $\lambda\ge\theta$, and from infinity to $t$ otherwise. At the root integrate over $\sum\eta_i=\xi$ by convolution. Sum over trees of size $n$ to define $U_n$. Zero frequencies of individual leaves can be discarded as null sets.

For root label $a$ and $n\ge2$ the absolute integrand is bounded by
$$
 C^n a e^{-t(a^2+D)}\prod_i B(\eta_i),
 \qquad
 D=\begin{cases}
 \frac12\min(\lambda-\theta,r^2+q^2-\theta)&\theta\le\lambda<2r^2,\\
 q^2/2&\text{otherwise},
 \end{cases}
\tag{5}
$$
using the last interaction for $D$. Indeed $r^2+q^2-\theta\ge rq/8$. In the backward integral the child rates sum to at least $r^2+q^2$, and in the forward integral the two rates after factoring out $a_v^2$ are nonnegative. Reserve half of each for decay and integrate using the larger, at least $rq/8$ before halving, or at least $\lambda/2$ for $\lambda\ge2r^2$. Including the multiplier costs at most $C/q\le C'a_v/(rq)$ at every vertex. Internal labels telescope. Also $|\xi|\le n a$ by induction, using $a_v\ge\sqrt{7/8}\,r$ and, in the second case for $a_v$, adding child frequency bounds.

We use the following existence conclusion of the cited tree construction. For $h$ small in $H^1$, $\sum_n U_n(h,t)$ is the global mild solution with datum $\mathcal W(h)=\sum_n U_n(h,0)$, an analytic diffeomorphism near zero in $H^1$ and separately in $H^4$. Briefly, (5) without decay puts one largest frequency in $L^2$ and the others in $L^1$ with weight $1/|\eta|$, giving absolute convergence in either space as the tree count is at most $4^{n-1}$. Both integration rules satisfy the forward equation with the actual value at zero, so summing the root identities gives the mild equation, as detailed in Section 2 of the hierarchy. The linear term of $\mathcal W$ is the identity. By the small strong restart and weak–strong uniqueness argument of Section 4 of the relative profile proof, any Leray–Hopf flow agrees after some time $T$ with one of these solutions at elapsed time $t-T$, with $h$ as small as needed. Until Section 5 all times below are elapsed times.

## 2. Thin shells along short paths

At each vertex go to the smaller child with probability $p=q/(4r)$, to the larger with probability $1-p$. Write $P_v$ for the probability of reaching $v$, $w_i$ for that of leaf $i$ and $G=\prod_i\rho_i^{w_i}$. The local discrepancy in squared labels is at least $\tfrac p2(r^2-q^2)$, so
$$
a^2=\sum_i w_i\rho_i^2+\Gamma,\qquad
\Gamma\ge\sum_v P_v\frac{q}{8r}(r^2-q^2).
\tag{6}
$$
We sum here over internal vertices. The local discrepancy of log labels is at most $p\log(r/q)$, bounded both by $1/(4e)$ and by the binary entropy of $p$. Telescoping and using the entropy bound $\log n$ on the leaves gives
$$
a/G\le E_n=\min(n,\exp((n-1)/(4e))).
$$
Use weighted arithmetic-geometric means on $\rho_i^{s+1}e^{-t\rho_i^2}$ and discard the resulting weights only after taking that mean. Then (5) with the factor $|\xi|^s$ is bounded by
$$
 C^n (n E_n)^s e^{-t(\Gamma+D)}
 \sum_i A_s(\eta_i)\prod_{j\ne i}B(\eta_j).
\tag{7}
$$
Indeed $a|\xi|^s/G^{s+1}\le E_n(n E_n)^s$ and $E_n$ is absorbed in $C^n$. One may use the exact ratio $|\xi|/G$ instead of $n E_n$.

**Localization.** For some absolute $C_0>1$, every leaf at depth at most $d$ satisfies
$$
 \rho_i^2\le C_0^d\Gamma\quad\text{or}\quad
 |\rho_i^2-a^2|\le C_0^d\Gamma.
\tag{8}
$$
Follow its path from the root. Until the first step going to a child of size $q<r/2$ (meaning label size), every step has probability at least $1/8$. For a step to the larger child, the change in squared label is at most $q(r^2-q^2)/(8r)$. For a step to the smaller one with $q\ge r/2$, the change is at most sixteen times this quantity. Thus (6) bounds the total change if there is no exceptional step. At the first exceptional step (6) gives $\Gamma\gtrsim8^{-d} q^2$. All later descendants have label at most $(8/7)^{d/2}q$ by the lower bound on parent labels. This proves (8).

Decompose $t\Gamma$ into intervals $[l,l+1)$ for integers $l\ge0$, paying $e^{-l}$. Put $L=C_0^d(l+1)/t$. Among the selected leaves of depth at most $d$ call those with $\rho_i^2\le2L$ low, the others high. All high leaves have squared radii in a common interval of length $2L$. More precisely, group by $\lfloor a^2/L\rfloor=k$, so high leaves lie in
$$
 \Omega_k=\{\eta:|\eta|^2>2L,\quad(k-1)L\le|\eta|^2\le(k+2)L\}.
$$
These sets have bounded overlap. For the low ball or any one $\Omega_k$, denoted $F$,
$$
 \|1_F B\|_{L^1}\le C L^{1/4}\|1_F\widehat h\|_{L^2}.
\tag{9}
$$
This follows by integrating $|\eta|^{-2}$ in polar coordinates. The same estimate applies with $A_s/|\eta|$ in place of $B$ and $A_s$ on the right.

**Full gain for fixed size.** For any fixed $n\ge2$ every tree is bounded in norm $s$ by
$$
 C_n(n E_n)^s t^{-(n-1)/4}M_s(t)\|h\|_0^{n-1}.
\tag{10}
$$
Choose $d=n$ and fix the distinguished index $i$ of (7). On each low/high pattern put $A_s$ in $L^2$ and all other factors in $L^1$ by (9), using Young's convolution inequality. If no leaf is high, do not split by $k$. If at least two are high, sum over $k$ by Cauchy–Schwarz on the two localized $L^2$ norms, including the norm of $A_s$ when applicable. If just one leaf is high, leave it unrestricted without splitting by $k$. When it is $i$, the same bound follows. Otherwise, for that leaf $j$ transfer its reciprocal radius to $i$ using $1/\rho_j\le1/\rho_i$. Put $|\widehat h(\eta_j)|$ in $L^2$ and $A_s/\rho_i$ in $L^1$ by (9). Summation of $e^{-l}(l+1)^{(n-1)/4}$ proves (10).

For fixed $h$ the bound is little-oh of the displayed scale as $t\to\infty$, uniformly after factoring out $(nE_n)^s M_s(t)$. In fact any $B$ put in $L^1$ via (9) gains a vanishing factor at fixed $l$. On low balls use absolute continuity. For high shells with $k$ bounded do the same, and for large $k$ use the extra factor $O(k^{-1/4})$ in (9) from the radial interval length. This works also when summing by Cauchy–Schwarz. The only remaining case is the transfer with $n=2$. On $\rho_j\le\epsilon$ use the small norm of $\widehat h$ there. On $\rho_j>\epsilon$ leave its denominator in place at a cost $\epsilon^{-1}$ and use $\|1_{\rm low}A_s\|_{L^1}\lesssim L^{3/4}M_s(t)$ instead. First send $t$ to infinity then $\epsilon$ to zero. Domination in $l$ follows from the original bound.

## 3. Summing the large trees

Fix a nonnegative integer $N$. For all large $n$ take $m=N+\lceil8\log n\rceil$. There are at least $m+2$ leaves of depth at most
$$
 d=m+2+\lceil\log_2 n\rceil.
$$
Indeed if the height is less than $m+2$ take any such leaves. Otherwise, along the first $m+2$ steps of a longest path use one leaf in each sibling subtree. Every binary subtree of at most $n$ leaves has minimum depth at most $\log_2 n$.

For each term of (7) select $m+1$ such leaves other than $i$. Use (8) just on them. Put $A_s$ in $L^2$. Obtain $m$ factors $L^{1/4}\|h\|_0$ from (9) and bound every remaining factor by $b$ in $L^1$. If there are at least two high leaves among the selected ones, retain two in the $m$ and use Cauchy–Schwarz in $k$ as before. If there is just one, discard the restriction on that one and use the $m$ low leaves. Thus there is no transfer in this estimate.

Including the choices of $i$, patterns, trees and summation over $l$, the total degree $n$ contribution is bounded by
$$
 C_N C^n n^{2s} t^{-m/4} M_s(t)
       \max(b,\|h\|_0)^{n-1}.
\tag{11}
$$
Here $C$ is independent of $N$. Indeed the extra factors $C_0^{dm/4}$ and $\sum_l e^{-l}(l+1)^{m/4}$ cost at most $\exp(C'(1+N^2+\log^2 n))$, which fits this bound. For $0\le s\le0.37\log t$ the factor $n^{2s}$ is absorbed by $t^{-(m-N)/4}$ with a further gain $t^{-\log n}$. We take $h$ small enough to sum geometrically.

For bounded $s$, (10) on the finitely many remaining sizes $n>N$ and (11) prove (4) at elapsed time $t$. For the growing range take $N=0$ and sum sizes $n\ge3$. In (10) use
$$
 \frac{\log(n E_n)}{n-1}\le\frac{\log3}{2}+\frac1{4e}<0.643 .
$$
Hence $(n E_n)^s t^{-(n-1)/4}\le t^{-1/50}$ for $n\ge3$ in that range. Together the terms of degree at least three are $O_h(t^{-1/50})M_s(t)$.

## 4. The quadratic term

We prove uniformly for all $s\ge0$ that the degree two term has norm $s$ bounded by
$$
 o(1)\, t^{-1/4}\frac{2^s}{(1+s)^{3/2}} M_s(t).
\tag{12}
$$
Let $x=q/r$ and $\vartheta\in[0,\pi]$ be the angle of the two inputs. The ratio used in (7) satisfies
$$
 \frac{|\xi|}{G}
 =\sqrt{(1+x)^2-2x(1-\cos\vartheta)}\,x^{-x/4}
 \le 2\exp[-(1-x)/4].
$$
Indeed the logarithmic derivative of $(1+x)x^{-x/4}$ is at least $1/4$. Outside $x\ge3/4$, $\vartheta\le1/2$, this ratio is bounded by a constant strictly less than two, by the formula and compactness including its limit at zero. Apply the proof of (10) with that constant replacing $n E_n$. This proves (12) there.

In the remaining region $\lambda\ge2r^2$, hence $D=q^2/2\gtrsim|\xi|^2$. Also $|\xi|/G\le2\exp[-c(1-x+\vartheta^2)]$ by the same formula. In (5) we gain a further factor $C\vartheta$, since the divergence multiplier contracts one solenoidal vector against the other frequency, whose orthogonal component costs at most $r\sin\vartheta$. Put $R=|\xi|$, $S=1+s$ and write the inputs as $\xi/2\pm(v\xi/R+w)$ where $w\perp\xi$. Then
$$
 1-x\asymp |v|/R,\qquad \vartheta\asymp |w|/R
$$
by the difference of squared radii and the cross product. Both radii are comparable to $R$. Thus after removing $2^s$, (7) has convolution factors $A_s$ and $|\widehat h|$ with kernel bounded by
$$
 C e^{-ctR^2}\frac{|w|}{R^2}
 \exp[-cS(|v|/R+|w|^2/R^2)].
$$
Replacing $s$ by $S$ costs only a constant here. The kernel has $L^2(dv\,dw)$ norm at most
$C e^{-ctR^2} R^{1/2} S^{-3/2}$,
by scaling the parallel coordinate by $R/S$ and the two others by $R/\sqrt S$. Take the supremum in $R$ and apply Cauchy–Schwarz at each $\xi$, then integrate the convolution of the squared factors. This proves the big-oh bound. For $R<\epsilon$ use the small $L^2$ norm of $\widehat h$ on the ball of radius $C\epsilon$, and for larger $R$ use exponential decay. This proves (12).

## 5. Passing to physical time

Use the restart of Section 1. This gives (4) immediately since $t-T\sim t$. For (3) one can use $0.371\log(t-T)$ in Section 3 since $0.371\cdot0.643<0.24$. If $h=0$ take $g=0$. Otherwise choose $0<d<b_0<B_0$ with positive mass of $|\widehat h|^2$ on $d\le|\xi|^2\le b_0$, and set
$$
 \widehat g(\xi)=1_{\{|\xi|^2\le B_0\}}e^{T|\xi|^2}\widehat h(\xi).
$$
The retained heat norm at order $s$ is at least $c_h d^{s/2}e^{-b_0(t-T)}$. The discarded norm is at most $B_0^{s/2}e^{-B_0(t-T)}\|h\|_0$ by monotonicity above the cutoff for large $t$ and $s\le0.37\log t$. Hence the error is exponentially small relatively. This gives (3) and its bounded-order refinement by (4). The expression $2^s/(1+s)^{3/2}$ has maximum at an endpoint of any compact interval, by log convexity. Condition (2) therefore implies (1).

For the converse prescription, given nonzero $g\in L^2$ choose $B_0$ just above the essential bottom of its squared-frequency support. The retained $h$ is nonzero and can be made arbitrarily small in $H^4$ since spheres have zero volume. Use the solution with datum $\mathcal W(h)$ and repeat the cutoff comparison at $T=0$. This gives the stated estimates for the prescribed $g$.

## 6. A pair of thin caps that fails the heat identity

We give details of a lower bound. It will be essential that the packets gain both derivative amplification and a genuine change in time law. The sole small nonlinear parameter in this section is a coefficient $\varepsilon>0$ multiplying $-\mathbb P\operatorname{div}$. We discuss only the first two homogeneous terms for now, using times $\tau=1,2$.

Fix large integer $s$, put $\alpha=s^{-1/2}$ and take unit directions
$$
 a=(1,0,0),\qquad b'=(\cos\alpha,\sin\alpha,0).
$$
Around each of $a,b'$ take the same rectangular box with half-widths
$$
 \kappa\alpha^2,\quad \kappa\alpha,\quad\kappa\alpha
$$
in the fixed three coordinate directions, for a small absolute constant $\kappa>0$ to be fixed. Denote its volume by $V=8\kappa^3\alpha^4$. Include the reflected boxes. The Fourier field $\widehat v_s$ on the first two boxes is respectively $V^{-1/2}\mathbb P(\xi)e_3$ and $V^{-1/2}\mathbb P(\xi)e_2$, with even extension to the reflected boxes and zero elsewhere. These data are real, solenoidal and uniformly bounded in every fixed Sobolev norm. Frequencies have length $1+O(\kappa\alpha^2)$, so $\|H_\tau v_s\|_s\lesssim1$. Denote the degree two term without $\varepsilon$ by $Z_s(\tau)=U_2(v_s,\tau)$.

We claim that for all sufficiently large $s$
$$
 \|Z_s(1)\|_s+\|Z_s(2)\|_s\le C\,2^s s^{-3/2},
 \qquad
 \|Z_s(2)-H_1 Z_s(1)\|_s\ge c\,2^s s^{-3/2}.
\tag{13}
$$

For the upper bound all pairs make angles within $O(\alpha)$ of zero or $\pi$. Solenoidality therefore bounds the multiplier on the vectors by $C\alpha$ before packet normalization. The scalar integrals are uniformly bounded by (5), or directly since both labels are near one. At a fixed output the integration volume is at most $V$, canceling $V^{-1}$. The output occupies a union of boundedly many boxes of volume $8V$ and has magnitude at most $2+O(\kappa\alpha^2)$ in frequency. This gives $C2^s\alpha\sqrt V$ as required.

For the lower bound use the box about $a+b'$ with half the indicated half-widths. Only the two ordered cross interactions from the positive boxes can contribute there for small $\kappa$, by comparing the second coordinates for same-sign pairs and the first for opposite signs. Their output satisfies
$|\xi|\ge2-C\alpha^2$, so $|\xi|^s\ge c2^s$ there. The Fourier integral for the difference in (13) is precisely the forward integral from time one to two, by the equation at this vertex. Its scalar factor
$$
 \int_1^2 e^{-(2-\tau)|\xi|^2}
       e^{-\tau(|\eta|^2+|\zeta|^2)}\,d\tau,\qquad \xi=\eta+\zeta,
$$
is positive and bounded below. Factor out the common imaginary unit and the Fourier normalization. With $\eta$ in the first and $\zeta$ in the second box, put $A=\mathbb P(\eta)e_3$ and $B'=\mathbb P(\zeta)e_2$. The two orders have combined third component
$$
 e_3\cdot\mathbb P(\xi)
 \left[A(\xi\cdot B')+B'(\xi\cdot A)\right].
$$
At the centers it is $-\cos\alpha\sin\alpha$. Throughout these boxes the perturbation is $O(\kappa\alpha)$ by bounded derivatives away from zero. Choose $\kappa$ small enough that the expression is uniformly negative with magnitude at least $\alpha/3$ for large $s$. For every output in the chosen smaller box the allowable input intersection has volume at least a fixed multiple of $V$. Thus the pointwise size of the difference there is at least $c\alpha$. This yields the second inequality in (13).

## 7. One solution defeating every heat trajectory outside the window

Suppose (2) fails. Choose a sequence $b_j=\delta 2^{-j}$ with $\delta>0$ arbitrarily small. We can take times $T_j\to\infty$ as far apart as desired so that
$$
 s_j=\left\lfloor\min(W(T_j),0.37\log T_j)\right\rfloor,
 \qquad
 L_j=b_j T_j^{-1/4}2^{s_j}s_j^{-3/2}\ge j,\qquad s_j\to\infty .
\tag{14}
$$
Indeed along a sequence with unbounded positive excess in (2), even the cap $0.37\log t$ has unbounded positive excess, since $0.37\log2>1/4$. Take the excess tending to infinity, then pass to a sufficiently fast subsequence. Require also $T_{j+1}\ge T_j^{100}$ and take $T_1$ large.

Let $R_j=\sqrt{T_j}$ and
$$
 h_j(x)=b_j R_j^{-3/2}v_{s_j}(x/R_j),\qquad h=\sum_{j\ge1} h_j,\qquad u(t)=\sum_{n\ge1} U_n(h,t).
$$
Thus $u(0)=\mathcal W(h)$ is arbitrarily small in $H^4$. In the variables
$$
 w_j(\tau,x)=b_j^{-1}R_j^{3/2}u(T_j\tau,R_j x)
$$
the terms of degrees one and two using only family $j$ are $H_\tau v_{s_j}$ and $\varepsilon_j Z_{s_j}(\tau)$, where $\varepsilon_j=b_j R_j^{-1/2}$. This follows by change of variables in the heat and time integrals, because the decisions and squared labels scale with the squared frequencies.

We verify at $\tau=1,2$ that
$$
 \|w_j(\tau)-\varepsilon_j Z_{s_j}(\tau)\|_{s_j}=O(1).
\tag{15}
$$
First consider the full linear term. After rescaling, the $j$th family contributes bounded norm. For later families all frequencies satisfy $R_j|\eta|\le 2R_j/R_{j+1}$ and the total original $L^2$ norm is bounded. Thus their rescaled contribution is $o(1)$ even with the factor $b_j^{-1}$. For earlier families one has $R_j|\eta|\ge R_j/(2R_{j-1})$. The multiplier $(R_j|\eta|)^{s_j}e^{-T_j|\eta|^2}$ there is exponentially small in a positive power of $R_j$ since $s_j=O(\log R_j)$. This also absorbs $b_j^{-1}$.

It follows that $b_j^{-1}R_j^{s_j} M_{s_j}(T_j\tau)=O(1)$. Section 3 therefore bounds all terms of degree at least three together after rescaling by $o(1)$ at these orders. Only other quadratic pairings remain.

For any pairing with an earlier family, (5) gives $a^2\ge(7/8)/(4R_{j-1}^2)$. Since $|\xi|\le2a$, the factor $(R_j|\xi|)^{s_j} e^{-T_j a^2}$ is exponentially small uniformly on that range. The remaining factor $a B(\eta)B(\zeta)$ has bounded convolution norm in $L^2$ using $a\le\max(|\eta|,|\zeta|)$ and Young's inequality. Hence these pairings give $o(1)$ after rescaling.

When there are later inputs but no earlier ones, $|\xi|\le4/R_j$, so the derivative weight in rescaled variables costs at most $4^{s_j}$. For a pair containing family $j$ and a later input the $a$ factor is at most the radius of the family $j$ input, allowing cancellation of that denominator. The later Fourier inputs in $B$ have $L^1$ norm at most $C R_{j+1}^{-1/2}\|h\|_0$ by (9) on the ball of radius $2/R_{j+1}$. With both inputs later, cancel the larger radius in the same way. Thus the total rescaled norm here is at most
$$
 C b_j^{-1} 4^{s_j} R_{j+1}^{-1/2}\|h\|_0^2=o(1)
$$
by (14) and the spacing. This proves (15).

By (13)–(15),
$$
 \|w_j(1)\|_{s_j}+\|w_j(2)\|_{s_j}\lesssim L_j,\qquad
 \|w_j(2)-H_1 w_j(1)\|_{s_j}\gtrsim L_j
$$
for all large $j$. But any $H_tg$ as in (1) must approximate $u$ in the same order $s_j$ at both times $T_j,2T_j$, since $W$ is nondecreasing. By the triangle inequality a relative error tending to zero against the heat norm also tends to zero against the solution norm, with the zero case automatic. The two rescaled heat approximants are related exactly by $H_1$. Contractivity in norm $s_j$ would bound the last displayed difference by $o(L_j)$, a contradiction. This proves the necessity in Theorem 1.

## 8. Mixed time and space derivatives

The same sharp window applies to the full family of mixed derivatives, counting a time derivative twice. Under (2), with the same $g$ as in Theorem 1, uniformly for integers $k\ge0$, $s\ge0$ real and $p=s+2k\le W(t)$, we have
$$
 \|\partial_t^k(u(t)-H_tg)\|_s\le o(1)\|H_tg\|_p.
\tag{16}
$$
Necessity for this family already follows at $k=0$.

Write $f=|\widehat u(t)|$ and $b_t=\|f/|\cdot|\|_{L^1}$. By (3) at fixed orders and dominated convergence on the heat term,
$$
 \|u(t)\|_0=o(1),\quad \|u(t)\|_1=o(t^{-1/2}),\quad
 b_t\lesssim \|u(t)\|_0^{1/2}\|u(t)\|_1^{1/2}=o(t^{-1/4}),
$$
where for the last bound we split into a ball and its complement and optimize the radius. It suffices to compare $\partial_t^k u$ with $\Delta^k u$ for $k\ge1$. Time differentiation using the projected equation is legitimate on the smooth tail in every finite Sobolev order. Each differentiation replaces one current input $u$ by either the linear Laplacian or the quadratic term of the equation. With no quadratic replacements we obtain exactly $\Delta^k u$.

Consider terms with $m\ge3$ final inputs. There are $m-1$ quadratic replacements and at most $k^{m-1}$ choices of their positions. At each such replacement we have at most $m$ choices of input. Fix the resulting sequence of splits. If $r$ is the largest final frequency length, each intermediate frequency is a sum over a group of final frequencies. These groups partition the inputs at every stage. Thus summing the absolute multipliers over choices of a linear replacement costs at most $(mr)^2$ since the sum of the group lengths is at most $mr$. Linear replacements leave the grouping unchanged. A quadratic multiplier costs at most $Cmr$. Including the weight of order $s$ gives a total bound
$$
 (Cmk)^{m-1}(mr)^{p-(m-1)}.
$$
Put $r^p$ on a largest input and bound $r^{-(m-1)}$ by the product of reciprocal radii on all others. Young's inequality bounds the norm by
$$
 m^{p+1}(Ck b_t)^{m-1}\|u(t)\|_p.
$$
The sum from $m=3$ to $k+1$ is $o(1)\|u(t)\|_p$ since $\log m/(m-1)\le(\log 3)/2$, $p\le0.37\log t$ eventually, and $0.37(\log 3)/2<1/4$.

For the two-input contribution put $r\ge q$ for the radii, $\lambda=|\xi|^2$ at the output and $\sigma=r^2+q^2$. Summing over the position of the only split gives the divergence multiplier times a scalar bounded by
$$
 \sum_{i=0}^{k-1}\lambda^i\sigma^{k-1-i}.
$$
This uses the binomial theorem for linear replacements following the split. Outside the comparable nearly parallel region of Section 4, $\max(\sqrt\lambda,\sqrt\sigma)\le c_*r$ for an absolute $1<c_*<2$. Including the spatial weight and divergence costs at most $Ck c_*^p r^{p-1}$. As above this gives $Ck c_*^p b_t\|u(t)\|_p=o(1)\|u(t)\|_p$ by (2).

Inside that region $\lambda\ge(1+c)\sigma$ so the sum is bounded by $C\lambda^{k-1}$. Solenoidality and the angular estimate of Section 4 show that after taking $r^p$ onto a largest input the remaining weighted multiplier is bounded by
$$
 C 2^p \frac{\vartheta}{r}
 \exp[-cp(1-q/r+\vartheta^2)] .
$$
Its $L^2$ norm in the integration variable at fixed output length $R$ is at most $C2^p(1+p)^{-3/2}R^{1/2}$ by the same coordinate estimate. On $R\le t^{-1/2}$ use $R^{1/2}\le t^{-1/4}$ and the norm $\|u(t)\|_0$ on the smaller input. On $R>t^{-1/2}$ transfer one derivative to that input using $q\asymp R$, leaving $R^{-1/2}\le t^{1/4}$ and the norm $\|u(t)\|_1$. Thus the integrated Cauchy–Schwarz bound is
$$
 C2^p(1+p)^{-3/2}
 \left(t^{-1/4}\|u(t)\|_0+t^{1/4}\|u(t)\|_1\right)
 \|u(t)\|_p=o(1)\|u(t)\|_p
$$
by (2). This completes the comparison, giving (16) by (1) at order $p$.
