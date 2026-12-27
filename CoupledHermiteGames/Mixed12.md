# Strict stability against cubic terms involving the linear axis

Let $f,g$ be real measurable functions bounded by one in standard Gaussian space. Write
$$
 u=(f+g)/2,\qquad v=(f-g)/2,\qquad
 c_j=\|\Pi_j u\|_2^2-\|\Pi_j v\|_2^2,
$$
where $\Pi_j$ is orthogonal projection to Hermite degree $j$. Choose a standard normal linear coordinate $X$ in the direction of $\Pi_1u$ (arbitrary if zero) and write $Y$ for the remaining independent coordinates. Let $\Pi_3^Y$ denote projection onto the cubic chaos in $Y$ alone, and set
$$
 R=\|\Pi_3v-\Pi_3^Yv\|_2^2 .
$$
This counts every term using $X$, including the pure third Hermite polynomial in $X$.

**Theorem.** Fix $2/3\le a<1$. Let $J(a)$ denote the supremum of $c_1-a c_3$ when $R=0$, evaluated in *Exact optimization for cubic disagreement orthogonal to the linear axis*. There are $\epsilon_a,\delta_a>0$ independent of input dimension such that
$$
 \boxed{\qquad R\le\epsilon_a\quad\Longrightarrow\quad
 c_1-a c_3\le J(a)-\delta_a R.\qquad} \tag{1}
$$
This includes countably many graded Gaussian coordinates, with $X$ a grade-one coordinate and projections defined by total weighted degree. Unused variables may be added. At $a=2/3$ the sharp value in this neighborhood is $16/(9\pi)$, attained by a common sign of $X$. For $a>2/3$ the value in the neighborhood is attained in the graded model by opposite perturbations of a common nonlinear threshold.

In particular a better score, if possible, requires a fixed positive amount of cubic disagreement involving the axis. The preceding transverse comparison allowed an excess as large as $aR$ even arbitrarily near $R=0$. Here the sign of that correction is reversed in a neighborhood. The constants in (1) are existential. The argument does not treat arbitrary $R$ or determine the unrestricted real Grothendieck constant.

## 1. The transverse tangent

We recall the ingredients of the transverse optimization. Use $A=\sqrt{2/\pi}$, the standard normal density $\varphi$, and
$$
 D(x)=(3x-x^3)/\sqrt6,\quad F(x)=x-\lambda D(x),\quad
 S(t)=\mathbb E\max(|F(X)|,t|Z|),\quad L=1-\lambda^2/a
$$
for independent standard normals $X,Z$. For $a>2/3$ choose the parameters $0<\lambda<1/\sqrt6$, $b>0$ of the transverse solution. Explicitly, set
$$
 U=\operatorname{sgn}(X)\mathbf1_{|F(X)|>b|Z|},\quad
 V=\operatorname{sgn}(Z)\mathbf1_{|F(X)|<b|Z|},\quad
 (m,d,y)=(\mathbb E XU,\mathbb E D(X)U,\mathbb E ZV).
$$
The parameters satisfy $\lambda m=ad$, $bm=ay$. At $a=2/3$ use $\lambda=a/\sqrt6$, $b=0$. In both cases $J=J(a)=mS(b)$ and
$$
 S(t)^2\le J(L+t^2/a),\qquad t\ge0.\tag{2}
$$
The quotient $S(t)^2/(L+t^2/a)$ has unique maximum $J$ at $b$, including the limiting value at infinity in the comparison. To recall why, $F(X)$ is a nonconstant Gaussian variance mixture. Its density at $\sqrt w$ is proportional to $e^{-r/2}/(c+3kr)$ with $w=r(c+kr)^2$, $F(x)=cx+kx^3$, $c\ge1/2$, $k>0$. This is completely monotone in $w$ since $-d/dw=[(c+kr)(c+3kr)]^{-1}(-d/dr)$ preserves complete monotonicity in $r$. Bernstein's theorem and normalization give the mixture. The mixing variance is nonconstant by monotonicity and nonlinearity of $F$. Hence $S(\sqrt s)^2$, the square of $\mathbb E|F(X)+\sqrt s Z|$, is strictly concave in $s$ by averaging geometric means of two independent copies of the mixing variance translated by $s$. Its tangent at $b^2$ is (2), and any later finite secant already has smaller slope, excluding equality at infinity.

Write $x_t(p)=F^{-1}(tp)$ and $w_t(p)=\varphi(x_t(p))/F'(x_t(p))$. We will use the slope identity
$$
 W_0:=\mathbb E w_b(Z)=m/(2a)=J/(2aS(b)).\tag{3}
$$
Indeed $y=2b\mathbb E w_b(Z)$ by Gaussian integration by parts, or the change of variables $F(x)=bp$ in this integral. At $b=0$ use $F'(0)=1-a/2=a$.

## 2. A quantitative deficit for an independent cubic

In the next sections first use finitely many ordinary coordinates. Write $P=P(Y)$ for a unit vector in the third chaos and $\kappa=\mathbb E P^4-3$. For any fixed $T>0$ we claim
$$
 S(t)-\mathbb E\max(|F(X)|,t|P|)\ge c_T t^4\kappa
       \qquad (0\le t\le T),\tag{4}
$$
with $c_T>0$ allowed to depend also on $F$.

Here are the chaos estimates we need, including justification. Put $\Gamma=|\nabla P|^2/3$. Stein's identity $\mathbb E[P h(P)]=\mathbb E[\Gamma h'(P)]$ follows by Gaussian integration by parts and the degree-three eigenvalue. With $P_j$ denoting projection of $P^2$ onto degree $j$, applying the Gaussian number operator to $P^2$ gives
$$
 \Gamma=1+\tfrac23 P_2+\tfrac13 P_4,\qquad
 \kappa=3\mathbb E[P^2(\Gamma-1)]=2\|P_2\|_2^2+\|P_4\|_2^2.\tag{5}
$$
In particular $\kappa\ge0$ and $\|\Gamma-1\|_2=O(\sqrt\kappa)$.

Represent $P$ by its symmetric third-order kernel $p$ in the Wick polynomial convention, where a degree-$j$ kernel has squared polynomial norm $j!$ times its squared Euclidean tensor norm. Write $\otimes_l$ for contracting $l$ indices. The two partial self-contractions $p\otimes_l p$, $l=1,2$, have norm $O(\sqrt\kappa)$. Indeed $P_2$ has kernel $18(p\otimes_2 p)$, and the two norms coincide by viewing $p$ as a matrix with one index against two. More generally for any bounded-norm symmetric degree-$j$ kernel $q$,
$$
 \|p\otimes_l q\|=O(\kappa^{1/4})\quad(1\le l\le\min(2,j)),\tag{6}
$$
by squaring and applying Cauchy–Schwarz to the inner product of $p\otimes_{3-l}p$ and $q\otimes_{j-l}q$.

These rules use the ordinary product formula for Wick polynomials. Multiplying their generating functions $\exp(\langle h,Y\rangle-|h|^2/2)$ gives the generating function of the sum times the exponential of the sum of pairwise inner products. Comparing coefficients pairs indices between different factors and leaves the unpaired indices in a symmetrized kernel. Each contraction has norm at most the product of the input norms by Cauchy–Schwarz. This also bounds every fixed moment of unit polynomials of bounded degree independently of dimension, by iterating multiplication in $L^2$.

We have $|\mathbb E P^6-15|=O(\kappa)$. In fact Stein's identity gives $\mathbb E P^6=5\mathbb E P^4+5\mathbb E[(\Gamma-1)P^4]$. The degree-two and degree-four parts of $P^4$ have norm $O(\sqrt\kappa)$, since every corresponding product diagram has two factors linked by one or two contractions. Otherwise all links are full triples and the number of free indices is divisible by three. Contract that pair first and then successively append other factors, using the norm estimates above.

Now [Galatan's squared-tail comparison, Theorem 1.2(i)](https://hexagonmath.org/pdf/2612.04540) gives
$$
 G(s)=\mathbb E(|P|-s)_+^2-\mathbb E(|Z|-s)_+^2\ge0\quad(s\ge0).
$$
Integrating powers of $s$ yields
$$
 \int_0^\infty sG(s)\,ds=\kappa/12,\qquad
 \int_0^\infty s^3G(s)\,ds=(\mathbb E P^6-15)/60.
$$
Thus a fixed interval $[0,B]$ carries at least $\kappa/24$ of the first integral, choosing $B$ sufficiently large. Let $p_F$ be the density of $|F(X)|$. Integrating the second derivative of $w\mapsto\mathbb E\max(|F(X)|,w)$, which equals $p_F(w)$ for $w>0$, and then using equality of the second moments of $P,Z$, the difference on the left of (4) is
$$
 \frac{t^3}{2}\int_0^\infty -p_F'(ts) G(s)\,ds.
$$
By the density formula in Section 1, $-p_F'(r)/r$ is continuous and strictly positive even at zero by extension, hence bounded below on $[0,TB]$. This proves (4).

## 3. The first variation in a mixed direction

Use normalized Hermite polynomials $h_j=\mathrm{He}_j/\sqrt{j!}$. A unit cubic involving $X$ and orthogonal to every cubic in $Y$ has the form
$$
 Q(X,Y)=\sum_{j=1}^3 h_j(X) Q_j(Y),\qquad
 \deg_{\rm chaos}Q_j=3-j,\qquad \sum_j\|Q_j\|_2^2=1,
$$
where zero terms are permitted. Define
$$
 H(t,s)=\mathbb E\max(|F(X)|,|tP+sQ|).
$$
We use $\max(|l|,|r|)=(|l+r|+|l-r|)/2$. The linear coefficient at $s=0$ is
$$
 B_1=\mathbb E[Q\operatorname{sgn}(P)\mathbf1_{|F(X)|<t|P|}]
     =\mathbb E[Q_2\psi_t(P)],\qquad
 \psi_t(p)=\int_{-x_t(p)}^{x_t(p)} h_2(x)\varphi(x)\,dx.
$$
Odd powers of $X$ integrate to zero. Since $F'$ is bounded below and $F$ is an odd cubic, $\|\psi_t'''\|_\infty\le C t^3$ by the chain rule. We prove
$$
 |B_1|\le C t^3\kappa^{3/4}.\tag{7}
$$

Take a unit direction $e$ in the $Y$ space. Gaussian integration by parts twice gives
$$
 \mathbb E[\langle e,Y\rangle\psi_t(P)]
  =\mathbb E[\partial_e P\,\psi_t'(P)]
  =\tfrac34\mathbb E[\partial_e\Gamma\,\psi_t''(P)].
$$
Indeed $\partial_eP$ has degree two, and $\partial_e\Gamma=\tfrac23\langle\nabla P,\nabla\partial_eP\rangle$. Each homogeneous part $W_j$ of $\partial_e\Gamma$ ($j=1,3$) has norm $O(\sqrt\kappa)$ by (5). Also
$$
 |\mathbb E P\partial_e\Gamma|
 =\tfrac23|\mathbb E P^2\partial_eP|=O(\kappa^{3/4})
$$
by the preceding identity with $\psi_t$ replaced by $p^3/3$, accounting for both derivatives. In detail, $\mathbb E P^2\partial_e P=\tfrac32\mathbb E P\partial_e\Gamma$. The estimate uses $\|P_2\|_2=O(\sqrt\kappa)$ and $\|\partial_eP\|_2=O(\kappa^{1/4})$ by (6).

For $j=1,3$, $\langle\nabla W_j,\nabla P\rangle$ has $L^2$ norm $O(\kappa^{3/4})$. Its mean is $j\mathbb E W_j P$, estimated above, and the nonconstant parts use partial contractions in (6) with the extra factor $\|W_j\|_2$. Integrating each $W_j$ by parts against $\psi_t''(P)$ proves (7).
## 4. The second variation

Uniformly for bounded $t\ge0$ we have as $s\to0$
$$
 H(t,s)=H(t,0)+s B_1+s^2 B_2+o(s^2),\tag{8}
$$
where
$$
 B_2=\mathbb E\left[
 w_t(P)\frac{ Q(x_t(P),Y)^2+Q(-x_t(P),Y)^2 }2\right].
$$
Here uniformity includes all input dimensions and all unit $P,Q$ as above. To justify the expansion, condition on $Y$ in the two absolute values. For $F(X)\pm tP$ the single root $x_0$ is $\mp x_t(P)$. For the perturbation by $\pm s Q$ the derivative of the absolute value integral in $s$ is the integral of $\pm Q$ times the sign. When the perturbed polynomial is increasing with root $x_s$, differentiating at the moving root gives second derivative
$$
 2\varphi(x_s)Q(x_s,Y)^2/(F'(x_s)\pm s\partial_x Q(x_s,Y)).
$$
Let $N=1+\sum_j|Q_j(Y)|$. If $|s|N$ is below a sufficiently small fixed constant, the denominator is bounded below by a positive multiple of $1+x_s^2$, since $k>0$. The root is unique and $|dx_s/ds|\le C N(1+|x_s|)$. A further derivative is bounded by $C N^3$ using the Gaussian factor. This gives an integrable uniform Taylor error. On the exceptional event use the Lipschitz bound $C|s|N$ on the change, and $C N,C N^2$ on the two coefficients at zero. Uniform fourth moments of $N$ make the contribution to the error $o(s^2)$.

We claim that for any sequence with $t\to b$ and, when $b>0$, $\kappa\to0$,
$$
 \limsup B_2<W_0,\tag{9}
$$
with a gap depending only on the chosen parameters. If $b=0$, $x_t(P)\to0$ in probability and all the scalar coefficient functions $w_t(P)h_i(x_t(P))h_j(x_t(P))$ are uniformly bounded. By the fourth moment bounds the only surviving contribution is $W_0\|Q_2\|_2^2/2$ up to $o(1)$.

For $b>0$ we give the independence argument explicitly. As $\kappa\to0$, for each fixed $i,j$ and bounded continuous $G$,
$$
 \mathbb E[Q_iQ_j G(P)]-\mathbb E[Q_iQ_j] \mathbb E G(Z)\to0.
$$
To see it set $B=Q_iQ_j$ and differentiate $\phi(v)=\mathbb E[B e^{ivP}]$. Integration by parts using the eigenvalue of $P$ gives
$$
 \phi'(v)=-v\mathbb E[B\Gamma e^{ivP}]
 +\tfrac i3\mathbb E[\langle\nabla P,\nabla B\rangle e^{ivP}].
$$
The first term is $-v\phi(v)+o(1)$ by (5), uniformly on compact intervals. In the second term use the product rule, Cauchy–Schwarz and (6) on each factor of degree at most two to get $o(1)$. Solving this perturbed differential equation gives $\phi(v)-\phi(0)e^{-v^2/2}\to0$. The signed measures in the $P$ variable weighted by $B$ have uniformly bounded and tight total variations by Cauchy–Schwarz and $\mathbb E P^2=1$. The assertion follows by subsequence extraction and Fourier uniqueness. This also permits uniformly bounded tests depending on $t$ that converge uniformly on compact sets.

Apply the assertion in $B_2$. Off-diagonal terms vanish by orthogonality of the $Q_j$. Up to $o(1)$ we get a convex combination of the three numbers
$$
 \mathbb E[w_b(Z)h_j(x_b(Z))^2],\qquad j=1,2,3.
$$
Each is strictly less than $W_0$. Indeed the change of variable $x=x_b(Z)$ makes the comparison an integral of $h_j(x)^2-1$ against $\varphi(x)e^{-F(x)^2/(2b^2)}$ up to a positive factor. For $r>0$ the integrals of $(h_j^2-1)\varphi$ over $[r,\infty)$ equal $\varphi(r)$ times, respectively,
$$
 r,\qquad (r^3+r)/2,\qquad (r^5-r^3+6r)/6.
$$
These follow by Gaussian integration by parts and are strictly positive. Their integrals over the positive half-line starting at zero vanish. Weighting by the strictly decreasing exponential therefore gives a strictly negative integral, proving (9).

## 5. The mixed mass is absorbed

For a candidate pair let
$$
 m'=\mathbb E Xu,\quad d'=\mathbb E D(X)u,\quad
 z=|m'-\lambda d'|,\quad y'=\|\Pi_3^Y v\|_2,\quad r=\sqrt R.
$$
Normalize the projections of $v$ onto the independent and remaining cubic subspaces to give $P$ and $Q$, using arbitrary such unit polynomials for zero projections. For every $t,s\ge0$ we have
$$
 z+t y'+s r\le H(t,s).
$$
Use $|u|+|v|\le1$ pointwise and choose the sign of $F$ to realize the absolute value in $z$. Also
$$
 c_1-a c_3\le(m')^2-a(d')^2+a(y')^2+a r^2
 \le z^2/L+a(y')^2+a r^2.                                  \tag{10}
$$
The last inequality follows by completing the square. If the theorem failed there would be a sequence with $0<r\to0$ and $c_1-a c_3\ge J-o(r^2)$, since (2) already gives the bound at $r=0$. Then $z^2/L+a(y')^2\to J$ by (2), (4) and the identity
$$
 z^2/L+a(y')^2=\max_{0\le t\le\infty}\frac{(z+t y')^2}{L+t^2/a}.
$$
Uniqueness of the maximum for $S(t)$ in (2) implies that the maximizing $t$ in this last formula tends to $b$. In particular $z$ stays bounded below and we may take
$$
 t=aL y'/z,\qquad s=aL r/z.
$$
Then $s$ is comparable to $r$. When $b>0$, necessarily $\kappa\to0$ by (4), since $H(t,0)$ is squeezed between $z+t y'$ and $S(t)$ with their difference tending to zero.

Combining (4), (7) and (8) shows
$$
 H(t,s)\le S(t)+s^2 B_2+o(s^2).
$$
Indeed $|s B_1|\le c_T t^4\kappa+C' s^2 t^2\sqrt\kappa$ by Young's inequality, and $t^2\sqrt\kappa\to0$ in either case. Thus (9) gives some $\eta>0$ with
$$
 z+t y'+s r\le S(t)+(W_0-\eta)s^2
$$
eventually. Squaring, using (2), (3) and $S(t)\to S(b)$ gives
$$
 (z+t y'+s r)^2\le J(L+t^2/a+s^2/a)-\eta S(b)s^2.
$$
Divide by $L+t^2/a+s^2/a$. By our choices of $s,t$ the quotient on the left is exactly the upper bound in (10). This contradicts the assumed score and proves (1).

Finally all support inequalities in (10) and the comparison with $H$ use only the grade-one axis and the two normalized cubic polynomials, not the remaining coordinates of the tests. They work directly for graded inputs by transferring the polynomial inequalities. In detail, approximate the coefficients $Q_j$ and $P$ in $L^2$ by truncating to finitely many inputs and renormalizing. In each polynomial replace each normal of grade two or three, consistently across all polynomials, by a normalized sum of many independent products of that many ordinary normals on disjoint blocks. Grades up to three involve those higher-grade inputs at most linearly, hence each chaos is preserved as an ordinary homogeneous chaos of the same degree, with the joint second moments unchanged. The central limit theorem gives joint convergence in distribution. Uniform bounds on every fixed moment justify passage of the expectations in (4), (7), (8) and the second variation formula. The uniform remainder and estimates survive these limits. For (9) one may approximate each member of a putative violating sequence closely enough in $B_2$ and $\kappa$ to obtain an ordinary violating sequence. This proves the stated extension.

For context, [Gaussian duality](https://arxiv.org/pdf/2610.10477) minimizes the uncorrected scalar game over all allowed multipliers. This result concerns the particular family supported in degrees one and three. A global answer still requires control away from the indicated neighborhood and a comparison across multipliers.
