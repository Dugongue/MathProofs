# A single smooth cubic and three named planes express the projective point problem

Let $k$ be an infinite field finitely generated over its prime field. Fix a finite tuple of field generators, and describe scalars by arithmetic expressions in these generators.

**Theorem.** There are a single smooth cubic hypersurface $Y$ over $k$ and three fixed largest $k$-planes on it with this property. To any projective scheme $X$ given by homogeneous equations over $k$ one can assign a finite conjunction of tests
$$
                             \dim(U\cap V)>f
$$
on largest planes of $Y$, using just the three named planes and variables. Here $f$ is the dimension of their universal common space, meaning the intersection of all the largest geometric planes of $Y$. For every field extension $K/k$ the conjunction has a solution over $K$ if and only if $X(K)$ is nonempty. Conversely every such conjunction is a projective point question over $k$.

This is one fixed hypersurface and one relation. The translation of feasibility does not assert uniqueness of the points in the auxiliary constructions. For already specified finite languages of closed projective relations, [Three constant planes](ThreeConstants.md) gives a stronger scheme-level equivalence.

## 1. Fixed types and relations

We reduce to a fixed finite list of projective types and closed relations and then use [Three constant planes](ThreeConstants.md). One type is $\mathbb P^1$, with finite numbers written $[a:1]$. Use singleton relations for zero, one and the chosen generators. The homogenized relations for addition and multiplication of finite entries are
$$
 (x_1 y_0+x_0 y_1)z_0=x_0y_0 z_1,\qquad
 x_1 y_1 z_0=x_0 y_0 z_1
$$
in coordinates $[x_1:x_0]$ and similarly for the other entries. With finite inputs these force the unique finite output. Negation and reciprocals of known nonzero numbers can use the closed graphs of the corresponding projective transformations. We use these operations only on specified scalars, so values at infinity introduce no freedom.

We also use $\mathbb P^2,\mathbb P^3$, a singleton type and a two-point Boolean type. Each of the tests on boundedly many homogeneous coordinates below is a fixed multihomogeneous equation, possibly taking coefficients as scalar inputs. Clearing the separate scalar denominators is harmless because those inputs are finite. There are only finitely many templates, including the finitely many identifications or permutations of up to four positions. Fixed Boolean truth tables are closed relations on the two-point type.

Finite disjunctions of candidate conjunctions can be expressed using this same finite list enlarged once. Give each candidate a Boolean selector and impose that some selector is true by binary OR gates. For every atomic template include the relation which is full on the false selector and is that template on the true selector. These are closed. Unselected variables can be filled arbitrarily since each type has a $k$-point.

## 2. Gluing projective ratios with a bounded number of coordinates

Suppose a system is given in homogeneous coordinates $z_1,\ldots,z_s$, with every equation homogeneous of positive degree and supported on at most four coordinates. Assume each equation is one of a fixed finite list of forms, including coefficients as scalar inputs. We describe a conjunction which is sound on every solution and complete whenever there is a solution with all coordinates nonzero.

For each pair of different indices take an unknown projective ratio in $\mathbb P^1$. For each triple take an unknown projective triple consistent with its three pair ratios. Consistency means cross multiplication on the two indicated entries, and so is a closed equation even when both entries vanish. For every equation take a projective tuple on just its support, of size at most four, impose that equation on this tuple and require the same pair consistency. A single coordinate uses $\mathbb P^0$.

An everywhere nonzero solution supplies every required ratio and tuple. Conversely, define $i\succeq j$ if the entry of $i$ in their ratio is nonzero, also declaring $i\succeq i$. This is a total preorder. For transitivity, if $i\succeq j$ and $j\succeq k$ but $i\not\succeq k$, then in their projective triple the entry of $i$ must be zero. The first ratio next forces the entry of $j$ to be zero, and the second forces the entry of $k$ to be zero, impossible.

Choose a maximal index $i_0$ and normalize $z_{i_0}=1$. For every other index set $z_j$ to the ratio of its entry to the entry of $i_0$. All triples involving $i_0$ have nonzero entry there, since otherwise every entry would vanish. Hence all pairs involving any maximal index are consistent with this assignment, and all nonmaximal coordinates are zero. On any equation support containing a maximal index, the local tuple is necessarily proportional to the assigned subtuple by the same argument. On any support avoiding the maximal indices, the assigned entries are all zero, so homogeneity gives the equation automatically. Thus every solution of the conjunction yields a genuine projective solution.

The construction also works with at most two coordinates, when the triple conditions are vacuous. Constant contradictions can be handled by a fixed impossible Boolean condition.

## 3. Producing the bounded supports without losing points

Take a quadratic presentation of $X$ in $n$ homogeneous coordinates, by the Veronese argument in [Smooth cubic universality](SmoothCubicUniversality.md). We explain why the proviso about nonzero coordinates in Section 2 causes no loss.

Choose $n$ disjoint sets of $n$ distinct elements of $k$. Each set gives an invertible linear change of coordinates by evaluating the polynomial
$$
                     x_1+x_2 T+\cdots+x_n T^{n-1}
$$
at its $n$ elements. For any nonzero vector over any extension at most $n-1$ evaluations among all $n^2$ are zero. At least one of the changes therefore makes every coordinate nonzero. We may choose the required finite lists effectively from distinct integers in characteristic zero, or distinct powers of a transcendental field generator in positive characteristic.

In each candidate presentation use homogeneous variables $y_{ij}=y_{ji}$ for the degree-two monomials of the transformed coordinates. Impose all two-by-two minors of their symmetric matrix. Each uses at most four positions. A nonzero symmetric matrix of rank one over any field is proportional to $uu^{\mathsf T}$ for a vector $u$ over that field, by factoring it into a column and a row and using symmetry. Thus no extraction of a square root is required. The original quadratic equations have become linear equations in the $y_{ij}$.

For each such equation $\sum_{i=1}^l c_i y_i=0$, introduce shifted partial sums
$$
     w_0=h y_*,\qquad w_i=w_{i-1}+c_i y_i,\qquad w_l=w_0 ,
$$
with fresh variables per equation and one designated original matrix coordinate $y_*$. Here $h$ is a specified scalar, the same for all equations in the candidate. These conditions have at most three positions each. If the $y$ entries all vanish, so do all the $w$ entries, which would not be a projective solution. Conversely when every $y$ is nonzero, each partial sum forbids at most one value of $h$ to stay nonzero. Taking a list of distinct scalars longer than the total number of partial sums provides a successful candidate over every extension field.

Thus some candidate has an everywhere nonzero solution whenever $X$ has a point. Soundness holds for every candidate independently. Section 2 and Boolean selection give the required single conjunction. For quadratic presentations the number of candidates and constraints is polynomial in the numbers of coordinates, equations and written terms. This statement counts expressions for scalars by shared arithmetic operations.

## 4. The one cubic and the reverse direction

The templates above comprise a single finite language of projective schemes and closed relations over $k$. The construction of [Intrinsic incidence](IntrinsicIncidence.md) with [three constants](ThreeConstants.md) therefore supplies the same smooth cubic and three planes for every input. Those constructions commute with extension of fields. In the reverse direction take a product of the fixed Fano scheme, use the designated constant points and impose the intersection conditions by minors. This closed subscheme of a projective scheme is projective. One can write homogeneous equations by the usual Segre embedding. That finishes the proof. $\square$

## 5. Arithmetic consequences and their inputs

For a number field $k$, feasibility on these three fixed planes and one cubic is equivalent for decidability to solvability of arbitrary polynomial systems over $k$. Indeed [Poonen, Theorem 1.3](https://arxiv.org/pdf/0712.1782#page=2) gives, for a projective variety with a specified open, an effective projective cover whose image on $k$-points is precisely that open's set of $k$-points. Apply it to a projective closure of an affine input, taking components as needed. Conversely a projective point problem uses finitely many affine charts. This does not settle the rational case.

Over a global function field of odd characteristic, [*The decidability frontier of Diophantine problems*, Theorem 6.4](https://hexagonmath.org/pdf/2612.00860v1#page=74) asserts undecidability of existence of rational points on projective geometrically integral varieties even when all their rational points are smooth. **Using that preprint theorem as an external input**, the fixed three-constant plane problem over such a field is undecidable. The reduction above is independent of the preprint. As proved in [Three constant planes](ThreeConstants.md), two fixed constants in a reflexive symmetric relation always give a distance test. Thus the arithmetic input would make three sharp for undecidability in this model.
