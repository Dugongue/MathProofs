# One coordinate of the extreme points of a convex body

## 1. Statements

For a nonempty compact convex set $K$ in Euclidean space and a linear functional $p$ put
$$
 E(K,p)=p(\operatorname{ext} K),\qquad
 D(E)=\{a\in[0,1]\mid aE\subseteq E\}.
$$
The order of the operations matters. Projecting the body first would give just an interval. A point is exposed if it uniquely maximizes a linear functional. We use analytic in the sense of descriptive set theory, allowing arbitrary real parameters unless effectiveness is specified.

**Theorem 1.** The nonempty sets $E(K,p)$ are exactly the bounded analytic subsets of the line containing their infimum and supremum. Dimension three suffices, with $p$ the first coordinate and **every extreme point exposed**. In affine dimension at most two the possible sets are exactly the nonempty compact subsets of the line.

For every lightface analytic $E\subseteq[0,1]$ containing all dyadic rationals in that interval, the three-dimensional body can be made computably compact in the unit cube. It admits uniform inner approximations in Hausdorff distance by rational polytopes whose vertices are exposed points of the body.

Write $Q=\mathbb Q\cap[0,1]$. We use $\Sigma^1_1$ for existence of a real witness to an arithmetical condition and $\Pi^1_2$ for a universal real quantifier followed by such existence, with no extra real parameters in the effective versions. Numbers, sequences and rational numbers use standard effective codes.

**Theorem 2.** Suppose $R\subseteq Q$ contains all dyadics in the interval. There is a computably compact three-dimensional convex body in the cube, all extreme points exposed, with
$$
 E(K,p)\cap Q=R,\qquad D(E(K,p))\cap Q=M
$$
if and only if

* $R$ is lightface $\Sigma^1_1$,
* $M$ is a lightface $\Pi^1_2$ multiplicative submonoid of $Q$ containing zero,
* $MR\subseteq R$.

Here $p$ is the first coordinate and a submonoid contains one. One can require $D(E)=M$ even among **real** multipliers. Alternatively, keeping the same rational data, one can make $E$ analytic-complete and $D(E)$ boldface $\boldsymbol\Pi^1_2$-complete under continuous reductions from Cantor space.

**Theorem 3.** For every odd $g\ge3$ there is a single finite undirected index coding graph and one receiver with the following properties. Use the closed vector-linear rate region and maximize the sum of all rates with unit weights. Its optimal set has affine dimension three, a known integer optimal value and only exposed extreme points relative to that set. Let $E_0$ be the set of the chosen receiver's rates at extreme optimal points. Then

1. Given a rational rate, membership in $E_0$ is $\Sigma^1_1$-complete.
2. Given a rational $a\in[0,1]$, the condition $aE_0\subseteq E_0$ is $\Pi^1_2$-complete.
3. For real inputs these sets are simultaneously analytic-complete and $\boldsymbol\Pi^1_2$-complete respectively.

Only the number is input in either decision problem. Each receiver lacks at most three other messages. The graph of unknown pairs has girth $g$. The same graph and rates work over every field of characteristic different from two. The optimal set is computably compact, even though a single coordinate on its extreme points has the stated complexity.

Section 6 gives a second application over **all** fields. Three-coordinate regions defined from closed cones of dimensions of lattice terms in five subspaces already exhibit both complexities. With four subspaces the corresponding bounded regions are rational polytopes. Neither application is needed for Theorems 1 and 2.

## 2. A tree of intervals

The extreme points of a compact convex set form a $G_\delta$ set. The nonextreme points are the union over positive integers $j$ of the compact sets of midpoints of pairs at distance at least $1/j$. Thus $E(K,p)$ is analytic. Its two endpoints are attained, since a nonempty compact maximizing or minimizing face contains an extreme point, for example by successive coordinate maximization. In the plane a nonextreme boundary point lies inside a nontrivial straight boundary segment. In a sufficiently small relative neighborhood of that point in the boundary there are only interior points of the segment. Indeed the triangle with the segment as base and one interior point as apex fills a local half-neighborhood on the inner side. Interior points of a full-dimensional body are nonextreme too. Thus the extreme set is closed in dimension two, and the lower dimensions are immediate. For any compact set of values take the convex hull of their graph on the parabola. Each listed point is exposed by a tangent and no others are extreme.

For the three-dimensional construction normalize the endpoints to zero and one, treating singletons separately. We describe a tree on finite strings of natural numbers containing the empty node, with a closed interval $I_s$ at each node. Require the following.

* Child intervals lie in the parent, the root interval is $[0,1]$, and diameters tend to zero on infinite branches.
* Every interval endpoint belongs to the target $E$. The set of limits of nested intervals along infinite branches, together with all the endpoints, equals $E$.

To obtain such a tree, use a continuous surjection $f$ from Baire space $\mathbb N^{\mathbb N}$ onto $E$, by the continuous image characterization of nonempty analytic sets. At each depth $j\ge1$ take countably many closed intervals of length at most $2^{-j}$ with endpoints in $E$ covering $E$. For example use pairs from a countable dense subset for points approached on both sides, and singletons for the remaining points. Points isolated on either side are countable by assigning disjoint one-sided open gaps on that side, or by grouping according to a lower bound on gap length.

Nodes of depth $j$ record successive digits of an argument of $f$ and successive choices of covering intervals. Retain a node if some argument extending those digits maps into all chosen intervals. Give the node the intersection of the intervals with the root. Its endpoints belong to $E$. On an infinite branch the extending arguments converge to the argument given by the digits, so continuity gives precisely the required limit. Every value is covered. Encode the countable choices per step by single natural numbers.


Encode the digit $n$ by $0^n1$. A finite node appends zeros forever after its last block, and an infinite branch concatenates its blocks. The resulting bit streams form a closed subset of Cantor space, since a forbidden completed prefix is a finite obstruction. Replace bits by ternary digits zero and two and denote the resulting parameter by $t$. At a finite node use its full interval, written $I(t)$. At an infinite branch use the singleton limit. Form
$$
 B=\{(x,t,t^2)\mid x\in I(t)\},\qquad K=\operatorname{conv} B .
$$
The set $B$ is compact. Indeed any convergent sequence of parameters approaching a given code eventually shares each of its completed prefixes, so every limit of the first coordinates lies in the specified interval. The convex hull is compact by the finite-dimensional convex combination theorem.

The functional $2t y-z$ on coordinates $(x,y,z)$ exposes the entire fibre at $t$, losing exactly $(y-t)^2$ on other fibres. Thus every singleton fibre is exposed as a point. For a finite node, all sufficiently close parameters are descendants or the node itself. For its right endpoint add $\epsilon x$ to the functional. On descendants the first coordinate cannot increase past that endpoint, and on the remaining parameters the squared loss is uniformly positive. Taking $\epsilon>0$ sufficiently small exposes the endpoint. Use the opposite sign for the left endpoint. The root is covered by the same argument. No interior point of a segment and no other point of the convex hull is extreme, by finite convex combination. This proves the exact image statement. Undo normalization on the first coordinate.

## 3. Computable bodies

A lightface analytic subset of the unit interval has a presentation by a recursive tree on pairs of bits and natural numbers. A point belongs if some binary expansion and some witness sequence have every paired prefix in the tree. Indeed pull back by the binary expansion map, code existential number choices for the arithmetical tests by additional functions and reject a prefix when a universal test fails within its length using only the available digits. Pair the extra functions into the witness. This argument also works uniformly with fixed additional real inputs.

Use this tree in Section 2, encoding a pair by one natural number. Give a prefix with $j$ output bits the closed binary interval of length $2^{-j}$ that they specify. Every endpoint is allowed by the dyadic hypothesis. Include the root. Infinite branches give all target values. There are at least three distinct parameters, and the whole root segment together with two other fibres gives affine dimension three.

For an integer $L$ take all finite nodes with binary **block code** length at most $L$. The list is finite and computable. Their parameters are rational and their endpoint hull $K_L$ is a rational polytope contained in $K$. For any code, truncate after the last complete block in the first $L$ bits and append zeros. The new code agrees through bit $L$, so the parameters differ by at most $3^{-L}$. The earlier interval contains the entire later one. Consequently every generator is within $2\cdot 3^{-L}$ in the maximum norm of a point on that earlier segment, and convex combination gives the same estimate for the whole body. This proves the effective assertion, including exposure of the approximating vertices. The construction does not require deciding which nodes have infinite extensions.

For any computably compact body, membership and nonextremality admit arithmetical tests on real names. For the latter use the midpoint description and effective compactness on the product, testing for emptiness of the closed constraints for each fixed $j$ by finite open subcovers. Equivalently one may test approximate constraints on finite nets and use compactness. Hence its coordinate set is lightface analytic. For such a set $E$ the relation
$$
 a\in D(E)\quad\Longleftrightarrow\quad
 \forall x\,\forall u\,\exists v\ \bigl(\neg W(x,u)\ \lor\ W(ax,v)\bigr)
$$
uses an arithmetical witness test $W$ for membership in $E$. This proves the two complexity upper bounds of Theorem 2. The monoid and preservation requirements follow by composition and $0\in E$.

## 4. Prescribing the preserving dilations

We use disjoint computable Cantor embeddings into $(0,1)$ whose combined range is algebraically independent over the rationals, meaning no nonzero rational polynomial vanishes on a tuple of distinct points in the range. Here is a construction. Start with an interval inside $(0,1)$ and recursively choose two disjoint closed rational subintervals in the interior of each current interval, with lengths tending effectively to zero. At level $j$ require that the first $j$ nonzero rational polynomials avoid zero on every ordered tuple of pairwise distinct new intervals of the appropriate arity. Such intervals exist since finitely many nonzero polynomial conditions on the distinct centers exclude only a finite union of closed sets with empty interior. Search over rational centers and shrinking rational intervals, bounding the polynomials by interval arithmetic. Eventual success follows from continuity at nonzero evaluations. Distinct infinite paths eventually separate. Restrict to disjoint initial cylinders for the separate embeddings. We will use only uniqueness of monomials in distinct positive tags with nonzero rational coefficients.

Assume the three conditions of Theorem 2. Write
$$
 q\in M\quad\Longleftrightarrow\quad
 \forall u\in 2^{\mathbb N}\ P(q,u)
$$
with $P$ lightface analytic, using subsets of the natural numbers as real codes. Code one argument $u_q$ for each $q\in Q$ in a single Cantor sequence $s$. For each $s$ let $M_s$ consist of all finite products of rationals $q\in Q$ satisfying $P(q,u_q)$, including the empty product. This is uniformly analytic. It contains $M$. There exists one $s_*$ for which $M_{s_*}=M$, since we can choose a failing argument for **each** nonmember at once and $M$ is multiplicatively closed. This simultaneous choice prevents products of separately admitted factors from introducing an unwanted element in every section.


With one of the Cantor embeddings $c$ put
$$
 E=R\ \cup\ \{c(s)q\mid q\in M_s,\ s\in 2^{\mathbb N}\}.
$$
The set is lightface analytic and its rational part is exactly $R$. Every member of $M$ preserves $E$ by the assumed compatibility and multiplication in each $M_s$. For a nonzero rational $a\notin M$, the point $c(s_*)$ belongs to $E$ and $a c(s_*)$ does not, by monomial uniqueness. An irrational preserver would itself belong to $E$ since $1\in E$. Its square would also belong, which is impossible by the same uniqueness. Thus $D(E)=M$. Section 3 realizes this $E$ exactly.

To obtain real completeness while preserving the prescribed rational data, use two further independent embeddings $b,d$ and a lightface analytic relation $T(x,y)$ on Cantor space such that
$$
 \{x\mid\forall y\ T(x,y)\}
$$
is boldface $\boldsymbol\Pi^1_2$-complete and $T(\cdot,y_0)$ is analytic-complete for one fixed $y_0$. To see this, on inputs $x$ starting in zero code a tree and an argument $z$ in the rest of $x$. Let $T$ assert existence of a path in the tree above the paired input $(z,y)$. Every analytic relation on a pair of Cantor inputs is a projection of a closed set with a Baire witness and hence has such a tree. Fixing its tree code and varying $z$ is continuous. This covers the universal quantification of any analytic relation. On inputs starting in one use the same construction for just $z$, ignoring $y$. Codes for arbitrary trees are ordinary bit sets of finite tuples, so the universal tests themselves are lightface analytic.

Enlarge $E$ to the union of the following two sets, with $j\ge0$ and all tag arguments in Cantor space.
$$
 \left\{v\prod_{i=1}^j b(x_i)\ \middle|\ v\in E\right\},
 \qquad
 \left\{q\,d(y)\prod_{i=1}^j b(x_i)\
      \middle|\ q\in Q,\ T(x_i,y)\ \text{for every }i\right\}.
$$
Call this union $E'$. It is lightface analytic with the same rational part. The action of $M$ still preserves it, and no other rational in the unit interval does, by the same witness $c(s_*)$. Monomial uniqueness gives
$$
 b(x)d(y)\in E'\ \Longleftrightarrow\ T(x,y),\qquad
 b(x)\in D(E')\ \Longleftrightarrow\ \forall y\ T(x,y).
$$
For the latter, append a factor in both sets for sufficiency, and test the points $d(y)$ for necessity. Thus the two real complexities hold together. This proves Theorem 2.

For simultaneous effective completeness choose a lightface $\Sigma^1_1$-complete set $A$ and a lightface $\Pi^1_2$-complete set $B_0$ of nonnegative integers. Such sets are obtained by taking indices for recursive-tree path existence and, respectively, its universal quantification over a Cantor input. Universal bounded simulation gives recursive trees uniformly in the index as in Section 3. List the odd primes as $p_i$. Take $R$ to consist of the rationals in $Q$ for which every odd prime divisor of the reduced denominator has index in $A$. Let $M$ be zero together with the monoid generated by
$$
 \lambda_i=p_i/2^{k_i},\qquad i\in B_0,\qquad 2^{k_i-1}<p_i<2^{k_i}.
$$
The compatibility $MR\subseteq R$ holds since these multipliers have power-of-two denominator. Membership in $R$ tests $A$ at $1/p_i$. Membership in $M$ tests $B_0$ at $\lambda_i$, since positive products retain exactly the odd prime multiplicities of the selected factors. In general the numerator determines all multiplicities, leaving a computable denominator check and finitely many $B_0$ tests. Thus both upper bounds hold with completeness under computable many-one reductions. Apply the enlarged construction and Section 3 to this pair. In particular the non-Borel spectrum requires affine dimension at least three by Theorem 1.

## 5. One unweighted graph

In single-unicast vector-linear index coding the receiver at each vertex wants its own independent vector and knows all messages at neighbors in the side information graph. The rate vector consists of the individual lengths divided by common broadcast length. Zero lengths are allowed. Take the closure $B$ of the finite rate vectors, a convex set by direct sums. Let $F$ maximize $\sum_i r_i$ on $B$, where $r_i$ now denotes the normalized rate.

We use Theorem 1 of *Every effectively closed convex set as the whole optimal rate set of an undirected graph*. For each nonempty co-c.e. closed convex subset $K$ of a unit cube and each odd $g\ge3$, that theorem constructs one graph with $F=J(K)$ for a rational affine map $J$. Each input coordinate is recovered by multiplying a designated rate by a fixed positive integer $b_0$. This holds over all fields of characteristic different from two. The graph of unknown pairs has maximum degree three and girth $g$, and a cycle partition certifies the optimal sum as the sum of half the cycle lengths rounded down separately. The earlier theorem uses [Chen, Corollary 8](https://arxiv.org/pdf/2612.24922), together with an encoding that forces the auxiliary rates to be affine in the designated outputs. The whole-set conclusion is important because extra points over one output could change the extreme point test.

Use for $K$ the computable body for $E'$ at the end of Section 4. It is co-c.e. closed by the effective Hausdorff approximations of Section 3. The affine isomorphism preserves extreme points and exposure in both directions, by extending affine functionals on affine subspaces. It preserves computable compactness as well. At the first designated receiver,
$$
 E_0=b_0^{-1} E',\qquad D(E_0)=D(E').
$$
Rational and real reductions transfer by the fixed rational scaling. This proves Theorem 3. All the statements concern extreme points of the closed optimal set. They impose no claim that a specified extreme point admits a finite code.

## 6. Five subspaces and three observed numbers

Let a term be an expression in subspaces using sum and intersection. For a finite list of terms form the closed conical hull of their simultaneous dimension vectors over a fixed field. Intersect with finitely many rational affine equations and take a rational linear image in three coordinates. We consider compact nonempty output regions. Extreme points here are taken **after** the three-coordinate image.

**Corollary.** With five input subspaces one fixed such region has every property of the body constructed at the end of Section 4, simultaneously over every field. With at most four subspaces every such compact output region is a rational polytope. The five-space result also holds replacing term dimensions by individual and adjacent sum ranks on a bipartite subcubic graph of pathwidth at most six and arbitrarily prescribed minimum girth.

Indeed [Chen's Corollary 8](https://arxiv.org/pdf/2612.24922) realizes this body by a fixed rational linear image of the total-rank-one slice of a closed subspace rank cone with finitely many additional linear equations. Use the integral retraction in Theorems 1 and 2 of *Four subspaces admit finite dimension tests, five encode every linear rank cone*, in its corrected version using inverse images of the longest shift. It provides an onto linear map $L$ from either indicated closed cone to that rank cone. Pull the equations back by $L$ and compose the output with $L$. Surjectivity gives exact equality with no further closure. For four inputs the finite generation assertion of the same theorem makes the source cone rational polyhedral. Rational slicing and linear projection preserve polyhedrality.

The geometric construction and the simultaneous prescription of rational data in Sections 2–4 are independent of both representation theorems.
