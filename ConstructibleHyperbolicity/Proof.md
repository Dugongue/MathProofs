# Arbitrary constructible loci of hyperbolicity in smooth families of affine hypersurfaces

*Research note. Independent verification is pending.*

## The local realization theorem

Let $T$ be an affine complex variety, $E\subset T$ any constructible set, and $P$ any finite set of points of $T$.

**Theorem.** In every sufficiently large degree $d$ there are a Zariski open $T^\circ\subset T$ containing $P$ and a polynomial family of affine hypersurfaces $U_t\subset\mathbf A^8$, $t\in T^\circ$, with all the following properties.

1. The projective closures $H_t\subset\mathbf P^8$ and the sections by the fixed hyperplane at infinity are smooth families over $T^\circ$. Every $U_t$ has the homotopy type of a wedge of $(d-1)^8$ seven-spheres.
2. Each of Brody hyperbolicity, Kobayashi hyperbolicity, Borel hyperbolicity and tautness holds **exactly** at the parameters in $E\cap T^\circ$.
3. On every other fiber there is exactly one nonsingleton Kobayashi zero class. It is a straight affine line and contains the image of every nonconstant entire curve.
4. On every fiber all holomorphic maps to complete Kobayashi hyperbolic spaces or to spaces hyperbolically embedded in compact complex spaces are constant. The hyperbolic fibers are incomplete.

Thus even the germ of the common locus of the four properties can be any constructible germ. For example on the parameter line it can consist just of the origin, or it can be precisely the complement of the origin in the indicated open neighborhood. In the first case hyperbolicity fails to be open even in the ordinary topology. In both cases the projective closures and the divisors at infinity stay smooth. If $T$ is smooth the pairs are differentiably locally trivial by proper smooth trivialization respecting the divisor.

The neighborhood qualifier matters. No global assertion over an entire affine parameter space is made, and the theorem does not assert that hyperbolicity is always a constructible property in an arbitrary family. In contrast to the affine situation considered here, compact complex manifolds have openness of Kobayashi hyperbolicity by the Brody reparametrization theorem.

## 1. Activating a line and moving it to infinity

Express the complement $T\setminus E$ as a disjoint finite union of pieces

$$
V(F_{i1},\ldots,F_{i k_i})\cap\{g_i\ne0\}.
\tag{1}
$$

Indeed take the Boolean atoms of the finitely many polynomial zero tests involved in a constructible description, multiplying each list of required nonzero functions.

Fix a hyperplane $L$ at infinity. In a linear $\mathbf P^4\subset L$ take a plane $B$ and finitely many lines $\ell_i$, all pairwise disjoint. This is possible by the dimensions and general position. Choose a vector $v$ representing a point outside $L$ and lifts $p_i,q_i$ spanning the vector plane of $\ell_i$. Inside the $\mathbf P^5$ spanned by $\mathbf P^4$ and $[v]$, use the lines

$$
C_i(t)=\mathbf P\big(\operatorname{span}\{p_i+g_i(t)v,q_i\}\big).
$$

They stay disjoint from one another and from $B$ by projection from $[v]$. The line $C_i(t)$ lies in $L$ precisely when $g_i(t)=0$.

At parameter $t$ prescribe the scheme $S_t$ consisting of $B$ together with those $C_i(t)$ for which all $F_{ij}(t)$ vanish. This is a disjoint union of reduced linear spaces. By (1), off $L$ it is empty on $E$ and a single affine line elsewhere.

There is a fixed finite list of homogeneous generators $G_j(t,x)$ of one degree $a$ in $x$, polynomial in $t$, generating the ideal sheaf of $S_t$ after twisting, for every $t$. For each line use its moving linear equations, obtained by the shear defining the displayed span, and also all $F_{ij}(t)x_l$ for the ambient homogeneous coordinates $x_l$. This list generates the line ideal if active, and the unit ideal as a sheaf otherwise. Take the products of one generator from each such list and one linear equation of $B$, ranging over generating linear equations of $B$. Disjointness identifies the product ideal sheaf with the ideal sheaf of the union. Flatness of the prescribed schemes is neither needed nor expected.

## 2. Uniform jet conditions over the parameter space

We give the dimension adjustment needed to use *Prescribing the zero class of the Kobayashi pseudodistance on a smooth hypersurface* over a positive-dimensional base. Choosing a good equation separately on each fiber would not produce a polynomial family.

Write $N=8$, $k=N-1$ and choose

$$
\delta>N(k+1)+\dim T+k+1.
$$

For each degree $d=e+(r+k)\delta$ with $a+k\le e<a+k+\delta$ use

$$
F_t(x)=\sum_{|J|=\delta} x^{(r+k)J}
   \sum_j G_j(t,x) A_{Jj}(x),
$$

where the $A_{Jj}$ are independent forms of degree $e-a$ with coefficients constant over $T$. These powers use fixed projective coordinates chosen so the vertices avoid each of the finitely many $S_t$ for $t\in P$. One may add a point of every irreducible component to $P$ at the beginning.

Recall the compact space of pairs of a point and a limiting Veronese osculating plane from Section 2 of the disk construction. It has dimension at most $N(k+1)$. For a fixed $t$ and such a pair centered off $S_t$, one nonvanishing generator times arbitrary forms of degree $e-a\ge k$ gives every Taylor polynomial of order $k$. The active columns of the divided row matrix in each coordinate chart thus vary independently and surjectively, just as in the original construction. For an active coordinate set of size at least two the codimension of rank failure is at least $\delta+1-k$. The codimension of positive-dimensional common vanishing in the active auxiliary projective space is at least $\delta+1$, by the first failure to cut dimension. Both exceed $N(k+1)+\dim T$. Therefore even after allowing all $t$ and all such pairs, the images of the bad incidences have proper closures in the coefficient space. A nonempty open of the constant choices of $A_{Jj}$ works simultaneously for every $t$.

In particular the degree thresholds of the disk estimate can be chosen uniformly. The exponent $M$ in Section 3 of that construction comes from polynomial ideal membership with bounded degrees and numbers of variables. Those bounds depend here on $N,k,\delta,e,a$ and the number of generators, and are independent of $t$ and $r$. The residual estimates only require $r$ to exceed a bound from these data. The subsequent positive constants in the metric proof may depend on each individual fiber. They are not required to vary continuously with $t$.

## 3. Smoothness and hyperbolicity

For a fixed $t\in P$, require vertex avoidance and smoothness of $H_t=(F_t=0)$ and $D_t=H_t\cap L$. Away from $S_t$ apply Bertini to both linear systems. On $S_t$ the moving coefficients permit all first derivatives annihilating the tangent space of the corresponding linear component, since the generators generate its ideal locally and some powered monomial is nonzero. For a component of dimension $j\le2$ this gives $8-j$ independent conditions for singularity of $H_t$. On $L$ it gives at least $7-j$ conditions for singularity of $D_t$, even for a component entirely at infinity. Both exceed the dimension of the locus under consideration. The conditions therefore define a nonempty open for this parameter. Intersect the finitely many opens with the open of Section 2, and fix the coefficients there. Smoothness of the two hypersurfaces and vertex avoidance persist on an open neighborhood $T^\circ$ of $P$, by properness of projective incidence. The relative Jacobian criterion gives smooth families over this open.

For every $t\in T^\circ$, the disk estimate now gives separation of distinct points of $H_t$ unless both are in $S_t$, and confines every nonconstant entire map to $S_t$. A punctured disk meeting the complement of $S_t$ extends into $H_t$. Consequently on $U_t=H_t\setminus L$ any two distinct points are separated unless they lie on the unique active affine line when present. On that line the distance vanishes because it is the complex plane in one variable. The line contains nonconstant entire curves and the holomorphic map given by the exponential in an affine coordinate is not algebraic. Thus all four properties fail when this line is present, since tautness implies Kobayashi hyperbolicity.

When the line is absent, all of $S_t$ lies at infinity. Punctured-disk extension and the [curve criterion for Borel hyperbolicity](https://doi.org/10.1002/mana.201900098) give algebraicity. Tautness follows from the height proof of *A taut affine hypersurface where every bounded number of disks gives the wrong asymptotic distance*. To check its generator estimate, let $\ell$ be an equation of $L$. Every active linear ideal, including the ideal of $B$, contains $\ell$ among the span of its linear generators. For each inactive one the generators span all linear equations. Hence $\ell^a$ is in the span of the products $G_j(t,x)$. On unit lifts the normalized generator norm is bounded below by a positive constant times $|\ell|^a$, exactly the exponential lower bound in the affine height required in that proof. The resulting uniform height bounds on compact subdisks give tautness.

Finally $B$ is present on every smooth section at infinity. The short transverse chains and local obstruction of *An affine hyperbolic hypersurface whose completion adds one point and admits no holomorphic realization*, Sections 3 and 5, apply at $B$. They give both the assertion on targets and incompleteness on the hyperbolic fibers. The topology follows by deformation of the smooth transverse pair to the Fermat pair as in *Testing affine hyperbolicity on simply connected smooth hypersurfaces*, Section 2. This proves the theorem.
