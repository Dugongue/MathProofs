# The sharp dimension for extending maps to the two-sphere

**Theorem.** There is a uniform algorithm with the following input. Let $M$ be a triangulated closed simply connected smooth manifold of dimension at most five, $A\subset M$ any subcomplex of dimension at most two, and $f:A\to S^2$ a simplicial map. Decide whether $f$ extends continuously to $M$. In dimension five, every negative instance is witnessed by postcomposition with a map to a single $K(\mathbb Z/m,2)$, with $m$ computable from the instance.

The manifold hypotheses are promises. The algorithm accepts varying manifolds, subcomplexes and maps. For a disjoint union of oriented embedded two-spheres it suffices to input their homology classes and the prescribed degrees. In particular the algorithm decides whether one given embedded two-sphere is a retract.

Thus **six is the first possible dimension** in this class for both the [fixed pair of spheres with degrees $1,t$](SpinSix.md) and the [retraction problem with a varying embedded sphere](SphereRetractions.md). Those constructions even give fixed closed simply connected spin ambient manifolds. The closed manifold restriction matters. For arbitrary simplicial pairs the extension problem into $S^2$ is already undecidable in dimension four by [Čadek, Krčál, Matoušek, Vokřínek and Wagner, Theorem 1.1](https://arxiv.org/pdf/1302.2370).

The argument below uses classical results independently of the December manuscripts.

## Reducing a prescribed map to one cohomology class

Write $i:A\hookrightarrow M$, choose the positive generator $\omega\in H^2(S^2;\mathbb Z)$, and set $c=f^*\omega$. Cohomology has integral coefficients unless indicated. Call $u\in H^2(M)$ spherical if $u=g^*\omega$ for some $g:M\to S^2$.

The map $[A,S^2]\to H^2(A)$ is bijective. Indeed $\mathbb{CP}^{\infty}$ represents integral degree-two cohomology, and its three-skeleton is $\mathbb{CP}^1=S^2$. Cellular approximation for maps and for homotopies relative to cellular endpoints proves the assertion, including for disconnected $A$. Hence the extension problem is exactly
$$
 i^*u=c,\qquad u\text{ spherical}.
$$
A homotopy from $g|_A$ to $f$ can be imposed on $g$ by homotopy extension. This also applies to smooth embedded spheres by the tubular neighborhood theorem. On an oriented sphere of homology class $b$, the restriction equation is $\langle u,b\rangle=\deg f$. For a retraction, identify the given sphere with the target and require degree one.

## Through dimension four

On any finite complex of dimension at most four, the necessary condition $u^2=0$ is sufficient. Take a complex line bundle $L$ with $c_1(L)=u$. A nowhere-zero section of $L\oplus L$ is a pair of sections generating $L$ at every point. The resulting quotient of the trivial two-plane bundle classifies a map to the projective line of one-dimensional quotients, pulling the universal quotient line back to $L$. Its first Chern class on the projective line is $\omega$.

The unit sphere bundle of $L\oplus L$ has fiber $S^3$. Its first section obstruction is the Euler class of the oriented real four-plane bundle, equal to $c_2(L\oplus L)=u^2$. There is no higher obstruction in these dimensions. See [Hatcher, *Vector Bundles and K-Theory*, Propositions 3.10, 3.13 and 3.22](https://pi.math.cornell.edu/~Hatcher/VBKT/VB.pdf). For closed oriented smooth four-manifolds this image statement is also [Kirby, Melvin and Teichner, Theorem 2](https://arxiv.org/pdf/1203.1608) under Poincaré duality.

Compute the cohomology groups, restriction homomorphism and cup product by integer matrix operations and simplicial cochains. By Smith normal form determine whether $i^*u=c$ has a solution, including the torsion coordinates of $H^2(A)$. If so, write all solutions as
$$
 u=u_0+\sum_{\ell=1}^r t_\ell v_\ell,\qquad t_\ell\in\mathbb Z,
$$
where the $v_\ell$ generate the kernel. Below dimension four every such solution works. In dimension four the manifold is oriented and connected, so evaluation on $[M]$ identifies $H^4(M)$ with $\mathbb Z$. There remains exactly one test
$$
 \langle (u_0+\textstyle\sum_\ell t_\ell v_\ell)^2,[M]\rangle=0.
$$
This is a single possibly inhomogeneous integral quadratic equation. Apply [Grunewald and Segal, *How to solve a quadratic equation in integers*](https://doi.org/10.1017/S030500410005787X), handling constant and linear cases directly.

The same algorithm works for any finite complex of dimension at most four with $\operatorname{rank} H^4\le 1$. First split the integer parameters into residue classes modulo the exponent of the torsion subgroup of $H^4$, using one for the trivial group. The torsion test is constant on each such residue class by bilinearity. Each surviving class leaves at most one integral quadratic equation after substitution.

## Dimension five

**Every integral class in $H^2(M)$ is spherical.** By [Barden, *Simply Connected Five-Manifolds*, Lemma 1.1 with its following remarks and Theorem 2.3](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/barden.pdf), such a manifold is a connected sum whose summands have finite $H_2$ except for copies of $M_\infty=S^2\times S^3$ and possibly $X_\infty$, the nontrivial $S^3$-bundle over $S^2$. Each summand is simply connected.

The finite $H_2$ summands have $H^2=0$ by universal coefficients. On either kind of bundle summand the projection induces an isomorphism on $\pi_2$ by the fiber sequence, hence on $H_2$ by Hurewicz and on $H^2$ by universal coefficients. Postcomposing the projection with a self-map of $S^2$ of any chosen degree realizes the desired multiple of a generator. Use constant maps on the remaining summands. Pinching the connected sum to the wedge of its summands induces the direct sum identification on $H^2$ by Mayer–Vietoris. Choosing compatible basepoints and composing with the wedge of the maps realizes the original class.

This proof uses the decomposition only for existence. The algorithm needs just the integral linear test $i^*u=c$ computed on the input triangulation. In particular a single embedded sphere is a retract exactly when its homology class is primitive in the free quotient of $H_2(M)$.

## Finite detection in dimension five

Suppose $c$ is outside the image of $i^*$. Its class in the finitely generated cokernel survives modulo some computable $n\ge2$, by the elementary divisor description. In other words
$$
 c\notin i^*H^2(M)+nH^2(A).
$$
Take $e$ to be the exponent of the torsion in $H_2(M)$, using one if it is torsion-free, and put $m=en$. Postcompose $f$ with the map $S^2\to K(\mathbb Z/m,2)$ representing $\omega\bmod m$.

An extension would give $w\in H^2(M;\mathbb Z/m)$ restricting to $c\bmod m$. Since $H_1(M)=0$, this $w$ is a homomorphism from $H_2(M)$ to $\mathbb Z/m$. Its values on torsion are killed by $e$ and hence belong to $n(\mathbb Z/m)$. Reduction to $\mathbb Z/n$ kills them. The resulting homomorphism lifts to an integral homomorphism by lifting a basis of the free quotient, so $w\bmod n$ comes from some $u\in H^2(M)$. Then $c-i^*u$ reduces to zero modulo $n$. The coefficient exact sequence puts it in $nH^2(A)$, a contradiction. The extra factor $e$ allows for mod-$m$ classes on the manifold that do not themselves lift integrally.

In particular the prime-local existence tests are jointly sufficient in dimension five. If all these tests succeed, for each prime power $p^a$ dividing $m$ the pullback of the localized generator gives a class in $H^2(M;\mathbb Z_{(p)})$ restricting to the localized $c$. Reduce modulo the highest such $p^a$ for each prime and combine by the Chinese remainder theorem. This gives the forbidden $w$.

## Why the finite test needs a dimension hypothesis

In dimension four even a simple example with a marked surface passes all finite homotopy tests and every prime-local test while failing integrally. In $M=S^2\times S^2$, form a connected embedded oriented surface $A$ of class $3[S^2\times *]-2[*\times S^2]$ by resolving the transverse intersections of three positive horizontal and two negative vertical spheres with oriented smoothings. Prescribe a degree-one map $A\to S^2$.

A spherical class with coordinates $(x,y)$ in the two factor generators must satisfy
$$
 xy=0,\qquad 3x-2y=1.
$$
There is no integral solution. At each prime at least one of $3,-2$ is invertible. Project to the corresponding factor and use the reciprocal multiple of the localized identity on that sphere. The restriction is homotopic to the prescribed localized map because maps from a surface into a simply connected target are classified by degree-two cohomology with coefficients in its second homotopy group.

For a map $j:S^2\to Y$ with $\alpha=[j]$ and $[\alpha,\alpha]$ of finite order $N$, put $x=1+2k$ and $y=1+3k$. Choose $k$ by the Chinese remainder theorem so that $x=0$ modulo every odd prime power dividing $N$ and $y=0$ modulo its two-primary part. Then $3x-2y=1$ and $N\mid xy$. The classes $x\alpha,y\alpha$ on the wedge of the factor spheres extend over the product since the attaching map gives $xy[\alpha,\alpha]=0$. For the restriction calculation one can work in the simply connected cover of the relevant component of a CW model of $Y$, choosing a lift of $j$. On the surface the class is $(3x-2y)\alpha=\alpha$, so homotopy extension gives the required extension of $jf$. This applies to every target with finite homotopy groups. The example distinguishes failure of finite detection from failure of decidability.
