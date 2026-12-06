# Marked chain growth, Euler factors and central Fourier moments

## Exact recovery from finite-field chain shells

Let $E/\mathbb Q$ be an elliptic curve and use the Manin graph realization of the shear
$$
(P,z)\longmapsto(P,z+P)
$$
on the marked $E^2$. Use the envelope with an abelian base, so the rational-curve restriction persists in good reduction. There is a finite excluded set of rational primes outside which the marked scheme and the graph equations spread out, their defining immersions stay closed immersions, and the base is an abelian scheme. At every remaining $p$, the following holds over every $\mathbb F_q$ with $q=p^j$.

Write $G=E(\mathbb F_q)$ and let $B_P(R)$ count marked vertices reachable from $(P,0)$ in at most $R$ rational-curve steps. Count distinct endpoints, regardless of the number of witnesses. Then
$$
B_P(R)=\min\{2R+1,\operatorname{ord}(P)\}.
$$
Indeed successive chain edges add or subtract $P$. Conversely every such move is realized by its conic. For precision about reduction, the private middle-coordinate block of an edge identifies its parameter in $E^2$. A rational curve through an edge interior has a rationally decoded map to this abelian surface, extending across missing points by properness and hence constant in every characteristic. Distinct edge interiors therefore cannot be joined by one rational-curve step. The abelian base of the envelope keeps any chain starting on the marked fibre in that fibre. These statements hold for ordinary projective-line morphisms over $\mathbb F_q$ of arbitrarily large degree. This argument uses the coordinates of the geometric realization. An abstract characteristic-zero graph metric provides no specialization map.

The unlabeled histogram of the **shell sizes** $B_P(R)-B_P(R-1)$, as $P$ ranges over $G$, recovers the full finite abelian group $G$, for $R\ge1$. Let $h_R(1)$ and $h_R(2)$ count markers with shell size one or two. A marker of order $e$ contributes zero if $e\le 2R-1$, one if $e=2R$, and two if $e\ge2R+1$. Thus
$$
\#\{P: \operatorname{ord}P=2R\}=h_R(1),\qquad
\#\{P: \operatorname{ord}P=2R+1\}=h_R(2)-h_{R+1}(1)-h_{R+1}(2).
$$
The identity is the unique order-one marker. In particular $\#G=1+h_1(1)+h_1(2)$, even if the recorder omits zero shell entries. Summing the order counts over the orders dividing $\ell^u$ gives $|G[\ell^u]|$. The differences
$$
\log_\ell|G[\ell^u]|-\log_\ell|G[\ell^{u-1}]|
$$
count cyclic $\ell$-primary factors of order at least $\ell^u$. The primary factors specify $G$. Hasse's bound gives a computable finite upper limit on the required $R$. The observer needs all finite-field markers for the histogram. A single fixed rational marker generally samples a proper cyclic subgroup.

At a good prime the trace and all power traces are consequently
$$
a_p=p+1-|E(\mathbb F_p)|,\qquad
\alpha_p^j+\beta_p^j=p^j+1-|E(\mathbb F_{p^j})|,
$$
where $\alpha_p,\beta_p$ are the roots of $X^2-a_pX+p$. The power trace is not the $p^j$-th newform coefficient. Those coefficients satisfy $a_{p^j}=a_pa_{p^{j-1}}-pa_{p^{j-2}}$, and $a_1=1$. This explicitly records the distinction between the data from extension-field point counts and the Fourier coefficients computed from the local Euler factor. [Silverman, *The Arithmetic of Elliptic Curves*, Chapters V and VII](https://doi.org/10.1007/978-0-387-09494-6).

## From finite data to all Fourier coefficients and rigorous moments

Supply the true conductor $N$, the sign $\epsilon$, and the finitely many local factors missing from the preceding construction. These inputs are effective from a rational Weierstrass equation by local reduction theory. For model-excluded primes of good reduction use direct finite-field counting. At a bad prime the local factor is $(1-a_pX)^{-1}$, with $a_p=1,-1,0$ for split multiplicative, nonsplit multiplicative and additive reduction, respectively. Multiplicativity and the good-prime recurrence recover every $a_n$ exactly.

There is also an exact finite determination statement. If $N$ is supplied, shell data and the local corrections at primes $p\le B_N$, where
$$
B_N=\left\lfloor\frac{[\mathrm{SL}_2(\mathbb Z): \Gamma_0(N)]}{6}\right\rfloor,
$$
determine the genuine weight-two modular form. They determine its first $B_N$ coefficients, and the complex valence form of Sturm's bound forces equality of forms at level $N$ with that initial expansion. The modularity theorem identifies the form for $E$ with the required newform. This argument neither assumes a guessed conductor nor identifies a moment with a rational quantity. [Stein, *Modular Forms: A Computational Approach*, §9](https://www.wstein.org/msri06/refs/stein-book-on-modular-forms.pdf).

**A good-prime-only finite certificate with a conductor bound.** Suppose two elliptic conductors divide a supplied $L$. Let $\mathcal S$ contain the primes dividing $L$ and the model exclusions for the observed chain graphs. Set
$$
M=L\prod_{p\in\mathcal S}p^2,\qquad
B_M=\left\lfloor[\mathrm{SL}_2(\mathbb Z): \Gamma_0(M)]/6\right\rfloor .
$$
The shell counts at primes $p\le B_M$ outside $\mathcal S$ determine the entire genuine elliptic $L$-function, including the missing local factors and its sign. To see this, $p$-deplete a Fourier expansion by $f\mapsto f-V_pU_pf$, where $U_p\sum a_nq^n=\sum a_{pn}q^n$ and $V_pf(q)=f(q^p)$. If $p$ is prime to the current level, $U_p=T_p-pV_p$ for weight two and trivial character, so this raises the level by at most $p^2$. If $p$ divides it, $U_p$ preserves the level and the subsequent $V_p$ raises it by at most $p$. Iterating gives a cusp form of level dividing $M$ whose Fourier coefficients are the original ones at indices prime to $\mathcal S$ and zero otherwise. The supplied good data determine its first $B_M$ coefficients by multiplicativity and the prime-power recurrence. Exact equality of these coefficients forces equality of the depleted forms by Sturm.

Here one can prove the needed recovery of the missing factors directly, within the elliptic class. If two elliptic $L$-functions agree after depletion, their ratio $R(s)$ is a finite product of prime-local factors and their inverses. Its finite zeros and poles can lie only on the lines $\operatorname{Re}s=0$ or $\operatorname{Re}s=1/2$, since for rational elliptic curves the roots determining local factors have absolute values $1$ or $\sqrt p$; an additive prime has factor one. The two functional equations give
$$
R(s)=\frac{\epsilon_E}{\epsilon_{E'}}\left(\frac{N_E}{N_{E'}}\right)^{1-s}R(2-s).
$$
The exponential multiplier has neither zeros nor poles, so reflection would send every zero or pole to the lines of real part $2$ or $3/2$. Thus no zero or pole survives. After cancelling identical factors at each prime, any residual factor would have an infinite vertical arithmetic progression of zeros or poles of spacing $2\pi/\log p$. A progression from a different prime intersects it at most once, because $\log p/\log p'$ is irrational. Finitely many factors at the other primes cannot cancel this progression. Each local factor therefore agrees, $R=1$, and the functional equation also shows equality of conductors and signs. This step relies on the exact local root weights and functional equations of the genuine elliptic objects.

The method is effective without an implementation of modular symbols. Enumerate integral Weierstrass equations of elliptic curves, compute their conductors by local reduction, and retain a candidate whose conductor divides $L$ and whose required good traces agree. A candidate exists by the promise that the observations are elliptic. All retained candidates give the same coefficients, conductor and sign by the preceding proof. If only an upper bound on the conductor is supplied, use for $L$ the least common multiple of all positive integers up to that bound. This is an exact finite input certificate for the analytic function, with rigorous moment enclosures obtained as below.

Put $\alpha=2\pi/\sqrt N$, $F(t)=\sum_{n\ge1}a_n e^{-\alpha nt}$, and $\Lambda(s)=N^{s/2}(2\pi)^{-s}\Gamma(s)L(E,s)$. The functional equation gives
$$
\Lambda(1+z)=\int_1^\infty F(t)\bigl(t^z+\epsilon t^{-z}\bigr)\,dt,\qquad
\Lambda^{(j)}(1)=(1+\epsilon(-1)^j)\sum_{n\ge1}a_n W_j(\alpha n),
$$
where $W_j(x)=\int_1^\infty e^{-xt}(\log t)^j\,dt$. This follows by splitting the Mellin integral and substituting $t\mapsto1/t$ in its lower half, using the Fricke involution. The Fourier series and derivatives converge absolutely after this split. To bound truncation at $B$, use $|a_n|\le d(n)\sqrt n\le2n$ from Hasse and the local recurrences, and
$$
W_j(x)\le\int_1^\infty e^{-xt}(t-1)^j\,dt=\frac{j!e^{-x}}{x^{j+1}}.
$$
The absolute omitted part of the $j$-th derivative is at most
$$
\frac{4j!}{\alpha^{j+1}(B+1)^j}\frac{e^{-\alpha(B+1)}}{1-e^{-\alpha}}.
$$
For every retained term, choose a rational integration cutoff $T$. Bound the part above $T$ by integrating $e^{-xt}(t-1)^j$, whose integral is an exponential times an explicit polynomial. On $[1,T]$ interval Riemann sums for the elementary integrand converge with effective bounds, using rational interval evaluations of $\pi,\sqrt N,\log,\exp$. This gives arbitrary-precision certified moments. An interval excluding zero is a finite nonvanishing certificate. Intervals containing zero alone do not certify vanishing, at any precision. [Dokchitser, *Computing special values of motivic $L$-functions*](https://arxiv.org/abs/math/0207280).

For an elliptic curve over $\mathbb Q$ with an independently certified Mordell–Weil rank at least two and root sign $+1$, Gross–Zagier–Kolyvagin gives exact $\Lambda(1)=0$. Parity gives exact vanishing of all odd derivatives. If a fourth-derivative enclosure excludes zero, the analytic rank is two or four, and is four precisely when the even second moment above vanishes exactly. For the conductor-$234446$ curve these are the familiar two possibilities. The geometry-to-moment theorem gives no additional exact vanishing at this last step. [Stein, *Approximating the Rank*](https://wstein.org/books/bsd/bsd/node8.html), [Kezuka and Zagier, *A Birch–Swinnerton-Dyer dichotomy*](https://people.mpim-bonn.mpg.de/zagier/files/preprints/BSD_Dichotomy.pdf).

## An exact higher-moment certificate for modular degeneracy transfers

There is an elementary positive rank-raising theorem for modular linear combinations of the geometric coefficient stream. It also shows why the true local factors and the newform hypothesis matter.

Let $f(q)=\sum a_nq^n$ be a normalized weight-two newform for $E/\mathbb Q$ of conductor $N$ and sign $\epsilon$. Choose a prime $p\nmid N$, an integer $r\ge0$, and $P(X)=\sum_{i=0}^r c_iX^i$ with integral coefficients and $c_0=1$. Set
$$
g(q)=\sum_{i=0}^r c_i p^i f(q^{p^i}),\qquad M=Np^r.
$$
Each summand is a cusp form of weight two at level $M$ by the degeneracy maps. This can also be seen by pulling back the differentials along the level-degeneracy maps on modular curves. Each Fourier coefficient of $g$ is given exactly by the finite linear operation $\sum_{p^i\mid n}c_ip^i a_{n/p^i}$ on the geometric stream. It is integral, normalized, and agrees with $f$ at every index prime to $p$. Its Mellin functional identity, using normalization at level $M$, is
$$
\Lambda_{g,M}(1+z)=p^{r/2}e^{rz\log(p)/2}P(e^{-z\log(p)})\Lambda_{f,N}(1+z).
$$
Indeed the coefficient operation multiplies the Dirichlet series by $\sum_i c_i p^{i(1-s)}$ in the half-plane of absolute convergence. The identity then holds by analytic continuation. If $X^r P(X^{-1})=\delta P(X)$ with $\delta=\pm1$, the new functional-equation sign is $\delta\epsilon$. The order of vanishing increases by exactly the multiplicity of $1$ as a root of the ordinary integer polynomial $P$. Divisibility by $(X-1)^j$ and failure of the next divisibility are finite exact certificates for this increase, independently of numerical integration.

In particular, for $r=2k$, $k\ge1$, take $P_0(X)=1+X^{2k}$ and $P_k(X)=(1-X)^{2k}$. The two transfers have the same level, sign, normalization and every Fourier coefficient prime to $p$. The respective central factors are $2p^k\cosh(kz\log p)$ and $p^k(2\sinh(z\log p/2))^{2k}$. Their orders differ by $2k$. Taking a rank-two base form and $k=1$ gives exact orders two and four with the same local stream away from a single prime. These functions are oldform combinations, and do not supply new elliptic curves with those orders. At the additional level prime the local generating series is $P(pX)/(1-a_pX+pX^2)$. For either polynomial above this cannot be a bad Euler factor of a rational elliptic curve of conductor equal to the displayed level. A nontrivial linear denominator would force the product of that denominator and $P(pX)$ to have degree at least three, and an additive factor would require equality with the quadratic denominator, whose quadratic coefficient is $p$, incompatible with $p^2$ even when $k=1$. This construction cannot contradict Sturm determination because it discards coefficients at indices divisible by $p$.

## Countermodel using genuine elliptic curves, and a real quadratic rank-four family

Take $E_0=5077\mathrm a1$, the curve $y^2+y=x^3-7x+6$ of exact algebraic and analytic rank three. Its sign is $-1$. For any finite set $S$ of primes, put all conductor primes of $E_0$ in $S$ as well. The Bump–Friedberg–Hoffstein nonvanishing theorem with prescribed split primes produces a positive fundamental discriminant $D$ such that all primes in $S$ split in $\mathbb Q(\sqrt D)$ and the rational twist $E_0^D$ has a simple central zero. The sign condition in their theorem is $\epsilon D<0$, so $D>0$ here. Gross–Zagier–Kolyvagin gives algebraic rank one for this twist. [Buhler–Gross–Zagier, rank three on $5077\mathrm a1$](https://doi.org/10.2307/2007967), [Bump–Friedberg–Hoffstein, theorem on p. 544](https://wstein.org/papers/bib/bump-friedberg-hoffstein-nonvanishing.pdf#page=2).

At every prescribed good prime the two elliptic curves are locally isomorphic because $D$ is locally a square. Their good reductions therefore have the same finite-field groups and identical aggregate shell histograms of the intrinsic marked shear graphs over every extension of those residue fields. The same histogram is obtained from any spread-out Manin graph realization valid at the prime. Their signs agree. Each curve has a rational point of infinite order, and for any such single marker its characteristic-zero marked metric is the same integer line with unit chain steps. Thus finitely many prescribed genuine local chain profiles, the root sign and the entire single-nontorsion-marker chain growth do not determine analytic rank. The conductors differ. The conclusion is about restricted observations, and is compatible with the finite Sturm certificate when the true conductor and all required factors are included.

The same construction rules out a finite adaptive-query procedure for exact analytic rank in this restricted observation model. If it terminates on the rank-three curve after finitely many local queries, place every queried prime in S. The rank-one twist reproduces that entire transcript, even for queries including local reduction type or arbitrarily high residue-field extensions at those primes. A global conductor input or the actual Weierstrass model then changes the information supplied to the procedure.

There are infinitely many distinct choices of these real quadratic fields: after each choice, append one prime ramifying in it to $S$ before applying the theorem again. For every such field $K=\mathbb Q(\sqrt D)$,
$$
\operatorname{ord}_{s=1}L(E_0/K,s)=\operatorname{rank}E_0(K)=4.
$$
The $L$-function factors as $L(E_0,s)L(E_0^D,s)$. The rational Mordell–Weil vector space over $K$ splits under the nontrivial involution into its two eigenspaces, obtained from the two rational curves by the quadratic twist identification and the projections $(1\pm\sigma)/2$. Both ranks therefore add as $3+1$. This gives a classical sufficient construction for exact rank four over real quadratic fields with arbitrary finitely many prescribed split primes. It leaves exact second-derivative vanishing for a rank-four elliptic curve over $\mathbb Q$ unresolved.
