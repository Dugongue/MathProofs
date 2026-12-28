# Recursive comparison over geometric summands without factoring

**Theorem.** Fix $m$. The following reduction gives deterministic polynomial-time ordinary comparison on a recognizable class of ordered three-tensors over $k=\mathbf F_q$. It works also for comparison over $\mathbf F_{q^s}$ with $s$ supplied in binary, in polynomial time including $\log s$. One need neither construct this extension nor factor univariate polynomials. The number of geometric summands, their multiplicities, their fields of definition and the recursion depth are unrestricted.

Use this rule over the algebraic closure, on both inputs independently, with all ties broken by labels.

1. Remove zero cases and compress deficient supports. If a largest side exceeds half the product of the others, castle it as in *Orbit codimension and a sharp caveat about format*, treating the full-image case directly. Repeat until reduced. Dimensions and ranks are retained as comparison data.
2. Stop on a minimum side at most $m$, using fixed-slice decision. Otherwise split into all primitive geometric direct summands if there is more than one, and apply the rule recursively to each.
3. On a remaining geometrically indecomposable tensor use *Lifting equivalences through local Frobenius centroids* with minimum free rank at most $m$ when its tests pass. Otherwise declare the input outside the class.

The stopping rules are invariant under geometric changes. They need no supplied block boundaries. Every step either strictly decreases the sum of dimensions or partitions it among at least two positive children. With $N$ the sum of the original dimensions, there are at most $N$ leaves and depth at most $2N+1$, hence polynomially many geometric nodes. Each node retains only polynomial-size dense data. The argument below explains why field descent and repeated summands cost only polynomial overhead.

## Representing nodes

A finite Frobenius set $X$ is stored by its finite étale algebra $E_X$ of equivariant functions to $\bar k$. Cartesian products use tensor products of algebras. A subset specified by zero tests on functions is represented by an idempotent, computed by splitting into the image and kernel of multiplication. Complements and intersections use idempotent arithmetic. Matrices over such algebras admit simultaneous geometric elimination with splits on vanishing pivots. All resulting pieces are rational subsets. Each split into nonempty pieces consumes dimension, so even if all pivots vary the number of pieces is bounded by the geometric point count. One can reassemble outputs on disjoint pieces by direct product. Shapes and branch labels take only polynomially many actual values.

To split an entire family of concise tensors over $E_X$, compute its centroid as in the local lifting note. The geometric primitive idempotents are the labels of its local factors. For a commutative finite algebra $C$ over $E_X$ the stable image of $q$-powering gives a copy $D$ of its reduced quotient, since iteration kills nilpotents and is invertible on the quotient. It contains $E_X$. Thus $D$ represents precisely the set $Y$ of children, with parent map given by the inclusion. Over $D$ the desired universal projector is the diagonal idempotent in
$$
D\otimes_{E_X}D\ \subseteq\ C\otimes_{E_X}D.
$$
Indeed impose equality of the two evaluations on a basis of $D$ and take the indicator of the resulting subset. On each child the first factor now supplies its primitive centroid projector. Restrict the three modules to its images using simultaneous elimination. This constructs the child tensors in equivariantly chosen coordinates. The same construction detects when no split is possible. All operations have polynomial cost in the total geometric sizes. In particular it is unnecessary to find primitive idempotents individually over $k$.

## The pair test at return times

Let $F$ denote geometric Frobenius permutation in the sense of raising coordinates to their $q$th powers, and put $H=F^s$. For each depth combine the nodes from both inputs into one set. Compute their exact periods under $H$ by testing $H^i x=x$ for $1\le i\le |X|$ and excluding smaller periods. These tests use the ordinary $q$-power matrix on the function algebra raised by binary powering to $si$, comparing values on a basis. Parents are equivariant, so a child period is a multiple of its parent period.

For nodes $x,y$ of the same period $h$, compute bottom up the relation
$$
x\sim_h y\quad\Longleftrightarrow\quad
\text{their tensors are equivalent over }\mathbf F_{q^{sh}}.
$$
All such nodes have coordinates fixed by $F^{sh}$. This is an equivalence relation on that level and period, with formats included. Direct reduction steps have a unique child of unchanged period, since the child includes its parent label. For different dimensional data reject. For equal data these steps preserve equivalence over every field.

For leaves work over the étale algebra of the relevant ordered pairs. The fixed-slice proof uses linear equations, determinant coefficients, and the component algebra construction. They apply fiberwise by simultaneous elimination. To be explicit, radical calculations use inverse $p$-powering in the coefficient algebra, available by inverting its semilinear Frobenius. In the bounded-degree component construction use the same small-characteristic subspace iterations or large-characteristic derivative tests on each fiber. The generated finite algebra is also finite over $k$ and its stable $q$-power image supplies the reduced algebra, with the pair algebra still contained. After extension to $\bar k$ this is the function algebra of all component labels over the pairs. Indeed each pair is an open and closed base point and its fiber is exactly the scheme of the fixed-slice construction there. Bounds on dimensions and degrees are uniform for fixed $m$. For the local lifting leaves the residue charts and the successive linear corrections give the corresponding finite étale algebra of successful residue matches over pairs. No rational-root selection is used in either case.

Select labels fixed by $F^{sh}$ and take their image in the pair set. The image indicator is found from the kernel of restriction of base functions to the selected algebra, which consists of functions supported off the image. By connected descent for fixed slices, or unique normalized lifting for local leaves, the image is exactly the required relation. This uses powers of matrices of polynomial size even for large $s$.

## Repeated summands and matching

Suppose $x,y$ of period $h$ both split. For each child period $l$ (a multiple of $h$) and every equivalence class of $\sim_l$, require equal numbers of children of $x$ and $y$ in that class. These are **integer counts**. To compute them without naming classes, range over a child $z$ of period $l$ as a further index. For each $(x,y,z)$ count children of each parent related to $z$ by $\sim_l$. For example over the algebra of triples take the rank of multiplication by the qualifying indicator on the extra child factor in the Cartesian product. On each geometric triple this is a diagonal projection with rank equal to the desired integer. Split by pivot ranks and project the failures to parent pairs. Only a bounded number of indices is ever present at once.

Necessity follows because an equivalence over the return field permutes primitive summands compatibly with $H^h$. For sufficiency fix $l$ and let $b=l/h$. Children of period $l$ occur in $H^h$-orbits of size $b$. This operator permutes the equivalence classes since the relation is Frobenius invariant. Each child orbit visits an entire class orbit of size $c\mid b$, exactly $b/c$ times in each class. Equal class counts therefore give equal numbers of child orbits over each class orbit. Pair them arbitrarily, aligning one representative in the same class. Choose an equivalence there over $\mathbf F_{q^{sl}}$ and transport around by $H^h$. After $b$ steps it returns to itself. The direct sum of these maps descends to $\mathbf F_{q^{sh}}$. This proves sufficiency and completes the induction at the two roots.

For example arbitrary sums of conjugate copies of the local examples are allowed, even if many inequivalent types have identical dimensions. The algorithm answers a given extension query without expanding its full divisibility spectrum or its transporter component group. A tensor already reduced with scalar centroid and large minimum side can remain outside the class.
