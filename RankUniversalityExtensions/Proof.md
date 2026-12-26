# Exact distances on spaces of rank-three Gram minima

A countable Gram matrix carries two natural structures, the topology of entrywise convergence and the metric
$$
\Delta(Q,Q')=\sup_{i,j}|Q_{ij}-Q'_{ij}|.
$$
They need not induce the same topology. We prescribe both, with one universal change of scale. For a finite or countable matrix $M$, write $Z(M)$ for the set of all Gram matrices of minimizers of
$$
\sup_i\left\|\sum_j M_{ij}u_j\right\|_2,\qquad u_j\in S^2.
$$

**Theorem.** There is a rational $\lambda>0$ with the following property. Give each object $p$ of a countable category a nonempty compact metrizable space $B_p$ and a metric $d_p$ on its points of diameter at most one. Give a diagram of maps $f:B_p\to B_q$. The following are equivalent.

1. Each $d_p$ is lower semicontinuous on $B_p^2$. Each map is continuous for the compact topologies and nonexpansive for the metrics.
2. There are matrices $M_p$ and homeomorphisms $F_p:B_p\to Z(M_p)$ in the entrywise topology such that
$$
\Delta(F_p(x),F_p(y))=\lambda d_p(x,y).
$$
All diagram maps become column reindexings, respecting identities and compositions strictly.

Each matrix in the construction has width two, Euclidean unit columns with at most seven nonzeros, and nonzero entries in $\{3,4,5,6,8,10\}/15$. The minimum is $1/3$ and every minimizer has rank three. There are no fixed external entries. Finite matrices suffice for finite diagrams of closed subsets of finite cubes $[-1,1]^n$ of diameter at most one with the supremum metric, when the sets and arrow graphs are each given by finitely many simultaneous rational polynomial equations and weak inequalities.

In particular every compact metric space of diameter at most one occurs with its own topology and distances multiplied by the same $\lambda$. At the opposite extreme a Cantor space with the discrete metric also occurs. The upper bound on the distances of **all** pairs of columns is important. Extra coordinates used to compute the defining relations could otherwise change the metric.

## 1. Coordinates

Necessity follows since $\Delta$ is a supremum of continuous functions and reindexing reads entries. For sufficiency we need countably many continuous functions $x_i:B\to[-1,1]$ satisfying
$$
d(v,w)=\sup_i|x_i(v)-x_i(w)|.
\tag{1}
$$
This is a compact case of [Ben Yaacov's topometric Urysohn lemma](https://arxiv.org/abs/1010.1600). Here are details.

For $0<r<d(v,w)$ start with $F_0=\{v\}$ and $U_r=B\setminus\{w\}$. Insert intermediate dyadic multiples $t$ of $r$ by successive bisection with open $U_t$ and closed $F_t$ containing $U_t$, requiring
$$
d(F_s,B\setminus U_t)>t-s\qquad(s<t).
$$
When inserting $t$, take the union of the closed metric neighborhoods of the earlier indexed $F_s$ of radii $t-s$, and the union of those of the later indexed $B\setminus U_u$ of radii $u-t$. The unions are disjoint by the triangle inequality and the previous requirements. They are compact by lower semicontinuity and compactness. Choose $U_t$ containing the first union with closure $F_t$ disjoint from the second. Minima on compact sets give the strict gaps.

The infimum of the indices of the $U_t$ containing a point, with default $r$, separates $v,w$ by $r$. It is continuous by the nested closures and is nonexpansive by the gaps. Indeed for points of different values choose two indices strictly between the values and let their difference tend to the difference of values. For each positive rational $a<1$ the open set of pairs with $d>a$ is covered by sets where one such function has difference greater than $a$ in absolute value. Take countable subcovers by second countability. This proves (1), allowing a zero function as well. The coordinate image is compact and homeomorphic to $B$. In the finite version use the given cube coordinates directly.

## 2. Arithmetic that stays away from one direction

We recall the oriented incidence coordinates of *Three is the least universal dimension for two-term Gram minima*, Sections 1–2. Fix an orthonormal triple $e_1,e_2,e_3$ up to the common orthogonal action. Represent $(a,b)$ by the unit in the direction $(ca,cb,1)$ with $c=3/4$ and let $X(a)$ denote $(a,0)$ in this representation. Lines use their unit normals. Joins and intersections use orthogonality with signs chosen on known nonzero coordinates. The axes, unit points, horizontal and vertical directions and the two diagonal directions are fixed, using only product tests at zero and lower bounds $3/5,4/5$ with signed units.

Transfer between axes with optional negation by lines of slope $\pm1$. Construct $(a,b)$ by horizontal and vertical projections. The line of slope $-1$ through it gives $a+b$ on the first axis. The line from the origin through $(1,b)$ meets the vertical through $a$ at $(a,ab)$, giving multiplication. The joins and intersections are transverse throughout, so each unit is smooth in the gate inputs. Rational constants are fixed by integer arithmetic, forcing a denominator times the desired input to equal the numerator. Constants outside the input interval can be obtained by addition. We always keep the entire calculation of any one fixed constant finite.

Put
$$
D=(3/5,4/5,0),\qquad h=1/16.
$$
We give estimates uniform over every finite list of polynomial tests, and hence over countable lists. Use variable inputs $X(a_i)$ with $|a_i|\le h$, enforced by the vertical lines at $\pm h$. To test a rational polynomial clear denominators, repeat monomials with their signed integer multiplicities and compute each starting with $\pm h$ and multiplying successively by its factors. Take a balanced binary average of the results, padding by zeros to a power of two. Test sign or vanishing on the first axis. Each average uses addition and multiplication by the fixed second operand $1/2$. This procedure also handles constant terms.

If the $a_i$ have Lipschitz constants at most $L$ for a common metric, all monomial and average outputs have absolute value at most $h$ and Lipschitz constants at most $L$. Indeed each product of two small operands costs at most $2hL$, and averaging preserves the bound. Intermediate sums have bounds $2h,2L$. Each gate has finitely many smooth coordinate functions on the resulting compact boxes. Therefore every auxiliary unit in these tests has Euclidean Lipschitz constant at most $CL$ for an absolute $C$, independent of the number of gates or of their depth.

Moreover for all the variable units $V$ in these gates, including the inputs,
$$
|D\cdot V|\le \rho<1
\tag{2}
$$
for one absolute $\rho$. Affine points in the bounded boxes have nonzero third coordinate. Horizontal and vertical normals have a zero among the first two coordinates. The normals to lines of slope $\pm1$ have first two coordinates equal in absolute value. For the product the remaining normal is proportional to $(-b,1,0)$, where $|b|\le h$ or $b=1/2$. None is parallel to $D$. Compactness of these finitely many gate families proves (2). Static columns used to make fixed constants will be handled separately.

## 3. A column that measures at full speed

Choose a small positive rational $\epsilon$ and put
$$
m=4/3+\epsilon,\qquad \beta=\frac{3\epsilon}{5cm}.
$$
Fix the direction $(1,m,0)$ by intersecting the line through the origin and $(1,m)$ with the line at infinity. Fix $D$ and $(-4/5,3/5,0)$ by their rational frame projections. Use two scalar inputs $a,s$ per coordinate and enforce
$$
|a|\le\beta\lambda,\qquad
s^2(1-a^2/\beta^2)=a^2,\qquad sa\ge0.
\tag{3}
$$
Both inputs have the bounds of Section 2. Take $\lambda<1/4$ sufficiently small and interpret $a=\beta\lambda x$ with $|x|\le1$. Writing $t=\lambda x$ gives exactly
$$
s=\beta t/\sqrt{1-t^2}.
$$

Introduce the normal $U$ to the line of direction $(1,m,0)$ through $X(s)$, taking its second coordinate positive. It is the normalization of $(-m,1,cms)$. Introduce the unit $T$ orthogonal to $U$ and to $(-4/5,3/5,0)$ with nonnegative third coordinate. Then necessarily
$$
T=T(t)=tD+\sqrt{1-t^2}\,e_3 .
\tag{4}
$$
Indeed $(-m,1,0)\cdot D=-3\epsilon/5$ and $cms=3\epsilon t/(5\sqrt{1-t^2})$. This proves uniqueness at zero as well.

For a nonexpansive coordinate $x$ both $a,s$ have Lipschitz constant at most $2\beta\lambda$, and their absolute values are below $h$ for sufficiently small $\epsilon$. The normal $U$ depends smoothly on $s,m$ near the compact box $|s|\le h$, $4/3\le m\le3/2$. It also satisfies (2) with a possibly larger $\rho<1$, since the first two coordinates have opposite signs. Thus every variable column except the $T$ columns satisfies (2) and has Lipschitz constant at most $C'\beta\lambda$ for absolute $C'$.

Fix $\epsilon$ so small that $C'\beta<(1-\rho)/4$. The only remaining columns, besides $T$, are static. There are only finitely many static construction types outside the listed gate families, since arbitrary coefficients in the tests use repetitions and signed starting constants. In particular (3) uses polynomial tests by Section 2, so the choice of $\lambda$ requires no new static types. Among the static units other than $\pm D$, the maximum of $|D\cdot V|$ is some $\rho_0<1$. Now choose one rational $\lambda>0$ so small that
$$
\lambda<1/4,\qquad
\frac{\lambda}{\sqrt{1-\lambda^2}}
<\min\{(1-\rho)/4,1-\rho_0\}.
$$

Every inner product has Lipschitz constant at most $\lambda$. For two columns other than $T$, use the sum of their constants. For $T$ paired with a variable unit $V$ satisfying (2), first change $T$ with $V$ fixed, then change $V$. By (4) the bound is
$$
\lambda\left(\rho+\frac{\lambda}{\sqrt{1-\lambda^2}}+C'\beta\right).
$$
For a static unit other than $\pm D$ replace $\rho$ by $\rho_0$ and omit the last term. For $\pm D$ the product is exactly $\pm t$. For two columns of type $T$, change one at a time and use $|D\cdot T|\le\lambda$, giving at most $2\lambda(\lambda+\lambda/\sqrt{1-\lambda^2})<\lambda$ when $\lambda$ is sufficiently small. All these estimates are unchanged by taking opposite copies.

## 4. Assembly

Use the compact images of (1), with coordinates rescaled to $a=\beta\lambda x$. Encode each image and each arrow graph by excluding its complement with countably many open rational balls on finite coordinate projections. These are weak polynomial inequalities. In the finite case apply the given tests after the rational rescaling instead. Every coordinate gets (3) and (4).

At an object $p$ put one block for each outgoing arrow $f:p\to q$ in a common frame. Impose the object tests for $q$ in that block and the map graph tests between blocks $f$ and $gf$ for each composable $g$. Label auxiliary units by the block and the calculation, retaining distinct labels even when two argument blocks coincide. Every choice is unique from the identity block. Precomposition on block labels gives the required column readings with identical internal labels. All scalar inputs at $p$ satisfy the same Lipschitz bounds, including those in blocks for other objects by nonexpansiveness. Thus the estimates hold even for inner products between unrelated blocks. The products against $D$ of the columns (4) in the identity block attain the required supremum by (1).

Finally apply the sign-copy conversion of Section 2 of the cited rank-three theorem. Each unit receives an alternating cycle or a doubly infinite sequence of opposite copies, with the same index set throughout the diagram. Before division by fifteen the consecutive pairs satisfy $\|10V+5W\|\le5$, forcing opposition. One signed occurrence per copy enforces the required product tests and constant singleton rows complete the column norms. Column maps preserve copy indices. This changes no distance since the larger Gram matrices consist of signed repetitions of entries. The cited conversion gives the stated alphabet, supports and minimum. The frame and unique continuous formulas identify the full minimum space homeomorphically with the given compact space. This proves the theorem. $\square$
