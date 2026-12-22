# Cubic normalizations with prescribed topology and Brauer torsion

A finite unramified map from projective space can have just one extra point in each exceptional fibre and still encode arbitrary finite presentations. We describe how the conductor controls the integral ring, the second homotopy module and the cohomological Brauer group. In particular these last two invariants of the whole image recover the abelianization of an arbitrary finitely presented group on its singular locus.

Work over the complex numbers. Topological assertions use the analytic topology. Start with a nonempty projective scheme $Z$. By [the cubic normalization theorem, Theorem 2](../UniformRealizationTheorems/Projective.md), using a quadratic presentation (taking a Veronese embedding if needed) we have a finite unramified cubic map

$$
f\colon X=\mathbb P^{2d-1}\longrightarrow Y
$$

normalizing its integral projective image. Put $N=2d-1$. Two identical embeddings $a,b$ of $Z$ into the disjoint coordinate spaces of $X$ are identified point by point. This is the only identification. The conductor downstairs is $Z$, and the structure sheaf of $Y$ is the equalizer of the two restrictions. The reduced singular locus is $Z_{\rm red}$ since elsewhere the map is an isomorphism and every double value fails normality. Write $h$ for the positive hyperplane class on $X$ and $u=a^*h=b^*h$. The output hyperplane pulls back to $3h$.

## 1. Integral products and a suspension splitting

**Theorem 1.** For any commutative coefficient ring $R$, the cohomology ring of $Y$ is isomorphic to

$$
R[H]/(H^{N+1})\ \oplus\ s H^*(Z;R),
\qquad (sx)(sy)=0,\quad H(sx)=s(ux),
$$

where $s$ raises degree by one and $f^*H=h$. For a base point on $X$ and its image on $Y$ there is a homotopy equivalence

$$
\Sigma Y\simeq\Sigma X\vee\Sigma^2 Z_+ ,
$$

where $Z_+$ has an extra disjoint base point. Thus the additive splitting also applies to reduced generalized cohomology theories and retains stable operations.

**Proof.** The continuous surjection from compact $X$ to Hausdorff $Y$ is a quotient. Since the two disjoint embedded copies together form a cofibration by compatible semialgebraic triangulation, we may compute the identification by a homotopy pushout. Explicitly one may attach $Z\times[0,1]$ by $a,b$ at the ends and collapse each interval to its image. This is the homotopy pushout model obtained by inserting the mapping cylinder of the fold $Z\amalg Z\to Z$. These facts are the ordinary cofibration gluing theorem and homotopy invariance of homotopy pushouts.

A rotation of the two coordinate blocks gives a homotopy from $b$ to $a$. Hence the model is equivalent relative to $X$ to

$$
W=X\cup_{a} (Z\times S^1)
$$

with $Z\times\{1\}$ attached along $a$. Projection gives a retraction $p$ to $X$. The quotient by $X$ is $\Sigma Z_+$. After suspension the pinch map followed on the two summands by the suspended retraction and quotient induces a homology isomorphism by split exactness of the pair. Both sides are simply connected CW spaces up to homotopy, so this is an equivalence by Whitehead's theorem.

Before suspension the ring is determined by the two restrictions to $X$ and $Z\times S^1$. Indeed the Mayer–Vietoris difference map onto $H^*(Z;R)$ is surjective in every degree using the retraction $Z\times S^1\to Z$. The ring is therefore the fibre product. Under Künneth with a circle, $H$ is represented by $(h,u)$ and $sx$ by $(0,x\times e)$ for the degree-one generator $e$ on the circle. This proves the formulas. For example if $u$ is nonzero the suspended ideal has nontrivial hyperplane action, so dropping the suspension from the splitting would in general lose the products. $\square$

## 2. The universal cover and its deck action

**Theorem 2.** Suppose $Z$ is connected and put $A=H_1(Z;\mathbb Z)$ and $\Lambda=\mathbb Z[t,t^{-1}]$. Then

$$
\pi_1(Y)\simeq\mathbb Z,\qquad
\pi_2(Y)\simeq \Lambda/(t-1)\oplus (\Lambda\otimes_{\mathbb Z}A)
$$

where the second assertion assumes $a_*$ surjective on integral second homology, as happens when the embedded $Z$ contains a line. The module structure is over the deck group ring. More generally the entire homology of the universal cover fits in short exact sequences

$$
0\to \operatorname{coker}((t-1)a_i)\to H_i(\widetilde Y;\mathbb Z)
\to \ker((t-1)a_{i-1})\to0
$$

for $i\ge1$, where $a_i$ denotes the $\Lambda$-linear extension of the integral homology map induced by $a$.

**Proof.** In $W$ van Kampen kills the factor $\pi_1(Z)$ of the product with the circle, leaving the circle generator. Map $W$ to the circle by collapsing $X$ and taking the circle coordinate on the product. Pulling back the real line gives the universal cover, a chain of copies of $X$ joined by cylinders on $Z$ with both attaching maps $a$. Relative homology modulo the disjoint vertex spaces is $\Lambda\otimes H_{i-1}(Z;\mathbb Z)$ by the cylinder pair, with boundary $(t-1)a_{i-1}$ after choosing orientations. This proves the sequences.


In degree two the right term is $\Lambda\otimes A$. Under the stated surjectivity assumption the left term is $\Lambda/(t-1)$. The composite of covering projection with $p$ induces a module map to $H_2(X;\mathbb Z)$ with trivial deck action. On the left term this is the augmentation isomorphism, giving a splitting. Apply Hurewicz to the simply connected cover and use naturality. $\square$

## 3. From line bundles to all cohomological Brauer torsion

**Theorem 3.** Return to arbitrary nonempty $Z$, possibly disconnected or nonreduced. Then

$$
\operatorname{Pic}(Y)\simeq \mathbb Z\oplus H^0(Z,\mathcal O_Z)^\times,
\qquad
\operatorname{Br}'(Y)\simeq H^1(Z;\mathbb Q/\mathbb Z)
\simeq\operatorname{Hom}(H_1(Z;\mathbb Z),\mathbb Q/\mathbb Z).
$$

Here $\operatorname{Br}'$ means torsion in étale $H^2$ with coefficients in the multiplicative group.

**Proof.** Write $i$ for the conductor inclusion. On the Zariski site the sequence

$$
1\longrightarrow\mathcal O_Y^\times\longrightarrow f_*\mathcal O_X^\times
\longrightarrow i_*\mathcal O_Z^\times\longrightarrow1
$$

uses the ratio of restrictions. The kernel description follows from the given equalizer, applied also to inverses. At a point of the conductor the two restrictions together are a surjection of rings from the semilocal normalization to two copies of the local conductor ring, by finite pushforward of the closed immersion of the two copies. Every maximal ideal upstairs lies over one of those copies, so lifts of pairs of units are units. This proves surjectivity. Also $R^1 f_*\mathcal O_X^\times=0$ since a line bundle is trivial over a semilocal ring and a trivialization spreads to a neighborhood by finite presentation. Hence line bundles on $X$ with isomorphic restrictions to the two copies descend. This holds for $\mathcal O_X(1)$, and global units of $X$ are constant and have ratio one. The cohomology sequence gives the split Picard formula.

The unit group of a finite-dimensional commutative complex algebra is divisible. Reduce to local factors, take roots of residues and use the finite binomial expansion on the nilpotent part. Thus the quotient of the Picard group by $m$ is cyclic of order $m$, generated by a fixed descent of $\mathcal O_X(1)$. By the étale Kummer sequence and Artin comparison for finite coefficients on complex varieties, for each $m\ge1$ there is an exact sequence

$$
0\to\operatorname{Pic}(Y)/m\to H^2(Y;\mathbb Z/m)\to \operatorname{Br}'(Y)[m]\to0.
$$

We identify roots of unity by $j\mapsto\exp(2\pi i j/m)$. Restriction to $X$ carries the first subgroup isomorphically onto $H^2(X;\mathbb Z/m)$ by the hyperplane Chern class. Consequently the kernel of this restriction maps isomorphically to the last term. By Theorem 1 it is $H^1(Z;\mathbb Z/m)$. These identifications respect passage to multiples of $m$ by inclusion of roots of unity. The direct limit gives the claimed formula since the spaces have finite CW type. $\square$

## 4. Simultaneous realization and two undecidability statements

**Theorem 4.** For any finitely presented group $G$ and any $c\ge2$, there is a cubic normalization as above defined over the rationals with reduced connected conductor of codimension at least $c$. The smooth locus is simply connected, the image has fundamental group infinite cyclic, and the reduced singular locus has fundamental group $G$. Both the second homotopy module in Theorem 2 and the Brauer group in Theorem 3 have the indicated descriptions with $A=G_{\rm ab}$. In particular every finite abelian group occurs as the entire cohomological Brauer group.

No algorithm decides simple connectivity of the singular locus on this class given the list of cubic coordinates. Even for one fixed map in this class, nullhomotopy in the singular locus is undecidable for loops given by concatenations of finitely many specified rationally parametrized arcs and their reverses.

**Proof.** Realize the presentation by a connected finite simplicial complex, for instance by joining relator polygons to the generator graph using triangulated mapping cylinders of the boundary walks, then filling the outer polygons. Include a pendant edge if needed and take a barycentric subdivision $K$. This is flag since pairwise comparable faces form a chain. On the vertex set of $K$ take homogeneous coordinates $x_v$ and impose exactly

$$
x_v x_w=0\quad\text{for every distinct nonadjacent pair }v,w.
$$

The resulting $Z$ is the reduced union of projective coordinate spaces on the maximal simplices. Indeed membership of a monomial in the intersection of the coordinate ideals means its support is contained in no simplex, equivalently it contains a forbidden pair. In particular the presentation is quadratic and $Z$ contains a projective line. Enlarge the ambient space if needed by setting extra coordinates zero, imposing all products of each extra coordinate with every coordinate. This changes no projective scheme and increases the codimension in $Y$ without bound. The cubic formula of the normalization theorem applies directly without a change of embedding.

The map $[x]\mapsto (|x_v|/\sum_w |x_w|)_v$ retracts $Z$ onto the nonnegative real section of barycentric coordinates, identified with $|K|$. It induces an isomorphism on fundamental groups. To see surjectivity of the section on loops, triangulate compatibly with the finite family of coordinate subspaces and replace a based loop by an edge path in this triangulation. Split the path into pieces in individual maximal subspaces. Each break point can be moved to its nonnegative representative inside the intersection of the two consecutive subspaces since this intersection is a nonempty projective space. Insert the moving paths and their inverses. Within each maximal projective space simple connectivity now lets us replace the adjusted piece by a straight barycentric segment. Take the base point to be a coordinate vertex. This proves the assertion.

The smooth locus is the complement of the two copies in $X$. Its fundamental group vanishes by general position since a filling disk may be perturbed relative to its boundary to avoid each of finitely many linear subspaces of real codimension at least four. The other invariant formulas follow immediately, using the presence of the line. For finite abelian $G$ its character group is abstractly isomorphic to $G$.

All steps from a finite presentation to the list of cubic forms are effective combinatorial constructions. The first impossibility now follows from the Adian–Rabin theorem on triviality of finitely presented groups. For the second take a fixed Novikov–Boone group with unsolvable word problem. Represent its generators by fixed edge loops in $K$. The nonnegative section along each edge uses coordinates $1-t,t$ for $0\le t\le1$, and composing with the first axis and the cubic map gives the specified arcs. A word represents the identity precisely when its loop contracts in the singular locus. $\square$

The undecidability input is classical group theory. The restriction obtained here is that the ambient integral projective variety has a smooth projective-space normalization by cubics, no ramification, and at most two points in any geometric fibre.
