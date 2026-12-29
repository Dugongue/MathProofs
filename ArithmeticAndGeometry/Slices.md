# Exponential separating degree for four matrix slices

**Theorem.** Over every algebraically closed field $K$, for all sufficiently large $r$, some affine line of $4\times r\times r$ tensors meets the border rank $\le r$ and border cactus rank $\le r$ loci in the same finite set of at least $\exp(c r)$ distinct points, with an absolute $c>0$. Every equation of either locus separating any exterior point on that line therefore has degree at least $\exp(c r)$.

This improves the exponent $r^{2/3}$ in *Four matrix slices and a two-thirds exponent for separating degree*. We use spectral curves with the same distribution of slopes at every vertex. The degree of a moving invariant plane bounds the dimension of the family of its possible limits, which in turn bounds the degree.

## 1. Incidence and compression inputs

We use the following facts from *A square-root exponent for four matrix slices*, Sections 1–4. For $k$ a large multiple of $32$ there are $65$ source spaces $V_s$ with fixed inclusions $i_s:V_s\to U$, $\dim U=2k$, and desired dimensions $y_s$, with $y_U=k$. The ordinary $64$ sources have dimensions $k+y_s-k/32$ where $y_s=k/2-1$ for the first nine and $k/2$ for the rest. The special source has dimension $k+1-9k/32$ and desired dimension one.

* There are finitely many choices of subspaces of the desired dimensions satisfying the inclusions. A linear test $(H_1-\theta L_1)$ on the special subspace selects at least $\exp(\Omega(k^2))$ distinct parameters $\theta$ and only finitely many.
* Given the inclusions and central dimension $k$, the prescribed source dimensions follow from equality of the weighted sum of source dimensions to its prescribed value, with weight $1$ on the special source and $b$ on each ordinary source. We use $b=3$ unless the characteristic is three, when we use $5$. Indeed the proof there writes the special dimension as $1+bv$ and uses only $b\ge2$ in the final nonnegative cost inequality.

We also use the three-index moving plane lemma in *Four matrix slices*, Section 1, with the enlargement and shear estimate in *Four matrix slices and a two-thirds exponent for separating degree*, Sections 3 and 5. Start with an ordinary matrix pencil $N+\xi D$ on $V$ with semisimple $D$ and all equal-slope blocks of $N$ zero. Choose a splitting $X\oplus Y$ respecting the slopes. A linear test on $V$, affine in $\theta$, is put in a forbidden one-dimensional first-side slot of new slope. If a constant subspace of $V$ is a graph over $Y$, is invariant under $N,D$ and passes the test, the associated tensor has border rank at most the threshold. Conversely membership in either locus gives a rational invariant plane $W$ for $N+\xi D$ of dimension $\dim Y$ passing the test, with
$$
 e=\deg_{\rm Pl} W\ \le\ 2\dim(W(\infty)\cap X).
 \tag{1}
$$
The degree is that of the map from the projective line to the Grassmannian in its Plücker embedding. The tensor is affine in $\theta$, has four slices, and admits every threshold $r\ge C_0(\dim V+1)$ with matrix sides padded to $r$, for an absolute constant $C_0$.

Indeed, after adjoining the test slot, the lower left block is $D_Y S-S D_X$ by entrywise division on unequal slopes. Adjoin a forbidden first-side copy of $Y$ and a compulsory second-side copy of the enlarged $X$, with fresh slopes, using the invertible identification
$\left(\begin{smallmatrix}S&I\\ I&0\end{smallmatrix}\right)$
and extending the lower left block by the same difference formula. This is independent of $\theta$. The moving plane lemma gives a plane $Z$ formed by adding the compulsory summand to $W$. For $h$ the enlarged side dimension and $T$ the isomorphism from the second side to the first extended by zero, $(I+\xi T)Z$ has Plücker degree at most $h$. At infinity, with $t=1/\xi$, the map on the saturated lattice of $Z$ has $h-q$ elementary divisors of valuation $-1$ for $q=\dim(W(\infty)\cap X)$, since the leading coefficient has rank $h-q$. The remaining valuations are at most one by the inverse $I-t^{-1}T$. Taking the top exterior power gives degree at least $e+h-2q$, since no common finite factor is introduced. This proves (1). The cited graph construction uses only invariance of the graph on the full space, so the splitting can mix different vertices of the same slope.

## 2. Curves with a common grid and common slopes

Take $L$ of order $C\sqrt k$, with $C$ a large absolute constant to be chosen. Require $\Delta=L(L+1)-1$ to be prime to the characteristic when positive. One of three consecutive integers works since the polynomial has at most two roots and has none modulo two. Take $m=4$ unless the characteristic is two, when we take $m=5$.

First use coordinates $f,g$ on the two-dimensional torus and put
$$
 A=f^L g,\qquad B=fg^{L+1}.
$$
Use one curve for each vertex.
$$
 \begin{array}{c|c|c}
 \text{vertex} & \text{equation} & n_s\\ \hline
 \text{special} & A=1 & L+1\\
 \text{ordinary }s & A^b-1+\gamma_s(B-1)=0 & b(L+1)\\
 U & A^{L+2}B=1 & (L+2)^2
 \end{array}
$$
The $\gamma_s$ are distinct scalars avoiding $0,-1$. The curves are distinct and irreducible. For the first and last this follows from primitivity of the exponent pairs $(L,1)$ and $((L+1)^2,2L+3)$. For an ordinary curve, using $A$ as parameter downstairs gives
$$
 B=(1+\gamma_s-A^b)/\gamma_s,\qquad f^\Delta=A^{L+1}/B,\qquad g=A/f^L.
$$
The equation for $1/f$ is Eisenstein at a simple zero of $B$. These formulas describe the whole curve on the torus. All curves avoid the coordinate axes in the affine plane. At $A=B=1$ there are $\Delta$ distinct common points, smooth on each curve, because the monomial map is étale there.

Make the substitution
$$
 \mu=g-f,\qquad
 f=\lambda^m+c\mu^m+d_1\mu+d_2\mu^2,\qquad g=f+\mu
 \tag{2}
$$
with general constants. Each resulting plane curve is irreducible. To see this, $\mu$ has nonzero differential on the normalization of each original curve. On the two monomial curves parameterized by $(t^v,t^{-u})$ this follows from coprimality of $u,v$. On an ordinary curve above $A=0$, $f$ has order $L+1$ and $g$ has order $-1$, by the displayed formulas and $\gcd(L+1,\Delta)=1$, so $\mu$ has a simple pole. Now
$$
 (f-d_1\mu-d_2\mu^2)/\mu^m
$$
has nonzero differential for general $d_1,d_2$, since the consecutive exponents $1-m,2-m$ cannot both vanish in the field. A general fiber over $c$ has a simple point with $\mu$ finite and nonzero. At this point the equation for $\lambda$ in (2) is Eisenstein. The substitution is finite free over the original affine plane by the monic equation for $\lambda$, so generic irreducibility gives an integral curve. Take $c\ne0$. At the common points the right hand side for $\lambda^m$ is nonzero for general constants, including at $\mu=0$ where $f\ne0$. Thus there are $m\Delta$ distinct common smooth points, called the grid.

The degree of each new equation is $d_s=mn_s$, with top form $(\lambda^m+c\mu^m)^{n_s}$. At any point at infinity on the normalization, $\mu$ has a pole and $\lambda/\mu$ tends to one of the $m$ distinct roots $\sigma$ of $\sigma^m=-c$. The pole order of $f$ cannot exceed that of $\mu$. Otherwise $g=f+\mu$ would have the same larger pole order and the highest monomial in the original equation would have a strictly larger pole than all other terms. Consequently
$$
                \lambda-\sigma\mu=O(\mu^{-1}),
$$
in valuation notation, by factoring $\lambda^m+c\mu^m$ and using $m\ge4$.

Set $\xi=\mu-\eta\lambda$ for general $\eta$. This separates the grid points, avoids the directions at infinity, and makes the projection unramified at each marked grid point on each curve by avoiding finitely many tangent directions. On the smooth projective normalization $C_s$ the projection $\pi_s:C_s\to\mathbf P^1_\xi$ is finite of degree $d_s$. At infinity we have
$$
 \lambda=\delta\xi+O(\xi^{-1}),\qquad \delta=\sigma/(1-\eta\sigma).
 \tag{3}
$$

## 3. From the curves to the pencil

For each curve of genus $g_s$ take a general line bundle $\mathcal L_s$ of degree $g_s+d_s-1$. Then $\pi_{s*}\mathcal L_s$ is trivial. Indeed the twist by $-1$ has no sections since a general line bundle of degree $g_s-1$ has none, and the degree of the pushforward is zero by Riemann–Roch. Splitting on the projective line proves the assertion. Multiplication by $\lambda$ now gives a matrix pencil $N_s+\xi D_s$, since the polar divisor is bounded by $\pi_s^*(\infty)$. Its characteristic polynomial is the monic form of the plane equation by the field action at the generic point. The leading matrix is semisimple with the $m$ slopes above, each of multiplicity $n_s$, and its equal-slope blocks in $N_s$ vanish. Indeed over the completed local ring at infinity the bundle splits by points above infinity, and multiplication by $\lambda/\xi$ is scalar $\delta$ modulo $\xi^{-2}$ on each summand by (3). Returning to a constant frame changes the first-order coefficient only by a commutator with the leading matrix, whose diagonal slope blocks are zero. The multiplicities follow from the top form.

We need the left and right eigenvectors for each marked grid point to have nonzero components in every slope. In $H^0(C_s,\mathcal L_s)$ evaluation on any fiber identifies the sections with the fiber sections by triviality of the pushforward. At a grid point $P$ in the fiber divisor $D_P$, the simple eigenline consists of sections vanishing on $D_P-P$, and the left eigenfunctional is evaluation at $P$. Each slope summand at infinity is given by sections supported on that part of the infinity fiber $D_\infty$ under evaluation. For each slope choose one point $Q$ in that part. Generality ensures
$$
 H^0(\mathcal L_s(-D_P+P-Q))=
 H^0(\mathcal L_s(-D_\infty+Q-P))=0
$$
by degree $g_s-1$. These finitely many conditions give the assertion for the right eigenline and for the left functional, respectively, since sections vanishing on $D_\infty-Q$ form a line.

Tensor each pencil with the identity of $V_s$ (with $V_U=U$). Add constant blocks from each source to the center of the form $R_s\otimes i_s$, where $R_s$ has only unequal-slope blocks. Choose $R_s$ so that contraction between the right source eigenline and left central eigenfunctional is nonzero at every grid point. Each requirement avoids a proper hyperplane by the preceding paragraph. The resulting pencil on $V$ is denoted $N+\xi D$. Put the scalar test on the special source using a copy functional nonzero on each marked eigenline.

## 4. The dimension bound for moving planes

Let $p=\sum_s n_s y_s$, summing over all vertices including the center. Consider *all* invariant $mp$-planes $W$ over $K(\xi)$ of Plücker degree $e$, ignoring the test. Their limits $W(\infty)$ are $D$-invariant and have dimension $p$ in each slope. Moreover the family of these limits has dimension at most
$$
                    M_e= A_0(k^2+ke)
 \tag{4}
$$
with an absolute constant $A_0$ independent of $L$ and the field.

Indeed intersect $W$ with the central space and project it onto the sources. The latter space splits by vertex because the characteristic polynomials are pairwise coprime. On each vertex the resulting space is a $z_s$-dimensional subspace over the field $K(C_s)$ acting on $K(C_s)\otimes_K V_s$. The two operations together determine $W$ uniquely. After quotienting by the central intersection two lifts would differ by an intertwiner from the source projection into the central quotient, necessarily zero by coprimality. The characteristic polynomial on $W$ is the product of the vertex polynomials to powers $z_s$. Thus $\sum_s n_s z_s=p$, and passing to the limit for $D+\xi^{-1}N$ proves the assertion about the slopes.

The vertex subspace extends uniquely by saturation to a subbundle $\mathcal E_s\subset\mathcal O_{C_s}\otimes V_s$ with locally free quotient, of degree $-e_s\le0$. Its corresponding saturated bundle downstairs is
$$
             \pi_{s*}(\mathcal L_s\otimes\mathcal E_s)
               \ \subset\ \pi_{s*}\mathcal L_s\otimes V_s.
$$
Indeed it has the correct generic fiber and locally free quotient by finiteness and flatness over a smooth curve. Its degree is $-e_s$ by Riemann–Roch. The saturated bundle of $W$ has degree $-e$. Its central kernel is saturated and its image in the sources is contained with finite colength in the sum of their saturated bundles. Additivity gives
$$
                         \sum_s e_s\le e.
$$

For fixed $z_s,e_s$ the family of vertex subbundles has dimension at most
$$
                z_s(\dim V_s-z_s)+(\dim V_s)e_s.
$$
Indeed it is the space of maps from $C_s$ to the corresponding Grassmannian of degree $e_s$. Infinitesimal deformations are sections of $\mathcal E_s^*\otimes((\mathcal O\otimes V_s)/\mathcal E_s)$, as seen in graph charts. This bundle is globally generated, hence has at most rank plus degree many independent sections by taking a generically independent collection of rank many sections and bounding the torsion quotient by its length. Summing proves (4). To spell out the dimension argument, one can parameterize $W$ by primitive degree-$e$ Plücker coordinates up to scalar. On each rank and degree stratum its relation to the vertex maps is constructible by imposing the generic intersection and projection identities as identities of rational functions, clearing denominators in charts. Equivalently, impose containment of the pushed-forward central bundle in $W$ and containment of its source projection in the given source bundles, with equality of generic ranks. Each tuple determines at most one $W$, and evaluation at infinity is regular. Only finitely many rank and degree lists occur.

The bundle arguments are special cases of spectral correspondence and dimension estimates for spaces of quotients. For background see K. Banerjee and S. Rayan, [A generalized spectral correspondence](https://arxiv.org/abs/2310.02413), and M. Popa and M. Roth, [Stable maps and Quot schemes](https://arxiv.org/abs/math/0012221).

## 5. A uniform bound on the degree

Choose on each slope space $V_\delta$ a general subspace $X_\delta$ of codimension $p$ and a complement $Y_\delta$, and take their direct sums $X,Y$. For a fixed $p$-plane, intersection with $X_\delta$ in dimension at least $q$ costs at least $q^2$ in codimension, by choosing a $q$-plane in the intersection. By (4), for a general choice, each of the slope intersections for every possible limit has dimension at most $\sqrt{M_e}$. We need only finitely many degrees since (1) implies $e\le2\dim V$. The same choice can be transverse to the constant planes formed by repeating an incidence solution in every copy of its vertex, since each has dimension $p$ per slope and there are finitely many solutions.

Apply the compression of Section 1. For any parameter giving membership in either locus, the resulting plane satisfies
$$
                 e\le 2m\sqrt{A_0(k^2+ke)}.
$$
Consequently $e\le A_1 k$ for an absolute $A_1$ independent of $C$. Choose $C$ large enough that $m\Delta>A_1 k$ and that $(L+2)^2$ exceeds the total weighted dimension of the sources with weights $1,b$. Both conditions hold with $L=O(\sqrt k)$.

## 6. Recovering the incidences

The dimension equality gives
$$
  (L+2)^2(z_U-k)=(L+1)\sum_{\text{sources }s}
                          \mathrm{weight}(s)(y_s-z_s).
$$
Coprimality forces $z_U-k$ to be divisible by $L+1$. The strict bound on the source sum forces $z_U=k$, hence the weighted source equality.

Choose a nonzero Plücker coordinate with as many source rows as the generic projection rank. It is nonzero at some grid value of $\xi$ since its degree is at most $e<m\Delta$. Thus projection and central intersection specialize there with unchanged ranks. The splitting of the projection by vertices persists by the coordinate idempotents, and the characteristic polynomial on each projected part and the central intersection specializes to the corresponding vertex polynomial raised to $z_s$. At the common eigenvalue $\lambda$ the copy eigenvalue is simple, so each of these eigenspaces is the copy eigenline tensored with a subspace $Z_s\subset V_s$ of dimension $z_s$.

Lift to the specialized plane any projected eigenvector supported on a single source, and apply the full pencil minus $\lambda I$. The result lies in the central intersection. Contract with the central left eigenfunctional on copy indices. This sends the intersection into $Z_U$ by the simple eigenvalue decomposition, kills the contribution from the lift's central component, and gives the source inclusion times a nonzero scalar by the choice of $R_s$. Therefore $i_s Z_s\subset Z_U$ for each source. The test descends to the special $Z_s$ by the nonzero copy functional. The incidence input now forces every prescribed dimension and gives a solution.

Conversely each solution gives the constant plane of repeated subspaces, invariant under both $N$ and $D$ and satisfying the test. It is a graph over $Y$ by the simultaneous choice of complements. Thus it gives border rank membership, and hence border cactus rank membership as well.

The tensor family is affine in $\theta$ and nonconstant because the admissible parameter set is finite and nonempty. Its ordinary dimension is
$$
               \dim V=\sum_s mn_s\dim V_s=O(k^2).
$$
For any sufficiently large $r$ take $k$ a sufficiently small constant times $\sqrt r$, rounded down to a multiple of $32$, and pad to threshold $r$. The incidence count gives $\exp(\Omega(k^2))=\exp(\Omega(r))$ distinct points. Restriction to the line proves the separating-degree assertion by the univariate root bound. $\square$
