# Conditioning on a conductor ratio in a product of Shimura curves

We study [ProofAtlas v36, rank 160](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) for compact rational quaternionic Shimura curves of maximal order level. A useful case involves several CM fields, each of which may occur in more than one coordinate. The same prime may divide every order discriminant. We give a criterion in which the relevant conductor ratio is calculated **only within the same field**. The full range of ratios uses two stated analytic hypotheses. We also prove unconditional bounds in two ranges.

Let $x$ on a fixed such curve $Y$ have imaginary quadratic field $K$, absolute field discriminant $D$, conductor $f$ and absolute order discriminant $\Delta=Df^2$. Let $y$ be any finite tuple of other CM points on possibly different such curves. Let $r$ count the distinct fields including $K$. Let $(X,Z)$ be uniform on the Galois orbit of $(x,y)$ over $\mathbb Q$. Put
$$
 g=\gcd(f,\operatorname{lcm}_{z\in y,\ K_z=K} f_z),\qquad
 T=f/g,\qquad J(t)=(2r)^{\omega(t)+3}
$$
with the empty lcm equal to one. Fix a finite sum $\phi$ of joint Hecke and Laplace eigenfunctions on $Y$, of mean zero for probability area.

**Theorem.** Suppose temperedness and central Lindelöf hold for unitary cuspidal representations over $\mathbb Q$ of degree at most four. Then
$$
 \big\|\mathbb E[\phi(X)\mid Z]\big\|_2
 \ll_{Y,\phi,\varepsilon} J(T)^{1/2} T^{-1/2+\varepsilon}.
\tag{1}
$$
The hypotheses here are the stronger inputs in [Local operator bounds](../LocalOperatorBounds/LocalOperators.md) and [the weighted disc criterion](../WeightedDiscCriterion/Subconvexity.md). We do not prove these hypotheses here.

Unconditionally there are constants $\beta,\delta>0$, independent of the points and of $\phi$, such that for **every** divisor $t\mid T$,
$$
\begin{aligned}
 \big\|\mathbb E[\phi(X)\mid Z]\big\|_2
 &\ll_{Y,\phi,\varepsilon} J(t)^{1/2} t^{-25/64+\varepsilon}
 &&(t\le\Delta^\beta),\\
 \big\|\mathbb E[\phi(X)\mid Z]\big\|_2
 &\ll_{Y,\phi,\varepsilon} J(t)^{1/2} t^{-1/2}\Delta^{1/4-\delta+\varepsilon}
 &&(\text{all }t).
\end{aligned}
\tag{2}
$$

For example fix the number of coordinates. At every step, order the coordinates **within each field** in such a way that (using only later entries as observations) each ratio except the last in that field tends to infinity. Suppose the last coordinate in each field has order discriminant tending to infinity. Under the hypotheses of (1) the joint orbits equidistribute. This conclusion holds unconditionally if every required ratio has a divisor tending to infinity bounded by $\Delta^\beta$ for its own coordinate. The ordering and partition can vary, with all required growth conditions understood uniformly. In particular, distinct fields can each occur along an increasing chain of products of the very same primes, and conductors may be squarefree.

Indeed $J(t)=t^{o(1)}$ for bounded $r$. The estimates allow an arbitrary bounded test of all remaining coordinates by Cauchy–Schwarz. Remove the coordinates other than the last in each field successively, then apply the unconditional distinct-field result of [Independent CM coordinates for arbitrary quadratic orders](../CMArbitraryOrders/AllOrders.md). Uniform approximation by spectral sums and density of sums of product tests finish the assertion. This does not treat arbitrary repeated equal conductors.

## 1. Available averaging subgroups

Write $A=\operatorname{Pic}(\mathcal O_f)$ for the ring class group. Use an adelic presentation $[T_K]w$ of the CM packet, with $T_K=K^\times/\mathbb Q^\times$ denoting the algebraic torus in the projective quaternion group $G$, and brackets denoting rational points modulo which adelic points are taken on the left. Haar probability projects to the uniform packet law. By CM reciprocity the first marginal over $\mathbb Q$ is a mixture of at most two such packet laws. See [Blomer, Brumley and Khayutin, §§3 and 7](https://arxiv.org/abs/2212.06280).

Choose $t\mid T$. For $p^n\parallel t$, let $b=v_p(f)$, $a=b-n$, and $R_j=\mathbb Z_p+p^j\mathcal O_{K,p}$. Define
$$
 U=\prod_{p^n\parallel t} R_a^\times/R_b^\times,\quad
 V=U^{2^\ell},\qquad \ell=1+\lfloor\log_2 r\rfloor.
$$
The image $H$ of $V$ in $A$ can act on $x$ while fixing all observations. Indeed the units already fix observations of field $K$ because $a\ge v_p(g)$, with $v_p(g)<b$ at the indicated primes. To fix the remaining fields, take one ring class extension for each field at the lcm of its conductors, including $x$. Over the compositum of the quadratic fields, the Galois group of the full compositum is a subgroup of the product of the ring class groups, stable under their distinct conjugation signs. Its first projection contains all squares by lifting over $K$ and squaring. On this subgroup in additive notation, apply successively $1+h$ for elements $h$ of the multiquadratic group fixing $K$. Each doubles the first coordinate. With $s>0$ surviving rival coordinates, a uniform $h$ leaves $s/2$ in expectation and the identity leaves all, so some choice leaves strictly fewer than $s/2$. Thus the new count including the first coordinate is at most $\lfloor(s+1)/2\rfloor$. At most $\ell-1$ steps suffice. Apply the result to the local units viewed at the lcm conductor, before mapping to $A$.

We have the uniform bounds
$$
 |U|\gg_\varepsilon t^{1-\varepsilon},\quad
 [U:V]\le J(t),\quad |H|\ge |V|/6.
\tag{3}
$$
The local order is $p^n$ if $a>0$, and $p^{n-1}(p-\chi_K(p))$ if $a=0$. This follows by taking units modulo $p^b$ and quotienting by scalar units. Successive positive depths have quotients of order $p$, and the first quotient is cyclic of order $p-1$ or $p+1$ in the split or inert cases and of order $p$ in the ramified case. Thus the rank modulo squares at odd $p$ is at most one. At two, down to depth two the index is at most six, and below it the logarithm identifies the quotient modulo scalar units with a finite cyclic quotient of $4\mathcal O_{K,2}/4\mathbb Z_2$. This gives rank at most three there. Each successive squaring quotient is an image of the first. Finally in the finite idele description the kernel on $U$ is accounted for by global units of $K$. A principal factor equal to local units everywhere must itself be a unit. These facts give (3).

Let $P$ be averaging over $H$ on the first packet. Uniform orbit measure is invariant under the lifts above, which fix $Z$. Conditional expectation therefore has $L^2$ norm at most the largest $\|P\phi\|_2$ on a first packet. Parseval bounds this by the square root of $[A:H]$ times the largest packet Fourier coefficient. By (3) and the ring class number formula, $[A:H]\ll_\varepsilon J(t)t^{-1}\Delta^{1/2+\varepsilon}$. By the uniform coefficient estimate of [Independent CM coordinates for arbitrary quadratic orders](../CMArbitraryOrders/AllOrders.md), equation (5),
$$
 \|P\phi\|_2\ll_{Y,\phi,\varepsilon} J(t)^{1/2}t^{-1/2}\Delta^{1/4-\delta+\varepsilon}.
\tag{4}
$$
Here $\delta>0$ unconditionally and $\delta=1/4$ under the hypotheses of (1). This proves the second part of (2), and proves (1) when $T\ge\Delta^\beta$ for any fixed $\beta>0$ by reducing $\varepsilon$ in (4).

## 2. A packet estimate on a varying finite cover

The small ratios require a different estimate. Write $K_0$ for the fixed maximal compact at the finite places, and $m$ for adelic probability on $[G]$. Let $q\in G(\mathbb A_{\rm fin})$ be trivial at division primes. At split-algebra primes put
$$
 d_p=\operatorname{dist}(o_p,q_po_p),\qquad N=\prod p^{d_p},
$$
where $o_p$ is the vertex fixed by $K_{0,p}$ on the lattice tree. For $F_q(z)=\overline{\phi(z)}\phi(zq)$ we claim
$$
 \int_{[T_K]} F_q(sw)\,ds
   =m(F_q)+O_{Y,\phi}\big(N^A\Delta^{-\eta}\big)
\tag{5}
$$
for fixed $A,\eta>0$, unconditionally. The constants work for all orientations of the packet. It is essential that this estimate allows the primes in $N$ also to divide $f$.

The finite level $J=K_0\cap qK_0q^{-1}$ is locally conjugate under $K_0$ to the usual $\Gamma_0$ level of exponent $d_p$, by the elementary divisors of the two lattices. Put $L_p=[K_{0,p}:J_p]$. Then $L_p=(p+1)p^{d_p-1}$ if $d_p>0$ and $1$ otherwise. In particular $\prod L_p\le N^2$. This level still admits only constants among norm characters because its reduced norms contain every finite integral unit. At infinity use the rotation-fixed vectors. The quotient is compact. Consider a probability-normalized joint spectral basis from pure tensors. For a nonconstant member $u$ with Laplace eigenvalue $\lambda$ write $\pi$ for its cuspidal Jacquet–Langlands transfer. Its finite conductor divides $d_B N$, where $d_B$ is the reduced quaternion discriminant.

We detail the local estimate in Waldspurger's toric formula. Use [Waldspurger, Proposition 7, in the normalization of Blomer, Brumley and Khayutin, (10.1)](https://arxiv.org/abs/2212.06280). The latter use maximal orders in Lemma 10.3. Here take $S$ to contain infinity and all primes dividing $D f d_B N$, retaining **all** the local integrals at these primes. With $W(u)=\int_{[T_K]}u(sw)\,ds$ this gives
$$
 |W(u)|^2
 \ll_{Y,\varepsilon}
 (N(1+\lambda))^{A_0}\Delta^\varepsilon
 |L(1/2,\pi)L(1/2,\pi\otimes\chi_K)|
 \prod_{p\in S,\ p<\infty} |I_p|,
\tag{6}
$$
where
$$
 I_p=\int_{K_p^\times/\mathbb Q_p^\times}
 \frac{\langle\pi^B_p(w_p^{-1}s w_p)u_p,u_p\rangle}{\|u_p\|^2}\,ds,
 \qquad K_p=K\otimes\mathbb Q_p.
$$
Here $\pi^B$ denotes the quaternionic representation. For (6), the real torus is conjugated to the compact rotation group, so the real period factor is bounded. The two inverse quadratic $L$-values at one cost $O_\varepsilon(D^\varepsilon)$ by Siegel. The inverse adjoint value at one is polynomially bounded by Hoffstein–Lockhart with the Goldfeld–Hoffstein–Lieman appendix. Restoring the omitted finite Euler factors costs at most a fixed constant per prime by the bounds toward Ramanujan. These and the normalization constants exponential in $|S|$ are absorbed by enlarging $A_0$ and using $\Delta^\varepsilon$. The local measures give the maximal-order unit quotient volume $p^{-v_p(D)/2}$, independently of the order of the point. At division primes the entire torus has at most twice that volume, which suffices since $p\nmid f$ there.

At split-algebra primes a unit $J_p$-fixed vector has normalized coefficient at a displacement $d$ bounded by
$$
 C_\xi L_p\,p^{-d(1/2-\theta-\xi)},
 \qquad \theta=7/64,\quad 0<\xi<1/2-\theta .
\tag{7}
$$
Indeed its maximal-compact span has dimension at most $L_p$. Use [Venkatesh, equation (9.1)](https://arxiv.org/abs/math/0506224), with Cartan element $\operatorname{diag}(p^{-d},1)$ and [the bound toward Ramanujan](https://arxiv.org/abs/1003.0559). Under temperedness one can use $\theta=0$ in (7).

Here the displacement of $w_p^{-1}s w_p$ is measured at $o_p$, or equivalently that of $s$ at the depth-$b$ vertex $w_po_p$ for $b=v_p(f)$. We record the distances. Up to a torus multiplier the vertex is $R_b$. Indeed a lattice becomes a sublattice of the maximal order containing a unit after scaling its maximal-order saturation to the unit ideal. Divide by the unit and use that $\mathcal O_{K,p}/\mathbb Z_p$ has rank one. In the split case two proper submodules cannot cover the lattice. The multiplier order determines the depth. The chain $R_0,\ldots,R_b$ is a geodesic, by successive index $p$ and cyclic total quotient. For $s\in R_j^\times\setminus R_{j+1}^\times$ with $j<b$, the paths to $R_b$ and $sR_b$ agree exactly to depth $j$, so the distance is $2(b-j)$. For $s\in R_b^\times$ it is zero.

Modulo rational scalars the other torus elements are as follows. There are none in the inert case. At a ramified prime a uniformizer times the units interchanges the two adjacent maximal-order ideal vertices. At a split prime an element of nonzero valuation difference $k$ shifts the line of such vertices by $|k|$. The path from $R_b$ to $R_0$ meets the set of maximal-order ideal vertices only at $R_0$, so the additional distances are $2b+1$ and $2b+|k|$ respectively. Each such coset has the maximal-order unit volume.

The unit quotient of $R_j^\times$ has volume $\ll p^{-j-v_p(D)/2}$. Summing (7) over the shells and the geometric tails yields
$$
 |I_p|\ll_\xi L_p(b+1)p^{-v_p(D)/2}p^{-b(1-2\theta-2\xi)}.
\tag{8}
$$
In (6), [Michel–Venkatesh, Theorem 1.1](https://arxiv.org/abs/0903.3591) bounds the product of central values by
$$
 (N(1+\lambda))^{A_1}D^{1/2-2\delta_1}
$$
up to a fixed constant, for some $\delta_1>0$, since the twisted finite conductor divides $d_B N D^2$. Thus (8) and (6) imply
$$
 |W(u)|\ll_Y (N(1+\lambda))^{A_2}\Delta^{-\eta}
$$
for some $\eta>0$. Indeed before absorbing divisor factors and small powers the savings in the absolute period are $D^{-\delta_1} f^{-1/2+\theta+\xi}$. Choose $\xi$ and then $\varepsilon$ small enough.

To sum over the basis, all fixed powers of the archimedean Laplacian applied to $F_q$ are bounded in probability $L^2$ independently of $q$. This follows by the product rule and commutation of finite translations with archimedean derivatives, bounded on the fixed compact frame quotient for $\phi$. The count up to eigenvalue $R$ is $O_Y(N^2(1+R))$. For instance, first intersect with a fixed torsion-free subgroup so the resulting cover is a surface. Cut the fixed base surface into finitely many simply connected polygons and use Neumann bracketing on the lifts. There are $O_Y(N^2)$ copies and each has count $O_Y(1+R)$ by the fixed-domain Weyl bound. The original spectrum embeds by pullback. Repeated integration by parts against the smooth test now gives (5) after enlarging $A$. At each fixed level, termwise restriction follows by smooth spectral convergence.

## 3. The second moment at small ratios

It suffices by linearity to take a single nonconstant joint eigenfunction. For $h\in V$ choose a representative $\widetilde h$ supported on $p\mid t$ in the local units. Set $q_h=w^{-1}\widetilde h w$ with trivial real component. Idempotence and self-adjointness of subgroup averaging give the exact identity
$$
 \|P\phi\|_2^2=\mathbb E_{h\in V}\int_{[T_K]}
        \overline{\phi(sw)}\phi(sw q_h)\,ds .
\tag{9}
$$
The integrand averaged on the torus is independent of the choice of lifts since changing a representative changes $q_h$ on the right by an element of $K_0$. The local displacements satisfy $d_p\le 2n$ for $p^n\parallel t$, by the common path to depth $a=b-n$. Hence $N\le t^2$.

For the main term in (5) we can use the fixed eigenfunction's spherical coefficients, so $L_p=1$ in (7). On $R_a^\times/R_b^\times$ the chance of fixing the vertex of depth $a+j$ is $\ll p^{-j}$ for $0\le j\le n$. Thus the average absolute coefficient at $p$ is
$$
 \ll_\xi \sum_{j=0}^n p^{-j}p^{-2(n-j)(1/2-\theta-\xi)}
 \le C_\xi(n+1)p^{-n(1-2\theta-2\xi)} .
$$
The global coefficient factors since the vector is spherical at all the indicated finite places. Multiplying these bounds first for uniform $U$ and then paying $[U:V]$ for restriction of a nonnegative average to $V$ proves
$$
 \mathbb E_{h\in V}|m(F_{q_h})|
 \ll_{Y,\phi,\varepsilon} J(t)t^{-1+2\theta+\varepsilon}.
$$
Here $\xi$ can be arbitrarily small independently of the fixed choice used to obtain (5).

Insert (5) into (9). For any fixed $0<\beta<\eta/(2A+1)$ the error $O(t^{2A}\Delta^{-\eta})$ is $O(t^{-1})$ whenever $t\le\Delta^\beta$. Taking square roots proves the small-ratio part of (2). With $\theta=0$ in the main term it proves (1) for small $T$ as well. The large-ratio argument (4) completes the proof.

