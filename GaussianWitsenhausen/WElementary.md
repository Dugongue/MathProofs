# Neither nonlinear Witsenhausen controller has an elementary formula

## 1. Statement

Let $X\sim N(0,\sigma^2)$ and $V\sim N(0,1)$ be independent, with $\sigma,k>0$. Write $f$ for the intermediate state and $g$ for the second estimate. The cost over measurable policies is
$$
 J(f,g)=\mathbb E[k(f(X)-X)^2+(f(X)-g(f(X)+V))^2].
$$
Here $k$ is the actual weight, equal to the square of the parameter used by [Lu and Li, version 2](https://arxiv.org/pdf/2610.25853v2). If $\sigma>1/2$, define $s_*\in(0,1)$ and $K$ by
$$
 \sigma^2s_*(2-s_*)(1+s_*)^2=1,\qquad K=(2-s_*)^2(1-s_*^2).
$$
The left side of the first equation increases strictly from zero to $4\sigma^2$. For $\sigma\le1/2$ put $K=0$.

An **elementary germ** here allows arbitrary complex constants, the variable, field operations, arbitrary local algebraic functions, exponentials and local logarithms in any finite tower. For example, unrestricted trigonometric functions and their local inverses are allowed. An expression is evaluated where the chosen branches give analytic germs. Identities on a set of positive measure always refer to Lebesgue measure.

**Theorem.** If $0<k<K$, neither policy of any optimum agrees with an elementary analytic branch on any set of positive measure in its interval of definition. Even countably many such branches cannot represent either optimal policy almost everywhere. If $k\ge K$, the linear-optimality theorem of Lu and Li supplies elementary policies, allowing parameter-dependent constants.

The negative assertion is proved below without relying on the positive assertion. The example $(\sigma,k)=(5,1/25)$ falls on the negative side. The same exclusions apply to $f(x)-x$ and either sign of $g$. We do not decide whether the optimal cost has a special formula in its parameters or whether broader classes such as solutions of arbitrary nonlinear differential equations suffice.

The proof uses the tail comparison of [Lu and Li, version 1, Lemmas 3–4](https://arxiv.org/pdf/2610.25853v1), here along a sequence of rescalings as in *Which formulas can describe a Witsenhausen optimum?* Elementary functions can oscillate, including on a logarithmic scale. Sections 2–4 prove a reduction for globally meromorphic quotients of entire functions of finite order. Section 5 applies it to the posterior mean. Sections 6–7 treat the inverse function that specifies each branch of the first policy. The differential field arguments are inspired by [Rosenlicht's proof of Liouville's theorem](https://msp.org/pjm/1968/24-1/pjm-v24-n1-p16-p.pdf). We give the reduction in detail since an elementary expression can contain arbitrary nested exponentials, logarithms and algebraic functions.

## 2. A finite-order logarithm lemma

Work at an ordinary base point in an algebraic closure of the field of complex meromorphic germs there. The derivation $D=d/dz$ extends uniquely through algebraic extensions and its constants remain $\mathbb C$. Indeed, differentiating the monic minimal polynomial of an algebraic constant forces its coefficients to be constants. Let $\mathcal M$ denote the field of quotients of entire functions of finite order, meaning each entire function satisfies a bound $\exp(C(1+|z|)^p)$ on its modulus for some $C,p$. This is a differential field by Cauchy estimates. Write $B$ for its algebraic closure in the ambient field.

Call a germ **integral over $\mathbb C[z]$** if it solves a monic polynomial equation with coefficients in $\mathbb C[z]$. Its branches are locally bounded over finite points and have at most polynomial growth at infinity by the root bound. For such an $h$, $e^h$ belongs to $B$. Take the elementary symmetric functions of the exponentials over all branches. They are single-valued, extend across finite exceptional points by boundedness and are entire of finite order. At a branch point exponentiation is understood on a local ramified cover. Let $A\subset B$ be the algebraic closure of the field generated over $\mathbb C(z)$ by these exponentials. It is a differential field since $Dh$ is algebraic over $\mathbb C(z)$.

We will use the following elementary facts about finitely many members of $B$. They can be made single-valued meromorphic on a common connected finite-sheeted branched cover of the plane, and each branch satisfies a polynomial equation with coefficients in $\mathcal M$. To see this, remove the discrete set of poles and discriminant zeros of their monic separable equations. Analytic continuation permutes finitely many root tuples. Take the connected component given by the chosen germs. Above each removed point, a punctured disk lifts to finitely many punctured disks with maps $w\mapsto w^e$ in centered coordinates. The root bound gives at most pole growth there, so the sheets fill in meromorphically. This also realizes algebraic germs used at the base point, by the local Puiseux description or by realizing a primitive element of the joint finite extension and choosing the corresponding branch.

**Lemma.** Suppose $h$ is holomorphic on such a finite cover, and $e^h$ there satisfies a monic polynomial over $\mathcal M$ with nonzero constant coefficient. Then $h$ is integral over $\mathbb C[z]$.

**Proof.** First, for a nonzero entire function $F$ of finite order and every finite $p\ge1$, the angular $L^p$ norm of $\log|F(re^{i\theta})|$ is bounded by a power of $r$ for $r\ge2$. Remove any zero at zero. Jensen's formula gives polynomially many zeros inside $4r$ by applying the formula at $8r$. Choose $S$ between $3r$ and $4r$ whose circle has no zeros. Subtract from $\log|F|$ the sum over zeros $a$ inside $S$ of
$$
 \log\left|\frac{S(z-a)}{S^2-\bar a z}\right|.
$$
The harmonic remainder is bounded above by a polynomial in $r$ on the boundary and below at zero by $\log|F(0)|$. Harnack's inequality applied to a constant upper bound minus this remainder gives polynomial two-sided bounds on $|z|=r$. Each subtracted term has bounded angular $L^p$ norm uniformly, by rescaling to radius one. Indeed $\log|e^{i\theta}-a/r|$ for $|a/r|\le4$ has this property by comparison near the closest angle with $\log|\theta|$ after rotation, and the scaled denominator is bounded above and away from zero. This proves the assertion, also for nonzero quotients by subtraction.

The polynomial equations of $e^h$ and its reciprocal, with the ordinary root bound, now give polynomial angular $L^p$ bounds on $\max_j|\operatorname{Re} h_j|$, where $j$ ranges over the sheets. In detail, bound $\log^+|e^{\pm h_j}|$ by a constant plus a sum of $\log^+$ of the nonzero coefficients of the two monic equations. The estimate holds away from the discrete exceptional points, which do not affect angular integration.

For each positive integer $m$ there is a constant $C_m$ such that
$$
 |w|^{2m}\le C_m|\operatorname{Re}w|^{2m}+2(-1)^m\operatorname{Re}(w^{2m}).
$$
On the unit circle the last term exceeds one near the imaginary axis, and elsewhere the first term can be chosen sufficiently large. Sum this inequality over the sheets and average on the circle. The trace $\sum_j h_j^{2m}$ is entire, since it is single-valued and locally bounded, so its angular mean is its value at zero. This proves polynomial bounds for the means of $\sum_j|h_j|^{2m}$. In particular the elementary symmetric functions of the $h_j$ are entire with polynomial bounds on their angular $L^1$ norms. Cauchy's coefficient formula makes these polynomials, proving the lemma. $\square$

## 3. Two descent properties

For a nonzero element $a$ write $L(a)=Da/a$. For a pair $A\subset B$ of algebraically closed differential fields as above consider the following properties, with arbitrary finite lists and $c_i\in\mathbb C$.

1. If $u\in B$ and $Du=\sum_i c_i L(a_i)$ with $a_i\in A^\times$, then $u\in A$.
2. If $v\in B^\times$ and $L(v)=Du+\sum_i c_i L(a_i)$ with $u\in A$ and $a_i\in A^\times$, then $v\in A$.

**Base case.** On a common cover as in Section 2 consider any relation
$$
 du=\sum_i c_i\,db_i/b_i,\qquad u,b_i\in B,\quad b_i\ne0.
$$
All poles on the right are at worst simple, so $u$ has no poles on the cover. Express the constants $c_i$ in a fixed rational basis $\lambda_j$ of their finite-dimensional rational span, writing $c_i=\sum_j\lambda_j q_{ji}$. On every closed loop avoiding the zeros and poles of the $b_i$, the periods of $db_i/b_i$ are integer multiples of $2\pi i$. The relation has zero period, so rational independence gives zero period for each $\omega_j=\sum_i q_{ji}\,db_i/b_i$. This also annihilates all residues by small circles. Each $\omega_j$ therefore extends holomorphically with a single-valued primitive $h_j$ on the cover. For a common positive denominator $N$,
$$
 e^{Nh_j}=\text{constant}\ \prod_i b_i^{Nq_{ji}}.
$$
The constant is nonzero. By the lemma $Nh_j$ is integral over $\mathbb C[z]$. Thus $u=\sum_j\lambda_j h_j+\text{constant}$ lies in $A$, proving property 1. For property 2 rearrange as $du=dv/v-\sum_i c_i\,da_i/a_i$ and choose the basis with $\lambda_1=1$. The product for $j=1$ contains $v^N$ and otherwise only powers of the $a_i$. Its left side belongs to $A$, proving $v\in A$ by algebraic closure.

**Tower step.** Suppose both properties hold. Adjoin the same element $t$ transcendental over $B$ to both fields and take their relative algebraic closures $A_1=\overline{A(t)}$, $B_1=\overline{B(t)}$ in the ambient field. Treat either
$$
 Dt=L(b),\quad b\in A^\times\qquad\text{or}\qquad Dt=t\,Da,\quad a\in A.
$$
Call these the logarithm and exponential cases. We prove that both properties persist. All fields used have constants $\mathbb C$ for $D$.

Let $\partial$ be the derivation over $B$ taking $t$ to $1$ or $t$, respectively. It commutes with $D$ by checking on $B(t)$ and uniqueness of extension. Its kernel in $B_1$ is $B$, and in $A_1$ it is $A$, by the minimal polynomial argument. We use two facts about ordinary differentials relative to $B$, denoted by $d_t$. Any finite list in $B_1$ lies in a finite extension of $B(t)$, the function field of a smooth projective curve over the algebraically closed field $B$. In a local parameter the differential of a function with a pole of order $l$ has a pole of order $l+1$, whereas logarithmic differentials have only simple poles, with integer residues. Thus an exact differential equal to a sum of logarithmic differentials vanishes, since the differentiated function has no poles and is constant. Also, if
$$
 d_t v/v=\sum_i c_i\,d_t a_i/a_i+c\,d_t t/t,
$$
then $v=v_0 t^{q_0}\prod_i a_i^{q_i}$ for some $v_0\in B^\times$ and rational $q_i,q_0$. Indeed the divisor identity from residues is a finite integer linear system with a complex solution, hence has a rational solution. Clear denominators and the resulting quotient has zero divisor. If the last term is absent take $q_0=0$. These arguments only use local orders and the fact that a nonconstant algebraic function has a pole on its complete curve.

We will also use the following rule. Any sum $\sum_i c_i L(a_i)$ with $a_i\in A_1^\times$ that lies in $B$ can be written as a sum of constant multiples of $L(b_i)$ for $b_i\in A^\times$, plus in the exponential case a constant multiple of $Da$. Indeed the sum lies in $A_1\cap B=A$ by the kernel calculation. Take normalized trace from a common finite extension of $A(t)$ containing the $a_i$. Each logarithmic derivative becomes the logarithmic derivative of the norm divided by the extension degree, since $D$ commutes with the embeddings. For a rational function in $t$ with leading term $b_0 t^j$ at infinity its logarithmic derivative has constant term $L(b_0)$ in the logarithm case and $L(b_0)+jDa$ in the exponential case. This follows by differentiating its Laurent expansion. Taking this coefficient proves the rule.

For property 1 in the larger fields let $Du=\sum_i c_i L(a_i)$. Commuting derivatives gives
$$
 \partial u-\sum_i c_i\,\partial a_i/a_i=C\in\mathbb C.
$$
In the logarithm case this means $d_t(u-Ct)$ is a sum of logarithmic differentials. In the exponential case $d_t u$ is such a sum, with additional term $C\,d_t t/t$. Indeed evaluation on the nonzero $\partial$ determines an ordinary differential in this one-variable function field. Thus $u_0=u-Ct$ or $u_0=u$, respectively, lies in $B$. Its $D$ derivative is the initial sum minus $C L(b)$ in the first case and simply the initial sum in the second. Use the rule above and subtract a constant multiple of $a$ from $u_0$ if needed to remove the $Da$ term. Property 1 for the original fields gives $u_0\in A$, so $u\in A_1$.

For property 2 let $L(v)=Du+\sum_i c_i L(a_i)$ with $u,a_i\in A_1$. Now
$$
 \partial v/v-\partial u-\sum_i c_i\,\partial a_i/a_i=C\in\mathbb C.
$$
In the logarithm case $u_0=u+Ct$ lies in $A$ by the exact differential argument. In the exponential case $u_0=u$ lies in $A$ by the same argument. What remains gives the logarithmic divisor identity above, with $q_0=0$ in the logarithm case. Substituting the resulting expression for $v$ back into the $D$ equation gives
$$
 L(v_0)=Du_0+\sum_i(c_i-q_i)L(a_i)
 +\begin{cases}-C L(b)&\text{logarithm case},\\ -q_0 Da&\text{exponential case}.\end{cases}
$$
The sum lies in $B$, so the rule and property 2 for the original fields give $v_0\in A$. Therefore $v\in A_1$. This proves the tower step.

**Consequence.** Every elementary germ belonging to the original $B$ belongs to the original $A$. Follow its finite expression, keeping each intermediate germ in the current smaller field. Algebraic operations are already allowed. For a logarithm or exponential, if the new germ belongs to the current larger field, the corresponding descent property puts it in the smaller field. Otherwise it is transcendental over the larger field and the tower step applies. At the end intersect back down, using $A_1\cap B=A$ at every step. All expressions can be taken at a common ordinary point by moving inside the defining open set of their branches.

## 4. A monotone function in this field has linear rescalings

Let $g\in\mathcal M$ be holomorphic on the real line, nondecreasing there and of at most linear growth there. Suppose it has an elementary germ. Then there are $R_j\to\infty$ and $\beta\in\mathbb R$ with
$$
 g(R_j y)/R_j\ \longrightarrow\ \beta y
 \qquad\text{locally uniformly for }y>0. \tag{1}
$$
Here linear growth refers to a bound $|g(y)|\le C(1+|y|)$, with no prior assumption about the existence of a limiting gain.

Indeed, the consequence in Section 3 and clearing denominators in one algebraic equation give
$$
 \sum_l P_l(z,g(z))e^{h_l(z)}=0,
$$
where $P_l$ are complex polynomials, $h_l$ are integral over $\mathbb C[z]$, and the left polynomial in the second argument before substitution is nonzero as a polynomial of germs. Continue to a sufficiently large positive ray, bypassing the finitely many algebraic branch points and the poles of $g$. There each $h_l(x)$ has a convergent Puiseux expansion at infinity with finitely many positive powers. Indeed a common finite root substitution around infinity removes the finite branch permutations, and polynomial growth leaves at worst a pole. Write
$$
 h_l(x)=p_l(x)+r_l(x)
$$
with $p_l$ its positive powers. The factors $e^{r_l}$ are analytic in $x^{-1/N}$ near zero for one positive integer $N$. Group equal $p_l$ and substitute $g(x)=x w(x)$. We obtain
$$
 \sum_p e^{p(x)} B_p(x,w(x))=0,
$$
where $B_p$ are polynomials in the second argument with coefficients meromorphic in $x^{-1/N}$ near zero. Discard identically zero polynomials. At least one survives by the nonzero polynomial condition.

Take the largest real part of $p$ in eventual order on the positive ray. Among its group keep the largest leading power of $x$ occurring in any coefficient. Divide by the positive exponential of that real part and by that power of $x$. Exponentially smaller groups and lower powers tend to zero uniformly as $x\to\infty$ since $w(x)$ is bounded. Thus
$$
 \sum_{l=1}^d e^{i\psi_l(x)} Q_l(w(x))=o(1),\tag{2}
$$
where each $Q_l$ is a nonzero polynomial, and distinct real phases $\psi_l$ differ by nonzero sums of positive rational powers of $x$.

Take any sequence $T_j\to\infty$. By monotonicity and local boundedness, after extraction $g(T_j y)/T_j\to b(y)$ at continuity points of a nondecreasing function $b$ on $(0,\infty)$. Put $w_\infty(y)=b(y)/y$. Substitute $x=T_j y$ into (2), take squared absolute values and integrate on an arbitrary compact positive interval of nonzero length. We can replace $w(T_j y)$ by $w_\infty(y)$ in the integral with an error tending to zero by dominated convergence. Each off-diagonal integral tends to zero. Indeed for a phase difference with largest power $\gamma>0$, its first derivative in $y$ has magnitude at least $c T_j^\gamma$ and the second has magnitude at most $C T_j^\gamma$ there for large $j$. Integration by parts suffices for smooth amplitudes, then $L^1$ approximation for the fixed bounded measurable amplitudes. Consequently
$$
 \sum_l\int |Q_l(w_\infty(y))|^2\,dy=0.
$$
It follows that $w_\infty$ takes values in a fixed finite set almost everywhere. Also $b(y)\ge0$ by monotonicity of $g$ and the fixed value $g(0)$. Take $b$ right continuous. Then $b(y)/y$ is in that finite set everywhere by right limits. It is nondecreasing. In fact for sufficiently close ratios $y_2/y_1>1$, a decrease between two distinct values of the finite set would force $b(y_2)<b(y_1)$. Subdivision covers arbitrary ratios. The gain is therefore constant, say $\beta$, on some final ray. For each integer $n$ choose $L_n$ so $[L_n/n,nL_n]$ lies in that ray. On this compact interval the rescaled functions converge uniformly by monotonicity and continuity of the linear limit. Choose $j(n)$ increasing to make the uniform error below $L_n/n$. Then $R_n=T_{j(n)}L_n$ proves (1).

## 5. The decentralized cost rules out these rescalings

Fix a globally optimal pair. Let $F=f(X)$. Comparison with the zero pair bounds $\|F\|_2\le2\sigma$. Its second estimate must be the posterior mean by conditional orthogonality. The observation has positive density everywhere. Thus up to null sets the second policy is
$$
 g(y)=A_0'(y)/A_0(y),\qquad A_0(z)=\mathbb E\exp(zF-F^2/2).
$$
The function $A_0$ is entire with $|A_0(z)|\le\exp((\operatorname{Re}z)^2/2)$, and differentiation under the integral gives $g'(y)$ equal to posterior variance. Weighting by the decreasing function $\exp(-(F-y)^2/2)$ of the squared residual can only decrease its mean. Thus $|g(y)|\le 2|y|+2\sigma$. In particular $g\in\mathcal M$ and satisfies the monotonicity and growth hypotheses. Agreement with an elementary analytic branch on a positive-measure set implies an elementary germ by the identity theorem.

Assume (1). The first policy must minimize
$$
 k(t-x)^2+\mathbb E(t-g(t+V))^2
$$
over $t$ almost everywhere. Indeed the objective is continuous and coercive, and adding the comparisons at two ordered inputs orders all the minimizing actions. The smallest minimizing response is measurable, so we may adopt it everywhere. Comparing with zero and then with $t=kx/(k+C)$ using the upper bound $C(1+t^2)$ on the second term gives constants $a>0$, $B<\infty$ such that
$$
 |f(x)|\le2|x|+B,\qquad \operatorname{sign}(x)f(x)\ge a|x|-B.
$$
For the second bound the comparison gives $k(f(x)-x)^2\le kCx^2/(k+C)+C$.

At $x=R_j u$ with $u>0$, set $t=R_j v$ and divide the objective by $R_j^2$. On compact positive intervals of $v$ the scaled second term converges uniformly to $(1-\beta)^2v^2$ by (1), the common envelope and Gaussian tail truncation. The scaled minimizing actions stay in a compact positive interval for $u$ in a compact positive interval. Every cluster value minimizes the strictly convex limiting quadratic, so locally uniformly for $u>0$
$$
 f(R_j u)/R_j\to\alpha u,\qquad
 \alpha=k/(k+(1-\beta)^2).
$$
The corresponding minimum divided by $R_j^2$ tends locally uniformly to $k(1-\alpha)u^2$.

For $y>0$ put
$$
 E_j(y)=-2R_j^{-2}\log\mathbb E e^{-(R_j y-F)^2/2}.
$$
Then locally uniformly
$$
 E_j(y)\to \min_{u\ge0}\{u^2/\sigma^2+(y-\alpha u)^2\}
 =L y^2,\qquad L=(1+\sigma^2\alpha^2)^{-1}.
$$
Indeed on $\eta\le X/R_j\le D$ use the largest Gaussian integrand for an upper bound on the integral, and a small interval about the positive minimizing argument for a lower bound, using uniform convergence of the scaled actions. The probability of $X/R_j>D$ has exponent at least $D^2/\sigma^2$ in this normalization. For $X/R_j<\eta$ the scaled action is at most $2\eta+B/R_j$ by the two growth bounds. Take $D$ large and $\eta$ small. Local uniformity also follows from the derivative bound in $E_j'(y)=2(y-g(R_j y)/R_j)$. Integrating that identity and applying (1) yields $\beta=1-L$, in particular $\alpha\in(0,1)$.

Now fix $y>1/(\sigma\sqrt L)$. Change the state to $R_j y$ on $I_j=[R_j,R_j+1/R_j]$ and the decoder to $R_j y$ on $R_j[y-\eta,y+\eta]$ with $y-\eta>1/(\sigma\sqrt L)$. Under the original law that observation window has probability $o(\mathbb P(X\in I_j))$ by the uniform likelihood limit and the Gaussian density of $X$. Outside $I_j$ the increase in expected loss is $o(R_j^2\mathbb P(X\in I_j))$. Indeed bound it by the cost of the new estimate on the window under the full old law. The conditional squared error there is $O(R_j^2)$ by the decreasing tilt estimate. On $I_j$ the new second risk is $o(R_j^2)$ by the Gaussian noise tail and the decoder envelope. Comparing the two costs and dividing by $k R_j^2\mathbb P(X\in I_j)$ gives
$$
 1-\alpha\le(y-1)^2\qquad\text{for every } y>1/(\sigma\sqrt L).
$$
Let $s=\sqrt{1-\alpha}$. Then $1/(\sigma\sqrt L)\ge1+s$, or $\sigma^2 s(2-s)(1+s)^2\le1$. Thus $s\le s_*$ in the case $\sigma>1/2$ of interest. On this interval
$$
 k=\frac{1-s^2}{s^2(1+\sigma^2(1-s^2)^2)^2}
$$
decreases strictly as a function of $s$. Its derivative has sign $\sigma^2(1-s^2)^2(4s^2-1)-1$. For $s>1/2$ the first term is at most $(1-s)^2(4s^2-1)/(s(2-s))<1$, and for smaller $s$ it is nonpositive. Substituting $s_*$ gives $k\ge K$, a contradiction. This proves the decoder assertion.

## 6. An inverse obstruction for finite-order entire functions

**Proposition.** Suppose $P$ is a transcendental entire function of finite order such that $|P(x)|$ is polynomially bounded but unbounded on the positive real ray. Then no local inverse of $P$ is an elementary germ.

We first prove that $P$ is algebraically independent of $e^h$ for each nonconstant $h$ integral over $\mathbb C[z]$. Suppose otherwise. A polynomial relation
$$
 F(P(z),e^{h(z)})=0
$$
persists on all branches of the chosen irreducible algebraic function $h$, since $P$ is single-valued. Indeed analytic continuation acts transitively on the roots of its minimal polynomial. Otherwise a proper orbit would give a monic factor with single-valued coefficients, bounded near finite points and polynomially bounded at infinity, hence polynomial. Some branch on the final positive ray is unbounded there, since otherwise the coefficients of the monic minimal polynomial would be bounded polynomials there and therefore constant. Use this branch. By its Puiseux expansion $|h(x)|\to\infty$ and either its real part is bounded or the real part tends to positive or negative infinity with leading term $c x^\gamma$ for some $\gamma>0$ and real $c\ne0$.

In the latter case $e^{h(x)}$ tends to zero or infinity in modulus faster than any power. The branches of the roots in $Y$ of $F(Y,w)=0$ near that endpoint have convergent Puiseux series, taking the square-free part over $\mathbb C(w)$ if necessary. Each branch is uniformly bounded or grows at least as a fixed positive power of $|w|$ or $1/|w|$, respectively at infinity or zero. The latter possibility is incompatible with the polynomial bound on $P(x)$. Hence $P(x)$ is bounded on the final ray, a contradiction.

If $\operatorname{Re}h(x)$ stays bounded, put $w_0=h(x)$. On $|w-w_0|\le2$ for all sufficiently large $x$, there is a holomorphic inverse branch $z(w)$ of $h$ with $z(w_0)=x$. Indeed the inverse algebraic relation has only finitely many finite branch and pole values, and the disk escapes to infinity. The leading coefficient of $F(Y,e^w)$ as a polynomial in $Y$ is a nonzero polynomial in $e^w$. There exists a radius in $[1,2]$ on whose circle about $w_0$ this coefficient is bounded away from zero uniformly in $x$. To see this, translate the centers by periods $2\pi i$ to a fixed compact rectangle. For each center some such circle misses the discrete zero set. The same lower bound, halved, works in a neighborhood of that center, and finitely many neighborhoods suffice. All other coefficients are uniformly bounded there. The root bound applied on the circle and the maximum principle for $P(z(w))$ inside it give a uniform bound on $P(x)$. This again contradicts unboundedness and proves the independence claim.

Now use the same $B$ as in Section 2, with smaller field $A_P$ equal to the algebraic closure of $\mathbb C(P)$ in the ambient field. Use the derivation $\widetilde D=(P')^{-1}D$ so $\widetilde D P=1$. The two fields are differential fields with the same constants as before. We check both descent properties of Section 3 for $A_P\subset B$. Multiplication by $P'$ converts their equations to the original derivative, so the logarithmic decomposition in the base case of Section 3 applies unchanged.

For property 1, every $e^{Nh_j}$ given by that decomposition belongs to $A_P$. Since $Nh_j$ is integral over $\mathbb C[z]$, the independence claim forces each $h_j$ to be constant. This puts $u$ in $\mathbb C$. For property 2, use $\lambda_1=1$ as before. For every $j>1$ the product contains no $v$, so $h_j$ is again constant. Also $u$ is integral over $\mathbb C[z]$ by the decomposition, being a linear combination of integral functions and a constant. Since $u\in A_P$, it must be constant. Otherwise $u$ algebraic over both $\mathbb C(z)$ and $\mathbb C(P)$ would make $P$ algebraic over $\mathbb C(z)$, hence polynomial by the algebraic root bound at infinity. Thus $h_1$ is constant as well, giving $v^N\in A_P$ and proving property 2.

The tower step now shows that every element of $B$ elementary over $\mathbb C(P)$ lies in $A_P$. If an elementary germ $h_0$ were a local inverse, substitute $P(z)$ into it at a regular point to obtain $z=h_0(P(z))$. This puts $z\in A_P$, again forcing $P$ algebraic over $\mathbb C(z)$. This proves the proposition.

**More general criterion.** The proof also gives a characterization for any transcendental $P\in\mathcal M$. Some ordinary local inverse is elementary exactly when $P$ is algebraically dependent over $\mathbb C$ with $e^h$ for some nonconstant $h$ integral over $\mathbb C[z]$. Indeed after the independence claim the proof uses only that claim, membership in $\mathcal M$ and transcendence over $\mathbb C(z)$. Conversely a dependence permits taking $e^h$ as an algebraic function of $P$, then taking a local logarithm and recovering $z$ as an algebraic function of $h$. Choose a regular point off the branch loci to carry out these operations. This criterion concerns local inverses. A global single-valued inverse is unnecessary.

## 7. Applying the inverse obstruction

Use the canonical posterior mean from Section 5. Define
$$
 R(z)=\int_{\mathbb R}(z-g(y))^2\frac{e^{-(y-z)^2/2}}{\sqrt{2\pi}}\,dy,
 \qquad P(z)=z+\frac{R'(z)}{2k}.
$$
The linear envelope on $g$ gives locally uniform Gaussian domination and the bound $|R(z)|\le C(1+|z|^2)e^{(\operatorname{Im}z)^2/2}$ by centering at $\operatorname{Re} z$. Thus $P$ is entire of finite order and $|P(x)|=O(1+x^2)$ on the real line by Cauchy's estimate on unit circles. Moreover
$$
 \int_0^T P(t)\,dt=T^2/2+(R(T)-R(0))/(2k)
$$
and $R(T)\ge0$ there, so $P$ is unbounded on the positive ray.

The minimizing first state satisfies $P(f(x))=x$ almost everywhere by differentiation in the action. If $P$ were polynomial then $R$ would be polynomial of degree at most two by its real growth bound. Thus $P$ would be affine and $f$ affine almost everywhere. In that case the posterior mean would also be affine by Gaussian conditioning, contradicting Section 5. So the proposition applies. Agreement of $f$ with an elementary analytic branch on a positive-measure set would give an elementary inverse germ by the identity theorem. This contradiction proves the remaining assertion.
