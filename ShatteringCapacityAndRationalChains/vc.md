# Shattering in one Grassmann chart

## Affine and quadratic parameterizations

For a polynomial matrix $A: \mathbb R^m\to\mathbb R^{n\times d}$ with integer coefficients, consider the two families

$$
 L_v=\{(u,A(v)u):u\in\mathbb R^d\},\qquad
 S_v=L_v\cap S^{d+n-1},\qquad v\in\mathbb R^m.
$$

Every parameter is allowed. Every plane has dimension $d$, and every spherical member is a great sphere of dimension $d-1$. The parameter map into the Grassmannian is real analytic, and its image lies in one chart and is path connected.

Shattering means realizing every subset of a finite sample by intersection with a member. Consider the decision problem of shattering $h$ points, for explicitly presented matrices and a binary threshold. Write $E$ for truth of existential real sentences with quantifier-free semialgebraic matrix, and $M$ for truth of

$$
 \exists x\in\mathbb R^p\quad \forall b\in\{0,1\}^k\quad
 \exists z\in\mathbb R^r\quad \psi(x,b,z),
$$

with the same kind of matrix. Polynomials may be given by rational arithmetic circuits with addition, subtraction and multiplication. All equivalences below use polynomial-time many-one reductions.

**Theorem 1.** For either family, the shattering problem is equivalent to $E$ for affine matrices $A$ and to $M$ for matrices of degree at most two. Both lower reductions have $h=d\ge2$ and give VC dimension exactly $d$ in the affirmative case and $d-1$ otherwise. Both can require that a generic pair of planes meets only at zero. No separation of $E$ and $M$ is assumed.

**Theorem 2.** For the quadratic reduction, let $W$ be the set of winning first moves $x$ in the displayed sentence. The space of **ordered** shattered $d$-tuples on the unit sphere is semialgebraically homeomorphic to a disjoint union of exactly $d!4^d$ labeled copies of $W$ (empty when $W$ is empty). If order, individual signs and independent exchanges of the two labels in each block are forgotten, the quotient is homeomorphic to $W$. In particular any semialgebraic set over the rationals can occur as this quotient, while every member of the family remains a smooth sphere of the same positive dimension.

The mixed prefix is essential to the statement. We make no claim of equivalence with truth for a universal block of unrestricted real variables. The anchor and label construction in Ganz [1, §§14, 19], also reconstructed in Stone [2] for the finite case, allows guards, empty members or a drop in rank. Here a quadratic map takes care of invalid parameters by restricting which *other* parameters can meet their planes. The affine case uses a different characterization.

## Preliminary facts

A nonempty point sample shattered by planes cannot contain zero. Its points must be linearly independent since the trace omitting just one point rules out that point lying in the span of the others. All lie on a single plane, so $h\le d$. Normalizing the points preserves every incidence and keeps them distinct. The two VC dimensions therefore coincide.

A bound $h>d$ can be rejected and $h=0$ accepted immediately. Otherwise the usual mixed formula guesses $h$ distinct points, asks for every Boolean pattern and then guesses one simultaneous parameter. Each point is tested by the equations $y=A(v)u$, with the unit equation added on the sphere. This proves the $M$ upper bound.

We will encode a quantifier-free formula by quadratic equations using auxiliary existential variables. Impose gate equations for each polynomial and evaluate the Boolean operations on bits by products and complements. For a tested scalar $f$ use three bits summing to one for the signs. The zero branch requires $f=0$, the positive branch $ft^2=1$ for a fresh real $t$, and the negative branch $-ft^2=1$ with its own witness. Multiply each residual by its branch bit, introducing gates to keep degrees at most two. Force the output bit to one. This construction is exact in both directions, and rational denominators can be cleared equation by equation.

## Affine matrices and private directions

Write $A(v)=A_0+B(v)$ with $B$ linear, and put $U=\operatorname{im}B$. Shattering $h$ points is equivalent to the existence of vectors $u_1,\ldots,u_h$ and matrices $T_1,\ldots,T_h\in U$ with

$$
 T_i u_i\ne0,\qquad T_i u_j=0\quad(j\ne i).
$$

Indeed, subtract the matrix giving the full trace from the one giving all points except the $i$th. Conversely take points $(u_i,A_0u_i)$ and add to $A_0$ the sum of the $T_i$ for precisely the desired omissions. The displayed conditions force independence of the $u_i$. This proves the $E$ upper bound.

When $h=d$, the $u_i$ are a basis, so the $T_i$ have rank one and their row directions are independent. Conversely rank-one matrices in $U$ whose row directions form a basis of the dual provide the required test by using the dual basis.

To encode an instance of $E$, first form quadratic equations as above, padding by an unused variable if necessary. Homogenize to degree two with variable $a_0$ and denote the full vector by $a=(a_0,\ldots,a_{d-1})$. There is a solution of the original system exactly when the homogeneous quadratics vanish at some $a$ with $a_0\ne0$. Write the quadratics as linear forms in the entries of $aa^t$. Let $V$ be their common linear kernel in the space of symmetric $d\times d$ matrices.

Take $U$ to consist of vertical stacks with top block any element of $V$ and bottom block any $d\times d$ matrix with first column zero. Use an integer basis of the rational linear space to give a linear parameterization. Ordinary elimination and the determinant bound for minors give a basis with polynomial bit length after clearing denominators. The bottom block alone provides $d-1$ independent rank-one row directions, the coordinate functionals other than the first. A solution $a$ with $a_0\ne0$ gives the missing direction by the top block $aa^t$ with zero bottom block. Conversely, if $d$ independent rank-one row directions occur, one has nonzero first coordinate. Its top block must be nonzero since the bottom block kills the first coordinate vector. A nonzero symmetric rank-one matrix is a nonzero scalar multiple of $aa^t$ with $a$ spanning its row space. Thus $a_0\ne0$ and the equations hold.

For the generic-intersection assertion, first pad the affine quadratic system by one **free** variable $s$, included in $a$. No equation uses $s$, so $V$ contains the symmetric matrix supported on the two off-diagonal entries $(0,s),(s,0)$ with both entries one. Stack it above a bottom block with kernel precisely the first coordinate line. This stack has full column rank. The difference of two generic matrices in $U$ therefore has full column rank, by a nonvanishing minor. This padding preserves every preceding argument.

## A quadratic collision lemma

The next device ensures that even though the parameters are completely unrestricted, the only large collections of planes that can share sample points come from valid parameters.

Let $Q_1,\ldots,Q_s$ be arbitrary polynomials of degree at most two in a vector $v$ containing a coordinate $e$. Write $Q_j(v)=v^t H_j v+\ell_j(v)+c_j$ with $\ell_j$ linear. Introduce a free vector $w$ of the same size as $v$, and record the following data, all of degree at most two in $(v,w)$:

$$
 e^2-e,\quad w-ev,\quad (e-1)w,\quad
 \big(Q_j(v),\; w^t H_jv+\ell_j(w)+ec_j\big)_{j=1}^s .
$$

**Lemma.** Suppose a fiber of these data contains two distinct values of $e$ and two distinct vectors $v$ at the same value of $e$. Then throughout the fiber $e\in\{0,1\}$, $w=ev$ and all $Q_j(v)=0$. Conversely every such valid pair has all recorded data zero.

**Proof.** Denote the common first two entries by $a,\delta$. The third is $av+(e-1)\delta$. Comparing the two distinct vectors at fixed $e$ forces $a=0$. Comparing the two values of $e$ then forces $\delta=0$. The final pair of entries for $j$ is now $Q_j(v), eQ_j(v)$. Constancy at both values of $e$ forces the first entry to vanish. Substitution proves the converse. $\square$

## One quadratic chart and the entire space of top samples

Take $d=k+2$. The coordinates of $v$ include $x,z$, a mask $b=(b_0,b_1,\ldots,b_k,b_{k+1})$ and auxiliary gate variables. The coordinate $e$ is $b_{k+1}$, a free extra bit. Choose the $Q_j$ to encode all bit equations $b_i^2-b_i=0$ and the guarded formula

$$
 b_0=0 \quad\text{or}\quad \psi(x,(b_1,\ldots,b_k),z).
$$

For fixed $x,b$, solvability over the remaining coordinates is exactly validity of that mask. Let $C$ consist of $x$ followed by all data of the collision lemma. The matrix $A(v,w)$ is defined by

$$
 u\longmapsto \big((u_i b_i,\ u_i C)\big)_{0\le i<d}.
$$

Only coefficients of degree at most two occur. Every parameter produces a $d$-plane. The common data include $e^2-e$, so two generic parameters have unequal data. Planes with unequal data meet only at zero, since a nonzero graph point has some $u_i\ne0$ and therefore determines $C$ by division.

For any $x$, all masks with $b_0=0$ occur with $C=(x,0)$. Taking the last $d-1$ coordinate vectors as inputs, with output blocks prescribing bit one on their respective supports and these common data, gives a shattered sample after normalization. When $x\in W$ every mask occurs with those data, so one can include the first coordinate as well.

Conversely suppose $d$ points are shattered. Their full trace gives common data $C$. Every parameter realizing any nonempty trace has these same data. On that fiber each $b_i$ takes at most two values, since $b_i^2-b_i$ is fixed. A mask determines the entire plane on the fiber. Thus at least $2^d-1$ distinct masks occur among at most $2^d$. Since $d\ge2$, this requires both values of $e$ and two distinct masks at some fixed $e$. The lemma applies and gives $C=(x,0)$ for a common $x$ and only valid masks. If $x\notin W$, a losing universal string rules out both masks with that string, anchor one and either value of the free bit. This contradicts the mask count. This proves Theorem 1.

For Theorem 2, a point with $s$ nonzero input coordinates prescribes $s$ bits. It can occur in at most $2^{d-s}$ traces on the sample, since all parameters containing it have the same data and each mask gives just one plane there. Shattering requires $2^{d-1}$ traces containing that point, so $s=1$. Input coordinates of the $d$ points must be different by independence on the full graph. Each point therefore has the form

$$
 \sigma\frac{(e_i,\;\text{block }i\text{ equal to }(a,(x,0)),\;\text{other blocks zero})}
 {\sqrt{1+a^2+\|x\|^2}},
 \qquad a\in\{0,1\},\quad\sigma\in\{-1,1\},
$$

where $e_i$ denotes an input basis vector. Conversely every ordered choice using each coordinate once, with arbitrary signs and labels at any $x\in W$, is shattered by independently matching or flipping the chosen labels. The coordinate permutation, signs and labels are locally constant on this space, by the nonzero input coordinate and division by that coordinate. The same division recovers $x$ continuously and semialgebraically. This gives the asserted homeomorphism, and forgetting the discrete factors gives the stated quotient. To realize a prescribed semialgebraic set use its defining formula for $\psi$ and no universal coordinates. $\square$

## References

1. D. Ganz, [Closed cubes in the real hierarchy and the complexity of geometric matching](https://hexagonmath.org/2612.02200v1), §§14 and 19, 2026.
2. B. Stone, [VC dimension of semialgebraic families](https://github.com/blakestone-x/math/blob/main/Complexity/Schaefer-Cardinal-Miltzow-AOpen5-Mixed-Boolean-Real-VC-Completeness-20261225/prior-correction.md), corrected manuscript, 25 December 2026, priority correction and sections on the mixed prefix and the anchor construction.
