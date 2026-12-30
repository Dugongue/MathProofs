# Local dimension must escape in near-extremal real Grothendieck matrices

Write $S(A)$ for the maximum of $\sum a_{ij}\epsilon_i\delta_j$ over signs and $V(A)$ for the maximum with the sign product replaced by a real unit-vector inner product. Let $K=\sup V/S$ over nonzero finite rectangular matrices. For **any** maximizing vectors $u_i,v_j$ write
$$
 p_i=\|\sum_j a_{ij}v_j\|/V(A).
$$
These are probability weights. Use the analogous weights on columns.

**Theorem.** Fix $D<\infty$ and $\alpha>0$. There is $\eta>0$ such that if $V(A)/S(A)>K-\eta$, then for every set $I$ of rows of weight at least $\alpha$ and every real matrix $B$ on those rows satisfying
$$
 \dim\operatorname{span}\{v_j:b_{ij}\ne0\}\le D\qquad(i\in I),
$$
one has $S(A_{I,*}-B)\ge\eta S(A)$. The same holds for columns.

In particular even the total weight of bounded-dimensional neighborhoods tends to zero as the ratio tends to $K$. There is no degree bound on the opposite side or even on the selected rows. The subspace can change at every row. The approximation conclusion allows signed cancellations. For example, along any extremizing sequence one can perturb the matrices by $o(S(A))$ in sign norm and then sample a row using the original weights. Its degree still tends to infinity in probability. This follows by restriction, since deleting rows contracts the sign norm by averaging.

This strengthens the bounded-degree and finite-order results of [Ganz](https://hexagonmath.org/2612.09267v1) and [Singh](https://hexagonmath.org/2612.12164v1). We use the latter's Fourier argument, including its separation lemma, as an input. The new steps are to average responses in different local frames using the vector optimum's second variation, to pass incidence equations through sign-norm errors, and to replace global tensor powering by a tail argument for Hermite coefficients.

## 1. Contraction and scalar deficits

Suppose the assertion fails along a sequence, normalizing $V(A)=1$, with $S(A)\to\lambda=1/K$ and $S(A_{I,*}-B)\to0$. Suppress sequence indices. Remove rows of zero weight from $I$. Write $P=\sum_{i\in I}p_i\ge\alpha$. Use column weights $q_j$ as well. Optimality gives $\sum_j a_{ij}v_j=p_i u_i$. For arbitrary real $s_i,t_j$, perturb the vectors by adding $\varepsilon s_i,\varepsilon t_j$ in one common new direction and renormalizing. The second-order term gives
$$
 2\sum a_{ij}s_i t_j\le\sum p_i s_i^2+\sum q_j t_j^2 .
$$
Thus zero weights have zero rows or columns, and by duality
$$
 \sum_{p_i>0}p_i^{-1}\big\|\sum_j a_{ij}h_j\big\|^2
 \le\sum_j q_j\|h_j\|^2                                      \tag{1}
$$
also for Hilbert vectors by summing over an orthonormal basis.

We recall the precise Gaussian inputs. Assign infinitely many independent standard normals each positive integer grade, writing $a_s$ for the grade of coordinate $s$. Oddness refers to the simultaneous change $X_s\mapsto(-1)^{a_s}X_s$. For odd signs $f,g$, let $c_j$ be the inner product of their grade-$j$ Hermite projections (monomial grade $\sum a_s\beta_s$). Then $\sum|c_j|\le1$ and $H_c(t)=\sum c_jt^j$ is their correlation at coordinate correlations $t^{a_s}$. By [Ganz, Proposition 2.1](https://hexagonmath.org/pdf/2612.09267v1#page=4) or [Singh, Lemma 1 and the rounding in §3](https://hexagonmath.org/pdf/2612.12164v1#page=2) there is a probability law on realizable coefficients with $\mathbb E c_j=\lambda 1_{j=1}$.

Pass to a common subsequence on which $\tau_j=\lim\sum a_{ih}\langle u_i,v_h\rangle^j$ exists for every $j$, bounded by one by the vector optimum on tensor powers. Thus $\tau_1=1$. For $0<t\le1$,
$$
 D_t(c)=\lambda-\sum t^j c_j\tau_j\ge0,\qquad
 \mathbb E D_t=\lambda(1-t).
$$
Indeed use independent standard Gaussian tensors $Y_s$ of orders $a_s$ and set $X_s(v)=\langle Y_s,v^{\otimes a_s}\rangle$. The finite score with $f_t(X(u_i)),g(X(v_h))$, where the subscript denotes Gaussian noise averaging at correlations $t^{a_s}$, is at most $S(A)$, and its expectation gives the series before taking limits. All series passages follow from absolute summability. In particular almost every $c$ satisfies
$$
 D_1=0,\qquad\sum_{\ell\ge1}2^{3\ell/4} D_{1-2^{-\ell}}<\infty.       \tag{2}
$$
By [Braverman, Makarychev, Makarychev and Naor, Theorems 1.1 and 1.3](https://arxiv.org/abs/1103.6161), $\lambda>\kappa=2\log(1+\sqrt2)/\pi$ and a one-variable grade-one Gaussian pair of bounded real functions of modulus at most one satisfies $\operatorname{Im}H_c(i)\le\kappa$ by the kernel calculation in Singh §9. Since $\mathbb E H_c(i)=i\lambda$, some pair satisfying (2) has $\operatorname{Im}H_c(i)>\kappa$.

## 2. A common finite frame

For each selected row independently choose an isometry of the span of $u_i$ and its $B$-neighbors into $\mathbb R^{D+2}$ sending $u_i$ to $e=e_1$. Extend to common larger ambient dimension. Denote the images of all $v_j$ by $w_{ij}$.

Use a single Gaussian array on the frame $\mathbb R^{D+2}$, completed by independent entries in the ambient complement. Form the two functions of frame entries alone
$$
 R_A=P^{-1}\sum_{i\in I,j} a_{ij}\mathbb E_{\rm out}\,g(X(w_{ij})),\qquad
 R_B=P^{-1}\sum_{i\in I,j} b_{ij}g(X(w_{ij})).
$$
The expectation integrates the complement. Under **any** Gaussian scaling of finitely many whole tensor rows by factors at least one, including after orthogonal mixing within equal grades, we have
$$
             \|R_A\|_2\le\alpha^{-1/2},\qquad
             \|R_A-R_B\|_1\le S(A_{I,*}-B)/\alpha.              \tag{3}
$$
Here and below a tensor row is a Gaussian tensor indexed by $s$. Apply the same changes to the entire ambient tensors, integrating the changed complement under its changed law in the first expression. With this convention the response under scaling may differ from the original conditional expectation. To keep a single sequence of functions, under each changed law use this changed conditional expectation only to bound $R_B$ and its limits, as detailed next.

Indeed the full response of a single row has the same distribution as in the unrotated ambient experiment by invariance, for every indicated law. Thus (1), Jensen and weighted Cauchy–Schwarz give the first bound, and summing the absolute row errors gives the second by optimizing row signs against the common unrotated column signs. $R_B$ itself never depends on the complement. Under the original law pass to a weak $L^2$ limit $R$ of $R_A$, so $R_B$ converges against bounded tests to $R$. For every fixed changed law the same limit holds weakly for the changed conditional expectations in $L^2$ of that law. Indeed any weak subsequential limit agrees with $R$ by testing bounded functions supported on bounded sets of the finitely many changed rows, where the density ratio is bounded. Thus $\|R\|_2\le\alpha^{-1/2}$ under all these laws.

On a finite block of Euclidean dimension $N$, dilation by $s\ge1$ gives a density bounded below by a constant times $s^{-N}$ on the ball of radius $s$. Consequently the expected Lebesgue $L^1$ mass there of $R_B$ and $R$ is $O(s^N)$ uniformly, averaging over the remaining tensors. Thus convergence holds against Schwartz tests times bounded tail functions by truncation and dyadic summation. The corresponding squared bound holds for $R$.

Put
$$
 C_m=\lim P^{-1}\sum_{i\in I,j} b_{ij} w_{ij}^{\otimes m}
$$
for odd $m$, taking another common subsequence before choosing signs. These limits exist since replacing $b$ by $a$ changes the sums by $o(1)$ in norm. Indeed the bound on this change is $KS(A_{I,*}-B)/P$, testing against a unit tensor pulled back by each row isometry and using the common column tensors $v_j^{\otimes m}$. The sums with $a$ are bounded by (1). Thus $C_1=e$ and tracing two slots gives $C_{m-2}$ for $m\ge3$. If $g_\beta$ is a Hermite coefficient of grade $m$, the component of $R$ of ordinary degrees $\beta_s$ in the respective tensor rows is represented under the normalized Hermite isometry by
$$
                          g_\beta C_m.                        \tag{4}
$$
Group the slots into $\beta_s$ blocks of size $a_s$ per row. Indeed for a single site the tensor is $g_\beta w^{\otimes m}$ by the Hermite generating function. For $R_A$ project each slot to the frame by conditional expectation, then use the replacement estimate and weak convergence. This proves (4) without needing moment convergence for $R_B$.

For any realizing signs as in (2), with $X=X(e)$, one has
$$
 R=f(X)|R|,\qquad
 0\le\mathbb E(|R|-f_t(X)R)\le D_t/\alpha.                     \tag{5}
$$
Indeed in the common unrotated experiment optimizing the selected row signs increases the score by at most its deficit. Conditioning each rotated response and averaging cannot increase that gain by convexity. Divide by $P$ and apply weak lower semicontinuity. Take $t=1$ for the first identity. These arguments also hold with $f,g$ interchanged as the coefficients are symmetric.

If $C_m=e^{\otimes m}$ for all odd $m$, then $R=g(X)$ by (4), so (5) gives $H_c(1)=1$ for every $c$ satisfying (2), contradicting $\mathbb E H_c(1)=\lambda<1$. By the trace identities there is therefore a finite odd $k$ such that
$$
 C_m=e^{\otimes m}\quad\Longleftrightarrow\quad m\le k
 \qquad(m\text{ odd}).                                      \tag{6}
$$
Now fix the pair above with imaginary part greater than $\kappa$.

## 3. Fourier restrictions

We give the details of applying Singh §§4–8 since the limiting response here need not come from any rotation-invariant operator. A tensor row has one scalar coordinate at $e$ and all its remaining coordinates are called perpendicular. If $R$ or either positive or negative part is polynomial in a single row's perpendicular entries on some sections, this polynomial is constant on almost every such section. Indeed dilate the entire row by $s$. Its scalar density relative to the original one is at least $1/s$ and the perpendicular mean square of any nonconstant polynomial grows at least quadratically. Fatou and (3) exclude a positive-measure exception. The argument survives orthogonal mixing of finitely many same-grade rows.

On a finite block write $x,z$ for scalar and perpendicular coordinates, with frequencies $p,\omega$. Let $L_v$ evaluate that block at a unit site $v$. On almost every tail the Fourier transform of $R$ is supported on
$$
                \mathcal I=\bigcup_{\|v\|=1}\operatorname{im} L_v^*,
$$
and annihilated by multiplication by any polynomial vanishing there.
This holds for $R_B$ since it is a sum of bounded functions of $L_v$ alone on each section. Pass to the limit by the Schwartz testing above, using countable dense tests and polynomial bases in each degree.

The same polynomial equations that are at most linear jointly in $p$ hold for $R_\pm=\max(\pm R,0)$. In fact for a fresh noisy copy $X'$ at correlations $t^{a_s}$, (5) bounds $\mathbb E|R|1_{f(X)\ne f(X')}$ by $D_t/(2\alpha)$. Gaussian differentiation with the centered fresh normal and Hölder as in Singh (9) gives
$$
 \mathbb E|R|\,|\partial_s f_t|\le C_\alpha(1-t^2)^{-1/2}D_t^{3/4}.
$$
The fourth moment of the fresh normal under the weight $|R|$ is $3\mathbb E|R|$. Along $t=1-2^{-\ell}$ the right side is summable by (2), as is $\mathbb E|f_tR-|R||$ by (5). Thus on almost every tail $f_tR\to |R|$ and $R\partial_s f_t\to0$ locally in $L^1$ on the block. The product rule gives the claimed equations, since the only errors are perpendicular derivatives of $R\partial_s f_t$.

For any row $r$ of grade at least two, on a chart $\omega_{r,l\cdots l}\ne0$, $l\ne1$, the incidence equations
$$
 p_s\omega_{r,l\cdots l}=\omega_{r,1l\cdots l}\omega_{s,l1\cdots1}
$$
hold for every row $s$, with words of the corresponding lengths. They solve $p=\beta(\omega)$ smoothly. Thus the partial Fourier transforms in $z$ of $R$ and $|R|$ have the forms $e^{i\beta\cdot x}U(\omega)$ and $e^{i\beta\cdot x}V(\omega)$ by the first-order equations in $x$.
By (5), $V=f(X)U$ for almost every $x$, testing locally in the chart and using the weighted square bound. When both signs occur on the section, $U=0$. Every frequency of $\mathcal I$ with nonzero perpendicular row $r$ lies in such a chart. Hence the transform is supported on the plane where that perpendicular row vanishes. A tempered distribution supported on a linear subspace is a finite sum of normal derivatives of distributions there, so $R$ is polynomial in those perpendicular variables, hence constant by scaling. For increasing prefixes the conditional probabilities of both signs given the tail tend to $1/2$ by the reverse martingale theorem and oddness. Thus $R$ ignores the perpendicular entries of every higher-grade row almost surely.

## 4. Removing finite Hermite tails

If $R$ ignores the perpendicular part of a row, any nonzero coefficient of $g$ involving that row must have grade at most $k$. Indeed (4) then forces one entire block of slots of $C_m$ into the pure scalar direction. Full symmetry and tracing to $C_1$ give $C_m=e^{\otimes m}$. By (6) this proves the claim. Thus the part of $g$ involving the row is a polynomial of degree at most $k$ in its scalar variable, with square-integrable coefficients in the other variables. Since $g$ is bounded, it ignores that variable altogether. This differs from requiring $k=1$. We conclude that $g$, and by interchange $f$, use only grade-one coordinates.

The response now uses only grade-one rows by (4). It is odd, and cannot ignore all perpendicular entries by the preceding argument. For finite prefixes the frequency cone consists of matrices of rank at most one. Its minors annihilate the transforms of both $R_\pm$, since they are at most linear in the first column. On a chart with a nonzero perpendicular entry these minors generate the smooth vanishing ideal locally by solving for the entries off the pivot row and column. By [Singh, Lemma 3](https://hexagonmath.org/pdf/2612.12164v1#page=7), any pair of support points, one from each transform, with nonzero perpendicular columns have the same column line.
The hypotheses used there hold sectionwise. In particular $R_+(x,z)R_-(x,w)=0$ for almost every $(x,z,w)$ by (5), and both factors have the weighted square bound.

For clarity, some fixed prefix of length $m$ exhibits nonconstant dependence of $R_+$ on its perpendicular entries on a positive measure of sections, and likewise for $R_-$ by oddness. Otherwise conditional expectations removing these entries and then increasing the prefix would give no perpendicular dependence. Condition the two positive conditional-variance events on the tails after $n$. Almost surely both conditional probabilities are eventually positive by reverse martingale convergence. On these tails both spectra must have perpendicular frequencies, by the polynomial and scaling argument. Thus there is a common line $L_n$ in the space of $n$ rows. It is tail-measurable by testing for spectral support in open direction charts with countably many tests.

For $n'>n$ the shorter perpendicular spectrum is contained columnwise in the projection of $L_{n'}$ almost surely. Indeed high derivatives along each perpendicular column in row directions orthogonal to that projection vanish on the longer section by spectral support. These identities pass to shorter sections by Fubini, using measurable orthonormal bases and countable tests. Thus whenever both lines exist the projection equals $L_n$. Projection onto the first $m$ rows cannot vanish for the long prefixes with positive conditional probabilities, again by scaling. Hence for each $r\ge m$ the projections to $r$ rows are eventually a fixed line almost surely, deterministic by tail triviality. These lines are consistent, and contain the perpendicular spectrum columnwise on almost every length-$r$ section.

Mixing the first $r$ rows orthogonally and applying scaling shows that $R$ ignores the perpendicular entries in every basis direction orthogonal to this deterministic line. Formula (4) is equivariant under such mixing by the Hermite isometry. The bounded-polynomial argument above therefore makes $g$ measurable in the remaining Gaussian coordinates alone.
The embedded orthogonal complements increase and their closed union has codimension at most one, since modulo their union all finite vectors are multiples of one fixed vector in the first $m$ rows. Each positive-degree Hermite tensor of $g$ vanishes in any slot on that closed union by continuity. Thus $g$ uses a single Gaussian direction, since it is an odd sign. Conditioning $f$ on that same direction leaves all $c_j$ unchanged. This contradicts the one-variable bound and finishes the proof.
