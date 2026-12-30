# Interpolation at two or more points on a smooth cubic

Work over an algebraically closed field of characteristic zero. Let $Y\subset\mathbf P^{n-1}$ be a smooth cubic with second fundamental form of rank at least six at every geometric point. Let $X$ be its affine cone. Assume
$$
 m\ge2,\qquad d\ge2m-1,\qquad n\ge254+52m.
$$
In particular for two points one can take $d\ge3$ and $n\ge358$.

**Theorem.** Prescribe nonzero vectors on $X$ at $m$ distinct points of the projective line, using chosen frames of $\mathcal O(d)$ there. The vectors may coincide. The affine scheme of degree-$d$ tuples with those values and with cubic identically zero is a nonempty integral complete intersection with terminal singularities of dimension
$$
 D=n(d+1-m)-(3d+1-m).
$$
All its ordinary jet schemes are normal and integral of the expected dimension. Its open subset without base points is nonempty.

Consequently simultaneous evaluation from the **smooth-source** genus-zero stable-map stack of degree $d$ with $b\ge m$ ordered markings to $Y^m$ is surjective and flat. Every geometric fibre is integral and locally a complete intersection with terminal singularities in smooth charts, of dimension $D+m+b-4$. Its coarse space has rational singularities.

For two markings the same conclusions extend to the open of nodal and smooth sources where the path between the markings contains a component of degree at least three, including the component carrying both if they lie on one component. We explain why a statement for the full compactification would fail.

We use [the weighted tensor estimate](../WeightedCubicBound/WeightedGap.md), [the balanced bound](../WeightedCubicBound/README.md), [the linear bound](../LinearCubicBound/README.md) and [one-point evaluation](../PointedCubicFibres/README.md). With several prescribed endpoints the positive grading of the rooted system need no longer exist. We separate the linear and quadratic conditions at the markings before applying the cubic estimate.

## 1. Three sets of equations

We also work over $A=K[t]/(t^N)$ with varying prescribed data. The marked sections are disjoint modulo $t$, and the prescribed vectors satisfy the cubic over $A$ with nonzero reductions. Let $G$ be the product of the $m$ linear factors of the markings. Put $u=d-m$, $V=H^0(\mathcal O(u))$, $W=H^0(\mathcal O(2u))$, $U=H^0(\mathcal O(3u))$. Subscripts $A$ denote extension of scalars. Choose an interpolating tuple $a$ of degree $d$. All candidates are
$$
 x=a+Gy,\qquad y\in V_A^n .
$$
Write $f$ for the equation and $T$ for its symmetric trilinear form. After division by $G$ the equation becomes
$$
 f(a)/G+3T(a,a,y)+3G T(a,y,y)+G^2 f(y)=0 .
$$
First evaluate at the markings. This imposes $m$ independent affine linear conditions on $y$, since the gradients there are primitive and $u\ge m-1$ permits independent evaluation. Solve them, leaving an affine space with translation module $E$ free of codimension $m$ over $A$.

Next divide by $G$ again and evaluate at the markings. The resulting $m$ equations $Q_i$ have degree at most two. In coordinates on $E$ obtained by independent evaluations and their common kernel, their quadratic parts are on separate blocks. On the $i$-th block the form is $3T(a_i,-,-)$ on the affine tangent hyperplane at the prescribed vector $a_i$, up to a unit. This has rank at least six modulo $t$ since the radial direction is in its radical and the induced form is the second fundamental form. Linear terms may mix blocks.

Finally project the same last polynomial of degree $3d-2m$ onto the submodule divisible by $G$, using any linear splitting of evaluation, and divide that projection by $G$. This gives equations $P$ with values in $U_A$. Their cubic part on $E$ is $f(y)$ restricted to the translation variables. The two divisions before projection were legitimate identities after imposing the prescribed values and the linear conditions respectively. The splitting makes the last two sets of equations simultaneous, with no condition needed to define $P$.

## 2. The cubic rank estimate after the linear constraints

For $\lambda\in U_A^*$, where the dual is over $K$, let $r$ be the rank of $(x,z)\mapsto\lambda(xz)$ on $V_A\times W_A$. Let $L$ be the least integer with $\lambda(t^L U_A)=0$. If $\lambda\ne0$ then $1\le L\le r$. Indeed choose a product of binary monomials on which the coefficient at $t^{L-1}$ is detected. Multiplying the two monomials by powers of $t$ from $0$ to $L-1$ gives an invertible anti-triangular submatrix.

We record the rational-curve specializations of the product arguments. Two nonzero spaces of binary forms have product dimension at least the sum of the dimensions minus one, by taking strictly increasing leading degrees in each after dehomogenizing and following a monotone path in the two lists. Thus for two subspaces of $V$ the loss in $W$ is at most twice the sum of codimensions, including when one is zero. The even and odd layer argument of the linear bound, §1, gives loss at most four times that sum over $A$ for arbitrary $K$-subspaces.

For the left and right kernels of the pairing let $a_i$ be their common layer codimensions, nonincreasing with sum $r$ by the same Smith argument. In a pair of layers $(i,i)$ or $(i+1,i)$ the loss of their product in $U$ is at most $3/2$ times the sum of their codimensions. For nonzero layers the coefficient one suffices. If the left layer vanishes both codimensions equal $\dim V$, and $\dim U\le3\dim V$. The right layer cannot vanish since $\dim W>\dim V$. The zeroth index is used only once on the left, and the constant-rank tangent annihilates the kernel product. Thus
$$
 \dim\{\lambda\mid\operatorname{rank}=r\}\le6r-3/2\qquad(r>0).
 \tag{1}
$$

The phase from $\lambda$ factors through length $L$, where the pairing has the same rank. Write $B$ for the cubic tensor of $\lambda(f(y))$ on the unrestricted length-$L$ space. The weighted proof, §§1–3, with $p=4$ and $R=R(4)=13/2$, gives weights $\beta_1=\beta_2+\beta_3=R$ and G-stable rank at least $nr$ over the complex numbers. This uses the product loss four just proved and the unit-weight stable rank $n$ of the smooth cubic.

Let $\gamma$ be the geometric rank after restricting all three arguments to the reduction of $E$ at length $L$. The tangent argument of §2 of the weighted proof gives annihilating subspaces there of codimensions $(a',j,j)$ with $a'+j=\gamma$. In the full spaces add $mL$ to each codimension. The resulting weighted cover gives
$$
 nr\le R\gamma+2RmL,\qquad
 \gamma\ge nr/R-2mL.
 \tag{2}
$$
Free higher coefficients do not change this geometric rank. As in the linear bound, these geometric estimates pass to arbitrary algebraically closed fields of characteristic zero and spread to a dense open of a finitely generated integral model over $\mathbb Z[1/6]$ for each fixed length. Explicitly, stratify by $L,r$ and use constructibility of the failure of (2) by fibre dimensions, then project to the model. Preserve the indicated units and rank minors in §1 as well.

## 3. A second estimate using shifts of high order

On any closed fibre of this open, take finite extensions of its residue field of cardinality $q$. For scalar functionals $\mu_i$ on $A$ of conductors $H_i$ defined as for $L$, consider the normalized character sum $S$ on the affine space with translation module $E$ for the phase
$$
 \lambda(P)+\sum_i\mu_i(Q_i).
$$
By two differences as in §5 of the linear bound,
$$
 |S|\ll q^{-nr/(4R)+mL/2}\qquad(r>0).
 \tag{3}
$$
There is also the estimate
$$
 |S|\le q^{-3J},\qquad J=\sum_i(H_i-L)_+ .
 \tag{4}
$$
Indeed average over shifts in $t^L E$ and apply Cauchy–Schwarz to the average over the original variable. The square of the absolute value is bounded by the average over such shifts of the absolute normalized sum of the single difference. The $\lambda$ part disappears. The remaining difference is affine linear, so the inner absolute value vanishes unless its linear part is zero. On block $i$ use six rows and columns of the polar matrix giving a unit minor. For $H_i>L$ the six tests against arbitrary elements of $A$ require the corresponding six output coordinates to vanish modulo $t^{H_i}$, since the annihilator ideal of $\mu_i$ is $(t^{H_i})$. This costs $6(H_i-L)$ scalar conditions on the shift, independently in different blocks. Taking the square root proves (4).

For $r=0$ we have $L=0$. A nonzero tuple of quadratic functionals contributes in total $O(q^{-2})$, since at most $q^{\sum_i H_i}$ choices have the stated conductors. For $r>0$ take the geometric mean with powers $2/3$ on (3) and $1/3$ on (4). There are at most $q^{mL+J}$ choices of the quadratic functionals at the given conductors. Combining with (1), the exponent after summation is at most
$$
 6r-3/2 + \frac43 mL - \frac{nr}{6R}
 \le -2 .
$$
Here $L\le r$ and $6R(13/2+4m/3)=253.5+52m$. The ranks and conductors range over fixed finite sets at each length. Orthogonality now gives
$$
 \#\{\text{solutions over }A\}=q^{ND}+O(q^{ND-2}).
 \tag{5}
$$
Indeed the remaining variable rank is $n(u+1)-m$ and the equation rank is $m+3u+1$. The estimates are for each fixed length and require no uniformity as $N$ increases.

## 4. Terminality and varying data

For constant prescribed data, (5) gives geometric irreducibility and expected dimension in each length by Lang–Weil and the equation count, exactly as in §6 of the linear bound. Include lengths one and two for the constant reductions in each specialization. In length two a singular centre has tangent fibre dimension at least $D+1$. Thus irreducibility and dimension $2D$ first force a nonempty smooth locus and then singular codimension at least two in length one.

Even for varying prescribed data over $A$, every smooth solution at the centre has $q^{(N-1)D}$ lifts by the full Jacobian rank in the free variables. Subtracting these from (5) bounds the count over deficient centres by $O(q^{ND-2})$. Lang–Weil along splitting extensions and constructibility as in the linear bound give dimension at most $ND-2$ over deficient centres in characteristic zero for any such prescribed arc, and total dimension $ND$. The specialization may be chosen separately for every arc and length. For constant data the complete intersection and smooth dense open imply reducedness at every length. Serre's criterion gives normality and the [terminal jet criterion](https://arxiv.org/pdf/math/0301164#page=2) gives terminality.

A tuple with a base point away from the markings cannot be smooth. Its linearized cubic vanishes at that point whereas evaluation there on the space of target sections vanishing at the markings is nonzero. Thus the smooth locus supplies the asserted nonempty open without base points.

Allowing each prescribed vector to vary by a nonzero scalar over a fixed projective point adds $m$ smooth parameters. The configuration of $b$ ordered markings adds $b$ more. The resulting space is flat over this smooth parameter space by the equation count and miracle flatness. It is integral by the integral geometric fibres and integral base. For every jet of these parameters the preceding bounds apply, hence a deficient centre still gives an excess of at least two after adding the base jet dimensions. Any singular centre of the total space is deficient in the fibre variables. The same normality and terminality argument therefore applies. Dividing out the common scalar and source transformations subtracts four dimensions in smooth stack charts. Allowing the target points to vary gives flatness over $Y^m$ by the same fibre dimensions. Rational singularities descend to the coarse spaces by finite quotients as in [the stable tree argument](../StableCubicTrees/README.md).

## 5. Two marks on a tree

Take $m=2$. The degrees here are nonnegative and the path condition is open since smoothing edges adds degrees and takes the marked path onto the new path. On a fixed source choose a component of degree at least three on the path. First treat the branches leading from each constrained marking up to this component, excluding the component itself, by the outward one-point construction of [Pointed cubic fibres, §§2–3](../PointedCubicFibres/README.md). A mark on the component gives its value directly. The two incoming points on the component are distinct and their vectors are primitive, including for jets. Apply §§1–4 at these two points, then treat any remaining branches outwards by the same one-point construction.

For fixed frames and values each step is flat with nonempty geometrically integral fibres. Thus the space is integral. If the total degree is $d$, the two prescribed values leave $n(d-1)$ free variables and $3d-1$ cubic equations, by adding the rooted and two-point counts. A deficient centre requires a deficient step by the triangular Jacobian. The uniform estimates for arbitrary incoming jets supply an excess of two there. As before this proves terminality on the fixed-source open without base points.

For clarity the source may now vary, including smoothing of nodes. In the smooth charts for prestable curves with line bundle used in [Pointed cubic fibres, §4](../PointedCubicFibres/README.md), evaluation of both the line bundle and its cube at the two marks is onto. Indeed the chosen component separates two distinct incoming points and interpolation there combines arbitrary sections previously constructed from either marking. All other branches extend a given value. The first cohomologies vanish by nonnegative multidegrees. Hence after prescribing both evaluations we have a smooth ambient space with $3d-1$ equations and flatness over the smooth source base by the fixed-source dimensions.

Here is the jet bound over varying charts. Centres with at least two nodes give excess at least two by the multiple-node argument of [terminal cubic trees](../TerminalCubicMaps/TerminalTrees.md). The fixed-source complete intersection is log canonical, so inversion of adjunction lifts the ambient log canonical pair weighted by $3d-1$ through the smooth parameters retaining two node divisors. Each contributes at least one to the contact cost. At a single node the slice where the node persists is terminal by the fixed-tree argument with varying markings and frames. Indeed the two components can each be trivialized locally in smooth charts, with attaching sections varying, and the same uniform estimates apply to every parameter jet. The singular centres of the total evaluation fibre on that slice are singular on the slice by the Jacobian criterion. Precise inversion of adjunction along those centres gives at least one for the ambient minimal log discrepancy with the node divisor retained, hence at least two after removing it, as in the cited proof. Smooth domains were treated in §4. These bounds prove terminality in smooth charts. The smooth-domain locus is dense by flatness over the source charts and independent smoothing of the nodes, proving integrality. The same dimension and flatness arguments give the evaluation statement on this open.

Finally consider just two marks with equal prescribed projective value. Attach a contracted component carrying both marks to a smooth positive-degree component. The attachment value on the latter is prescribed once. By the one-point theorem this stratum has dimension $(n-3)d-2$, while the expected two-point fibre dimension is $(n-3)d-n+1$. Thus extending flatness with that dimension to the full compactification is impossible.
