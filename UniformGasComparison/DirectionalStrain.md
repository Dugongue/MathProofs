# A strain test without periods and an exclusion for four wave directions

Let $u$ be a bounded positive microscopic profile satisfying the window theorem of [Expanding windows](ExpandingWindows.md). Assume the force equation
$$
-\alpha\Delta u=4\pi(u^3-1),\qquad \alpha=4C_{\rm LO}/3,
$$
after rescaling to mean density one. The hypothesis is restrictive. Neither the profile nor the point configurations need repeat in space. We extend [the mixed strain test](MatrixForces.md) to this setting and use its full matrix structure to exclude small oscillations supported to leading order on at most four lines of frequencies. This is an informal proof.

Write $C=C_{\rm LO}$ and $f=u^3$. Use brackets for subsequential volume averages over centered cubes of dyadic side tending to infinity. Take a subsequence giving limits of $F=\langle u^4\rangle$, all products of two Hessian entries, and all fourth monomials in gradient entries. Such subsequences exist by uniform interior elliptic estimates, which bound all derivatives since $u$ is bounded and the nonlinearity is polynomial.

On the space of symmetric traceless real matrices with Frobenius product there is a nonnegative quadratic form $S$ of trace $\alpha F$ such that for every matrix $B$ in the space and unit vector $e$,
$$
\boxed{\left(\frac{\alpha^2}{2\pi}
\left\langle(B:D^2u)\partial_e^2u\right\rangle\right)^2
\le 10\alpha S(B)\langle(\partial_e u)^4\rangle .} \tag{1}
$$
Here $B:D^2u=\operatorname{tr}(B D^2u)$. This formulation involves only derivatives and spatial means. The same $S$ works in all directions.

## Constructing smooth periodic comparison densities

Use the cubes and inscribed windows of [Field equality](FieldEquality.md). Choose a smooth cutoff $\zeta$ equal to one on the window and zero near the cube boundary, with derivatives of order $j\ge1$ bounded by $c_j/(\delta R)^j$ for side $R$ and relative shell size $\delta$. On the cube torus put
$$
w_R=1+\zeta(u-1),\qquad
p_R=1+b-\alpha\Delta w_R/(4\pi).
$$
For fixed $b,\delta>0$ and large $R$ this is at least $b/2$, since it equals $1-\zeta+\zeta f+b+O((\delta R)^{-1})$. Inside the window it equals $f+b$. Use independent nonnegative-gain filling to this intensity. Let $\delta,b$ decrease sufficiently slowly along the subsequence. The Euclidean gain per volume tends to $CF$ by the window lower bound and the universal upper bound as in the companion proof. The densities and all fixed orders of derivatives are bounded uniformly. The periodic potential of $p_R$ is $\alpha w_R$ up to a constant.

Use the fixed-count cover construction of [Periodic intensity](PeriodicIntensity.md) at each stage. Counts on a fixed cube are bounded by separation and the bounded-count filler. Approximate count weights by rationals to arbitrary accuracy at each fixed $R$, and then take a sufficiently large cover with the prescribed numbers of each count type uniformly permuted. This gives fixed-count laws with gain per volume tending to $CF$ and densities differing from the lifts of $p_R$ by errors tending to zero in supremum norm and periodic Hartree seminorm per square root of volume. The lower bound on the gain follows from the sampling-without-replacement estimate there and the upper bound from the periodic comparison. The cover densities in this construction need not be smooth.

## Taking the mixed derivative

Strain the periods and points by $\exp B$. The negative point energies per volume converge along a further subsequence in $C^2$ near the zero matrix to $J(B)$, by the uniform heat bounds of [the mixed strain test](MatrixForces.md). They are bounded at zero because the Hartree energies of $p_R$ per volume are bounded by the mean squared gradients of $w_R$ times $\alpha^2/(8\pi)$, and the gains converge. Their limiting strain Hessian has trace $-4J(0)/3$.

Before straining, translate all points by the same random vector $\pm\sqrt{2t}\,e$ with equal probabilities, $t\ge0$. Write $p_{R,t}$ for the corresponding average of the two translates of $p_R$. Translation averaging contracts both approximation errors and small strains preserve the Hartree error up to a bounded factor. Write $D_B$ for periodic Hartree energy per volume with multiplier $2\pi/|\exp(-B)k|^2$ at nonzero wave vectors $k$ in radians per length. The comparison gives
$$
J(B)+D_B(p_{R,t})-C\operatorname{avg}(p_{R,t}^{4/3})\le o(1)
$$
uniformly for small $B,t$, with equality up to $o(1)$ at zero. Here and below $\operatorname{avg}$ denotes cube average.

We detail the expansion since a uniform positive lower bound on $u$ is unavailable. For the power term first pass to the limit at fixed $t$. The difference from using the two translates of $f$ in the cube average tends to zero, by boundedness, the vanishing fraction of the shell enlarged by the displacement, and $b\to0$. Write $h=\partial_e^2 f$, $l=\partial_e^4 f/6$. The translated average is $f+th+t^2l+O(t^3)$ uniformly. Nonnegativity and the bounded Hessian give $|\nabla u|^2\le c u$ by Taylor's inequality along a line. Hence $|h|\le c u^2$ and $|l|\le c u$. Where $u\ge Kt$ for sufficiently large fixed $K$, the increment has size at most $c t u^2$ and at most half of $f$. Taylor expansion of the power through order two has remainder $O(t^3)$ there since its third derivative is bounded by $c u^{-5}$. Where $u<Kt$, both the actual power and all terms through order two are $O(t^4)$. Thus the expansion through order two is uniform with coefficients $(4/3)u h$ and $(4/3)u l+(2/9)h^2/u^2$.

For the Hartree term, expand the multiplier $\cos^2(\sqrt{2t}\,k\cdot e)$ through order two with error bounded by $c t^3 |k|^6$. After the Hartree factor the error is controlled by the uniform mean square of second derivatives of $p_R$. Strain derivatives of the multiplier $|\exp(-B)k|^{-2}$ through order three are bounded by a constant times $|k|^{-2}$. Hence the joint expansion is uniform. Extract limits of its finitely many tensor coefficients if needed. Terms at $B=0$ pairing $p_R$ with derivatives use the potential $\alpha w_R$ up to constants, and those pairing $\partial_e^2p_R$ with itself use the potential $\alpha\partial_e^2 w_R$. In these local products the shell has vanishing effect. The linear term in $t$ cancels the power contribution, as do the terms containing $l$ up to an irrelevant constant times $\langle l\rangle=0$. The negative second derivative in $t$ becomes
$$
\frac\alpha3\langle h^2/u^2\rangle-\alpha\langle h\partial_e^2u\rangle
=10\alpha\langle(\partial_e u)^4\rangle .
$$
This follows by the same integration by parts as in the periodic test, with boundary errors tending to zero on the expanding cubes. One can extract further limits for the individual summands, since $h^2/u^2=(3u\partial_e^2u+6(\partial_e u)^2)^2$ is bounded.

The mixed derivative is
$$
-8\pi\sum_{k\ne0}|(p_R)_k|^2
\frac{(k^\top Bk)(k\cdot e)^2}{|k|^4}
=-\frac{\alpha^2}{2\pi}\operatorname{avg}[(B:D^2w_R)\partial_e^2 w_R],
$$
by the exact potential formula. Passing to the limit removes the shell. The negative pure strain Hessian $S$ is positive semidefinite by the limiting maximum at zero, with trace $\alpha F$ by the radial trace formula for the two energies in [the mixed strain test](MatrixForces.md). Testing paths with matrix argument $stB$ for all real $s$ gives (1) by the quadratic discriminant. The extraction for pure strain is independent of $e$. All computations for fixed $e$ retain the same $S$ even if further subsequences are used.

## Four directions cannot carry the leading oscillation

Put $\kappa^2=12\pi/\alpha$. There is no sequence of the above profiles of the form
$$
u=1+\epsilon w+o(\epsilon),\qquad
w(x)=\sum_{i=1}^r\sqrt{2p_i}\cos(k_i\cdot x+\theta_i),\qquad 1\le r\le4,
$$
where $\epsilon\downarrow0$, the remainder is uniform through two derivatives, the $p_i>0$ sum to one, $k_i$ are nonzero on distinct unoriented lines and $|k_i|\to\kappa$ for every $i$. The waves and weights can vary with the sequence. The statement remains true with mean square norm errors $o(\epsilon)$ for the function and Hessian and mean fourth-power norm error $o(\epsilon)$ for the gradient, provided $u$ stays uniformly bounded. Here the norms are limiting upper volume-averaged norms on dyadic cubes.

Pass to limits of the directions $n_i=k_i/|k_i|$, weights and quadratic forms $S/(\alpha F)$, calling the last limit $Q$, of trace one. Drop zero limiting weights. Wave averages below are taken on expanding cubes **before** passing along the sequence. By [Field equality](FieldEquality.md) the spatial gradient tensor of $u$ is isotropic. Orthogonality of distinct waves therefore gives
$$
\sum_i p_i n_i n_i^\top=I/3
$$
for the limiting data. In particular at least three terms remain. Put $P_i=n_i n_i^\top-I/3$ and define the positive operator $K=\sum_i p_i P_i\otimes P_i$ on the trace-free matrix space. Its trace is $2/3$ and its rank is at most three since $\sum_i p_i P_i=0$.

For a unit direction $e$ write $X_e$ for the leading directional derivative $\partial_e w/\kappa$, using the actual waves before the limit. Let $m_e$ denote a limiting average of $X_e^4$, extracting all fourth tensor coefficients simultaneously. Substituting into (1) and using $F\to1$ gives
$$
36\left(\sum_i p_i(B:P_i)(e\cdot n_i)^2\right)^2\le 10 Q(B)m_e .
$$
Indeed the Hessian product has scale $\epsilon^2\kappa^4$, and $\alpha^2\kappa^4/(4\pi^2)=36$.

Take $e=n_j$ and $B_j=K^{-1/2}P_j$ with inverse on the range only. The expression inside parentheses is $B_j:K P_j$. Its weighted sum is $\operatorname{Tr} K^{3/2}$, while $\sum_j p_j Q(B_j)\le1$ since the weighted frame operator is the orthogonal projection onto the range of $K$. Cauchy–Schwarz gives
$$
\sum_j p_j m_{n_j}\ge \frac{36}{10}(\operatorname{Tr} K^{3/2})^2
\ge \frac{36}{10}\frac{(2/3)^3}{3}=\frac{16}{45}. \tag{2}
$$

Pass to a subsequence fixing which signed quartets of frequencies sum to zero. Opposite pairings alone contribute
$$
3\left(\sum_i p_i(n_i\cdot e)^2\right)^2
-\tfrac32\sum_i p_i^2(n_i\cdot e)^4\le1/3
$$
to $m_e$, by expanding the sine fourth moment. A nonpaired quartet with a repeated index cannot contribute. Indeed two copies with the same sign would force the other two signed unit directions in the limit to coincide with their negative. If these involve three indices this leaves at most two independent directions, contradicting isotropy. With only two indices the original relation either forces collinearity or a length ratio of three.

Thus any nonpaired contribution comes from four distinct indices with a signed sum zero. After changing signs write $\sum_i n_i=0$. The matrix with columns $\sqrt{3p_i}n_i$ has orthonormal rows, so its Gram matrix is the orthogonal projection off the vector with entries $1/\sqrt{p_i}$. Its diagonal gives $p_i(1-3p_i)$ independent of $i$. All weights are equal. Indeed if there were two distinct positive roots they would sum to $1/3$, and four entries using both would sum to less than one. Hence $p_i=1/4$, with mutual dot products $-1/3$. The unique linear relation up to scaling gives at most one signed quartet up to overall sign and permutation. Its absolute contribution to $m_{n_j}$ is at most
$$
12\prod_i\sqrt{p_i}|n_i\cdot n_j|=\frac1{36},
$$
by expanding the four sines into exponentials. The paired part is at most $1/3-3/32$ from the $i=j$ term alone. In either case (2) fails. This proves the exclusion.

