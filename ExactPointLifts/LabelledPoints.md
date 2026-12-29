# Prescribing several bounded-degree point sets on one variety of general type

Let $k$ be a number field and fix $d,N\ge1$. Allow a finite list of finite extensions $k_i/k$ and proper closed subschemes
$$
 X_i\subsetneq\mathbb P^N_{k_i}.
$$
The images of different $X_i$ in the same ambient projective space may overlap, and repetitions are allowed. Regard their disjoint union $X$ as a $k$-scheme.

Use all fields $E/k$ having the following property.

> Every finitely generated $k$-subalgebra of $E$ admits a $k$-homomorphism into some extension of $k$ of degree at most $d$.

**Theorem.** There is a smooth projective geometrically integral $k$-variety $Y$ of general type of dimension $N$, with maps $\pi:Y\to\mathbb P^N$ and $h:Y\to C$ to projective space and to a smooth projective geometrically integral curve. There are distinct closed marks $P_i$ of $C$ with residue fields $k_i$, such that for every field in this class
$$
 Y(E)\ \simeq\
 \coprod_i\ \coprod_{\alpha:k_i\hookrightarrow E\ \text{over } k}
        X_i(E;\alpha).
$$
Here $h$ gives the mark and its embedding, and $\pi$ gives the projective point. The bijection is natural and $\pi$ is étale at these points. The genus of $C$ and the canonical volume of $Y$ can be made arbitrarily large at fixed generic degree of $\pi$.

The construction can be carried out effectively from equations. In particular we do not need to find the list of points of bounded degree on an arbitrary curve of high gonality. This complements [bounded-degree lifting](BoundedDegreeLift.md) and [exact projective points over specified fields](../ResolutionCrossovers/ExactProjectiveRationalPoints.md). For the distinction between torsion bounds and resolution compare the anonymous project *gln*, [uniform bounds](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AbelianVarieties/UniformBounds/Statement.lean) and [resolution](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AlgebraicGeometry/Resolution/Statement.lean). We use only the classical elliptic prime-order bound and characteristic-zero resolution.

## 1. What the field condition gives

If $E$ is finitely generated as a field, the condition is equivalent to Zariski density of closed points of degree at most $d$ on an integral model over $k$. Indeed one may specialize on each nonempty principal open by adjoining an inverse. Conversely every finitely generated subalgebra consists of functions regular on a common nonempty open. In particular if a model has dense points of degree at most $b$, its function field extensions of degree at most $c$ satisfy the condition for $d=bc$. Use a finite flat model of degree at most $c$ on a dense open. Above each of the specified points every residue degree is at most $c$, and their inverse images are dense. This recovers all the purely transcendental tests with their bounded-degree extensions. No rationality of the model is required.

Two other consequences hold without finite generation.

1. Any nonempty set of $E$-points specified by finitely many polynomial equations and inequations over $k$ gives a point over an extension of degree at most $d$, by adjoining coordinates and inverses.
2. In particular if a finite-type $k$-scheme has all its points of degree at most $d$ in a given closed subset, every $E$-point lands there. Also any finite field extension of $k$ inside $E$ has degree at most $d$.

These consequences work with a chosen embedding of a $k_i$ by adjoining its generators as well. The specialization may change the embedding but still respects all the displayed equations.


## 2. A curve with precisely the prescribed labels

Set $D=26d[k : \mathbb Q]$ and take a prime $p>(3^{D/2}+1)^2$. On the modular curve $B=X_1(p)_k$ every point of degree at most $d$ is cuspidal. Indeed a noncuspidal point would give an elliptic curve with a point of order $p$ over a number field of degree $n\le d[k : \mathbb Q]$, since the level problem is fine. Pass to an extension of relative degree $26$ and use the large-degree case of Oesterlé's bound in [Derickx, Kamienny, Stein and Stoll, Section 6, Proposition 6.2](https://www.mathe2.uni-bayreuth.de/stoll/papers/DKSS-arXiv-v2.pdf#page=21). The factor $26$ merely avoids any small-degree cases. The cusp set is finite and explicit and contains a rational point $P$ (see also their Section 4).

Choose an integer $m>d+\sum_i[k_i:k]$. Take a smooth geometrically integral cover $B_0\to B$ of degree $m$ as a divisor on $B\times\mathbb P^1$, étale at every cusp, with the following prescribed fibres.

* Over $P$ take the disjoint union of $\operatorname{Spec} k_i$ for all labels and one point of remaining relative degree $m-\sum_i[k_i:k]$.
* Over every other closed cusp take a single point of relative degree $m$.

Indeed a finite product of number fields over a number field can be presented by a separable polynomial, using distinct shifts of primitive elements. Use an irreducible polynomial of the desired remaining degree. Interpolate the binary forms by taking sufficiently positive degree on $B$. The same argument as in [Section 3 of the bounded-degree proof](BoundedDegreeLift.md) gives smoothness, geometric connectedness and finiteness, using Bertini away from the specified fibres and separability on them. The marked points $Q_i$ of $B_0$ thus have fields $k_i$. Every test point of $B_0$ is on this list by Section 1 and the degrees of the extra points.

## 3. Putting the different equations on the curve

Over each $k_i$ use the norm construction of [Section 2 there](BoundedDegreeLift.md) to obtain a nonzero form $F_i$ cutting out exactly $X_i$ on the specified field points and a form $R_i$ of the same degree nowhere zero on these projective test points or on any other projective point over the test fields with an embedding of $k_i$. More explicitly, choose a common degree $a>0$ for the generating forms for all the schemes, after multiplying equations by all complementary monomials. Use one prime $l$ larger than $d,N+1$ and the lengths of all the resulting lists and norm down from a degree-$l$ extension of each $k_i$. For the coordinate norm take its $a$-th power. The assertions follow for all number fields over $k_i$ of degree over $k$ at most $d$ by coprimality, then follow over every test field by Section 1 applied to failures. Thus all degrees are $al$. If the list is empty choose any degree greater than $N+1$ instead.

On $\mathbb P^N\times B_0$ interpolate an equation of this degree and sufficiently positive fixed curve degree, with first jets
$$
 F_i+w_iR_i+O(w_i^2)
$$
at the marks, with $w_i$ local parameters. These are conditions at closed points over $k$. The local rings modulo squared maximal ideals have coefficient fields by separability. The equation is étale in the curve direction at every relevant marked point of the hypersurface. Use an additional mark away from this list with a smooth Fermat fibre for $N\ge2$, or with a first-order Eisenstein equation for $N=1$. As in the bounded-degree proof, general interpolation excludes identically zero fibres. Projective resolution preserving the smooth locus gives a smooth projective geometrically integral $Y_0$ dominating $\mathbb P^N$ generically finitely and mapping to $B_0$ by $f$. Its generic fibre has ample canonical bundle when $N\ge2$.


Finally take a cover $C\to B_0$ of fixed degree $e>d+1$ and arbitrarily large genus, unramified over all marked and nonsmooth fibres and over the additional mark. Above each $Q_i$ prescribe one point $P_i$ rational over $k_i$ and one point of relative degree $e-1$. Impose separable fibres elsewhere on the finite list. The preceding interpolation on a curve times a line applies again, with unbounded degree on the curve factor. Put $Y=Y_0\times_{B_0}C$. It is smooth and geometrically integral by the smooth base change and unramified Eisenstein arguments of the bounded-degree proof. Its genus contribution from $C$ and its canonical volume grow as there, with the degree of projection fixed. Every test point lies over a unique $P_i$ with a specific embedding of its residue field, and the nonvanishing of $R_i$ ensures that the lift of each such $X_i$ point is unique, with étale projection. This proves the bijection.

## 4. Effectivity and consequences

All choices require only finite algebraic data. For clarity, the modular curve may be obtained by taking the smooth projective model of the Tate normal form locus of elliptic curves with a distinguished point of exact order $p$. The cusps are the complement of the fine moduli curve. Equivalently one can use the poles of its $j$ map. All imposed separability, smoothness, geometric integrality, and nonvanishing conditions in the constructions of covers and hypersurfaces can be tested algebraically. General choices over the number field exist in nonempty opens, so a search terminates. One can use constructive resolution in characteristic zero, or enumerate projective smooth models with morphisms and inverses over the smooth locus, testing the identities on affine charts.

For an explicit target on canonical volume, one may search also for $b$ and the vertical twist making the section in [Section 4 of the bounded-degree proof](BoundedDegreeLift.md) exist, by coherent cohomology in degree zero. The twist can be restricted to positive multiples of a fixed very ample divisor on the base, by clearing poles and further twisting. The intersection lower bound there then suffices to choose the final curve degree. These are effectivity assertions without complexity estimates.

In particular:

* For each $1\le j\le d$ this gives a residue-field preserving bijection on closed points of degree exactly $j$ between $Y$ and $X$. The maps to the labels and to projective space recover the full residue field by uniqueness after base extension. Thus one can prescribe a disjoint list of point sets, with multiplicity of labels, in dimension $N$.
* Any question about existence of degree-$j$ points or of points of degree at most $d$ on proper closed subschemes of $\mathbb P^N$ over $k$ therefore reduces effectively to the corresponding question on smooth projective geometrically integral $N$-folds of general type with any prescribed lower bound on canonical volume. No undecidability premise is needed for this implication. In particular this transfer concerns projective inputs. Passing from affine equations to projective ones by homogenization alone could introduce extra points at infinity.

