# A quadratic circuit lower bound for every geometric certificate of the Boolean cube example

Consider the two systems in [Kolin Huang's geometric IPS counterexample](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/grochow-1404.3820-geometric-ips/COUNTEREXAMPLE.md). The first has outputs
$$
 y_i=x_i^2-x_i,\qquad z=1+\sum_i y_i x_i .
$$
A geometric certificate is a polynomial $P(y,z)$ with $P(0,0)=0$ and $P(y(x),z(x))=1$ identically. Ordinary IPS may also read $x$, so $z-\sum_i y_ix_i$ suffices with $n$ products. Huang proves an exponential **degree** lower bound for geometric certificates. Here there is **no degree cap**.

**Theorem.** Every nonzero complex polynomial vanishing on the displayed image needs at least $(1/4-o(1))n^2$ binary nonscalar multiplications. For real circuits the bound is $(1/2-o(1))n^2$. The same conclusions hold for the affine last output $z=2\sum_i x_i-n-1$ of Huang's second family (even $n$). Apply this to $P-1$. Free affine gates, constants, arbitrary reuse, cancellation and coefficientwise limits at a fixed gate budget are allowed. Circuits are division free.

The proof combines [Ben-Or's component method](https://doi.org/10.1145/800061.808735) with a quadratic graph representation of critical points. We use Zuev's count of strict threshold functions on the Boolean cube, $2^{n^2-o(n^2)}$, as recalled by [Baldi and Vershynin](https://arxiv.org/abs/1803.10868).

## 1. Many real sign patterns

Take a small closed ball about $(0,1)$ in real output space, inside $1+4y_i>0$. The two real roots are $r_i^\pm=(1\pm\sqrt{1+4y_i})/2$. In local coordinates
$$
 a_i=y_i\sqrt{1+4y_i},\qquad w=z-1-\sum_i y_i r_i^- ,
$$
the $2^n$ image sheets are exactly $w=\sum_{i\in S}a_i$. The change is locally invertible at the center. Every strict threshold pattern occurs in the interior by positive rescaling toward zero. For any nonzero annihilator $Q$ each pattern has an open region containing a point where $Q\ne0$, since a nonzero polynomial cannot vanish on a real open set. The boundary of each such region lies on the sphere or on sheets where $Q=0$.

For the affine output use a ball about $y_i=-1/4,z=-1$ and restrict to its interior with all $y_i>-1/4$. The sheets are $z+1=\sum_i\epsilon_i\sqrt{1+4y_i}$ for $\epsilon_i=\pm1$. Strict threshold functions on the sign cube have the same count by affine change of variables. At least a $2^{-n}$ fraction admit positive weights by reflecting coordinates and perturbing zero weights. Rescale weights and threshold toward zero and then square the weights to determine $1+4y_i$. This again realizes $2^{n^2-o(n^2)}$ patterns.

Even without the asymptotic count the first construction gives at least $2^{\lfloor n/2\rfloor\lceil n/2\rceil}$ patterns. Fix the first half of the weights to be successive powers of two. Each other weight independently places the threshold relative to those subset sums when that one additional index is included. Choose strict intervals and perturb to avoid all remaining equalities.

## 2. Count by the graph of a circuit

Write $u=(y,z)$, let $B$ be the radius squared minus squared distance to the center, and put $G=B Q\overline Q$ where the bar conjugates coefficients. For the affine example also multiply by $\prod_i(y_i+1/4)$. On the compact closure of each pattern region $G$ vanishes on the boundary and has a positive interior value. These strict gaps persist simultaneously under all sufficiently small real linear perturbations $G-\lambda\cdot u$ since there are finitely many regions. Hence $\nabla G=\lambda$ has at least one solution inside each. For generic such real $\lambda$ it has only finitely many complex solutions. Indeed the complex gradient map is dominant since its image contains a real open set, and source and target dimensions agree. The exceptional proper algebraic set cannot contain an open real ball.

If $Q$ costs $s$ products then $G$ costs $m\le2s+O(n)$ over $\mathbb C$, or $m\le s+O(n)$ for a real circuit by sharing the square. Describe its graph by $m$ auxiliary variables and $m$ triangular equations, each a variable minus a product of affine forms. The output is affine on the graph. At critical points of the perturbed output introduce one multiplier per equation. The graph Jacobian in auxiliary variables is unit triangular, so every critical input has a unique lift including multipliers, and every solution projects to a critical input. The resulting $n+1+2m$ equations in as many variables have degree at most two, since constraint derivatives are affine. Bézout bounds the finite solution count by $2^{n+1+2m}$. Comparison gives the theorem.

For coefficientwise convergence at fixed $s$, degree is at most $2^s$, hence convergence on the compact ball is uniform. Form real objectives from the approximating polynomials. They need not vanish on the sheets, but the interior-to-boundary value gaps persist. The same counting proof applies. A circuit over any characteristic-zero field gives a complex one by embedding the finitely generated field of its coefficients and constants in $\mathbb C$.

This gives a superlinear comparison with the displayed ordinary proof. It does not settle polynomial simulation when unrestricted degrees are allowed.

## 3. A rank-sensitive lower bound with no ambient-dimension loss

For a real $N$ by $N$ matrix $M$ of rank $r$, replace the final output by $z=1+x^{\mathsf T}My$. Every nonzero complex annihilator requires $(1/4-o(1))r^2$ products as $r$ grows, even if $N$ is much larger. For real circuits the constant is $1/2$.

Choose $r$ independent rows. Vary branches only on these indices and take the minus branch elsewhere. Near zero use coordinates
$$
 a_i=(My)_i\sqrt{1+4y_i}
$$
on the chosen indices, with $w=z-1-\sum_i (My)_i r_i^-$. Restrict $y$ to a real $r$-plane through zero on which the chosen rows are independent. The map to $(a,w)$ is locally invertible on this plane times the $z$-line. The plane may also be chosen so that the restricted annihilator is nonzero. Both conditions are nonempty Zariski open in the full-rank parametrizing matrices: for nonvanishing choose a plane containing some real point where the polynomial is nonzero for some $z$. Thus the previous chamber proof needs only $r+1$ active variables. Affine restriction costs no products.

In particular the symmetric integer matrices from [the derivative reduction](RankBits.md) have the same rank over the reals and in characteristic two by total unimodularity. The rank controlling this characteristic-zero circuit bound is exactly the exponent controlling the [characteristic-two degree law](DegreeTransfer.md), even though the two arguments use different fields.
