# Simultaneous recovery of symmetric slices with unrelated errors

Consider $a\ge 1$ observed symmetric matrices of order $n$ over any field. An explanation is a family $L_1,\ldots,L_a$ whose scalar rows together span a space of dimension at most $r\ge 1$. This is the rank of the vertically stacked matrix. For each slice separately, deleting at most $p$ sites leaves an off-diagonal discrepancy graph of degeneracy at most $d$. Every nonempty induced subgraph therefore has a vertex of degree at most $d$. Diagonals are arbitrary. Neither the deleted sites nor the graphs have to coincide.

**Theorem.** Put $b=p+r(4d+1)$. There is a deterministic algorithm using $f(b)(an+1)^{O(1)}$ operations for positive $n$, independent of field size. It returns symmetric slices of joint rank at most $r$. For every explanation, deleting at most $5rz=O(rb)$ sites makes every returned slice equal to its ideal principal restriction. Here $z$ is the single-slice bound $Z(4d+1)$ in the [scalar proof](Scalar.md). The common set may depend on the explanation. It need not contain all declared corruption sites. Field arithmetic and equality have unit cost.

**Why a factor of $r$ can be necessary.** Take $r$ zero observations on $r$ disjoint groups of $p$ sites each. One explanation is zero. Another has in slice $j$ the all-ones square on group $j$ and zeros elsewhere. Its joint rank is $r$, and corrupting the corresponding group in each slice suffices with $d=0$. The union of the two common deletion sets for any simultaneous answer must contain every site, by the diagonals. One set therefore has size at least $rp/2$. For $p\ge r$ this matches the stated order up to constants.

## A support bound

Suppose a family of symmetric matrices has joint rank $q$. If each slice has off-diagonal support of degeneracy at most $k$, deleting at most $(k+1)q$ common sites kills the family on the remaining square. Indeed choose a nonzero slice and restrict attention to its nonzero rows. By symmetry the omitted columns are zero. A low-degree vertex there gives a nonzero row of support at most $k+1$. Delete its support. Projection kills a nonzero vector of the joint row space, so joint rank drops. Iterate. Disjoint all-ones blocks of order $k+1$ attain equality.

If instead each slice vanishes outside its own cover of at most $c$ sites, the bound is $cq$. In a nonzero slice take a nonzero row outside its cover if possible. Otherwise all columns outside the cover vanish. Either way there is a nonzero row supported on the cover. The same induction works.

## The algorithm

Use the scalar procedure independently to obtain $M_j$. Fix any explanation for the completeness proof only. For each $j$ there is a set $Z_j$ of size at most $z$ off which $M_j$ agrees with $L_j$ on the principal square.

Maintain a list of at most $r$ full rows taken from the $M_j$ and a global deletion set of size at most $rz$. Both start empty. On the remaining sites let $X$ have these restricted rows as columns after transposition. For each slice test whether

$$
M_j=X B_j X^T
$$

on a principal square omitting at most $z$ further sites, with $B_j$ symmetric. The local omissions may differ. If all pass, use these products on the entire remaining set and extend by zeros on global deletions. The joint rank is at most $r$.

For a test, solve the linear equations in the at most $r(r+1)/2$ independent entries of $B_j$. Inconsistency is witnessed by at most one more equation than the number of unknowns, by retaining a basis of coefficient rows and one conflicting equation. Recurse by deleting one endpoint of a witness equation, trying all possibilities until the budget runs out. A failed test provides a set $T$ consisting of the endpoints in all its witnesses throughout the failed tree. Its size depends only on $r,z$. Even on $T$ alone the test fails, since any successful omission set would have to hit a witness at every successive node, including the last.

For the first failed slice branch on deleting any one site of $T$ globally or inserting any one full row of $M_j$ indexed by $T$. Keep previously inserted rows even when their indices are deleted. Enforce both budgets and backtrack on failure. If no path succeeds return zero. All trees have depth and branching bounded solely in the parameters, and the scalar procedure has fixed polynomial exponent.

## Why a branch succeeds

Track the corresponding full ideal rows, keeping them independent. Let $E$ be the union of the sets $Z_j$ for the insertions so far. Delete globally only from $E$. If $T$ meets $E$, such a deletion is available since $|E|\le rz$ and $T$ is active.

Otherwise on $T$ all columns of $X$ are the evaluations of the tracked rows. Suppose every ideal row of slice $j$ indexed by $T\setminus Z_j$ belongs to the tracked span. On that smaller square the rows of the symmetric ideal matrix then lie in the row space of the restricted $X^T$. This implies the required factorization. Indeed take a basis of the restricted columns of $X$ as a matrix $Q$, with left inverse $P$. For the square $H$ in question, $QPH=H$, whence $H=Q(PHP^T)Q^T$. Insert zero coefficients for unused columns. This also covers rank zero. Since the smaller square agrees with $M_j$, this contradicts failure on $T$. Thus a row from $T\setminus Z_j$ increases tracked rank, and inserting its observed repair preserves the invariant. There can be at most $r$ increases.

## Why every successful branch works

For any explanation and any successful path the difference family on the globally retained sites has joint rank at most $2r$. Each slice difference vanishes outside a cover of size at most $2z$, using its local omissions and $Z_j$. The cover bound gives at most $4rz$ common sites there. Adding global deletions proves the theorem.

## From sparse disagreement to a polynomial path

For two scalar explanations first remove both corruption sets. On any nonempty remaining induced set of size $m$, the support graph of the difference has fewer than $2dm$ edges for $d>0$, by peeling in each error graph. Thus it has degeneracy at most $4d-1$ for $d>0$, and zero for $d=0$. The difference has rank at most $2r$. The support bound gives a common principal block after at most

$$
2p+2r\max(1,4d)\le 2b
$$

deletions including the corruptions. The [interpolation theorem](Interpolation.md) therefore joins the explanations by a polynomial path of degree at most 3, constant on that block and of rank at most $r+\lfloor(r-s)/2\rfloor$ where $s$ is the block rank. Over number fields, if local paths fixing this block exist at rank $r$ everywhere, the same degree bound holds globally at rank $r$. Intermediate matrices need only satisfy the block and rank constraints.

## Relative descent on the agreement block

Over a number field suppose the two symmetric forms are locally isometric everywhere, without any constraint on the local isometries. Write $U$ for the coordinate span of the agreement block, $e$ for its codimension, $N_i=U\cap\operatorname{rad}L_i$ and $I=N_1\cap N_2$. The minimum codimension in $U$ of a subspace fixed pointwise by a global isometry between the forms is exactly

$$
m=\max_i\dim(N_i/I)\le e.
$$

Indeed the radical of the common restriction maps by each pairing to the dual of the ambient quotient by $U$, with kernel $N_i$. This gives the inequality. A fixed subspace can meet either $N_i$ only in $I$, giving the lower bound. In $U/I$ the spaces $N_i/I$ are disjoint. Map each injectively to the same $m$-space and extend from their direct sum. The pulled-back kernel $U'$ has codimension $m$ in $U$ and meets both radicals in $I$.

The nonsingular ambient quotients are globally isometric by Hasse–Minkowski. Equivalently, their orthogonal difference is locally hyperbolic, hence globally hyperbolic by the isotropic-index argument in the interpolation proof, and Witt cancellation applies. The images of $U'$ in the two quotients are identified isometrically by the identity on $U'/I$. Witt's extension theorem extends this identification to an ambient quotient isometry. To lift, choose a common complement of $I$ in $U'$ and extend it separately to complements of the ambient radicals. Use these complements to realize the quotient isometry and match the equal-dimensional radicals by any isomorphism fixing $I$. The resulting isometry fixes $U'$ pointwise.

The loss can be unavoidable even if one allows many coordinate deletions. Over the rationals take two symmetric zero-diagonal stars with center 0 and edge weights $1$ and $i$ respectively at leaf $i=1,\ldots,n$, with $n\ge 2$. Both are rank 2 hyperbolic planes plus radicals and explain the zero observation with $d=1,p=0$. On the leaf span the formula gives $m=1$, yet no isometry fixes two distinct leaf vectors. Their difference belongs to the first radical and not the second.
