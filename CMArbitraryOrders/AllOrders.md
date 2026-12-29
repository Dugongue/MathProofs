# Independent CM coordinates for arbitrary quadratic orders

Consider [ProofAtlas v36, rank 160](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) for a fixed product of compact Shimura curves over $\mathbb Q$, each attached to an indefinite quaternion division algebra at maximal order level. The curves may be repeated.

**Theorem.** If at each step the CM fields of the coordinates are pairwise distinct and every absolute order discriminant tends to infinity, the Galois orbits over $\mathbb Q$ equidistribute on the product. This is unconditional and allows completely overlapping conductors. In fact any one coordinate equidistributes conditionally, uniformly on every attained fiber of the remaining coordinates.

For a sequence of the type in the question, the discriminant growth here follows from the avoidance hypothesis. There are only finitely many points on the fixed curve of bounded order discriminant, and a fixed CM coordinate defines a proper special subvariety. The theorem does not resolve the general question.

Here is the quantitative assertion. Let $x$ on $Y$ have field $K$ of fundamental discriminant $-D$ and order $\mathcal O_f=\mathbb Z+f\mathcal O_K$. Put $\Delta=D f^2$. Allow a finite tuple $y$ of arbitrary auxiliary CM points on curves as above whose fields are all different from $K$, though they may repeat among themselves. Write $r$ for the number of distinct fields including $K$, and $(X,Z)$ for a uniform random conjugate of $(x,y)$. Set
$$
J=(2r)^{\omega(D f)+3},
$$
where $\omega$ counts distinct prime divisors. For every fixed finite Hecke–Laplace sum $\phi$ on $Y$ of area mean zero,
$$
\big\|\mathbb E[\phi(X)\mid Z]\big\|_p
 \ll_{Y,\phi,\varepsilon} J^{1-1/p}\Delta^{-\delta+\varepsilon}
 \qquad(2\le p\le\infty).
\tag{1}
$$
Here $\delta>0$ is absolute. One can take the smaller of $25/128$ and a common positive subconvexity saving in [Michel and Venkatesh, Theorems 1.1–1.2](https://arxiv.org/abs/0903.3591), reducing that saving below $1/4$ if necessary. Under temperedness and central Lindelöf for unitary cuspidal representations of degrees at most four over $\mathbb Q$, one may take $\delta=1/4$. Thus a fixed positive power of $\log\Delta$ auxiliary fields is allowed even unconditionally.

## 1. Primitive toric coefficients

Let $A_f=\operatorname{Pic}(\mathcal O_f)$. By reciprocity the conjugates of $x$ over $K$ form a packet indexed by $A_f$. Averages over this packet use probability measure. For $\chi\in\widehat A_f$ put
$$
W_f(\chi)=\mathbb E_{a\in A_f}\phi(a\cdot x)\overline{\chi(a)}.
$$
For now take $\phi$ a nonconstant joint eigenfunction, with cuspidal Jacquet–Langlands transfer $\pi$ to $\mathrm{GL}_2/\mathbb Q$. Write $d_B$ for the reduced discriminant of the quaternion algebra. Then $\pi$ has conductor $d_B$, and $\gcd(f,d_B)=1$ because at a division prime the maximal order cuts out the maximal quadratic order. We use the packet description and measure conventions of [Blomer, Brumley and Khayutin, §§3 and 7](https://arxiv.org/abs/2212.06280).

Let $c$ be the least ring conductor of $\chi$, so $c\mid f$. Equivalently the associated Hecke character of $K$, trivial on rational ideles and at infinity, is locally trivial on $R_{v_p(c)}^\times$, where
$$
R_j=\mathbb Z_p+p^j\mathcal O_{K,p},
$$
with each exponent minimal. Its conductor ideal has norm $c^2$. At a split prime the two character exponents are equal since the characters are inverses. At an inert prime the residue degree is two. At a ramified prime the ordinary conductor exponent, if positive, is even. Indeed the residue units are images of rational units, and for every $i\ge1$ the quotient $(1+\mathfrak p^{2i})/(1+\mathfrak p^{2i+1})$ is filled by $1+p^i\mathbb Z_p$ since $p^i$ has valuation $2i$ and the residue degree is one. A character trivial on rational units cannot have last nontrivial layer there. The minimal ring exponent is therefore half the ordinary exponent in this case.

Consider first a packet at conductor $c$, at any orientation for which it exists. Put $Q=Dc^2$ and $\Theta_\chi=\operatorname{AI}_{K/\mathbb Q}\chi$. Then
$$
|W_c(\chi)|^2\ll_{Y,\phi,\varepsilon}
 Q^{-1/2+\varepsilon}
 \big|L(1/2,\pi\times\Theta_\chi)\big|.
\tag{2}
$$
Here one must use a formula permitting ramified characters. We detail the specialization of [File, Martin and Pitale, Theorem 1.1 and §7](https://arxiv.org/abs/1310.1765).

* A zero period satisfies (2) immediately. Otherwise local distinction and the requisite root number hold by the toric period criterion. Their condition (1.3) holds since $\pi$ has squarefree level. At a division prime the order-unit fixed representation is a character, and the local ring conductor is zero. At every finite split-algebra prime the test line is fixed by a maximal order cutting out $R_{v_p(c)}$. For a split quadratic algebra the unipotent translate in their §7.1 gives precisely this order, since conjugating a diagonal matrix by the shear with entry $p^{-v_p(c)}$ imposes equality of the two entries modulo $p^{v_p(c)}$. All these local lines agree up to torus translation with the packet test lines. Indeed each local lattice is $uR_j$ for $u\in K_p^\times$, $j$ determined by the multiplier order. Scale its maximal-order saturation to the unit ideal, divide by a unit in the lattice, and use that $\mathcal O_{K,p}/\mathbb Z_p$ has rank one. A unit exists also in the split case since two proper submodules cannot cover the lattice. A torus translation changes the period only by a phase. The weight at infinity is zero.
* The discriminant and character conductor factor in that theorem is $(Dc^2)^{-1/2}$. Conversion to probability normalization costs at most $O_\varepsilon(D^\varepsilon)$ by the quadratic class number formula and Siegel's lower bound, with possible ineffectivity. In the product multiplicative measure of [Blomer, Brumley and Khayutin, (3.5)](https://arxiv.org/abs/2212.06280), the torus quotient volume is proportional to $L(1,\chi_K)$, where $\chi_K$ is the quadratic field character. It is independent of $c$, since passing to the finite packet pushes forward the same torus probability. See also File, Martin and Pitale, (7.1), (8.2) and §8.4, for the torus volume in the period normalization. The archimedean and adjoint factors are bounded for the fixed eigenfunction. The omitted factors of the central value are confined to primes dividing $d_B$, with uniformly bounded reciprocal polynomials there. The remaining local factors at primes dividing $c d_B$ cost at most $C^{1+\omega(c d_B)}$ for a fixed $C$, absorbed into $O_\varepsilon(Q^\varepsilon)$. These facts give (2).

By the conductor-discriminant formula, $\Theta_\chi$ has arithmetic conductor $Q$ and fixed infinite type. The tensor product has analytic conductor $\ll_\pi Q^2$ by the [conductor bound for pairs](https://www.sciencedirect.com/science/article/pii/S0022314X97921429). If $\Theta_\chi$ is cuspidal apply Michel–Venkatesh Theorem 1.2 with $\pi$ fixed. If reducible, it is a sum of two characters and their twists of $\pi$ are bounded by Theorem 1.1. In both cases the central value is $\ll_{\pi} Q^{1/2-2\delta}$ in the unconditional range.

For the conditional version, [Ramakrishnan, Theorem M](https://arxiv.org/abs/math/0007203) gives an isobaric transfer in the cuspidal-pair case. Every constituent is unitary. Indeed all unramified product roots have modulus one under temperedness, and writing a constituent as a real norm twist of a unitary cuspidal representation therefore forces zero twist. The conductors multiply and the infinite type of the product is fixed. Its real gamma shifts with multiplicity are determined by taking the difference between the pole counts at $s$ and $s+2$. Applying central Lindelöf to each constituent gives $O_{\pi,\varepsilon}(Q^\varepsilon)$, and the same follows directly for the two twists in the reducible case. The stronger inputs are the ones in [Local operator bounds](../LocalOperatorBounds/LocalOperators.md) and [the weighted disc criterion](../WeightedDiscCriterion/Subconvexity.md), with their external hypotheses retained.

Thus (2) gives $|W_c(\chi)|\ll Q^{-\delta+\varepsilon}$ in either range.

## 2. Propagation of a nonprimitive character

The following step avoids charging $f$ in the analytic conductor when only $c$ belongs there. Use the same torus probability and character at all depths. At $p\mid f/c$ keep every other local coordinate fixed. Up to a common torus multiplier use the lattices $R_j$, $0\le j\le b=v_p(f)$, leading to the original vertex of the Hecke tree. Write $V_j$ for the resulting twisted torus integral. Set $a=v_p(c)$. For $j<a$, $V_j=0$ by translation by a unit stabilizing the point on which $\chi$ is nontrivial.

Let $\lambda_p=\sqrt p(\alpha+\alpha^{-1})$ be the unnormalized Hecke eigenvalue. Then
$$
p V_{j+1}=\lambda_p V_j-V_{j-1}\qquad(j\ge\max(1,a),\ j<b).
\tag{3}
$$
Indeed all $p$ deeper neighbors at positive depth $j$ have equal integrals, since $R_j^\times$ permutes them transitively and $\chi$ is trivial there. The remaining neighbor is the parent. At depth zero when $a=0$ one has
$$
(p-\chi_K(p))V_1=(\lambda_p-\eta_p)V_0,\qquad |\eta_p|\le2.
\tag{4}
$$
Here the $1+\chi_K(p)$ horizontal neighbors are torus translates and contribute phases. For the counts, the index-$p$ sublattices correspond to lines modulo $p$. At depth zero the nonunit lines are ideals in the quadratic residue algebra. At positive depth $j$ the unique exceptional line is generated in an integral basis $1,p^j\tau$ by $p^j\tau$, yielding $pR_{j-1}$. Each other line lifts to a unit times $R_{j+1}$. The argument counts local vertices before projection and therefore includes multiplicities.

Put $\theta=7/64$ by [Kim–Sarnak and Blomer–Brumley](https://arxiv.org/abs/1003.0559) or $\theta=0$ conditionally, so $\max(|\alpha|,|\alpha^{-1}|)\le p^\theta$. For $U_n=p^{n/2}V_{a+n}$, the recurrence has coefficients $\alpha+\alpha^{-1},-1$, and (3) or (4) gives $|U_1|\le C p^\theta |U_0|$. Its fundamental solution
$$
P_n=\sum_{i=0}^n\alpha^{2i-n}
$$
satisfies $P_{-1}=0$ by convention, $P_0=1$ and $P_{n+1}=(\alpha+\alpha^{-1})P_n-P_{n-1}$ by direct subtraction. This is [ChebyshevPolynomial, step and pair](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AutomorphicForms/GeneralLinear/NumberFields/AutomorphicForms/ClassicalNewformParameters/ChebyshevPolynomial.lean). Consequently $U_n=P_{n-1}U_1-P_{n-2}U_0$ for $n\ge1$ and
$$
|V_{a+n}|\le C'(n+1)p^{-n(1/2-\theta)}|V_a|.
$$
This also covers coincident roots. Apply this successively at every excess prime. Absorbing the divisor factors into $(f/c)^\varepsilon$ gives
$$
|W_f(\chi)|\ll_{\phi,Y,\varepsilon}
 (f/c)^{-1/2+\theta+\varepsilon}(Dc^2)^{-\delta+\varepsilon}
 \le \Delta^{-\delta+\varepsilon}
\tag{5}
$$
since $2\delta\le1/2-\theta$. The statement is uniform in every character, including the trivial one.

## 3. Simultaneous independence and its cost

We include the projection argument for clarity. Use one ring class field $L_i$ for each distinct field $K_i$, using the lcm of its conductors, with $K_1=K$. The first group $\operatorname{Gal}(L_1/K_1)$ is $A_f$. The Galois group of the compositum of the $L_i$ over the compositum of the $K_i$ embeds into the product of their class groups. Its image is stable under the distinct quadratic signs of the multiquadratic group $U=\operatorname{Gal}(K_1\cdots K_r/\mathbb Q)$, since conjugation inverts classes. Its first projection contains $2A_f$ by lifting over $K$ and squaring.

Set $\ell=1+\lfloor\log_2 r\rfloor$. Apply $1+h$ to this stable subgroup, choosing $h\in U$ with positive first sign. This doubles the first coordinate and kills each negative coordinate. Given $s>0$ remaining rival signs, each is nontrivial on the kernel of the first sign. Uniform choice leaves $s/2$ in expectation, and the identity leaves all $s$. Thus one can leave strictly fewer than $s/2$, reducing the count including the first sign to at most $\lfloor(s+1)/2\rfloor$. After at most $\ell-1$ steps only the first coordinate remains. Hence $H=2^\ell A_f$ can act on $x$ independently of all observations. This integral version of [isotypic projection](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/Foundations/RepresentationTheory/SumsOfLinearCharacters/IsotypicProjection.lean) retains the cost of clearing denominators.

We claim $[A_f:H]\le J$. The maximal-order class group has $2$-rank at most $\omega(D)$. Indeed for a class of order dividing two, choose an ideal $\mathfrak a$ with $\bar{\mathfrak a}=u\mathfrak a$. The norm of $u$ is one, so write $u=b/\bar b$ by Hilbert 90. Then $b\mathfrak a$ is conjugation invariant, leaving only ramified primes modulo rational principal ideals, each needed at most once.

The kernel of $A_f\to A_1$ is a quotient of the product over $p^b\parallel f$ of $R_0^\times/R_b^\times$, by the finite idele description. At odd $p$ the kernel after reduction modulo $p$ is a $p$-group. The remaining quotient is cyclic of order $p-1$ or $p+1$ at split or inert primes, and a $p$-group at ramified primes. This adds at most one generator modulo two for each odd prime dividing $f$ but not $D$. At two, the index down to depth $\min(2,b)$ is at most six by the path counts. Below depth two the logarithm identifies the additional quotient with a quotient of $4\mathcal O_{K,2}/4\mathbb Z_2$, cyclic at finite depth. Thus two adds at most three generators. Since ranks modulo two are subadditive in an exact sequence, $|A_f/2A_f|\le 2^{\omega(Df)+3}$. Each further doubling quotient is an image of this first one, proving the claim.

Finally averaging over $H$ preserves the joint law and fixes $Z$. It retains exactly the characters trivial on $H$. On each first-coordinate packet its $L^2$ norm on $\phi$ is bounded by $\sqrt{J}$ times the uniform bound (5) by Parseval. The supremum norm is bounded by $J$ times (5) by summation. The first marginal is a mixture of at most two uniform packet laws over $K$. Interpolation and contraction of conditional expectation prove (1), first for one eigenfunction and then for finite sums.

For $r\le(\log\Delta)^u$ with fixed $u>0$, we have $J\le\Delta^{u+o(1)}$ since $\omega(Df)!\le Df\le\Delta$. Thus (1) gives uniform convergence on all attained fibers for $u<\delta$, and against all bounded-by-one tests of the observations for $u<2\delta$ by Cauchy–Schwarz. The continuous version follows from uniform density of joint spectral sums by smoothing and elliptic spectral expansion on the compact curve. For fixed products replace one factor at a time by its mean and use density of sums of product tests. This proves the theorem.

