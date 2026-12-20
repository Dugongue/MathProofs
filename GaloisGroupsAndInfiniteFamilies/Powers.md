# A single Frobenius statistic for mixtures of symmetric powers

## 1. Statement

Let $E/\mathbb Q$ be an elliptic curve of conductor $N_E$. Write $a_p=p+1-\#E(\mathbb F_p)$ at a good prime, and let $U_p\in\mathrm{SU}(2)$ have trace $a_p/\sqrt p$. Write $\chi_m$ for the character of the $m$-th symmetric power of the standard representation, $m\ge1$. Put $e_{E,m}=1$ if $E$ has complex multiplication and $4\mid m$, and put $e_{E,m}=0$ otherwise. Define
$$
 g_\sigma(u)=\frac{1}{\sqrt{2\pi}\sigma}e^{-u^2/(2\sigma^2)},\qquad
 X_{E,m,\sigma}(y)=\sum_{p\nmid N_E}\frac{\log p}{\sqrt p}
 \chi_m(U_p)g_\sigma(\log p-y)
 -e_{E,m}\exp(y/2+\sigma^2/8).
$$
The last term removes the contribution of a pole. A mixture $A$ is a finite list of triples $(E,m,b)$ with positive real weights $b$. Let
$$
 X_{A,\sigma}=\sum_{(E,m,b)\in A} b X_{E,m,\sigma},
 \qquad B_A(\sigma)=\liminf_{y\to\infty}X_{A,\sigma}(y).
$$

Here is the exact equivalence relation detected by these observations. Fix a prime $\ell$. Use the covariant rational Tate module $V_E$ over $\overline{\mathbb Q}_\ell$, so $\det V_E=\kappa$ is the cyclotomic character. Form
$$
 R_{E,m}=\operatorname{Sym}^m V_E\otimes\kappa^{-\lfloor m/2\rfloor}.
$$
Record each irreducible constituent of $R_{E,m}$ with its multiplicity times $b$, adding contributions from all triples. Keep the odd and even lists separately. Call these two lists of totals the **constituent data**.

**Theorem.**

1. At every $\sigma>0$, the observation $B_A(\sigma)$ is finite exactly when all the completed symmetric powers in $A$ satisfy the Riemann hypothesis. Otherwise it is $-\infty$.
2. There exists a single computable $\sigma\in(1,2)$ such that among **all** mixtures with real algebraic weights and finite observations, equality of this one number is equivalent to equality of the constituent data. The same holds at every positive width outside a countable set.
3. For arbitrary positive real weights and any one fixed width, restrict attention to mixtures passing the zero hypothesis. Each locally uniform limit of $t\mapsto X_{A,\sigma}(y+t)$ as $y\to+\infty$, observed on any nonempty open interval, determines the constituent data. Such subsequential limits exist. Equal constituent data give identical sets of limits.

For non-CM curves the data recover each $m$ separately, with the total weight by rational isogeny class when $m$ is odd and by rational isogeny up to quadratic twist when $m$ is even. For mixtures with **one fixed exponent** this description holds even with CM curves included. When CM curves and different exponents are mixed, genuine additional coincidences occur. We classify them in §5.

The theorem about the observations and their domain is unconditional. Its application to **all** mixtures without a zero hypothesis is conditional on OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, Theorem 1.2, family 386, 19 December 2026 release, revision `25d68c071b4859f800ddbe07a3d51f37830104d2`. The assertion concerns exact real observations and does not give finite-precision recovery for unbounded lists.

For earlier work on recovering representations from symmetric powers see [Rajan](https://arxiv.org/abs/math/0410387). For the relation between Sato–Tate statistics, central orders and Frobenius–Schur indicators see [Fité and Guitart](https://arxiv.org/abs/1703.03182). The issue here is recovering the complete relations among arbitrary finite mixtures across different weights from a single scalar, or from a single local limiting profile.

## 2. The zero expansion and the domain of finiteness

Use $L_m(s)=L(\operatorname{Sym}^m E,s+m/2)$ and write
$$
 \Lambda_m(s)=N_m^{s/2}G_m(s)L_m(s),\qquad
 -L'_m/L_m(s)=\sum_p\sum_{j\ge1}c_m(p,j)(\log p)p^{-js}
 \quad(\Re s>1).
$$
Here $N_m$ is the conductor, $c_m(p,j)$ is a power sum of at most $m+1$ algebraic reciprocal local roots of modulus at most one, and $c_m(p,j)=\chi_m(U_p^j)$ at good primes. Write $d_{p,j}=c_m(p,j)(\log p)p^{-j/2}$. The archimedean factor $G_m$ has one factor $\Gamma_{\mathbb C}(s+(m-2k)/2)$ for every integer $0\le k<m/2$, and an additional $\Gamma_{\mathbb R}(s+\epsilon)$ for even $m$, with $\epsilon$ the parity of $m/2$. Here $\Gamma_{\mathbb C}(s)=2(2\pi)^{-s}\Gamma(s)$ and $\Gamma_{\mathbb R}(s)=\pi^{-s/2}\Gamma(s/2)$.

We use the classical functional equation about $1/2$ and entireness of order at most one after clearing the simple poles at $0,1$ of multiplicity $e=e_{E,m}$. For non-CM curves these properties follow from modularity and [Newton–Thorne, Theorem A](https://arxiv.org/abs/2009.07180). In the CM case the induced Hecke character decomposition gives the same assertions, with the trivial middle character exactly when $e=1$. See also [Martin and Watkins](https://arxiv.org/abs/math/0604095) for local factors.

The Laplace transform over $y\ge0$ of $X_{E,m,\sigma}$ has, for $\Re z>1/2$, the form
$$
 -e^{\sigma^2z^2/2}\frac{L'_m}{L_m}(1/2+z)
 -\frac{e\exp(\sigma^2/8)}{z-1/2}+D(z),
 \tag{1}
$$
where $D$ is holomorphic on $\Re z>0$. Indeed the omitted prime powers with $j\ge2$ and bad-prime series converge absolutely there. Integrating the prime sum over the extra half-line $y<0$ changes the transform by an entire function, since the Gaussian there contributes a factor at most $\exp(-y^2/(2\sigma^2))$ times its value at $\log p$. The displayed correction cancels the real pole from a trivial constituent.

If a mixture is bounded below eventually, add a constant making it nonnegative on $y\ge0$. Its transform cannot have positive abscissa of convergence. Otherwise at the real abscissa it must be singular, since a Taylor expansion from slightly to the right across that point would integrate the exponential series with nonnegative terms and extend convergence to the left. But the only possible real singularities there in (1) are simple poles of negative residue. This contradicts nonnegativity of the transform to their right. Thus the transform is holomorphic on $\Re z>0$. A zero there in shifted coordinates gives a nonzero residue, the negative Gaussian transform times the sum of its multiplicities weighted by the positive $b$. The functional equations now give the asserted zero hypothesis. This argument also excludes a lower limit of $+\infty$ unless the hypothesis holds.

Under that hypothesis for a given pair, let $\gamma$ run through the ordinates of the completed zeros with multiplicity. Put
$$
 \nu_{E,m}=\begin{cases}
 (-1)^m &\text{without CM},\\
 \big(\mathbf 1_{2\mid m}+(-1)^m(m+1)\big)/2 &\text{with CM}.
 \end{cases}
$$
Then
$$
 X_{E,m,\sigma}(y)=-\nu_{E,m}/2-\sum_\gamma e^{-\sigma^2\gamma^2/2}e^{i\gamma y}+o(1).
 \tag{2}
$$
Here are details fixing the constants. For $f(u)=g_\sigma(u-y)$ and $\widehat f(t)=\int_{\mathbb R} f(u)e^{itu}\,du$, put
$$
 H_m(f)=\frac1\pi\int_{\mathbb R}\Re\frac{G'_m}{G_m}(1/2+it)\widehat f(t)\,dt .
$$
The explicit formula is
$$
 \sum_\gamma\widehat f(\gamma)
 =e\int_{\mathbb R}(e^{u/2}+e^{-u/2})f(u)\,du
 +(\log N_m)f(0)+H_m(f)
 -\sum_{p,j}d_{p,j}\big(f(j\log p)+f(-j\log p)\big).
 \tag{3}
$$
Integrate the completed logarithmic derivative against $\int f(u)e^{(s-1/2)u}du$ on vertical lines $c>1$ and $1-c$, taking the difference with factor $1/(2\pi i)$. The functional equation combines the two integrals on the right line using $f(u)+f(-u)$. Fourier inversion gives the prime terms, while the gamma and conductor integrals move to $1/2$ without crossing poles. Gaussian decay justifies the shifts. In detail, Jensen's formula gives $O(T^{3/2})$ zeros of modulus at most $T$. In $[T,2T]$ one can choose heights at distance at least $T^{-2}$ from all ordinates. The order-one Hadamard logarithmic derivative is polynomially bounded on these segments, by summing directly over zeros of modulus at most $4T$ and bounding the remaining tail by $O(T\sum_{|\rho|>4T}|\rho|^{-2})$.

In (3) the gamma integral tends to zero by Riemann–Lebesgue and Stirling, and the conductor, bad primes, reflected terms and negative pole contribution vanish in the limit. Terms with $j\ge3$ are absolutely summable before smoothing. The prime mean of $c_m(p,2)$ is $\nu_{E,m}$ by [Sato–Tate equidistribution](https://arxiv.org/abs/1604.01256). Indeed the average of $\sum_{k=0}^m e^{2i(m-2k)\theta}$ against $2\sin^2\theta\,d\theta/\pi$ is $(-1)^m$. For CM, on the diagonal circle only the zero weight survives, and the other component of the normalizer squares to $-I$. Partial summation of the logarithmically weighted prime number theorem for this average gives the square contribution $\nu_{E,m}/2$ after $u=2\log p-y$. Gaussian tails are uniform since $\sum_{p\le x}\log p=O(x)$ bounds the absolute square mass per unit interval of $u$. This proves (2) and finiteness.

The series is absolutely convergent. A sequence $y\to\infty$ makes all phases tend simultaneously to one, by extracting a coordinatewise convergent subsequence of integer phase vectors and taking differences of widely separated terms. Thus $B_A(\sigma)$ is the weighted sum of $-\nu_{E,m}/2-\sum_\gamma e^{-\sigma^2\gamma^2/2}$.

## 3. Separating the discrete prime terms

Define the following real analytic functions on $\sigma>0$ for all curves, independently of RH.
$$
 B^*_{E,m}(\sigma)=-\nu_{E,m}/2-2e\exp(\sigma^2/8)
 -H_m(g_\sigma)-(\log N_m)g_\sigma(0)
 +2\sum_{p,j}d_{p,j}g_\sigma(j\log p).
 \tag{4}
$$
Normal convergence in a neighborhood where $\Re\sigma^2,\Re(1/\sigma^2)>0$ proves analyticity. By (3) these functions give the individual minima under the zero hypothesis.

Suppose a finite real linear combination of (4) vanishes identically. Then the same combination of $d_{p,j}$ vanishes for **every** prime power. We prove this without first identifying either the weight or the CM status.

Divide by $g_\sigma(0)$ and change variables to $v=1/(2\sigma^2)$. For each gamma factor $\Gamma_{\mathbb C}(s+b)$ put $K_b(u)=e^{-(1/2+b)u}/(1-e^{-u})$. For $\Gamma_{\mathbb R}(s+b)$ put $K_b(u)=e^{-(1/2+b)u}/(1-e^{-2u})$. Sum the corresponding kernels to obtain $K_m(u)$, counting each factor separately. The digamma integral gives
$$
 \frac{H_m(g_\sigma)}{g_\sigma(0)}
 =2\frac{G'_m}{G_m}(1/2)+2\int_0^\infty K_m(u)(1-e^{-v u^2})\,du .
$$
Indeed each logarithmic derivative differs in real part from its value at zero frequency by the integral of $1-\cos(tu)$ against its kernel. For the real gamma factor the change of variables by two absorbs the half in the logarithmic derivative. Fourier inversion gives the formula.

Now differentiate in $v$. The conductor disappears. The constant and pole terms before differentiation are integrals against $e^{-vu^2}du$ of constants and $e^{u/2}+e^{-u/2}$ respectively, because the normalization divides by $g_\sigma(0)$. Thus all terms except the prime sum become Laplace transforms of absolutely continuous measures in $x=u^2$. At zero the factor $u^2$ from differentiation makes the gamma kernel integrable. At infinity every positive exponential damping in $x$ suffices. In contrast each prime power supplies an atom of mass $-2d_{p,j}(j\log p)^2$ at $x=(j\log p)^2$. All differentiations are justified by absolute convergence locally uniformly for $v>0$.

The resulting combination of measures is zero. Indeed damp by $e^{-x}$ to obtain a finite signed measure, then push forward by $x\mapsto e^{-x}$ to $[0,1]$. Vanishing at all positive integer Laplace parameters gives zero polynomial moments, hence zero measure by uniform polynomial approximation. Distinct prime powers have distinct locations, proving the assertion.

## 4. Reading the constituents

At common good primes $p\ne\ell$, the normalized character is
$$
 \chi_m(U_p)=p^{-(m\bmod 2)/2}
 \operatorname{tr} R_{E,m}(\operatorname{Frob}_p)
$$
using arithmetic Frobenius, and the displayed trace is rational. Consider any relation among these characters for all common good primes outside a finite set. The rows of this system have real algebraic entries. A finite basis of the row space gives a basis of its kernel over the real algebraic numbers, so it suffices to analyze relations with algebraic coefficients. The number field generated by these coefficients contains $\sqrt p$ for only finitely many primes, since it has only finitely many intermediate fields. Thus the even and odd trace relations hold separately at almost every prime. Each separate system has rational rows and hence its relation space has a rational basis.

After clearing denominators in each rational relation, compare direct sums with nonnegative integer multiplicities on the two sides. Chebotarev density and the character criterion for semisimple representations identify their semisimplifications. Consequently every original real relation balances all constituent totals separately in each parity. This shows in particular that equality of the weighted functions (4) implies equality of constituent data.

Conversely equal data give equal normalized traces at almost every prime. They also give equal total pole corrections. Indeed the trivial constituent occurs with multiplicity exactly $e_{E,m}$ by §5. Differences of finitely many prime terms tend to zero under translation. Hence equal data give the same minima at every width and the same sets of limiting profiles. This argument proves independence of the choice of $\ell$.

## 5. Explicit classification, including CM

For non-CM curves the Galois image is Zariski dense in $\mathrm{GL}_2$ by Serre's open image theorem. Alternatively, [Faltings's endomorphism theorem and semisimplicity](https://doi.org/10.1007/BF01388432) over each finite extension imply absolute irreducibility on every open subgroup. Thus the identity component of the projective closure cannot be a proper subgroup of $\mathrm{PGL}_2$, since every proper connected subgroup is solvable and would fix a line. The determinant has infinite image. It follows that each $R_{E,m}$ is irreducible of dimension $m+1$, forcing equal exponents in any coincidence.

If $R_{E,m}\simeq R_{F,m}$ for such curves, the projective symmetric-power embedding identifies the two projective Galois representations up to automorphism of $\mathrm{PGL}_2$. Indeed conjugation identifies their Zariski closures, and the projective symmetric power is faithful since the pure powers distinguish the lines. The automorphism is inner, as can also be seen from its action on the variety of Borel subgroups, a projective line with faithful natural action. Lifting gives $V_F\simeq V_E\otimes\delta$ for a character $\delta$ with $\delta^2=1$ by determinants. This gives rational isogeny up to quadratic twist by Faltings. For odd $m$ a nontrivial $\delta$ cannot occur, since an intertwiner for a self-twist would be scalar on its kernel by irreducibility there. Conversely quadratic twists disappear for even $m$.

For a CM curve write $K$ for its imaginary quadratic endomorphism field and $\epsilon_K$ for the associated quadratic character. On $G_K=\operatorname{Gal}(\overline{\mathbb Q}/K)$, write $V_E=\psi_E\oplus\psi_E^c$ for the two eigenlines of the CM algebra, exchanged by complex conjugation $c$. Indeed the Galois action on the endomorphism algebra is its action on $K$ by the faithful tangent scalar, and both eigenlines occur by faithfulness on the Tate module. The ratio of the characters has infinite order, since equality on an open subgroup would give an endomorphism algebra of dimension four over a finite extension, contradicting Faltings. Write $\operatorname{Ind}$ for induction from $G_K$ to $G_{\mathbb Q}$. The full decomposition is
$$
 R_{E,m}=
 \bigoplus_{\substack{1\le n\le m\\n\equiv m\pmod2}}
 \operatorname{Ind}\big(\psi_E^n\kappa^{-\lfloor n/2\rfloor}\big)
 \ \oplus
 \begin{cases}
 \epsilon_K^{m/2},&m\text{ even},\\
 0,&m\text{ odd}.
 \end{cases}
 \tag{5}
$$
Here $\kappa$ inside induction is restricted to $G_K$. Pair opposite monomials in the two eigenlines and use $\psi_E\psi_E^c=\kappa|_{G_K}$. On the middle monomial swapping the lines contributes an extra sign relative to determinant, yielding the stated middle character.

Each induced pair is irreducible since the two characters are distinct. It cannot coincide with a non-CM constituent, which stays irreducible on every open subgroup. Its unique nontrivial quadratic self-twist is $\epsilon_K$, since restriction of any such twist to $G_K$ must preserve the two characters and cannot interchange them by the infinite-order ratio. Thus the pair identifies $K$. For common $K$, choose the characters of the two curves to agree on an open subgroup, possible because curves with the same CM field are geometrically isogenous by commensurability of their complex period lattices up to scaling. Comparing the ratios on that subgroup forces equal positive $n$ and the same orientation. The pair then agrees exactly when $(\psi_E/\psi_F)^n=1$. These rules, together with ordinary addition of the middle-line multiplicities, fully specify the data.

In particular for a fixed odd $m$ the $n=1$ pair identifies the rational isogeny class. For fixed even $m$ the $n=2$ pair identifies it up to quadratic twist. In the latter case $\psi_E/\psi_F$ is quadratic or trivial on $G_K$, invariant under conjugation since conjugation inverts it, and extends to $G_{\mathbb Q}$ by assigning value one to $c$. Induction and Faltings give the asserted twist classification. Every fixed-exponent mixture is therefore recovered up to the stated identifications.

For a genuine mixed coincidence take $E:y^2=x^3+1$ and $F:y^2=x^3+4$. Over $K=\mathbb Q(\sqrt{-3})$ the change of variables $(x,y)\mapsto(\sqrt[3]{2}^{\,2}x,2y)$ identifies them over the cubic extension obtained by adjoining $\sqrt[3]{2}$. The resulting order-three automorphisms multiply the first coordinate by a cube root of unity and act on the CM eigenlines by nontrivial inverse characters. Thus their $n=3$ pairs agree and their $n=1$ pairs differ. Formula (5) gives
$$
 R_{E,3}\oplus R_{F,1}\simeq R_{F,3}\oplus R_{E,1}.
$$
The corresponding different mixtures are indistinguishable even by the full translated profiles in the limit.

## 6. A computable common width and recovery from a local profile

There are countably many algebraic-weight lists. Every difference of weighted expressions (4) that is not identically zero has a discrete positive real zero set. Excluding the union of these sets proves generic separation.

For computability we may enlarge the family in (4). Enumerate integral nonsingular Weierstrass equations, exponents, either CM flag, arbitrary positive integer candidate conductors and arbitrary conjugation-stable algebraic reciprocal-root lists of length at most $m+1$ and modulus at most one at primes dividing the discriminant. Use point counts at all other primes. This includes the actual data even for nonminimal equations. Enumerate all finite real algebraic linear combinations. The values at rational widths in $[1,2]$ and uniform upper bounds for their absolute first derivatives there are computable. For prime terms in $r\le j\log p<r+1$ use at most $e^{r+1}$ terms, $|d_{p,j}|\le(m+1)(r+1)e^{-r/2}$ and Gaussian decay $e^{-r^2/8}$ times a fixed polynomial in $r+1$ for the derivative. For the gamma integral use
$$
 \Re\psi(a+it)=\psi(a)+
 \sum_{j\ge0}\frac{t^2}{(j+a)((j+a)^2+t^2)},\qquad a>0,
$$
where here $\psi$ is the digamma function. The tail on compact intervals is bounded by a sum of inverse cubes times $t^2$. The same bound for the whole sum gives polynomial growth on the line, sufficient for Gaussian tails including derivatives. The constant $\psi(a)$ at rational $a>0$ follows effectively from $-\gamma_{\rm Euler}+\sum_{j\ge0}(1/(j+1)-1/(j+a))$.

Dovetail tests of nonvanishing at rational interior points by certified approximations. Output each combination once when certified. This lists exactly the functions not identically zero. Starting with a closed rational interval of positive length in $(1,2)$, choose at stage $n$ a closed rational subinterval of positive length at most $2^{-n}$ inside its interior where the next function is bounded away from zero. Search over rational centers, radii and precisions until the certified absolute value at the center exceeds the derivative bound times the radius. Analyticity ensures success. Any fixed deterministic search order with dovetailing gives a computable nested point. By §§3–4 this width has the claimed property.

Finally, at any fixed width take a subsequence on which all phases converge. From (2) its limiting profile has the form
$$
 D(t)=C-\sum_{\gamma\ne0}M_\gamma
 e^{-\sigma^2\gamma^2/2}\omega_\gamma e^{i\gamma t},
 \qquad |\omega_\gamma|=1 .
$$
Here $\gamma$ ranges over distinct nonzero ordinates, $M_\gamma$ sums the weighted multiplicities, and $C$ combines the drift with the negative weighted central multiplicities. The error in (2) is uniform under bounded shifts. The series converges normally on the complex plane, so values on the stated interval determine the entire function. Every local limit admits such an expression by passing to a further subsequence. Its average over $[-T,T]$ tends to $C$. Multiplying first by $e^{-i\lambda t}$ and taking the absolute value of the limiting average gives $M_\lambda e^{-\sigma^2\lambda^2/2}$ for each nonzero $\lambda$, by absolute convergence. Positivity of the weights is essential here. Since the normalized Gaussian has integral one, $C$ is independent of width. Consequently this local limit recovers
$$
 B_A(\tau)=C-\sum_{\gamma\ne0}M_\gamma e^{-\tau^2\gamma^2/2}
 \qquad(\tau>0).
$$
The argument in §§3–4 now gives all constituent totals, with no algebraicity restriction on the weights. $\square$

