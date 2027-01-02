# Pair consistency for hidden permutation actions in defining characteristic

All the mathematical statements below concern finite sets and finite-dimensional spaces. A label means a point of a finite set explicitly transported by ordinary comparisons, with a composition-compatible permutation action. For example use the coordinate algebra $F^X$, with its multiplication and unit, whose primitive idempotents are the points. Pins on one or two points are ordinary named-space constraints. Additional tensor relations are allowed. They need not be known from the induced label action.

## 1. A lemma on matrices

Let a finite $p$-group $P$ act on $X$, and work over any field of characteristic $p$. Consider matrices $M=(m_{yx})$ with column sums one. For every ordered pair $x,z$ require a table $N^{xz}$ satisfying
$$
 \sum_w N^{xz}_{yw}=m_{yx},\qquad
 \sum_y N^{xz}_{yw}=m_{wz},\qquad
 N^{xz}_{yw}=0\quad\text{if }(y,w)\notin P(x,z).
$$
No positivity, division by a group order, or agreement among triples is assumed. These are marginal equations in the spirit of [Atserias and Maneva](https://doi.org/10.1137/120867834) and [Grohe and Otto](https://arxiv.org/abs/1204.1990). Here the coefficient field and the orbit support condition are essential.

**Pair lemma.** There is one basis of $F[X]$, depending on the action alone, in which **all** such matrices are upper unitriangular. Conversely, for a faithful finite permutation group the simultaneous unitriangularity property in characteristic $p$ implies the group is a $p$-group.

It suffices to work on each orbit because the diagonal pair conditions forbid transfers between orbits. Pass to the induced faithful group on one transitive orbit. A singleton is immediate. Otherwise a central element $c$ of order $p$ exists and acts without fixed points by transitivity. For $(x,cx)$ the allowed target pairs have the form $(y,cy)$. The marginal equations imply $Mc=cM$.

Let $\bar X$ be the set of cycles of $c$. On this set put
$$
 \bar m_{DC}=\sum_{y\in D}m_{yx},\qquad x\in C.
$$
This is independent of $x$ by commutation. Sum the pair tables over target cycles for any chosen source representatives. The new tables satisfy the same conditions for the induced $p$-group, so induction applies.

Set $J=c-I$. The spaces $J^i F[X]$ for $0\le i\le p$ give a common filtration because $J^p=0$. On the $i$-th layer for $i<p$ the vectors $J^i e_x$ for one $x$ per cycle give a basis modulo $J^{i+1}$. Indeed each cycle module is $F[t]/(t-1)^p$ with $c$ acting by $t$. The induced matrix is exactly $\bar M$ on every layer. Refining by the inductive flag proves the lemma. For the converse each permutation matrix of the group is allowed, and every element of a unitriangular group in characteristic $p$ has $p$-power order. Apply Cauchy's theorem.

For a known containing $p$-group the same proof applies to any smaller support. In particular a supplied source coordinatization by disjoint rooted ternary trees with cyclically ordered children suffices over $F=\mathbb F_3$ if all projected source automorphisms preserve each tree and the cyclic orders. Use complete trees of uniform depth within each tree, allowing different depths between trees. The simultaneous rotation of all bottom triples is central in the full cyclic-order preserving group, and the quotient is the shorter tree. Thus the proof constructs the basis directly. The tree need only describe the source action. There is no need for the reduction to know a tree on the target.

## 2. Transporting an arbitrary subquotient

Now work over $F=\mathbb F_3$. Suppose the tested based role is identified with
$$
 V=A/B,\qquad B\subseteq A\subseteq F[X],
$$
and likewise on the target. The subspaces and identifications are supplied or obtained in polynomial time and carried by every comparison. This includes quotients of transported point sets by any transported space of linear dependencies. Require that the source permutation projection be a 3-group. The full automorphism group can be larger.

Use the equations of the pair lemma from source to target. Permit a table entry precisely when an ordinary comparison with both prescribed images exists. Add the linear conditions $M A\subseteq A'$ and $M B\subseteq B'$. Always require an independent ordinary comparison. If none exists, reject. Otherwise fix one conceptual comparison $g_0$ and denote its permutation matrix by $P_0$. Its matrix and deterministic pair tables solve the equations. Every solution $M$ gives $P_0^{-1}M$ satisfying the source lemma and preserving $A,B$. It induces a unitriangular map on $A/B$ in a common basis. Intersect the common flag with $A$, project modulo $B$, and omit repetitions. In particular
$$
       \det(M:A/B\longrightarrow A'/B')=\det(g_0|_V).
$$
Here and below determinants on different spaces use the specified frames. The point of the argument is that a linear solution need not be the matrix of a permutation or lift to any genuine comparison.

**Immediate consequence.** Without extra data the prescribed determinant test uses one parallel round of polynomially many ordinary TI queries. Read the pair permissions, solve the equations over $F$ and take the determinant of any solution on the subquotient. This alone does not give a many-one reduction.

## 3. One ordinary instance with one statistic

For one many-one reduction it suffices to know the integer
$$
                b=\sum_{x,z\in X}|P(x,z)|\le |X|^4 .
$$
This is the sum of ordered-pair orbit sizes over ordered pairs, or equivalently the sum of the squares of the orbital sizes over distinct orbitals. There is no need to identify any orbit, bound the order, assume regularity, or supply any images of vectors or quotient elements. If given only as a promise, correctness requires the true integer. It depends only on the source.

Here are details of the compilation. We use the [permitted-variable reduction](../TernaryTensorOrientationTests/Labels.md) from linear equations over $\mathbb F_3$ with variables forced to zero unless given ordinary comparisons succeed. Its constant-size translation gadget for each scalar is recalled there. We also use its polynomial AND and OR operations. All circuits below specify instances, not answers.

On comparable inputs exactly $b$ pair tests succeed. To test that a particular test fails, demand that at least $b$ others succeed. In detail, give the other tests distinct standard basis vectors and require the dimension of their enabled span to be at least $b$. This is permitted linear feasibility. Project by a $b$-row rank condenser and require a preimage from the enabled span for every coordinate vector. A usual Vandermonde matrix over a polynomial-size extension works here because these are coordinate vectors. Handle impossible thresholds by constants. Thus both values of each bit have positive tests. Incorrect behavior of these tests on incomparable pairs is immaterial because of the guard.

Write the pair equations as $Lx=d$, setting disabled variable columns to zero and interpreting their output coordinates as zero. All entries are constants or known multiples of permission bits. We describe how to select one solution inside a polynomial-size linear system. This avoids branching on elimination pivots or enumerating possible bases.

* An input scalar can be multiplied by a permission bit by splitting it between the two complementary tests and reading out the positive part. Thus each entry is available by linear constraints with a unique output for each input.
* The same is true of determinants by the acyclic path-sum construction in [one-sided flags](../TernaryTensorOrientationTests/Flags.md). Products along paths use independent copies of the entry constraints and sums use linear equations. One can require a determinant to vanish by testing input one and output zero, and to be nonzero by testing free input and output one.
* Consequently each proposed rank of $L$ has a positive test. Use the nested condenser $B_r=(t^{ij})$ from the same proof. For $L$ rectangular, use $B_r$ on its row side and $C_r^t$ on its column side with a second indeterminate. The determinant of $B_r L C_r^t$ is formally nonzero exactly when $\operatorname{rank}(L)\ge r$. Indeed the first projection preserves rank up to $r$ by distinct leading pivots and strict rearrangement, and the second does so over the first rational function field. Substitute $t,t^{D+1}$ for these variables, with $D$ at least the cube of the larger dimension, in an extension where the degree of $t$ exceeds $(D+1)^2$. This prevents exponent collisions and loss on evaluation. Such extensions have polynomial degree and can be built as in the cited proof. Test a lower bound and failure of the next lower bound to specify the exact rank.
* For the correct rank $r$, solve on input scalar $\alpha$ the equations
$$
             B_r L C_r^t u=\alpha B_r d,\qquad x=C_r^t u.
$$
The compressed matrix is invertible and $B_r$ is injective on the image of $L$. Since $d$ belongs to that image, $Lx=\alpha d$. Thus this is a forced linear operation. Set the disabled output coordinates to zero using their bits. Test rank zero separately, taking the zero solution if consistent. All extensions are expanded into base coordinates.

Use these forced columns to realize each entry of the induced subquotient map as a scalar multiplier. The auxiliary solution may have extension coefficients, but the pair lemma holds over that extension and still gives the same base-field determinant. Apply the determinant construction once more and pin the requested output for input one. Take OR over proposed ranks with their exact rank tests. All nesting depths of ordinary comparison compilations are bounded by constants. Path lengths and extension degrees are polynomial. This proves the one-instance assertion.

As a concrete case, suppose the action is a Sylow 3-subgroup on $3^h$ labels, with hidden coordinates. A model is the group of all independent local rotations on a complete ternary tree. Its order is $3^{(3^h-1)/2}$, the full 3-part of $(3^h)!$. All Sylow subgroups are conjugate. The diagonal has size $3^h$. For two distinct leaves with $j$ common initial digits and fixed nonzero difference at the next digit, the orbital size is $3^h3^{h-j-1}$. Independent rotations below the split and common rotations above it prove transitivity on each such class. Hence
$$
 b=3^{2h}+2\sum_{j=0}^{h-1}(3^h3^{h-j-1})^2 .
$$
The order can be exponential, and for $h>1$ this transitive action is not regular. No tree or externally supplied number is needed on this family.

## 4. Dropping the statistic with a source hierarchy

Suppose a simultaneous source flag as in Section 1 is available, for example from a source ternary hierarchy as described there. It is enough to have such a flag for the relative pair solutions on $A/B$. No statistic and no target flag or label hierarchy are required.

Let $v_1,\ldots,v_s$ be an adapted basis of $V$. Homogenize the pair equations with scalar $\alpha$ replacing the column sum one. Write $M_V$ for the induced map in the given coordinates. For every solution,
$$
 M_V v_i-\alpha g_0 v_i\in W_{i-1},\qquad
 W_j=g_0\langle v_1,\ldots,v_j\rangle .
$$
This includes $\alpha=0$ by adding one genuine solution to a homogeneous solution and subtracting its output. It holds over extensions by the flag proof. Membership in $W_j$ has a positive linear description. Sum $M_{V,i}v_i$ for $i\le j$ with **independent** homogenized solutions and free input scalars. Every output belongs to the desired space, and scaling one genuine comparison separately for each term gives all of it.

To force column $i$ take any homogenized solution on input $\alpha$ and output $M_Vv_i-w$, requiring $w\in W_{i-1}$ and $B_{i-1}w=B_{i-1}M_Vv_i$. The same nested condenser forces a unique output. For unit inputs the columns differ from the columns of $g_0$ on the adapted basis by strictly earlier combinations. The determinant test therefore works after the known source basis correction. This proof uses only ordinary pair permissions, with no negative permissions or dimension guesses. It also works for any affine permission system with a known simultaneous flag for its relative solutions and with at least one genuine solution on comparable inputs.

## 5. Projective inputs

On an even-dimensional tested role suppose there is a polynomial-size transported set of distinct spanning lines. Assume the pointwise stabilizer of all the lines in the projected linear action consists of scalars, and the permutation projection is a 3-group. Take labels $(i,j,w)$ for distinct ordered lines with $w$ one of the two nonzero vectors of their wedge line. The label module surjects onto $\Lambda^2 V$. The action factors through the line permutation action because scalars square to one. The pair lemma thus applies without any regularity assumption, using the statistic on these new labels or a compatible hierarchy there. Finally $\det(\Lambda^2 g)=(\det g)^{\dim V-1}=\det g$. This removes the unavoidable central scalar for ordinary trilinear inputs.

The prior [regular-orbit theorem](../TernaryTensorOrientationTests/Flags.md) uses less information in its particular setting. The present result exchanges that regularity requirement for a single statistic on pairs or a source hierarchy. The general method still requires an explicit polynomial label action. It does not enumerate the vectors of a large hidden quotient.
