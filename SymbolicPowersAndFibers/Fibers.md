# Geometry of every nonempty fiber on the frame charts

Use [the quotient notation](Quotient.md). Fix a geometric base point with alternating matrix $M$ of rank $r$. Put

```math
 t=p-r,\qquad 2s=h-r .
```

For even $c$ call the point marked-radical if $Me=0$. At such an attained point $s,t\ge1$. Define $(u,v)=(s-1,t-1)$ in this exceptional case and $(u,v)=(s,t)$ otherwise.

**Fiber rule.** Every nonempty scheme fiber of the full polynomial-invariant map on the charts is irreducible, normal, Cohen–Macaulay and strongly $F$-regular. Its only possible singularities, up to smooth factors, are those of

```math
 Z_{u,v}=\{Y\in\operatorname{Mat}_{2u,v}:Y^tJ_{2u}Y=0\}
```

with its indicated equations, where $J_{2u}$ is nonsingular alternating. Zero sizes denote a point. More precisely it is locally a product with this cone over a smooth irreducible base. Its divisor class group is zero for $u=0$ or $v\le u$, and is infinite cyclic otherwise. It is Gorenstein precisely for $u=0$ or $v\le u+1$.

**Flatness rule.** At any tensor over this point the quotient map is flat exactly when

```math
 s=0\quad\text{or}\quad t\le s+1.
```

In particular a smooth fiber over a smooth quotient point need not imply flatness. The distinction between $(s,t)$ and $(u,v)$ matters.

## Removing the frames

The local product in [Quotient](Quotient.md) gives a scheme isomorphism of the full fiber to $H$ times the intermediate fiber at one chosen point of $B$. Indeed act on each tensor by the inverse of the frame coordinate in $H$, and retain that coordinate as the first component. The inverse is the action itself. The same product description identifies flatness for the two maps, since the intermediate map on these charts is identity on the smooth frame factor times the normalized map. Open chart conditions impose no further equations on the fiber.

## Intermediate fiber as a bundle

An ordered symplectic frame here means an isometric embedding of a nonsingular alternating space into a fixed symplectic space. Such embeddings form a smooth irreducible homogeneous space. Completing an embedding to a basis of the target can be done locally by projection and symplectic basis completion. All the following changes are regular on those opens, over rings as well as fields.

For odd $c$ the fixed row $\lambda$ splits off. For the remaining map fix a complement of the radical in the domain of $M$. Its image is a symplectic frame of size $r$; the remaining $t$ columns lie in its symplectic orthogonal complement of dimension $2s$ and have zero pairings. This is the stated $Z_{s,t}$ bundle. For even $c$ with $Me\ne0$, choose the nonsingular complement containing $e$. Use frames carrying $e$ to $w_c$. The same remaining equations apply. The base of marked frames is homogeneous under the smooth symplectic stabilizer of $w_c$.

For even $c$ with $Me=0$, split a fixed hyperbolic pair beginning with $w_c$. All columns are perpendicular to $w_c$. They have arbitrary components along $w_c$ (except the prescribed column $e$), and project to the symplectic space of dimension $h-2$ complementary to the pair. Drop column $e$ and take a basis adapted to the remaining radical. The projected map has an ordinary symplectic frame of size $r$ and the residual equations are $Z_{s-1,t-1}$. The $p-1$ free coefficients along $w_c$ contribute an affine factor. This accounts for the subtraction in both indices.

The nullcone theorem of [Pandey, Tarasova and Walther, Theorems 3.6 and 4.1](https://arxiv.org/pdf/2310.01816) gives the prime, strongly $F$-regular cone with precisely the displayed class group and Gorenstein criterion for positive sizes. The field is perfect and therefore $F$-finite. These cones are geometrically integral, also seen on the dense maximal-rank locus by choosing an isotropic image then a surjection. Strong $F$-regularity is local for these finite type rings and passes through the smooth coordinate factors (one may use the explicit rational basis charts). The Gorenstein criterion ascends and descends along the smooth surjective product charts. The symbol $F$ in $F$-regularity denotes Frobenius.

## Why the class group calculation is global

All the bases in the bundle description, including the extra group $H$, are smooth rational varieties with zero class group. Here are details to avoid inferring the global conclusion just from local products.

The symplectic group has zero class group and only constant units. Induct on the dimension using projection to its first vector in punctured affine space. The fiber is the stabilizer of a nonzero vector. After fixing a partner and a complementary symplectic space of dimension $d-2$, elements of this stabilizer are parametrized by a symplectic change on the complement, an arbitrary complementary displacement of the partner, and one scalar along the fixed vector. The fixed-vector coefficients on the complement are determined by the pairings with that partner. This gives the product as varieties of $\operatorname{Sp}_{d-2}$ and affine $(d-1)$-space. The projection is locally trivial by basis completion. The induction starts at the trivial group. The punctured affine base has constant units and zero class group by codimension at least two.

For clarity the class group principle used here is the following. In a locally trivial bundle of integral normal varieties with integral fibers, if the generic fiber has zero class group then any divisor becomes vertical after subtracting a principal divisor. Vertical prime divisors are pullbacks of prime divisors on the base, by local triviality and geometric integrality. Thus a base of zero class group gives a total space of zero class group. This proves the induction over arbitrary extension fields too. Units restrict to constants on the generic fiber and then descend by local sections. For a space of symplectic frames the acting group maps onto it with locally trivial fiber a smaller symplectic group, also for frames with prescribed first vector using the stabilizer as acting group. A pulled-back divisor that is principal has defining function constant up to a base rational factor on the generic fiber, since there it has zero divisor and units are constants. Hence the original divisor is principal. The same argument gives constant units. Products with the other indicated bases have zero class group by the bundle principle.

Finally restriction to the generic fiber of the cone bundle is surjective on divisor classes by closure of divisors. Its kernel comes from vertical divisors and is zero by the preceding paragraph. The complement is symplectic over the function field so the generic fiber is the split cone. The cited class group theorem holds over that field. This proves the global formula.

## Local singularities

At a point of cone rank $j$, choose $j$ independent columns. They form an ordered isotropic frame, varying smoothly. Complete to hyperbolic pairs locally and express remaining columns in this frame and its symplectic complement. Coefficients along the frame are free and the residual cone is $Z_{u-j,v-j}$ at its vertex. The vertex is smooth exactly when $u-j=0$ or $v-j\le1$ since otherwise the defining ideal contains a nonzero quadratic and no linear forms. Thus the singular strata have

```math
 j<\min(u,v-1).
```

This also gives the fiber dimension: start with the base dimensions in the bundle above and add

```math
 d(2u+v)-(3d^2-d)/2,\qquad d=\min(u,v).
```

Indeed the rank-$d$ image is an isotropic $d$-plane, imposing $\binom d2$ conditions on the ordinary Grassmannian by successive perpendicular choices. The remaining choice is a surjection onto that plane.

## Flatness proof

It suffices to study the ordinary map from all $p$ columns to their alternating Gram in dimension $h$. For odd $c$ the other variable is free. For even $c$ restrict to the open set with marked column nonzero. Near any such column the map is the product of the fixed-mark map with an irrelevant smooth source factor, by moving the column to $w_c$ with a local symplectic basis. This preserves and reflects flatness. In particular the nonempty open part of a Gram fiber has unchanged dimension.

At a rank-$r$ base point split off the nonsingular Gram block. Its entries and the cross entries are free coordinates near that block. To see this on the source, choose the first $r$ columns as a symplectic frame for the varying invertible block, locally identifying the block with a fixed standard form by symplectic elimination. Coefficients of the other columns along the frame are determined by their cross entries. The residual map is exactly the Gram map from $2s$ by $t$ matrices to $\operatorname{Alt}_t^{\le 2s}$ over zero. Thus smooth frame coordinates and identity factors can be dropped.

If $s=0$ the residual target is a point. If $s>0$ and $t>2s+1$, the origin of the residual target is singular, so flatness is impossible by descent of regularity under flat local maps from a regular source. Otherwise the target is affine space of dimension $\binom t2$. The irreducible zero fiber has dimension given by the cone formula with $u=s,v=t$. Subtracting its expected dimension $2st-\binom t2$ gives zero for $t\le s$, and $(t-s)(t-s-1)/2$ for $t>s$. At every closed point of that fiber the dimension is the same. Miracle flatness over a regular base with Cohen–Macaulay source gives the assertion when the excess vanishes. The flat dimension formula rules it out when positive. These arguments persist over algebraically closed extension fields.
