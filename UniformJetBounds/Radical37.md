# A bound for all fibres via a generic multiplication pairing

Fix $r\ge2$ and work over an algebraically closed field of characteristic zero. Let $f$ be homogeneous of degree $d\ge2$ on $k^n$. Write $\rho$ for the codimension of its critical locus in affine space. Set
$$
      p=d-1,\quad b=2^{r-1},\qquad
      \eta=\rho/p^r-3^r-b+1 .
$$

**Theorem.** Suppose $\eta\ge0$. For every finite local $k$-algebra $A$ of embedding dimension at most $r$, residue field $k$ and length $L$, the map $A^n\to A$ given by $f$ has integral complete intersection fibres of dimension $(n-1)L$. In each fibre the portion with critical residue has codimension at least $b-1+\eta$.

In particular this applies to [Mustaţă's Question 5.10](https://arxiv.org/abs/1404.7731) for isolated homogeneous singularities with $n\ge(3^r+2^{r-1}-1)(d-1)^r$. This bound improves the [factorial estimate](../GeneralizedJetDimensions/ConeJets.md) for sufficiently large $r$. Compare also the [balanced coefficient argument](Cube37.md), which has different degree dependence. The estimate here allows positive-dimensional singular loci.

## Two dimension estimates

For a finite local quotient $B$ of $A$ of length $h$, the equations $\nabla f(y)=0$ on $B^n$ have codimension at least $\rho h/p^r$. Indeed degenerate $B$ by the [monomial filtration](Polar37.md) and then give the coefficient at each surviving exponent $\beta$ weight $\|\beta\|^2$. Whenever $p\beta$ survives, the least weight part of the gradient system at $p\beta$ is $\nabla f(y_\beta)$ by strict convexity. These conditions use disjoint variables. There are at least $h/p^r$ such indices, by rounding surviving exponents down after division by $p$. Homogeneity permits projective semicontinuity at both steps.

For $\lambda\in A^*$ let $I_\lambda$ be the radical of $(a,a')\mapsto\lambda(aa')$. The space of functionals of rank $h>0$ has dimension at most
$$
                      bh-(b-1).
$$
Indeed their radical quotients are Gorenstein by the perfect pairing. The ideals are a subfamily of punctual Gorenstein schemes in $r$-space, of dimension at most $(b-1)(h-1)$ by the [punctual dimension theorem](../JetThresholdsAndApplications/Geometry36.md). The choices of functional on the quotient add at most $h$.

## A square containment

Take the generic point $x$ of a component of the critical-residue part of a fixed fibre. Work over sufficiently large algebraically closed extension fields. Put $J=(\partial_i f(x))\subset A$ and $l=\dim A/J\ge1$. Choose $\lambda$ generic in $J^\perp$ over $x$, contributing $l$ parameters. For $I=I_\lambda$ and $h=\dim A/I$ one has
$$
                       I^2\subseteq J\subseteq I.
$$
The right inclusion follows since $J$ is an ideal. For every $\nu\in J^\perp$, the multiplication pairing for $\lambda+t\nu$ has rank at most $h$ by generic maximality. Choose a basis splitting off its nonsingular block at $t=0$. Bordering that block with one row and one column from $I$, the first-order term of the determinant is the invertible block determinant times $\nu(aa')$ for the corresponding basis elements of $I$. This vanishes, proving the left inclusion.

Consequently $\dim A/IJ\le\dim A/I^3\le3^r h$. For the last inequality lift $I$ to an ideal in the polynomial ring in $r$ variables presenting $A$. The initial ideal of the cube contains the cube of the initial ideal. Every monomial outside the latter cube rounds down after division of exponents by three to one outside the initial ideal, with at most $3^r$ preimages.

## Counting in the opposite order

Specify $\lambda$ first. Since $J\subseteq I$, the image of $x$ in $(A/I)^n$ costs at most $nh-\rho h/p^r$ parameters by the gradient estimate. For lifts with $f(x)$ fixed the differential on $I^{\oplus n}$ has image $IJ$, so the tangent bound gives at most $n(L-h)-L+3^r h$ more parameters. Subtracting the $l$ parameters of the auxiliary functional gives
$$
 \dim\overline{\{x\}}\le (n-1)L-(b-1)-\eta h-(l-h)
                       \le (n-1)L-(b-1)-\eta .
$$

Finally each scalar level $f=a$ is integral. For $a=0$ any factorization gives critical points on the common zero set of two positive-degree homogeneous factors, of codimension at most two, contradicting $\rho>2$. For any $a$ take highest homogeneous parts of a putative factorization. The noncritical open of the scalar level is nonempty, and each lift along a one-dimensional socle extension with specified target is locally an affine bundle of relative dimension $n-1$ there by the nonzero differential. Thus the noncritical part of the desired fibre is smooth irreducible of dimension $(n-1)L$. Its complement is strictly smaller. The $L$ equations force each component to meet this open and give a complete intersection, reduced by unmixedness and generic smoothness.
