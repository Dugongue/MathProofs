# Uniformly persistent topology in sparse vector discrepancy

For a finite real matrix $A$ and a choice $u$ of unit vectors $u_j\in\mathbb R^q$ on its columns, put

$$
D_A(u)=\max_i\left\|\sum_j A_{ij}u_j\right\|,
\qquad
Y_q(A,t)=\{u:11D_A(u)\le 1+t\}/O(q).
$$

Use the Euclidean norm and quotient by one simultaneous orthogonal map. Equip the quotient with the distance obtained by minimizing $\max_j\|u_j-v_j\|$ over relative orthogonal maps. Appending a zero coordinate induces the rank inclusion. It is an embedding since equality of Gram matrices characterizes these orbits and the spaces are compact Hausdorff.

**Theorem.** There is an absolute $\varepsilon>0$ with the following property for every finite simplicial complex $K$ with at least one vertex. There is a matrix $A$ with entries $0,1/11$, exactly $121$ nonzero entries per column and at most $49$ per row, such that

* The minimum of $D_A$ is $1/11$ in every rank $q\ge 3$, and $Y_3(A,0)$ is homeomorphic to $|K|$.
* For every real $B$ of the same shape with $\xi=11\max_i\sum_j |B_{ij}-A_{ij}|\le\varepsilon/2$, and all $\xi\le t\le\varepsilon-\xi$, the same embedded copy $Y_3(A,0)$ is a retract of $Y_3(B,t)$. A single retraction works throughout, with Lipschitz constant at most $832$ when the target is given the cubical coordinates below.
* The inclusion of this copy into $Y_4(B,t)$ is nullhomotopic, by a single homotopy valid throughout.

In particular, the reduced integral homology of $K$, including any torsion, persists as a compatible direct summand throughout that interval in rank three. It maps to zero on passing to rank four. The assertion concerns that summand, with no classification of other homology at positive slack. The uniformity in $K$ matters even for $B=A$. Small neighborhoods of one fixed compact polyhedron do not by themselves supply a common interval for all complexes.

## A scalar description with a uniform return map

Let $L$ be the barycentric subdivision of $K$ with vertex set $V$. It is flag since pairwise comparable faces form a chain. Our coordinates are

$$
C_L=\{x\in [0,1]^V \mid \max_v x_v=1,\quad x_v x_w=0\ \text{for each nonedge }vw\}.
$$

Use the sup norm on this set. Division by the coordinate sum gives a homeomorphism to $|L|$, inverted by division by the largest coordinate.

Use a binary tree with leaves $x_v$ and one variable for each internal node. All variables lie in $[0,1]$. Impose the following primitive relations.

1. A parent $z$ of $x,y$ satisfies $z=\max(x,y)^2$. The root equals $1$, also in the one-leaf case.
2. Starting at each leaf, form a chain with one new variable for every nonedge incident with that vertex, in any fixed order. Each step $x\to y$ obeys $y^2=x$.
3. For each nonedge take its two assigned chain variables $x,y$ and impose $xy=0$.

Each variable occurs in at most three primitive relations. An exact assignment is determined continuously by its leaves. A root of value one requires a leaf of value one, and the chains preserve vanishing in both directions. Thus the exact assignments correspond precisely to $C_L$.

For any assignment let $\eta$ be the maximum of the absolute errors in these equations **using $\min(x,y)$ at nonedges**. If $\eta\le 1/16$, some leaf is at least $1/2$. Indeed a parent of value at least $1/2$ forces a child of value at least $\sqrt{1/2-\eta}>1/2$. Also a value greater than $4\eta$ stays greater than $4\eta$ throughout its chain, since the next square exceeds $3\eta\ge(4\eta)^2$. Consequently

$$
R_v=\frac{(x_v-4\eta)_+}{\max_{w\in V}(x_w-4\eta)_+}
$$

is in $C_L$ and fixes every exact leaf vector when evaluated on the corresponding exact assignment. The denominator is at least $1/4$. These two threshold implications avoid loss with depth or vertex degree.

## Unit vectors and scalar operations

We first use equations between signed sums of unit vectors and tests $\|u\pm v\|\le 1$. Multiplicities are allowed. A conversion to ordinary positive incidence rows follows below.

Work first in dimension three with an ordered orthonormal frame $e_1,e_2,e_3$. Enforce each perpendicularity $u\perp v$ by $3u+4v=5w$ with a fresh unit vector $w$. Squaring proves equivalence and the auxiliary vector is unique.

For a permutation $i,j,k$ of the axes use a midpoint

$$
X=(u+v)/2=(w+z)/2,
\qquad
u,v\perp e_k,\qquad w,z\perp e_j.
$$

Impose $\|u-e_i\|,\|u-e_j\|,\|w-e_k\|\le 1$. Thus $X=t e_i$. Write $S=4X-2e_i=2u+2v-2e_i$. Use a second such midpoint and impose $S+S'=e_i$. Then $t+t'=5/4$, so both coefficients are at least $1/4$ since neither exceeds one. By $u\cdot X=\|X\|^2$ we have $t=u\cdot e_i\ge 1/2$ and similarly for $t'$. This forces $S=x e_i$, $S'=(1-x)e_i$ for some $0\le x\le 1$. Conversely

$$
X_i(x)=\frac{2+x}{4}e_i,\qquad S_i(x)=x e_i
$$

are realized uniquely and continuously relative to the frame. Indeed the two pairs are $t e_i\pm\sqrt{1-t^2}e_j$ and $t e_i\pm\sqrt{1-t^2}e_k$, in the indicated order, by the unit lengths and the sign tests. The tests hold since $1/2\le t\le 3/4$. Apply the same rule to $1-x$. The scalar readout used even away from exact solutions is $2u\cdot e_i+2v\cdot e_i-2$ clipped to $[0,1]$.

The following auxiliary systems each have unique continuous outputs for every permitted input. A requirement that an expression have norm one means an equation identifying it with a fresh unit vector.

* To copy $x$ from axis $i$ to $y$ on axis $j$, require $X_i(x)+S_k(s)$ and $X_j(y)+S_k(s)$ to have norm one with a common auxiliary scalar $s$ on the third axis. Both midpoint coefficients are positive, so $x=y$ and $s$ is uniquely determined.
* To obtain $y=x^2$ on axis two from $x$ on axis one, require two unit vectors

$$
U=X_2(y)-e_2/4+S_3(s),\qquad W=U+S_1(x)/2-e_2/2 .
$$

The difference $\|W\|^2-\|U\|^2$ equals $(x^2-y)/4$. For the required $y$, the first equation gives $s=\sqrt{1-(1+y)^2/16}$. Copy the output to axis one as needed.

* To multiply $x,y$ on axis one, form $a=(x+y)/2$ by a linear equation, square $a,x,y$ and impose $2z=4a^2-x^2-y^2$. This gives $z=xy$. All intermediates are in $[0,1]$.

Linear scalar equations use the expressions $S_1$ and the unit $e_1$ for the constant one. Clear denominators in vector equations. Each equation here has at most $48$ terms counting multiplicity. In particular the multiplication identity uses $8$ expressions of length $6$ and the first equation for $U$ uses $4+4+1+24=33$ terms.

## Controlling the rank inclusion

Give each primitive relation a private scalar $h$ on axis two, copied to axis one. Require a unit vector $p$ perpendicular to both $e_2,e_3$, with $\|p-e_1\|\le 1$, and require

$$
p-e_1+S_2(h)
$$

to be a unit vector. In dimension three this forces $p=e_1$ and $h=1$.

For a parent relation introduce two free scalar inputs $a,b$ in $[0,1]$ and use the equations

$$
z=x^2+a,\qquad z=y^2+b,\qquad ab=0.
$$

They are equivalent to the relation and determine both slacks uniquely. For every primitive relation, including these parent equations, first compute individual terms such as $x^2$ and $ab$. Multiply **each term** of each final equality by the private $h$ before comparing the sums. Use $h$ itself for the resulting constant term from $1$. Thus even if the original equality fails, all intermediate operations are defined on the entire input cube. The final comparisons are linear vector equations of at most three scalar expressions each.

Implement one block per tree or chain variable, carrying its scalar on axis one, and one block per primitive relation, carrying its operations and private variables. Each block has its own frame. A relation reads its incident variables directly from their blocks. Impose equality of corresponding frame vectors across each incidence, and also along a path through all blocks. For later use, in the first block set $T_1=e_1$ and use two extra unit vectors $T_2,T_3$ with

$$
\|T_i+T_j\|\le 1\quad(i\ne j),\qquad
T_2\perp e_3,\qquad \|T_2-e_2\|\le 1.
$$

The three pair inequalities force all three pairwise dot products to equal $-1/2$ by nonnegativity of $\|\sum T_i\|^2$. Thus their sum vanishes. In dimension three $T_2=-e_1/2+\sqrt{3}e_2/2$ is forced. Every logical vector now occurs a bounded number of times, with an absolute bound even counting multiplicity. Indeed only finitely many fixed block types are used, each incident with at most three other blocks through the primitive relations and at most two further neighbors through the path.

Exact solutions in dimension three, modulo orthogonal maps, correspond homeomorphically to $C_L$. Take the common frame to be standard. Every auxiliary vector is uniquely and continuously determined by the scalar assignment, and the readout recovers its leaves.

In dimension four start with these standard representatives. Keep all frames and the extra triangle fixed. Move all $h$ together from one to zero and take

$$
p=c e_1+\sqrt{1-c^2}e_4,\qquad c=(1+h^2)/2 .
$$

Then $\|p-e_1\|^2=1-h^2$, so all requirements on $p$ hold. Keep the tree and chain variables and the parent slacks fixed. Recompute all auxiliary vectors by their defining formulas, using the first three coordinates for the scalar operations and updating the equations involving $p$ in four dimensions. The comparisons remain valid. At $h=0$, linearly move every tree and chain variable and every parent slack to zero, still recomputing the intermediates. Every comparison now reads $0=0$. This ends at one solution independent of the starting point. We have constructed a continuous nullhomotopy into the exact solutions in dimension four modulo orthogonal maps.

## Converting the constraints to an incidence matrix

Temporarily use unscaled rows with bound one. Each logical test (a norm inequality or a vector equation) gets its own three physical unit vectors $A_1,A_2,A_3$ with pair rows $\|A_i+A_j\|\le 1$ for $i\ne j$. As for the $T_i$, they sum to zero. A sum $P$ of distinct physical columns outside this triple can be set to zero by the three rows

$$
\|A_i+P\|\le 1\qquad (1\le i\le 3).
$$

Summing their squares gives $3+3\|P\|^2\le 3$. Conversely zero satisfies these rows.

Use the following construction.

1. For each occurrence of a logical unit vector in a logical test, even for repeated terms, create two fresh columns called positive and negative. Set their sum to zero with that test's triple. For each logical vector order its occurrences and set the sum of the positive column at each occurrence and the negative column at its successor to zero, using the earlier occurrence's triple.
2. Read each signed term from its corresponding column. For a norm inequality use one row. For an equation bring all terms to one side and set their sum to zero by its test's triple.
3. Order the triples in a path and between consecutive triples add all pair rows with unlike labels, one column from each triple. They force equal labels to agree. Indeed for a unit vector of label $i$ in one triple its dot products with the two differently labeled vectors of the other are at most $-1/2$. Its dot product with the remaining one must be at least one. Attach the first triple by the same unlike-label rows to the three designated positive representatives of the $T_i$.

Thus there is no extra choice in either the signs or the triples at exact solutions. All operations commute with simultaneous isometries and extend the homotopy above by copying signs and triangles.

Every row uses distinct columns and has length at most $49$. A triple column appears at most twice internally, four times between triples, $48$ times for opposite pairs, $48$ times for successors, once for the logical equation and twice for attachment. The total is at most $105$. An ordinary column appears at most three times for its opposite, three for its incoming or outgoing link, three for the test and twice for attachment. Add separate singleton rows to bring each column count to exactly $121$, then divide all entries by $11$. This gives the promised matrix, with each column of Euclidean norm one. Singleton rows force the lower bound $1/11$ in all ranks, attained in rank three and above by the construction.

## Uniform control near the minimum

Suppose the unscaled row norms in dimension three are at most $1+\delta$, where $0\le\delta\le 1$. All implicit constants below are absolute for sufficiently small $\delta$.

The pair rows within any triple give $\|\sum_i A_i\|^2\le 9\delta$ by expanding the three squared norms. For any sum $P$ set to zero by this triple the three rows give

$$
3\|P\|^2-6\sqrt\delta\|P\|\le 9\delta,
\qquad\text{hence}\qquad
\|P\|\le 3\sqrt\delta .
$$

Select a fixed positive representative per logical vector and use its actual negative for negative terms. Opposites and successor links have error at most $3\sqrt\delta$ each. Since the number of occurrences of each logical vector is absolutely bounded, these replacements give every logical equation an error $O(\sqrt\delta)$ and every logical inequality an excess at most $O(\sqrt\delta)$. This argument needs no comparison of distant triples.

Here are the details of passing to scalar errors. Write $\rho=\sqrt\delta$.

* Squaring the approximate $3,4,5$ equations gives a dot product $O(\rho)$ for each required perpendicularity. Gram–Schmidt moves each frame by $O(\rho)$ since the three starting vectors are unit with pairwise dot products $O(\rho)$. For estimates in any one relation, use its corrected frame throughout. The corrected frames of its incident variables differ from it by $O(\rho)$ by their direct equality links. No sum of errors along the global frame path is used.
* Each midpoint $X$ has components $O(\rho)$ on axes $j,k$ by the two plane requirements and the midpoint equation. Its coefficient $t$ on axis $i$ is at least $1/2-O(\rho)$ by the test against $e_i$ and the identity $u\cdot X=\|X\|^2$ for $X=(u+v)/2$. In detail, $u\cdot e_i\ge 1/2-O(\rho)$ and $t(u\cdot e_i-t)=O(\rho)$. Since $t+t'=5/4+O(\rho)$ and $t'\le 1$, $t$ is bounded away from zero. Applying the same argument to the second midpoint also gives $t\le 3/4+O(\rho)$. Thus for the clipped scalar $x$ read from the original representatives we have $S=x e_i+O(\rho)$ and $X=(2+x)e_i/4+O(\rho)$. Clipping costs only $O(\rho)$ since $4t-2$ is within that distance of the unit interval.
* The copy operation gives $(2+x)^2-(2+y)^2=O(\rho)$ by subtracting squared lengths, so $x-y=O(\rho)$. The squaring operation gives $x^2-y=O(\rho)$ by the same subtraction as before. Linear equations have scalar errors $O(\rho)$ by projection. The product construction consequently has error $O(\rho)$ since it has fixed depth and squaring on this interval is $2$-Lipschitz.
* In dimension three, $p=e_1+O(\rho)$ since its other two components are $O(\rho)$ and the test against $e_1$ selects the sign. Thus $h=1+O(\rho)$ by the unit length requirement. Removing the factors $h$ from the final comparisons leaves scalar errors $O(\rho)$, with at most three bounded terms per comparison.
* At a nonedge this gives $\min(x,y)\le\sqrt{xy}=O(\sqrt\rho)$. At a parent, $\min(a,b)=O(\sqrt\rho)$, and the two equations with nonnegative slacks give

$$
z-\max(x,y)^2=\min(z-x^2,z-y^2)=\min(a,b)+O(\rho).
$$

Hence $\eta\le C\delta^{1/4}$ with an absolute $C$. Take $\varepsilon>0$ sufficiently small that all these estimates hold and $C\varepsilon^{1/4}\le 1/16$. The return map $R$ of the scalar section now defines a retraction in cubical coordinates on $Y_3(A,\varepsilon)$. Composing with the exact realization gives a retraction onto $Y_3(A,0)$.

Each clipped scalar has Lipschitz constant at most $8$ in the sup metric on vectors, by the dot product formula. The error $\eta$ has Lipschitz constant at most $24$ by its definition and the bound on squaring. Each numerator and the common denominator in $R$ thus have Lipschitz constant at most $104$. Since each numerator is bounded by the denominator and the denominator is at least $1/4$, each quotient has Lipschitz constant at most $2\cdot 4\cdot 104=832$. Orthogonal invariance gives the same bound for the quotient metric. This estimate concerns the map into $C_L$. It imposes no uniform Lipschitz bound on the inverse parametrization by unit vectors.

Finally, $11|D_A(u)-D_B(u)|\le\xi$ by the triangle inequality. Thus in the stated interval

$$
Y_q(A,0)\subseteq Y_q(B,t)\subseteq Y_q(A,\varepsilon).
$$

Restrict the rank-three retraction and retain the rank-four nullhomotopy in $Y_4(A,0)$. Functoriality gives the asserted simultaneous homology splitting and vanishing. This proves the theorem.

## Related settings

Rank-constrained vector discrepancy is studied by Chewi, Gerber, Rigollet and Turner in [Gaussian discrepancy](https://arxiv.org/abs/2109.08280). Universality for configuration and solution spaces has several precedents. King treats compact semialgebraic sets using [linkages with flexible edges](https://arxiv.org/abs/math/9811138). Dochtermann realizes finite homotopy types by [graph Hom complexes](https://arxiv.org/abs/math/0702471), and Schnider and Weber study [topological universality for Boolean constraints](https://arxiv.org/abs/2307.03446). The features proved together here are exact realization by normalized bounded incidence matrices, a uniform return map throughout a perturbation interval, and simultaneous contraction of the realized copy upon adding one dimension.
