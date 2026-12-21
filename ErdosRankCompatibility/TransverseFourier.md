# One measure and all line projections of a random configuration space

Consider
$$
 E=[0,1]\setminus\bigcup_j (Z_j,Z_j+\ell_j)
$$
with independent uniform starts on $[0,1]$ and deterministic lengths $0<\ell_j<1$ summing to less than one. For $k\ge d\ge2$, let $z_i(y)=b_i+v_i\cdot y$, $1\le i\le k$, be affine functions in $\mathbb R^d$ with nonzero $v_i$ spanning $\mathbb R^d$. Write $V_J=\operatorname{span}\{v_i:i\in J\}$ and $r(J)=\dim V_J$. Let $Q$ be a closed bounded cube containing a positive-volume set on which the $z_i$ are pairwise distinct points of $E$.

Let $A_i\subset[-1,1]$ be nonempty compact sets of upper box dimension zero. Use the costs
$$
 L_K(n)=\frac1{\log2}\sum_{\ell_j\ge2^{-n}}|K+[0,\ell_j]|,
       \qquad\lambda(K)=\limsup_n L_K(n)/n .
$$
Suppose $0<u_i\le1$ satisfy
$$
       \sum_{i\in J}\lambda(u_i A_i)<r(J)
           \qquad (\varnothing\ne J\subseteq [k]). \tag{1}
$$
Let $\mathcal H$ be the union of the proper spans $V_J$.

**Theorem.** Almost surely, simultaneously for all these data, for every sufficiently small choice of $|t_i|$ put $K_i=t_i A_i$ and
$$
 s(J)=r(J)-\sum_{i\in J}\lambda(K_i),\quad
 s=s([k]),\qquad s_\theta=\min_{J: \theta\in V_J}s(J)
$$
for a unit direction $\theta$. The set
$$
   Y=\{y\in Q:z_i(y)\in[0,1],\
              z_i(y)+K_i\subset E\ \text{for every }i\}
$$
supports a probability $\mu$ satisfying, for every $\epsilon,c>0$,
$$
 |\widehat\mu(\xi)|\le C_{\epsilon,c}(1+|\xi|)^{-s/2+\epsilon}
             \qquad\big(\operatorname{dist}(\xi,\mathcal H)\ge c|\xi|\big).
 \tag{2}
$$
In particular every projection onto a line in a direction outside $\mathcal H$ has Fourier dimension at least $\min(1,s)$. If $s>1$ all those projected probabilities have $L^2$ densities. If $s>2$ they have continuous densities and all the images have interior. The same measure works for every such direction.

More generally **every** unit direction, including directions in $\mathcal H$, satisfies
$$
        |\widehat\mu(R\theta)|
             \le C_{\epsilon,\theta}(1+|R|)^{-s_\theta/2+\epsilon}.
$$
The proof gives a uniform bound in terms of distances from all the spans.

If all $L_{K_i}(n)/n$ have limits and the compact sets $z_i(y)+K_i$ are pairwise disjoint at each $y\in Y$, every line projection is a Salem set with the exact dimension
$$
    \dim_F\{\theta\cdot y:y\in Y\}
     =\dim_H\{\theta\cdot y:y\in Y\}=\min(1,s_\theta).
$$
Thus a low-dimensional observed coordinate can obstruct the Fourier dimension of the whole parameter set while other projections recover larger exponents. Compare [Fourier dimension from the smallest rank surplus](RankFourier.md) and the projection profiles of [Mixed depths](MixedDepths.md). The extra ingredient is to choose for each new deletion a whole sublist containing its label with minimum rank minus cost, then estimate the Fourier integral on the remaining directions.

For example take $z_i(x,t)=x+c_i t$ with distinct real $c_i$ and $Q$ as above. The vertical frequency direction is always transverse. When all rates are below one and sum to less than two, the set of scales $t$ of such simultaneous configurations supports a probability with power exponent arbitrarily close to $(2-\sum_i\lambda(K_i))/2$.

## 1. Smooth deletion and separate factors

Choose a closed rational subcube in the interior of $Q$ on which the ranges of the $z_i$ lie in pairwise disjoint compact intervals $I_i\subset(0,1)$ with positive distances between them. We can require positive initial volume for the constraints $z_i\in E$ inside this subcube. Indeed the endpoints of $[0,1]$, coincidences and the cube boundary give null exceptions, and countably many such cubes cover the remaining eligible points. Use a fixed smooth nonnegative bump $\psi$ supported in the subcube and positive in its interior. We can and do use countably many choices of cubes, bumps and intervals, with rational interval endpoints. Work with a small fixed bound on the sizes of the patterns around zero so the enlarged intervals still have these separation properties.

Use the rounded grids and level order of Section 1 of [Rank Fourier](RankFourier.md), starting at a sufficiently large $N$. To recall, holes in level $l$ have $2^{-l}\le\ell_j<2^{1-l}$, the mesh is $\delta_l=2^{-l}/l^2$ and $K_{i,l}$ consists of rounded points at Hausdorff distance at most $\delta_l$ from $K_i$. Write $m_n$ for the largest size among the grids through level $n$. We take one grid point per occupied cell, so $m_n\le2^{o(n)}$ uniformly over contractions with $|t_i|\le u_i$ by zero upper box dimension. Indeed $m_n\le C n^2\max_i N(u_iA_i,2^{-n})$, where $N$ with arguments denotes a covering number. The grids are nonempty and satisfy the bound $2^{l/4}$ on their sizes for large $N$.

For a hole $j$ in level $l$ convolve the indicator of
$$
          \bigcup_{a\in K_{i,l}}(-a-2\delta_l,\ell_j-a+2\delta_l)
$$
with a smooth nonnegative probability kernel supported on $[-\delta_l/2,\delta_l/2]$, obtained by scaling a fixed kernel. Call the result $B_{i,j}$. Its integral is
$$
                       w_{i,j}=W(K_{i,l},\ell_j+4\delta_l),
 \qquad W(K,r)=|K+[0,r]|.
$$
It equals one on the closed intervals with margin $\delta_l$ in place of $2\delta_l$. In particular positivity of $1-B_{i,j}(s-Z_j)$ ensures $s+K_i$ avoids the hole. On $s\in I_i$ the expectation of $B_{i,j}(s-Z_j)$ is exactly $w_{i,j}$. Moreover the possible starts leading to nonzero values are disjoint for distinct probes anywhere in their respective intervals.

At the initial level choose a smooth mask $D_N$ between zero and one on the line, supported in $[0,1]$ with distance at least $2^{-3N}$ from both endpoints and every earlier hole, and equal to one when inside with all those distances at least $3\cdot2^{-3N}$. One can smooth the indicator of the set with margin $2\cdot2^{-3N}$ at half this scale. Use open deletions and retain the inner margin endpoints. For $|t_i|\le2^{-3N}$ these initial restrictions suffice for the earlier holes. There are at most $2^N$ of them. Thus
$$
            \int \psi(y)\prod_i D_N(z_i(y))\,dy
              \longrightarrow \int\psi(y)\prod_i 1_E(z_i(y))\,dy>0
$$
by continuity from above for the earlier tests and the vanishing extra lengths of the margins, using the bounded slice volumes of the fixed cube.

Through any partial history write
$$
 \begin{aligned}
 U_i(s)&=D_N(s)\prod_{j\text{ tested}}(1-B_{i,j}(s-Z_j)),\\
 C_L&=\prod_{j\text{ tested}}\left(1-\sum_{i\in L}w_{i,j}\right)^{-1},\qquad
 a_i=\frac1{\log2}\sum_{j\text{ tested}} w_{i,j}.
 \end{aligned}
$$
Only labels in the sublist $L$ are used in its process. Start the products with holes in level $N$. The density for the full process is
$$
                    C_{[k]}\,\psi(y)\prod_i U_i(z_i(y)).
$$
Its integrals against bounded tests are martingales for fixed grids and geometry, since on the support of the bump at most one failure factor is nonzero at a step. More precisely the product of the factors $1-B_{i,j}$ is $1-\sum_i B_{i,j}$. The same applies to every sublist and to integrals on fixed affine slices of the bump, using the corresponding $C_L$.

For any partial history in level $n$ we have
$$
 C_L\asymp_k 2^{\sum_{i\in L}a_i},
       \qquad a_i\le L_{K_i}(n)+O(1).
 \tag{3}
$$
For the first assertion use $w_{i,j}\le 3 m_l 2^{-l}$ and the bounded square sum over levels from the grid size restriction. For the second, the neighborhood comparison of Section 3 of [Rank Fourier](RankFourier.md) gives relative error $O(l^{-2})$, summable against the increments of $L_{K_i}$ since $L_{K_i}(l)\le L_{u_iA_i}(l)=O(l)$. These estimates are uniform in $N$ and the allowed scales.

## 2. Slicing and auxiliary mass bounds

Use constants $\lambda_i'>\lambda(K_i)$ satisfying (1) in place of the rates. Initially take them strictly above $\lambda(u_i A_i)$ too. These choices are possible by the strict inequalities on finitely many sublists. We consider also slices of the parameter space obtained by fixing the values of some observations. Identify the resulting affine space with a Euclidean space in orthonormal coordinates, with origin nearest zero. We work only on slices hitting the fixed cube. On any slice used with remaining label list $L$, let $r_L$ denote the ranks of the projected vectors and require
$$
   s_L(J)=r_L(J)-\sum_{i\in J}\lambda_i'>0
                     \quad(\varnothing\ne J\subseteq L).
$$
The remaining vectors span the slice direction space. Only finitely many projected vector lists occur up to isometry. Their offsets are bounded over all the slices.

For $B\subseteq L$ nonempty fix the complementary coordinates to the span of the vectors in $B$, so the variables $u$ along this span determine the $B$-observations, denoted $z_i^B(u)$. Work on a bounded rational cube containing the projection of the bump support in these coordinates. On this cube put
$$
        f_B(u)=C_B\prod_{i\in B} U_i(z_i^B(u))\,1_{I_i}(z_i^B(u)).
$$
For any partial history in level $n$, whenever the completed costs through each level $l$ from $N$ through $n$ satisfy $a_i\le\lambda_i'l$, we have
$$
 \begin{aligned}
   \int f_B &\le C(nm_n)^{C'},\\
   \int_{\{z_i^B(u)\in U\}} f_B(u)\,du
       &\le C(nm_n)^{C'}2^{-n\min_{i\in J\subseteq B}s_L(J)}
           \qquad (i\in B,\ |U|\le3m_n2^{-n}).
 \end{aligned} \tag{4}
$$
These bounds hold on the common probability-one event of [Rank Fourier](RankFourier.md), with sufficiently large $N$ uniform over the slice offsets.

Indeed use that note’s auxiliary zero-margin process with no initial tests on the indicated cube and sublist. Take $h=1$ in its margin definition. Wherever $f_B>0$ the auxiliary process passes since the smoothed failure masks equal one on the original intervals. All start sets for active probes are disjoint and internal to $[0,1]$ there. The auxiliary normalizing product is comparable to $C_B$, by (3) and the summable cost differences from changing the margins. Thus $f_B$ is bounded by a constant times the auxiliary density. The costs used to upper bound that process have margin $\delta_l$, hence are bounded by the smooth charges here.

In the maximum defining $\Delta(n)$ in Section 2 of that note, at arbitrary cutoffs $d_j\le n$ the sum of costs is bounded by $\sum_j\lambda_j'd_j$. The latter is the sum over levels of the weights of the active labels at those cutoffs. By strict positivity of $s_L$ this is at most the corresponding rank sum, proving $\Delta(n)=0$. If $d_i=n$, every level has an active set containing $i$, so the difference of costs minus ranks is at most $-n\min_{i\in J\subseteq B}s_L(J)$. Equations (5)–(7) there give precisely (4).

These estimates also hold, possibly with larger constants, if $a_i\le\lambda_i'l+O(1)$ instead, provided the auxiliary string satisfies its size restrictions and its per-probe costs through every level $l$ are at most $l$. The errors add a bounded constant to both rank comparisons. The latter restrictions and all geometry thresholds can be fixed with the original upper rates before decreasing to sharper rates, since there are only finitely many possible sublists and projections up to isometry.

We also need a deterministic smoothness bound on a probability-one event. The local endpoint counts in Section 4 of [Rank Fourier](RankFourier.md) say that at all sufficiently large $n$ there are at most $n^2$ starts through level $n$ in every interval of length $10\cdot 2^{-n}$ in any fixed bounded region, and likewise for right endpoints. At a particular point, through a partial history of level $n$, only $O(n^3m_n)$ of the smoothed passing factors per row can have nonzero derivatives. Indeed for each level $l\le n$, grid point and side the possible starts for a change lie within $\delta_l$ of a fixed offset of the point. Use the count at **level $l$**, increasing $N$ to ensure the counts. The same estimate applies at every point and for every grid string. For actual rounded patterns with $m_n=2^{o(n)}$, by differentiating the products, derivatives of order $b$ of the factors $U_i$ are therefore bounded by $C_{b,N}2^{bn+o(n)}$. Each derivative on one smoothed factor costs at most $C_b(n^2 2^n)^b$ at order $b$ by the scaled kernel, and the remaining factors have modulus at most one.

## 3. Simultaneous Fourier concentration on slices

For an affine isometric embedding $T: \mathbb R^m\to\mathbb R^d$, $1\le m\le d$, and a sublist $L$, consider martingale values
$$
 \Phi(\xi)=C_L\int_{\mathbb R^m}
       e^{-2\pi i\xi\cdot y}\psi(Ty)\prod_{i\in L} U_i(z_i(Ty))\,dy .
 \tag{5}
$$
Bound the coefficients of $T,z_i$ by fixed integers. Require the original cube images to lie in the chosen $I_i$. In view of the support of $\psi$, disjointness of possible starts applies throughout. All integrations can be taken over one bounded ball.

Here is a pathwise form of the concentration estimate needed below. At level $n$ let $G$ be a bound for the largest possible absolute increment at any step up to a given partial history, with each maximum over all proposed next starts on the actual preceding history. Let $V$ bound the sum of corresponding conditional expected squared absolute increments. Restrict to strings with $a_i\le n$ through the completed level and grids with sizes at most $2^{l/4}$ at every level $l$. Fix an integer $P\ge1$. Almost surely at all sufficiently large $n$, whenever $|\xi|\le2^{Pn}$ and $G,V$ are powers of two between $2^{-Pn}$ and $2^{Pn}$, the change from the start of the level is bounded by
$$
                     C n^5m_n^2(G+\sqrt V). \tag{6}
$$
This holds for every partial history on the realized path, simultaneously over the indicated embeddings, geometries, grids, sublists and starting levels, and for each fixed set of bounds. Here and below the estimates are uniform within the fixed bounds even though the threshold level may depend on them.

Indeed stop before violating the bounds on increments or cumulative conditional variance, allowing twice each bound for mesh approximation. They are predictable by integrating over a fresh start or taking a supremum on a compact interval, with continuous integrands. The exponential martingale inequality in Section 1 of [Rank Fourier](RankFourier.md) gives tail at most $4\exp(-c n^5m_n^2)$ for half the displayed threshold. Meshes of spacing $2^{-An}$ for fixed sufficiently large $A$ suffice for the frequency, maps and embedding. The Lipschitz constants for all these parameters of (5), possible increments and conditional second moments are at most $2^{O(n)}$ by (3), bounded support and the first derivative bound of each individual factor, summing crudely over at most $2^n$ holes. This deterministic estimate needs no local counts. For the initial mask the bound follows by its smoothing radius. Use mesh representatives in the admissible parameter sets. The mesh errors including cumulative variances are thus negligible compared to $2^{-Pn}$. The number of strings with $m_n=m'$ is at most $\exp(C n^2 m')$ as in Section 1 of [Rank Fourier](RankFourier.md), by listing grid points. The union bound including nets, at most $2^n$ partial sums and all dyadic bounds is summable. Take the common event over countably many parameter bounds, integer $P$ and preliminary rational choices.

Only affine embeddings of the slices described above are needed in (5). Their coordinates can be chosen using one fixed orthonormal frame for each projected vector list, so the bounds of Section 2 apply uniformly.

## 4. Choosing the sublist for each increment

For every possible remaining list $L$ satisfying the strict inequalities of Section 2 and every $i\in L$, choose an inclusion-maximal set $B\subseteq L$ minimizing $s_L(B)$ subject to $i\in B$. Write $\rho_i=s_L(B)>0$ for this choice of list and label. On fixing all observations of $B$, the residual list $L'=L\setminus B$ is admissible on its smaller slice. Indeed for every nonempty $J\subseteq L'$,
$$
             s_{L'}(J)=s_L(B\cup J)-s_L(B)>0
$$
by maximality. This uses orthogonal projection of the remaining vectors onto the complement of the span of $B$. In particular no zero vector remains. If the dimension falls to zero the list is empty.

For a proposed start in step $j$, denote by $I_i^*$ the Fourier integral removed by $B_{i,j}$ in (5), including the new normalizing factor. Split coordinates into $u$ in the span of $B$ and the orthogonal coordinates. Let $D_i$ bound the absolute value of the Fourier transform in (5) for $L'$ on every resulting slice **before** this step at the projected frequency. In dimension zero the integral is just a value of the bump. As the normalizer for $L$ divided by that for $L'$ is comparable to $C_B$ by (3), and the new step costs at most two, Fubini gives
$$
   |I_i^*|\le C D_i\int f_B(u) B_{i,j}(z_i^B(u)-Z_j)\,du .
$$
The phase on the inner slice is the projected frequency phase up to a scalar of unit modulus. Coordinates in $B$ are constant on that slice, and inserting the indicators of $I_i$ for the $B$-observations causes no loss because the integrand already vanishes otherwise by the support of the bump.

Using the second bound in (4) for the support of the proposed mask and the first bound for its conditional mean, we obtain
$$
   |I_i^*|\le C(nm_n)^{C'}2^{-n\rho_i}D_i,\qquad
   \mathbb E(|I_i^*|\mid\text{past})\le C(nm_n)^{C'}w_{i,j} D_i.
   \tag{7}
$$
Multiply these bounds to estimate the conditional second moment. The jump is the negative of $\sum_i I_i^*$ centered by subtracting its conditional expectation. Its absolute bound thus costs at most twice the sum of the first bounds. Its conditional second moment costs at most $k$ times the sum of the conditional second moments by centering and Cauchy–Schwarz.

Thus if the $D_i$ bounds hold throughout a partial level, the maximum jump and the summed conditional variances there satisfy
$$
  G\le C(nm_n)^{C'}\sum_i2^{-n\rho_i}D_i,\qquad
  V\le C(nm_n)^{C'}\sum_i2^{-n\rho_i}D_i^2,
  \tag{8}
$$
where $G,V$ denote the actual maxima and sums before rounding. We used $\sum_{j\text{ at level }n}w_{i,j}\le3m_n$. These are pathwise bounds on quantities in (6), since at each fixed past the estimate in (7) controls the integral over every proposed start using only the earlier slice transforms. The simultaneous stopped estimate allows the bounding constants to be identified afterwards.

### Uniformly positive mass

First take zero frequency with upper rates strictly above those of $u_i A_i$. By induction on slice dimension we get a constant bound for the masses of all partial histories of (5) along the realized path, uniformly for sufficiently large $N$. The zero-dimensional case is bounded by the maximum of the bump. In positive dimension take the constant bounds in the smaller dimensions for $D_i$. Rounding the bounds (8) upward to powers of two, (6) gives total change since the start of the level at most
$$
                   \sum_{i\in L}2^{-n\rho_i/2+o(n)}
$$
for every partial level. The errors are uniform because $m_n=2^{o(n)}$ uniformly over contractions. Use an integer $P$ sufficiently large in (6), which is possible as $0<\rho_i\le d$. All initial slice integrals are bounded by the bump maximum times a bounded volume. The exponential tails are summable since the possible positive $\rho_i$ form a fixed finite set. This proves the uniform bounds.

For the full process choose $N$ so large that these tails are smaller than half the positive initial mass in Section 1. This works uniformly for $\lvert t_i\rvert\le\min(2^{-3N},u_i)$ with the smallness needed for the chosen separation. A weak limit of the completed measures then has positive finite mass, and is supported on $Y$. Indeed the support of every later measure lies in each earlier closed passing condition for the actual patterns. This follows from the unit values of the masks on the requisite intervals and their continuous construction, together with the initial margins.

## 5. Fourier decay

Keep this $N$ fixed. The rates $\lambda_i'$ may now be chosen arbitrarily close above $\lambda(K_i)$. In applying (6) we only need $a_i\le\lambda_i'n$ at large levels, which follows from (3).

For the new rates use all admissible lists from Section 2 on the original full slice and those obtained by successive maximally minimizing choices of $B$ as in Section 4. The auxiliary estimates, with their allowance of bounded errors, apply to the new choices by (3). Define recursively $D_{\varnothing}(0)=1$ and, on a slice for list $L$,
$$
     D_L(\xi)=\max_{i\in L}
       (1+|\xi|)^{-\rho_i/2}
           D_{L\setminus B}(\operatorname{proj}_{B^\perp}\xi).
$$
Inside each term $B$ is the chosen minimizer for that particular $i$ and the projection is orthogonal to the span of its restricted vectors. Each path multiplies factors whose exponents in absolute value sum to $s_L(L)/2$ by the rank identity of Section 4. Thus
$$
          (1+|\xi|)^{-d/2}\le D_L(\xi)\le1.
$$
We prove by induction on slice dimension that (5) satisfies
$$
           |\Phi(\xi)|\le C_\varepsilon(1+|\xi|)^\varepsilon D_L(\xi)
              \tag{9}
$$
for every $\varepsilon>0$, **all** frequencies, every partial history on the realized path and uniformly over the slices. Constants may depend on the patterns, rates, geometry, realization and fixed starting level. The empty case follows by boundedness of the bump.

For $2^D\le|\xi|<2^{D+1}$ large choose $0<\delta<1/4$ and put $n_0=\lfloor(1-\delta)D\rfloor$. Through level $n_0$ all the Fourier integrals in (9) are bounded by $O(2^{-dD})$. In fact by the derivative bounds of Section 2, (3), compact support and integration by parts $b$ times in a frequency direction, each is bounded by
$$
        C_{b,N}\,2^{-bD+(b+k)n_0+o(n_0)} .
$$
Choose $b$ large enough depending on $\delta,k,d$. This is the reason for using smooth deletion masks. Finite early histories obey the same estimate by increasing the constant.

Take $\varepsilon'>0$ small. By induction use
$$
      D_i=C_{\varepsilon'} 2^{\varepsilon'D}
                      D_{L\setminus B}(\operatorname{proj}_{B^\perp}\xi)
$$
in (8), increasing the constants as needed. Applying (6) gives, for $n>n_0$, a change across any partial level bounded by
$$
                   2^{o(n)}\sum_{i\in L}2^{-n\rho_i/2}D_i.
$$
Indeed $D\le2n$, so the bounds of (8) fit within the allowed dyadic ranges after rounding upward and taking $P$ large enough, by the polynomial frequency lower bound on $D_{L\setminus B}$. The square root of the variance bound absorbs the jump bound up to a polynomial in $n m_n$.

Summing the geometric tails for $n>n_0$ costs at most
$$
     C 2^{(\varepsilon'+d\delta/2)D+o(D)} D_L(\xi)
$$
by the recursive definition, since $2^{-n_0\rho_i/2}\le C 2^{d\delta D/2}(1+|\xi|)^{-\rho_i/2}$. Here a tail of $2^{-an+o(n)}$ with $a>0$ is bounded by $2^{-a n_0+o(n_0)}$ by taking the supremum of the relative errors beyond $n_0$. Choosing $\varepsilon',\delta$ sufficiently small proves (9) at large frequencies. Bounded frequencies are covered by the mass bound for the full process. For lower-dimensional slices with the newly chosen rates the same conclusion follows inductively at bounded frequencies by summing (8) through (6) with bounded $D_i$ from smaller dimensions. Finite starting histories give bounded integrals directly.

## 6. Reading off the dimensions

Each path in the recursion gives a chain
$$
       \varnothing=J_0\subsetneq J_1\subsetneq\cdots\subsetneq J_l=[k],
$$
where each step appends the chosen sublist $B$. The orthogonal projections in succession amount to projecting onto $V_{J_a}^\perp$ in the original space. Write $s'(J)=r(J)-\sum_{i\in J}\lambda'_i$. The factor corresponding to a path is precisely
$$
  \prod_{a=1}^{l}
        (1+\operatorname{dist}(\xi,V_{J_{a-1}}))^{-(s'(J_a)-s'(J_{a-1}))/2}.
$$
This follows by telescoping the rank identity in Section 4. Thus $D_{[k]}$ is the maximum of these products over the finitely many paths. Each displayed exponent is negative. At frequencies in (2), each distance is at least $c|\xi|$, giving a bound $C_c(1+|\xi|)^{-s'([k])/2}$. For a fixed unit direction $\theta$, stop at the first $a$ with $\theta\in V_{J_a}$. The preceding spans all have positive distance from $\theta$. Hence at $\xi=R\theta$ the product is at most $C_\theta(1+|R|)^{-s'(J_a)/2}$. This proves both decay conclusions by (9), passage to the same normalized weak limit, and choice of the rates as close to the original $\lambda(K_i)$ as desired.

Restriction to a frequency line gives the corresponding decay for the projected measure. Use Plancherel if $s>1$ and Fourier inversion for integrable transforms if $s>2$ in the transverse case. A continuous probability density is positive on an interval.

For the exact dimension statement assume the additional limits and disjointness. Choose $J$ with $\theta\in V_J$ minimizing $s(J)$. The one-dimensional projected cover bound (11) in Section 6 of [Mixed depths](MixedDepths.md) applies. Indeed its strict depth margin follows from (1) by taking positive weights strictly above the rates at $u_iA_i$ with strict inequalities still valid. Summing those inequalities over all active levels yields a surplus linear in the largest cutoff, up to a bounded error. Take the projection row $\theta$ at depth $D$, cutoffs $D$ for $i\in J$ and zero for all others. The rank sum with the projection added is exactly $D r(J)$ since $\theta\in V_J$. Thus
$$
  \log_2 N(\{\theta\cdot y:y\in Y\},2^{-D})
       \le D r(J)-\sum_{i\in J} L_{K_i}(D)+O(\log D)
       =(s_\theta+o(1))D.
$$
Together with the ambient dimension bound this gives the asserted Hausdorff upper bound. The line decay gives the matching Fourier lower bound, and Fourier dimension is bounded by Hausdorff dimension via the Fourier energy formula. $\square$

## 7. A simultaneous integrability criterion

For any nonzero subspace $W$ of frequencies put $h(J)=\dim(W\cap V_J)$. For $q>0$ define
$$
        \tau=\min_{J: \,h(J)>0}\{q\,s(J)/2-h(J)\}.
$$
The same measure satisfies
$$
         \int_W (1+|\xi|)^\alpha|\widehat\mu(\xi)|^q\,d\xi<\infty
                           \qquad(\alpha<\tau). \tag{10}
$$
Here the integral uses length or volume in the subspace. In particular, for every $W$ the orthogonal projection of this probability has an $L^2$ density if $s(J)>h(J)$ for every nonempty $J$, and a continuous density if $s(J)>2h(J)$ for every nonempty $J$.

To prove (10), use (9) with rates sufficiently close to the actual upper rates that $\tau'$, defined with $s'$ in place of $s$, is still greater than $\alpha$. Take $\varepsilon>0$ such that $\alpha+q\varepsilon<\tau'$. Sum the bounds for the finitely many chains in Section 6. For one chain on the shell $2^D\le|\xi|<2^{D+1}$ in $W$, prescribe
$$
       b_a=\lfloor\log_2(1+\operatorname{dist}(\xi,V_{J_a}))\rfloor,
       \qquad h_a=h(J_a).
$$
The $b_a$ are nonincreasing, with $b_0=D+O(1)$ and $b_l=0$.

For $\xi\in W$ its distance to $W\cap V_{J_a}$ is at most a fixed multiple of its distance to $V_{J_a}$. Indeed on the unit sphere in the orthogonal complement of the intersection within $W$ the latter distance has a positive minimum, when that sphere is nonempty. Choose an orthonormal basis of $W$ adapted to the nested intersections. The $h_a-h_{a-1}$ new coordinates at step $a$ have magnitude bounded by $C 2^{b_{a-1}}$. The volume for each prescribed tuple is therefore at most
$$
                C 2^{\sum_{a=1}^l b_{a-1}(h_a-h_{a-1})}.
$$
Combining this with the chain product to power $q$ and summing by parts costs at most
$$
   C 2^{-\sum_{a=1}^l (b_{a-1}-b_a)(q s'(J_a)/2-h_a)}
        \le C' 2^{-\tau'D}.
$$
Indeed if $h_a=0$ then $b_a=D+O(1)$ by the distance comparison, so the terms with $h_a>0$ account for total increments $D+O(1)$. There are only polynomially many tuples in $D$. The factor $2^{(\alpha+q\varepsilon)D}$ still leaves a summable bound, proving (10).

**An addition threshold.** For any positive integer $m$, write $mY$ for the set of sums of $m$ possibly different points of $Y$. Then
$$
 \begin{array}{ll}
 m s(J)> r(J)\ \text{for all nonempty }J
     &\Longrightarrow\quad |mY|>0,\\
 m s(J)>2r(J)\ \text{for all nonempty }J
     &\Longrightarrow\quad mY\text{ contains an open ball}.
 \end{array}
$$
Indeed take $W=\mathbb R^d$ and $q=2m$ or $q=m$ respectively, then apply Plancherel or inversion to the $m$-fold convolution of $\mu$.

Under the additional limits and disjointness assumptions of Section 6 the first threshold is sharp away from equality. If $m s(J)<r(J)$ for even one nonempty $J$, then $|mY|=0$. Apply the projected cover bound used there to $W=V_J$ with the same depth choices. This gives an upper box dimension of at most $s(J)$ for the orthogonal projection of $Y$ to $V_J$. Adding $m$ such covers shows that the projection of $mY$ has upper box dimension at most $m s(J)<r(J)$, hence zero volume in $V_J$. Fubini on a bounded set gives the assertion.

**Interior at the strict threshold for a prescribed reference scale.** Suppose that $m\ge2$ is fixed and
$$
          m\left(r(J)-\sum_{i\in J}\lambda(u_iA_i)\right)>r(J)
                 \qquad(\varnothing\ne J\subseteq[k]).
$$
Then $mY$ contains an open ball for all sufficiently small $|t_i|$. Indeed take $m$ copies of the initial positive-volume incidence in $Q$ and use the sum projection
$$
                (y^{(1)},\ldots,y^{(m)})\longmapsto y^{(1)}+\cdots+y^{(m)}.
$$
A sublist of the probes is specified by labels $J_a$ in each copy $a$. Its rank on each fiber equals
$$
           \sum_{a=1}^m r(J_a)-\dim\bigcap_{a=1}^m V_{J_a}.
$$
Indeed restriction of the direct sum of the row spans to the tangent space of the fiber has kernel consisting precisely of constant tuples in their intersection. For a nonempty sublist the sum of the reference surpluses over the copies is strictly greater than the average of their ranks, hence strictly greater than the dimension of this intersection. Thus the rank inequalities hold strictly on the fibers. Choosing positive weights slightly above the corresponding rates preserves all inequalities. This gives the strict depth margin there as in Section 6 above. Apply the interior criterion in [Mixed depths, Section 6](MixedDepths.md) to this sum projection. In particular when the rates are unchanged by small nonzero dilations and the limit and disjointness conditions hold, positive volume and nonempty interior have the same strict threshold away from equality.
