# A jet certificate and odd descent for inseparable tensor orbits

This extends *Fixed signs on non-open orbits by rational parametrization and square classes* to non-smooth stabilizer schemes, including comparisons with no nonidentity geometric automorphism and a nonzero infinitesimal stabilizer. It also removes the need to write a large purely inseparable fiber algebra when the parameter coordinates are given by common Frobenius roots.

Let $k=\mathbb F_3$, let $G$ be a product of general linear groups acting on a based tensor diagram space $W$, and put $O=Gx$ with its reduced orbit structure. Use the scheme-theoretic stabilizer $H$ without finite-field equations and let $H_0=H_{\mathrm{red}}$, **not** necessarily connected. Define $D=3^e$ so that $e$-fold Frobenius on $H$ factors through $H_0$. Such $e$ exists because the nilradical is nilpotent. Work with a promised upper bound on $e$.

**Theorem.** Keep the rational parametrization and section or explicit odd-degree generic fiber hypotheses of the preceding result. No smoothness assumption on $H$ is needed. The same procedure with the jet minor below recovers exactly the determinant characters restricting to squares of $k$-defined characters on $H_0$, and their values on a nonempty rational comparison. In particular this gives the complete sign coset if the component group has odd order. The new cost is $N^{O(D)}$ for input length $N$, with the previous randomized polynomial factor computations and one initial ordinary decision. In particular bounded height suffices even if the infinitesimal stabilizer has exponential length.

## A rank test separating the orbit from its boundary

At $w\in W$ write $g=I+Z$ using independent matrix variables in each group factor. Expand
$$
\delta_w(Z)=(I+Z)w-w
$$
through total degree $D$ in $Z$, expanding inverse matrices by the finite geometric series where needed. Form $J_D(w)$ with columns indexed by monomials of degrees $1$ through $D$ in the coordinates of the increment. Each column records the coefficients of that monomial evaluated at $\delta_w(Z)$, modulo terms of degree greater than $D$. Let $K_D(w)$ use only columns of degree at least two. Both matrices have polynomial entries in $w$ and size $N^{O(D)}$.

For every $w$ the difference
$$
\operatorname{rank}J_D(w)-\operatorname{rank}K_D(w)
$$
is at most the geometric orbit dimension at $w$. Indeed it is the dimension of the cotangent space at $w$ of the reduced orbit modulo linear parts of functions whose pullbacks vanish to order greater than $D$ at the identity. To see this, the reduced orbit is smooth and locally closed, so the ambient polynomial coordinates centered at $w$ generate its maximal ideal locally. They therefore represent every truncated local function, and the columns of degree at least two represent the square of the maximal ideal. This description also shows that the ranks are constant on each geometric orbit by change of coordinates and translation of the orbit parametrization.

At $w=x$ the difference is exactly $\dim O$. We give a local proof over the algebraic closure. Factor the orbit map as
$$
G\longrightarrow \widetilde O=G/H_0\xrightarrow{p}G/H=O.
$$
The first arrow is smooth since the reduced group over a perfect field is smooth. Here we use the standard homogeneous-space description of an algebraic group orbit as the fppf quotient by its scheme stabilizer. The Frobenius power map on $G$ followed by the quotient to the Frobenius twist of $\widetilde O$ is invariant under right $H$, by the definition of $D$. It descends to $O$, and composing with $p$ gives relative $D$-power Frobenius on $\widetilde O$. Thus the $D$th power of every local function upstairs comes from downstairs, and the same holds for maximal ideals. Explicitly the twisted copy of the local function pulls back by relative Frobenius to its $D$th power.

If a local function $u$ at $x$ pulls back to order at least $D+1$ on $G$, then $p^*u$ has order at least $D+1$ upstairs, since smooth pullback preserves order in regular parameters. Raising an expression in the $(D+1)$st power of the upstairs maximal ideal to the $D$th power now gives $u^D\in\mathfrak m_x^{D+1}$ by injectivity of pullback. Regularity of $O$ implies that a nonzero linear part of $u$ would give order exactly $D$ for $u^D$. Thus $u$ has zero linear part, proving equality of the rank difference.

Choose a nonvanishing minor of $J_D$ at $x$ of size its rank there, or make the choice at a generic translate if a particular chart requires it. The minor vanishes on the whole boundary of $O$ in its closure. Indeed neither matrix rank can increase on the boundary. If the first rank were unchanged, the difference would be at least $\dim O$, contradicting the strictly smaller orbit dimension there. This last argument uses a minor of the **full** matrix, not semicontinuity of a difference of ranks.

## Orientation survives the infinitesimal thickening

For a requested determinant character $\chi$, a $k$-defined square root $\psi$ of $\chi|_{H_0}$ extends to a square root on $H$. With $F^e$ the ground-field Frobenius of power $D$, take
$$
\Psi=(\psi\circ F^e)\chi^{(1-D)/2}.
$$
Indeed $(\psi\circ F^e)^2=\chi^D$. Conversely restriction gives a root on $H_0$. Thus the square-character test sees no new obstruction from the infinitesimal part.

Here are the details linking this observation to the parameter test. Write $\pi: \mathbb A^m\dashrightarrow\overline O$ for the given parametrization and let $B$ be the numerator of the chosen jet minor at $\pi(t)$, multiplied by its common denominator for the chart. On the principal open $B\ne0$ we have an actual map to $O$. The associated line bundle of $\Psi$ for the pulled-back fppf $H$-torsor is trivial on this open by factoriality. As in the preceding argument its trivialization supplies a unit $u(t,g)$ for $gx=\pi(t)$ with $u(t,gh)=u(t,g)\Psi(h)$. The invariant unit $\chi(g)/u(t,g)^2$ descends to a constant times a product of integer powers of the factors of $B$.

Substituting a rational section, or taking the determinant norm over an odd-dimensional generic parameter algebra after base change to $k(G)$, gives rational functions $F_j$ on $O$ from these factors. Consequently some binary exponents satisfy
$$
\chi(g)\prod_j F_j(gx)^{a_j}\in k^\times k(G)^{\times2}.
$$
Conversely a square relation produces a square root on $H_0$: if the left side is $c q(g)^2$, the ratio $q(gh)/q(g)$ is constant in $g$ for fixed geometric $h\in H_0$ because it squares to $\chi(h)$. Local evaluations avoiding poles make this a regular character, with descent to $k$ by uniqueness of the ratio. The preceding formula extends it to $H$. All square relations are found by parity of polynomial valuations, and comparing the displayed expressions at independently sampled regular translates of the two inputs over an odd-degree extension reads the signs by the field norm. The factorization and evaluation costs are those of the preceding note with the enlarged minor. The connected double-cover argument and odd-index transfer apply on $H_0$ since $H(k)=H_0(k)$.

## A compressed substitute for a section

Independently of the jet bound, suppose the formulas for $\pi$ are over $k$ and we know a rational tuple $v$ on $O$ with
$$
\pi(v)=F^b(y_{\rm gen})
$$
at the generic orbit point. Denominators are required to be nonzero. This is a lift of a Frobenius power, not necessarily a lift of the generic point. For each irreducible factor $p_j$ of $B$ simply take $F_j=p_j(v)$. Indeed substitute $(v(gx),F^b(g))$ in the unit identity above. This introduces $\chi(g)^{3^b}$ instead of $\chi(g)$, which has the same square class. All other steps remain unchanged. There is no cost proportional to the degree of the field extension obtained by adjoining simultaneous roots of the coordinates of $v$. As before the specified formulas must have polynomially bounded degrees and sizes for polynomial cost.

For example let $G=\mathbb G_m^l$ act by cubing each multiplier on its own coordinate. The stabilizer at the all-ones point is $\mu_3^l$ of length $3^l$, with just the identity as geometric point. The ordinary orbit differential is zero, but degree-three jets recover every coordinate since the increments are $w_i Z_i^3$. For the parametrization by coordinate cubes one may take $v$ equal to the coordinate tuple itself. The generic fiber degree is $3^l$ and there is no rational section, since an individual coordinate is not a cube in the rational function field. This action is also the restriction of the threefold tensor power on a list of one-dimensional vertices. The example illustrates the two distinct compressions rather than hardness of the underlying comparison.

## Audit and scope

In the previous square-class argument the odd algebra norm is valid even for nonreduced algebras: it is the determinant of multiplication on the entire algebra, sends scalar units to their dimension-th powers and preserves products. The generic denominators must be units, including those of the parametrization, as stated there. The argument using a character of the stabilizer requires a root over $k$; a geometric root by itself does not give the claimed equations over $k$. The earlier smoothness hypothesis entered the differential rank test and the presentation of the orbit torsor. The jet argument replaces the former and fppf descent suffices for the latter.

What remains missing for unrestricted rigid comparisons is an efficiently described parameter lift, even allowing this Frobenius variant, or a way of computing the same divisor relations without it.
