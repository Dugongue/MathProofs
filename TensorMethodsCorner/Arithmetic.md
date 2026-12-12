# Rank-one decoding in any associative algebra with identity

Let $A$ be an $n$-dimensional unital associative algebra over $F=\mathbb F_q$, given by structure constants. Write $L_a(x)=ax$, $R_b(x)=xb$. For a received linear map $B$, compute

$$
\mathcal L(B)=\{a\in A \mid \operatorname{rank}(B-L_a)\le1\}.
$$

**Theorem.** Emptiness is decidable in deterministic polynomial time in $n,\log q$. Finding one solution when it exists and counting all solutions take expected polynomial time with zero error. Listing takes expected time polynomial in $n,\log q$ and the output size. Assume a standard explicit finite field with polynomial-time arithmetic and uniform random sampling. The identity can be found by linear equations. The [previous list bound](../TensorMethodsIntegerOrbits/Arithmetic.md) needed a commutative Frobenius algebra. This algorithm needs neither hypothesis.

## A commutator reduces the search

Compute $K_b=BR_b-R_bB$ for each basis element $b$. The central observation is that the unknown $L_a$ commutes with every $R_b$. Thus for any candidate with nonzero error $E=B-L_a=u v$, with $u$ a column and $v$ a row,

$$
K_b=u(vR_b)-(R_bu)v.
$$

Take any nonzero $K=K_b$. A zero error is now impossible. Rank greater than two rejects immediately.

**Rank one.** Either $u,R_bu$ are dependent or $v,vR_b$ are dependent, as otherwise the displayed map has rank two. In the first case the columns of $E$ lie in the column line of $K$. In the second case the rows lie in the row line of $K$. These are two linear systems in $a$. Conversely either containment guarantees rank at most one. Count the union of the two affine spaces by inclusion-exclusion. Enumerate each by a basis, skipping members of the first when traversing the second.

**Rank two.** The column and row planes of $K$ contain the columns and rows of $E$, respectively. Impose both conditions linearly. The resulting affine space of $a$'s has dimension at most two, since $E(1)=B(1)-a$ belongs to the fixed column plane. A map in this space factors through the quotient by $\ker K$ into $\operatorname{im} K$. Both have dimension two. The last test is therefore the vanishing of a single two-by-two determinant in the affine parameters.

An empty slice rejects and a point needs one test. On a line the determinant has degree at most two. Handle the identically zero polynomial separately. Otherwise the degree of its gcd with $X^q-X$ counts field roots, computed by modular powering. This suffices for deterministic emptiness.

**A plane always has a known solution.** As $a$ varies on the plane, $E(1)$ fills the entire column plane. Consequently $1\notin\ker K$ and the parameter $a=B(1)$ yields a map killing the nonzero class of $1$ in the domain quotient. Its determinant vanishes.

Translate that solution to the origin. The equation becomes $H_2(x,y)+H_1(x,y)=0$ with homogeneous parts. If $H_1\ne0$, each projective direction $v$ with both parts nonzero gives precisely the nonzero solution $-H_1(v)v/H_2(v)$. Common zero directions give all $q-1$ nonzero multiples. All others give none. If $H_1=0$, only zero directions of $H_2$ contribute nonzero solutions. Handle the all-zero equation directly. Projective zeros are found by the preceding univariate test at $(1,t)$ and a check at $(0,1)$. Counting uses only these exceptional directions and their intersections. For listing, scanning $q+1$ directions when $H_1\ne0$ is output-sensitive, since at least $q-2$ directions contribute or $H_2$ vanishes identically and the solution set is a line. When $H_1=0$, enumerate only the roots unless the equation is identically zero.

## When all commutators vanish

Then $B=L_{B(1)}$ by applying $BR_x=R_xB$ to the identity. One solution is immediate. The remaining differences $h\ne0$ satisfy $hA=Fh$. These are exactly the common eigenvectors of the right multiplication matrices. No simultaneous diagonalization assumption is needed.

Start with $A$. For each successive matrix, intersect each current subspace with each of its field eigenspaces, keeping only nonzero intersections. The kept spaces form a direct sum at every stage, by induction using independence of distinct eigenspaces within each parent. Thus at most $n$ survive per step. At the end add one for zero and $q^{\dim W}-1$ for each retained space $W$, and translate the union by $B(1)$.

The only randomized primitive needed here is [finite-field factorization](https://shoup.net/ntb/ntb-b1.pdf) to extract roots for witnesses and eigenspaces. All systems have polynomial size, and the output counts have at most $1+n\log_2 q$ bits. The proof does not assume a deterministic polynomial-time factoring oracle.

## Tests and context

Direct enumeration of the small affine slices can be used to audit the reduction. The checks compare against brute-force rank tests on every received matrix for dual numbers over fields of sizes 2 and 3, the upper triangular two-by-two algebra over $\mathbb F_2$, and $\mathbb F_2[x,y]/(x,y)^2$. It also checks all 226 residuals of rank at most one for the full two-by-two matrix algebra over $\mathbb F_2$. These tests cover noncommutative multiplication, non-Frobenius multiplication and all four possible slice types (empty, point, line, plane). They do not implement the fast finite-field factoring step.

[Low displacement rank](https://pmc.ncbi.nlm.nih.gov/articles/PMC6534145/) and [rank-metric decoding](https://arxiv.org/abs/2203.12384) motivate the method. The candidate contribution is the explicit reduction from an arbitrary regular multiplication code to two affine spaces or one low-dimensional determinant, including the guaranteed rational point in the plane case. Priority is unverified.
