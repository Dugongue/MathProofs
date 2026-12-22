# Sharp polynomial density bounds on compact homogeneous manifolds

[Dave Goel, Expanded Version of “Exact Lasserre Barriers and Seven-Hierarchy Separations for Binary Polytopes”, §7, Conjecture 7.4](https://hexagonmath.org/pdf/2612.00145v4#page=32) asks for a quadratic rate on unitary groups and multi-step exceptional flags. We prove this for the upper hierarchy of §§6.2–6.3, including fixed products. We also show that a quadratic objective can require this rate.

## The upper bound

Let $X\subset\mathbb R^b$ be a nonempty compact smooth embedded manifold without boundary, of dimension $n$, with a smooth strictly positive probability density $\mu$ relative to volume. Set

$$
U_r(f)=\inf\left\{\int_X f\rho\,d\mu\ \middle|\ 
\rho=\sum_i p_i^2,\quad \deg p_i\le r,\quad\int_X\rho\,d\mu=1\right\},
$$

using real ambient polynomials. For $f\in C^2(X)$ we have

$$
0\le U_r(f)-\min_X f\le C_{X,\mu,f}(r+1)^{-2}.
$$

For a Lipschitz objective in ambient distance the upper bound is $C_{X,\mu}\operatorname{Lip}(f)/(r+1)$.

**Proof.** Take a minimizer $a$ and put $t=|x-a|$. Local graph coordinates have bounded volume distortion and distances comparable to coordinate distances on a smaller chart. Thus $\mu\{t\le s\}$ lies between positive constant multiples of $s^n$ for small $s>0$. Compactness makes the constants uniform in the center, and the upper estimate extends to all radii. The first derivative in local coordinates vanishes at $a$, so Taylor's theorem and compactness give $f(x)-f(a)\le C t^2$ globally.

Take $D=\operatorname{diam}X>0$, the singleton case being immediate. Write $\theta=2\arcsin(t/D)$. For an integer $N\ge1$ use the normalized Fejér kernel

$$
Q_N=\left|\frac1N\sum_{j=0}^{N-1}e^{ij\theta}\right|^2
=\left(\frac{\sin(N\theta/2)}{N\sin(\theta/2)}\right)^2
$$

with value one at zero. Pairing conjugate terms shows it is a polynomial of degree at most $N-1$ in $\cos\theta=1-2t^2/D^2$. It is bounded above by $\min(1,(D/(Nt))^2)$ and below by $4/\pi^2$ on $t\le D/(2N)$, since there $N\theta/2\le\pi/2$ and $\sin u\ge 2u/\pi$ on this interval.

Fix an integer $k$ with $4k>n+2$ and take $N=1+\lfloor r/(2k)\rfloor$. Then $Q_N^k$ has ambient degree at most $r$. The integral $Z$ of its square is at least $cN^{-n}$ by the inner ball estimate (decreasing $c$ for bounded $N$). For $s=1,2$ the ball $t\le D/N$ contributes at most $C N^{-n-s}$ to $\int_X t^s Q_N^{2k}\,d\mu$. The shell $2^jD/N<t\le 2^{j+1}D/N$ contributes at most

$$
C N^{-n-s}2^{j(n+s-4k)}.
$$

Summing over $j\ge0$ and dividing by $Z$ proves the moment bounds $O(N^{-s})$. Testing with $\rho=Q_N^{2k}/Z$ proves both assertions.

## Application and optimality

Use real and imaginary entries of unitary matrices, or of the rank-one Hermitian projectors onto the highest-weight lines in the flag embeddings of Goel §6.3. The compact group acts orthogonally by left multiplication or unitary conjugation, respectively. These orbits are smooth compact manifolds without boundary. Normalized induced volume is the invariant probability by transitivity. The same statements hold for product actions. The proof therefore applies with total density degree at most $2r$, also within a budget of $2mr$ on a fixed product of $m$ factors. It concerns the optimum over densities and makes no assertion of faster decay for a prescribed coherent-state kernel.

For any positive-dimensional orbit $X$ of a compact connected matrix Lie group acting orthogonally, with invariant probability, we now prove

$$
U_r(|x-a|^2)\ge c_X(r+1)^{-2}\qquad(a\in X).
$$

Let $V_r$ be the space of restrictions of degree at most $r$ polynomials. Its dimension is $O_X((r+1)^n)$. Indeed, periodic infinitesimal generators span the Lie algebra. To see this, the closure of any one-parameter subgroup is a compact connected abelian Lie group. Its exponential is onto since its image is an open subgroup, and the discrete kernel spans its Lie algebra by compactness of the quotient. Thus each generator belongs to the span of periodic ones. Choose $n$ periodic generators whose velocities at $a$ form a tangent basis, rescaling to period $2\pi$. Acting successively on $a$ by their flows gives an analytic map of $n$ angles covering a neighborhood of $a$ by the inverse function theorem. Pullback is injective on $V_r$ by analytic continuation on the connected orbit. Each matrix flow is a trigonometric polynomial by diagonalization of its skew generator and periodicity. Hence each pullback has frequencies bounded by $Br$ in each angle for a fixed $B$, proving the dimension bound.

For an orthonormal basis of $V_r$ in $L^2(\mu)$ the sum of its squared values is basis independent, hence invariant and constant, with integral $\dim V_r$. Cauchy–Schwarz gives $p(x)^2\le(\dim V_r)\int p^2\,d\mu$ for every $p\in V_r$. Summing shows $\rho\le\dim V_r$ for every admissible density. The ball of radius $\epsilon/(r+1)$ about $a$ therefore carries at most half its mass for sufficiently small fixed $\epsilon>0$. The complement gives the claimed lower bound. The same argument gives a matching first-order lower bound for $|x-a|$.
