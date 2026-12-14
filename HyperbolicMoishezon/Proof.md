# A compact hyperbolic Moishezon space invisible to maps into schemes

*Research note. Independent verification is pending.*

## 1. Statement

**Theorem.** For each $n\ge3$ there is a compact normal Kobayashi hyperbolic Moishezon space $Y$ of dimension $n$ with a single isolated rational singularity, satisfying

$$
\pi_1(Y)=0,\qquad H^2(Y,\mathbf Z)=0,\qquad \operatorname{Pic}(Y)=0.
$$

Every holomorphic map from $Y$ to the analytification of a separated complex scheme of finite type is constant. Yet the field of meromorphic functions of $Y$ has transcendence degree $n$.

Moreover $Y$ contains a dense open subset $U$ biholomorphic to a smooth affine hypersurface defined over $\mathbf Q$. This $U$ is hyperbolically embedded in $Y$. Every holomorphic map from $U$ to any complex space hyperbolically embedded in the analytification of a **proper scheme** is constant.

Thus as early as dimension three the choice of compact ambient category affects hyperbolic embeddability. The example is a proper algebraic space by the equivalence for Moishezon spaces recalled in [Villalobos-Paz, *Moishezon Spaces and Projectivity Criteria*](https://arxiv.org/abs/2105.14630). The projectivity criterion there for $\mathbf Q$-factorial log terminal spaces has hypotheses that matter here. Our space is not even $\mathbf Q$-Gorenstein. We use rational singularity in the sense of vanishing of the higher direct images of the structure sheaf under a resolution.

## 2. A negative line and its contraction

Let $S\simeq\mathbf P^1$ be a line in $\mathbf P^{n+1}$. By *One equation for holomorphic disks and families of maps in all dimensions*, choose a smooth hypersurface $H$ containing $S$ in any sufficiently large degree $d$, defined over $\mathbf Q$. We use two properties.

* The Kobayashi pseudodistance $d_H$ separates distinct points unless both are in $S$.
* Every first-order deformation of the inclusion of $S$ into $H$ as a map with fixed source factors through $S$.

Indeed, in the family criterion of that note the image is a projective line, so its canonical class minus any positive multiple of the polarization is not pseudo-effective.

It follows that $H^0(S,N_{S/H})=0$. The tangent sequence on $S$ gives surjectivity onto these normal sections from $H^0(S,T_H|_S)$ since $H^1(S,T_S)=0$. Every such tangent section is a deformation over the dual numbers, so the surjection is the zero map. By splitting vector bundles on the projective line,

$$
N_{S/H}\simeq\bigoplus_{j=1}^{n-1}\mathcal O_{\mathbf P^1}(-a_j),\qquad a_j>0 .
$$

This bundle is negative in the sense of Grauert, as seen from the direct sum of the standard negative Hermitian metrics. By [Grauert's contraction criterion](https://doi.org/10.1007/BF01441136) there is a proper holomorphic map $\pi:H\to Y$ contracting exactly the line to a point $o$ and an isomorphism elsewhere. Take the normal target, so $\pi_*\mathcal O_H=\mathcal O_Y$. The space $Y$ is compact and bimeromorphic to the projective variety $H$, hence Moishezon.

The contraction is small because $n\ge3$. If a positive multiple $mK_Y$ were Cartier near $o$, its pullback would agree with $mK_H$ there. Indeed the agreement away from the line extends in codimension at least two. But the former is trivial on $S$ while the latter has degree $m(d-n-2)>0$. Thus $o$ is singular and not $\mathbf Q$-Gorenstein.

To verify rationality, the successive layers of the ideal filtration of the line are $\operatorname{Sym}^j N^*_{S/H}$ for $j\ge0$. Each is a sum of nonnegatively twisted line bundles, so all higher cohomology vanishes. Induction gives the same for the structure sheaves of every infinitesimal neighborhood. The line ideal and the pulled-back maximal ideal at $o$ have cofinal power filtrations because their radicals agree. The theorem on formal functions therefore gives $R^i\pi_*\mathcal O_H=0$ for $i>0$, as these coherent sheaves are supported at $o$. Equivalently one may apply [formal functions for algebraic spaces](https://stacks.math.columbia.edu/download/spaces-cohomology.pdf) after the Moishezon correspondence. The algebraic and analytic statements agree by proper comparison.

## 3. The distance and the topology

In fact the metric quotient of $H$ by zero pseudodistance is isometric to $Y$ with its intrinsic Kobayashi distance. Any nonconstant holomorphic disk in $Y$ lifts through $\pi$. To see this, take its analytic fiber product with $H$ and the reduced irreducible component dominating the disk. Off the discrete inverse image of $o$ this is the graph of the lift. It is a proper irreducible curve over the disk, so its fibers are finite and the projection is finite birational onto a normal curve, hence an isomorphism. Constant disks lift as well. Lift a disk chain one disk at a time, joining any mismatched lifts in $S$ at zero pseudodistance because it is a projective line. This proves

$$
d_H(x,x')=d_Y(\pi(x),\pi(x')) .
$$

The opposite inequality in this equality also follows immediately from distance decrease under $\pi$. The first property of $H$ now proves hyperbolicity of $Y$.

Topologically $Y=H/S$ by compactness and the Hausdorff property. Compatible triangulation gives the ordinary cofiber sequence. By Lefschetz, $H$ is simply connected and $H^2(H,\mathbf Z)$ is generated by the hyperplane class. Its restriction to $S$ generates $H^2(S,\mathbf Z)$ and $H^1(S,\mathbf Z)=0$. The cohomology sequence and van Kampen give the asserted vanishing of $H^2(Y,\mathbf Z)$ and $\pi_1(Y)$. Likewise $\operatorname{Pic}(H)=\mathbf Z[\mathcal O_H(1)]$ by Lefschetz and comparison. Every line bundle pulled back from $Y$ is trivial on $S$, hence trivial on $H$, and pullback on Picard groups is injective by the projection formula.

Suppose $Y\to Z^{\rm an}$ is holomorphic for a separated complex scheme $Z$ of finite type. Compose with $\pi$. More generally consider **any** holomorphic map $H\to Z^{\rm an}$ constant along $S$. Take an affine open neighborhood of the common image point. Its complement pulls back to a closed analytic subset of $H$ disjoint from $S$. Such a subset has no divisorial component. Indeed any such component is algebraic by Chow, and its line bundle is a positive power of $\mathcal O_H(1)$ by the Picard computation. It must intersect $S$. The affine coordinate functions of the map therefore extend to $H$ by Hartogs in codimension at least two, and are constant by compactness. This proves constancy of the map and, in particular, of every map from $Y$ to $Z^{\rm an}$.

## 4. The affine open and the choice of compactification

Choose a general rational hyperplane $L$ containing $S$. Since the hyperplanes containing $S$ have parameter dimension $n-1>1$, a general one avoids the tangent hyperplanes at all points of $S$. Bertini off $S$ then gives a smooth divisor $D=H\cap L$. Put $U=H\setminus D$. It identifies with an open subset of $Y$ and is hyperbolically embedded there, since $Y$ is compact hyperbolic and its distance is a lower bound on $d_U$.

Suppose $M$ is hyperbolically embedded in $Z^{\rm an}$ for a proper complex scheme $Z$, and $f:U\to M$ is holomorphic. The composite extends to a holomorphic map $H\to Z^{\rm an}$ by the extension theorem for hyperbolic embeddings along a smooth boundary. We include the argument below.

The extension is constant on $S$. For any distinct $p,q\in S$, the disk perturbation of a line in Lemma 1 of *An affine hyperbolic hypersurface whose completion adds one point and admits no holomorphic realization* furnishes points $p_i,q_i\in U$ tending to $p,q$ with $d_U(p_i,q_i)\to0$. That argument requires exactly a line contained in a smooth hyperplane section. It uses Bézout on the restricted partial derivatives along the affine line to perturb growing disks into $U$, and applies unchanged here with $S$ itself as the line. By distance decrease and the defining separation property of a hyperbolic embedding the two limits of the images must coincide. Section 3 proves that the extension, and therefore $f$, is constant.

### The extension argument

Write $B=Z^{\rm an}$. Hyperbolic embedding means that for distinct points of the closure in $B$ there are neighborhoods whose intersections with $M$ have positive intrinsic distance from each other. Consequently sequences in $M$ at distance tending to zero have identical limits whenever both converge in $B$.

For a holomorphic map $\varphi:\mathbb D^*\to M$, concentric circles have image diameters tending to zero in any compatible metric on $B$. Indeed their punctured-disk lengths tend to zero and the preceding separation applies by compactness. Choose one cluster point $a$ at zero. There are entire circles of radii tending to zero mapping arbitrarily close to $a$.

Use a local embedding of a neighborhood of $a$ in a polydisk with coordinates centered at $a$. Choose a small coordinate ball with compact closure in this neighborhood. All sufficiently small circles have images of arbitrarily small coordinate diameter whenever the image meets the closure of that ball, using compactness and continuity. Starting with one such circle close to $a$, decrease the radius. Until the image first touches the boundary of the ball, the circular mean of each coordinate is constant by the Laurent expansion on the annulus. A circle of small coordinate diameter and with mean close to zero cannot touch the boundary. More precisely one takes both the initial norm and the subsequent diameter less than a quarter of the ball radius, and uses continuity also at any purported first contact. Thus the image stays inside the ball all the way to the puncture, and bounded coordinates extend holomorphically.

Near a point of $D$ use a punctured normal disk times a polydisk. Apply the preceding result on each normal disk. Joint convergence to the indicated value follows by comparing points at the same normal parameter with transverse coordinates approaching one another. Their distance in the source is bounded above by the distance in the transverse polydisk, which tends to zero. Compactness and separation in $B$ identify all subsequential limits. Ordinary local bounded removability in target coordinates finishes the extension.
