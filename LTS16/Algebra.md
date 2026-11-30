# Four questions on rings, operators, and primes

These are informal proofs. The source questions specify the objects and quantifiers. The prime-counting result is a corollary of a published theorem. Priority for the other three arguments is unestablished.

## mo-431810 — Periodic approximation with fixed diagonal defects

**Theorem.** Let $T$ be a bilateral tridiagonal Laurent operator with symbol $a(u)=\beta+\gamma u+\alpha/u$, with arbitrary complex coefficients. Let $T_n$ be its $n$-periodic circulant. Fix any diagonal $K$ supported on finitely many sites, and put the same entries at the corresponding sites of the cyclic matrix $K_n$. Then $\sigma(T_n+K_n)$ converges to $\sigma(T+K)$ in Hausdorff distance. The normalized eigenvalue measures, counting algebraic multiplicities, converge to the image of uniform circle measure under $a$. This answers Frederik Ravn Klausen's displayed question for every fixed number of diagonal defects, including a single one. It proves this specialization of Böttcher–Embree–Lindner Conjecture 7.3. The extension to unrestricted defect locations needs additional hypotheses. The authors themselves give an off-diagonal counterexample on page 2: cancel one link of a bilateral shift, and its finite cyclic approximants become nilpotent while the infinite operator has the closed disk as spectrum. Their Corollary 1.3 is stated for diagonal defects and includes the symbol curve on the finite side; the proof below removes that extra set. Klausen's 2025 revision still identifies the general conjecture in its further questions. [Question](https://mathoverflow.net/questions/431810) · [Original conjecture, §7](https://personal.math.vt.edu/embree/laura.pdf) · [Klausen, §6.2](https://arxiv.org/pdf/2206.09879)

**Off the symbol curve.** Write $\Gamma=a(\mathbb T)$ and $A_n=T_n+K_n$. Fourier transformation identifies $T$ with multiplication by $a$, so its spectrum is the curve itself. Each point of the curve belongs to $\sigma(T+K)$. Indeed, truncate a corresponding plane wave to intervals of growing length avoiding the defect and normalize it. The error is supported near the endpoints and tends to zero in norm.

Let $J$ include the finitely many defect sites, $K_J$ be the diagonal defect restricted to $J$, and $R_J(\lambda)$ the $J\times J$ block of $(T-\lambda)^{-1}$ for $\lambda\notin\Gamma$. Define
$$
D(\lambda)=\det(I+K_J R_J(\lambda)).
$$
Factoring $T+K-\lambda$ and using the finite-rank determinant identity shows that an off-curve point is spectral exactly when $D$ vanishes. Define $D_n$ similarly using the circulant resolvent. Its zeros off the curve count eigenvalues of $A_n$ with algebraic multiplicity because $D_n=\det(A_n-\lambda)/\det(T_n-\lambda)$. Each circulant resolvent entry is an equally spaced Riemann sum for the corresponding Fourier coefficient of $1/(a-\lambda)$. These sums converge uniformly on compact subsets of $\mathbb C\setminus\Gamma$, where the denominator stays uniformly away from zero. Thus $D_n\to D$ locally uniformly.

In the unbounded component $D\to1$ at infinity. In the interior of a nondegenerate ellipse, suppose first that $|\gamma|>|\alpha|$. The two roots of $\gamma u^2+(\beta-\lambda)u+\alpha$ are inside the unit circle. At $\lambda=\beta$ this follows by taking their moduli, and throughout the interior it follows by continuity since no root can cross the circle. Hence $u/(\gamma u^2+(\beta-\lambda)u+\alpha)$ is analytic outside the circle and vanishes at infinity. Its Fourier series has only strictly negative modes. Thus $R_J$ is strictly triangular in the natural ordering of sites. Left multiplication by $K_J$ preserves this property and $D=1$. Replacing $u$ by $u^{-1}$ treats $|\alpha|>|\gamma|$. For a segment the complement has only its unbounded component. A constant symbol gives the conclusion directly because both perturbed operators are diagonal.

Consequently the zeros of $D$ are isolated off $\Gamma$. Rouché's theorem on small zero-isolating disks, and uniform convergence on compact zero-free sets, give three conclusions. Each off-curve spectral point is approximated for all large $n$, each off-curve limit of finite eigenvalues is spectral, and the number of eigenvalues in any fixed compact subset of the complement stays bounded as $n\to\infty$.

**On the curve.** The spectra of $A_n$ lie in a fixed disk by the operator norm bound. Let $\mu$ be any subsequential weak limit of their normalized eigenvalue measures. The bounded local eigenvalue counts imply $\mu$ is supported on $\Gamma$. For each integer $j\ge1$, telescope $A_n^j-T_n^j$ into $j$ products, each containing $K_n$. Each product has uniformly bounded rank and norm, hence uniformly bounded trace. Division by $n$ shows that the $j$-th holomorphic moment of $\mu$ equals that of $\nu=a_*(du)$, where $du$ denotes uniform probability on the unit circle. The discrete Fourier diagonalization of $T_n$ gives this last equality by Riemann sums.

For a nondegenerate ellipse $a$ is one-to-one on the circle. Pull the real signed measure $\mu-\nu$ back to the circle and denote its moments by $c_j$, so $c_{-j}=\overline{c_j}$ and $c_0=0$. The polynomials $P_0=2,\ P_1(w)=w-\beta,\ P_{j+1}(w)=(w-\beta)P_j(w)-\alpha\gamma P_{j-1}(w)$ satisfy
$$
P_j(a(u))=\gamma^j u^j+\alpha^j u^{-j}\qquad(j\ge1).
$$
Taking their integrals gives $\gamma^j c_j+\alpha^j\overline{c_j}=0$. The distinct moduli force $c_j=0$. Density of trigonometric polynomials now implies $\mu=\nu$. If $\Gamma$ is a segment, ordinary polynomial approximation in an affine real coordinate on that segment gives the same uniqueness. Thus the whole sequence converges weakly to $\nu$. Every open ball centered at a point of $\Gamma$ has positive $\nu$-mass and eventually contains finite eigenvalues. Together with the off-curve conclusions and compactness of the common bounding disk, this gives Hausdorff convergence.

## mo-10449 — A finite proper total integral closure in every prime characteristic

**Answer.** For every prime $p$ there is a reduced commutative ring of characteristic $p$ whose total integral closure is a proper two-generator module over it. This disproves even the characteristic-zero consequence proposed by José Capco. We use the Enochs–Hochster meaning of total integral closure in the question. [Question](https://mathoverflow.net/questions/10449) · [Hochster, §1, pp. 767–769](https://msp.org/pjm/1970/32-3/pjm-v32-n3-p19-s.pdf)

Extend the $t$-adic valuation of $\mathbb F_p((t))$ to its algebraic closure and let $V$ be its valuation ring, $\mathfrak m$ its maximal ideal, and $k=V/\mathfrak m$. Put
$$
L=\{(a,b)\in V^2:\bar a=\bar b\text{ in } k\},\qquad K=V^2 .
$$
The subring $L$ is reduced of characteristic $p$. The idempotent $e=(1,0)$ lies outside $L$. Every $(a,b)\in K$ equals $(b,b)+(a-b,a-b)e$, so $1,e$ generate $K$ as an $L$-module and the extension is integral. For every nonzero $v\in K$, its multiple $(t,t)v$ is nonzero, and both entries reduce to zero in $k$. Thus every nonzero ideal of $K$ meets $L$ nontrivially. This is Hochster's tightness condition.

The ring $V$ is integrally closed and its fraction field is algebraically closed. To see why it is totally integrally closed, take an integral inclusion $A\subset B$ and a ring map $A\to V$. Pick by lying-over a prime of $B$ over its kernel. The fraction field of the resulting domain quotient of $B$ is algebraic over the fraction field of the image of $A$, so the embedding of the latter extends to the former inside the algebraically closed fraction field of $V$. Images of elements of $B$ are integral over $V$, hence belong to $V$. This extends the given map. Extending maps to each coordinate gives the same property for $K$. Hochster's characterization identifies a tight integral extension of a reduced ring by a totally integrally closed ring as its total integral closure. All three conditions have now been verified.

## mo-301691 — The range projection of a backward shift

**Answer.** A rank-one projection in $B(\ell^2(\mathbb N_0))$ gives a counterexample even in a von Neumann algebra, hence in a Baer star ring. [Question](https://mathoverflow.net/questions/301691)

Let $Se_j=e_{j+1}$. The projection onto $e_0$ is wandering, and the ranges of its forward translates span the whole Hilbert space. Thus $S$ is a unilateral shift under the stated definition. Let $v=\sum_{j\ge0}2^{-j}e_j$ and let $q$ be the orthogonal projection onto its span. The projection $q$ is finite since its range is one-dimensional. As $S^*v=v/2$, one has $(S^*)^nq=2^{-n}q$ for every $n$. Each left support projection is exactly $q$, so their infimum is the nonzero projection $q$.

## mse-5042058 — Primes one above a sum of two primes

**Answer.** Almost every prime $r$, in relative density among the primes, has $r=p+q+1$ with primes $p,q$. This answers Adam Rubinson's question affirmatively as a direct corollary of an existing exceptional-set theorem. [Question](https://math.stackexchange.com/questions/5042058) · [Montgomery and Vaughan, The exceptional set in Goldbach's problem](https://matwbn.icm.edu.pl/ksiazki/aa/aa27/aa27126.pdf)

Let $E(X)$ count the even integers at most $X$ which fail to be sums of two primes. Montgomery and Vaughan proved $E(X)=O(X^{1-\delta})$ for some $\delta>0$. Every odd prime $r\le X$ failing the claimed representation gives a distinct exceptional even integer $r-1$. There are therefore at most $1+E(X)$ exceptional primes up to $X$, the extra one allowing for $2$. The prime number theorem gives $\pi(X)\sim X/\log X$, and the ratio $(1+E(X))/\pi(X)$ tends to zero. This proves the asserted relative density and infinitude.