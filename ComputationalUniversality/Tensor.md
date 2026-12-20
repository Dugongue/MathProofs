# Constant-gap border rank on smooth hypersurfaces in every odd degree

## Main result

For each fixed odd integer $d\ge3$ there is a constant $\gamma_d>1$ such that the following promise distinction is NP-hard for a fully specified symmetric zero-one array $T$ of order $d$ and an integer $r$.

* The complex symmetric border rank is at most $r$.
* The complex ordinary border rank is greater than $\gamma_d r$.

The homogeneous polynomial $T(x,\ldots,x)$ defines a **smooth projective hypersurface** over the complex numbers in both cases. Its integral model has smooth reduction modulo 2. All pure diagonal entries are one and the number of nonzero array entries is linear in the dimension of a single mode.

In degree three the affirmative bound even holds for the real Euclidean symmetric border rank. At any fixed odd degree one can have this stronger affirmative bound with a fixed finite alphabet of nonnegative integers in place of the binary alphabet, retaining smoothness and sparsity. Consequently the promise gives hardness for both ordinary and symmetric border ranks over the respective fields.

The statement concerns a smooth input hypersurface. It places no smoothness requirement on a secant variety or on a scheme witnessing a decomposition. The mechanism adds a pure power to control the reduction at 2 and chooses moments so that one block of the gradient becomes diagonal there. This costs only a constant in the approximation argument.

We give the reduction in full. It uses the common-subspace method of [D. Ganz, Theorem 2.3](https://hexagonmath.org/pdf/2612.02657v1#page=10), proved here in the needed ordinary border case. The six-row choice has a precedent in [Bekker and ten Berge on factor analysis](https://www.sciencedirect.com/science/article/pii/S0024379596003631). Our complexity input is the bounded-occurrence gap theorem recalled by [Feige, Theorem 1](https://thibaut.horel.org/submodularity/papers/feige1998.pdf#page=7).

## 1. A smooth encoding of the diagonal problem

For a symmetric matrix $A$ of order $n$ write
$$
 b_K(A)=\min_{S\subseteq[n],\,D\text{ diagonal}}
      \big(n-|S|+\operatorname{rank}_K(A_{SS}-D)\big).
$$
In the geometric construction $A$ is a simple graph adjacency matrix. Let $d=2s+1$. Choose $\mu_j$ for $0\le j\le2s-2$ to be one for $j\in\{0,s-1\}$ and zero elsewhere. The Hankel matrix $H=(\mu_{i+j})_{0\le i,j<s}$ is invertible, by its antidiagonal. In the real version with $s>1$ add to each $\mu_j$ the integer $2M\sum_{a=1}^s a^j$ for a sufficiently large fixed positive integer $M$. The resulting $H$ is positive definite since the added matrix is a positive multiple of a Vandermonde Gram matrix. For $s=1$ keep $\mu_0=1$ in both versions.

Use the form in $n+1$ variables
$$
 F_A=z^d+\sum_{i=1}^n\sum_{j=0}^{2s-2}\binom dj\mu_j x_i^{d-j}z^j
          +\binom d2 z^{d-2}x^\top A x .
$$
In the symmetric array convention a mixed term with $d-2$ copies of $z$ and two distinct other indices has entry $A_{ij}$. Thus the stated alphabet and pure entries in the binary version follow directly. The number of nonzero entries is $O_d(n+|E|)$.

**Smoothness.** In characteristic two the entire last polynomial term vanishes because $A$ is symmetric with zero diagonal. The mixed moment of index $j=s-1>0$ has derivative coefficients $d\binom{2s}{j}$ in $x_i$ and $d\binom{2s}{j-1}$ in $z$. Odd lower indices give zero modulo two by $(1+t)^{2s}=(1+t^2)^s$. If $j$ is odd then all $x_i$ derivatives are $x_i^{2s}$, and their vanishing leaves $z^{2s}$ in the $z$ derivative. If $j$ is even then the $z$ derivative is $z^{2s}$, and setting $z=0$ leaves all $x_i^{2s}$. At $s=1$ there is no mixed moment. Thus there is no common projective gradient zero over the algebraic closure of the residue field. The integral resultant of the derivatives is consequently odd, proving the assertion in characteristic zero as well.

### Lower bound

We claim $\underline R_{\mathbb C}(F_A)\ge ns+b_{\mathbb C}(A)$. Ordinary border rank allows sums of arbitrary nonsymmetric simple tensors in the limit. For complex tensors polynomial parametrization and constructibility give the same closure in the Euclidean and Zariski topologies.

Group the slots as $1,s,s$, and restrict the first to contractions by $(y,0)$, with zero $z$ coordinate. In each of the two large groups take the $ns$ coordinate tuples $x_i^{s-j}z^j$ with $0\le j<s$, meaning a single ordered tuple with the indicated counts. In the row group retain also $z^s$. Such grouping and restriction take a simple tensor to a simple tensor or zero. Right multiply the columns by $I_n\otimes H^{-1}$. The leading block is now
$$
 M(y)=\operatorname{diag}(y)\otimes I_s .
$$
Indeed the leading entries use at least three non-$z$ slots. The last row before normalization on block $i$ is $(y_i c^\top+(Ay)_i e^\top)H^{-1}$, where $e$ is the last basis vector and $c_j=\mu_{s+j}$ for $j<s-1$, $c_{s-1}=0$. Subtract its value at $\mathbf1$ times the top rows. The new last row has block
$$
 w_i(y)=((Ay)_i-y_i(A\mathbf1)_i)e^\top H^{-1}.
$$

Write the original border rank as $ns+k$, with $k\ge0$ by the invertible leading block at the reference. If $k\ge n$ the bound holds. Otherwise take approximating sums with at most $ns+k$ terms and omit zero terms. For each approximation choose a reference tending to $\mathbf1$ where every nonzero first factor evaluates nontrivially. Normalize the top block there to identity and the last row to zero by row operations tending to the identity. Absorb reference evaluations into the other factors. The resulting top and last rows are $P D(y) C$ and $pD(y)C$, where $D$ is diagonal with reference value identity, $PC=I$ and $pC=0$. Then $I-CP$ has rank at most $k$. The kernel of $y\mapsto pD(y)(I-CP)$ contains an $(n-k)$-plane. On that plane $pD(y)=pD(y)CP$, so commutation of diagonal matrices yields the identity $w(y)M(t)=w(t)M(y)$ for the approximating blocks.

Pass to a convergent subsequence of planes in the complex Grassmannian. The identity is closed on pairs in the plane, so for the limiting plane
$$
 (Ay)_i t_i=(At)_i y_i
$$
for every $i$, since $e^\top H^{-1}\ne0$. Let $S$ be its support. For each $i\in S$ the functional $(Ay)_i$ is proportional to $y_i$ there. The plane lies in the kernel of a diagonal change of $A_{SS}$ in the supported coordinates, proving $b_{\mathbb C}(A)\le k$.

### Upper bound

Suppose $A-D$ has real rank $b$ for a real diagonal $D$, with no deletions. We prove the symmetric border upper bound $ns+b+2$, over $\mathbb C$ in the binary version and over $\mathbb R$ in the positive definite version.

For each axis $i$ append the moment $\mu_{2s-1}=D_{ii}$. On polynomials of degree below $s$ let the bilinear form on the monomial basis have matrix $H$. Define a self-adjoint operator $B$ by
$$
 \langle X^j,BX^\ell\rangle=\mu_{j+\ell+1}\qquad (0\le j,\ell<s).
$$
It shifts $X^\ell$ to $X^{\ell+1}$ for $\ell<s-1$. Thus $\langle 1,B^j1\rangle$ agrees with the moments through $2s-1$, distributing the powers across the pairing. Extend the moments through $d$ by this formula. In the positive definite case orthogonal diagonalization writes these extended moments as $\sum_{\nu=1}^s a_\nu u_\nu^j$. In the complex case use the same argument for simple spectrum, since distinct eigenvectors are orthogonal and a full orthogonal basis for a nondegenerate bilinear form has nonzero norms. Simple spectrum is dense among these self-adjoint operators by the discriminant polynomial, nonzero on a diagonal example in an orthonormal basis. Approximate the operator and take limits of its moments.

Hence the extended form on this axis is a limit of $s$ weighted powers $(x_i+u_\nu z)^d$. After subtracting all extended forms the remainder is
$$
 \binom d2 z^{d-2}q + d z^{d-1}L+c z^d,\qquad q=x^\top(A-D)x
$$
for some linear form $L$ and scalar $c$. In particular the added pure power costs nothing beyond adjusting $c$. For inertia $(p,q_-)$ of the quadratic take $b+1$ nonzero real weights $a_j$, with $p+1$ positive and $q_-$ negative, summing to one. The diagonal weight form on $\sum_j a_j v_j=0$ has inertia $(p,q_-)$ since the complementary all-ones line is positive. By congruence choose linear forms $v_j$ in that hyperplane with $\sum_j a_j v_j^2=q$. The remainder is
$$
 \lim_{\epsilon\to0}
 \left[\epsilon^{-2}\sum_j a_j(z+\epsilon v_j+\epsilon^2 L)^d
             +(c-\epsilon^{-2})z^d\right].
$$
Weights can be absorbed into powers since $d$ is odd. Adding the approximations proves the bound.

## 2. A six-row choice that tolerates deletions

Let $U$ have rows $u_i=(1,i,i^3)$ for $1\le i\le6$, and put $P=U(U^\top U)^{-1}U^\top$. Any three rows are independent, since a nonzero polynomial in $1,x,x^3$ cannot have three distinct positive roots. The six outer products $u_i^\top u_i$ form a basis of symmetric matrices of order three. Their evaluation matrix uses powers $0,1,2,3,4,6$, and a degree-six polynomial with those six roots has a nonzero degree-five coefficient unless identically zero.

At cost at most three the only diagonal completions of $P$ are $P$ and $P-I$, with no deletions, even over $\mathbb C$. To prove this let $j$ coordinates be deleted and let $q_0$ retained diagonal entries be unchanged. Every principal submatrix of size at most three is invertible by the real positive definite Gram representation and independence. If $q_0\ge3$, eliminating three unchanged entries forces all others by Schur complementation and leaves no budget for deletion. If $0<q_0<3$, eliminate the unchanged block from both matrices. The difference of the Schur complements has rank $6-j-q_0$, whereas their ranks sum to at most $6-j-2q_0$, impossible. For $q_0=0$, the change $D'$ on the retained set $S$ is invertible. The nullity of $D'+U_S(U^\top U)^{-1}U_S^\top$ equals the nullity of $U^\top U+U_S^\top(D')^{-1}U_S$ by block elimination. It must be at least three, so independence of the six outer products forces $S=[6]$ and $D'=-I$. Both choices work by idempotence.

Write $B=P_{[5],[5]}$, $v=P_{[5],6}$ and $\lambda=P_{66}$. The cost of $B$ is three since cost two would contradict the preceding result by deleting the sixth row. At cost three, if the retained part of $v$ lies in the column space of the retained completion, append it as a sixth column and matching row with diagonal chosen to preserve rank. The preceding result forces no deletions and sixth diagonal $\lambda$ or $\lambda-1$. Both arise over the reals. This gives a bit shared by all uses of that column.

## 3. From a satisfiability gap to a diagonal gap

By the cited bounded-occurrence theorem it is NP-hard to distinguish satisfiable 3-CNF formulas from those where every assignment violates at least $\eta m$ of the $m$ clauses, for fixed positive $\eta$ and an absolute occurrence bound. Write literals as $b_i$ or $1-b_i$. In each clause equate their sum to $1+s+t$ for fresh bits $s,t$. This is feasible exactly when the clause holds. The resulting equations $\sum_i a_{ji}b_i=t_j$ have bounded support, bounded integer coefficients and bounded variable occurrence $D_0$. Drop unused variables. Every negative assignment still violates at least $\eta m$ equations.

Give each bit one five-row block $B$. Add probes $X_j,Y_j$ for each equation. When $a_{ji}\ne0$ their columns on block $i$ are $v,a_{ji}v$, and otherwise both are zero. Denote the multipliers of $v$ by $c_{ip}$. Put the entry between $X_j,Y_j$ equal to $\lambda\sum_i a_{ji}-t_j$. For every other pair of distinct probes $p,q$, for each original block $i$ with $a=c_{ip}c_{iq}\ne0$, add one private copy of $B$ with multipliers $1,a$ at these probes and zero elsewhere. Set the entry of this pair to $\sum_i c_{ip}c_{iq}(2\lambda-1)$ summed over original blocks. Keep different blocks mutually uncoupled. This defines a symmetric rational matrix $Q$ with $M=O(m)$ blocks, bounded row support and fixed finite coefficient alphabet.

A satisfying assignment uses sixth diagonal $\lambda-b_i$ on original blocks and the complementary bit on each private block. Every probe extends in the column span, with the given mutual entries by the equations and the complementary contributions. Fill the probe diagonals accordingly. This gives a real rank-$3M$ completion without deletion.

Conversely suppose the complex cost is $3M+h$. Write the retained completed matrix as
$$
 \begin{pmatrix} A&L\\ L^\top&C\end{pmatrix}
$$
with $A$ the block sum of retained completions. At most $h$ blocks exceed their floor of three including local deletions, and at most $h$ probes are deleted. By congruence within each block split off its nonsingular part. Write $G$ for the symmetric generalized inverse obtained by inverting those parts and using zero on the remaining coordinates, transported back. After eliminating the nonsingular parts the remaining matrix has a zero top block, coupling $L'$ from the null directions, and bottom block $C'=C-L^\top G L$. Its rank is at most $h$. The ranks of $L'$ and $C'$ are therefore at most $h$ each. Their row supports have bounded size $D_1$, since the block operations involve at most five coordinates and the correction connects only probes touching a common block. Each matrix has at most $D_1 h$ nonzero columns by taking a row basis.

Discard equations with a missing probe or a nonzero probe column in either residual, and those touching original blocks above their floor. At most $(1+2D_1+D_0)h$ equations are lost. On each surviving occurrence, the zero $L'$ column of $X_j$ puts the retained $v$ in the block image. Section 2 forces an undeleted bit with $v^\top G_i v=\lambda-b_i$ for the block inverse $G_i$. This value is shared by all occurrences. The zero entry of $C'$ on each surviving equation pair gives the required equation, since no private block touches both probes of that pair. Fill unused bits arbitrarily. Hence in the negative case $h\ge\eta m/(1+2D_1+D_0)$.

## 4. Removing weights and concluding

Clear the fixed common denominator by scaling $Q$, which preserves the cost. Replace one unit of weight $-\sigma$ with $\sigma=\pm1$ on an old pair by three new indices with mutual off-diagonals $\sigma$, each joined by ones to both endpoints and zero elsewhere. Remove the indicated unit from the old pair. This raises the optimum by exactly one. Indeed completing the triple by $\sigma\mathbf1\mathbf1^\top$ contributes the Schur correction $-\sigma ww^\top$ where $w$ indicates the retained endpoints. Old diagonal changes are free. This proves the upper bound and lifts real completions with no deletions.

For the reverse, the private cost including deletions is at least one. Equality requires the full rank-one completion just given, since three nonzero off-diagonals of a symmetric rank-one triple determine its diagonal. Let $A_0$ be the retained private block, $u$ its all-ones column and $R$ the retained old block with the chosen diagonal after removing the unit. If $u$ belongs to the image of $A_0$, elimination contributes $-\beta ww^\top$ for some scalar $\beta$. At cost one $\beta=\sigma$. At higher cost the change from the desired correction has rank at most one, covered by the excess. The case $w=0$ is immediate. Otherwise, if $u$ is outside the image, split off the nonsingular part. A private radical direction pairs nontrivially with a single old direction complementary to $\ker w^\top$. These two directions give an invertible pivot with zero private diagonal. Eliminating it leaves the old restriction to $\ker w^\top$ unchanged because the remaining old directions couple only to the old member of the pivot and the corresponding inverse diagonal is zero. The resulting total rank is
$$
 \operatorname{rank} A_0 +2+\operatorname{rank}(R|_{\ker w^\top}).
$$
The last two summands bound the rank of $R-\sigma ww^\top$ by restoring a row and column. This proves the reverse bound in every case.

Replace each integer off-diagonal weight by the required number of private triples. Any negative entries now lie on private triangles. Replace each such negative edge by a positive triple. This produces a simple graph adjacency matrix $A$ of order $n$, with $g$ triples used in total. All degrees remain bounded and $n,g=O(m)$ because the expansion per edge at both stages is bounded.

Finally take $F_A$ of §1 with
$$
 r=ns+3M+g+2 .
$$
For a satisfiable input there is a real diagonal correction of rank $3M+g$ without deletion, giving the affirmative bound. Otherwise ordinary complex border rank is at least
$$
 ns+3M+g+\frac{\eta m}{1+2D_1+D_0}.
$$
Since $r=O_d(m)$ a fixed $\gamma_d>1$ works for sufficiently large instances. Taking a fixed number of disjoint copies of the original formula at the outset removes the small-size exception and preserves the gap. All transformations have polynomial size. This proves the theorem. $\square$

The result addresses smoothness of the given projective hypersurface, even with good reduction at 2. It makes no assertion about border rank over a finite field, or about the even-degree case.
