# Independent multipliers at every coordinate over an uncountable field

In the similarity problem one multiplier acts on the entire sequence. Here each point can choose its own multiplier from a compact set of Hausdorff dimension one. The construction permits scalar multiplication by an uncountable real closed field.

**Theorem.** Prescribe a countable collection of sequences $u=(u_i)$ of nonzero real numbers tending to zero, a countable subfield $K_0\subset\mathbb R$, and countably many continuous real functions on finite-dimensional real spaces. Fix a Hausdorff gauge $g$ with $g(r)/r\to\infty$ at zero. There exist

* a real closed $\sigma$-compact subfield $K$ of $\mathbb R$ containing $K_0$, closed under the prescribed functions, of Hausdorff dimension zero and packing dimension one,
* a $\sigma$-compact $K$-vector subspace $G$ of $\mathbb R$ containing $K$, exhausted by increasing compact sets $G_j$,
* a compact $P\subset[1,2]$ contained in $G_1$, with $K[z]\subset G$ for every $z\in P$,

with the following simultaneous properties.

1. For every $\eta>0$ there is one compact $E\subset[0,1]$ of measure greater than $1-\eta$ such that, for every prescribed $u$, every $x\in E$ and every $j\ge1$, infinitely many $i$ satisfy
$$
 (x+u_i\{s\in G_j:|s|\ge1/j\})\cap E=\varnothing.
$$
In particular independent multipliers may be chosen at every point from a fixed $G_j$ with absolute values bounded below. No resulting translated tail fits inside $E$, since its limit would be in $E$.
2. For every $2\le t\le5/2$, the set $\{z\in P:t/z\in P\}$ has Hausdorff dimension one and positive Hausdorff $g$-measure. Thus $P\cdot P$ contains an interval and $G\cdot G=\mathbb R$.

We include in $G_j$ every sum of at most $j$ terms $b z^e$ with $z\in P$, $0\le e\le j$ integral, and $b$ drawn from the $j$th member of an increasing compact exhaustion of $K$. No requirement is placed on the ratios of successive $u_i$. The exhaustion is part of the conclusion. A compact subset of the union need not lie in any one member.

For context see [Kulkarni and Mora Cuéllar on exceptional dilations](https://arxiv.org/abs/2611.15734). We build on the oscillatory construction in [Products](Products.md). The extra ingredients are a selection of coefficients at two different resolutions and a random test that marks **all options for one point** at once.

## 1. A field represented by compact sets

We will choose a compact set $H\subset[0,1]$. Before choosing it, enumerate a countable family of continuous maps $\phi:[0,1]^a\to\mathbb R$ of finite arities. Use the coordinate projections, constants in $K_0$, the prescribed functions, addition, negation and multiplication under finite composition in variables, and reciprocal on compact rational intervals avoiding zero, extended by clamping the input to the interval. Allow dummy variables. Include the following operations for extracting real roots.

For a monic polynomial of fixed degree and a simple real root, a continuous real root branch exists near its coefficient vector by the implicit function theorem. Use closed rational boxes inside such neighborhoods and a rational isolating interval on which the branch gives the unique root for every vector in the box. These choices cover every pair of a coefficient vector and a simple root. They are countable since the box and interval determine the branch. Extend each branch to all inputs by clamping each coefficient to its interval in the box.

Take $K$ to be the union of $\phi(H^a)$ for this enumeration. Closure under the operations gives a field containing $K_0$ and $H$. Every real number algebraic over $K$ has a separable monic minimal polynomial in characteristic zero, hence occurs on one of the branches. Thus $K$ is real closed. Write $K_j$ for the union of the first $j$ images with $0,1$ included. Define $G_j$ as the finite sums in the theorem, including the zero sum. These are compact and their union is a $K$-vector space with the required algebraic inclusions.

## 2. One request

Request a deletion inside the unit interval of measure less than $\varepsilon$ for a specified sequence, tail and $j$. After deletion no surviving base can have a surviving choice at every selected index. Run all requests in a countable list with $\varepsilon=2^{-l}$ for all integers $l\ge1$. Include an auxiliary null sequence if the list would be empty.

At the start of a request there are finitely many nondegenerate disjoint parent intervals for $H$. In their interiors choose a finite set of centres, several per parent, as specified below. Substitution of these centres for the $H$ variables in the first $j$ maps gives a finite list $D$ of possible coefficients including $0,1$. Let $C$ be all sums of at most $j$ members of $D$, with the empty sum included. This accounts for the terms of degree zero. Let $U\ge1$ be an upper bound on $|s|$ for $s\in G_j$ computed using the entire domains of the first $j$ maps.

Choose an integer $q>100jU$, put $p=\varepsilon/8$, $L=q|C|$ and choose $n$ large enough that for $\delta=1/(100 q n)$
$$
 p(1+4q\delta)^n+(1-p^L)^n<\varepsilon.
$$
Select $n$ indices in the requested tail with values $a_i$ in the order selected, $|a_{i+1}|<\delta |a_i|$. Write $\lambda_i=1/(8U|a_i|)$. At each step $\lambda_i$ can be taken as large as needed. Put $\alpha=\delta/(4j)$. Require
$$
 \|\lambda_i a_k b z^e\|\le\alpha
 \quad (k<i,\ b\in D,\ 1\le e\le j,\ z\in P),
 \tag{1}
$$
where the norm denotes distance to the nearest integer. After the last frequency, shrink the children of $H$ about the centres until each true coefficient differs from its corresponding representative by at most
$$
 \frac{\delta}{4j\,2^j(1+\max_{i,k}|\lambda_i a_k|)} .
$$
This uses uniform continuity of finitely many maps.

Observe $y$ by $T(y)=(\lambda_i y\bmod1)_{i=1}^n$. For a possible displacement $a_k s$ with $s\in G_j$, $|s|\ge1/j$, the vector $T(a_k s)$ lies within $\delta$ in maximum circle distance of one of the following lines restricted to arcs. Use zero in coordinates $i<k$, any value with distance from zero between $1/(8jU)$ and $1/8$ in coordinate $k$, and $\lambda_i a_k c$ modulo one for $i>k$ with one $c\in C$. Indeed the earlier coordinates are small by separation of the $a_i$. In the later ones, coefficient rounding costs at most $\delta/4$ and (1) costs at most another $\delta/4$.

Divide the torus into half-open cubes of side $1/q$ and mark cubes independently with probability $p$. For any fixed torus base $y$, the translated arcs for a given $k$ meet at most $L$ cubes since only the $k$th coordinate varies for fixed $c$. The cube families for different $k$ are disjoint by the coordinate of the earlier index. Consequently, with probability at least $1-(1-p^L)^n$, some index has **all** its cubes marked. Delete the closed $2\delta$-neighborhoods of marked cubes and all base points for which no index has that property. The latter set is measurable by the interval description of the arcs and cubes. Expected Haar measure of the deletion is bounded by the displayed expression. Pull back to $[0,1]$ by $T$ plus an independent uniform torus shift. The expectation is unchanged. A realization below budget gives the requested deletion since differences are preserved under the common shift.

## 3. Choosing the two compact sets

For $H$ start with $[0,1]$. At request number $m$ choose equally spaced centres at the midpoints of $B$ equal subdivisions of each parent. Require $B\ge 2^m$ and $\log B\ge m(1+|\log l|)$ for every parent length $l$. After choosing the frequencies take disjoint closed children about these centres, of lengths less than $l/(10 B)$, satisfying the coefficient condition. Shrink further so each of the first $m$ images of all products of children has a cover of total $1/m$-dimensional cost below $2^{-m}$ by intervals of diameter below $2^{-m}$. This is possible by continuity and finiteness. Intersect the descending unions to get $H$. Every image has Hausdorff dimension zero, and so does their union $K$.

Each relatively open nonempty part of $H$ contains the descendants of an entire parent, and has upper box dimension one by the separated $B$ children at arbitrarily late levels. Indeed they supply $B$ points at distances at least $l/(2B)$, and $\log B/\log(2B/l)$ tends to one. By the countable-cover characterization of packing dimension as modified upper box dimension, $H$ has packing dimension one. In detail, in any countable bounded cover of $H$ the relative closure of some member intersected with $H$ contains a relatively open piece by Baire's theorem. Closure preserves upper box dimension, so that member has upper box dimension one. See [Tricot, Two definitions of fractional dimension](https://doi.org/10.1017/S0305004100059119) for the dimension theory.

Define $P$ as the subset of $[1,2]$ satisfying every condition (1). We explain how to choose the frequencies to get the factorization assertion. Number all rows of all requests consecutively by $h$. Let $V_h(z)$ be the list of polynomials $a_k b z^e$ before multiplication by the frequency in row $h$, and let $W_{h,t}(z)=(V_h(z),V_h(t/z))$. Write $\alpha_h$ for that row's $\alpha$ and $d_h$ for the number of coordinates of $W_{h,t}$. The following lower bound is available before choosing the frequency:
$$
 c_h=\tfrac12\lceil4/\alpha_h\rceil^{-d_h}.
$$
Given a parent of positive length inside $[7/5,3/2]$, all sufficiently large frequencies $\lambda$ make at least fraction $c_h$ of it satisfy $\|\lambda W_{h,t}(z)\|_\infty\le\alpha_h/2$ modulo one, uniformly for $t\in[2,5/2]$.

Indeed every integer combination is a Laurent polynomial with no constant term, either identically zero for every $t$ or nonconstant for all such $t$, by separation of positive and negative powers. For a nonconstant combination its exponential integral tends to zero uniformly. Otherwise take a subsequence with $t$ converging, omit arbitrarily short neighborhoods of the finitely many zeros of the limiting derivative and integrate by parts on the remaining intervals, where the derivatives are bounded away from zero and the second derivatives bounded. Thus by trigonometric approximation the torus averages converge on continuous functions to Haar averages on the fixed subgroup determined by the identically zero combinations. Equivalently this subgroup is the closed group generated by all real multiples of the vectors $W_{h,t}(z)$ for fixed $t$ and $z$ ranging over the parent. Its annihilator is independent of the parent and $t$. Two independent Haar points on this group lie in the same grid cube of side $1/\lceil4/\alpha_h\rceil$ with probability at least $2c_h$ by Cauchy–Schwarz. Their difference is Haar. A continuous cutoff between the balls of radii $\alpha_h/4$ and $\alpha_h/2$ proves the bound.

Start the subdivision of $[7/5,3/2]$ with $r_0=1/10$. Choose the frequency in each row sufficiently large for all intervals of the preceding finite grid. Subdivide into a finer uniform grid of mesh $r_h<2^{-h}$ dividing $r_{h-1}$ so that $\lambda W_{h,t}$ oscillates by at most $\alpha_h/2$ in each coordinate on each child, uniformly in $t$. Put $C_h=\prod_{l\le h}c_l^{-1}$. Also require
$$
 3 C_{h+1} r\le\min\{g(r),r^{1-1/(h+1)}\}
 \qquad (0<r\le r_h).
$$
The order of choices is important. At the last frequency of a request, first shrink the children of $H$ and choose the next request's centres, $n$ and $\delta$. This determines $c_{h+1}$ before $r_h$ is selected. At interior rows the bound for the next row already follows from the list sizes. The next frequency is chosen only after this subdivision.

For any fixed $t$ keep the closed children meeting the stricter good set in each retained parent. They have total relative length at least $c_h$ and satisfy the full inequalities throughout. Split mass equally between these children. A path through a level $h$ interval has cylinder mass at most $C_h r_h/r_0$. Pushing the path probability to the nested intersection, an interval of length $r_{h+1}\le r\le r_h$ has mass at most $3 C_{h+1}r/r_0$ by counting grid cells, including endpoints. The support consists of $z$ with $z,t/z\in P$. The mass estimate proves both dimension one and positive $g$-measure by summing over interval covers. Rational rescaling of the resulting interval of products proves $G\cdot G=\mathbb R$.

For each prescribed sequence, tail and $j$ select one request so that the sum of its costs over all triples is below $\eta$. Take a compact subset of the complement of the deletions of measure greater than $1-\eta$. The single-request conclusion applied to every tail proves assertion 1. $\square$

## Consequence for arbitrary patterns

For each member $A$ of any prescribed countable family of bounded infinite patterns take a sequence $u_i=a_i-a_*$ with $a_i\in A$ converging to $a_*$ and $a_i\ne a_*$. The theorem applies simultaneously. If a copy $x+tA$ were contained in $E$ at a nonzero $t\in G$, take $j$ large enough that $t\in G_j$ and $|t|\ge1/j$. Its limit $x+t a_*$ belongs to $E$, contradicting assertion 1. More generally one may replace $t$ independently at every displacement by an allowed value from the same compact set.

For a general nonzero $t$, writing $t=b c$ with $b,c\in G$ supplies two separately admissible multipliers. The construction of (1) controls linear combinations of functions of one generator at a time. A product of two independently chosen generators has no such estimate here. In particular the interval of products in assertion 2 cannot be substituted for $P$ in assertion 1 by this argument.
