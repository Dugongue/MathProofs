# Compact spaces as optimal vector colourings

For a nonnegative matrix $M$ with finite row supports, a rank-$q$ colouring assigns a unit vector $u_j\in\mathbb R^q$ to each column. Write

$$
D_M(u)=\sup_i\left\|\sum_j M_{ij}u_j\right\|_2.
$$

Use the product topology on colourings. We study the full row sums.

**Theorem.** Fix any integer $r\ge3$ and any compact metrizable space $K$, possibly empty. There is a finite or countable matrix $M$ with the following properties.

* Every column has Euclidean norm one. Every row has at most eight nonzero entries, every column at most 92. Every entry belongs to $\{0,1/160,\ldots,60/160\}$.
* In every rank, $D_M\ge1/8$. The space attaining $1/8$ in rank $r$ is equivariantly homeomorphic to $O(r)\times K$, with orthogonal transformations acting by left multiplication on the first factor. In particular its orbit space is exactly $K$.
* In rank $r+1$ there is always an explicit colouring attaining $1/8$, even when the rank-$r$ space at that value is empty.

For $K$ given by finitely many rational polynomial equalities and weak inequalities in a bounded rational box one can take a **finite** matrix and a semialgebraic homeomorphism. In particular every finite simplicial complex occurs. All bounds above are independent of both $r$ and $K$.

There is also a statement about maps. For any continuous map $f:K\to H$ of compact metrizable spaces, the graph of $f$ can be realized by two lists of observable scalar coordinates on the rank-$r$ space attaining $1/8$, modulo $O(r)$. The domain coordinates uniquely determine every other coordinate on that quotient. For rational polynomial maps between the finite presentations above, or simplicial maps of finite complexes, this realization is finite. Each observable uses inner products of only a fixed number of column vectors.

The background includes [Kapovich and Millson on planar linkages](https://arxiv.org/abs/math/9803150) and [King on linkages with flexible edges](https://arxiv.org/abs/math/9811138), where configuration spaces already realize broad classes of sets and functions. Here we impose the unit-column normalization and a fixed finite alphabet in the [rank-constrained vector discrepancy](https://arxiv.org/pdf/2109.08280) problem. The additional dimension will remove every constraint on the prescribed input space at once.

## 1. A system of unit vectors

We first work with unit vector variables. Permitted conditions are

$$
\|L\|\le1,\qquad L=0,
$$

for rational linear combinations $L$ of these variables. To impose $\|L\|=1$, introduce a new unit variable $U$ and set $U-L=0$. Its value is forced. We keep track of the small number of terms below. Section 4 will remove all negative coefficients and all unbounded incidences.

Choose $r$ orthonormal variables $e_1,\ldots,e_r$. For unit vectors $u,v$, the condition $\|3u/5+4v/5\|\le1$ is exactly $u\cdot v\le0$. Reversing the sign gives the opposite inequality, so orthonormality uses only the permitted tests. We call this ordered basis the frame in rank $r$. All coordinates in the construction are relative to it.

### A scalar with no extra choices

Take distinct axes $e_i,e_j,e_k$. Represent a scalar in $[-1,1]$ by the common midpoint

$$
X=(u+v)/2=(w+z)/2
$$

of two ordered pairs of unit vectors. Require $u,v$ to lie in the $i,j$ plane by orthogonality to every other frame vector. Use the $i,k$ plane for $w,z$. Require $u\cdot e_j\ge0$ and $w\cdot e_k\ge0$, and impose

$$
\|4X-2e_i\|\le1.
$$

In rank $r$ the midpoint lies on the common axis, so $X=(2+x)e_i/4$ for a unique $x\in[-1,1]$. Conversely for such an $x$ the first pair is forced to be

$$
X+\sqrt{1-\|X\|^2}\,e_j,\qquad
X-\sqrt{1-\|X\|^2}\,e_j,
$$

and the analogous formula gives the second. Indeed the half-difference is perpendicular to the nonzero midpoint. Both the encoding and its inverse are continuous, even at $x=\pm1$. We write

$$
S_i(x)=4X-2e_i=2u+2v-2e_i .
$$

The scalar observable is $2(u\cdot e_i+v\cdot e_i)-2$. Nonnegativity can be imposed by $\|S_i(x)-e_i\|\le1$.

In higher rank the orthogonality tests need not force membership in the designated planes. We will only use the displayed planar placements there.

### Transport and multiplication

To copy $x$ from axis $i$ to a new scalar $y$ on axis $j$, introduce a nonnegative scalar $s$ on a third axis $k$ and require unit length for

$$
X_i(x)+S_k(s),\qquad X_j(y)+S_k(s),
$$

where $X_i(x)$ is the midpoint used above. The positive midpoint lengths must agree, forcing $x=y$, and $s$ is the unique nonnegative square root of the remaining squared length. Every $x$ is allowed.

For $y=x^2$ take $x$ on axis one and $y$ on axis two. With a fresh nonnegative scalar $s$ on axis three, impose the following identities on unit variables $U,V$.

$$
U=X_2(y)-e_2/4+S_3(s),\qquad
V=U+S_1(x)/2-e_2/2.
$$

The difference of the squared norms is

$$
\|V\|^2-\|U\|^2
=\frac{x^2}{4}+\frac{(y-1)^2-(y+1)^2}{16}
=\frac{x^2-y}{4}.
$$

Conversely $y=x^2$ and $s=\sqrt{1-(1+y)^2/16}$ work uniquely. Copy $y$ back to axis one if needed.

On one axis all linear relations below are imposed directly on the $S_i$ expressions. In particular

$$
xy=\left(\frac{x+y}{2}\right)^2-\left(\frac{x-y}{2}\right)^2
$$

computes the product with every intermediate scalar in $[-1,1]$. The constants zero and one are given by $S_i(x)=0$ and $S_i(x)=e_i$. Thus any polynomial with rational coefficients can be evaluated up to a positive scale. Clear denominators, form its signed monomials (negating by subtraction from zero), repeat them with the indicated multiplicities and pad by zeros to a power of two. Repeated binary averaging yields the scaled value. Each auxiliary value is unique.

For later use, every displayed test can be written with at most seven terms, coefficients of absolute value at most three and denominators dividing 20. In an axis relation for a sum, difference or signed average, expand the three $S_i$ expressions and combine the $e_i$ terms, leaving six vector terms and one axis term. In the longest unit test, the equation for $U$ uses $U$, two midpoint terms, one axis term and the three terms of $S_3(s)$. Terms other than the common axis terms may simply be kept separate when a variable repeats.

## 2. Changing the rank by one

Use a common nonnegative scalar $h$ on axis two. Take a unit variable $p$ perpendicular to $e_2,\ldots,e_r$, with $p\cdot e_1\ge0$. Impose

$$
\|p-e_1+S_2(h)\|=1.
$$

In rank $r$ we have $p=e_1$, hence $h=1$. In rank $r+1$ we may choose

$$
p=e_1/2+\sqrt{3}\,e_{r+1}/2,\qquad h=0.
$$

Copy $h$ to axis one. For every desired polynomial equality or weak inequality, evaluate the scaled polynomial as in Section 1 and multiply its output by $h$ before testing zero or nonnegativity. The multiplication is imposed on the entire box, irrespective of whether the condition holds. The extra unit condition in this section has six terms when written as an equation with a fresh unit variable.

Thus the rank-$r$ solutions modulo the frame are exactly the prescribed points. In rank $r+1$ put all free scalar inputs equal to zero, take the displayed choice of $p,h$, and use the rank-$r$ planar formulas within the first $r$ coordinates for all scalar operations. Every final test passes. This construction requires no point of the prescribed space.

## 3. Spaces and maps

After rational affine rescaling it suffices to treat the box $[-1,1]^n$. For a finite list of polynomial conditions we have a finite system. All choices for fixed frame and inputs are unique in rank $r$ and given by continuous semialgebraic operations. For a finite simplicial complex with vertex coordinates $x_i$ use its barycentric model

$$
x_i\ge0,\quad \sum_i x_i=1,\quad
\prod_{i\in F}x_i=0\quad\text{for all nonfaces }F.
$$

The empty space can also be specified by the false equation $1=0$.

Every compact metric space embeds as a closed subset of $[-1,1]^{\mathbb N}$. For example, normalized distances to a countable dense set give separating coordinates on a nonempty space. The complement of a closed subset is a countable union of cylinders given by open balls of rational center and radius on finite coordinate sets. Excluding each such ball is one weak polynomial inequality. Use the countable system of these tests with common inputs and one common $h$. Each individual auxiliary coordinate uses only finitely many input coordinates, so the inverse map from the point and the frame to the solution is continuous in the product topology. For maps, embed the domain and target separately and apply this construction to the closed graph. Projection to the first list is a continuous bijection from a compact space to a Hausdorff space. In the finite cases the graph has the required polynomial description, using barycentric sums for simplicial maps.

## 4. Rational nonnegative rows of bounded size

It remains to implement the unit-vector system without spurious choices. Work for now at threshold one. A row with nonnegative coefficients means that the corresponding sum of unit vectors must have norm at most one. Add a singleton of coefficient one to guarantee this lower bound.

**A common triangle.** Give each test its own three auxiliary columns $a,b,c$. Put rows of weights $(1,1)$ on each pair within this triple. Each inner product is at most $-1/2$, so the squared norm of $a+b+c$ is at most zero. Thus the sum is zero and the three vectors form a regular triangle. Order the tests in a finite or one-sided infinite list. Between consecutive triangles put rows of weights $(1,1)$ on all pairs of unlike labels. Each vector of the next triangle is then equal to its namesake in the preceding one, since its inner product with that namesake is at least one by the zero-sum identity. This costs at most four additional incidences per triangle column.

With this triangle an equation $L=0$ on a nonnegative sum can be enforced by the three rows

$$
\|a+L\|\le1,\qquad \|b+L\|\le1,\qquad \|c+L\|\le1 .
$$

Summing the squares gives $3+3\|L\|^2\le3$. The equivalence holds even when $L$ itself uses a triangle vector.

**Copies and signs.** For each occurrence of a vector in a test allocate two columns $v^+,v^-$. Enforce $v^++v^-=0$ by the three rows just described. Join successive occurrences of the same vector by enforcing $v^+_{\rm old}+v^-_{\rm new}=0$, using the triangle of the old occurrence. This gives exact copies. Read a positive coefficient from the positive column and a negative coefficient from the negative column with its absolute weight. A norm test is now a single row, an equation uses the three rows above. All original variables may be assumed to occur, adding a redundant singleton test if necessary.

**Fixing the triangle.** To remove its own freedom, include additional tests, with triangles synchronized as before. Identify $a$ with $e_1$ by enforcing $a+e_1^-=0$. In separate tests impose $b\perp e_i$ for $3\le i\le r$ and $b\cdot e_2\ge0$ using the signed copies and the $3/5,4/5$ inequalities. Each such test uses its own local triangle for $a$ or $b$ directly. In rank $r$ these conditions force $b=-e_1/2+\sqrt3\,e_2/2$, with $c=-a-b$. In rank $r+1$ use the same choice. The singleton lower bound may use $a$ at the first test.

**Checking the sizes.** Every row has at most eight entries. On either copy of an ordinary occurrence there are three incidences to force its opposite, at most three for propagation in the appropriate direction, and at most three for the test itself. Its squared column norm is at most $6+3\cdot3^2=33$. A triangle column has at most six incidences within and between triangles, seven for opposite pairs, seven for outgoing propagations, three for its own test and one for the singleton. Only its own test might have coefficient larger than one, and there the coefficient is at most two, including when $a$ appears twice. Hence its squared norm is at most $6+7+7+12+1=33$ as well.

Each column now has at most 24 entries, all multiples of $1/20$. Raise its squared norm to 64 by private singleton rows of weight at most one. For a deficit $d$ add $\lfloor d\rfloor$ unit entries and write $400(d-\lfloor d\rfloor)$ as a sum of four integer squares by Lagrange's theorem. Use the absolute values of their roots divided by 20 for the remaining entries, omitting zeros. The new support is at most $24+64+4=92$. Divide the entire matrix by eight. This gives exactly the promised normalization, alphabet and threshold.

All copies, signs and triangles are determined by the original variables in rank $r$. Reading the frame and the scalar observables from any chosen occurrences gives a continuous inverse. Relative to a fixed orthonormal model the frame ranges over $O(r)$, acting freely, and the scalar observables are invariant. This proves the theorem. $\square$
