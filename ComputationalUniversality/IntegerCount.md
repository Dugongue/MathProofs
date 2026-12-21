# An integer counting rule and a triangular error law for high zeta derivatives

We refine the count in *A limiting curve and a two-term count for the nonreal left zeros of high zeta derivatives* (formulas (Z)) using the real endpoint analysis of *The lowest nonreal left zero of a high zeta derivative*. The two endpoint phases are asymptotically independent when averaging over derivative orders.

## 1. Statements

Write $\ell=\log k$, $r=k/\ell$, $\omega=\pi/2$. Use $G_k$ with the branch in (Z10). Let $a_k$ solve $\Re G_k(a_k)=0$ near $a>0$ given by $1+\log a+a=0$. Let $b_k^+$ solve $\Re G_k(1/r+i b_k^+)=0$ near $b=1/e$. Existence and local uniqueness follow from (Z13). Put
$$
     A_k=\frac{k}{2\pi}\Im G_k(1/r+i b_k^+),\qquad
     B_k=\frac{k}{2\pi}\Im G_k(a_k).
$$
The displacement $1/r$ in the first definition puts the boundary exactly at $\Re s=0$.

**Theorem.** Let $N_k^-$ count, with multiplicity, the zeros of $\zeta^{(k)}$ in $\Re s\le0,\ \Im s>0$. For all sufficiently large $k$,
$$
                   N_k^-=A_k-B_k+O(1).                  \tag{1}
$$
Outside a set of positive integers of natural density zero the exact formula is
$$
       N_k^-=\lfloor A_k+\tfrac12\rfloor
                        -\lfloor B_k+\tfrac34\rfloor.    \tag{2}
$$
Consequently, for integer orders sampled uniformly up to $K$ and omitting a fixed initial segment,
$$
        N_k^- - (A_k-B_k) \ \Longrightarrow\
                    -\tfrac14+U-V,                       \tag{3}
$$
where $U,V$ are independent uniforms on $[0,1]$. The mean correction tends to $-1/4$ and the variance to $1/6$.

## 2. Counting through the real endpoint

Write $w=1-\bar s$ and $G(w)=kG_k(w/r)$, $w_0=ra_k$. Let $P=(G+G^*)/2$ and $V=(G-G^*)/(2i)$ with $G^*(w)=\overline{G(\bar w)}$. By (Z6), (Z13) and the proof of (3) of the lowest-zero chapter, on every disk of fixed radius about $w_0$ we have
$$
 \Pi_k(w/r)=1+2e^{P(w)}(\cos V(w)+O(k^{-1/5})),\qquad
 P'(w)=(1+1/a+o(1))\ell,\qquad V'(w)=-\omega+o(1).
                                                        \tag{4}
$$
Moreover $P'(w)=P'(w_0)+O(k/r^2)$ and $P'(w_0)$ is real. All errors inside the cosine parentheses are analytic with the same bounds on derivatives on slightly smaller disks.

Choose a large fixed $H_0$. For $H\in[H_0,H_0+1]$ let $x_H$ be the real coordinate near $w_0$ with $\Re G(x_H+iH)=0$. We have $x_H=w_0+O(1/\ell)$ by (4). As $H$ varies, $\Im G(x_H+iH)$ increases at rate $|G'|^2/\Re G'\asymp\ell$. Choose $H$ with
$$
                   \Im G(x_H+iH)=2\pi j,\qquad j\in\mathbb Z.
$$

Above the horizontal line $\Im w=H$, the inverse coordinate and Rouché disks in §5 of the limiting-curve proof apply. The lower boundary crosses their center curve at parameter $2\pi j$ in the $G$ coordinate, halfway between two odd multiples of $\pi$. The upper end is the crossing of $\Re w=1$ at parameter $2\pi A_k$. Thus the count above this line is $A_k-j+O(1)$. More precisely for every fixed $\eta>0$ it is
$$
                        \lfloor A_k+1/2\rfloor-j         \tag{5}
$$
whenever $\operatorname{dist}(A_k,1/2+\mathbb Z)\ge\eta$ and $k$ is sufficiently large. Indeed at the lower crossing the inverse tangent to the image of the imaginary axis is vertical up to $o(1)$, so the radius-$1/2$ disks in the $G$ coordinate cannot straddle that boundary. At the upper crossing the real component of the inverse tangent in the $G_k$ coordinate is bounded away from zero and the smaller exponential is exponentially negligible, so the disks there may be taken arbitrarily small. The coordinate estimates exclude other zeros.

For the lower part, take the rectangle $x_L\le\Re w\le x_R$, $0\le\Im w\le H$, with $x_L=w_0-C$, $x_R=w_0+D$ for fixed large $C$ and a bounded $D$ bounded away from zero and positive. Choose $C$ large enough for the exclusion in §5 of the limiting-curve proof. There are no omitted low nonreal zeros to the left. To the right at $\Re w\ge w_0+D$ within any fixed larger box the constant in (4) is negligible upon division by $2e^P$. All zeros there are within $o(1)$ of real cosine levels and simple real by Rouché and conjugation, taking a margin $D/2$. Farther to the right the exclusion in that same proof applies.

First impose $|\cos V(w_0)|\ge\eta$. Choose $D=D_\eta$ small enough that on $[w_0-D,w_0+D]$ the cosine has constant sign and modulus at least $\eta/2$. The real bottom edge then has exactly $\chi$ zeros, with $\chi=0$ for positive sign and $\chi=1$ for negative sign. Indeed the exponential is negligible to the left of that segment, and on the segment the derivative has the sign of the cosine by differentiating (4). The right endpoint has that same sign. Let
$$
                 m=\left\lfloor V(x_R)/\pi+1/2\right\rfloor
                  =\left\lfloor 2B_k+1/2\right\rfloor .
$$
Thus $\chi=1$ exactly when $m$ is odd.

Traverse the rectangle counterclockwise, indenting the bottom by small upper semicircles to omit the real zeros. In the limit the bottom contributes $-\pi\chi$ to the change of argument. On the right divide by $e^G$ to obtain $1+e^{-2iV}+o(1)$. At the bottom of the edge $1+e^{-2iV}$ has principal argument $-V(x_R)+\pi m$. At positive height $|e^{-2iV}|<1$ by vertical integration in (4), and the expression stays bounded away from zero uniformly for the choices made. At the top its argument is $O(e^{-\omega H_0})$. Hence the upward change on the right edge is
$$
                  \Im G(x_R+iH)-\pi m
                               +O(e^{-\omega H_0})+o(1).
$$

On the top edge, oriented to the left, the change is
$$
                 2\pi j-\Im G(x_R+iH)
                               +O(e^{-\omega H_0})+o(1).
$$
To check the branch, split at $x_H$. From $x_R$ to $x_H$ divide by $e^G$. The result is $1+e^{-G}+O(e^{-\omega H_0})+o(1)$, since the second saddle is relatively small there. From $x_H$ to $x_L$ use $1+e^G+O(e^{-\omega H_0})+o(1)$. Both expressions stay in the right half-plane with real parts bounded below. Indeed within distance $\ell^{-1/2}$ of $x_H$ the imaginary part of $G$ differs from $2\pi j$ by $o(1)$, since $\Im G'$ is bounded by (4) and the bound for $P'(w)-P'(w_0)$. Farther away the added exponential is negligible. At $x_H$ both expressions agree because $e^G=1$, giving the specified branch. The left edge has change $o(1)$.

Taking $H_0$ sufficiently large, the sum divided by $2\pi$ is within less than $1/2$ of the integer
$$
           j-\frac{m+\chi}{2}
                    = j-\lfloor B_k+3/4\rfloor .
$$
Thus it equals this integer. Adding (5) proves (2) under the two fixed margins.

Without the cosine margin choose $D\in[1,5]$ so that $|\cos V(x_R)|\ge1/2$, possible by (4). The right and top arguments still apply. The bottom has $O(1)$ zeros with multiplicity, since its derivative divided by $2e^P P'$ equals $\cos V+o(1)$ uniformly in a fixed complex neighborhood. Rouché bounds the derivative zeros there near the finitely many simple cosine levels, and Rolle's theorem bounds the real zeros of the function. Thus the bottom contributes $O(1)$ while $m=2B_k+O(1)$. This proves (1) without exceptions.

## 3. Joint distribution of the two phases

We show that $(A_k,B_k)$ is equidistributed modulo one. Use a new scale $D>0$ determined by
$$
                    D+\log D=\log(k/(2\pi)),\qquad R=k/D .
$$
Write $h=1/D$. In the spatial coordinate $u=w/R$ the model for the saddle used in §2 of the lowest-zero chapter now takes the form
$$
 \begin{split}
 v\big(1+h(\Log(u+v)-i\omega)\big)&=1,\\
 \mathcal G(h,u)&=\Log u+u+v-\Log v+
       h(u+v)(\Log(u+v)-1-i\omega).
 \end{split}                                             \tag{6}
$$
Here $v$ is near one, $u$ near $a$ or $ib$. For real $h$ near zero define $p_-(h)$ and $p_+(h)$ as the imaginary parts of $\mathcal G$ at its real and positive imaginary axis crossings of $\Re\mathcal G=0$, respectively. They are real analytic at zero by the implicit function theorem.

After removing $c_k$ of (Z10), $2\pi B_k$ and $2\pi A_k$ equal $kp_-(h)$ and $kp_+(h)$ up to errors of size $O(\log k)$ with second derivatives $O((\log k)/k^2)$ in the smooth real-order extension. Indeed for complex $k$ in a disk $|k-k_0|<c k_0$ about large real $k_0$, $D$ extends analytically with $D-D(k_0)=O(1)$ by the contraction $D=\Log(k/(2\pi))-\Log D$. In (Z10) put $w=Ru$, $z_+=Rv$. Since $\Log R-\log(2\pi)=D$, Stirling and the saddle equation give (6) up to $O(1/k_0)$ in the equation and $O((\log k_0)/k_0)$ in the normalized phase. The log gamma arguments stay in a fixed right sector on both endpoint neighborhoods. Contraction controls the saddle error uniformly. Axis crossings are obtained by averaging the analytic phase on the indicated real parametrization with its conjugate reflection in the real parameters, as in §2 of the lowest-zero proof. The implicit roots are simple and the change from the imaginary axis to $\Re u=1/R$ costs $O((\log k_0)/k_0)$ as well. Multiplication by $k$ and Cauchy's estimate give the claimed error and second derivative bound. Rescaling preserves the branch because both scaling factors are positive on the real-order axis.

Let $L=\Log(1+u)-i\omega$. From $v=1-hL+O(h^2)$,
$$
 \mathcal G(h,u)=1+\Log u+u+h(1+u)(L-1)-h^2L^2/2+O(h^3).
$$
Solving for the two crossings gives
$$
 \begin{split}
 p_-(h)&=-\omega(1+a)h+
       \omega\big((1+a)\log(1+a)-a\big)h^2+O(h^3),\\
 p_+(h)&=\omega+b-(1+b^2)d h+
     \left(\frac{y^2}{2b}+(c-bd)y+cd+
                        \frac b2(c^2-d^2)\right)h^2+O(h^3),
 \end{split}                                             \tag{7}
$$
where $c=\tfrac12\log(1+b^2)$, $d=\omega-\arctan b$, $y=b(1-c-bd)$. Indeed the real crossing is $a+h a(1-\log(1+a))+O(h^2)$. Writing the imaginary coordinate as $b+hy+h^2 y_2+O(h^3)$ gives $y_2=y^2/(2b)-b(dy-(c^2-d^2)/2)$ by taking real parts. Substitution gives (7).

Both linear coefficients are negative. The quadratic coefficient for $p_-$ is strictly positive by integration of $\log(1+a)$ in $a$, while that for $p_+$ is strictly negative. For example $1/3<b<2/5$, $0<c<0.08$ and $1.17<d<1.3$ imply $0<y<b(1-0.39)$, $c-bd<0$, $y^2/(2b)<0.075$, $cd<0.104$ and $b(c^2-d^2)/2<-0.22$. These bounds follow from $3.14<\pi<22/7$, $5/2<e<3$, and $x-x^3/3\le\arctan x\le x$ for $0<x<1$.

Thus any fixed nonzero real linear combination of the two series has first nonconstant term $C h^j$ with $C\ne0$ and $j=1$ or $2$. Since $dh/dk=-h^2/(k(1+h))$, the second derivative of $k$ times that combination is
$$
                   \frac{-j C}{k D^{j+1}}(1+o(1)).
$$
The analytic remainder estimates above are smaller. For each fixed nonzero integer combination of the two phases, on each parity progression this gives successive phase differences monotone with increments in absolute value comparable to $1/(K(\log K)^{j+1})$ on $[K,2K]$. As in §2 of the lowest-zero chapter, discard differences within $K^{-1/4}$ of $2\pi\mathbb Z$. They cost $O(K^{3/4}(\log K)^{j+1})$ terms, and telescoping on the bounded number of remaining intervals costs $O(K^{1/4})$. The normalized character sums therefore tend to zero. Trigonometric polynomial approximation and dyadic summation prove joint equidistribution.

The two fixed margins excluded in §2 have upper density tending to zero as $\eta\downarrow0$. This proves (2) in the stated density sense. Subtracting $A_k-B_k$ leaves $-1/4+\{B_k+3/4\}-\{A_k+1/2\}$ outside that exceptional set. Equidistribution gives (3), and the uniform bound (1) gives convergence of the first two moments. $\square$

## 4. Consecutive derivatives sometimes lose left pairs

An immediate effect of the two independent phases is that a positive fraction of increases in order **decrease** the number of nonreal left pairs. Put
$$
                 \gamma=\frac14+\frac1{2\pi e}.
$$
The natural densities of the three typical increments are
$$
 \begin{array}{c|ccc}
 N^-_{k+1}-N^-_k & -1 &0 & 1\\ \hline
 \text{density} & \tfrac14-\tfrac{\gamma}{2}
                          & \tfrac12 & \tfrac14+\tfrac{\gamma}{2}.
 \end{array}                                             \tag{8}
$$
All other increments together have density zero. In contrast the two-step increment $N^-_{k+2}-N^-_k$ has density $1-2\gamma$ at zero and $2\gamma$ at one.

More generally, every fixed finite list of increments $N^-_{k+d}-N^-_k$, $d\ge1$, has the following joint limiting distribution. Take independent uniforms $U,V$ on $[0,1]$ and an independent equiprobable sign $\xi$. For all the desired $d$ use these **same** three variables and define
$$
  e_d=\begin{cases}0& d\ \text{even},\\ \xi/2&d\ \text{odd}.\end{cases}
 \qquad
        \mathcal D_d=\lfloor U+d\gamma+e_d\rfloor
                            -\lfloor V+e_d\rfloor .      \tag{9}
$$
Then the list converges in law to the list of $\mathcal D_d$.

Indeed (7) and the analytic error bounds in §3 give
$$
     A_{k+d}-A_k=d\gamma+(c_{k+d}-c_k)/(2\pi)+o(1),
 \qquad
     B_{k+d}-B_k=(c_{k+d}-c_k)/(2\pi)+o(1).
$$
Here $d$ is fixed. Differentiating the unnormalized smooth errors costs $O((\log k)/k)$ by the same Cauchy estimate. The parity phases in (Z10) alternate between $\pi/2$ and $-\pi/2$. The equidistribution proof worked on each parity separately, giving independence of the uniform variables from this parity sign. Formula (2) applies simultaneously at every required shifted order outside a finite union of density-zero sets. The $o(1)$ terms affect only points near the discontinuities of the floor functions, of limiting probability zero. This proves (9). For $d=1$ and $e_1=1/2$ the first floor is a Bernoulli variable with success probability $\gamma+1/2$ and the second is independent Bernoulli with success probability $1/2$. Subtracting one from both floors gives the same difference for $e_1=-1/2$. This proves (8), and $d=2$ gives the two-step assertion. $\square$

**A bound on the number of recurring patterns.** For every fixed $m\ge1$, at most $2(m+1)$ length-$m$ words in the consecutive increments have positive upper natural density. Each of the remaining words has density zero. Indeed in (9) replacing $\xi=-1$ by $\xi=1$ adds one to both odd-step floors and leaves the difference unchanged. The $V$ variable then contributes only the bit $\mathbf1_{V\ge1/2}$. Each of the $m$ first floors changes at most once as $U$ traverses $[0,1)$, giving at most $m+1$ joint values. Successive differences recover the word from these cumulative increments. Boundary configurations have probability zero. In particular the entropy per symbol of the limiting block laws vanishes, since their Shannon entropies are at most $\log(2m+2)$. This conclusion concerns frequencies at each fixed length and does not forbid exceptional words at individual orders.
