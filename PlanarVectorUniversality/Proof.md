# Planar vector discrepancy and all countable group actions

For a nonnegative matrix $M$ with finitely supported rows, a rank-$r$ colouring assigns a unit vector $u_j\in\mathbb R^r$ to each column. Write
$$
D_M(u)=\sup_i\left\|\sum_j M_{ij}u_j\right\|_2.
$$
Use the product topology and quotient by a common orthogonal transformation. A pin fixes the inner product of two specified vectors.

**Theorem 1.** There are an absolute rational threshold $t>0$, a finite alphabet of nonnegative rational entries and an absolute column support bound with the following property. Every compact metrizable space $K$, including the empty space, occurs as the quotient of the planar colourings attaining $t$ for a finite or countably infinite matrix with Euclidean unit columns and at most eight entries per row. Before quotienting the space is $O(2)\times K$ equivariantly. In every rank the discrepancy is at least $t$. In rank three the value $t$ is always attained by an explicit colouring. A compact set presented by finitely many rational polynomial equations and weak inequalities in a bounded rational box admits a finite matrix with a semialgebraic realization. This includes every finite simplicial complex.

**Theorem 2.** There is **one fixed matrix** with the same constraints, with finitely many row and column types per site of
$$
G=F(a,b)\times\mathbb Z,
$$
invariant under left translations. Each row uses only columns within one generator step of its site. There is a fixed pair of columns at the identity and a fixed subgroup $H$ of $G$ with the following property.

For every countable discrete group $\Gamma$ one may fix a surjection $q:H\to\Gamma$. For every continuous action of $\Gamma$ on a compact metrizable space $K$, one real pin value makes the quotient of the planar colourings attaining $t$ equivariantly homeomorphic to $K$ with the $H$-action pulled back by $q$. In particular $\ker q$ acts trivially on the quotient. At every such pin there is a translation invariant rank-three colouring attaining $t$.

The parameter can encode infinitely much information. No group presentation or effectiveness assumption is imposed. The use of the plane is sharp for the topology in Theorem 1. In rank one, fixing the first sign gives a closed subspace of a product of two-point spaces, hence a zero-dimensional quotient.

The construction combines planar inversion with a local presentation of shift spaces. For classical linkage universality see [King](https://arxiv.org/abs/math/9807023) and [Kapovich and Millson](https://www.sciencedirect.com/science/article/pii/S0040938301000349). For finite-alphabet group shifts see [Aubrun, Barbieri and Sablik](https://arxiv.org/abs/1412.2582). Our alphabet of matrix coefficients is finite and the vector variables take continuous values. The scalar presentation extends the method of the companion manuscript *All compact homeomorphisms in the fibres of one vector discrepancy problem*. We give the full construction.

## 1. A planar scalar and its reciprocal

First allow unit variables, equations $L=0$ and tests $\|L\|\le1$ for rational linear combinations. Enforce $\|L\|=1$ by adjoining a unit variable equal to $L$. Such a variable introduces no choice. For unit vectors $v,w$, the test $\|3v/5+4w/5\|\le1$ means $v\cdot w\le0$. Reversing a sign gives the opposite inequality. Fix orthonormal variables $e,f$ by these tests.

Put
$$
d=3/4,\quad r=1/2,\quad k=d^2-r^2=5/16,\quad \delta=1/64.
$$
Here is an inversion rule for points $P,Q$ given by linear expressions. For unit variables $A,B$ require each of $dA,dB$ to have distance $r$ from each of $P,Q$. When $P\ne Q$ and $A\ne B$, the perpendicular bisector of $dA,dB$ contains $0,P,Q$. In signed coordinates on this line the latter two are the roots of the squared-distance equation to $dA$ with radius $r$. Their product is $k$, so $Q=kP/\|P\|^2$.

Take unit variables $u,v$, put $P=(u+v)/2$, require $\|P-e/2\|\le\delta$ and $u\cdot f\ge0$. To force $P$ onto the $e$ axis, apply the inversion rule to
$$
P'=P-e/2+f/2,\qquad Q'=k(f+w)
$$
with a new unit $w$. Impose $\|A-e\|\le1$ and $\|B+e\|\le1$ for this rule. Then $A\ne B$ and $P'\ne Q'$ since $\|P'-kf\|<k=\|Q'-kf\|$. The circle identity $\|Q'\|^2=2k Q'\cdot f$ gives $P'\cdot f=1/2$. Thus $P=p e$ with $p=1/2+\delta x$ for some $x\in[-1,1]$.

For a second inversion use $P$ itself and $Q=(u'+v')/2$ with new unit vectors, requiring $u'\cdot f\ge0$ and $\|Q-5e/8\|\le1/16$. These bounds separate $P,Q$. Require the new $A,B$ to satisfy $\|A-f\|\le1$ and $\|B+f\|\le1$. Thus $Q=(k/p)e$.

Conversely every $x\in[-1,1]$ has a unique realization. The two midpoints on the $e$ axis have lengths strictly between zero and one. Their endpoint pairs are obtained by adding and subtracting a perpendicular vector of length $\sqrt{1-\|P\|^2}$ or $\sqrt{1-\|Q\|^2}$, with order fixed by the signs. The range $31/64\le p\le33/64$ gives $20/33\le k/p\le20/31$, inside the stated bound. In the first inversion $Q'$ and hence $w$ are determined. In either inversion $dA,dB$ have projection of length $(s+k/s)/2$ along the input, where $s$ is its length in $[31/64,33/64]$. This length is at most $(33/64+20/31)/2<3/5$. The two perpendicular offsets of opposite signs give exactly the required distances by the product identity. After division by $d$ their absolute transverse components exceed $3/5$. In the first inversion the input direction has absolute $e$ component at most $1/31$ and positive $f$ component at least $31/33$. Hence the positive transverse choice has $e$ component at least $(3/5)(31/33)-1/31>1/2$, and the other at most $-1/2$. In the second inversion the signs are immediate. The tests therefore select the two points uniquely and continuously. All constructions here are semialgebraic.

## 2. Arithmetic and escape in rank three

Write $S(x)=(P-e/2)/\delta=xe$. Require nonnegativity by $\|S(x)-e\|\le1$. Linear equalities on scalars use their $S$ expressions. In particular one can set zero, one, negation and signed averages. To impose $y=x^2$, represent also $-x$ and $z=-2\delta y$, relating $z$ linearly to $y$. Use the equation
$$
Q(z)=(Q(x)+Q(-x))/2 .
$$
Indeed the right side is $k e/(1/2-2\delta^2 x^2)$. The denominators are positive, so this imposes exactly the square. Products follow by subtracting the squares of $(x+y)/2$ and $(x-y)/2$. All scalars stay in range. Clear denominators of each polynomial, repeat signed monomials with their multiplicities, pad with zeros to a power of two and average in pairs. This evaluates the polynomial up to positive scale with fixed operations and unique auxiliary values.

Introduce a nonnegative scalar $h$ and a unit $p_*$ perpendicular to $f$ with $p_*\cdot e\ge0$. Require
$$
\|p_*-e+S(h)\|=1.
$$
In rank two necessarily $p_*=e$ and $h=1$. In rank three take $p_*=e/2+\sqrt3\,g/2$ for a unit $g$ perpendicular to the frame and use $h=0$. Multiply each final polynomial value by $h$ before requiring zero or nonnegativity. Keep the scalar representations and arithmetic unconditional. Thus all base scalar variables may be set to zero in the rank-three placement, or chosen freely within range as long as any unconditional copies agree. Use the planar formulas for all their auxiliary variables.

This suffices at the level of vector tests for Theorem 1. Embed a compact metric space into $[-1,1]^{\mathbb N}$ by normalized distances to a countable dense set. Its complement is a countable union of open rational balls on finite coordinate sets. Forbid each ball by a weak polynomial inequality. The empty set may instead use $1=0$. Use a single frame and switch. Every auxiliary coordinate in rank two is a continuous function of the frame and finitely many input coordinates, and every input is recovered from $u\cdot e=1/2+\delta x$. For finite presentations rescale the rational box first and apply the finite polynomial construction. Finite simplicial complexes have such presentations in barycentric coordinates, by setting products on nonfaces to zero.

## 3. Actions of all countable groups

Let $H$ be the kernel of the homomorphism $F(a,b)\to\mathbb Z$ taking $a$ to one and $b$ to zero, inside the first factor of $G$. Its free generators are $a^n b a^{-n}$ for $n\in\mathbb Z$. Moving powers of $a$ to the right proves generation, and grouping consecutive equal indices in a reduced generator word leaves nonzero powers of $b$ separated by nonzero powers of $a$, proving freeness. Fix any surjection $q$ onto the desired countable group by assigning generators.

Write sites uniquely as $(c a^n,j)$ with $c\in H$ and $n,j\in\mathbb Z$. We give finitely many scalar variables and rational polynomial tests per site, identical under left translation. They refer only to that site and right neighbours by single generators or their inverses. We use the pin to specify two origins and an infinite string of instructions.

### Marking the levels

Use two scalar fields in $[-1,1]$. The first is unchanged on right $b$ steps and vertical $j$ steps, and evolves on a right $a$ step by
$$
s\longmapsto (2s+1)/(s+2).
$$
The second is unchanged on the free group steps and evolves by the same rule on a positive vertical step. The rule is a bijection on $[-1,1]$ and its equation is polynomial after clearing the positive denominator. Zero at the identity for both fields therefore forces their values everywhere to be $(3^n-1)/(3^n+1)$ and $(3^j-1)/(3^j+1)$. To detect signs locally give each field a marker $m$ with $m^3=m$, $(1-m^2)s=0$ and $ms\ge m^2/2$. This selects exactly the required signs in the forced configuration. Subsequent references to level signs use these markers.

Use a finite alphabet of $D$ instructions numbered from zero. At $j\ge0$ store a symbol $d_j$ as $d_j/D$ and a scalar $z_j\in[0,1]$, both unchanged in the free group directions, with
$$
2D z_j=2d_j+z_{j+1}.
$$
Set both to zero below this half-space. Each string determines one bounded sequence by a convergent series. Conversely $z_0$ determines the string since the first-digit intervals $[2d,2d+1]/(2D)$ are disjoint. A scalar $v$ is $(1+z_j)/2$ at the intersection of the two zero levels and zero elsewhere. Pin the inner product of its first endpoint $u$ with $e$ at the identity to
$$
\theta=1/2+\delta(1+z_0)/2 .
$$
In rank two this forces the two zeros there and the entire string. The pin is then identical at every site of $H$ on level $j=0$.

### Testing a trajectory

Put $Q_0=[1/4,3/4]^{\mathbb N}$ with coordinates starting at zero. We will prescribe an arbitrary closed $H$-invariant subset $X$ of $Q_0^H$ under left shift. At $j\ge0$ a field $x$ is constant vertically. For $n\ge0$ its entries are arbitrary values in $[1/4,3/4]$, denoted by $x(c,n)$. At $n<0$ use zero. A second field $y$ at $j=0$ equals $x$ on the whole free group. On the $n=0$ slice use two registers $b_*,w_*\in[0,1]$ initialized at $j=0$ to zero and one respectively. Set these registers to zero off their slice and all four fields to zero at $j<0$.

The instruction at level $j\ge0$ specifies the update to $j+1$. Unchanged quantities on their domains are copied.

* Reset $y$ from $x$, or replace $y(g)$ by $y(gs)$ simultaneously at every free group position $g$, for any one of $s=a,a^{-1},b,b^{-1}$.
* Clear $b_*$, or replace it by $b_*/2$ or $(1+b_*)/2$.
* Multiply $w_*$ by $\max(0,y-b_*)$ or $\max(0,b_*-y)$ at the register site.
* Require $w_*=0$ and reset it to one.
* Leave everything unchanged.

These rules use finitely many rational polynomial equalities and weak inequalities. On a finite rational alphabet symbol indicators are interpolation polynomials. Multiply each conditional test by its indicator. For $z\in[-1,1]$ the unique value $l=\max(0,z)$ is enforced by $l\ge0$, $l\ge z$, $l(l-z)=0$. Keep these auxiliary values defined on the register slice for every step and zero elsewhere.

At every register site $c\in H$, reset followed by the shifts spelling a word $h a^\ell$ in **reverse instruction order** reads $x(ch,\ell)$ for $h\in H,\ell\ge0$. Indeed successive replacements by the right neighbours $s,t$ give the original value at $gts$. A cleared register followed by reversed binary digits sets any dyadic threshold in $[0,1)$. Thus we can test any strict upper or lower dyadic inequality on any coordinate. After multiplying for all inequalities of one basic open cylinder, $w_*$ is positive exactly on the cylinder, translated to the given site. Requiring zero and resetting excludes all its translates. An empty conjunction excludes every trajectory.

List cylinders whose union is the complement of $X$ and concatenate their finite instructions, using idle instructions for a finite tail. Such cylinders form a base since all coordinates stay inside $(0,1)$. Invariance gives exactly $X$ as the allowed trajectories. Each has a unique extension by the initial conditions and forward recursions. Projection is a continuous bijection from a compact space to a Hausdorff space, hence a homeomorphism. All identifications commute with left shifts by $H$.

For the desired action let $\iota:K\to Q_0$ be an embedding and take as $X$ the image of
$$
p\longmapsto \big(\iota(q(c)^{-1}p)\big)_{c\in H}.
$$
This is a closed invariant embedding by compactness and evaluation at the identity. It intertwines the action with the left shift.

Use a frame at each site and require equal frames on adjacent sites. Implement the polynomial rules by Section 2 with a switch per site, copying any neighbouring scalar inputs first by equality of $S$ expressions. The frame and copy equalities are unconditional. In rank three use the same placement at every site with all original scalars zero except $v=(\theta-1/2)/\delta$, all switches zero and the arithmetic evaluated as prescribed. This realizes the pin irrespective of the rules.

## 4. Compiling to a matrix

All signed linear tests above use fixed rational coefficients and at most seven vector terms. A scalar expression uses two endpoints and the axis. In a three-scalar operation combine the common axis terms. The reciprocal average uses six endpoints. Each inversion distance equation uses a scaled unit, at most four terms for a point, and a unit output. Copying across sites uses at most six terms. Repeated occurrences may use separate copies. For each possible test, coefficients and arities are independent of the number of tests and target space.

Work at threshold one. For each test introduce a local triple $A_0,B_0,C_0$ with pair rows of coefficients $(1,1)$. Each dot product is at most $-1/2$, so their sum as vectors is zero by squaring. Order the tests in a finite or one-sided infinite list in Theorem 1, or in the same finite list at each site in Theorem 2. Synchronize consecutive triples in each list by adding pair rows between unlike labels. Each new vector then has dot product at least one with its predecessor of the same label. To impose $L=0$ on a nonnegative combination, use three rows requiring
$$
\|A_0+L\|,\quad\|B_0+L\|,\quad\|C_0+L\|\ \le1 .
$$
Summing the squared inequalities proves equivalence, even if a triple vector occurs in $L$.

Give every occurrence of an ordinary variable two columns at its home site. Force the pair to sum to zero by this rule, then force the positive copy of each occurrence and the negative copy of the next to sum to zero. Use the test triple of the earlier occurrence for each link. In Theorem 2 order the finite occurrence roles at each home site identically under translation. Both linked columns are at that home, so all rows are still local. Use the appropriate copy for every sign. Norm tests use single rows, and equations use the three rows above.

Include local tests fixing $A_0=e$ via the negative copy of $e$, and $B_0\cdot f\ge0$ by the sign test, using synchronized triples. In the plane this forces $B_0=-e/2+\sqrt3 f/2$ and $C_0=-A_0-B_0$. Use the same placement in three dimensions. Include a singleton row of weight one per list to guarantee the lower bound. Use any appropriate positive copies for the pin.

The rows have at most eight entries. Each occurrence column meets at most three opposite rows, three propagation rows and three test rows. Each triple column meets at most six internal or synchronization rows, seven opposite rows, seven propagation rows, three rows of its own test and one singleton. Thus all columns have bounded support and all entries come from a fixed finite rational list, even when a repeated triple coefficient is combined. Choose a common integer denominator $D_0$ and an integer $C$ greater than the largest possible column norm under these bounds. To each column of squared norm $s$ append $(C^2-s)D_0^2$ private singleton rows of weight $1/D_0$. Use the same rows at every translate in Theorem 2. These impose no restriction. Divide by $C$ and set $t=1/C$. This gives unit columns and all bounds asserted in the theorems.

Every copy, sign and auxiliary triangle in the plane is forced by the original variables. Reading the frame and scalar coordinates is continuous. The inverse is continuous coordinate by coordinate, and the only frame freedom is the common $O(2)$ action. This proves both theorems.
