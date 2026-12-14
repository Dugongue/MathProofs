# How much of a parametric complementarity path can monotonicity certify?

## 1. Scope

Take a rational P-matrix $M$ of order $n$ and rational $q$. The equations are $z,w\ge0,\ w=Mz+q,\ z_iw_i=0$. A P-matrix has all positive principal minors and the equations have a unique solution for every right-hand side. See [Coxson](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Morris/Morris1.pdf). [ProofAtlas 309](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks for a polynomial-time algorithm in the bit model under this promise.

One way to control a parametric algorithm is to show that each coordinate moves monotonically, allowing a different sign for each coordinate. See [Megiddo on parametric monotonicity](https://theory.stanford.edu/~megiddo/pdf/monopara.pdf) and [Morris on extended P-pairs](https://www.sciencedirect.com/science/article/pii/S002437959600167X). Morris gives examples precluding a single strict signed step direction. Here we allow arbitrary covers by faces, weak sign constraints and independent signs in each face.

The **upper bound** is a polynomial-time algorithm whenever the line from an easy starting point admits a polynomial-size cover. A bound on the size suffices. The algorithm need not find or even see the cover.

The **lower bound** gives explicit matrices of order $n=7m$ on which **every nonzero real direction** needs at least $2^{m/2}/128$ faces. The bound holds even with overlaps. It applies to adaptive trees that fix complementary choices and stop when all the remaining coordinates are monotone uniformly over their subcube. It does not bound the length of the actual path on any particular input. The examples have positive definite symmetric part. They illustrate why this method can be expensive even on well-behaved instances. The full algorithmic question remains open here.

## 2. The faces and their slopes

Use a line of right-hand sides $q+tp$ for fixed $p$. Each subset $S$ of indices specifies the basis with $w_S=0$ and $z_{S^c}=0$. Let $C_S$ have column $M_i$ at $i\in S$ and $e_i$ elsewhere, writing $M_i$ for column $i$. Define $h(S)=C_S^{-1}p$. Its entries are the slopes of $-z_i$ on $S$ and of $w_i$ elsewhere in the affine basis solution. All $C_S$ are invertible since $\det C_S=\det M_{SS}>0$.

A face fixes an active set $A\subseteq S$ and an inactive set $B$ disjoint from $S$, leaving $F=[n]\setminus(A\cup B)$ free. Call the face **coherent** for $p$ if signs $\sigma_i\in\{-1,1\}$ exist for $i\in F$ such that
$$
 \sigma_i h_i(S)\ge0\qquad\text{for every basis in the face and every }i\in F .
$$
There are no conditions on fixed indices. The test concerns all bases in the face, including those never visited. A cover must include every subset $S$.

Eliminate the active rows. The free matrix and direction become
$$
 N=M_{FF}-M_{FA}M_{AA}^{-1}M_{AF},\qquad
 u=p_F-M_{FA}M_{AA}^{-1}p_A .
$$
Replace $p$ by $q$ in the second formula to get the free intercept. The matrix $N$ is P by the principal determinant quotient. The components $h_F(S)$ are exactly the slopes computed in the reduced system with basis $S\cap F$, by block elimination. Here and throughout empty blocks have the usual zero contribution.

## 3. Upper bound by following the line

**Path lemma.** If a direction has a cover by $L$ coherent faces, a generic parallel line visits at most $\sum_{\rm faces}(|F|+1)\le L(n+1)$ bases with a strictly feasible point. Strict feasibility of a basis means every chosen basic variable is positive.

To prove this, consider one face, ignore the sign restrictions on fixed variables, and solve just its reduced P problem along the whole line. This is a continuous piecewise affine function. Each basis is feasible on a closed interval, possibly unbounded, empty or a point, by affine inequalities. These finitely many intervals cover the parameter line and the formulas agree wherever they overlap by uniqueness. On each piece every free $z_i$ is constant zero or has slope of sign $-\sigma_i$, allowing zero slope. Thus it is monotone on the entire line. Its positivity can change at most once. There are at most $|F|+1$ distinct positivity sets as $t$ increases. Every strictly feasible original basis in this face induces one such positivity set, which determines the original basis uniquely. Sum over the cover. The proof actually bounds strictly feasible bases for any intercept.

**Algorithm.** Given a rational positive starting vector $a$, follow $a+t(q-a)$ from $t=0$ to $1$. For example take $a=\mathbf1$. If $q=a$, stop immediately. Use the same additive perturbation $(\eta,\eta^2,\ldots,\eta^n)$ at both endpoints, for a positive formal infinitesimal $\eta$, preserving the direction. The initial solution has $z=0$. In the current basis compute the first future zero of any decreasing basic variable. If none occurs before the endpoint, finish there. Otherwise switch the choice at the vanishing index and continue.

Here are details concerning degeneracies. Every basic variable is a signed row of $C_S^{-1}$ applied to the perturbed line. No endpoint value is identically zero, and ratios giving two candidate times in the same basis cannot agree as polynomials in $\eta$, by independence of the rows. At a crossing all other basic variables are strictly positive. Switching index $i$ preserves their values at the crossing and reverses the sign of the slope of the vanishing basic variable up to a positive factor. Indeed Cramer's numerator for $h_i$ is unchanged and the determinants have the same sign, while the basic variable changes from $-z_i$ to $w_i$ or conversely in the signed convention. Thus each new basis is strictly feasible on an open interval just beyond the crossing. No such basis recurs by convexity of its feasibility interval. All comparisons agree with evaluation at some sufficiently small positive real $\eta$, since there are only finitely many bases and comparisons.

Take constant terms at the endpoint. Nonnegativity survives this limit and the equations hold, giving the unperturbed solution. Recompute every affine formula from the original data and current subset. Determinant bounds after clearing denominators give polynomial bit length, including the coefficients of all degree-at-most-$n$ event times. Compare by the first nonzero coefficient. Thus the cost is polynomial in input size and $L$. The same proof works from any strictly feasible known starting basis, with starting right-hand side supplied. Existence of a short direction without access to such a start is not an algorithm.

**A sufficient test on a face.** In the free system form a directed graph with source $0$ and arc weights $0\to i$ of weight $u_i$, and $j\to i$ of weight $-N_{ij}$ for $i\ne j$, omitting zeros. If all simple paths from $0$ to each fixed destination have one sign, the face is coherent. In fact, for active set $R$ containing $i$, the numerator of $(N_{RR}^{-1}u_R)_i$ equals
$$
 \sum_{\pi:0\leadsto i}
 \left(\prod_{e\in\pi}\mathrm{weight}(e)\right)
 \det N_{R\setminus V(\pi),R\setminus V(\pi)}
$$
over simple paths with non-source vertices in $R$. In the column replacement determinant follow the cycle containing the replaced column, starting with its $u$ entry. The cycle sign supplies the minus signs on the subsequent edges and the rest of the permutation yields the displayed minor. For inactive $i$, activating just $i$ preserves the sign of $h_i$ by the numerator observation above.

The simple-path sign test is polynomial. Keep exactly those arcs $j\to i$ whose tail is reachable from the source avoiding $i$, so each lies on a simple source path ending at $i$. Demand a sign at each reachable vertex, with source sign positive and the head sign equal to the tail sign times the arc sign. Necessity follows by appending the arc to a simple path avoiding $i$, and sufficiency by multiplication. These are ordinary sign constraints checkable by propagation. Thus a proposed cover given as a branching tree can sometimes be verified without listing all its bases.

## 4. A family with no economical cover in any direction

Partition $n=7m$ indices into $m$ blocks of seven. On each block use the tournament on $\mathbf Z/7$ with $i\to j$ if $j-i$ belongs to $\{1,2,4\}$. Its adjacency matrix $T$ has entry one in **row $j$, column $i$** for this arc. Every four vertices contain a directed triangle. Indeed a tournament without a directed triangle has a transitive order, whose first vertex beats the other three. But the three out-neighbors of each vertex form a directed triangle, by translation of $1\to2\to4\to1$.

Let $c=3/2$, $D$ be block diagonal with blocks $I+cT$, and
$$
 M=D+\mathbf1\mathbf1^t .
$$
Writing transposes with a superscript $t$, the symmetric part of each block of $D$ is $(1-c/2)I+(c/2)\mathbf1\mathbf1^t$. Thus $D,M$ have positive definite symmetric part. This ensures positive principal determinants by interpolation from the identity, since no intermediate real principal matrix can annihilate a nonzero real vector. Even $2M$ has only the entries $2,4,5$. Positive scaling of the entire matrix divides the active components of each $h$ by the scale while leaving the others fixed, preserving the face test.

**An intact block forces zero.** For every coherent face with all seven indices of some block free, the effective direction $u$ of §2 vanishes on **all** free coordinates.

To see this, let $J$ be that block. In the Schur complement,
$$
 N_{JJ}=I+cT+\delta\mathbf1\mathbf1^t,\qquad
 \delta=(1+\mathbf1^t D_{AA}^{-1}\mathbf1)^{-1}>0 .
$$
This follows by solving against the all-ones column in $M_{AA}$. Positivity uses positive definite symmetric part of the inverse, by substituting $y=D_{AA}^{-1}x$ in $x^tD_{AA}^{-1}x$. For each free $k\notin J$ the entries $N_{ak}$ for $a\in J$ are the common number
$$
 \delta(1-\mathbf1^t D_{AA}^{-1}D_{Ak}). \tag{3}
$$
This number never vanishes. Reduce the expression in parentheses modulo three, which is legal since the denominator of $c$ is two and $D_{AA}$ reduces to the identity. The column $D_{Ak}$ reduces to zero, giving residue one.

At the empty free basis, $\sigma_i u_i\ge0$. Four indices in $J$ have a common sign. Take a directed triangle in these four. For each of its arcs $a\to b$, the basis activating just $a,b$ in the free system gives
$$
 (1+\delta)|u_b|\ge(c+\delta)|u_a|.
$$
Indeed this is Cramer's numerator for row $b$ with its allowed sign. Going around the cycle and using $c>1$ forces zero at all three indices.

If $u_k\ne0$ at another index of $J$, choose a triangle vertex $a$ maximizing $N_{ak}$ and let $b$ be its triangle successor. Activate just $a,b,k$. The two Cramer numerators at $a,b$, respectively, are
$$
 u_k[\delta N_{bk}-(1+\delta)N_{ak}],
 \qquad
 u_k[(c+\delta)N_{ak}-(1+\delta)N_{bk}] .
$$
They are nonzero with opposite signs because $N_{ak}\ge N_{bk}>0$. This contradicts the common allowed sign. For $k$ outside $J$, choose any triangle arc $a\to b$. By (3) the two coefficients $N_{ak}=N_{bk}$ are equal and nonzero, even if negative. The same two brackets reduce to $-N_{ak}$ and $(c-1)N_{ak}$, still of opposite signs. Thus $u$ vanishes everywhere, as claimed.


**Counting bases that require many fixed coordinates.** For the block diagonal matrix $D$ let $B_S$ be the complementary column matrix defined just like $C_S$. With $e_S$ the indicator column of $S$ we have
$$
 C_S=B_S+\mathbf1 e_S^t,\qquad
 h(S)=B_S^{-1}(p-\lambda_S\mathbf1),\qquad
 \lambda_S=e_S^t h(S).
$$
In particular $h(S)$ vanishes on a whole block exactly when $p$ is constant there at value $\lambda_S$.

Fix any $p\ne0$. For at least a fraction $1/128$ of all subsets $S$, the vector $h(S)$ has a nonzero entry in at least $m/2$ blocks. This is automatic unless some value $b$ occurs as a constant on strictly more than half the blocks. In that case it suffices to avoid $\lambda_S=b$. If $p=b\mathbf1$, equality would give $h(S)=0$, impossible. Otherwise select one index $i$ with $p_i\ne b$ and fix the mask outside its block arbitrarily. Equality requires
$$
 e_S^t B_S^{-1}(p-b\mathbf1)=b .
$$
The contributions from the chosen block when the local mask is empty or just $\{i\}$ are respectively zero and $p_i-b$, since $D_{ii}=1$. The other blocks contribute identically. Thus at least one of the 128 choices avoids equality, as required.

For each such $S$, consider any coherent face containing it. If every block has a fixed index, the face fixes at least $m$ coordinates. Otherwise there is an intact block. Then $u=0$ by the previous argument and therefore $h_F(S)=0$. Every nonzero entry of $h(S)$ is fixed in the face, requiring at least $m/2$ fixed coordinates. In both cases a face covering even one such $S$ contains at most $2^{n-m/2}$ bases. Dividing the required count $2^n/128$ by this number proves the lower bound, with no disjointness assumption on the cover.

## 5. What this excludes

The lower bound costs no choice of a bad right-hand side. It applies to the matrix for every fixed nonzero direction, even one selected after examining $q$. On the other hand it uses masks that might have no feasible intersection with the desired line. It therefore places no lower bound on actual pivots, adaptive algorithms that exclude unreachable masks, changing direction **between** faces, or other solution methods. The [finite checks](Check.py) exercise weak sign consistency, partial elimination, the counting argument and the path upper bound on small examples.
