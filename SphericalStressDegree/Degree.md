# Algebraic degrees below fifteen to the number of points for the Tammes problem

Let $\theta_N$ be the largest possible least angle among $N\ge2$ points of the unit two-sphere, and set $c_N=\cos\theta_N$. See [Musin, §1](https://arxiv.org/html/1604.02776) and [ProofAtlas 473](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json).

**Theorem.** For every $N\ge2$,
$$
 [\mathbf Q(c_N):\mathbf Q]\le
 \max\left\{2N,\ \frac{N}{100}\left(\frac{7\sqrt{18}}2\right)^N\right\}
 <15^N.
 \tag{1}
$$

[An algebraic selection formula for spherical packings](../AtlasConstraints/Tammes.md) gives a bound of order $27^N$ by perturbation and two reflections. Here we improve the exponential base for the angle cosine. The bound concerns the value, with no corresponding claim for the joint field of an optimizing tuple. We use the contact equalities at the unperturbed optimum, retaining a stress of smallest support. The estimate counts orientations on its graph. It does not require rigidity or finitely many realizations of the graph.

## 1. Contracting chains

The assertion is immediate for $N=2$. Fix $N\ge3$ and an optimal configuration. Write $c=c_N$ and $\theta=\theta_N\in(0,\pi)$. Its contact edges $ij$ have $p_i\cdot p_j=c$. The tangent gradients of these inner products on the product of spheres have zero in their convex hull. Otherwise strict separation gives a tangent direction decreasing all the contacts, and a small move along it decreases the largest inner product.

Choose a convex representation with smallest support. Write $\lambda_{ij}>0$ for its weights on that support, summing to one. Thus
$$
 \sum_{j}\lambda_{ij}(p_j-cp_i)=0
 \tag{2}
$$
at every vertex. This is the equilibrium or balanced stress condition. The space of signed solutions of (2) on these edges has dimension one. Indeed an independent solution could be made to have sum zero by subtracting a multiple of the first. Moving the positive weights in that direction up to the first zero reduces the support. In particular, after ignoring unused points the support is connected. Different connected components would give independent solutions.

Every used vertex has degree at least two. At degree two the weights are equal and the two tangent vectors are opposite, since their norms are both $\sin\theta$. Consecutive points along such a chain satisfy
$$
 p_{i+1}=2c p_i-p_{i-1}.
 \tag{3}
$$
We use here the determinant-one recurrence in [GLn, Chebyshev traces, theorems on recurrent symmetric powers](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Reciprocity/FontaineMazur/SatoTate/RankTwo/ChebyshevTraces.lean). For the two-dimensional step matrix in (3), with trace $2c$ and determinant one, its $j$th symmetric power has trace $\sin((j+1)\theta)/\sin\theta$. Indeed summing the monomials in the two eigenvalues $\exp(\pm i\theta)$ gives that geometric sum. These are the coefficients propagating (3). Equivalently along the chain we have
$$
 p_j=\cos(j\theta)p_0+\sin(j\theta)\frac{p_1-cp_0}{\sin\theta}.
 \tag{4}
$$

If all used vertices have degree two the graph is a cycle and $T_\ell(c)=1$ for its length $\ell\le N$, where $T_\ell(\cos t)=\cos(\ell t)$ is the Chebyshev polynomial. This gives (1). Otherwise contract maximal chains through degree-two vertices, keeping the $k$ vertices of degree at least three. Write $s$ for the number of resulting edges, $\ell_e$ for their lengths before contraction and $\delta_i$ for the new degrees counting multiplicity. If any $\sin(\ell_e\theta)=0$, including the case of a loop, we have $T_{\ell_e}(c)=\pm1$ with $\ell_e\le N$. Henceforth exclude this case.

For $e=ij$ put
$$
 \beta_e=\lambda_e\frac{\sin\theta}{\sin(\ell_e\theta)},
$$
where $\lambda_e$ is common along the chain. Formula (4) at both ends gives
$$
 p_i\cdot p_j=T_{\ell_e}(c),\quad
 \sum_{e=ij}\beta_e(p_j-T_{\ell_e}(c)p_i)=0,\quad
 \sum_e \beta_e T'_{\ell_e}(c)=\sum_e\ell_e\lambda_e=1 .
 \tag{5}
$$
The middle equality is imposed at each vertex. The derivative formula follows by differentiating in $\theta$. The signed equilibrium space for the contracted edges is still one-dimensional, since the transformation of weights is invertible and any equilibrium extends back along each chain by (4).

## 2. The incidence equations

Label adjacent vertices $1,2$ and rotate so $p_1=(0,0,1)$ and $p_2=(u,0,v)$ with $u\ne0$. Such a pair exists by the excluded sine condition. Let $x$ comprise the $m=3k-4$ remaining scalar coordinates, including $u,v$. Keep a separate scalar $z$ for the cosine. Over $\mathbb C$ use the bilinear dot product and equations
$$
 f_i=(p_i\cdot p_i-1)/2=0\quad(2\le i\le k),
 \qquad f_e=p_i\cdot p_j-T_{\ell_e}(z)=0\quad(e=ij).
 \tag{6}
$$
Set $b=s-1$. Use multipliers $y=(\beta_e)$ modulo common scale, taking one nonzero $\beta_e$ equal to one. This leaves $b$ affine coordinates. Add $2k-3$ scalar equations chosen as follows. Write
$$
 R_i=\sum_{e=ij}\beta_e p_j .
$$
Use the second spatial component of $p_2\times R_2=0$. For each $i\ge3$ choose an index $j_i$ at which the actual $p_i$ is nonzero. Use the two components
$$
 (p_i\times R_i)_j=0\qquad (j\ne j_i).
 \tag{7}
$$
Include the equation at vertex $2$ in the designation (7). The cross product is perpendicular to $p_i$, so on the open set where the chosen coordinates remain nonzero these two components suffice. At vertex $2$ the single component tests the sole free tangent direction $(v,0,-u)$.

At the actual tuple the kernel of the multiplier system before taking scale is one-dimensional. Indeed (7) means that the edge combination annihilates all tangent vectors satisfying our coordinate conditions. These and the infinitesimal rotations span all tangent vectors to the product of spheres. Rotations can prescribe the two transverse components at $p_1$, then rotation around that point can prescribe the suppressed component at $p_2$ since $u\ne0$. Rotations annihilate all the dot products. Thus (7) is equivalent to the signed equilibrium in (5). Equivalently the indicated edge combination of $x$ differentials of (6) lies in the span of the independent normal differentials of the $f_i$.

Consequently (6) has independent differentials in $(x,z)$ at the actual tuple. The sole relation among its $x$ differentials has nonzero $z$ derivative by (5). Choose $b$ scalar equations of (7) determining the normalized multipliers by an invertible minor. After (6) and these $b$ equations we have a smooth local variety of dimension
$$
 r=(2k-3)-b=2k-s-2\ge0 .
 \tag{8}
$$
In particular $s\le2k-2$. Combined with $2s\ge3k$ this gives $k\ge4$.

Let $V$ be an irreducible component of the full system through the actual tuple. In its function field, differentiating (6) and combining by (7) yields
$$
 \left(\sum_e\beta_e T'_{\ell_e}(z)\right) dz=0 .
$$
The factor is nonzero by (5) after scaling. Hence $z$ is constant on $V$, since in characteristic zero a nonconstant element of a function field over $\mathbb C$ can be included in a separating transcendence basis. The variety is defined by rational polynomials, so its geometric components are defined over $\overline{\mathbf Q}$. The constant is algebraic and each of its conjugates occurs on a conjugate component with the same nonzero minor. This argument allows positive-dimensional components.

## 3. Slicing and the multidegree bound

Put $d=\dim V$. Since $z$ is constant and the normalized multipliers are rational in $x,z$ on the minor chart, some $d$ individual $x$ coordinates form a transcendence basis on $V$. The same coordinates work on its conjugates. Fix them by $d$ generic scalar equations. On each of these finitely many components the corresponding projection to affine $d$-space is dominant and generically finite and separable. A common generic fibre thus meets each in smooth points, away from the other components, with the chosen minor nonzero and the $d$ coordinate differentials independent along the component. In particular they are independent on the larger smooth local variety of (8). All these points are isolated in the sliced full system.

Group the coordinates separately by vertex. Write $X_2$ for a formal degree variable with group dimension $n_2=2$, and $X_i$ with $n_i=3$ for $3\le i\le k$. Put $X_1=0$. Use $Y,Z$ for the multiplier and cosine groups of dimensions $b,1$. We seek an upper bound for the number of the indicated isolated points by the coefficient of
$$
 \mathcal M=Y^bZ\prod_{i=2}^k X_i^{n_i}.
$$
Use the following degree factors for the equations.
$$
\begin{array}{c|c}
 \text{equation}&\text{factor}\\ \hline
 f_i & 2X_i\\
 f_e & X_i+X_j+\ell_e Z\\
 \text{scalar equation of (7) at }i & Y+\displaystyle\sum_{j\in\{i\}\cup N(i)}X_j\\
 \text{fixed coordinate at }i & X_i
\end{array}
\tag{9}
$$
Here $N(i)$ denotes the distinct neighbors. These bounds follow term by term. Each equation (7) is multilinear in the point groups and the multiplier group. Its terms are components of $\beta_e(p_i\times p_j)$.

Use all factors for (6), the $b$ selected multiplier equations and the $d$ coordinate cuts. Of the remaining $r$ factors in (7) **omit exactly $d$**, summing the coefficient bound over all such choices. This permits dependence of the remaining equations.

Here are details of that rule. Work in the product of the projective completions of the coordinate groups. Intersect irreducible components successively with the hypersurfaces of (9), separately on each branch of the intersection. On a proper cut the sum of the classes of the resulting components is bounded coefficientwise by multiplying the preceding class by the indicated factor. Indeed the Chow ring of this product is the polynomial ring on its hyperplane classes modulo the powers one higher than their respective dimensions. A multihomogeneous hypersurface has class the indicated linear combination of hyperplane classes after homogenization to the stated degrees. Proper intersection counts each component with positive multiplicity, and each class has nonnegative coefficients by intersecting with generic linear spaces in the factors. Components at infinity can be dropped. On a component contained in a hypersurface, keep the preceding component and omit that factor.

The first equations through the coordinate cuts have independent differentials at every point we count, so only proper cuts can occur there in this initial part. Among the remaining $r$ equations exactly $r-d$ proper cuts are needed to end at an isolated point. For a fixed omission pattern the successive proper cuts are therefore bounded by the product of its retained factors, and the point coefficient is that of $\mathcal M$. This proves the rule without assuming that any fixed square subsystem is zero-dimensional.

## 4. Counting the coefficient

Put
$$
 t=\sum_i(\delta_i-3)=2s-3k,\qquad H=\sum_e \ell_e.
$$
Each internal chain vertex was used once, so $H\le s+N-k\le2N$.

Fix an omission pattern. A term contributing to $\mathcal M$ takes $Z$ from one edge factor, with coefficient $\ell_e$. For every other edge the choice of endpoint variable can be regarded as orienting the edge toward that endpoint. Allow both choices for an upper bound even when one endpoint is fixed. No vertex can receive three edges. Indeed the normal factor $2X_i$ has already used one power at each free vertex, and $X_1$ has no capacity at all.

There are at least $k-t-2$ degree-three vertices not incident to the special edge. For an independent fair orientation the probability that none of these vertices receives all three edges is at most
$$
 (7/8)^{k-t-2}.
 \tag{10}
$$
To verify this, at each such vertex use the indicator that its incoming flags are not all one. These indicators are decreasing functions of their respective flags. For each edge replace its two opposite flags by independent fair bits. Conditional on all other flags the product expectation cannot decrease, since for two decreasing functions $a,b$ of one bit the increase in the paired expectation is $(a(0)-a(1))(b(0)-b(1))/4$. After all replacements the indicators are independent. This proves (10), also with parallel edges.

After the normal factors, endpoint choices and coordinate cuts, let $a_i$ be the remaining required exponent of $X_i$, with $a_1=0$. Negative requirements give no contribution. We have $0\le a_i\le2$ and
$$
 \sum_i a_i=r-d.
$$
The remaining factors are the retained scalar multiplier equations. Each $X_i$ can be supplied by at most $2(\delta_i+1)$ such factors, since each neighboring vertex and the vertex itself have at most two scalar rows. Assign those $r-d$ powers to rows, overcounting by allowing repetitions. The remaining rows must all give $Y$. This gives at most
$$
 \prod_i[2(\delta_i+1)]^{a_i}
 \le 8^{r-d}(5/4)^{2t}
$$
choices. Here $1+(\delta_i-3)/4\le(5/4)^{\delta_i-3}$.

Multiplying by $2^{k-1}$ for the normal equations and summing over the special edge and omission patterns now gives
$$
 \begin{aligned}
 [\mathbf Q(c):\mathbf Q]
 &\le H\,2^{k+s-2}(7/8)^{k-t-2}(5/4)^{2t}
 \binom{r}{d}8^{r-d}\\
 &\le \frac{2N}{4\cdot9^2}(8/7)^2
 \left(\frac{7\sqrt{18}}2\right)^k
 \left(\frac{25}{14}\sqrt{\frac2{9}}\right)^t .
 \end{aligned}
$$
We used $\binom{r}{d}8^{r-d}\le9^r$, $s=(3k+t)/2$ and $r=(k-t)/2-2$. The last base is less than one and $k\le N$, proving the first bound in (1). For the strict inequality use $\rho=7\sqrt{18}/30<99/100$ and $N\rho^N\le\sum_{j\ge1}\rho^j<100$. $\square$
