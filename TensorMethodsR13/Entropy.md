# Rational Rényi orders by independent dihedral symmetries

**Theorem.** A single rational curve of pure tensor-rank-two $n$-qubit density matrices has jointly algebraically independent marginal entropy functions over $\mathbb C(t)$ for **all positive rational Rényi orders** and all unordered nontrivial cuts, with the von Neumann convention at order one. The min-entropy of one chosen cut may be included. This is an unconditional statement about functions for every $n\ge2$.

Fractional powers create additional sheets, and their logarithmic zeros can all project to infinity. We use the full symmetry of the lifted curves to handle those cases.

## Reduction to a finite collection of covers

Choose distinct primes $p_i\equiv3\bmod4$ at least 19. Set $c_i=2p_i/(1+p_i^2)$, $d_i=(p_i^2-1)/(1+p_i^2)$, $c_S=\prod_{i\in S}c_i$. Normalize the state

$$|0\rangle^{\otimes n}+t\bigotimes_i(c_i|0\rangle+d_i|1\rangle),\qquad 0<t<1.$$

Put $u=t/(1+2c_{[n]}t+t^2)$. Each cut has $D=(1-c_S^2)(1-c_{S^c}^2)$ and two nonzero reduced eigenvalues of sum one and product $Du^2$, by orthogonalizing on each side. These rational $D$ are distinct and in $(19/20,1)$: the product $c_Sc_{S^c}$ is fixed, and $D$ determines the two overlaps up to permutation. Subset products are unique since $p_i$ divides its own numerator and no denominator. The extension from $\mathbb C(u)$ to $\mathbb C(t)$ is algebraic.

Take any finite list of orders and a common denominator $M$. For each cut take $y_D$ near zero satisfying

$$
u=\frac{y_D^M}{\sqrt D(1+y_D^{2M})},\qquad
\lambda_\pm=\sqrt D\,u\,y_D^{\mp M}.
$$

Use positive real branches for small positive $u$. These degree-$2M$ covers have symmetries $y\mapsto\zeta y$ for $\zeta^M=1$ and $y\mapsto 1/y$. They are Galois because these give $2M$ distinct automorphisms. The only possible branch values are $0$ and $\pm1/(2\sqrt D)$ by differentiation.

Their compositum has the direct product of the groups. Indeed, the intersection of one cover with the compositum of any others can ramify only over zero. Such a connected cover of the sphere is trivial, since the sphere minus one point is simply connected. The finite Galois extension formula now gives the product by induction.

## A separation observation

For roots of unity $\eta$, the positive values $b=(2+\eta+\eta^{-1})/4$ have the following property. If $b/b'$ is rational and strictly between $19/20$ and $20/19$, then $b=b'$.

To prove it, order the ratio to be at least one. For roots of the same order the conjugate maxima coincide, so a rational proportionality must be one. Order two is excluded by positivity. Order one gives $b=1$, and a rational $b'<1$ is at most $3/4$ since $4b'$ is an algebraic integer. In the remaining distinct orders $l,j\ge3$ the real cyclotomic fields coincide, hence $\varphi(l)=\varphi(j)=f$. Conjugate maxima are $\cos^2(\pi/l)$ and $\cos^2(\pi/j)$, so for a ratio above one take $l>j$. Conjugate means are $(1+\mu(l)/f)/2$ and $(1+\mu(j)/f)/2$ by summing primitive roots. Their ratio is at least $1+1/f\ge1+1/j$. This contradicts the assumed range for $j\le19$. For $j\ge20$ the maxima give a ratio strictly below $1+\tan^2(\pi/j)<1+1/j$, using $\sin x\le x$ and $\cos x\ge1-x^2/2$.

Thus a root of unity $y_D$ cannot project to the same finite nonzero $u$ as a root of unity on another cut. Indeed $1/(4u^2)=Db$ with $\eta=y_D^{2M}$.

## Independent logarithms

On the connected common cover consider the functions

$$
u,\qquad y_D,\qquad 1+y_D^k\quad(k\ge1,\ k\ne 2M)
$$

for any finite selection of powers. They are multiplicatively independent modulo constants. Suppose $u^a\prod_D f_D(y_D)$ is constant with integral exponents, where each $f_D$ is a product of the displayed factors on its cut. A group element acting on just that cut leaves $f_D$ unchanged. Thus $f_D$ is a rational function of $u$. Any zero or pole over finite nonzero $u$ must come from a root of unity, so the separation observation prevents cancellation by any other cut. Therefore $f_D$ is a constant times $u^b$ for some integer $b$.

Substitute $u=y^M/(\sqrt D(1+y^{2M}))$. The factors $y$ and $1+y^k$ for distinct positive integers $k$, now including $2M$, are multiplicatively independent modulo constants on the $y$-line. A primitive $2k$-th root detects the largest exponent index $k$, and descending induction leaves only $y$. This forces $b=0$ and all exponents in $f_D$ zero. Then $a=0$.

Their divisor columns on the compact common curve are consequently independent over $\mathbb Q$, since a meromorphic function without zeros or poles is constant. A circuit at a point adds $2\pi i$ times its order row to the logarithms. Choosing independent rows and repeating the corresponding loops gives a full lattice of translations. Polynomial interpolation on that lattice proves algebraic independence of the logarithms over the common function field.

Finally for $\alpha\ne1$ the entropy multiplied by $1-\alpha$ equals

$$\alpha\log(\sqrt D\,u)-M\alpha\log y_D+\log(1+y_D^{2M\alpha}).$$

The von Neumann entropy equals $-\log(\sqrt D\,u)+M(\lambda_+-\lambda_-)\log y_D$. Thus every nonunit order has its own logarithm, and all order-one entropies together with $\log u$ replace the remaining logarithms by an invertible affine transformation. One min-entropy $-\log(\sqrt D\,u)+M\log y_D$ can replace $\log u$ because $\lambda_+-\lambda_-\ne1$. This proves the theorem for every finite selection.

**Context.** [Rényi entropy inequalities](https://arxiv.org/abs/1212.0248) and [transcendental properties of entropy constraints](https://link.springer.com/article/10.1007/s00023-022-01227-4) address related questions. Here the distinction from the integer-order case is the independent deck action, which also controls poles at infinity. Priority is unverified.
