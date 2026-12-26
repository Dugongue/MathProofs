# A sharp three-term threshold for the topology of planar discrepancy

For a finite real matrix $M$ put
$$
D_M(u)=\max_i\left|\sum_j M_{ij}u_j\right|,\qquad u_j\in S^1\subset\mathbb C .
$$
Write $Y_M(r)$ for the space $D_M\le r$ modulo simultaneous rotations and $X_M=Y_M(\min D_M)$. We use at least one column and fix one unit at $1$ to remove rotations. Conjugation acts by reflection. Its fixed configurations are precisely the sign vectors in these coordinates. Width is the maximum number of nonzeros per row.

For a space $Z$ with free involution, let $t$ be the first Stiefel–Whitney class of its double cover, in mod-two cohomology of the quotient. The height is the largest $k$ with $t^k\ne0$. It is monotone under equivariant maps and bounds below the least $k$ admitting an equivariant map to the antipodal sphere $S^k$.

**Theorem 1.**

* At width at most two, every nonempty free sublevel space $Y_M(r)$ maps equivariantly to the two-point antipodal space. In particular its height is zero.
* At width three, for arbitrarily large $N$ there are nonnegative rational matrices on $N$ unit columns with bounded column supports and $O(N)$ rows for which $X_M$ is connected, free and has height at least $cN$ for some absolute $c>0$.
* There is also a uniform version at width three with one fixed finite set of coefficients. With the same size and support bounds there is a connected invariant subset of $X_M$ of height at least $cN$ that survives a fixed slack interval and small row perturbations. More precisely for some absolute $\eta>0$, whenever $\max_i\sum_j|M'_{ij}-M_{ij}|\le\rho\le\eta/4$ and $2\rho\le s\le\eta$, this subset lies in $Y_{M'}(\min D_{M'}+s)$ and the latter is free. No connectedness of this whole sublevel is required.

The proof transfers a mod-two compatibility condition for colored complexes into topology of three-term rows, with at most one degree of uncertainty. A path of phases for an entire color is needed. Independent variation of one phase per vertex would allow unwanted coincidences when a row uses two colors.

## 1. Two terms

If some pair of columns is forced to avoid both ratios $1$ and $-1$, the sign of the imaginary part of their ratio gives the map. Otherwise each pair either allows both sign ratios or requires one parity $s_{ab}\in\{\pm1\}$ on sign configurations. In the latter case the actual configurations avoid ratio $-s_{ab}$ by the definition of the constraint. Singleton bounds are automatic by nonemptiness. Freeness means no sign vector meets all the parities. Thus there is a cycle with product of required parities $-1$, since otherwise assigning signs along a spanning forest suffices. Sum the principal arguments of $s_{ab}u_a/u_b$ along this cycle. This is continuous, odd under conjugation and an odd multiple of $\pi$. Its sign works.

## 2. Colored faces

Let $K$ be a finite flag complex properly colored by $m$ colors with every color used, and assume no face uses all colors. A flag complex has a face on every clique. For a color set $S$ let $A_S$ be the faces with color set exactly $S$, including the empty face. Use **weights modulo two** $\lambda_S(a)$ on $a\in A_S$ for $|S|\le d$, with
$$
\lambda_\varnothing=1,\qquad
\lambda_S(a)=\sum_{b\in A_{S\cup\{j\}},\ b|_S=a}\lambda_{S\cup\{j\}}(b)
\qquad (j\notin S,\ |S|<d).
\tag{1}
$$
Here $b|_S$ means the subface on the specified colors. Write $D$ for the maximum such $d$. It lies between one and $m-1$. In chain language (1) asks for a section of the coloring map on augmented simplicial chains through dimension $d-1$, supported on the indicated colors.

**Theorem 2.** There is a width-three nonnegative rational matrix with unit columns of bounded support such that $X_M$ is connected and free and
$$
D\le \operatorname{height} X_M\le D+1 .
$$
The numbers of rows and columns are at most a constant times the number of vertices plus the number of missing edges between distinct colors.

### A space of colored paths

For every color take a graph consisting of two endpoints joined by one interval for each vertex of this color. Parametrize each interval by $[-1,1]$, identifying like endpoints. In the product keep just those cubes whose varying intervals are indexed by faces of $K$. Denote the resulting space by $P$. Reflection negates every parameter. Every cube retains a fixed endpoint coordinate, since no full-color face exists, so the action is free. The space is connected since every color occurs and every point joins a product vertex.

We recall the chain argument giving height at least $D$ for $P$. In an ordinary $m$-cube with central inversion $\tau$, take a mod-two chain $h_k$ containing exactly one face with each set of $k$ varying axes and with $\partial h_k=(1+\tau)h_{k-1}$ for $k\ge1$. Build them from the point by replacing each $h_k$ when adding an axis by
$$
h_k\times\{1\}+\tau h_{k-1}\times[-1,1],
$$
with missing terms zero. Directly taking boundaries verifies the recursion. Lift each face with varying set $S$ to the sum of corresponding cubes in $P$ with the same fixed endpoints, weighted by $\lambda_S$. This commutes with inversion and, by (1), with boundary through dimension $D$. Projecting the lifted $h_k$ to the quotient gives cycles. The connecting map for transfer followed by projection in the short exact sequence of mod-two chains of a double cover sends each such cycle class to the preceding one. It equals cap product with $t$. Indeed on a triangulation lift each simplex by a chosen lift of its first vertex. The only boundary mismatches arise on deleting the first vertex, with coefficient the covering cocycle on the first edge. This computes the connecting map and subdivision commutes with transfer. The projected zero-chain has augmentation one. Thus $t^D\ne0$.

## 3. Turning a color into phases

Use logical units with one reference $e$ fixed at $1$. A test on two or three signed units requires that they are **not all equal**. Later these strict tests will be given closed margins by taking the norm of the sum.

For every color take a rooted binary tree with leaves the vertices of that color. Each internal node has two children. Use one unit per node and one additional unit $A$ for that color, called its reference. The following tests specify a space $U$ of phases.

1. Require the root and $A$ each to avoid $-e$, using two-term tests.
2. For every node $B$ with children $L,R$ require the four tests on triples
$$
(L,R,e),\quad(L,-B,e),\quad(R,-B,e),\quad(L,R,-B).
$$
3. For every pair of nonadjacent leaves $V,W$ of different colors, in either chosen order, use the triple $(A,V,W)$ with $A$ the reference of the first color.

For signs, positive at a node means selected. The tests say exactly that the root is selected and a selected parent has exactly one selected child while an unselected parent has none. The last rule excludes a missing edge between selected leaves. A sign solution would therefore give a full-color face, impossible. The involution on $U$ is free.

There is an equivariant map $P\to U$. Within each color choose **distinct** angles $0<\alpha_j<\pi/2$ for its nodes and reference, with the reference angle smallest. For an interval labelled by a leaf, give sign $\sigma_j=1$ to the nodes on the corresponding root path and to $A$, and $-1$ to all others. For parameter $s\in[-1,1]$ use
$$
z_j(s)=\sigma_j\exp(i b_js),\qquad
b_j=\begin{cases}\alpha_j&\sigma_j=1,\\
\alpha_j-\pi&\sigma_j=-1.
\end{cases}
$$
At the endpoints every coordinate has the same value for every interval of that color, namely $\exp(\pm i\alpha_j)$. This gives a continuous equivariant map into the ambient torus.

At zero parameter the internal sign rules hold. At nonzero parameter no node is real, and three distinct signed nodes of this color cannot all coincide. Their three distinct numbers $b_js$ lie in an interval of length strictly less than $2\pi$, so cannot all be congruent modulo $\pi$. This handles the first two rules. For the third, $A$ and $V$ can coincide only at parameter zero with $V$ selected. Indeed for positive $V$ the two slopes differ, while for negative $V$ their difference is $\pi+\alpha_A-\alpha_V\in(0,\pi)$. At a coincidence both equal $1$, and $W=1$ would require zero parameter with $W$ also selected. This is forbidden by the definition of $P$. Thus the map lands in $U$.

## 4. No more than one degree is lost

For a logical unit $z$ write $x_z\in H^1(U/(\mathbb Z/2);\mathbb F_2)$ for the class of the cut $z=1$. This is the part of the Euler class of the imaginary section of the covering line supported where the real part is positive. Equivalently pull the relative class of the positive cut back along $z$. Thus $x_e=t$, $x_{-z}=t+x_z$, and disjointness gives $x_z^2=t x_z$. For clarity, for $e$ the entire zero locus is on the positive side and its class is the Euler class. Roots and references also have class $t$ since they avoid $-1$.

The coincidence class for two signed units $z,w$ is
$$
x_{z/w}=x_z+x_w+t.
$$
One way to see the formula is to test on every loop of the quotient, lifting it to a path upstairs. Along an ordinary closed lift the positive cut evaluates as the winding number mod two. Along a lift ending at the conjugate of its starting point, choose a continuous argument $\theta$ of the unit. The integer $(\theta(0)+\theta(1))/(2\pi)$ measures the negative cut modulo two. Indeed after transverse perturbation avoiding real endpoints, count the crossings of odd multiples of $\pi$, or take the difference of the endpoint floors of $(\theta+\pi)/(2\pi)$. Such a perturbation is made on the circle path respecting the endpoint identification, which leaves the pulled-back class unchanged. These negative-cut counts are additive modulo two under division. Since the sum of the two cuts is $t$, the formula follows.

If $(z,w,v)$ are not all equal, the coincidence classes for $z=w$ and $z=v$ have zero product by disjoint supports. In particular if one unit is $e$ the product of the positive cuts of the other two vanishes. The same algebra applies when the third unit has class $t$. Hence for the internal tests
$$
x_L x_R=0,\qquad x_L(x_B+t)=x_R(x_B+t)=0,
$$
$$
0=(x_L+x_R+t)(x_L+x_B)=t(x_L+x_R+x_B).
$$
Sum the last relation over the tree, or use the root directly for a one-leaf tree. In each color $j$,
$$
t\sum_{V\text{ of color }j}x_V=t^2 .
$$
A missing cross-color edge has $x_Vx_W=0$ by the same coincidence calculation with $A$ of class $t$.

Now if $t^{d+1}\ne0$ on the quotient of $U$, choose a degree-$(d+1)$ linear functional taking this power to one. For a face $a$ of color set $S$, $|S|\le d$, evaluate it on
$$
t^{d+1-|S|}\prod_{V\in a}x_V .
$$
The resulting numbers satisfy (1). One spare factor of $t$ suffices for every sum, and every nonface on distinct colors contains a missing pair. Hence $d\le D$. The argument includes $d=m$, which is impossible, and proves the upper bound.

## 5. From strict to closed tests

Write $f$ for the maximum, over the tests, of the norm of the mean of their signed units. Thus $U=\{f<1\}$. It is path connected. The two-term tests restrict roots and references to punctured circles. In the resulting connected product all triple coincidences are smooth submanifolds of codimension two or empty, since the three logical units are distinct and at most one is $e$. Paths can avoid this finite union by transversality.

Choose a rational $r$ sufficiently close to one from below and greater than $1/2$. The closed set $f\le r$ contains the image of $P$ by compactness. It is also connected for all sufficiently large such $r$. Indeed by [Hardt's semialgebraic triviality theorem](https://doi.org/10.2307/2374240), $f$ is a trivial family over an interval $(a,1)$ with $a<r$. Retract $U$ onto $f\le r$ by clipping the interval coordinate at $r$ in this product and fixing $f\le r$. Equivariance of this retraction is unnecessary. The equivariant maps from $P$ and into $U$ give both height bounds on the closed set.

Make one row per test, dividing the signed sum by the arity times $r$, and include a singleton of weight one. The minimum is one. To realize these rows with nonnegative rational unit columns, use two physical copies per occurrence of a logical unit. The test $|2u+v|\le1$ forces $u=-v$. Use it on the two copies and between the positive copy and the next negative copy in a list of occurrences of each unit. Select positive coefficients on the appropriate copies in each original row. The copies are uniquely forced and the logical and physical spaces at bound one are equivariantly homeomorphic. Each column now occurs at most three times with entries at most two. Write its deficit in squared norm from $16$ as a sum of four rational squares using the four-square theorem after clearing denominators. For each term $h^2$ add sixteen singleton rows on this column of weight $|h|/4$, omitting zeros. These weights are at most one. Divide the entire matrix by four. This gives the stated normalization, linear size and support bounds, with minimum $1/4$. This completes Theorem 2.

## 6. Linear height

For completeness we construct the colored graphs needed for the linear assertion. Use a bipartite cubic multigraph with parts of size $n$, in which deletion of at most $d=\lfloor n/100\rfloor$ edges always leaves a component of size greater than $n$.

Such a graph exists for all large $n$. Take three independent uniform perfect matchings. If a cut of size between $n/2$ and $n$ in vertices has at most $d$ crossing edges, its two side counts within the chosen set, $a,b$, differ by at most $d$. Each matching sends its $a$ vertices to within $d$ changes of its $b$ vertices on the other side. For fixed $a,b$, putting $H=\sum_{i\le d}\binom ni$, the union bound is at most
$$
\binom na\binom nb\left(H/\binom na\right)^3\le H^4/\binom na .
$$
Indeed every $b$-set is within $d$ changes of an $a$-set. We have $a,n-a\ge n/5$, so $\binom na\ge2^{0.6n}$ eventually by Stirling, while $H\le(1.01)^n100^d<2^{0.1n}$. Summing over sizes leaves positive probability of no such cut. If no large component survived, a union of components would have between $n/2$ and $n$ vertices, by taking a single such component or accumulating smaller ones.

Orient edges and prescribe outgoing minus incoming flow in $\mathbb Z/3$ at each vertex. Take charges zero except one unit at a vertex of the original large component. The system is inconsistent by summation. Use **one color per vertex** of this graph. The nine vertices of that color are the triples of incident values meeting the charge. Join two vertices of different colors if they agree on all shared edge values. Take the flag complex. There is no full-color face, and only $O(n)$ cross-color pairs are missing.

For $|S|\le\lfloor d/3\rfloor$ delete all edges incident with the colors in $S$. Choose a vertex in the remaining large component. Subtract one from the charge at this vertex and count modulo two **all** flows meeting the modified charges on the original graph, grouped by restriction to $S$. The modified vertex is outside $S$, so these give faces. The count is odd as the solution set is a nonempty affine space over the three-element field. Indeed each original component has total modified charge zero, and one can route its charges along a spanning tree. Moving the modified vertex along any surviving path translates flows bijectively without changing the values seen on $S$. For nested color sets the large component after more deletions lies in the previous one, so the same vertex may be used. This proves (1) and gives $D\ge \lfloor d/3\rfloor$. Theorem 2 now gives the connected examples of Theorem 1.

## 7. Uniform persistence

Use identical trees, angles and choices of node numbering for every color in the preceding family. On the image of $P$, all internal tests have finitely many possible one-parameter descriptions. Each cross-color test has finitely many two-parameter descriptions on compact squares for allowed pairs of intervals, or on the boundary when only endpoints are possible on at least one side. None reaches norm of the mean one by Section 3. Consequently a single rational $r<1$, greater than $1/2$, suffices to keep this connected image for all sizes. The physical conversion now has just finitely many column deficits and can use a fixed finite coefficient set.

The image, with forced copies, is a connected invariant subset of $X_M$ with height at least $D$. Any sign configuration either violates a copy test or corresponds to logical signs violating some test. In the first case it costs at least $3/4$ and in the second at least $1/(4r)$. Both exceed the minimum $1/4$ by an absolute positive gap $g$. A perturbation as in Theorem 1 changes every cost and the minimum by at most $\rho$. Thus the indicated subset survives at slack $2\rho$, and a reflection-fixed point would require slack at least $g-2\rho$. Taking $\eta=g/3$ proves the uniform assertion. $\square$

The use of compatible mod-two weights and movable charges develops the method of *The cohomology of sign cuts and a linear index at row width four*. Graph equations in a different characteristic are classical in the [work of Buss, Grigoriev, Impagliazzo and Pitassi](https://www.sciencedirect.com/science/article/pii/S0022000000917264). Here the same compatibility is detected by ternary coincidences on a torus, with an upper bound obtained from the color relations in its quotient cohomology.
