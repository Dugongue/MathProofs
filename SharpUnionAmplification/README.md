# Sharp union entropy up to marginal cap 1/128

**Theorem.** Let $X$ be any random subset of a finite ground set with all marginal probabilities at most $0<p\le 1/128$. Use natural logarithms, binary entropy $h$, and $L=\ln 2$. For any coordinate order there is a coupling of $k=\lceil L/(-\ln(1-p))\rceil$ copies whose union $Y$ satisfies
$$
 H(Y)\ge L H(X)/h(p)+(L/2000)\sum_i\min(r_i,1-r_i),
 \qquad r_i=H(X_i\mid X_{<i})/h(p).
$$
Consequently if $X$ is supported on a union-closed family of size $m$, then $H(X)\le h(p)\log_2 m$. Equality holds exactly for the family of all unions of disjoint nonempty blocks with independent selection at rate $p$, allowing unused points and zero blocks.

This informal proof strengthens the interval in [the pair coupling argument](../UniformUnionEntropy/README.md). It leaves the general sharp entropy law and Frankl's conjecture unresolved.

## Setup

Use Sections 1–3 of the linked proof. Set $a=1-p$, $n=k-2$, $T=n\ln(1/a)$ and choose $\theta\in[0,1]$ with
$$
 C_0=(1-\theta)a^2+\theta a,\qquad C_0 a^n=1/2 .
$$
The first two paths use a shared uniform threshold with probability $\theta$ at each fresh step, otherwise independent thresholds. The other paths are independent of each other and of the pair. At a fixed step let $u_j$ be the inclusion bias given the past of path $j$, $V_j=1-u_j$ and
$$
 C=(1-\theta)V_1V_2+\theta\min(V_1,V_2),\quad
 W=\prod_{j=3}^k V_j,\quad Z=CW .
$$
Thus $Z$ is the conditional probability of absence from the union given all pasts. Write $\mu=\mathbb E u_j$, $r=\mathbb E h(u_j)/h(p)$ and $D=1-r$. We use $0.693<L<0.694$ from the series for $2\operatorname{arctanh}(1/3)$, and
$$
 L-2/127\le T\le L,\qquad np\le L-p .
$$

## Low entropy steps

Suppose $0<r\le 4/5$. With $x=1-\mu$, take $b\in[x,1)$ satisfying $x h(b)/b=r h(p)$. Section 1 gives
$$
 \mathbb E h(W)\ge (x/b)^n h(b^n)\ge r h(a^n)\psi(b)/\psi(a),
 \qquad \psi(s)=h(s^n)/(s^{n-1}h(s)).
$$
Write $U(s)=\ln s\ln(1-s)/h(s)$. The derivative of $\ln\psi$ with respect to $\ln s$ equals $(U(s)-U(s^n))/\ln(1/s)$ and is positive for $a\le s<1$ since $1-s<s^n<s$ and $1/U$ is symmetric and strictly concave.

Here $1/U(s)\le1+1/\ln128\le29/24$. When $n\ln(1/s)\ge3T/4$ we have $1/2\le s^n\le0.61$ by $3T/4>0.507$ and the cubic lower bound for the exponential. The chord from $1/2$ to $1$ gives $1/U(s^n)\ge0.78/L+0.22$, hence $U(s^n)\le0.745$. The derivative numerator is therefore at least $0.082$ on this part.

Put $t=n\ln(1/b)$ and $y=1-t/T$. Concavity of $h$ and of $z\mapsto1-e^{-z}$ gives
$$
 r\ge (a/b)(1-b)/(1-a)\ge e^{-y\ln(1/a)}(1-y)\ge1-(1+1/127)y .
$$
Thus $y\ge0.198$. Integration in $n\ln(1/s)$ gives
$$
 \ln(\psi(b)/\psi(a))\ge0.082\ln(T/\max(t,3T/4))
 \ge0.082(0.198+0.198^2/2)>0.0177.
$$
By the binary entropy series in Section 3, $h(a^n)\ge L(1-(a^{-2}-1)^2)\ge0.9997L$. Independence, concavity and the union bound now give
$$
 \mathbb E h(Z)\ge\mathbb E C\,\mathbb E h(W)
 \ge (1-2p)\,0.9997(1+0.0177)Lr\ge(1+1/2000)Lr .
$$
The last bound also holds for $r=0$.

## High entropy steps

Suppose $0\le D\le1/5$. Set $\xi=(p-\mu)/p$, $v=\operatorname{Var}(u_j)/p$. By the pointwise divergence inequality of Section 3,
$$
 \xi+v+p\xi^2\le KD,\qquad K=h(p)/(p h'(p))\le1+1/(a\ln(a/p))\le1.212,
$$
using $\ln127\ge7L-1/127>4.8$. Set $A=np/a^2\le0.70$ by $np\le L-p$. Normalize $R=W/a^n$, $Q=C/C_0$, so $2Z=QR$. Independence of the reserve gives
$$
 1\le M=\mathbb E R=(1+p\xi/a)^n\le e^{A\xi},\qquad
 \mathbb E R^2=((1+p\xi/a)^2+pv/a^2)^n\le M^2 e^{Av}.
$$
Since $M e^{Av}\le e^{AKD}\le e^{0.17}<1.186<2$, we obtain
$$
 \mathbb E(R-1)^2\le M^2 e^{Av}-2M+1
 \le M e^{Av}-1\le0.93D .
$$
The middle inequality uses $(M-1)(M e^{Av}-2)\le0$. The last follows by convexity on $[0,1/5]$ using $e^z\le1+z+z^2/(2(1-z/3))$ for $0\le z<3$. Also $\mathbb E R^2\le1.41$ and $0\le\mathbb E R^2-M\le M(e^{AKD}-1)\le0.222$.

The pair may have dependent histories. Cauchy–Schwarz gives $\mathbb E V_1V_2\le (1-\mu)^2+pv$ and $\mathbb E\min(V_1,V_2)\le1-\mu$, so
$$
 \mathbb E(C-C_0)\le2p\xi+pv+p^2\xi^2\le2pKD .
$$
Also $|C-C_0|\le |u_1-p|+|u_2-p|$, giving $\mathbb E[(C-C_0)^2]\le4pKD$. Expanding before estimating preserves the small factor in the mixed term. By independence of $Q,R$ and $C_0\ge a^2\ge0.98$,
$$
\begin{aligned}
 \mathbb E(QR-1)^2
 &=\mathbb E(R-1)^2+2\mathbb E(Q-1)(\mathbb E R^2-M)+\mathbb E[(Q-1)^2]\mathbb E R^2\\
 &\le D\left[0.93+4pK(0.222/0.98+1.41/0.98^2)\right]\le0.995D .
\end{aligned}
$$
Thus $\mathbb E h(Z)\ge L(1-\mathbb E(QR-1)^2)\ge L(r+0.005D)$. Summing the two step bounds by conditioning on all pasts proves the theorem.

For equality the increments must all be zero or one in normalized units. Unit positions are independent bits of bias $p$, and all others are functions of those bits. Equality gives exactly one family member per unit pattern since $m=2^{\sum_i r_i}$. Union closure makes the inverse of this projection join-preserving. The empty pattern maps to the empty set by the cap. Each coordinate is therefore an OR of unit bits, and the cap excludes two or more inputs. Conversely the stated block families give equality directly. $\square$
