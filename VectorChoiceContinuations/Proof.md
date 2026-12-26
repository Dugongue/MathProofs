# All compact homeomorphisms in the fibres of one vector discrepancy problem

Let a matrix have finitely many row and column types at each site of $\mathbb Z^3$. Translation invariant means that every translated row uses the same coefficients at the same relative positions. In a rank-$q$ colouring one chooses one unit vector in $\mathbb R^q$ per column. The objective is

$$
D(u)=\sup_\lambda\left\|\sum_\nu M_{\lambda\nu}u_\nu\right\|_2.
$$

We use the product topology. Two colourings are identified when a single orthogonal transformation takes all the vectors of one to those of the other. For two distinguished columns $a,b$ at the origin, a pin at $\theta$ is the equation $u_a\cdot u_b=\theta$.

**Theorem.** There is one translation invariant nonnegative rational matrix on $\mathbb Z^3$ with Euclidean unit columns, finite support for every column, and at most eight entries per row, all within one lattice step of the row site. There is a fixed pair of columns at the origin and a Cantor set $C\subseteq[5/8,3/4]$ of pin values with the following properties.

1. The discrepancy in every rank is at least $1/8$. For every $\theta\in C$, let $Y_\theta$ be the quotient of the rank-three colourings attaining $1/8$ at the pin. The first coordinate shift preserves this fibre. Every homeomorphism of a compact metrizable space is topologically conjugate to the shift on some $Y_\theta$.
2. On the nonempty fibres, homeomorphism as spaces is Borel bireducible with the complete orbit equivalence relation of Polish group actions. This holds even on the Borel subfamily with identity shift.
3. For every $\theta\in[5/8,3/4]$ rank four admits a colouring constant in each column type attaining $1/8$ at the pin.

The rows, column types, weights and the location of the pin are fixed. Only the real value of one inner product varies. The real parameter can contain infinitely much information. No effective presentation of an arbitrary homeomorphism is assumed.

The construction uses a compact alphabet and an exact extension of a trajectory by extra coordinates. For related symbolic simulation results involving finite alphabets, factors and projective subactions, see [Aubrun and Sablik](https://arxiv.org/abs/1602.06095). We will need uniqueness of the entire extension once the trajectory and pin are fixed.

## 1. A local system of real variables

Write a site as $(n,i,j)$. We first give finitely many variables in $[-1,1]$ per site and finitely many translation invariant polynomial equalities and weak inequalities with rational coefficients. A test can refer to its own site and nearest neighbours.

Let $Q=[1/4,3/4]^{\mathbb N}$ with indices starting at zero. Our aim is to represent any closed shift-invariant subset of $Q^{\mathbb Z}$, with invariance in both directions. Its complement is a countable union of open cylinders. We may use finite intersections of strict lower and upper coordinate bounds with dyadic endpoints in $[0,1)$. These form a base because every coordinate belongs to $[1/4,3/4]$. An empty intersection denotes the entire space.

### Two origins

Use two markers taking values in $\{-1,0,1\}$. The first is constant in $n,j$ and the second in $n,i$. Along their respective axes $i$ and $j$, the allowed consecutive pairs are

$$
(-1,-1),\quad(-1,0),\quad(0,1),\quad(1,1).
$$

A zero at the origin therefore forces the signs of the corresponding coordinate everywhere. We describe the rest of the rules using $i=0,i>0,j=0,j>0$ and so on as shorthand for marker conditions. The rules themselves do not refer to absolute coordinates.

### A sequence of symbols

Take a finite alphabet of $B$ symbols, specified below, numbered $0$ through $B-1$. For $j\ge0$ put a symbol $d_j$ and a real $z_j\in[0,1]$ constant across $n,i$, with

$$
2Bz_j=2d_j+z_{j+1}.
$$

Store the integer scaled by $1/B$ to stay in range. For $j<0$ set both variables to zero. Each sequence has exactly one such bounded real sequence, by summing the geometric series. Conversely $z_0$ determines every symbol, since the first-digit intervals $[2d,2d+1]/(2B)$ are disjoint. The map from symbol sequences to $z_0$ is continuous and injective.

Define one further scalar $v$ to equal $(1+z_j)/2$ where both markers vanish and zero elsewhere. In the polynomial model we prescribe $v$ at the origin to be $(1+z_0)/2$ for the desired sequence. This forces both markers there. It also makes $v$ constant along the first coordinate at that location.

### Reading a trajectory

In the quadrant $i,j\ge0$ use arrays $x,y$. Require $x\in[1/4,3/4]$ and copy it unchanged along $j$, so its values are $x_{n,i}$. Set $y_{n,i,0}=x_{n,i}$ and keep $y$ in the same interval. Outside the quadrant set both arrays to zero. Along $i=0,j\ge0$ use two more scalars $b,w\in[0,1]$ with initial values $0,1$ at $j=0$, setting them to zero off that half-plane.

The following table gives the alphabet and all updates from layer $j$ to layer $j+1$. The symbol is common to the whole layer. Unmentioned values among $y,b,w$ are copied on their respective domains. In the table $y$ denotes the array on the current layer, and each update acts simultaneously at every indicated position.

| Symbol | Update |
|---|---|
| Original | Replace $y_{n,i}$ by $x_{n,i}$ |
| Left or Right | Replace $y_{n,i}$ by $y_{n-1,i}$ or $y_{n+1,i}$ respectively |
| Next | Replace $y_{n,i}$ by $y_{n,i+1}$ |
| Clear | Set $b=0$ |
| Zero or One | Replace $b$ by $b/2$ or $(1+b)/2$ respectively |
| Lower | Replace $w$ by $w\max(0,y_{n,0}-b)$ |
| Upper | Replace $w$ by $w\max(0,b-y_{n,0})$ |
| End | Require $w=0$ at the current layer, then set $w=1$ |
| Idle | No change |

The two alternatives in each double entry are separate symbols. These are finite rational polynomial conditions. Membership in a finite list of rational values is a polynomial equation. On that list the indicator of any one value is a rational interpolation polynomial. Multiply each conditional equation or inequality by its active indicator. For $s\in[-1,1]$, the value $a=\max(0,s)$ is the unique solution of $a\ge0$, $a\ge s$, $a(a-s)=0$. Use these auxiliary values on the indicated half-plane at every step and set them to zero elsewhere. A rule expressed at the old layer may read a neighbour in the same layer and the neighbour directly above it. No diagonal access is needed.

For a bound at relative coordinate $(k,\ell)$ use Original, shift by $k$ in the first coordinate and apply Next $\ell$ times. At $i=0$ this reads $x_{n+k,\ell}$. Clear followed by the binary digits of the desired dyadic endpoint in reverse order sets $b$ to that endpoint. Use Lower or Upper as appropriate. After the finitely many bounds of one cylinder, $w$ is positive precisely at the translates belonging to that cylinder. End excludes them all and restores the initial product. The empty intersection is excluded by End alone.

Concatenate these finite strings for a list of excluded cylinders, allowing Idle arbitrarily often, including an infinite idle tail for a finite list. A trajectory satisfies all tests precisely when it avoids all translates of every listed cylinder. For a shift-invariant closed set whose complement is their union this gives the set itself.

Even for any other symbol sequence, a valid trajectory has exactly one extension. The markers, symbols and digit variables are fixed, the arrays are fixed by the trajectory and forward updates, and the only further restrictions are the tests. The projection to trajectories is a continuous bijection from a compact space to its image, hence a homeomorphism. It commutes with the first shift.

Finally, a compact metric space $K$ embeds in $Q$ by a rescaled sequence of distances to a countable dense set. For a homeomorphism $T$ of $K$ and an embedding $\iota$, the trajectories $(\iota(T^n x))_{n\in\mathbb Z}$ form a closed shift-invariant set conjugate to $(K,T)$. Thus the polynomial model has the required dynamical universality.

## 2. Converting the local rules to a matrix

We supply the geometric argument to keep the precise fibre, locality and rank change explicit. First work at threshold one, allowing norm tests $\|L\|\le1$ and equations $L=0$ for signed rational combinations of unit vector variables. Unit length of $L$ is enforced by equating it to a fresh unit variable, which then has no freedom. The ordinary dot-product inequality $u\cdot v\le0$ for unit vectors is precisely $\|3u/5+4v/5\|\le1$. Sign changes give the reverse inequality and hence permit orthogonality tests.

At every site take three orthonormal variables $e_1,e_2,e_3$. Equate each to its counterpart at neighbouring sites, so the frame is global.

### Scalar variables and the pin

For a scalar $s$ on axis $i$, let $k,\ell$ be the other two axes. Use two pairs of unit vectors, imposing

$$
X_i(s)=(u+u')/2=(w+w')/2,\quad
u,u'\perp e_\ell,\quad w,w'\perp e_k,\quad
u\cdot e_k\ge0,\quad w\cdot e_\ell\ge0.
$$

Test $\|S_i(s)\|\le1$ where $S_i(s)=4X_i(s)-2e_i$. In rank three the common midpoint belongs to the intersection of two coordinate planes. Thus $S_i(s)=s e_i$ and $X_i(s)=(2+s)e_i/4$ for some $s\in[-1,1]$. The midpoint is nonzero. Each half-difference is perpendicular to it in its respective plane and has length $\sqrt{1-\|X_i(s)\|^2}$. The sign conditions determine the half-differences uniquely. Conversely every such $s$ has this continuous realization. Nonnegativity is imposed by $\|S_i(s)-e_i\|\le1$.

Use axis one for original variables. For $v$ take the pin to be the inner product of its $u$ with $e_1$ at the origin. In rank three this inner product is $(2+v)/4$. The set of pins for the preceding model is therefore

$$
C=\{\,5/8+z_0/8:\ z_0\text{ encodes an infinite symbol sequence}\,\}.
$$

It is a Cantor set since the alphabet has at least two symbols and the continuous coding is injective on a compact space.

### Arithmetic without extra free parameters

To copy $s$ on axis $i$ to $t$ on axis $k$, impose unit length on both

$$
X_i(s)+S_\ell(b),\qquad X_k(t)+S_\ell(b)
$$

using one new nonnegative scalar $b$. The midpoint lengths are positive, so $s=t$ and the nonnegative square root for $b$ is unique. Every input permits this extension.

To square $s$ on axis one, take a scalar $t$ on axis two and a nonnegative $b$ on axis three. Require unit vectors $U,V$ satisfying

$$
U=X_2(t)-e_2/4+S_3(b),\qquad
V=U+S_1(s)/2-e_2/2.
$$

The difference $\|V\|^2-\|U\|^2$ is $(s^2-t)/4$. Conversely $t=s^2$ and $b=\sqrt{1-(1+t)^2/16}$ work uniquely. Copy the output to axis one.

Linear relations on a common axis use the expressions $S_i$. Multiplication follows from

$$
xy=((x+y)/2)^2-((x-y)/2)^2.
$$

All intermediate scalars lie in $[-1,1]$. Evaluate any polynomial up to positive scale by clearing denominators and averaging its repeated signed monomials, padding with zeros to a power of two. Negate by subtraction from zero. Each intermediate is determined uniquely. For a polynomial test at a site, first copy any neighbouring inputs to that site by equality of the $S_1$ expressions. The arithmetic is then entirely internal. Each signed linear test needs at most seven terms of magnitude at most three with denominators dividing 20. In a sum, difference or signed average of scalars combine the common $e_i$ terms so that six vector terms and one axis term remain. The equation for $U$ has one output term, two midpoint terms, an axis term and the three terms of $S_3(b)$.

### The extra dimension

At each site take a nonnegative scalar $h$ on axis two and a unit vector $p$ perpendicular to $e_2,e_3$, with $p\cdot e_1\ge0$. Impose

$$
\|p-e_1+S_2(h)\|=1 .
$$

In rank three this forces $p=e_1$ and $h=1$. Multiply every final polynomial test value from Section 1 by $h$ before testing zero or nonnegativity, using the arithmetic above. The frame and scalar representations, arithmetic operations and neighbouring input copies themselves are always imposed.

In rank four choose $p=e_1/2+\sqrt3\,e_4/2$ and $h=0$. All original scalar variables can be zero except $v=4\theta-2$, which we use at **every** site. Use the displayed planar representations and compute the prescribed arithmetic in the first three dimensions. Since all polynomial tests now have final value zero, this gives a translation invariant placement for any pin in the interval. No marker conditions need be met by the original variables in this placement.

### Nonnegative rows and normalization

There are finitely many signed test types. For each test at its site take three new columns $A,B,F$. Put a row with two coefficients one on each pair. The inequalities give pairwise dot products at most $-1/2$, hence $A+B+F=0$ by squaring the sum. Synchronize all these triangles within the site by adding such rows between unlike labels of consecutive triangles in a fixed list. In the next triangle each vector then has inner product at least one with its namesake in the preceding triangle, so the labels agree.

A nonnegative sum $L$ is forced to zero by the three tests

$$
\|A+L\|\le1,\qquad\|B+L\|\le1,\qquad\|F+L\|\le1.
$$

Summing squares gives $3+3\|L\|^2\le3$. For every original vector take positive and negative columns at its home site. Force their sum to zero by this procedure. Read the signed expressions with the appropriate columns and absolute coefficients. Implement norm tests by single rows and equations by the three tests just given. Anchor the common triangle by forcing $A=e_1$ using the sum of $A$ and the negative column for $e_1$. Impose $B\perp e_3$ and $B\cdot e_2\ge0$ using the dot-product tests. This forces $B=-e_1/2+\sqrt3\,e_2/2$ in rank three and gives the same available choice in rank four. All added triangles are local, and every test uses columns within one step of its site. Each row has at most eight entries.

For clarity about the normalization, the number of rows in which a column occurs so far could be large. Use the following bounded incidence implementation.

* Give every occurrence of an original vector a separate positive and negative column at the vector's home site. For each occurrence force the two columns to be opposite, using the triangle of its test. Order the finitely many occurrence roles of a given vector in the same way at each translate. Between consecutive roles force the old positive and new negative columns to sum to zero. For these links also use the old test's triangle. Both copies lie at the same home site, at distance at most one from the old test. Any chosen positive occurrences of $u$ and $e_1$ serve for the pin.
* Count the three triangle anchor conditions as separate tests with their own synchronized triangles. Each such test can use its triangle vectors directly. A singleton row of coefficient one on the first triangle at each site supplies the lower bound.
* A signed occurrence column meets three opposite rows, at most three propagation rows and at most three original test rows. Its squared norm is at most $6+3\cdot3^2=33$. A triangle column meets at most six triangle or synchronization rows, seven opposite and seven outgoing propagation rows, three own test rows and one singleton. Only its own test might have coefficient greater than one there, at most two. Its squared norm is at most $6+7+7+12+1=33$.

All coefficients so far are multiples of $1/20$. If the squared norm deficit to 64 is $D$, use $\lfloor D\rfloor$ private singleton rows with coefficient one and $400(D-\lfloor D\rfloor)$ with coefficient $1/20$. This is a finite, type-dependent prescription using rows at the home site. Divide the whole matrix by eight. All columns now have norm one, the lower bound is $1/8$, and the colourings at that bound are exactly the previous solutions. This proves the rank-four assertion. In rank three reading the frame and the trajectory is a continuous bijection to $O(3)$ times the represented trajectory space, with continuous inverse by compactness. The orthogonal group acts on the first factor alone. The frame is fixed by shifts, so the quotient gives exactly the claimed conjugacy.

## 3. Complexity of classifying the fibres

A Borel reduction is a Borel map preserving and reflecting equivalence. We use [Zielinski's theorem](https://arxiv.org/abs/1409.5523) identifying homeomorphism of compact metrizable spaces, coded by compact subsets of a Hilbert cube, up to Borel bireducibility with the complete orbit equivalence relation of Polish group actions.

For the upper bound the incidence set of pins and attaining rank-three colourings is closed in a compact product. Project to pins and trajectories, which still gives a compact set. Thus the set of pins with nonempty fibre is compact and the map assigning the trajectory compactum is Borel. Indeed hitting a closed set is a closed condition and hitting an open set is a countable union of such conditions. The set where the shift acts identically is Borel too, by excluding fibres meeting the open set of nonfixed trajectories. This gives the upper reduction, including on this subfamily.

Conversely, take any nonempty compact $K\subseteq Q$ and let the trajectory set consist of the constant sequences with value in $K$. Fix an enumeration of all basic dyadic cylinders in $Q^{\mathbb Z}$. For each cylinder disjoint from this trajectory set write its finite string from Section 1, and otherwise write an Idle symbol. Each disjointness test is Borel in $K$, since the constant-sequence map is continuous and the cylinder is open. Both assignments, to the infinite sequence and to its pin, are Borel functions of $K$. Exactly the required constant trajectories survive. Therefore homeomorphism of the resulting fibres is precisely homeomorphism of the original compacta, even with identity dynamics. This gives the reverse reduction. $\square$
