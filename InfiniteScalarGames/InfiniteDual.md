# Linear small-ball bounds at optimal scalar Hermite responses

Let $Q=\sum_{d\le D,\ d\ {\rm odd}}q_d\Pi_d$ on graded Gaussian space, with $q_1=1$, $|q_d|\le1$ and $q_D\ne0$. Each independent standard normal input has a positive integer grade. A product of Hermite polynomials has grade given by the sum of the indices weighted by their coordinate grades, and $\Pi_d$ projects to grade $d$. Write
$$
 V=\sup_{f,g}\mathbb E[fQg]
$$
over odd signs in arbitrarily many coordinates of any grades. Oddness refers to changing the signs of the odd-grade inputs.

By [Heilman, Jones and Malavolta, Theorem 2.2 and Section 3](https://arxiv.org/pdf/2610.10477), the scalar dual problem for the real Grothendieck constant $K$ minimizes this supremum over multipliers allowing infinite support, with minimum $1/K$. Their graded formulation permits countably many inputs. We derive an additional condition on every candidate of finite support. It applies to arbitrary measurable tests with no structural assumption.

**Theorem.** There is a constant $C_D$ depending only on $D$ such that, if $g$ is an odd sign and $\mathbb E|Qg|\ge V-\delta$, then for all $\epsilon>0$
$$
 \mathbb P(|Qg|\le\epsilon)
 \le \frac{C_D}{|q_D|^2}\left(\epsilon+\frac{\delta}{\epsilon}\right).       \tag{1}
$$
In particular every attaining pair has a linear small-ball bound for both response polynomials. This is stronger than what follows from bounded degree alone, as the example $X^3$ shows. The proof uses a new independent input of grade $D$ to add Gaussian noise to the response at a second-order cost.

## Perturbation on Gaussian space

First take finitely many inputs $X$. Let $p$ be the projection of $g$ to odd grades at most $D$ and put $m=\|p\|_2^2$. For $D=1$ a common first-coordinate sign shows $V\ge2/\pi$. For every $D$, $V\ge1/K>1/2$ by the Gaussian dual formulation and the classical Krivine bound $K\le\pi/(2\log(1+\sqrt2))$. Thus when $\delta\le1/4$ we have
$$
 m\ge\|Qg\|_2^2\ge(\mathbb E|Qg|)^2\ge 1/16.
$$

Let $N$ act by the **ordinary**, unweighted Hermite degree. Put $b=\nabla N^{-1}p$, using the inverse on positive degrees. For $\operatorname{div}_\gamma b=\operatorname{div}b-X\cdot b$ the Hermite differential equation gives
$$
 \operatorname{div}_\gamma b=-p.
$$
Introduce an independent scalar $Z$ of grade $D$ and consider the vector field $(Z b,\operatorname{div}_\gamma b)$ on $(X,Z)$. Its Gaussian divergence is zero. To work with a complete flow, multiply $b$ first by a smooth radial cutoff equal to one on the ball of radius $R$ and zero outside radius $2R$, with gradient bounded by $C/R$. Write $b_R$ for the cut field, $c_R=\operatorname{div}_\gamma b_R$ and
$$
 L_R=Z b_R\cdot\nabla_X+c_R\partial_Z.
$$
This field is smooth with at most linear growth and generates a global flow $\Phi_t$. The flow preserves standard Gaussian measure, since differentiating the Gaussian density at the image times the flow Jacobian gives zero by the divergence identity. It commutes with graded sign reversal. Indeed $p$ and $N^{-1}p$ are odd, so under the sign matrix $J$ on $X$ we have $b_R(JX)=-Jb_R(X)$ and $c_R(JX)=-c_R(X)$. The fresh coordinate changes sign.

For every polynomial $H(X,Z)$ of ordinary degree at most $D$ and $L^2$ norm at most one, we can choose $R$ large enough that
$$
 \|L_R^2 H\|_2\le B_D                                             \tag{2}
$$
simultaneously for these polynomials, with $B_D$ independent of input dimension. To check this first omit the cutoff and write $L=Zb\cdot\nabla_X-p\partial_Z$. Acting once on an ordinary polynomial of degree at most $s$, this has output degree at most $D+s$ and norm bounded by a constant depending only on $s,D$ times the input norm. In fact $\|b\|_{L^2(\ell^2)}\le1$ and $\|\nabla H\|_{L^2(\ell^2)}\le\sqrt s\|H\|_2$, by the Hermite derivative formula. Gaussian hypercontractivity from $L^2$ to $L^4$ on polynomials of degree at most $k$ costs at most $3^{k/2}$, also for Euclidean outputs by summing squared component norms and the triangle inequality in $L^2$. See [Jones, Lemma A.3](https://arxiv.org/pdf/2610.16180). Apply Cauchy–Schwarz to the two factors in each product, including $Z$ in $Zb$. Iterating proves the uncut bound. For fixed dimension choose the cutoff by dilating a fixed smooth function. Then $L_R^2H\to L^2H$ in Gaussian $L^2$ by dominated convergence, since the coefficients and derivatives have polynomial bounds for $R\ge1$. Convergence is uniform on the indicated ball by finite dimensionality. Increasing the uncut bound by one proves (2). We may also require
$$
 -\mathbb E[g c_R]\ge m/2
$$
since $c_R\to-p$ in $L^2$ and $\mathbb E[gp]=m$.

Define $g_t=g\circ\Phi_t$, viewing $g$ as independent of $Z$ before composition. By invariance, Taylor expansion of the **test polynomial** along the inverse flow gives
$$
 |\mathbb E[g_t H]-\mathbb E[gH]+t\mathbb E[g L_RH]|
 \le B_D t^2/2 .
$$
Indeed the integral remainder uses $L_R^2H$ evaluated along the flow, whose $L^2$ norm is unchanged. No derivative of the sign is taken.

The only terms involving $Z$ through grade $D$ are scalar multiples of $Z$ itself. For $H$ independent of $Z$, $\mathbb E[g L_RH]=0$, whereas $L_R Z=c_R$. By duality on the low-grade polynomial space and contraction of $Q$ this proves
$$
 Qg_t=Qg+\alpha t Z+E_t,\qquad
 |\alpha|\ge |q_D|/32,\qquad \|E_t\|_2\le B_D t^2/2,
$$
where $\alpha=-q_D\mathbb E[g c_R]$. Since $g_t$ is an admissible odd sign, $\mathbb E|Qg_t|\le V$ by choosing the other test to be the sign of $Qg_t$, using any odd sign on the zero set.

## From noise gain to stability

Take $t$ such that $|\alpha t|=\epsilon$. The previous bounds give
$$
 \mathbb E|Qg+\epsilon Z|-\mathbb E|Qg|
 \le\delta+512 B_D\epsilon^2/|q_D|^2.
$$
For a real number $x$, the gain $\mathbb E|x+\epsilon Z|-|x|$ is nonnegative and is at least $\epsilon\,\mathbb E[|1+Z|-1]>0$ for $|x|\le\epsilon$ by symmetry and the triangle inequality. This proves (1) when $\delta\le1/4$. Larger deficits follow trivially by increasing the constant.

Countably many inputs follow by approximating $g$ in $L^2$ by odd signs on finitely many inputs, for instance signs of its successive conditional expectations with odd tie breaking. The projection and its $L^1$ norm converge. Apply the bound with the actual deficits to the approximants at $\epsilon+\eta$ and then let $\eta$ decrease to zero, using convergence in probability.

Consequently, for any attaining $g$ and any other odd sign $f$,
$$
 \mathbb P(f\ne\operatorname{sgn}(Qg))
 \le \frac{C'_D}{|q_D|}\sqrt{V-\mathbb E[fQg]}.
$$
Indeed split at $|Qg|\le\epsilon$, use (1) with zero deficit, and bound the remaining probability by $(V-\mathbb E[fQg])/(2\epsilon)$. Optimize over $\epsilon$.

If a finite multiplier minimizes the unrestricted dual problem, the exact graded mixture with correlation $t/K$ supplied by [Heilman, Jones and Malavolta, Lemma 3.5(ii)](https://arxiv.org/pdf/2610.10477) must consist almost surely of maximizing pairs, since the average score is $1/K$. Thus both polynomial responses in almost every pair obey (1) with zero deficit. For instance neither response can have two transverse smooth zero factors in a finite-dimensional representation. In local coordinates where the factors are $x,y$, boundedness of the remaining factor on a small box gives a sublevel probability at least a constant times $\epsilon\log(1/\epsilon)$ by integrating $|xy|\le c\epsilon$. A repeated regular factor is also excluded, by the corresponding square-root lower bound.

This condition excludes singular response patterns and supplies a quantitative stability estimate. It does not exclude all finite multipliers or identify an optimal infinite multiplier.
