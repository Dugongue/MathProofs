# Every antiperiod is excluded in the scalar Grothendieck game

Let $K$ be the real Grothendieck constant, $I=1/K$. A scalar Gaussian correlation is
$$
 H(t)=\mathbb E f(X)g(tX+\sqrt{1-t^2}\,Y)=\sum_{j\ {\rm odd}}c_jt^j
$$
for independent standard Gaussian vectors of arbitrary finite dimension and odd measurable functions bounded by one. We include mixtures and closure in coefficient $\ell^1$. Write $q(H)=\sum q_jc_j$. The Gaussian duality of [Heilman, Jones and Malavolta](https://arxiv.org/pdf/2610.10477) gives
$$
 I=\sup_H L(H)=\min_q v(q),\quad
 L(H)=c_1-\sum_{j>1}|c_j|,\quad v(q)=\sup_H q(H)
$$
for $q_1=1$, $|q_j|\le1$. Call $H$ sharp when $L(H)=I$.

**Theorem.** If $h\ge2$ is even and $q_{j+h}=-q_j$ on the odd indices then
$$
 v(q)\ge \frac{1.874}{\pi}>0.596.
$$
In particular, no minimizing profile has an antiperiod, using $I\le1000/1773$ from the cited paper. For every sharp $H$,
$$
 c_j\le0\quad(j>1),\qquad H(1)=I .
$$
Section 4 also bounds the total positive higher mass by a power of the deficit $I-L(H)$. The theorem does not exclude periodic minimizing profiles or nonlinear sharp laws with all higher coefficients nonpositive. The exact value is still open.

The mechanism is an operation on all odd scalar correlations. We use the quadratic phases and three-cycle determinant of [Xie and Zhang, Sections 2–4](https://arxiv.org/pdf/2608.14817), placing their auxiliary variables in grade $h/2$. At the antiperiodic roots this realizes a simultaneous sign change on degrees three modulo four. Applying it to a polynomial correlation removes a cubic contribution without cost in the linear coefficient.

## 1. A transfer at the roots of minus one

For any odd scalar correlation $H$, the vector of values
$$
 \left(\sum_{n\ {\rm odd}}(-1)^{(n-1)/2}c_n z^n\right)_{z^h=-1} \tag{1}
$$
is a limit of vectors of values of admissible correlations at these same roots. All series converge absolutely since $\sum|c_n|\le1$ by the orthogonal Hermite expansion and Cauchy–Schwarz. The coefficient of degree $n$ is the inner product of the two projections onto that degree. This also holds for Euclidean vector outputs with inner products in the expectation.

### Graded variables

Independently for each auxiliary coordinate we may use a pair of standard normals with cross correlation $t^r$, where $r$ is a positive integer. Functions must be odd under simultaneous negation of the odd-grade inputs. To justify the construction, replace a grade-$r$ coordinate by a normalized sum of independent products of $r$ ordinary coordinates on each side, using disjoint input sets. The joint central limit theorem gives the desired variables at each $t$. For bounded continuous tests this gives pointwise convergence. Coefficients converge individually by the uniform coefficient bound, diagonal extraction and uniqueness inside the disk. For each autocorrelation the coefficients are nonnegative with sum equal to evaluation at one. Thus the tails are uniformly small and by Cauchy–Schwarz the same is true for the cross correlation. This proves convergence in coefficient norm. Bounded measurable tests follow by approximating in Gaussian $L^2$ with bounded continuous tests of the same parity. The graded Hermite expansion uses total weighted degree and the same Cauchy–Schwarz estimate.

### Random directions

Fix integers $m\ge3,d\ge1$ and put $\varepsilon=(2\pi/d)^{1/3}$. Use auxiliary grade-$h/2$ variables $U$ consisting of independent three-dimensional standard Gaussian blocks, $d$ copies for each triple of distinct labels $i<j<k$ from $1,\ldots,m$. Define angles $\theta_s(U)$ initially zero. For each block $(x,y,w)$ on $(i,j,k)$ add respectively
$$
 \tfrac{\varepsilon}{2}(yw,xw,xy)
$$
to the three corresponding angles. The factor $1/2$ uses standard Gaussian normalization before any Fourier rescaling. Define unit vectors with two entries per label,
$$
 a(U)=m^{-1/2}(\cos\theta_s(U),\sin\theta_s(U))_{s=1}^m,\qquad
 b(U)=m^{-1/2}(\cos\theta_s(U),-\sin\theta_s(U))_{s=1}^m.
$$
Set $\rho(U,V)=\langle a(U),b(V)\rangle$. Replace each ordinary argument of $f$ by a fresh block of $2m$ ordinary normals projected onto $a(U)$, and the corresponding argument of $g$ by the matching block projected onto $b(V)$. The angles are quadratic, so parity is preserved. Conditional on the auxiliaries the ordinary arguments are independent across coordinates with cross correlation $t\rho(U,V)$. Hence the new admissible correlation is
$$
 H_{d,m}(z)=\sum_{n\ {\rm odd}} c_n z^n A_n(z^{h/2}),\qquad
 A_n(s)=\mathbb E_s\rho(U,V)^n ,
$$
where $\mathbb E_s$ on the real interval uses coordinatewise correlation $s$. Each $A_n$ is a correlation of the unit tensors $a^{\otimes n},b^{\otimes n}$, with absolute coefficient sum at most one. Thus the formula holds on the closed disk by absolute convergence and equality on the real interval.

### The phase limit

At $z^h=-1$ the argument of $A_n$ is $\pm i$. We verify
$$
 \lim_{m\to\infty}\lim_{d\to\infty}A_n(\pm i)=(-1)^{(n-1)/2}
 \quad(n\ {\rm odd}). \tag{2}
$$
Expand $\rho^n$ as a uniform average of exponentials by choosing $n$ independent labels and $n$ independent signs. Write $\mu_s$ for the sum of signs at label $s$. Each exponential has phase $\sum_s\mu_s(\theta_s(U)+\theta_s(V))$. For one block put
$$
 B=\begin{pmatrix}0&c&b\\ c&0&a\\ b&a&0\end{pmatrix},
 \qquad (a,b,c)=(\mu_i,\mu_j,\mu_k).
$$
The phase contribution is $\varepsilon(U^\top B U+V^\top B V)/4$ using the block variables. For real correlation $s$, diagonalizing the sum and difference of the two Gaussian blocks shows the squared expectation of its complex exponential is
$$
 \prod_{\lambda\in\operatorname{spec}B}
 \big[(1-i\varepsilon(1+s)\lambda/2)
     (1-i\varepsilon(1-s)\lambda/2)\big]^{-1}
$$
with multiplicities. For fixed $m,n$ and small $\varepsilon$ this continues to $s=\pm i$ with the local square root at one. Indeed the expectation has its own absolutely convergent Hermite series, and all factors are close to one uniformly on the closed disk. At either point the bracket becomes $1-i\varepsilon\lambda-\varepsilon^2\lambda^2/2$. Its logarithm is $-i\varepsilon\lambda-i\varepsilon^3\lambda^3/6+O_n(\varepsilon^4)$. Since $\operatorname{tr}B=0$ and $\operatorname{tr}B^3=6abc$, the $d$ independent copies contribute in the limit $\exp(i\pi abc)=(-1)^{abc}$.

Multiply over triples. When the chosen labels are distinct, the result is $(-1)^{\binom n3}=(-1)^{(n-1)/2}$ for odd $n$. All limiting products have modulus one, and the probability of a repeated label tends to zero as $m$ grows. This proves (2). Dominated convergence using $|A_n(\pm i)|\le1$ gives (1), first for single ordinary pairs and then for mixtures and coefficient limits by linearity and approximation.

## 2. A uniform scalar lower test

Set
$$
 P(t)=0.937t+0.13t^3 .
$$
The coefficient norm of $p=\sin P$ is below $0.99982$. To check it, collect like powers through sine Taylor order seventeen and add $2(1.067)^{19}/19!$ for the remaining norm, as in the [rational verification](infinite_game.py). Since $|P(t)|<\pi/2$ on the real interval, $2P/\pi$ is an admissible correlation. Indeed for any odd $p$ of coefficient norm at most one we can replace the argument of each ordinary correlation by $p(t)$. Combine independent Gaussian coordinates of grades $j$ with weights $\sqrt{|[t^j]p|}$ on both sides and coefficient signs on one side. Pad to unit variances with independent unused coordinates. The graded construction justifies polynomial inputs and truncation gives general $p$ by absolute summability. Apply this to the hyperplane correlation $2\arcsin(t)/\pi$.

Average $2P/\pi$ with the sequence from (1) for this same correlation. At each of the $h$ roots the result converges to $1.874z/\pi$. For any series $F$ write
$$
 C_j=\sum_{k\ge0}(-1)^k[z^{j+kh}]F,\qquad 0\le j<h.
$$
The polynomial $\sum_{j<h}C_j z^j$ interpolates $F$ at the roots, hence its coefficients depend continuously on their values by invertibility of the Vandermonde matrix. An antiperiodic game evaluates $F$ as $\sum_{j<h,\ j\ {\rm odd}}q_j C_j$ on odd series. Thus the averaged correlations have limiting game score $1.874/\pi$, proving the uniform lower bound. This argument uses convergence at the roots only. It gives no unrestricted linear correlation with that slope.

## 3. A uniform finite obstruction

There is an absolute integer $N\ge2$ such that for every minimizing $q$ and every positive even $h$,
$$
 \max_{1\le k\le N}\big(1-(-1)^k q_{1+kh}\big)>1/50. \tag{3}
$$
The length is independent of the spacing $h$. To see this, retain just one finite choice of $m,d$ in the phase construction, large enough that $|A_1(i)-1|,|A_3(i)+1|<1/100$. Each $A_n$ is even by the quadratic angles. Write $A_n(s)=B_n(s^2)$, so $\|B_n\|_1\le1$ in absolute coefficient norm.

Set $u_M(w)=M^{-1}\sum_{k=0}^{M-1}(-w)^k$ and $p(t)=t u_M(t^h)$. Put $\alpha=1.874/\pi$ and $\beta=0.26/\pi$. Average the ordinary correlation $\alpha p+\beta p^3$ with the phase construction applied to $\alpha t+\beta t^3$, using ordinary blocks with cross correlation $p(t)$ in place of $t$ and leaving the auxiliary correlation at $t^{h/2}$. This gives the admissible law
$$
 F(t)=\alpha p(t)\frac{1+B_1(t^h)}2
       +\beta p(t)^3\frac{1+B_3(t^h)}2 .
$$
Indeed one implements $p$ independently on each matched ordinary coordinate pair by the graded substitution in Section 2, before projection onto the random directions. Approximation of the initial correlation in coefficient norm is valid since the map on its $n$th monomial is $p^nB_n(t^h)$ of norm at most one.

For any absolutely summable series $B$,
$$
 \|u_M(w)(B(w)-B(-1))\|_1
 \le\sum_{l\ge0}|[w^l]B|\,\min(2,2l/M)\longrightarrow0.
$$
This follows by shifting the alternating coefficient string by $l$. Substituting $w=t^h$ preserves the norm. Thus for one sufficiently large $M$ independent of $h$ we have $\|F-\alpha p\|_1<1/100$, since the limiting upper bound is $(\alpha+\beta)/200$. Take $N=M$ with $M\ge2$. Failure of (3) would imply
$$
 I\ge q(F)\ge 0.98\alpha-0.01>1000/1773 ,
$$
a contradiction.

## 4. Stability for near-optimal laws

There are absolute constants $C<\infty$ and $\gamma>0$ such that for every admissible $H$ with $\delta=I-L(H)$,
$$
 \boxed{\displaystyle\sum_{j>1}(c_j)_+\le C\delta^\gamma.} \tag{4}
$$
This controls all degrees at once. The exponent below is existential and is not intended as a numerical estimate.

Fix a minimizing $q$. Suppose $b=c_r>0$ for $r=1+h>1$. Write $E_k=1-(-1)^k q_{1+kh}$, so $E_0=0$. For any odd series $p$ of norm at most one, substitution gives
$$
 I\ge q(H\circ p)\ge L(H)-c_1(1-q(p))+b(1+q(p^r)).
$$
Use $p=(1-1/r)t+(-1)^k t^{1+kh}/r$. Then $1-q(p)=E_k/r$. In the binomial expansion of $1+q(p^r)$, each term is a probability weight times a nonnegative quantity. The term choosing the second summand exactly once contributes $(1-1/r)^{r-1}E_{k+1}$, since $r+kh=1+(k+1)h$. Its weight is at least $1/e$. Consequently
$$
 E_{k+1}\le(e/b)(\delta+E_k/r),\qquad
 E_k\le k(e/b)^k\delta\quad(k\ge1).
$$
By (3), $b\le e(50N\delta)^{1/N}$. In particular all positive higher coefficients vanish at zero deficit.

To sum this estimate, apply $L(H(st))\le I$ for $0<s<1$. It gives
$$
 \sum_{j>1}|c_j|(1-s^j)\le\delta+c_1(1-s)\le\delta+1-s.
$$
For $D\ge2$ take $s=1-1/D$. The absolute mass at indices $j\ge D$ is at most $(\delta+1/D)/(1-e^{-1})$. For $0<\delta<1$ use $D=\lceil\delta^{-1/(2N)}\rceil$ and the individual bound below $D$. This proves (4) with $\gamma=1/(2N)$, the case $\delta\ge1$ following from $\|H\|_1\le1$.

In particular $H(1)=L(H)+2\sum_{j>1}(c_j)_+$ tends to $I$ for every maximizing sequence. The same tail bound gives relative compactness of each such sequence in coefficient norm by diagonal extraction. At exact sharpness, division by $1-s$ and passage to the limit give $\sum_{j>1}j|c_j|\le c_1$. These conditions still allow an exactly linear law and do not determine its slope.
