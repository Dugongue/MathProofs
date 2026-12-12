# How many isogeny classes are needed on a family of lines?

Consider an algebraic family of lines, with several rational functions of their Plücker coordinates interpreted as $j$-invariants. Ignore elliptic curves with complex multiplication (CM) and count the distinct complex isogeny classes among the rest. We call this integer $\rho$. For tuples of lines take the count across the whole tuple, so two entries can share a class.

**Result.** For every $k$ one can compute the exact Zariski closure of algebraic configurations with $\rho\le k$. This decides existence, finiteness and density, and finds the minimum attainable $\rho$ and a configuration attaining it when the family is nonempty. The closure may contain points of larger rank. We give a case where taking the inverse image of the closure in the space of $j$-invariants adds a spurious whole family of lines.

The argument is an informal deduction from [OpenAI, *Effective Zilber–Pink for mixed Shimura varieties*, Theorems 1.1 and 1.2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf), released December 12. All effectiveness assertions assume the listing theorem for the fixed modular power $Y(1)^m$ with the fixed auxiliary data specified in §6.3 of that manuscript. The uniform degree assertion uses its Theorem 1.1. Fields of definition of the configurations range over all number fields.

## The modular calculation

Identify $Y(1)^m$ with affine $m$-space using $j$. For an irreducible locally closed $Z$, write $S_Z$ for its smallest special closure and $\delta(Z)=\dim S_Z-\dim Z$. For locally closed $Y$, an optimum is an irreducible relatively closed $Z\subseteq Y$ with strictly smaller defect than every strictly larger irreducible relatively closed subset of $Y$. Write $\mathcal O(Y)$ for all optima.

The description of special subvarieties by modular equations and fixed CM coordinates is recalled in [Aslanyan, Eterović and Fowler, §2.1](https://arxiv.org/abs/2509.03160). In particular a special variety of dimension $s$ has $s$ free blocks. Each block lies on a modular curve with its coordinates mutually isogenous, and the blocks vary independently. Indeed, group coordinates linked by modular equations. A connected group is finite over any one of its coordinates since modular polynomials are monic in each variable. A group with a fixed CM coordinate is constant and CM throughout. If a cycle of isogeny conditions forces an isolated value, it too is CM. To see the latter, at a non-CM value lift a realizing tuple of periods to the upper half-plane. Choose rational positive-determinant fractional linear transformations along the edges realizing the indicated cyclic isogenies. Each loop fixes the initial period. A nonscalar rational transformation fixing a period would make it imaginary quadratic. All loop transformations are thus scalar, so varying the initial period along a spanning tree still satisfies every edge. Such a tuple cannot be isolated. Independent connected groups give a product after choosing irreducible components.

Consequently $\delta(\{y\})=\rho(y)$. Each non-CM isogeny class needs a free block. Conversely one can link its members by modular equations and fix the CM entries. Any isogeny of complex elliptic curves can be replaced by a cyclic one between the same endpoints by dividing out the largest full torsion subgroup in its kernel.

**Closure formula.** If $Y$ is locally closed over $\overline{\mathbf Q}$, then in the relative topology of $Y$,

$$
\overline{\{y\in Y(\overline{\mathbf Q})\mid \rho(y)\le k\}}^{\,Y}
=\bigcup_{\substack{Z\in\mathcal O(Y)\\\delta(Z)\le k}} Z. \tag{1}
$$

For the forward inclusion start at a point of rank at most $k$. If it is not optimal, enlarge to an irreducible relatively closed subset of no greater defect. Dimension increases, so we reach an optimum of defect at most $k$. The union on the right is finite and closed by the assumed listing theorem.

For the reverse inclusion take any such $Z$ and put $s=\dim S_Z$, $d=\dim Z$. Among the coordinates of $Z$ choose $d$ algebraically independent over $\overline{\mathbf Q}$. They come from different free blocks, since coordinates in the same block satisfy a modular equation. Projection to them is dominant onto affine $d$-space. The image of every nonempty open subset defined over $\overline{\mathbf Q}$ contains a nonempty open by Chevalley's theorem. It contains a tuple of CM values because the set of CM values is infinite and its $d$-fold product is Zariski dense. The fiber in the given open has an algebraic point. All coordinates in those $d$ blocks now have CM, so at most $s-d=\delta(Z)$ non-CM classes remain. This applies also when $d=0$ and gives the asserted density, which persists after extension to $\mathbf C$. The listing theorem supplies each $Z$ over $\overline{\mathbf Q}$ as required.

Thus for irreducible $Y$ the least bound giving a dense set is precisely $\delta(Y)$. For the numerical bound, fix the standard affine embedding in projective space. The sum of the degrees of the components of the closure in (1) is bounded by the recursive function of $\deg Y$ in Theorem 1.1 for this fixed embedding when $Y$ is irreducible. This one bound works for every $k$.

## Returning to the source

Let $T$ be any locally closed configuration space over a number field, for example ordered tuples of pairwise distinct lines lying on a given hypersurface and satisfying further polynomial incidence conditions. Let $f:T\to Y(1)^m$ be given by regular functions on the chosen domain. Rational expressions are handled by restricting to their domains. Constructible domains can be decomposed into finitely many locally closed pieces and the answers closed and united in the requested ambient space.

Process irreducible components separately over $\overline{\mathbf Q}$. For an irreducible piece $U$, form $Y=\overline{f(U)}$ by elimination and compute the right side $B$ of (1) for this $Y$.

* If $B=Y$, return all of $U$. The image of every nonempty open in $U$ contains a nonempty open of $Y$ by dominance and constructibility. Such an image meets the algebraic points of rank at most $k$, and a nonempty fiber over an algebraic point has an algebraic point when the open is defined over $\overline{\mathbf Q}$.
* If $B\ne Y$, all qualifying points lie on $U\cap f^{-1}(B)$, a proper relatively closed subset. Recurse on its irreducible components. The empty set returns the empty set.

Dimension drops on each recursive call. The two cases prove correctness by induction. A zero-dimensional closure gives the entire finite set of solutions, and a positive-dimensional closure implies infinitely many. Running through $0\le k\le m$ gives the minimum when $T$ is nonempty. To produce a witness, one may enumerate algebraic tuples together with CM certificates and finitely many modular equations exhibiting at most $k$ remaining blocks. Singular moduli can be enumerated by class polynomials, and the polynomial tests are exact. Once existence has been decided positively, this search terminates. At the least successful bound the witness realizes the minimum.

## Realization by lines and a fiber that disappears

By [Ganz, Theorem 2.1](https://hexagonmath.org/2612.00619v1), any projective parameter variety $W$ over a number field can occur as the full scheme of lines on a smooth hypersurface. In the coordinates of that construction the universal line over $z\in W$ is spanned by the two disjoint coordinate blocks carrying the same degree-$a$ Veronese vector of $z$, with $a\ge2$. A cross-block Plücker coordinate is a product of two degree-$a$ monomials, up to sign. On $z_0\ne0$ the ratio of the coordinates corresponding to

$$
(z_i z_0^{a-1},z_0^a)\quad\text{and}\quad(z_0^a,z_0^a)
$$

recovers $z_i/z_0$ using consistent block order. Thus taking $W$ to be the projective closure of an affine modular family realizes its individual $j$-coordinates by ratios of linear Plücker forms. One may restrict to the original locally closed family. For this direct realization the degree bound in (1) transfers to Plücker degree with a factor at most $(2a)^{\dim W}$ by the polarization $\mathcal O_W(2a)$.

For a different observation map use $W=\mathbf P^2$ and the affine chart with coordinates $x,y$. On its lines take the three values

$$
f(x,y)=(x,2x,xy+1/2).
$$

The image closure is the plane $(u,2u,v)$. Its rank-zero closure contains the entire vertical line $(0,0,v)$ because $0$ is CM and CM values of $v$ are dense. The inverse image of that vertical line includes every point with $x=0$. Yet all such points give $v=1/2$, which cannot be CM since singular moduli are algebraic integers.

In fact **none of the fiber $x=0$ belongs to the source closure**. The curve $(u,2u)$ is not special. Both coordinates vary, and no modular polynomial vanishes identically on it. For level one the relation is equality. For larger level the irreducible modular correspondence has projection degree greater than one, as a generic elliptic curve has more than one cyclic subgroup of that order with distinct quotient invariants. Distinctness follows for a non-CM source from the rank-one homomorphism group to an isogenous target, since two isogenies of equal degree to that target agree up to sign. Hence only finitely many $u$ make both entries CM, by (1) or the classical André–Oort theorem for modular curves in products. The actual rank-zero points therefore lie over a finite set of **nonzero** $x$. Their closure still avoids $x=0$. The recursive step tests the remaining values on the fiber itself and removes it.
