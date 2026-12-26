# All countable diagrams of compact spaces in a single planar discrepancy problem

Let $B=\{0,1\}^*$ be the rooted binary tree, with children $c0,c1$ of $c$, and take $\mathbb N$ to start at zero. Use sites

$$
(c,n,j)\in B\times\mathbb N^2.
$$

Consider a matrix $M$ with a fixed finite set of columns at each site. Colour columns by unit vectors in $\mathbb R^q$ and put

$$
D_M(u)=\sup_i\left\|\sum_k M_{ik}u_k\right\|_2.
$$

Use the product topology and divide by the simultaneous action of $O(q)$. For a word $w$ let $S_w$ replace all columns at $(c,n,j)$ by the corresponding ones at $(wc,n,j)$. Thus $S_{wv}=S_v S_w$. A pin prescribes the inner product of two fixed columns at the origin.

**Theorem.** There are a single matrix $M$, a positive integer $C$, one pin location and fixed binary words $w_l$ for $l\in\mathbb N$, of length $O(\log(l+2))$, with the following properties.

* All entries are zero or $1/C$. Each column has exactly $C^2$ nonzero entries. Rows have bounded support and use only columns within one step of their site. There are finitely many local templates.
* The minimum of $D_M$ in every dimension $q\ge 2$ is $1/C$. Both subtree restrictions $S_0,S_1$ preserve the minimum space. Write $P_q(t)$ for the part of this space, modulo $O(q)$, where the pin equals $t$.
* Given **any countable diagram of compact metrizable spaces and continuous maps**, number the objects $X_i$ and arrows $f_l$ separately by distinct nonnegative integers. There are distinct pin values $t_i$ and homeomorphisms $E_i:X_i\to P_2(t_i)$ such that for each arrow $f_l:X_i\to X_k$,

$$
S_{w_l}E_i=E_k f_l .
$$

Empty spaces are allowed. All values $t_i$ are obtained by a fixed formula from $i$ and one common real number.

* After appending a zero coordinate, the $E_i$ extend to **embeddings of the cones** $C X_i\to P_3(t_i)$ intertwining the very same words with the cone maps $C f_l$. Here $CX=(X\times[0,1])/(X\times\{0\})$ with base at one, and $C\varnothing=\varnothing$.

A countable family of maps with specified sources and targets suffices. Every equation between composites then holds exactly on the indicated spaces. The cone assertion gives simultaneous nullhomotopies compatible with all arrows, without asserting a description of the whole rank-three space. The real number may encode infinitely much information.

**Corollary.** In the same matrix, any countable family of closed relations on countable products of compact metrizable spaces can be realized simultaneously. Take the relations themselves as additional objects and include their coordinate projections as arrows. The joint images of the resulting words are exactly the prescribed relations, under the object identifications. In particular arbitrary closed binary correspondences are included.

The main issues are to preserve all noninvertible maps under restriction, to get the entire pinned spaces for each object, and to retain a single nonzero matrix entry. We give the construction.

## 1. A binary tree carrying all maps

Use $Q=[1/4,3/4]^{\mathbb N}$. A tree is a member of $Q^B$ and $S_w$ on trees denotes the same subtree operation. We first construct a closed subtree-invariant set $X\subset Q^B$. The zeroth coordinate of a node label will be $1/4+m/2$ where its mark $m$ is zero or $2^{-i}$ for some $i\ge 0$.

Form the disjoint union of all $X_i$ with one added point $\infty$, giving neighborhoods of $\infty$ a basis consisting of that point and all but finitely many whole summands. This compact metrizable space $Y$ has clopen summands. For example, embed each $X_i$ in a countable cube using bounded distances to a countable dense set. Multiply its coordinates by $2^{-i}$, append the coordinate $2^{-i}$, and use the all-zero point for $\infty$. Each arrow extends to a continuous self-map $F_l$ of $Y$ by the identity off its source.

Choose the prefix-free words $w_l$ by taking the binary expansion of $l+1$ of length $a$, preceded by $a$ ones and a zero. Use identity maps for unused indices. Read a binary path from a state $y\in Y$ by accumulating letters. Whenever a complete word $w_l$ has been read, update $y$ to $F_l(y)$ and clear the accumulated word. An incomplete word is retained, even if no extension can complete it.

Define $T(y)\in Q^B$ as follows. At every node where the accumulated word is empty, including the root, record an embedding of the current state into $Q$ with zeroth coordinate $1/4+m/2$, where $m=2^{-i}$ on $X_i$ and $m=0$ at $\infty$. At other nodes use a constant label of mark zero. This defines a continuous map since each node uses finitely many continuous operations, and

$$
S_{w_l} T(y)=T(F_l(y)).
$$

Take $X$ to be the closure of all subtrees of these trees. It is subtree-invariant. Its part of root mark $2^{-i}$ is exactly $T(X_i)$. Indeed that mark is isolated among allowed marks, and subtrees with that mark are complete restarts in $X_i$. Their set is compact. The root label gives the inverse identification. Moreover **the entire field of marks** of $T(y)$ is independent of $y$ within each $X_i$, since the new summand under each $F_l$ is determined by the old one. This last fact will give the cone extensions.

## 2. A local presentation with one real parameter

We describe one fixed list of rational polynomial equations and weak inequalities on scalar variables in $[0,1]$. Use the same list on the tree at each node, with boundary rules at $n=0$ and $j=0$. Only the site and its positive neighbors are needed. Varying a single value will select the desired closed set and object.

At each $c$, store $x(c,n)\in[1/4,3/4]$ at $(c,n,j)$, constant in $j$. At $(c,0,j)$ use a bit $\beta_j$ and a scalar $m_j$ depending on $c$, satisfying

$$
2m_j=2\beta_j+m_{j+1},\qquad x(c,0)=1/4+m_0/2 .
$$

The second equation is imposed at $j=0$. A one forces $m_j=1$ and a zero tail thereafter. With no ones, boundedness forces all $m_j=0$. Thus $m_0$ is precisely an allowed mark and determines the whole sequence uniquely.

For a fixed finite list of $D$ instructions, store at level $j$ a symbol $d_j\in\{0,\ldots,D-1\}$ represented by $d_j/D$, and $z_j\in[0,1]$, constant over $c,n$. Require

$$
2D z_j=2d_j+z_{j+1}.
$$

Equality across the tree edges and $n$ steps enforces the indicated constancy. The string gives unique values by a convergent series. Conversely $z_0$ determines the string, since the intervals $[2d,2d+1]/(2D)$ are disjoint. At each $(c,0,0)$ impose

$$
v=m_0(1+z_0/2)/2 .
$$

For positive marks, $v$ lies in the disjoint intervals $2^{-i}[1/2,3/4]$. Thus fixing $v$ at the root to $2^{-i}(1+\theta/2)/2$ forces both the root mark $2^{-i}$ and $z_0=\theta$.

Here are the instructions. A second field $y$ on all sites starts at $y=x$ for $j=0$. At $n=0$ use two more registers $b,r$ initialized at zero and one respectively. Each instruction updates level $j$ to $j+1$, copying everything among $y,b,r$ it does not update.

1. Reset $y$ from $x$, or replace it simultaneously by the value at a chosen child $c0,c1$ or at $n+1$, at the old level.
2. Clear $b$, or replace it by $b/2$ or $(1+b)/2$.
3. Multiply $r$ by $\max(0,y-b)$ or $\max(0,b-y)$ at the register site.
4. Require $r=0$ and reset it to one.
5. Do nothing.

Treat distinct alternatives as separate symbols. These are finite polynomial tests. A finite alphabet is imposed by a product of linear factors, and interpolation gives symbol indicators to multiply into conditional tests. For $a\in[-1,1]$ the positive part $u$ is imposed by $u\ge 0$, $u\ge a$, $u(u-a)=0$. Define both positive parts at every register step to avoid unused choices.

For the chosen closed set $X$, list basic open cylinders whose union is its complement in $Q^B$. Use finite conjunctions of strict upper and lower bounds at dyadic thresholds inside $(0,1)$. At every node $c$ one can read $x(cw,n)$ into the register site's $y$ by a reset, $n$ shifts in the numerical coordinate and child shifts in reverse letter order. Indeed two successive pulls from children $s,t$ give the original value at $cts$. Reversed binary digits after a clear set $b$ to any required dyadic threshold. For a cylinder multiply $r$ by the corresponding positive part for each bound and then apply instruction 4. The product is positive exactly on that cylinder. An empty conjunction is also tested correctly.

Concatenate the finite tests, appending idle instructions if the list is finite. With $\theta=z_0$ of this string, the tests at the root force membership in $X$, and the tests elsewhere hold by subtree invariance. All auxiliary fields are uniquely determined by the given tree and string. Thus at the indicated root value of $v$ the assignments correspond homeomorphically to $T(X_i)$. The projection is a continuous bijection from a compact space onto a Hausdorff space. Restriction to subtrees commutes with the unique extensions, since all rules look down the tree. Variables used only on specified boundaries are omitted elsewhere or set to zero.

## 3. Planar arithmetic using integer equations

We use only signed integer equations on unit vectors and pair tests $\|u\pm v\|\le1$. A rational linear expression required to be unit is identified with a fresh unit variable by clearing denominators. For each perpendicularity $u\perp v$ impose $3u+4v=5w$ with a new unit $w$. Squaring proves equivalence. Start with an orthonormal frame $e,f$.

### Caps and inversion

For a specified unit direction in frame coordinates one can impose two pair tests accepting every unit vector of distance at most $1/128$ from it and excluding every vector farther than $1/64$. In the plane a test against a unit center with the minus sign gives an arc of angular radius $\pi/3$. Put the two centers at angles $\pm(\pi/3-3/256)$ relative to the direction. Their arcs intersect in the arc of angular radius $3/256$, strictly between the required two chord radii after conversion by $s\mapsto 2\sin(s/2)$. Approximate the centers sufficiently closely by rational points of the unit circle, available by rational parametrization, retaining the strict margins. Each center is fixed by an integer equation in $e,f$.

Use constants

$$
d=3/4,\quad r=1/2,\quad k=d^2-r^2=5/16,\quad \delta=1/4096 .
$$

For points $P,Q$ given by rational vector expressions, require $dA,dB$ with unit $A,B$ each to have distance $r$ from both points. These are unit requirements after division by $r$. When $A\ne B$ and $P\ne Q$, the perpendicular bisector of $dA,dB$ contains $0,P,Q$. The two signed coordinates of $P,Q$ on this line are roots of the squared-distance equation to $dA$ with radius $r$. Their product is $k$, so $Q=kP/\|P\|^2$.

Put $P=(u+v')/2$ with unit endpoints capped around $e/2\pm\sqrt3 f/2$, respectively. Thus $\|P-e/2\|\le1/64$. Apply the inversion to

$$
P'=P-e/2+f/2,\qquad Q'=k(f+w)
$$

with a new unit $w$. Require $\|A-e\|,\|B+e\|\le1$. This separates $A,B$, while $\|P'-kf\|<k=\|Q'-kf\|$ separates $P',Q'$. The circle identity $\|Q'\|^2=2k Q'\cdot f$ forces $P'\cdot f=1/2$. Hence $P=p e$.

Apply a fresh inversion to $P$ and $Q=(u'+v'')/2$, its endpoints capped around $5e/8\pm\sqrt{39}f/8$, respectively. Use $\|A-f\|,\|B+f\|\le1$. The midpoint balls are disjoint, so $Q=(k/p)e$.

Write $S(x)=(P-e/2)/\delta=xe$. This raw representation is unique whenever it exists, and exists at least for $|x|\le 2$. To check the endpoints, $|p-1/2|\le 2\delta$ in this range and $|k/p-5/8|\le 4\delta$ by the reciprocal formula. Both endpoint pairs are forced by unit lengths and the prescribed signs of their transverse components. They pass the caps since the derivative norm of $p\mapsto (p,\pm\sqrt{1-p^2})$ is below two on $[0,3/4]$.

For completeness, at either inversion the input length $s$ is in $[31/64,33/64]$. The projection of $dA,dB$ along the input must have length $(s+k/s)/2\le (33/64+20/31)/2<3/5$. The two opposite transverse offsets on the circle of radius $d$ give the required distances by the product identity. After dividing by $d$ their transverse magnitudes exceed $3/5$. In the first inversion the input direction has absolute $e$ component at most $1/31$ and $f$ component at least $31/33$. Thus the positive transverse choice toward $e$ has $e$ component at least $(3/5)(31/33)-1/31>1/2$, and the other at most $-1/2$. In the second inversion the signs follow directly. This proves uniqueness, including $w$ in the first inversion, and continuity of the chosen vectors.

### Bounded operations

The test $\|u-e\|\le1$ on the first endpoint of a raw scalar means $x\ge 0$ since $u\cdot e=p$. To represent $x\in[-1,1]$ also represent the two raw scalars $1+x$ and $1-x$ by linear equations and require both to be nonnegative. The preceding range check guarantees existence. Further restrict to $[0,1]$ by the sign test when desired.

Use the expressions $S$ for linear equations. For $y=x^2$ introduce $-x$ and $z=-2\delta y$ linearly and impose

$$
Q(z)=(Q(x)+Q(-x))/2.
$$

The right hand side is $ke/(1/2-2\delta^2 x^2)$, so this imposes exactly the square. Products are differences of the squares of the half-sum and half-difference. For each fixed rational polynomial clear denominators, repeat signed monomials according to multiplicity, pad with zeros to a power of two and average in pairs. This represents its value up to a positive scale, even for unconstrained inputs in the cube. All arithmetic is continuous and uniquely determined.

### Releasing the comparisons by one extra dimension

Give each site a scalar $h\in[0,1]$ and multiply each final polynomial value by $h$ before testing equality to zero or nonnegativity. In addition to the representation on $e$, give $h$ copies on $f$ and $g=(3e+4f)/5$, using frames $(f,-e)$ and $(g,(-4e+3f)/5)$. Set the sum of three times the first scalar vector and four times the second equal to five times the third. This forces the same coefficient on all three axes. The additional frame vectors are fixed by linear equations. Require a unit vector $p_*$ with

$$
p_*\perp f,\qquad \|p_*-e\|\le1,\qquad \|p_*-e+S_f(h)\|=1,
$$

where $S_f(h)=hf$ uses the second representation. In the plane $p_*=e$, so $h=1$. With a third unit direction $a$ perpendicular to the frame we may instead take any $0\le h\le1$ and

$$
p_*=\lambda e+\sqrt{1-\lambda^2}\,a,\qquad \lambda=(1+h^2)/2.
$$

The last norm is one because $\|p_*-e\|^2=1-h^2$. All scalar vectors continue to use the original plane.

Use identical frames at neighboring sites by unconditional equalities, imposed from each site to its children and positive numerical neighbors. A test at a site can take local copies of neighboring inputs, imposing unconditional equality of their scalar vectors. Include one additional base scalar $\alpha\in[0,1]$ at each site, with the polynomial equation $\alpha=1$ subject to the same multiplier $h$. Here and below a base scalar means an original field variable of Section 2, including any positive parts, or this extra scalar. Their range $[0,1]$ is unconditional. All other field rules, including smaller range requirements, are polynomial tests subject to the multiplier.

## 4. A single incidence matrix

At a site include a triangle of logical unit variables $T_1=e,T_2,T_3$ with all pair tests $\|T_i+T_j\|\le1$ for different indices and $\|T_2-f\|\le1$. The three pairwise dot products are at most $-1/2$. Nonnegativity of the squared sum forces equality throughout and zero sum. Thus in the plane $T_2=-e/2+\sqrt3 f/2$ is selected uniquely.

All logical tests have bounded integer multiplicities because only finitely many templates were used. We now implement them by positive incidence rows with bound one. Use a physical triple $A_1,A_2,A_3$ per site with the same three pair rows, hence zero sum. A sum $L$ of distinct physical columns outside the triple can be set to zero by requiring $\|A_i+L\|\le1$ for $i=1,2,3$. Indeed the sum of the three squares is $3+3\|L\|^2$.

Give each logical vector a positive and a negative master column at its own site. Set their sum to zero by this rule. For each occurrence in a test, counting repetitions separately, create a fresh column at the site of the test. Set its sum with the opposite master at the logical vector's site to zero using the triple of the test site. Read the signed term from that fresh column. Thus each pair test is one row and each equation is three rows. Every neighbor input uses only a direct neighbor master. Finally add pair rows between the physical triple and the positive masters for the $T_i$ of unlike labels at the same site. This identifies corresponding labels since the dot products of each $A_i$ with the other two logical vectors are at most $-1/2$ and the three logical vectors sum to zero.

All columns are now uniquely prescribed by the logical data in the plane. There are finitely many site types depending on the numerical boundaries, with the same rules at every tree node. Add any missing column slots to make the set of columns uniform across types, setting each such column equal to the local $e$ by the same sum rule with its negative master. Supports are bounded since the graph of sites has bounded degree and each site has finitely many tests from a fixed list. Choose $C$ with $C^2$ larger than the maximum column count. Add private singleton rows to bring every count to $C^2$ and divide by $C$. Variation in singleton counts at boundaries, including the tree root, has no effect on the constraints. This proves the matrix bounds. The lower bound $1/C$ holds by the singletons.

Every nonsingleton test goes only to descendants in the tree coordinate or stays at the current node. Thus both subtree restrictions preserve solutions in every rank. In the plane fixing the common frame identifies the solution space homeomorphically with the scalar assignment space. All auxiliary operations are unique and continuous, and the scalar inputs are recovered from dot products. The pin uses the positive masters of $e$ and the first endpoint of $v$ at the origin. Its value for object $i$ is

$$
t_i=1/2+\delta\,2^{-i}(1+\theta/2)/2 .
$$

The construction of Sections 1 and 2 proves that $P_2(t_i)$ is exactly the desired copy of $X_i$ and that every arrow is realized by its word. Nonempty diagrams such as one singleton show that the unpinned minimum is attained in dimension two and hence in every larger dimension.

## 5. Cones with all maps preserved

Fix the standard frame and extra direction. Write $s\in[0,1]$ for the cone coordinate, starting at the base $s=1$. On the diagram just constructed take the following assignments at every site.

* For $1/2\le s\le1$ keep all base scalars unchanged and set $h=2s-1$.
* For $0\le s\le1/2$ set $h=0$, keep every $v$ fixed, and multiply every other base scalar by $2s$.

At each stage take $p_*$ as above, recompute all arithmetic and copies by their formulas, and use the original planar triangle and its prescribed physical copies. In the first stage the tests remain true by nonnegative scaling. In the second stage every final comparison is zero against zero. All unconditional ranges and copy requirements hold. The pin stays fixed. At $s=0$ the only retained base data are the values $v$, which are independent of the point in $X_i$ by the full mark-field property and the common string. This gives a continuous map on the cone.

One recovers $s$ from $h$ and the additional scalar $\alpha$, since $2s=h+\alpha$. For $s>0$ all original base scalars can then be recovered, including the original tree. This proves injectivity in the quotient, since the readouts are orthogonally invariant. Compactness and the Hausdorff property give embeddings. The construction commutes with taking subtrees at every stage, proving the cone assertion.

## Related work

The two-generator phenomenon for arbitrary transformations goes back to Sierpiński and Banach. See [Countable versus uncountable ranks in infinite semigroups of transformations and relations](https://www.cambridge.org/core/journals/proceedings-of-the-edinburgh-mathematical-society/article/countable-versus-uncountable-ranks-in-infinite-semigroups-of-transformations-and-relations/FD52B0C08506F91AD2747E37AA789A34). For binary subtree dynamics see Aubrun and Béal, [Tree-shifts of finite type](https://perso.lisn.upsaclay.fr/aubrun/articles/AubrunBeal_TCS.pdf). For planar linkage universality see [King](https://arxiv.org/abs/math/9807023) and [Kapovich and Millson](https://www.sciencedirect.com/science/article/pii/S0040938301000349). Here the scalar alphabet is continuous, only the matrix entries and local templates are finite, and the diagram is selected by real pins. The geometric construction uses two planar inversions, with rationally positioned caps to allow a single incidence value.
