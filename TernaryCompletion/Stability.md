# Dimension-free stability at the ternary selected-sum threshold

For a triple of ternary projective measurements $P,Q,R$ write
$$
 e=\max_{S,T}\|STS-S/3\|,\qquad
 m=\max_{i,b,c}\|P_i+Q_b+R_c\|,
$$
with $S,T$ ordered outcomes of distinct measurements. Set $L=1+h$ where $h>1$ and $h^3-h=1/3$. Let $\eta_0$ be the generalized visibility of the [balanced quaternionic triple](../PhysicalTernary/Symmetry.md) at $w=\exp(2\pi\mathrm i/3)$. A parent at visibility $t$ is a POVM on all label triples with each marginal dominating $t$ times the corresponding measurement.

**Theorem.** For every $\epsilon>0$ there is a $\delta>0$ independent of dimension such that
$$
 e\le\delta,\quad m\le L+\delta
 \quad\Longrightarrow\quad \eta_g(P,Q,R)\ge\eta_0-\epsilon .
$$
The limiting constant is sharp. For fixed $\epsilon$ a single tuple of self-adjoint noncommutative polynomials gives a parent meeting the bound on the entire neighborhood, with normalization holding identically. Moreover, for any fixed matrix-valued noncommutative polynomial in the nine projections, the supremum of its norm under these two inequalities tends, as $\delta\downarrow0$, to the maximum at $e=0,m\le L$ in complex dimensions three and six alone.

The main step is stronger than finite-dimensional splitting. At $e=0,m\le L$ the triple in **any** Hilbert space has a parent at $\eta_0$ in its generated von Neumann algebra. We give an operator identity replacing a trace argument and handle continuous spectrum. This is a stability theorem about the value and polynomial norms. It does not assert perturbability in operator norm to an exact triple or settle the [unrestricted comparison](../TernaryCube/Three.md).

## 1. A trace-free triangle identity

Fix one third projection. We use [the overlap calculation](../PhysicalTernary/Angles.md), Sections 1 and 3, and [the ordered product identity](../TernaryIncidenceBounds/Splitting.md). Here are the details relevant in infinite dimension. The sandwich identities identify all spaces by scaled unitary overlaps, since a scaled overlap and its adjoint are both isometries. Thus on $K^3$ the first two bases are given by the coordinate subspaces and columns
$$
 (I,U^b,U^{2b})^{\mathsf T}/\sqrt3,\qquad U^2+U+I=0 ,
$$
and the third projection by $(I,V,W)^{\mathsf T}/\sqrt3$, with all three operators unitary. The coordinate matrix units belong to the generated von Neumann algebra by taking $3P_i Q_0 P_j$, so operators on $K$ below are understood in its first corner.

Put $A=V,B=WV^*,C=W^*$. In the two eigenspaces $E,F$ of $U$ for $\omega=\exp(2\pi\mathrm i/3),\bar\omega$ respectively,
$$
 A=\begin{pmatrix}a&x\\-x^*&a'\end{pmatrix},
 \qquad B=\begin{pmatrix}b&y\\-y^*&b'\end{pmatrix},
 \qquad C=\begin{pmatrix}c&z\\-z^*&c'\end{pmatrix}.
$$
These identities, normality of diagonal blocks and $a+b+c=0$ (also primed) follow by the same Fourier comparison and unitarity as in the overlap calculation. The bound on selected sums places the spectra of all six compressions in the closed triangle with vertices $1,\omega,\bar\omega$. Indeed the Gram calculation there diagonalizes one unitary, so applies by continuous functional calculus, taking spectral values in place of eigenvalues. Its scalar cubic at $h$ forces every real edge part to be at least $-I/2$, giving the three triangle inequalities on each orientation.

From $BA=C^*$ and unitarity,
$$
 D=yx^*=ba+a^*+b^*,\qquad
 (I-bb^*)(I-aa^*)=b^*Da^*+Da+bD .
$$
This holds cyclically by $CBA=I$, and also in the primed orientation. Expand, cancel the fourth-degree term and take operator real parts. The result is
$$
 I-|a|^2-|b|^2-|c|^2-2\operatorname{Re}(ba^2+b^2a)=0 .
$$
The sum of $ba^2+b^2a$ over the three cyclic pairs is exactly $-(a^3+b^3+c^3)$ by substituting $c=-a-b$, with no reordering. Consequently
$$
 \sum_{T=a,b,c}(I-3|T|^2+2\operatorname{Re}T^3)=0 .
$$
Each summand is positive by normality, since its scalar polynomial is $\prod_{j=0}^2(1+2\operatorname{Re}(\omega^j t))$ on the triangle. Every summand vanishes. Thus the spectra lie on the boundary, even without a trace.

## 2. Commutation and one projection with continuous spectrum

We record a localization rule. Suppose finitely many unknown bounded operators $Z_i$ between two spectral spaces satisfy linear equations consisting of finite sums $f(T)Z_i g(S)$ with continuous scalar coefficients on the respective spectra of normal operators $T,S$. If the scalar system has full column rank at $(t,s)$, then all the blocks between sufficiently small spectral neighborhoods of $s,t$ vanish. Indeed compress the equations on both sides. The scalar system has a left inverse, and the errors in replacing functions by their values are bounded by an arbitrarily small constant times the maximum compressed norm. On compact rectangles of full rank one obtains vanishing by finite partitions of small mesh. Countable increasing unions of spectral projections use strong convergence. In particular if all off-diagonal blocks in spectral parameters vanish this way, the unknowns intertwine the corresponding spectral projections, by exhausting disjoint spectral sets by compact subsets in the spectral measures.

Apply the rule to the ordered identity with the identity operator between the spectral spaces of $a,b$. The scalar zero relation is
$$
 1-|\alpha|^2-|\beta|^2-|\gamma|^2+
 2\operatorname{Re}(\alpha\beta\gamma)=0,\qquad\gamma=-\alpha-\beta .
$$
As in [single-projection splitting](../TernaryIncidenceBounds/Splitting.md), a vertex eigenspace of $a$ reduces $b,c$. In fact for $a\xi=\alpha\xi$ at a vertex one has $b^*\xi=-\alpha b\xi-\bar\alpha\xi$ by triangle positivity. The identity $[a,b^*]=[a^*,b]$ puts $b\xi$ in the spectral space where $-\alpha(t-\alpha)=\bar t-\bar\alpha$, namely the same vertex. So $b^*\xi$ is there too. Cycle the argument and remove the closed span of these reducing spaces, on which the three operators commute.

For nonvertex boundary points satisfying the scalar relation the moduli agree. Indeed the cubic identity of Section 1 for the three scalars forces a barycentric coordinate of $\gamma$ to be zero, even before knowing whether $\gamma$ belongs to the triangle. The corresponding coordinates of $\alpha,\beta$ sum to one and are both strictly positive. Each has one other positive coordinate, so their coordinate lists agree up to permutation. Localization away from the vertices therefore gives $|a|=|b|=|c|$ on the remaining space. More explicitly, spectral projections for disjoint compact modulus intervals below one have zero product across the two operators. Exhaust the intervals to either side of each cut, with the cut included on one side, using absence of vertex atoms. This gives equal spectral resolutions.

The common modulus is central in the algebra of these three operators. In each irreducible representation it is scalar. Hence all three spectra are finite there, since a circle intersects the triangle boundary in finitely many points. The eigenvector proof in [single-projection splitting, Commutation inside each orientation](../TernaryIncidenceBounds/Splitting.md) now applies verbatim, requiring only finite spectral resolutions, not finite multiplicities. In detail, at common modulus $\rho<1$, the identity $\operatorname{Re}(a^*b)=-\rho^2 I/2$ rules out a shared barycentric zero of overlapping eigenspaces, since that case gives strictly larger real part and every other allowed pair gives equality. Thus $b$ on an $\alpha$ eigenvector has spectral support in $\omega^{\pm1}\alpha$, giving $b^*\xi=-(\rho^2/\alpha^2)(b+\alpha I)\xi$. The commutator identity forces $b\xi$ to stay in the same eigenspace. At modulus one use the vertex argument. Since irreducible representations separate points, the compressions commute. This holds on both orientations.

Here and below all decompositions may be performed with spectral projections and polar partial isometries in the generated von Neumann algebra. To see the pairing across orientations, let $X_i$ be $x^*,y^*,z^*$ as maps from $E$ into $F$. All $X_i^*X_j$ lie in the abelian algebra of $a,b,c$ by the ordered identities and their adjoints. Pointwise their Gram matrix has rank at most one, since
$$
 |\beta\alpha-\bar\gamma|^2=(1-|\alpha|^2)(1-|\beta|^2)
$$
and cyclically. Partition the joint spectrum by the first nonzero diagonal Gram entry. On each piece the polar isometry of that $X_i$ identifies it with its range closure, and all $X_j$ factor through this same isometry with scalar function coefficients by Gram equality. Explicitly the coefficient is $X_i^*X_j/|X_i|$ on the piece, bounded by $|X_j|$ there. Different pieces have orthogonal images by the same Gram entries. Unitarity gives $a'x^*=x^*a^*$ and the cyclic relations. At least two coefficients are nonzero on every paired piece since two vertices summing with a third triangle point to zero force three vertices. The sum relation supplies any missing intertwining. The unused parts carry only vertex values. Thus on each paired piece the four operators $A,B,C,U$ are two-by-two quaternionic matrices with entries in an abelian algebra of scalar functions, exactly as in the single-projection case.

## 3. Simultaneous pairing

Apply the [finite simultaneous splitting proof](../TernaryCube/Splitting.md), keeping spectral variables in place of discrete weights. We spell out the transfer since taking independent direct integrals for the three labels alone would not imply a common decomposition.

For each label separately use the six rays $h_{a,b}$ and (1) of that proof. Its barycentric argument now applies pointwise in the abelian blocks of Section 2. A single piece has a fixed ray. A paired piece has two distinct fixed rays $p,q$, a positive contraction $r$ with no eigenvalues zero or one, and a matching unitary from its $E$ space onto its $F$ space. In that identification its two-column isometry has upper part
$$
 U_r=[\,p\sqrt r\ \ q\sqrt{1-r}\,]
$$
and lower part $\bar U_r J$ where the bar conjugates only ray coefficients and $J$ is the two-by-two matrix in (1) there. All changes are Borel. In particular the two permutations of the barycentric array can be chosen from a finite ordered list, the right unitary in the full-rank column change is given by a left inverse pointwise, and its determinant phase is absorbed into the matching. Rank-one cases split into single rays.

For paired pieces at different labels let $Z$ be the overlap of their inclusions into $E$ and $W$ the overlap into $F$ using the matchings. Orthogonality of the two ranges gives four linear equations in $Z,W$ with left and right weights functions of $r,r'$. Their scalar system at $t,t'\in(0,1)$ is
$$
 z M+w J^*\bar M J=0,\qquad M=U_t^*U_{t'}',
$$
using primes for the other ray pair. By Section 2 of the finite proof this has full column rank unless the two pairs omit the same ray of the same basis, or both pairs use different bases internally and have distinct first rays, distinct second rays and $t=t'$. This follows because the nonzero overlap matrix must be proportional to a unitary for a nontrivial kernel. The localization rule transfers all these exclusions to the operators by exhaustion inside $(0,1)$. In the second allowed case both overlaps intertwine the weights. For a single against a pair the overlap must vanish unless the single ray is the omitted one, by testing against the two positive square-root coefficients, which have dense ranges.

Thus the closed spans for each omitted ray, the sector of pairs using different bases and the leftover single sectors reduce all three measurements as in Section 2 there. The projections onto these closed spans are joins in the von Neumann algebra. At each label the omitted-ray span consists of its paired part plus a subspace of its single part for that ray, while the different-bases span consists wholly of pairs of that type. On the leftover single sectors the finite ray partition argument of [orientation reduction, Section 3](../PhysicalTernary/Unbiased.md) works with arbitrary multiplicities and gives ordinary triples.

On an omitted-ray sector use $P'_i,Q'_i,A_c,B_c,C_c$ of Section 3 of the finite proof. Their block identities and off-diagonal cancellations are finite sums and hold unchanged. On the common index $i$ and with $c\ne i$, $C_cC_c^*=A_c(I-A_c)$ and $C_c^*C_c=B_c(I-B_c)$ have zero kernel, though they need not be bounded below. Thus the polar partial isometry is a unitary between the two parts. It intertwines $B_c,A_c$ since $A_cC_c=C_cB_c$. The remaining label has complementary weights and opposite cross term. We obtain a common six-dimensional matrix form over the abelian algebra of $A_c$.

On the different-bases sector the two arrays of projections of Section 4 there still commute jointly by the three-row argument. The weight operators on $E$ coincide across labels by the intertwining just proved, summing the overlaps over the finitely many ray pairs. They commute with both arrays. Write $V_c$ for the matching from $E$ to $F$ at label $c$. Between any two fixed ray-pair pieces at labels $c,d$ the overlap $Z$ is the product of the corresponding commuting projections. In the allowed case $M$ has zero diagonal and off-diagonal entries equal to fixed nonzero constants times $\sqrt{t(1-t)}$ at equal weights. As both overlaps intertwine weights, the operator equations cancel this injective factor and give $W=\lambda Z$ for a constant phase (or both zero). In the excluded cases both vanish. Consequently each $V_c^*V_d$ is scalar on each common permutation sector. Use $V_0$ as the identification throughout. The other phases on the lower row preserve quaternionic lines as in the finite proof. This too gives common six-dimensional matrices over an abelian algebra.

In these descriptions the identification between orientation spaces belongs to the generated von Neumann algebra, as do the weight operators and sector projections. Together with the coordinate matrix units this supplies all matrix units of each displayed block, with arbitrary bounded Borel functions of its weight. In particular all scalar matrix fibers are exact finite triples of the classified kinds (up to spectral null sets). This proves the claimed polynomial norm bound for exact triples.

## 4. Parents and stability

Every finite fiber has visibility at least $\eta_0$ by the finite theorem. Parents can be chosen measurably without any selection assumption. In the compact space of normalized six-dimensional parents use a finite net of mesh tending to zero, and take the first element at each weight with marginal inequalities valid up to an additive error tending to zero. The net in maximum effect norm of mesh $1/n$ suffices with error $9/n$. These choices are Borel and give parents in the generated von Neumann algebra by the preceding matrix units. Use the same argument in dimension three. A weak operator cluster point gives an exact parent at $\eta_0$ there.

One can in fact choose **one polynomial parent** for all the approximately constrained triples at a fixed tolerance. We give the details. Let $\mathcal A$ be the universal unital $C^*$-algebra for the exact relations $e=0,m\le L$ and ternary projectivity. Concretely complete the polynomials modulo the null space of the supremum norm over exact triples. It suffices to take separable spaces in this supremum by restricting to cyclic subspaces. The generating triple obeys the exact relations by the direct product construction. Represent $\mathcal A$ universally, so all its bounded linear functionals are linear combinations of vector functionals. By the preceding proof there is a parent $(G_\tau)$ at $\eta_0$ in $\mathcal A^{**}$, identified with this representation's von Neumann closure.

By Kaplansky density approximate the 27 positive contractions $G_\tau$ simultaneously by positive contractions in $\mathcal A$ in the strong operator topology. Thus for every $\gamma>0$ there exist positive contractions $H_\tau$ in $\mathcal A$ with
$$
 \Big\|\sum_\tau H_\tau-I\Big\|<\gamma,\qquad
 \sum_{\tau\ni i}H_\tau\ge\eta_0 P_i-\gamma I
$$
for every labeled outcome projection $P_i$ (here $i$ ranges over all nine). Indeed consider in the real Banach space of tuples of self-adjoint elements the convex set of normalization residuals and nine marginal residuals, subtracting independently an arbitrary positive slack in each marginal residual. Zero belongs to its weak closure by approximating the exact positive slacks in the von Neumann algebra as well. Hahn-Banach gives norm closure.

Correct normalization by adding $(I-\sum_\tau H_\tau)/27$ to every effect. Mix the corrected tuple with the uniform parent $I/27$ using any sufficiently small fixed positive mixing weight, then take $\gamma$ sufficiently small. For $0<\epsilon<\eta_0$ this makes all effects strictly positive and all marginal residuals at $\eta_0-\epsilon$ strictly positive. Indeed the uniform parent contributes $I/3$ to each marginal, the normalization correction costs at most $\gamma/3$ there, and the mixed target coefficient before errors can be kept above $\eta_0-\epsilon$. Approximate by self-adjoint polynomials and correct their sum again by the same formula. This preserves strictness for sufficiently accurate approximations, and now normalization is a polynomial identity.

The same polynomials work for some $\delta>0$ under $e\le\delta,m\le L+\delta$. Otherwise take a sequence with $\delta$ tending to zero violating one fixed inequality, passing to a subsequence. In the product of their operator algebras modulo sequences tending to zero in norm, the generators give an exact triple. Represent the quotient faithfully. The strict inequalities in $\mathcal A$ must persist in this representation, contradicting the chosen violations since positivity with a strict margin in the quotient implies eventual positivity of representatives.

For a matrix polynomial use the same product quotient. The norm there is the limit superior of the individual norms, also at fixed matrix amplification by the entrywise identification of the quotient. Section 3 bounds this by the stated finite maximum. The reverse inequality follows by including exact triples, and the balanced triple proves sharpness for visibility. $\square$
