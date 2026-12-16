# Why each positive profile recurs

For $m$ intervals write $u,v$ for the $2m$ endpoint values and outward derivatives, respectively. The conditions $Au+Bv=0$ have rational entries, $[A\ B]$ has row rank $2m$, and $AB^*=BA^*$. All arguments can use complex solutions. For real energies their complex dimension equals the real dimension of real solutions by taking real and imaginary parts.

The allowed boundary data are precisely $(-B^*w,A^*w)$ by rank and the symmetry identity. Thus $u^*\tilde v-v^*\tilde u=0$ for every pair of allowed boundary traces. Integration by parts makes $-d^2/dx^2$ symmetric on such functions. The proof only requires this identity and ordinary finite matrices.

Choose an integer $D$ clearing every length denominator across the systems, so each length is $j/D$ for a positive integer $j$. Put $k=Dt$.

## Multiplicity is order of vanishing

For energy $+k^2$ use the edge basis $\cos(kx),\sin(kx)$, and for $-k^2$ use $\cosh(kx),\sinh(kx)$. Substituting the endpoint values and outward derivatives in all conditions gives a square matrix $M(t)$. For $t>0$ these are bases, so its nullity is the required multiplicity.

At a singular $t_0>0$, the map $M'(t_0)$ induces an injection from $\ker M(t_0)$ to the cokernel of $M(t_0)$. Otherwise there are $a\ne0$ in the kernel and $b$ such that $M'a+Mb=0$. Let $f(t)$ be the solution with coefficients $a+(t-t_0)b$. Both $f(t_0)$ and its parameter derivative $\dot f(t_0)$ obey the boundary conditions. Differentiating their equation gives
$$(L-\lambda)\dot f=\lambda'f,\qquad \lambda=\pm D^2 t^2,$$
where $L$ is the negative second derivative. Pair with $f(t_0)$. Symmetry makes the left pairing zero, but $\lambda'\|f\|^2\ne0$.

The injection is an isomorphism by equal dimensions. Choose constant row and column bases putting $M(t_0)$ in block form with an invertible leading block and zero elsewhere. The Schur complement at $t_0$ vanishes and its derivative is the induced invertible map. Its determinant vanishes to order exactly the nullity. So does $\det M$. This also proves that the determinant cannot vanish identically. At zero energy use the basis $1,x$ directly.

## The polynomial determinant

In positive energy set $w=\tan(t/2)$ and $z=(1+iw)/(1-iw)$. The right endpoint uses the real trigonometric formulas with numerators the even and odd parts of $(1+iw)^{2j}$ and denominator $(1+w^2)^j$. Clearing this denominator in both columns for the edge gives a rational polynomial determinant $P(t,w)$. The physical determinant on the chart is
$$P(t,w)/(1+w^2)^{2\sum j}.$$
The implementation computes the polynomial determinant by fraction-free elimination with row swaps, up to sign. Exact division by the preceding pivot follows from the two-by-two bordered-minor identity, obtained by taking a Schur complement of the preceding pivot block.

**All nontrivial phase roots are real in the half-angle coordinate.** Temporarily fix any positive real $t$, keep $k=Dt$ in derivative terms, and regard phase as independent. For $w\ne\pm i$, $z$ is finite and nonzero. Right endpoint propagation is by $z^j$ and $z^{-j}$ on the two traveling waves. The polynomial formulas remain valid over complex $w$ by the rational identities for cosine and sine.

At each endpoint let $a$ be the incoming amplitude toward the endpoint and $b$ the departing amplitude into the interval. Their endpoint value and derivative are $u=a+b$ and $v=ik(a-b)$. Propagation through each edge multiplies the departing amplitude by $z^j$ to give the incoming amplitude at the other end. The boundary identity $u^*v-v^*u=0$ implies $\|a\|=\|b\|$. A nonzero solution is therefore impossible when $|z|<1$ or $|z|>1$, since all $j>0$. Thus for each fixed $t>0$, $P(t,w)$ is nonzero as a polynomial in $w$, and all its finite roots apart from $\pm i$ are real. This argument is why the density conclusion holds for this whole boundary class.

## Recovering multiplicities by gcds

On the positive chart use the derivation
$$\mathcal D=2\partial_t+(1+w^2)\partial_w.$$
Starting at $P_0=P$, form
$$P_{j+1}=\gcd(P_j,\mathcal D P_j),\qquad H_j=P_j/P_{j+1}.$$
Stop when the quotient is constant. The argument for [the phase sign chart](../EnginePhase/Proof.md) shows that only the factor $1+w^2$ can be invariant over the rationals here. The product rule strips one copy of each other irreducible factor per step. The quotient records its presence, and the number of quotients containing it records its multiplicity.

At a finite graph point with $t>0$, two coprime factors cannot vanish together. A common zero would force algebraic $t$ by clearing denominators in a Bezout identity over $\mathbb Q(t)$. The two specializations cannot both vanish identically because then the minimal polynomial of $t$ would divide both. Thus $w$ would be algebraic, contradicting [Lindemann's theorem](https://encyclopediaofmath.org/wiki/Lindemann_theorem) for $e^{it}=(1+iw)/(1-iw)$. This same argument applied to a square-free noninvariant factor and its graph derivative proves that its graph zeros are simple.

Split all $H_j$ from every system into pairwise coprime square-free groups by gcds, retaining membership in each quotient. This needs no irreducible factorization. A zero of one group gives a joint multiplicity vector by counting the memberships for each system. A purely vertical factor in $t$ cannot have a positive real root because the specialized determinant above is nonzero.

At the missing point $t=(2n+1)\pi$, use $1/w=\cot(t/2)$, which vanishes simply. The original determinant has order $4\sum j-\deg_w P$ there. The leading coefficient in $w$ is a nonzero rational polynomial in $t$ and cannot vanish at these transcendental points, again by Lindemann's theorem. The resulting vector is the same for every such point.

## Counting and locating each group

Let $h(t,w)$ be one group of positive $w$-degree $d$. For all large $t$ it has exactly $d$ simple real roots. Indeed its leading coefficient is eventually nonzero, and square-freeness over $\mathbb Q(t)$ ensures that the discriminant is eventually nonzero. The invariant factor has been removed, so specializing to $w=\pm i$ can give zero only finitely often. All other roots are real by the propagation argument. Each ordered root $w_j(t)$ is smooth for large $t$ by simplicity. Define $\theta_j(t)=2\arctan w_j(t)$ with values in $(-\pi,\pi)$.

The equation for a hit is
$$t-\theta_j(t)=2\pi n.$$
The derivative of the left side can vanish only if both $h$ and $\mathcal D h$ vanish. These polynomials are coprime, so this happens for at most finitely many $t$ by the same Bezout argument, without requiring $w_j$ to lie on the actual phase curve. Thus the left side is eventually strictly monotone and, being within $\pi$ of $t$, is increasing and unbounded. Every sufficiently large integer $n$ yields exactly one hit per branch. No finite collection of bounded intervals before that contributes infinitely many hits, since the original nonzero analytic determinant extends to $t=0$ and the tangent singularities were only coordinate artifacts.

Consequently a group of degree $d$ contributes $d/D$ to the coefficient $q_v$ of its vector. The missing-point vector contributes $1/D$ if nonzero. Add the coefficients of groups sharing a vector. Simultaneous hits between groups are impossible, and any finite positive occurrence must be represented by one of these groups or the missing point. Thus **there are no exceptional positive profiles of zero density**, even when there are isolated exceptional zeros within a particular branch description.

As a consistency check, weighting the coefficients by the multiplicity at a given system gives twice its total length. For fixed generic positive $t$ the traveling-wave boundary condition defines a unitary map from departing amplitudes to incoming amplitudes. Indeed the allowed amplitude pairs have dimension $2m$, and projection onto departing amplitudes is injective by norm equality, hence bijective. Its difference from propagation has determinant polynomial in $z$ of degree $2\sum j$ with nonzero constant and top coefficients, since propagation is a permutation times the diagonal of powers. Passing from this determinant to the endpoint boundary determinant multiplies by a nonzero constant and monomial in $z$. Specifically the two initial traveling amplitudes on an edge determine its departing pair by multiplying one of them by $z^{-j}$, while a change between equivalent full-row-rank boundary systems is invertible. This preserves all nonzero roots with multiplicity. Under the half-angle change the counted finite roots and the missing point therefore total $2\sum j$ with multiplicity. Dividing by $D$ gives the check.

### Limiting phases

The leading coefficient in $t$ of $h(t,w)$ is a nonzero polynomial in $w$. Homogenize in $w$ to degree $d$ and put the projective pair equal to $(\sin(\theta/2),\cos(\theta/2))$. Divide by the maximal power of $t$. The resulting functions differ uniformly from the leading homogeneous expression by $O(1/t)$. This leading expression has only finitely many zeros on $[-\pi,\pi]$. Each zero has order at most $d$ by using one of the two affine charts. Hence the distance from $\theta_j(t)$ to that finite set is $O(t^{-1/d})$. Continuity keeps the branch near one limiting phase $\theta_j^\infty$ eventually. Its hits satisfy
$$k_{j,n}=D(2\pi n+\theta_j^\infty)+O(n^{-1/d}).$$
The antipodal sequence is exact.

## Nonpositive energies and pricing

For negative energy set $Y=e^t$. On each edge clear the common denominator $2Y^j$ in the two columns for $\cosh(jt),\sinh(jt)$, whose numerators are $Y^{2j}+1,Y^{2j}-1$. The determinant is polynomial in $t,Y$. Repeat the gcd calculation using $\partial_t+Y\partial_Y$. Only the factor $Y$ is invariant up to scalars, and it never vanishes on the graph. The same simple-zero and disjointness reasoning works using transcendence of $e^t$ at nonzero algebraic $t$. The [exponential sign solver](../EngineExponential/Proof.md) applied to the quotients and $t$ computes the exact negative profiles by keeping rows with $t>0$. There is no density assertion for this branch.

The three finite profile tables now contain exactly the information used by every legal condition, bit test and acceptance formula in the interface. Keeping one world per profile and energy sign preserves every attainable transcript and every common answer. The Universal Engine can therefore use its ordinary finite recursion to price the comparison task exactly.
