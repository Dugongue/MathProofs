# An alternative proof of the graded Gaussian representation

We prove the coefficient form of [Heilman, Jones and Malavolta, Lemma 3.5(ii)](https://arxiv.org/pdf/2610.10477). For background see [Herry, Malicet and Poly](https://arxiv.org/abs/2412.06749) and [Nualart and Peccati](https://arxiv.org/abs/math/0503598).

Write $K$ for the real Grothendieck constant. A graded Gaussian input has independent standard normal coordinates with positive integer grades. In an input pair at parameter $t$, corresponding coordinates of grade $r$ have correlation $t^r$ and different coordinate pairs are independent. Oddness means negating the odd-grade inputs negates the output. For odd sign functions $f,g$, denote by $c_d$ the inner product of their degree-$d$ Hermite projections, counting a Hermite polynomial of order $j$ in a variable of grade $r$ with degree $jr$. By the Hermite generating function the correlation is $H_c(t)=\sum_d c_dt^d$ with $\sum_d |c_d|\le1$ by Parseval. We show that a probability on realizable sequences has mean $K^{-1}e_1$. The ambient space $\mathcal B$ is the unit ball of $\ell^1$ with the coordinatewise topology.

## Approximating the linear correlation
Let $\mathcal C_0$ be the coefficient sequences $H_c(t)=\sum_d c_dt^d$ from odd sign pairs in finite-dimensional ordinary Gaussian spaces. Let $\mathcal C$ be its coordinatewise closure in $\mathcal B$. This is compact metrizable, since the bound on the absolute sums is an intersection of closed finite partial-sum conditions.

For each $n$ choose a finite antipodal $1/n$-net of the unit sphere of $\mathbb R^n$. Map nonzero vectors to a nearest net point to their normalization, breaking ties measurably and antipodally. Denote the map by $p_n$. On representatives $w_i$ of the antipodal pairs the array $(\langle w_i,w_j\rangle/K)_{ij}$ belongs to the convex hull of the sign arrays $(\epsilon_i\delta_j)_{ij}$. Indeed every linear functional with coefficient matrix $A$ takes there a value at most $V(A)/K\le S(A)$, so separation proves membership. Choose a finite random pair of sign assignments realizing these expectations, extend oddly to the net and compose with $p_n$. The value at zero is immaterial.

Let $\nu_n$ be the resulting probability measure on $\mathcal C_0$. For standard Gaussian vectors $X,Y$ with covariance $tI_n$ between them, $H_c(t)=\sum_d c_dt^d$ gives
$$
 \int H_c(t)\,d\nu_n(c)=K^{-1}\mathbb E\langle p_n(X),p_n(Y)\rangle
 \longrightarrow t/K
$$
by the law of large numbers for the normalized inner product and the net error. Extract a weak limit $\nu$ on $\mathcal C$. For $|t|<1$ the series tails are uniformly bounded by $|t|^{d+1}$ after degree $d$, so $H_c(t)$ is continuous in $c$. Uniqueness of the power series gives the required coefficient means. The bound $\sum|c_d|\le1$ then also gives the endpoint assertions by absolute integration. It remains to realize each element of $\mathcal C$.

## Limits of homogeneous polynomial spaces

Fix a sequence of pairs $f_n,g_n$ of odd signs on ordinary Gaussian spaces over $E_n=\mathbb R^{k_n}$ whose coefficients converge coordinatewise to $c$. We explain how to encode all their fixed-degree projections simultaneously.

For a symmetric tensor $T\in E_n^{\odot d}$ let $I_d(T)$ be the degree-$d$ Hermite polynomial specified by
$$
 e^{s\langle w,X\rangle-s^2\|w\|^2/2}
 =\sum_{d\ge0} I_d(w^{\otimes d})s^d/d!.
$$
Polarization defines it linearly. The expectation of a product of such exponentials is the exponential of the sum of pairwise cross terms. Comparing coefficients gives the following rules.

- $\mathbb E I_d(T)I_e(S)=\mathbf{1}_{d=e}\,d!\langle T,S\rangle$. All homogeneous Hermite polynomials of degree $d$ are obtained this way.
- A joint moment of several such polynomials is a sum over pairings of tensor slots with no two slots paired inside the same factor. Each pairing contracts the indicated indices by inner products.
- The top Hermite projection of a product of orders $d_1,\ldots,d_k$ has order $\sum d_i$ and tensor the symmetrized tensor product. This also follows by comparing the leading ordinary monomials.

Any network of paired slots in the moment rule has absolute value at most the product of the Hilbert tensor norms. Contract all edges between two adjacent tensors first. The norm of this partial contraction is at most the product of their norms by matrix Cauchy--Schwarz after flattening the paired indices. Iterate, treating disconnected components separately. In particular on bounded degree spaces all fixed even moments are controlled by the corresponding power of the $L^2$ norm, independently of dimension.

Fix a free ultrafilter $\mathcal{U}$ on $\mathbb N$ and write $\lim_{\mathcal{U}}$ for the limit of bounded scalars along it. Only the usual compact-space limit property is used. For each $d$ take the Hilbert space $\mathcal H_d$ of $L^2$-bounded sequences of degree-$d$ Hermite polynomials modulo sequences whose norms tend to zero along $\mathcal{U}$. The inner product is the ultralimit of inner products. To recall completeness, pass in a Cauchy sequence to successive distances below $2^{-j}$. Choose nested sets in $\mathcal{U}$ on which the first $j$ successive representative distances are below $2^{1-i}$ for steps $i\le j$, intersecting also with $\{n\ge j\}$. At index $n$ take the last representative reached by these steps, or the initial one if there is no step. The geometric tail bounds give a bounded representative of the limit. The constant space $\mathcal H_0$ is $\mathbb R$. Products of bounded-degree sequences are well defined in the finite direct sums by the moment bounds and Cauchy--Schwarz.

For positive $d$ let $\mathcal P_d$ be the orthogonal complement in $\mathcal H_d$ of the closed span of top projections of products from $\mathcal H_l,\mathcal H_{d-l}$, $1\le l<d$. Choose an orthonormal basis in each $\mathcal P_d$. Call its elements generators, each assigned grade $d$. The following two facts explain this choice.

## Vanishing partial contractions

If a generator is represented by $I_d(T_n)$, then every flattening of $T_n$ into $l$ versus $d-l$ slots, $0<l<d$, has operator norm tending to zero along $\mathcal{U}$. Otherwise choose unit tensors on both sides realizing the operator norm with positive pairing. They may be chosen symmetric in their respective slots since the original tensor is symmetric. Their sequences give a top product whose inner product with the generator is $d!$ times the ultralimit of the operator norms, contradicting orthogonality. In particular contracting any nonempty proper subset of its slots against a tensor of bounded norm gives a tensor of norm tending to zero. This last statement follows from the operator norm bound times the Hilbert--Schmidt norm of the other flattening.

## Gaussian moments

In any fixed joint moment of generators, a pairing in which a factor sends its slots to two or more other factors has vanishing ultralimit. Contract first all edges to one of those factors, apply the preceding estimate and then the network bound. Every surviving pairing therefore matches whole factors of the same order. Summing over the bijections of slots within each matched pair gives their covariance. The resulting moments are exactly those of independent standard Gaussians indexed by the generators, with repetitions allowed. For any finite list, the representing vectors of polynomials consequently converge in law along $\mathcal{U}$ to that Gaussian list. Indeed tightness follows from second moments, all moments pass to any weak ultralimit by the higher moment bounds, and the Gaussian law is determined by its moments, for instance by considering linear combinations. The same bounds give convergence of the expectations of absolute values of fixed polynomials in this list.

## Recovering the grades and the bounds

Let $Y_i$ denote the generators in the ultraproduct, and let $Z_i$ be independent standard Gaussians with their assigned grades. The joint moment calculation gives a polynomial isometry $P(Z)\mapsto P(Y)$ in $L^2$. We claim that the products of normalized Hermite polynomials in $Y$ of total grade $d$ form an orthonormal basis of $\mathcal H_d$.

Proceed by induction, starting with constants. Each such product belongs to the direct sum of the spaces of orders at most $d$. By the moment calculation and the induction hypothesis it is orthogonal to every lower space, so it belongs to $\mathcal H_d$. The products include the grade-$d$ generators themselves. By definition of $\mathcal P_d$ it remains to span the top projections of products from two positive lower orders adding to $d$. Approximate each factor by a finite Hermite expansion in the lower-grade generators. Multiplication is continuous on the fixed bounded-degree spaces by the moment bounds. Expanding the finite products in these Gaussian Hermite coordinates, every term has grade at most $d$ and only terms of grade $d$ can contribute to the top projection. This proves the claim.

Let $F_d$ and $G_d$ be the images in the graded Gaussian space of the sequences of ordinary degree-$d$ projections of $f_n$ and $g_n$, respectively, using the inverse isometry. The sums $F=\sum F_d$ and $G=\sum G_d$ converge in $L^2$ since every finite sum of squared projection norms is at most one. Only countably many generators are needed for these functions because each Hilbert basis expansion has countable support. Both functions are graded odd. Their corresponding degree inner products equal $c_d$ by construction.

For any polynomial $P$ in finitely many of these Gaussian coordinates, write $P_n$ for the same polynomial in representatives of the corresponding generators. Since $P_n$ has bounded degree,
$$
 |\mathbb E F P(Z)|=\left|\lim_{\mathcal{U}}\mathbb E f_n P_n\right|
 \le\lim_{\mathcal{U}}\mathbb E|P_n|=\mathbb E|P(Z)|.
$$
Density extends the inequality to every $L^2$ test, giving $|F|\le1$ almost everywhere. The same holds for $G$.

Finally add two independent unused coordinates of grade two and, if necessary, an unused coordinate of grade one. The normal distribution function applied to the grade-two coordinates supplies two independent uniforms $U_1,U_2$ on $[-1,1]$ after affine rescaling. Let $a$ be the sign of the unused grade-one coordinate. Replace $F,G$ by
$$
 a\operatorname{sgn}(aF-U_1),\qquad a\operatorname{sgn}(aG-U_2),
$$
using a fixed convention at zero. These are graded odd signs. In a pair of correlated inputs the two uniforms used on opposite sides come from distinct coordinates, hence are independent of each other and of the original inputs and auxiliary signs. Conditioning on all but those uniforms preserves the correlation at every $t$. The formula $H_c(t)=\sum_d c_dt^d$ and uniqueness of coefficients now give exactly $c$. This completes the proof of the coefficient representation.


## Local limits without measurable selection

For a sequence of uniformly bounded-degree matrices as in [the local limit argument](Finite.md), normalized so the sum of absolute entries is one, let $d_n(c)$ be the sign optimum minus the matrix score at optimal vector inner products transformed by $H_c$. It is nonnegative and measurable. If the ratios tend to $K$, its integral tends to zero. Pass to a subsequence with summable integrals and with the bounded-degree local row and column distributions weakly convergent. At every $c$ in one full-measure set, $d_n(c)\to0$. Fix any representative pair realizing such a $c$. Its average local row improvement and its average local column improvement are both bounded by $d_n(c)$. The expected improvement at a single record depends continuously on its coefficients and Gram data by approximation with bounded continuous cylinder functions at unchanged Gaussian marginals. Since each local improvement is nonnegative and has vanishing average in the limit, it is zero on the support of its limiting measure. This avoids any measurable selection of a function pair from $c$.
