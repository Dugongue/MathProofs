# Finite bases for planar distance constraints

For a real field $K\subseteq\mathbb R$ and a set $A$ of points in the Euclidean plane, write

$$J(A)=\{x\in\mathbb R^2:\ \|x-a\|\in K\text{ for every }a\in A\}.$$

The anchors in $A$ can have arbitrary real coordinates. No condition relates their mutual distances.

**Finite basis theorem.** Suppose $K$ has degree at most $d$ over a purely transcendental extension of the rationals inside $K$. Under the Lang input below, there is a bound $H(d)$ on the number of strict decreases of $J$ as anchors are added one at a time in any order. In particular every set $A$, even an infinite one, has a subset $A_0$ of at most $H(d)$ anchors with exactly the same common neighbours.

For example, testing membership against infinitely many rational-distance constraints reduces to testing a bounded number of them. This is an existence theorem. It does not provide an algorithm to select those tests from an arbitrary presentation.

**Status.** Written mathematical argument, conditional on the interpretation of the upstream arithmetic statement specified below. No formal verification of these deductions is claimed. A [second argument](Graphs.md) gives an edge deletion theorem for rational distances using an additional geometric input.

## Why a finite basis matters

* An inconsistent system has an inconsistent subsystem of size at most $H(d)$. More generally the same bound works if candidates must belong to any fixed region.
* The distance relation excludes half-graphs of length greater than $H(d)$. Indeed, if $x_i$ passes test $a_j$ exactly for $j<i$, then test $i$ removes $x_i$. Only the diagonal failures and earlier successes are needed.
* Every inclusion-maximal rational-distance set $M$ equals $J(A_0)$ for a bounded subset of itself, since $J(M)=M$ for $K=\mathbb Q$. Up to isometry there are only countably many such sets, and each has a computable presentation. To see this, put two members at $(0,0),(r,0)$ with $r>0$ rational. A maximal set has at least two members. Subtracting squared distances gives rational first coordinate and rational squared second coordinate for every member. All candidates therefore lie in an effectively enumerable set of real algebraic pairs. The finite basis consists of such pairs and each test is decidable by exact algebraic arithmetic. This argument is nonuniform in $M$.
* In fact every rational-distance set is contained in such a computably presentable maximal set after an isometry, by taking unions of chains and applying Zorn's lemma. The isometry need not be computable.

## Arithmetic input and bounds

Use the following specialization of the Lang clause of Alpöge and collaborators' UniformBombieriLang statement. For an affine complex algebraic set in at most $s$ variables defined by equations of degrees at most $s$, with $d\le s$, the points with coordinates in $K$ are covered by at most $\operatorname{ack}(23,s+1)$ closed irreducible subsets of the set, each cut out in the ambient space in degrees at most that same bound and none dominating a positive-dimensional variety of general type. Here ack is the two-argument Ackermann function with row zero $b\mapsto b+1$ and the usual recursion.

The distinction between coefficients and point coordinates matters. In the [released statements](https://alpo.ge/statements_only.tar.gz), take the algebraically closed field to be the complex numbers and the independent set to be a transcendence basis as in the hypothesis on $K$. The predicate CutOutInWeight uses the algebraically closed coefficient field. For a variety of general type take its generic point, coordinate generators and denominator one in Dominates. The regularity condition in GeneralType follows on a smooth projective model by taking pluricanonical sections whose ratios give a transcendence basis, choosing the dual derivations and pulling back at the centre of each discrete valuation. In detail, local smooth parameters have differentials forming a basis near the centre, so the coefficient of the section in that frame belongs to the valuation ring. Changing frames gives precisely the power of the Jacobian determinant in Regular. See also [Hexagon 2612.00825v3, §2](https://hexagonmath.org/pdf/2612.00825v3) and [A. V. Sutherland's verification report](https://math.mit.edu/~drew/alpoge-anon-claude/).

One sufficient choice is

$$s=\max(6,d),\quad B=\operatorname{ack}(23,s+1),\quad D=B^6,\quad R=16D,\quad L=\operatorname{ack}(23,B+1),$$

$$H(d)=7+2B(5+5R^2+L).$$

We first reduce to curves, then bound strict changes on a curve. A bound on the size of a finite initial solution set alone would give no control when further constraints cut an infinite family down to a finite one.

## Two distance surfaces

Use signed distance coordinates $r_i$ for the initial anchors. Any real candidate passing the initial tests gives a point with coordinates in $K$. Conversely a square root in $K$ suffices because either sign gives the same membership test.

**Four noncollinear anchors** means four distinct points spanning the plane. Take the first three affinely independent. Subtracting their squared equations reconstructs the planar point as an affine function of the first three squares. Substitution into the four equations cuts out a surface in four variables in degrees at most four. Every subsequent squared distance is affine in the initial squares, by subtracting the first equation.

Here is a direct general-type check. In complex coordinates $u=x+iy,v=x-iy$ the four radicands are $(u-u_i)(v-v_i)$, with both lists separately distinct. Their square classes are independent by the vertical valuations. The affine cover is integral since the monic equations give a free module and the generic algebra is a field. Normalize the product of two projective lines in this extension. The branch divisor consists of five fibres of each ruling, including infinity in each. The inertia labels are the four basis vectors and their sum in each ruling. At crossings of unequal labels the cover is smooth, and at equal labels it has only ordinary double points. Indeed, locally over the complex numbers units have analytic square roots and the two models are independent square roots of local parameters or a single square root of their product. The canonical divisor is the pullback of the base canonical divisor plus half the branch divisor downstairs, thus of bidegree $(1/2,1/2)$ downstairs. It is big and the nodes have crepant resolutions. This proves general type.

**Six collinear anchors.** Put them at $(t_i,0)$ with distinct real $t_i$. Write $r_i^2=z-2t_i x+t_i^2$ where $z=x^2+y^2$. Recover $z,x$ from the first two squares. The other four equations are quadrics. Further collinear tests are again affine in the squares. Reflection in the line leaves all these tests unchanged.

Homogenize with $w$. The seven coordinate squares are the linear forms $z-2t_i x+t_i^2 h$ and $h$ on a projective plane, with $h=w^2$. Any three forms are independent by Vandermonde. The preimage under coordinate squaring in projective six-space is a complete intersection of four quadrics since squaring is finite surjective. At most two coordinates vanish. Deleting their columns from the four linear relations leaves rank four, since no relation is supported on those columns. The Jacobian therefore has full rank. The affine chart is integral by the six distinct branch lines and the same free-module argument, and the locus at infinity has dimension one. Adjunction gives canonical bundle $\mathcal O(1)$. Restricting to candidates with $z\ge x^2$ can only reduce the number of strict changes witnessed.

Apply the Lang input to either surface. Each covering piece is a point or a curve, since the entire irreducible surface dominates itself. Each curve has degree at most $D$ by affine Bézout (intersect successively with generic linear combinations of the defining equations). This also gives a direct non-density argument for rational-distance sets. In the noncollinear case the reconstructed points lie in a finite union of images of dimension at most one. In the collinear case the original set already lies on a line.

## How many tests can change one curve?

Fix a covering curve $Z$. Track its $K$-points arising from candidates still present. A point piece can be lost only once. If $Z$ is not defined over $K$, an automorphism of the complex field fixing $K$ moves it, so its $K$-points lie in an intersection of size at most $D^2$ by Bézout. Here one can use the normalized coefficients of a reduced Gröbner basis for descent, since the fixed field is $K$ in characteristic zero.

Otherwise each new squared distance is a polynomial of degree at most two on $Z$, possibly with real coefficients. Expand its coefficients in a finite linearly independent list over $K$ beginning with one. At a surviving $K$-point all components beyond the first must vanish. If one is nonzero on $Z$, at most $2D$ points survive this test. Charge one change and at most $2D$ later changes, then stop. Otherwise we have a regular function over $K$. Ignore identically zero functions.

Maintain an independent list of the functions encountered, modulo squares in the function field $K(Z)$, adding a function exactly when its square class is independent of the list. Stop at rank four. For rank $j$ the cover $Y$ obtained by adjoining those $j$ roots is integral over $K$ by independence and freeness, has degree at most $2^j D\le R$ by Bézout and is cut out in at most ten variables in degrees at most $B$. Every survivor has a $K$-lift.

* If the cover splits geometrically, its components are permuted transitively by conjugation. Every $K$-point is on at least two components, giving at most $R^2$ points by pairwise Bézout. Stop counting except for these possible losses.
* While the rank stays fixed and the cover is geometrically integral, every dependent function has a square root in $K(Y)$. This root is integral over the affine coordinate ring, so is regular at every smooth point. Evaluation at a smooth $K$-lift supplies a root in $K$, even at zeros. Thus only projections of singular points can be lost to dependent tests during this entire stage. There are at most $R^2$ such points by generic birational plane projection and the plane genus formula. Indeed projection separates the finite singular locus, and a finite birational map to a smooth curve germ is an isomorphism there.
* At rank four a geometrically integral cover has geometric genus at least two. Its smooth completion has a faithful elementary abelian group of order 16 acting by sign changes. In genus zero an involution can be written as $z\mapsto -z$, and among commuting transformations $az,a/z$ an elementary abelian subgroup has order at most four. In genus one the translation part lies in the two-torsion and the image fixing the origin has order at most two. Thus the curve is of general type. Applying Lang with parameter $B$ leaves at most $L$ points.

This costs at most four independent steps, four singular-locus allowances at ranks zero through three, and a terminal allowance of $1+R^2+L$. Each strict loss has a witness on some piece. Multiple lifts do not inflate the required bound since all subsequent tests in that phase depend only on the initial squares.

## Assembling the bound

Ignore repetitions. Charge the first six anchors individually. If they span the plane use a spanning four among them, treating the other two as already imposed restrictions. Otherwise run the collinear argument until the first anchor outside the line, charge that anchor once and restart with a spanning four. Previously imposed tests restrict the candidate set throughout. This gives the displayed bound.

For an arbitrary family, keep choosing an anchor excluding a point still present outside $J(A)$. After at most $H(d)$ choices this is impossible, which proves exact equality. The same argument on any finite subsequence of strict steps bounds the number of losses even in a longer ordered process.

## A uniform gap for rational distances

For $K=\mathbb Q$ and at least six distinct anchors, even infinitely many, either $J(A)$ is infinite or

$$|J(A)|\le 2B(1+L+R^2+16+4R).$$

Four distinct anchors already suffice when they span the plane. For the entire family use just one initial surface, choosing a spanning four whenever possible. Work on each covering curve as above. A non-rational curve, a constraint with a nonzero irrational component, a geometrically split cover or rank four already gives the asserted allowance per piece. Otherwise choose a maximal independent list of at most three functions from the whole family. On its geometrically integral cover all remaining tests hold simultaneously at every smooth rational point, by the integrality argument. Singular points cost at most $R^2$. If the smooth completion has genus at least two the Lang bound $L$ applies to the affine cover.

In genus zero or one, a smooth rational point gives a rational parametrization or an elliptic curve with that point as origin, respectively. In genus one with finite rational group, Mazur's torsion theorem gives at most 16 points. In the other cases every smooth rational point is approached by infinitely many others, by rational parametrization or by translating a sequence of distinct multiples tending to the identity in the compact real elliptic group. Such a sequence exists by taking differences in a convergent subsequence of multiples of a point of infinite order. The normalization is an isomorphism over the smooth locus, which is open.

For spanning anchors every such point gives real candidates. For collinear anchors require $z-x^2\ge0$. If the polynomial vanishes identically all points qualify. Otherwise equality costs at most $4R$ points by Bézout in the root coordinates, and strict positivity persists in an open neighbourhood. In either model only finitely many root tuples lie above a fixed location, and each tuple gives at most two locations. This proves the gap, including the real boundary case.

Consequently for a finite list of at least six algebraic anchors, infinitude is semidecidable under the stated input. Enumerate tuples of rational roots for the initial anchors, reconstruct all real candidates by exact algebraic arithmetic, test the entire list and stop when the number of distinct successes exceeds the bound. The size of the bound makes this a computability statement only.
