# Prescribing the exact Chabauty–Kim locus with a regular irreducible boundary

Let $a_1<\cdots<a_k$ be any nonempty finite list of integers. Fix a finite set $S$ of odd primes and an integer $m\ge1$.

**Theorem.** There is an integer $M>0$, divisible by $p^m$ for every $p\in S$, and a monic irreducible polynomial $f\in\mathbf Z[t]$ of degree $d\ge4$ with the following properties. Write $F(T,Z)=Z^d f(T/Z)$,
$$
 \mathcal D=V(F)\subset\mathbf P^1_{\mathbf Z},\qquad
 \mathcal X=\mathbf P^1_{\mathbf Z}\setminus\mathcal D,\qquad b=\infty .
$$

* The divisor $\mathcal D$ is regular. Equivalently the affine ring $\mathbf Z[t]/(f)$ is the full ring of integers of its field. The primitive binary discriminant is strictly minimal up to integral unimodular changes. Every $p\in S$ is a prime of good reduction.
* The only integral point of $\mathcal X$ is $b$. For **every odd good prime** $p$ and **every positive depth** $n$ the exact equality is
$$
 L_{n,p}(\mathcal X)=\{b,Ma_1,\ldots,Ma_k\}.
$$
* The $k+1$ points have pairwise distinct local depth-one classes at every such $p$. The $k$ additional points supply their own compatible rational path torsors. Each fails integrality at precisely the prime $2$, and none can be made integral simultaneously with $b$ by any rational change of coordinate.
* At $p\in S$ the $k-1$ differences of the additional depth-one classes from the first among them are linearly independent. Thus the arbitrarily close points can all be distinguished in one residue disc.

One can use any finite rational configuration by first clearing denominators. No assumption is made that the special fibres of the regular divisor are reduced. Indeed the fibre at $2$ has a single point of multiplicity $d$.

We use the genus-zero model convention, actual integral local images and descending central quotients $U_n$ of the geometric $\mathbf Q_p$-unipotent fundamental group in [Balakrishnan, Dan-Cohen, Kim and Wewers, §§2.1–2.7 and Conjecture 3.1](https://arxiv.org/pdf/1209.0640v4#page=8). The locus is the preimage under the local path map on $\mathcal X(\mathbf Z_p)$ of the localized global Selmer set, with crystallinity at $p$. The lower bound also works with the full refined conditions of [Betts, Kumpitsch and Lüdtke, Definition 1.5, Conjecture 1.7 and Definition 2.16](https://arxiv.org/pdf/2305.09462v2), with no finite primes inverted. The upper bound comes entirely from linear conditions at depth one.

The fractional contact in [the cubic example](../MinimalCubicBoundary/Cubic.md) and the conjugation test in [the roots-of-unity example](../ScaledRootsOfUnity/Loci.md) play different roles here. The first gives the lower bound. For the upper bound two anti-invariant functions over a quartic field give a uniform height obstruction. A separate sieve preserves regularity at every prime while allowing a prescribed finite fibre for a polynomial map.

## 1. A quartic test over every good completion

Take any monic polynomial $P\in\mathbf Z[t]$ of degree $D\ge1$ and any even integer $\lambda\ge50$. Put
$$
 f(t)=P(t)^4+\lambda P(t)^2+2,\qquad d=4D .
 \tag{1}
$$
Suppose $f$ is separable over $\mathbf Q$. We claim that for the associated model, at every odd good prime $p$,
$$
 L_{1,p}(\mathcal X)\subseteq \{\infty\}\cup
 \{x\in\mathcal X(\mathbf Z_p):x\text{ finite and }P(x)=0\}.
 \tag{2}
$$

Let $\gamma^2,\delta^2$ be the two roots of $v^2+\lambda v+2$, both negative. Work in the splitting field $E$ of $z^4+\lambda z^2+2$ and choose an embedding in $\mathbf C$. Its four roots are $\pm\gamma,\pm\delta$. Complex conjugation $c$ sends each to its negative and commutes with every automorphism. The quartic is Eisenstein at $2$, so its roots are conjugate. For $\epsilon=\gamma,\delta$ consider the function
$$
 u_\epsilon(t)=\frac{P(t)-\epsilon}{P(t)+\epsilon}.
$$
It is a unit on $\mathcal X_{\mathcal O_E}$ and is one at infinity. Indeed the four homogeneous factors obtained from $P(t)\pm\gamma,P(t)\pm\delta$ have product $F$. Thus any integral local point has unit values at every place above its prime.

Suppose $x$ belongs to the first locus. Restrict its global Selmer witness to $E$ and apply $u_\epsilon$ to the abelianized path group. The resulting class in $H^1(G_{E,T},\mathbf Q_p(1))$ belongs to $\mathcal O_E^\times\otimes\mathbf Q_p$. Here $T$ is any sufficiently large finite Galois-stable ramification set including the places over $p$. Indeed the Kummer sequence for the ring of $T$-integers and finiteness of its class group identify this cohomology with the $T$-unit space tensored with $\mathbf Q_p$. The valuation maps at all inverted places vanish on the class by the integral local witnesses, using $x$ itself at the places above $p$. Functoriality here can be read on the covers $w^{p^j}=u_\epsilon$ by transporting the root $1$ at the base point.

The resulting class is negated by $c$, since the original witness is defined over $\mathbf Q$ and $c(u_\epsilon)=u_\epsilon^{-1}$. But $c$ acts trivially on the rationalized unit space. For every unit $e$, all complex conjugates of $c(e)/e$ have modulus one by centrality of $c$. This quotient is a root of unity since all powers are algebraic integers of bounded degree and bounded conjugates, hence have only finitely many possible minimal polynomials. Thus the class vanishes. Over a chosen completion above $p$, each $u_\epsilon(x)$ is a root of unity by the local Kummer map on units, whose rationalized kernel on actual units is torsion by the logarithm on sufficiently deep principal units.

Assume $x$ is finite with $y=P(x)\ne0$. Write $\zeta=u_\gamma(x)$ and $\eta=u_\delta(x)$, roots of unity different from $\pm1$. Eliminating $y$ gives an identity of algebraic numbers
$$
 \frac{\gamma}{\delta}
 =\frac{(1-\zeta)(1+\eta)}{(1+\zeta)(1-\eta)}=\frac{A}{B}.
 \tag{3}
$$
Over any number field of degree $N$ containing these data, every complex embedding gives $|A|,|B|\le4$ and $B$ is a nonzero algebraic integer. Consequently
$$
 \prod_\sigma\max(1,|\sigma(\gamma/\delta)|)
 \le\frac{4^N}{|\operatorname{Norm}(B)|}\le4^N .
$$
But exactly half of the embeddings give each of the two reciprocal absolute values, since the quadratic with roots $\gamma^2,\delta^2$ is irreducible by Eisenstein. If $a$ is the larger absolute value of its roots, the larger absolute value of $\gamma/\delta$ is $a/\sqrt2\ge\lambda/(2\sqrt2)>16$. This contradicts the product bound and proves (2).

## 2. The polynomial with prescribed roots and controlled critical points

We choose positive integer exponents $n_i$ so that
$$
 P_0(t)=\prod_i(t-a_i)^{n_i},\qquad D=\sum_i n_i
$$
has only rational critical points and $D$ is prime to every prime in $S$. For background on simultaneous splitting of polynomials and derivatives see [Evard](https://arxiv.org/abs/math/0407256). Our construction lets the multiplicities vary.

Choose rational $c_j\in(a_j,a_{j+1})$, $1\le j<k$, arbitrarily close to $a_{j+1}$ at all $p\in S$. For instance use $a_{j+1}-B/(B+1)$ for $B$ divisible by large powers of all these primes. Write
$$
 \frac{\prod_{j<k}(t-c_j)}{\prod_i(t-a_i)}
       =\sum_i\frac{\rho_i}{t-a_i}.
$$
The residues are positive by interlacing and sum to one by looking at infinity. By the residue formula $\rho_i=\prod_j(a_i-c_j)/\prod_{h\ne i}(a_i-a_h)$, at the indicated primes they are as close as desired to $1,0,\ldots,0$, respectively. Hence all are integral there. Choose a common denominator $D$ prime to $S$ and put $n_i=D\rho_i$. Logarithmic differentiation gives
$$
 P_0'(t)=D\prod_i(t-a_i)^{n_i-1}\prod_{j<k}(t-c_j).
$$
For $k=1$ this works with the empty product and $D=1$.

Let $\mathcal B$ contain $2$, the primes in $S$, the prime divisors of $D$, and all primes $\ell\le k+2$. Take $M$ divisible by the denominators of the $c_j$ and by $\ell^2$ at every $\ell\in\mathcal B$. Require also that $v_p(M)$ be sufficiently large for every $p\in S$ as specified in Section 6. Set
$$
 P(t)=M^D P_0(t/M),\quad H=P^2,\quad
 b_j=Mc_j,\quad x_i=Ma_i,\quad h_j=H(b_j).
$$
The $h_j$ are positive integers. The factorization
$$
 H'(t)=2D\prod_i(t-x_i)^{2n_i-1}\prod_{j<k}(t-b_j)
 \tag{4}
$$
will control the bad reductions of $f=H^2+\lambda H+2$ away from $\mathcal B$.

## 3. Regularity at all primes

We use the following local test. At any multiple root of the reduction modulo $\ell$, lift the root to an integer $u$ in the unramified extension with that residue field. Regularity holds there precisely if $v_\ell(f(u))=1$. Indeed after completion and unramified base change the ambient local parameters are $\ell,t-u$. The quotient by $f$ is regular precisely when $f$ is outside the square of the maximal ideal. Since $f'(u)\equiv0\bmod\ell$, the constant term decides, independently of the lift. Simple roots give regularity automatically. Equivalently one may do this in the completed local ring of the closed point using its coefficient ring of unramified integers.

At $2$, take $\lambda$ even. Then $f\bmod 2=t^{4D}$ and $f(0)\equiv2\bmod4$. Thus $f$ is Eisenstein, proving irreducibility, separability and regularity there.

At every odd $\ell\in\mathcal B$ impose $\lambda\equiv0\bmod\ell$. As $P(t)\equiv t^D\bmod\ell^2$ the reduction is $t^{4D}+2$, separable if $\ell\nmid D$. This includes all $p\in S$.

Suppose $\ell\mid D$ is odd. Lift any residual root to its Teichmüller representative $u$ in the unramified extension, that is, the unique root of unity of order prime to $\ell$ above that nonzero residue. Then $u^{4D}$ is always the same lift of $-2$, and $u^{2D}$ takes at most two unit values. For $\lambda\equiv\ell z\bmod\ell^2$ we have
$$
 f(u)\equiv u^{4D}+2+\ell z\,u^{2D}\pmod{\ell^2}.
$$
There are at most two prohibited residues for $z\bmod\ell$, fewer than $\ell$. Choose any remaining residue. This gives regularity at every point above $\ell$ simultaneously.

For $\ell\notin\mathcal B$ we impose
$$
 \ell^2\nmid\lambda^2-8,\qquad
 \ell^2\nmid h_j^2+\lambda h_j+2\quad(1\le j<k).
 \tag{5}
$$
To check sufficiency let $u$ lift a multiple root modulo $\ell$. If $2H(u)+\lambda\equiv0\bmod\ell$ then
$$
 4f(u)=(2H(u)+\lambda)^2-(\lambda^2-8)
$$
has valuation one. Otherwise $H'(u)$ vanishes modulo $\ell$. By (4) the root must reduce to $x_i$ or $b_j$. The former is impossible since $f(x_i)=2$. In the latter case take the lift $u=b_j$ and apply (5). This proves regularity in all cases.

The resulting divisor is finite over $\mathbf Z$, since $f$ is monic and the point at infinity is absent. Its coordinate ring is a one-dimensional regular domain, hence integrally closed, proving the assertion on the full order.

## 4. The sieve in one parameter

The preceding choices at $\mathcal B$ specify a nonempty progression modulo a fixed integer supported there. Outside $\mathcal B$ each linear test in (5) excludes at most one residue modulo $\ell^2$, even if $\ell\mid h_j$, since in that case the value is $2$ modulo $\ell$. The quadratic excludes at most two, by simple lifting. Thus at most $k+1<\ell^2$ residues are excluded in total.

For the use of rational critical points to simplify discriminant sieves compare [Kedlaya, *A construction of polynomials with squarefree discriminants*](https://arxiv.org/abs/1103.5728). We sieve the values separately because regularity permits several distinct critical points to contribute to the discriminant at one prime.

For primes up to $Y$ the finite sieve leaves natural density bounded below by a positive constant independent of $Y$, by the Chinese remainder theorem and convergence to a positive number of
$$
 \prod_{\ell\notin\mathcal B}(1-(k+1)/\ell^2).
$$
For $50\le\lambda\le X$ the tested integers are nonzero and $O(X^2)$ with constants depending only on the chosen $H$. Any offending prime is at most $CX$. Thus the remaining primes discard at most
$$
 (k+1)\left(X\sum_{n>Y}n^{-2}+\pi(CX)\right)
$$
choices. Here $\pi(CX)=o(X)$ follows already from the bound on primes between $n$ and $2n$ obtained by their product dividing $\binom{2n}{n}\le4^n$, followed by summation on dyadic intervals. Choose $Y$ large and then $X$ large. Arbitrarily large $\lambda$ are available.

The strict minimality is a useful consequence of the regularity just proved. Locally write a primitive matrix representing a change, by Smith decomposition, as $(T,Z)\mapsto(T,\ell^r Z)$ between integral unimodular changes. When $r>0$, after the first change let $c_0,c_1$ denote the coefficients of $T^d,T^{d-1}Z$. Regularity at $[1:0]$ if it meets the divisor forbids $c_0\in\ell^2\mathbf Z_\ell$ and $c_1\in\ell\mathbf Z_\ell$ together. Thus the removed content has valuation $h\le r$, also true for $r=0$. By the product of squared pairwise determinants of linear factors the discriminant valuation increases by
$$
 d(d-1)r-2(d-1)h\ge(d-1)(d-2)r.
$$
A globally primitive integral matrix has $r>0$ somewhere unless it is unimodular. This proves the strict assertion.

## 5. Exactness at all depths and separation

Write $\alpha_1,\ldots,\alpha_d$ for the geometric roots of $f$. At an odd prime every $x_i$ is integral since $f(x_i)=2$. At $2$ they are all even, and every $\alpha_j$ has valuation $1/d$ in the normalization $v_2(2)=1$. Thus all $x_i-\alpha_j$ have valuation $1/d$ at $2$ and zero elsewhere.

For completeness consider the path at a prime $\ell\ne p$. Over a finite Galois splitting extension the functions $(t-\alpha_j)/(t-\alpha_d)$ for $j<d$ identify $U_1$ with $d-1$ copies of $\mathbf Q_p(1)$ by the Kummer sequence: the indicated functions generate geometric units modulo scalars freely and the punctured geometric line has trivial Picard group. Since rationalized Kummer classes away from $p$ are valuations, the equal contacts give the neutral class. Restriction is injective on vector-space cohomology in degree one by corestriction.

For $s\ge2$ the central kernel of $U_s\to U_{s-1}$ becomes a sum of $\mathbf Q_p(s)$ over the splitting field, being a quotient of $U_1^{\otimes s}$ via the iterated bracket. Its local first cohomology vanishes. Indeed a cocycle on inertia kills wild inertia, the twist being unramified. Arithmetic Frobenius for residue cardinality $q$ acts on the $p$-part of tame inertia by $q$ and on the twist by $q^s$. Hence the inertia homomorphism vanishes, and $q^s-1$ is invertible on the unramified part. Corestriction applies again. Lifting a trivialization of the lower cocycle in exponential coordinates leaves a cocycle in this central kernel, hence a coboundary. This proves neutrality at every depth. The invariant paths are unique by the vanishing of invariants on all positive Tate layers, so they are compatible in depth.

The rational path of $x_i$ therefore has the integral representative $b$ at each $\ell\ne p$, and $x_i$ itself at $p$, giving crystallinity by good reduction. It descends to cohomology unramified outside $p$ and the bad primes: at every other prime inertia acts trivially on $U_n$ by good reduction, and neutrality forces any representative cocycle to kill inertia, hence its closed normal closure by the cocycle identity. This gives the claimed compatible witnesses. The inclusions $L_{n,p}\subseteq L_{1,p}$ and (2) now prove the exact equality. Integral sections lie in these loci, and $f(x_i)=2$ excludes every extra point. One can also see this directly since $F(A,B)\ge2 B^{4D}$ for $B\ne0$ by (1).

If the local depth-one classes of two finite points $x_i,x_j$ agreed over $\mathbf Q_p$, all quotients of the numbers $(x_i-\alpha_h)/(x_j-\alpha_h)$ would be roots of unity, by the same Kummer coordinates over a splitting field at $p$. Here the kernel on multiplicative elements is torsion by valuation and the logarithm. All these numbers would have equal complex modulus and their product is one. Thus all punctures would have real part $c=(x_i+x_j)/2$. Conjugate pairing would give
$$
 f(t)=\prod_{h=1}^{d/2}((t-c)^2+b_h^2),\qquad b_h\in\mathbf R\setminus\{0\},
$$
since $f$ is positive on the real line. This has a unique real minimum, whereas (1) attains its minimum $2$ at both points.

Equality of the class of $x_i$ with that of $b$ would similarly force all $|x_i-\alpha_h|=2^{1/d}<2$. Take $\lambda$ in Section 4 sufficiently large that the larger modulus of the quartic roots exceeds the maximum of $|P(z)|$ over the finite union of complex closed discs $|z-x_i|\le2$. This is possible because $P$ is fixed and the larger modulus tends to infinity. Some $\alpha_h$ maps to that quartic root, contradicting the bound. The same choice works at every $p$.

Finally a rational change taking $b,x_i$ to integral sections can be followed by an integral unimodular change bringing the first image back to infinity. The composite is affine $t\mapsto at+c$ with transformed punctures $a\alpha_h+c$ integral. The differences of the second image from these punctures must have integral valuation at $2$. Indeed it is zero if the image is $2$-integral in the affine coordinate by avoidance, and otherwise it equals the valuation of the image. This contradicts $v_2(a)+1/d$.

## 6. Linear independence at the designated primes

There is nothing to prove for $k=1$. Fix $p\in S$ and write $R=\mathbf Z_p[t]/(f)$, $\alpha=t\bmod f$. The element $\alpha$ is a unit and $R$ is étale. The images of $\alpha^{-1},\ldots,\alpha^{-(d-1)}$ are a basis of $R/\mathbf Z_p$, by multiplying the ordinary power basis by $\alpha^{-(d-1)}$.

The logarithms
$$
 v_i=\log\frac{1-Ma_i/\alpha}{1-Ma_1/\alpha}
     =-\sum_{j\ge1}\frac{M^j(a_i^j-a_1^j)}{j}\alpha^{-j},
 \qquad 2\le i\le k ,
$$
are taken modulo scalars. A relation over $\mathbf Q_p$ among the stated class differences implies the same relation among these vectors. Indeed after passage to a splitting field the differences of the components of $v_i$ are logarithms in the Kummer coordinates used in Section 5. Vanishing of all component differences means precisely vanishing modulo scalars.

Put $h=k-1$, $s=h(h+1)/2$, $e=v_p(M)$. Project to the first $h$ basis directions and take the determinant with rows $v_i$. By multilinearity only distinct exponents contribute. The exponents $1,\ldots,h$ give
$$
 (-1)^h M^s \frac{\prod_{i<j}(a_j-a_i)}{h!},
$$
by subtracting the first row in the usual Vandermonde determinant. Call the valuation of the fixed nonzero fraction $c_p$. Any other set of exponents of sum $K$ has $K\ge s+1$ and contributes with valuation at least $(e-1)K$, since every projected negative power is integral and $v_p(j)\le j$. This bound also justifies expansion by taking finite truncations and then passing to the limit. Choose $e\ge m$ so large that $(e-1)(s+1)>es+c_p$. This condition is independent of $M$ apart from its valuation and independent of $\lambda$, so it could indeed be imposed in Section 2. The determinant is nonzero as required.

The conclusion fixes the complete unipotent loci on these affine models. It makes no assertion about the full profinite fundamental group, an everywhere étale boundary, or proper curves.