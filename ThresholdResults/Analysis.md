# Phase averages, spherical sums and a two-vector Hilbert test

These are informal proofs. The first uses the [regularized angular Hessian identity, equation (2)](../CrossBranchResolutions/HANNER.md). The last uses the Gaussian comparison method of Kwapień's type and cotype theorem, with a finite-dimensional separation proof included below.

## 1. Curvature beyond the fourth moment

Let $\xi_i$ be independent uniform complex phases. On nonnegative vectors put

$$
F_p(x)=\mathbb E|\sum_i x_i^{1/p}\xi_i|^p,\qquad N_p(x)=(\sum_i x_i^{2/p})^{p/2}.
$$

For all $p\ge4$, $F_p-c_pN_p$ is concave. With $s=(p-4)/2$ one can take

$$
c_p=\tfrac p2
\begin{cases}
1 & s=0,\\
4^{-s}/(16\sqrt{8!\,4!}) & 0<s<1,\\
1 & s\ge1.
\end{cases}
$$

In particular the best dimension-independent constant at $p=6$ is exactly $3$.

**Proof.** For positive $x$, direction $h$ and real vectors $a_i=x_i^{1/p}$, $b_i=a_i^{1-p}h_i$, set

$$
S=\sum a_i\xi_i,\quad V=\Im(\bar S\sum b_i\xi_i),\quad A=\|a\|_2^2,\quad
D=\sum_{i<j}(a_i b_j-a_j b_i)^2.
$$

The cited identity, on letting its regularizer tend to zero, and ordinary differentiation give

$$
\partial_h^2F_p=(2-p)\mathbb E|S|^{2s}V^2,\qquad
\partial_h^2N_p=(2-p) A^s D/p.
$$

Here differentiation through the phase integral is justified by continuous bounded derivatives locally for $p\ge4$. Orthogonality gives $\mathbb E V^2=D/2$. If $D>0$, use probability density $2V^2/D$ and let $Z=|S|^2/A$. Its mean is at least one. Indeed write $V=\sum_{i\ne j}u_{ij}\xi_i\bar\xi_j$ with $u_{ij}=(b_i a_j-a_i b_j)/(2\mathrm i)$. The full Parseval identity is

$$
\mathbb E |SV|^2=A\sum_{ij}|u_{ij}|^2+2\|ua\|^2-2\sum_{ij}a_i^2 |u_{ij}|^2.
$$

To check it, separate the single phases and sum the squared coefficients $|a_k u_{ij}+a_i u_{kj}|^2$ for $i<k$ distinct from $j$, adding $|a_i u_{ij}|^2$ for the repeated index. 

Now $\|ua\|^2=AD/4$ and $\sum_{ij} a_i^2 |u_{ij}|^2\le A\sum_{i<j}|u_{ij}|^2=AD/4$. Equality holds for two coordinates, proving sharpness at six via the Hessian test. Jensen proves the bound for $s\ge1$.

For $0<s<1$, subtract from $b$ its projection onto $a$, leaving $V,D$ unchanged. With $T=\sum b_i\xi_i$ we have $V^2\le |S|^2|T|^2$. By multinomial expansion $\mathbb E|\sum z_i\xi_i|^{2k}\le k!\|z\|_2^{2k}$. Thus under the weighted law the second moment of $Z$ is at most
$2\sqrt{6!\,2!}$ by Cauchy–Schwarz applied to $|S|^6|T|^2$, using $D=A\|b\|^2$. The event $Z\ge1/4$ carries at least $3/4$ of the first moment in absolute units, so its probability is at least $(3/4)^2/(2\sqrt{6!\,2!})$. This more than suffices for the displayed constant. The case $D=0$ is immediate and continuity includes the boundary.

## 2. Uniform curvature for prescribed directions and real spheres

For $p\ge4$ replace $F_p$ by either

$$
\mathbb E\|\sum x_i^{1/p}\xi_i v_i\|^p
\quad\text{or}\quad
\mathbb E\|\sum x_i^{1/p}U_i\|^p,
$$

where the $v_i$ are any fixed complex Hilbert unit vectors, or the $U_i$ are independent uniform unit vectors on a common real sphere in dimension $m\ge2$. In both cases subtracting $c_p 4^{-s}N_p/(16384\,\Gamma(1+p/2))$ gives a concave function uniformly in all dimensions and directions.

**Proof.** Both functions equal $\mathbb E F_p((x_i Z_i^{p/2})_i)/M$, with $\mathbb E Z_i=1$, $\mathbb E Z_i^2\le2$, $\Pr(Z_i<1/32)\le1/32$ and $M=\mathbb E Z_i^{p/2}\le\Gamma(1+p/2)$.

In the complex case project onto a standard complex Gaussian $g$ in the span, taking $Z_i=|\langle g,v_i\rangle|^2$. Each marginal is mean-one exponential. In the real case project onto the first two coordinates identified with the complex plane and scale by $\sqrt{m/2}$. The squared projected lengths $Z_i$ are independent of their uniform angles. Rotation invariance of the original sum gives the same normalization. For $m=2$ the lengths are one. Otherwise $Z_i$ has law $(m/2)\operatorname{Beta}(1,(m-2)/2)$ by normalizing independent real Gaussian coordinates and grouping the two sums of squares. Its lower tail is $1-(1-2t/m)^{(m-2)/2}$, bounded by $t$ for $0<t<1$ by Bernoulli's inequality for $m\ge4$ and directly for $m=3$. The moment of order $q\ge1$ equals $(m/2)^q\Gamma(1+q)\Gamma(m/2)/\Gamma(m/2+q)$, bounded by $\Gamma(1+q)$ by Jensen for a gamma variable of shape $m/2$ and unit scale.

By Section 1 it suffices to compare the averaged $N_p$ curvature. In its Hessian formula replace $A$ by $A'=\sum a_i^2 Z_i$ and each squared wedge in $D$ by itself times $Z_iZ_j$. These replacements follow by scaling both $a_i,b_i$ by $\sqrt{Z_i}$. Since $\mathbb E A'=A$ and $\mathbb E(A')^2\le2A^2$, Cauchy–Schwarz gives $\Pr(A'\ge A/4)\ge9/32$. For each pair the same event with $Z_i,Z_j\ge1/32$ has probability at least $1/16$ by subtraction. Hence $\mathbb E[(A')^s Z_i Z_j]\ge A^s4^{-s}/16384$. Comparing the negative Hessians proves the claim. All differentiation is on compact interior segments and dominated by finite moments of $\sum Z_i$. Continuity finishes the proof.

## 3. One-sided phase control on pairs forces Hilbert geometry

Let a complex norm on $\mathbb C^d$ satisfy for every pair

$$
\mathbb E_\xi\|x+\xi y\|^2\le C(\|x\|^2+\|y\|^2),\qquad C\ge1.
$$

Put $B=1+2(256\pi(C^2-1))^{1/3}$ and $l=\lceil\log_2(d^2+1)\rceil$. There is a Hermitian norm $|\cdot|$ with $\|x\|\le |x|\le B^l\|x\|$. In particular the one-sided inequality at constant one characterizes Hilbert norms.

**Proof.** For a nonzero pair let $T$ be the two-column map with columns $x,y$, normalized so $\|x\|^2+\|y\|^2=1$. On complex lines in $\mathbb C^2$ put $h(u)=\|Tu\|^2+\|Tu^\perp\|^2$ using unit representatives. Then $1/2\le h\le2$ by Cauchy–Schwarz in either basis. Let $P$ replace $u$ by the line of $(u+\xi u^\perp)/\sqrt2$. The assumption gives $Ph\le Ch$ and $P^2h\le C^2h$.

The two-step law dominates $2/\pi$ times uniform measure. Indeed relative to the starting line its squared overlap is distributed as $|1+\xi|^2/4$, with density $1/(\pi\sqrt{t(1-t)})$ on $(0,1)$. Rotational invariance about the starting line gives uniform azimuth, and uniform lines have uniform squared overlap by the normalized complex Gaussian construction. At a minimizing line this implies $\int(h-\min h)\le\pi(C^2-1)$ under uniform measure.

Let $b=\max h-\min h$. At squared overlap $1-t$ with a maximizing line, align phases of both basis vectors so the respective distances are at most $\sqrt{2t}$. As $\|T\|\le1$, the loss in $h$ is at most $4\sqrt{2t}$. Thus a set of measure $b^2/128$ has $h-\min h\ge b/2$, yielding $b^3\le256\pi(C^2-1)$. Consequently every unitary mixing of two columns changes their sum of squared norms by a factor between $1/B$ and $B$.

Applying this to the normalized sum and difference gives a two-sided approximate parallelogram law. By binary grouping of independent standard complex Gaussians $g_j$ it follows that for any list of at most $d^2+1$ vectors,

$$
B^{-l}\sum_j\|x_j\|^2\le\mathbb E\|\sum_j g_j x_j\|^2\le B^l\sum_j\|x_j\|^2.
$$

Indeed pad by zeros and at each split the two halves have independent symmetric sums, so the expectations for their sum and difference agree.

Finally take the convex hull $K$ of $xx^*$ for $\|x\|=1$. Each point is a covariance of a list of at most $d^2+1$ vectors with sum of squared norms one by Carathéodory. Therefore $K$ and $tK$ are disjoint for $t>B^{2l}$, since equal covariance gives identical Gaussian laws. Strict separation supplies a Hermitian form whose maximum on the norm sphere is less than $t$ times its minimum (orient the separator toward $tK$). Its minimum is positive. Normalize to minimum one and take a convergent subsequence as $t$ decreases to $B^{2l}$, possible by boundedness of the forms. This proves the distortion estimate.

