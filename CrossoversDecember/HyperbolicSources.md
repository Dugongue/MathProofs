# Hyperbolic covers preserving morphism schemes

**Theorem.** Let $X$ be a smooth geometrically integral projective variety over $\mathbb Q$, of dimension $n\ge3$. There is a smooth geometrically integral cyclic cover $\pi:Z\to X$ over $\mathbb Q$ with ample canonical bundle, with $Z(\mathbb C)$ Brody hyperbolic, such that for every projective target $Y$, including singular and nonreduced targets, pullback gives an isomorphism
$$
\operatorname{Hom}_{<n}(X,Y)\ \simeq\ \operatorname{Hom}_{<n}(Z,Y).
$$
The subscript means that the image has dimension less than $n$. These are unions of components of the ordinary morphism schemes. In particular when $\dim Y<n$ there is no restriction. The isomorphisms include all infinitesimal deformations.

**Corollary.** For *any* smooth geometrically integral projective $X/\mathbb Q$ and any integer $b\ge0$ there is a smooth geometrically integral projective $Z/\mathbb Q$ with ample canonical bundle, Brody hyperbolic over $\mathbb C$, and a surjection $Z\to X$ inducing
$$
\operatorname{Hom}(X,Y)\ \simeq\ \operatorname{Hom}(Z,Y)
$$
simultaneously for every projective target of dimension at most $b$. The isomorphisms are natural in the target and preserve the distinction between constant and nonconstant morphisms. Thus any fixed-source decision problem asking for nonconstant maps to bounded-dimensional projective targets transfers unchanged to a fixed hyperbolic source.

For example, taking $X$ to be a product of projective spaces makes all its morphisms into projective targets of bounded dimension available from a single hyperbolic variety, without adding any further morphisms into those targets.

For hyperbolicity of cyclic covers see also [Yuchen Liu, Hyperbolicity of cyclic covers and complements](https://arxiv.org/abs/1601.07514). Here we use a sum of powers giving choices over $\mathbb Q$, with a separation argument in the spirit of the forests in [David Ganz, Stable maps of every degree and entire curves on a smooth hypersurface](https://hexagonmath.org/2612.01836v1). The mechanism preserving maps is independent of hyperbolicity. It works for every smooth cyclic cover branched along a smooth divisor from a positive power of an ample line bundle.

## 1. Constructing the cover

Embed $X$ by a very ample line bundle $A$ into $\mathbb P^p$. Choose $h=6p+4$ rational linear forms $L_i$ in linear general position such that for every forest on a subset of their indices with more than $2p$ edges, the ratios along its edges separate the points where all its vertex forms are nonzero.

Indeed for two distinct projective points with representatives chosen on affine charts, equality of the ratios requires one proportionality scalar per tree relating the evaluations at the two points. For fixed points and scalars these are independent linear constraints, one per vertex, on the linear forms. The number of vertices minus the number of trees exceeds $2p$, the dimension of the pair of points. Thus the incidence image has proper closure. There are only finitely many forests and rational choices are dense.

Choose $D>(h+1)^2$ large enough that $K_X+(D-1)A$ is ample. For nonzero rational $c_i$ take the cyclic cover, in the total space of $A$, of equation
$$
w^D=\sum_{i=1}^h c_i L_i^D.
$$
The system on the right is base point free. By Bertini choose the coefficients so its zero divisor on $X$ is smooth. That divisor is nonempty by ampleness. The cover is smooth and geometrically integral, the latter by Eisenstein at a geometric branch component. It is projective by finiteness, and the ramification formula gives $K_Z=\pi^*(K_X+(D-1)A)$. The cyclic action over the ground field is by the group scheme $\mu_D$.

## 2. Excluding entire curves

Suppose an entire curve maps to $Z(\mathbb C)$. Pull the equation back to $\mathbb C$, trivializing the pulled-back line bundle. We recall the following consequence of Cartan's second main theorem. In a relation among at most $h+1$ nonzero entire functions raised to the $D$th power with nonzero constant coefficients, each term has another term proportional to it, and the underlying functions in a proportional pair have constant ratio.

Indeed every term belongs to a minimal linear dependence among the powers, since it lies in the span of the other terms. Suppose a minimal dependence has $r+1\ge3$ members. They determine a linearly nondegenerate holomorphic curve into the relation hyperplane $\mathbb P^{r-1}$ after removing common zeros. The $r+1$ coordinate hyperplanes on it are in general position, and all intersection multiplicities are divisible by $D$, since even the removed common orders were divisible by $D$.

For a transcendental curve, [Cartan's second main theorem with truncation at $r-1$](https://www.degruyterbrill.com/document/doi/10.1515/dema-2023-0136/html) and the first main theorem give for its characteristic
$$
T(R)\le \frac{(r+1)(r-1)}{D}T(R)+o(T(R))
$$
outside the exceptional set, impossible. For a rational curve the multiplicities are divisible by $D$ also at infinity by the degree-zero divisor of each coordinate ratio and the absence of common zeros in reduced coordinates. Explicitly all pairwise differences of orders there are divisible by $D$, and at least one order is zero. If the degree is $e>0$, take the Wronskian of any $r$ coordinate sections on $\mathbb P^1$. These bases yield the same nonzero determinant up to scalars, of degree $re-r(r-1)$, by the transformation law of derivatives of orders $0,\ldots,r-1$. At each point omit a nonvanishing coordinate. Each vanishing coordinate of order $u$ contributes at least $u-(r-1)$ to the vanishing order. Hence
$$
re-r(r-1)\ \ge\ (r+1)e\big(1-(r-1)/D\big),
$$
again impossible. A constant projective curve cannot give the indicated minimal dependence either. This proves the consequence.

At least $h-p$ of the $L_i$ are not identically zero along the projected curve. Group these by constant ratios. At most one singleton is possible, since such a singleton must pair with $w$. Spanning trees inside the groups give more than $2p$ edges of constant ratios. The separation property makes the projection constant away from the discrete zeros of the participating forms, hence everywhere. The cover is finite, so the original curve is constant. This proves Brody hyperbolicity.

## 3. Descent of line bundles

Work over $\mathbb C$. We include the Lefschetz argument for the cover. Let $U$ be the complement of the branch divisor in $X$, with inclusion $j$. In the classical topology there is an exact sequence
$$
0\longrightarrow\mathbb Z_X\longrightarrow\pi_*\mathbb Z_Z
\longrightarrow j_!\mathscr L\longrightarrow0
$$
where $\mathscr L$ is the quotient on $U$ by the constant diagonal local system. Indeed the quotient has zero stalks on the branch locus and is locally constant on $U$. Higher direct images vanish by proper base change since the fibers are finite. The smooth affine variety $U$ has the homotopy type of a CW complex of real dimension at most $n$ by the affine Lefschetz theorem of Andreotti and Frankel. Poincaré duality with local coefficients gives $H_c^i(U,\mathscr L)=0$ for $i<n$. Consequently integral cohomology pulls back isomorphically for $i<n$. By Hodge decomposition the same holds for $H^i(\mathcal O)$ in those degrees. Since $n\ge3$, the exponential sequence and GAGA give
$$
\pi^*:\operatorname{Pic}(X)\overset{\sim}{\longrightarrow}\operatorname{Pic}(Z).
$$

Moreover over any local Artin $\mathbb C$-algebra $B$ with residue field $\mathbb C$, every line bundle on $Z_B$ is the pullback of one on $X_B$. Use induction along small extensions of $B$. For an extension with kernel $I$ annihilated by the maximal ideal, the obstruction to lifting the bundle downstairs lies in $H^2(X,\mathcal O_X)\otimes I$, by the exact sequence of units with kernel $1+I\mathcal O_X$. The obstruction vanishes after pullback and therefore already downstairs. Differences between lifts come from $H^1(\mathcal O)\otimes I$, where pullback is surjective. This adjusts the chosen lift to give the required line bundle on $Z_B$.

## 4. Descent of every map of smaller image dimension

Embed $Y$ in projective space. For a map $f:Z_B\to Y_B$ as above write $f^*\mathcal O(1)=\pi_B^*M_B$. On the special fiber $M$ is nef by finite surjectivity, and $M^n=0$ by the image dimension condition. Thus
$$
H^0(X,M\otimes A^{-i})=0\qquad (i>0).
$$
Indeed otherwise $M$ would be the sum of an ample class and an effective divisor and hence big, contradicting the zero top self-intersection of a nef line bundle. Successive layers of the maximal ideal give the same vanishing over $B$.

Since $\pi_*\mathcal O_Z=\bigoplus_{i=0}^{D-1} A^{-i}$, all sections defining $f$ come from $M_B$ downstairs. They generate it by faithful flatness, and give a map landing in $Y_B$ by the same faithful flatness. This proves existence and uniqueness of descent over the Artin base, including the field case.

For clarity, the dimension condition is open and closed in the Hom scheme. It is the vanishing of the top self-intersection of the pulled-back polarization, constant in connected families by the Hilbert polynomial. To pass from Artin tests to schemes, apply the argument to the universal map over the locally finite type Hom scheme for $Z$. Its two pullbacks to $Z\times_X Z$ agree modulo every power of the maximal ideal at every closed base point. By separatedness and Krull intersection their equalizer is the whole family, since closed points map to closed points. Faithfully flat descent along $\pi$ gives the universal inverse. The assertion descends from $\mathbb C$ to $\mathbb Q$ because the pullback map itself is defined over $\mathbb Q$ and being an isomorphism can be checked after faithfully flat base change.

Finally, for the corollary apply the theorem to $X\times\mathbb P^m$ with $m>\max(b,2)$. For targets of dimension at most $b$, every morphism from this product factors through $X$. Indeed each projective-space fiber maps constantly, since a nonconstant map from $\mathbb P^m$ pulls an ample class back to an ample class with positive top power. In families the factorization follows locally from the identity of the pushforward of the structure sheaf with the base structure sheaf. Around each base point one can place the whole fiber image in an affine open by properness of the projection and apply that identity to the coordinate functions. This proves the claimed natural isomorphism. $\square$
