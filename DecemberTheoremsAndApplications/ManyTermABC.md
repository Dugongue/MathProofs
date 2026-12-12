# An effective many-term abc inequality and a two-point bound for diagonal curves

**Status.** We derive an explicit coefficient for the many-term radical inequality from the claimed [OpenAI, *Vojta’s conjecture and strong Bombieri–Lang*, Theorem A and the slope argument in §14](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). The new step in this derivation is a logarithmic determinant using all constant relations at once. Compare [Brownawell and Masser, *Vanishing sums in function fields*](https://doi.org/10.1017/S0305004100066184) for the function-field precedent and [Granville, *On the number of solutions to the generalized Fermat equation*, pp. 201–202](https://dms.umontreal.ca/~andrew/PDF/GenFerm.pdf#page=5) for the arithmetic conjectures. The deductions are informal. The coefficients below are sufficient bounds with no assertion of optimality or independent verification of the input manuscript.

## Statements

Write $r\ge3$, $A_r=\binom{r-1}{2}$, and use absolute logarithmic Weil heights. Suppose
$$
P=[x_1:\cdots:x_r],\qquad \sum_i x_i=0,\qquad \sum_{i\in I}x_i\ne0\quad(\varnothing\ne I\subsetneq\{1,\ldots,r\}).
$$
For $F=\mathbb Q(P)$ let $\delta_F=\log|\operatorname{Disc}F|/[F: \mathbb Q]$. Let $R_F(P)$ be the sum of $\log N\mathfrak p$ over finite primes at which the valuations of the coordinates are not all equal, divided by $[F: \mathbb Q]$. Use coordinates defined over $F$. These conditions are invariant under common rescaling.

1. **Many-term radical inequality.** Given $r,d$ and rational $\epsilon>0$ one can compute $C(r,d,\epsilon)$ such that, for every such $P$ of degree at most $d$,
   $$ h(P)\le (A_r+\epsilon)\big(R_F(P)+\delta_F\big)+C(r,d,\epsilon). $$
   There is no remaining exceptional subset inside the stated locus.
2. **Granville’s generalized abc hypothesis.** For primitive nonzero integer tuples with zero sum and no proper zero subsum this gives
   $$\max_i |x_i|\le C'\operatorname{rad}(|x_1\cdots x_r|)^{A_r+\epsilon}.$$
   In particular the four-term exponent here is $3+\epsilon$ and the six-term exponent is $10+\epsilon$. Requiring only a common gcd of one permits shared factors among proper subcollections.
3. **Mixed exponents.** Fix nonzero integers $a_1,\ldots,a_r$. One can list all solutions
   $$\sum_i a_i u_i^{k_i}=0,\quad \gcd(u_1,\ldots,u_r)=1,\quad |u_i|\ge2,\quad k_i\ge2,\quad \sum_i1/k_i<1/A_r$$
   with no proper zero subsum, even with the exponents varying. For example for four terms the test is $\sum 1/k_i<1/3$.
4. **Two powered points, uniformly in the line.** Given $d$ one can compute $k_0(d)$ such that for every common exponent $k>k_0(d)$ and all $a,b,c\in\mathbb C^\times$, the line $aX+bY+cZ=0$ contains at most two distinct points
   $$[X:Y:Z]=[u^k:v^k:w^k],\qquad uvw\ne0,\qquad [\mathbb Q(u/w,v/w):\mathbb Q]\le d.$$
   The fields of the different root points may vary. For $d=1$ this gives the large-exponent assertion of [Granville, Conjecture 2](https://dms.umontreal.ca/~andrew/PDF/GenFerm.pdf#page=6) in powered projective coordinates. For odd $k$ the rational projective root point is then unique for each image. For even $k$ independent signs can give several root points above one image.
5. **Uniformity across all common exponents in a fixed field.** For each number field $K$ of degree at most $d$, all $k\ge4$ and all nonzero coefficients, the number of nonzero-coordinate projective $K$-points of $a u^k+b v^k+c w^k=0$ is bounded by a computable constant depending only on $d$. This bound is per exponent. Allowing different exponents for different points is another question, as [Granville’s Theorem 1](https://dms.umontreal.ca/~andrew/PDF/GenFerm.pdf#page=6) illustrates.

## A logarithmic determinant on every subvariety

Let $Y$ be any positive-dimensional integral subvariety of the hyperplane meeting the open set in the statements. Work over $\mathbb C$ and take a smooth projective resolution $f:V\to\overline Y$ on which the reduced inverse image $D$ of the coordinate hyperplanes has simple normal crossings. Put $H=f^*\mathcal O(1)$, a big globally generated bundle. The coordinate sections $s_i$ of $H$ have no common zero. Write $\Omega=\Omega_V^1(\log D)$. We prove there is an injection
$$H\longrightarrow\Omega^{\otimes p},\qquad 1\le p\le A_r.$$

**Rank.** Let $q$ be the dimension of the constant span of the $s_i$, so $2\le q\le r-1$. Choose a basis of the space of their constant relations, of dimension $t=r-q$. For each basis vector $a$ form the row $(a_1s_1,\ldots,a_rs_r)$ in a rational frame of $H$. Every row sums to zero. At the generic point differentiate the rows with respect to a separating transcendence basis. Write $W_j$ for the function-field span of the rows and all their derivatives of order at most $j$. Initially the rank is $t$ since every $s_i$ is generically nonzero.

If growth stops, the space is stable under all these derivations. A reduced row echelon basis is then constant. Indeed the derivatives of each basis row lie in the space and vanish at all pivots, hence vanish identically. If the rank is below $r-1$, its constant annihilator contains a vector $z$ with entries not all the same. For every constant relation $a$, the componentwise product $z a$ is then again a relation. By iteration and interpolation, multiplication by the indicator of each level set of $z$ preserves the relation space. Apply this to the all-ones relation. One obtains a nonempty proper zero subsum on $Y$, a contradiction. Thus the ranks grow by at least one per step until reaching $r-1$.

Select $r-1$ independent rows from derivatives of the original relation rows. Starting with the $t$ original rows, the remaining $q-1$ can be selected with successive orders at most $1,\ldots,q-1$. Their total order is at most $\binom q2\le A_r$. Among all independent selections take one of least total order $p$. It is positive, since $q\ge2$. Derivatives in any local vector fields can be expanded in the chosen partials through the indicated orders, with function-field coefficients. Hence a determinant of smaller total order always vanishes, for arbitrary such vector fields.

**Gluing and division.** Keep the chosen relation for each row and its derivative order. Replace the derivatives in each row by the successive application of that many variable local logarithmic vector fields. Delete one column and take the determinant. The result is multilinear over regular functions in the $p$ vector fields. Every term involving a derivative of a scalar multiplier has lower total order on the original rows and vanishes by minimality. Likewise a change of frame of $H$ scales the determinant as a section of $H^{r-1}$, because all terms hitting the change-of-frame factor with a derivative vanish. The construction therefore defines a section of
$$H^{r-1}\otimes\Omega^{\otimes p}.$$
It is generically nonzero by the chosen independent rows, since at the generic point logarithmic vector fields span all vector fields. Each row still sums to zero, so deletion of any other column changes the determinant by at most a sign.

At any given point delete a column $i$ with $s_i$ a unit in a local frame. Logarithmic derivations preserve the ideal of each $s_j$, because its divisor is supported on $D$ and locally its equation is a unit times a monomial in boundary parameters. Every remaining column is consequently divisible by its $s_j$. We may divide the tensor by $\prod_{i=1}^r s_i$ everywhere. This yields a nonzero section of $H^{-1}\otimes\Omega^{\otimes p}$ as asserted.

**Slope bound.** Put $P_V=K_V+D$. The injection of a big line gives bigness of $P_V$ by [Campana–Păun as presented by Schnell, Theorem 1](https://arxiv.org/pdf/1704.03034). For each movable curve class $\gamma$, the maximal slope satisfies
$$
H\cdot\gamma\le p\,\mu_{\max,\gamma}(\Omega)\le p\,P_V\cdot\gamma.
$$
The first inequality uses [Greb, Kebekus and Peternell, Theorem 4.2](https://arxiv.org/pdf/1408.4308) on tensor products. For the second, saturate a subsheaf and use [Campana and Păun, Theorem 1.3](https://arxiv.org/pdf/1508.02456) on the determinant of its torsion-free quotient. That determinant has nonnegative degree on $\gamma$, so the subsheaf’s degree is at most $P_V\cdot\gamma$. Dividing by rank preserves this upper bound, which is nonnegative. By [movable cone duality of Boucksom, Demailly, Păun and Peternell](https://arxiv.org/pdf/math/0405285), $P_V-H/A_r$ is pseudoeffective. In particular $P_V-\alpha H$ is big for each rational $\alpha<1/A_r$, since $H$ is big. This follows the slope argument in §14 of the December manuscript, with the explicit tensor just constructed.

## Removing the exceptional sets effectively

Start from the whole hyperplane over $\mathbb Q$. At each step take an integral closed subvariety over $\mathbb Q$ meeting the specified open and resolve as above, over $\mathbb Q$. If the subvariety is not geometrically integral, the geometric components are conjugate and the calculation applies on each component of the smooth model. Bigness descends by base change for spaces of sections. Theorem A allows an integral source without geometric integrality. Resolution and all dense birational charts used here can also be found by searching for projective equations and morphisms with the required smoothness, normal crossings and inverse identities on dense opens.

Choose rational $\alpha$ strictly between $1/(A_r+\epsilon)$ and $1/A_r$. Write $H$ also for the pullback on this rational model, with height the given projective height $h(P)$. By bigness there is a nonzero section $s$ of $mP_V-nH$ for some positive $m,n$ with $n/m=\alpha$. Search successive multiples by linear algebra. We record the effectivity of the inequality
$$h_{P_V}\ge\alpha h_H-C_0\qquad\text{off }s=0.$$
Take a very ample $L$ sufficiently large that $J=P_V+L$ is very ample, and present $h_{P_V}=h_J-h_L$. For the coordinates $v_i$ of $L$ and $u_j$ of $H$, the sections $s^e v_i^{em}u_j^{en}$ of $emJ$ are restrictions of forms in $J$-coordinates for all sufficiently large $e$ by Serre vanishing. Find the forms by increasing $e$. Away from $s=0$ their projective height is exactly $em h_L+en h_H$. Evaluation bounds it by $em h_J+C_1$ with computable $C_1$ using coefficient heights and the number of monomials. This proves the inequality.

Apply Theorem A with degree bound $d$, big bundle $H$ and tolerance $\alpha-1/(A_r+\epsilon)$. Use a projective model of the graph of $f$ and the coordinate product equation in the image for the contact test. Its generic support is $D$. At a point in the isomorphism open the field is $F=\mathbb Q(P)$, and reduction into the boundary occurs exactly where the projective coordinates have unequal valuations, apart from any omitted primes which can only lower the count. Combining inequalities gives
$$
h(P)/(A_r+\epsilon)\le R_F(P)+\delta_F+C_2
$$
outside a computable proper closed subset, including the complement of the chosen isomorphism open and the vanishing locus of $s$. Descend on that subset, discarding components contained in forbidden subsum loci. Dimension drops at every step. On zero-dimensional sets compute an upper bound for the heights of the finitely many geometric points directly. Taking the maximum of the resulting constants proves item 1. For a primitive integral tuple $h(P)=\log\max_i|x_i|$ and the count is exactly the logarithm of the radical, proving item 2.

## Mixed powers and varying exponents

Set $y_i=a_i u_i^{k_i}$, $B=\max |y_i|$, $L=\operatorname{lcm}(|a_1|,\ldots,|a_r|)$ and $\rho=\sum_i1/k_i$. The gcd of the $y_i$ divides $L$. Indeed at every prime some $u_i$ is a unit. The logarithmic height is thus at least $\log B-\log L$, and the radical of the primitive tuple is at most
$$\operatorname{rad}(|a_1\cdots a_r|)\prod_i |u_i|\le\operatorname{rad}(|a_1\cdots a_r|)B^\rho.$$

The strict bound $\rho<1/A_r$ has a computable uniform gap. More generally for $s$ remaining reciprocals with sum strictly below a positive rational $t$, if all denominators exceed $2s/t$, the gap is at least $t/2$. Otherwise choose one of the finitely many denominators $k\le2s/t$ with $1/k<t$ and recurse with $s-1,t-1/k$. For zero remaining terms use gap $t$. Taking the minimum proves the assertion. Choose $\epsilon$ small enough using this gap so $(A_r+\epsilon)\rho$ is bounded strictly below one. Item 2 now bounds $\log B$ effectively by rearrangement. Since $|u_i|\ge2$, both the bases and exponents are bounded. Exact finite search proves item 3.

## A uniform two-point theorem

**Small zero sums of high powers.** Fix integers $s\ge3$ and $D_0\ge1$. There is a computable threshold above which any minimal zero sum of $s$ signed terms $\pm z_i^k$ with nonzero roots in a common number field of degree at most $D_0$ has all ratios $z_i/z_j$ roots of unity. Minimality means no nonempty proper zero subsum. For $s=2$ the conclusion is immediate for every $k$.

Write $Q=[z_1:\ldots:z_s]$, $H_0=h(Q)$, $E=\mathbb Q(Q)$, and $P=[\pm z_1^k: \cdots:\pm z_s^k]$, $F=\mathbb Q(P)\subseteq E$. We have $h(P)=kH_0$. Every contact counted over $F$ lifts to a prime over $E$ where at least one ratio $z_i/z_s$ has nonzero valuation. Summing both the positive and negative parts of the finite valuations and using the product formula gives
$$R_F(P)\le [E:F]\cdot2\sum_{i<s}h(z_i/z_s)\le 2D_0(s-1)H_0.$$

There is also an effective estimate $\delta_F\le\delta_E\ll_{s,D_0}1+H_0$. The first comparison follows from the relative discriminant formula. For the second, choose an integral linear combination $\theta$ of the $s-1$ ratios with coefficients in $\{0,\ldots,D_0^2\}$ separating all embeddings of $E$. Each pair excludes at most one grid slice of size $(D_0^2+1)^{s-2}$, so a choice exists. It generates $E$ with $h(\theta)\le H_0+\log((s-1)D_0^2)$. If $a$ is the positive leading coefficient of its primitive minimal polynomial, $a\theta$ is integral and $h(a\theta)\le(D_0+1)h(\theta)$ by the minimal-polynomial height formula. The field discriminant divides the discriminant of this integral generator. Bounding conjugate differences by twice the product of the two local maxima with one gives the stated effective estimate.

By item 1 with $\epsilon=1$, $kH_0\le C_3 H_0+C_4$ with computable constants depending only on $s,D_0$. If any ratio is nontorsion then $H_0$ has a computable positive lower bound. For example enumerate degree-at-most-$D_0$ algebraic numbers of height at most one using the coefficient bounds from their minimal polynomials, allow a finite superset, discard zero and roots of unity and approximate the remaining positive heights from below. Thus a large enough $k$ forces all ratios to be roots of unity.

**Three points would force a circle contradiction.** Suppose three distinct powered points as in item 4 lie on the line. Normalize their rows to $(1,X_i,Y_i)$ with $X_i,Y_i$ themselves $k$th powers. Their root coordinates lie together in a field of degree at most $d^3$. The determinant vanishes. Partition its six signed permutation terms into minimal zero subsums. Take $k$ above the preceding thresholds for sizes three through six with $D_0=d^3$. Within each block the unsigned products have the same complex absolute value.

There cannot be a two-term cancellation between an even and an odd permutation. They differ by a transposition, so cancellation would imply a zero two-by-two minor after canceling their shared nonzero entry. Two distinct projective rows on a line with all three coefficients nonzero have no such minor since their cross product is proportional to the coefficient vector.

Three blocks of size two would require a mixed-parity pair, since there are three permutations of each parity. Thus there is one block or two. If there are two, the first block has unequal numbers of even and odd permutations. This holds automatically for size three, and for sizes two and four follows from the prohibition on a mixed-parity pair. The product of the three even unsigned terms equals the product of the three odd ones, since each matrix entry occurs once on each side. Taking absolute values and canceling therefore forces the two block magnitudes to be equal. In all cases the six products have equal absolute value.

Those products are $X_iY_j$ for $i\ne j$. Comparing with the same $j$ shows that the three $|X_i|$ are equal, and likewise the three $|Y_i|$. Yet $Y_i=-(a+bX_i)/c$, so the three distinct $X_i$ lie on two circles with centers $0$ and $-a/b$. Distinct centers permit at most two intersections. This contradiction proves item 4.

For item 5 above the threshold, each powered point has at most $w_K^2$ projective root points over $K$, where $w_K$ is the number of roots of unity in $K$. This is computably bounded in degree $d$ by the cyclotomic degree formula. Below the threshold, if two distinct powered $K$-points occur they define the line over $K$. The corresponding smooth diagonal plane curve has genus $(k-1)(k-2)/2\ge3$. Apply the computable bound $B(d,g)$ from [Computing a uniform bound for rational points in a family](UniformBounds.md) for each of the finitely many exponents. With fewer than two image points use the torsion bound alone. Taking the maximum proves the claim. $\square$
