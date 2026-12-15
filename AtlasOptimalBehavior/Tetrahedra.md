# A rational tetrahedron packing with uniform surface discrepancy

Write $T$ for the convex hull of $(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)$. Its volume is $v=8/3$, its inradius is $1/\sqrt3>1/2$ and its circumradius is $\sqrt3<2$. We allow translations and all rotations. A symmetry of $T$ reverses orientation, so this includes all congruent copies. Let $\delta$ be the supremum of upper volume densities over all packings, measured in balls about zero, and put $\rho=\delta/v$.

**Theorem.** There is a deterministic packing with rational vertices, with no two copies touching, whose center set $X$ satisfies

$$
\left|\#(X\cap A)-\rho |A|\right|\le C b(A).
\tag{1}
$$

Here $A$ is any finite union of half-open unit cubes on the integer grid, $|A|$ denotes volume and $b(A)$ counts exposed unit faces. Its covered region $U$ satisfies

$$
\sup_z\left|\frac{|U\cap B(z,R)|}{|B(z,R)|}-\delta\right|=O(1/R).
\tag{2}
$$

For this particular packing the order is sharp even at $z=0$. The centers admit a bijection to $\rho^{-1/3}\mathbb Z^3$ moving every point a bounded distance. All copies meeting $[-R,R]^3$ can be listed exactly for integer $R\ge2$ in $\exp(O(R^2\log R))$ bit operations with polynomial space. The same bound computes a rational interval of width $O(1/R)$ containing $\delta$.

[Zhang and Yang, Theorem 1 and the construction following it](https://hexagonmath.org/pdf/2612.02294v1) give a rational series with effective error, a quaternion conflict graph, and a single packing with $O(R^{-1/2})$ error at the origin. We use the grid idea. The step that gives (1) is to optimize each shell against **all local replacements**, then charge the artificial cut faces to the boundary of the observation region. This also gives a finite selection rule with no later revisions inside a completed shell. Existence of an attaining packing and computability of the density alone are already known. We do not identify a particular periodic density with $\delta$ or improve the best numerical bounds for [Problem 493](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json).

## 1. A local upper estimate

Each packing has a uniformly bounded number of centers per unit cube by disjointness of its inscribed balls. Center counts times $v$ and covered volume in a radius $R$ ball thus differ by $O(R^2)$ for $R\ge1$. Cubically periodic packings have center densities arbitrarily close to $\rho$. Indeed, partition a large ball near the desired density into grid cubes of side $L>4$, discarding cubes that cross the sphere. For fixed $L$ the discarded fraction tends to zero. In each retained cube remove centers within distance 2 of its faces, losing at most $O(L^2)$ per cube. A cube at least as good as the average can be repeated periodically. Taking $L$ large proves the claim. Also $0<\rho\le1/v$, by repeating one copy in a sufficiently large cube and by disjointness.

For **any** packing with center set $Y$ and any bounded Borel set $A$, write $A^{+s}$ for its closed Euclidean $s$-neighborhood. Then

$$
\#(Y\cap A)\le\rho |A^{+4}|.
\tag{3}
$$

To see this, translate a cubically periodic packing of intensity $r$ by a uniform random phase. The expected count in any bounded measurable set is $r$ times its volume by integration over a period. Choose a fixed step $H$ exceeding twice the diameter of $A^{+4}$ plus 10. At each point of $H\mathbb Z^3$ delete the centers in the translated $A^{+4}$ and insert the corresponding translate of $Y\cap A$. The inserted pieces neither collide with each other across patches nor with undeleted copies. The expected intensity after replacement is

$$
r+H^{-3}(\#(Y\cap A)-r|A^{+4}|).
$$

In detail, take expected counts in balls divided by volume and pass to the limit. Patches crossing the boundary cost $O(R^2)$ at fixed $A,H$. Reverse Fatou applies because normalized counts are uniformly bounded for $R\ge1$. Thus the displayed quantity is at most the expected upper density in centers, at most $\rho$. Send $r$ to $\rho$ with $H$ fixed. This avoids any common-period assumption.

For grid unions (3) costs at most $\rho |A|+O(b(A))$, since each exterior point in the collar lies within distance 4 of an exposed unit face.

## 2. Finite placement tests

For a dyadic integer $q\ge32$ use

$$
a_q=1+32/q,\qquad d_q=1+64/q.
$$

In a region $S$ consisting of finitely many integer grid cubes, the test takes centers in $q^{-1}\mathbb Z^3$ at distance at least 4 from $S^c$, inside $S$. Orientations are those given by all nonzero integer quaternions with coordinates in $[-q,q]$. For quaternion $h$ the transformation of an imaginary quaternion $x$ is $h x\bar h/|h|^2$. These are rational rotations. Maximize the number of placements subject to disjoint interiors for copies of **$a_qT$**. Break ties by a fixed lexicographic order on sorted integer labels. Retain the actual copies of $T$ at those centers with those rotations. Write $X_q(S)$ for the selected centers.

Here is the rounding guarantee. Dilate the centers of any packing by $d_q$ so that the same rotations give a packing of $d_qT$. Translate arbitrarily. Round each center to the nearest grid point, at cost less than $1/q$. Multiply a unit quaternion for each rotation by $q$ and round its coordinates to integers. Renormalization gives a unit quaternion within $2/q$ of the original, by two applications of the triangle inequality. Thus the operator error of the rotation is at most $4/q$, by the product formula. The combined displacement on a copy of $a_qT$ is less than $17/q$, since $a_q\le2$. This is less than the clearance

$$
(d_q-a_q)/\sqrt3=32/(q\sqrt3).
$$

Indeed $a_qT+(d_q-a_q)B(0,1/\sqrt3)\subseteq d_qT$ by convexity. Consequently the rounded enlarged copies fit inside the dilated ones.

For **any** grid union $A\subseteq S$, let $A^{-10}$ consist of points in $A$ at distance at least 10 from $A^c$. Then

$$
\#(X_q(S)\cap A)\ge\rho d_q^{-3}|A^{-10}|.
\tag{4}
$$

Remove the selected centers in $A$. Use the preceding rounding on the dilated centers of a near-optimal periodic packing of original intensity $r$, translated at random after dilation, keeping just the centers initially in $A^{-10}$. After rounding, their distance from $A^c$ exceeds 9. This clears every remaining center since the enlarged circumradius is less than 4. These replacements pass every test. Maximal cardinality bounds the number deleted below by the expected number inserted, $r d_q^{-3}|A^{-10}|$. Let $r$ approach $\rho$. Here and throughout, the old configuration need only have maximum cardinality in $S$. No extension of it outside $S$ is used.

In particular for $S=[0,q)^3$ set $D_q=v\#X_q(S)/q^3$. Periodic repetition and (4) give

$$
 D_q\le\delta\le D_q+252/q.
\tag{5}
$$

Indeed $D_q\ge \delta(1-20/q)^3(1+64/q)^{-3}$ and $1-[(q-20)/(q+64)]^3\le252/q$. Taking successive maxima gives nondecreasing rational lower bounds, hence an absolutely convergent telescoping series with explicit tail.

## 3. Selection and boundary accounting

Use the half-open cubes $C_q=[-q,q)^3$ for $q=1,2,4,\ldots$. Set $S_1=C_1$ and $S_q=C_q\setminus C_{q/2}$ for $q>1$. Leave the shells with $q<32$ empty. In each remaining shell take $X_q(S_q)$. Distinct shells have center separation at least 8, and within each shell the enlarged test ensures positive clearance for actual copies. This selects a single packing by finite rules. A bounded window requires only those shells meeting its 2-neighborhood.

Put $A_q=A\cap S_q$. The inner collar of width 10 costs at most a constant times $b(A_q)$, by covering it with neighborhoods of exposed faces. From (4) and $1-d_q^{-3}\le192/q$,

$$
\rho |A|-\#(X\cap A)\le
C_1\sum_q\big(b(A_q)+|A_q|/q\big).
\tag{6}
$$

The volume term covers the finitely many omitted shells after increasing $C_1$. Since $|x|\le\sqrt3 q$ on $S_q$, the divergence theorem applied to $x/|x|$ yields

$$
\sum_q |A_q|/q\le\sqrt3\int_A |x|^{-1}\,dx\le (\sqrt3/2)b(A).
\tag{7}
$$

Apply the formula cube by cube with a small ball about zero removed, cancel internal fluxes and let its radius tend to zero.

Each internal face of $A$ cut by a shell interface contributes twice to $\sum b(A_q)$ beyond $b(A)$. Such a face lies on a side of $C_q$. Follow the column of unit cubes inward normal to that side for $q/2$ steps, or one step for $q=1$, starting with the inside cube next to that face. All these cubes belong to $S_q$. If the column has a missing cube, charge the cut to the first exposed face encountered. Otherwise it costs at most twice the column's contribution to $|A_q|/q$. Columns for one side at one scale are disjoint, and different scales use disjoint shells. Each occupied cube or charged face is used at most six times, counting side choices. Thus the number of cuts is at most $6 b(A)+12\sum |A_q|/q$. This works even for one-cube-thick regions. Combining (3), (6) and (7) proves (1).

The union of grid cubes intersecting $B(z,R)$ differs from that ball by a collar of bounded width, with $O(R^2)$ cubes and $O(R^2)$ exposed faces for $R\ge1$, uniformly in $z$. The center bound per cube and the fixed circumradius now prove (2).

For sharpness take $R\ge32$. All copies contributing volume in $B(0,R)$ have centers in $B(0,R+2)$ and shell indices $q\le 2(R+2)$. They remain a packing if enlarged at their centers by $a=1+16/(R+2)$, also across shells. Contract all coordinates by $a$ and apply (3) to the resulting centers. This gives

$$
 |U\cap B(0,R)|\le\delta |B(0,(R+2)/a+4)|
 \le \delta |B(0,R-4)|.
$$

The second inequality uses $16(R+2)/(R+18)\ge10$. Thus the positive clearance built into this selection has a measurable cost of order $1/R$ in density.

## 4. Matching and computation

For the bounded displacement conclusion one may use [Laczkovich's discrepancy criterion](https://doi.org/10.1112/jlms/s2-46.1.39). Here is a direct argument. The lattice $\rho^{-1/3}\mathbb Z^3$ obeys (1) as well by counting lattice cells meeting the boundary. Partition space into integer-aligned half-open cubes of large integer side $L$. On a finite union of these with $b$ exposed large faces the two counts differ by at most $C_2 bL^2$. Each exterior face-neighbor cube contains at least $\rho L^3/2$ points of either set for sufficiently large $L$, by (1), and there are at least $b/6$ such cubes. Thus for fixed $L$ with $\rho L/12\ge C_2$, points of either set in any finite group of cubes can be matched in number by the other set in those cubes and their face neighbors. This verifies the finite Hall inequalities in both directions for the locally finite graph joining points across equal or adjacent cubes. Exhaustion and diagonal selection give injections along edges in both directions, then Cantor–Bernstein gives a bijection along edges. Only existence of the bijection is asserted.

For the time bound use half-unit cells, each containing at most one chosen center by the inradius bound. Each cell has $q^{O(1)}$ labels including the empty option. Interior intersection is rationally decidable by maximizing a common barycentric slack for two tetrahedra in fixed dimension and testing whether it is positive. Squared distances to the complement of the cubical regions are rationally testable as well. All such tests have polynomial bit cost in $q$.

In a bounding box of longest side $s$ cut along its longest direction and enumerate the assignments in a central slab of width 10 aligned to the cell grid. No conflicts run directly between the remaining two sides. For each valid assignment restrict the two subproblems by conflicts with the slab, solve separately and compare their combined answers, keeping the prescribed tie rule. Use brute force at bounded side lengths. There are $O(s^2)$ slab cells at each split, and along any branch after three splits the longest side has at least halved up to rounding, since each split halves a currently longest side. Thus the sum of squared side lengths on a branch is $O(q^2)$ for boxes of initial side $O(q)$. The recursion takes $q^{O(q^2)}$ bit operations, using polynomial space by depth-first enumeration. The sorted labels of disjoint tied subsolutions can be merged without changing the lexicographic preference because the first differing label decides between equal-size sets. Summing over the required dyadic shells proves the claimed listing bound. Equation (5) with a dyadic $q$ between $R$ and $2R$ for $R\ge32$ gives the interval bound.

In particular $p$ bits of absolute accuracy take $\exp(O((p+1)4^p))$ bit operations. This is an asymptotic guarantee. It does not make a high-precision numerical evaluation practical.
