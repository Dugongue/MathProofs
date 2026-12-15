# Simultaneous restrictions with shared parameters

Let $E=\bigoplus_i\operatorname{Hom}(V_i,W_i)$ for finitely many finite-dimensional real inner product spaces, with $\|A\|=\max_i\|A_i\|_{\rm op}$. A single $T$ from a nonempty closed convex set $C\subset E$ must fit every block. For a nonempty downward closed family $\mathcal F$ of dimension tuples define
$$
d(A)=\inf_{T\in C}\|A-T\|,\qquad
d_{\mathcal F}(A)=
\sup_{\substack{U_i\le V_i\\ (\dim U_i)_i\in\mathcal F}}
\inf_{T\in C}\max_i\|(A_i-T_i)|_{U_i}\|_{\rm op}.
$$
Zero spaces contribute zero error. Local zero error means approximate fit unless the restricted images are closed, as for subspaces and compact sets.

## A sharp universal criterion

For $0\le m<\dim E$, the following are equivalent.

1. Every such $C$ of affine dimension at most $m$ satisfies $d_{\mathcal F}=d$ identically.
2. For every $m$-dimensional linear family, local zero error implies global zero error for every $A$.
3. The family $\mathcal F$ contains every tuple $r$ with $0\le r_i\le\min(\dim V_i,\dim W_i)$ and
$$
\sum_i r_i(r_i+1)/2\le m+1.
$$

When the only restriction is $\sum_i\dim U_i\le k$, the smallest universal $k$ is the maximum of $\sum_i r_i$ under condition 3. Equivalently it is the length of the longest initial segment of the sorted multiset formed by pooling the lists $1,2,\ldots,\min(\dim V_i,\dim W_i)$ whose sum is at most $m+1$. The cheapest increments respect the order within each list and no other choice of the same number costs less.

**Proof.** The trace pairing identifies the dual norm as $\|S\|'=\sum_i\|S_i\|_*$, where the nuclear norm is the sum of singular values. Each singular vector pair contributes at most its singular value on the operator unit ball, with equality simultaneously by taking the corresponding partial isometries in each block. Write $h_C(S)=\sup_{Y\in C}\langle S,Y\rangle$. The dual objective $\langle S,A\rangle-h_C(S)$ on the dual unit ball is bounded by $d(A)$. For positive distance, separation of $C$ from the open ball about $A$ of that radius gives equality after normalization. For zero distance take $S=0$. Repeating after restriction gives
$$
d_{\mathcal F}(A)=
\max_{\|S\|'\le1,\ (\operatorname{rank}S_i)_i\in\mathcal F}
(\langle S,A\rangle-h_C(S)).
$$
Here a dual operator on $U_i$ extends by zero on its orthogonal complement and every admitted $S$ arises by taking $U_i=\operatorname{im}S_i^*$. The rank condition is closed by downward closure, and the objective is upper semicontinuous on the compact domain.

Take a nearest point $T\in C$, which exists by finite dimensionality. Set
$$
K_T=\{S: \|S\|'\le1,\ \langle S,Y-T\rangle\le0\ \forall Y\in C\}.
$$
A witness attaining the global distance lies in $K_T$, since both inequalities $\langle S,A\rangle-h_C(S)\le\langle S,A-T\rangle\le d(A)$ are equalities. Hence $\langle S,A-T\rangle$ attains $d(A)$ at some extreme point of $K_T$.

Each nonzero extreme point has norm one by scaling. Write $S_i=P_i D_i Q_i^*$ in reduced singular value form with rank $r_i$. Consider symmetric $r_i\times r_i$ matrices $H_i$ subject to $\sum_i\operatorname{tr}H_i=0$ and $(P_i H_i Q_i^*)_i\perp\operatorname{span}(C-T)$. These are at most $m+1$ homogeneous equations. A nonzero solution gives two distinct elements of $K_T$ averaging to $S$ by replacing $D_i$ with $D_i\pm tH_i$, since all nonempty blocks remain positive definite for small $t>0$. Extremality therefore forces the triangular sum in condition 3 to be at most $m+1$. Consequently 3 implies 1, and 1 implies 2.

Suppose a tuple $r$ from condition 3 is missing. Write $R=\sum_i r_i>0$. In each block choose orthonormal coordinates and embed $I_{r_i}$ in the top left corner as $A_i$, with all remaining entries zero. Let $B_0$ be the space of symmetric matrices supported on these corners with total trace zero. Its dimension is $\sum_i r_i(r_i+1)/2-1\le m$. Enlarge $B_0$ to any $m$-plane $B\subset A^\perp$. Then $d(A)=1$ for $C=B$ by the witness $A/R$ and the choice $T=0$. Every allowed test has some $\dim U_j<r_j$. Choose a unit vector $u$ in this domain corner perpendicular to the projection of $U_j$ there. Subtract $Ruu^*$ from the $j$-th corner of $A$, identifying corresponding corner coordinates. The result lies in $B_0$ and fits every tested restriction exactly. This contradicts 2 and proves the criterion.

## The exact constant for a fixed convex family

Let $K_{T,\mathcal F}$ be the subset of $K_T$ with admitted rank tuples. For any $L\ge1$,
$$
d\le Ld_{\mathcal F}\ \text{on }E
\quad\Longleftrightarrow\quad
K_T\subset L\operatorname{conv}K_{T,\mathcal F}\ \text{for every }T\in C.
$$
In particular the errors agree identically exactly when every extreme point of every $K_T$ has admitted ranks.

**Proof.** For sufficiency take $T$ nearest to $A$. On $K_T$ the dual objective is the linear function $\langle S,A-T\rangle$, so the inclusion gives the inequality. Conversely for $X\in E$ and $t\downarrow0$,
$$
\frac{d_{\mathcal F}(T+tX)}{t}\longrightarrow
\max_{S\in K_{T,\mathcal F}}\langle S,X\rangle .
$$
Indeed the objective after division is $\langle S,X\rangle-(h_C(S)-\langle S,T\rangle)/t$. Witnesses in $K_{T,\mathcal F}$ give the lower bound. Maximizers give nonnegative objective and penalty numerator at most $t\|X\|$. Every accumulation point lies in $K_{T,\mathcal F}$ by lower semicontinuity of the penalty and closedness of the rank condition, giving the reverse bound. The unrestricted limit follows identically. Taking limits in the inequality and separating compact convex sets proves necessity. The extreme point assertion follows from the finite-dimensional extreme point theorem and compactness of $K_{T,\mathcal F}$.

For a linear family $C=B$, $K_T$ is the dual unit ball intersected with $B^\perp$, independent of $T$. Thus local zero error implies global zero error for all $A$ exactly when the admitted witnesses span $B^\perp$. A finite constant then exists since the symmetric convex hull contains a relative neighborhood of zero. Its least value for proper $B$ is the supremum over $S\in K_T$ of the minimum cost $\sum_j\|S^{(j)}\|'$ of a finite decomposition $S=\sum_j S^{(j)}$ into admitted ranks in $B^\perp$. This is the gauge of the convex hull, by normalizing each nonzero summand and conversely absorbing convex weights.

## A fixed convex family without finite stability

In one $3\times2$ block, denote entries $T_{11},T_{12},T_{22},T_{32}$ by $a,b,d,c$, respectively. Let $C$ be defined by
$$
a\ge0,\quad b-\lambda^2 c+2\lambda d\le0\quad(\lambda\in\mathbb R),\qquad
-b\le\sqrt a.
$$
This is a closed convex set. Each constraint involves a single column or a single row. Violation of a column condition is detected by restriction to the corresponding coordinate direction. Violation of the row condition $a\ge0,\ -b\le\sqrt a$ is separated from that closed convex planar set by a linear functional on the row, again testing one domain direction. Thus $d_1=0$ implies $d=0$ everywhere.

At $T$ with $(a,b,d,c)=(t^4,-t^2,t^3,t^4)$, $t>1$, the two active smooth convex constraints are $b+d^2/c\le0$ and $-b-\sqrt a\le0$. The normal cone is generated by
$$
N_1=E_{12}+(2/t)E_{22}-t^{-2}E_{32},\qquad
N_2=-E_{12}-(2t^2)^{-1}E_{11}.
$$
Indeed these gradients support $C$ by convexity. A functional outside their positive hull has a separating direction with positive pairing against it and nonpositive pairing against both gradients. Adding a small positive multiple of $E_{11}-E_{22}$ makes both latter pairings strictly negative, giving an inward direction, impossible for a normal. The only nonzero rank-one normals lie on the two rays, by the determinant of the first two rows. Pairing with $E_{22}$ gives at most $2/t$ on their normalized segments. On the full normal unit ball it gives at least
$$
\frac{2/t}{\|N_1+N_2\|_*}
\ \ge\ \frac{2/t}{2/t+3/(2t^2)}.
$$
The exact constant criterion therefore precludes any finite $L$ for this single $C$.

## Graphs of full matrix spaces

Let $D=\operatorname{Hom}(W,V)$, with Frobenius inner product, and $n=\min(\dim W,\dim V)$. Embed $D$ into $\operatorname{Hom}(\mathbb R\oplus W,D\oplus V)$ by $J(T)(s,w)=(sT,Tw)$. For $T\ne0$ the rank is $1+\operatorname{rank}T$ and the nuclear norm equals $\|T\|_{\rm F}+\|T\|_*$ by orthogonality of the two blocks. For $B=J(D)^\perp$, the exact least constant in $d\le Ld_{k+1}$, $1\le k\le n$, is
$$
L=\frac{1+1/\sqrt k}{1+1/\sqrt n}.
$$

**Proof.** Every linear functional on $J(D)$ is $J(T)\mapsto\langle Y,T\rangle$ for some $Y$ with singular values $y_1\ge\cdots\ge y_n$. Its supremum over the admitted dual ball is at most one exactly when
$$
\sum_{i\le k}(y_i-1)_+^2\le1.
$$
Indeed the singular value trace inequality bounds the pairing by the scalar product of the singular values, attained by alignment. The condition on nonnegative decreasing singular values $s_i$ supported in the first $k$ positions is $\sum_i(y_i-1)s_i\le\|s\|_2$, equivalent by Cauchy–Schwarz and the test $s_i=(y_i-1)_+$ on that support. Likewise the supremum on the full dual ball is at most $L$ exactly when $\sum_{i=1}^n(y_i-L)_+^2\le L^2$.

Set $z_i=(y_i-1)_+^2$, and increase every tail entry $i>k$ to $z_k$. The resulting upper bound for the latter sum is convex in the first $k$ entries, since $z\mapsto(\sqrt z-(L-1))_+^2$ has nondecreasing derivative on the positive half-line. On $z_1\ge\cdots\ge z_k\ge0,\ \sum_{i\le k}z_i\le1$, it suffices to check zero and vectors with the first $j$ entries $1/j$ and the rest zero. These generate the simplex by weights $j(z_j-z_{j+1})$ with $z_{k+1}=0$ for this formula only. For $j<k$ the value is at most one. At $j=k$ it is $n(1/\sqrt k-L+1)^2=L^2$. Equality holds for all $y_i=1+1/\sqrt k$, giving sharpness by separation. Thus rank two suffices for exact zero detection, although all $n+1$ directions are necessary for equality of the errors.

# Infinite systems with finitely many free directions

Let $I$ be an arbitrary index set and $V_i,W_i$ arbitrary real Hilbert spaces. In the space of uniformly bounded tuples of bounded linear maps $V_i\to W_i$, with supremum operator norm, take a nonempty closed convex correction set $C$ of finite affine dimension at most $m$. Assume the ambient dimension exceeds $m$. Define the local errors as before, using finite-dimensional tests $U_i$ with finite support. For every nonempty downward closed collection of finite test dimension profiles, the very same three conditions in the simultaneous restriction theorem are equivalent. In condition 3 every required tuple is automatically finitely supported.

**Proof.** The missing-profile construction uses only finitely many finite corners. Its trace functional $A/R$ acts by the sum of the finitely many corner pairings, has norm one and extends the lower bound. Its kernel still has dimension at least $m$, permitting the enlargement of $B_0$.

For the upper bound assume every required profile is admitted. Let $a<d(A)$ with $a\ge0$. The constraints
$$
\|(A_i-T_i)v\|\le a,\qquad i\in I,\quad v\in V_i,\quad\|v\|=1
$$
have no simultaneous $T\in C$. Finitely many evaluation maps $T\mapsto T_i v$ separate the linear span of $C-C$, by repeatedly reducing the common kernel dimension. Their combined map is bounded below on this finite-dimensional span whenever it is nonzero. Hence the subset of $C$ satisfying this finite list of constraints is bounded, closed and compact. Adding finitely many further constraints suffices to make it empty by the finite intersection property.

Take for each appearing index the span of its listed vectors, and as codomain the span of their images under $A_i$ and a basis of the coordinate projection of $\operatorname{span} C$. Restriction of $C$ is closed because the separating evaluations give a continuous inverse on its affine hull. The resulting finite problem has distance strictly greater than $a$ by attainment. Its triangular profile bound therefore supplies an admitted test with error greater than $a$. The bound also follows directly by taking the full rank profile if the restricted ambient dimension does not exceed $m$, since then $\sum_i r_i(r_i+1)/2\le\sum_i(\dim V_i')(\dim W_i')$ for the restricted spaces. Extending the test by zero leaves its error unchanged, and taking $a\uparrow d(A)$ proves the claim.

An individual extremal test need not exist. For $C=\{0\}$ and the diagonal map $e_j\mapsto(1-1/j)e_j$ on $\ell^2(\mathbb N_{\ge1})$, the distance is one but every finite-dimensional restriction has norm strictly below one by compactness of its unit sphere and strict contraction of each nonzero vector.

The finite parameter hypothesis cannot simply be removed. Take countably many scalar blocks, $C=c_0\subset\ell^\infty$, and $A$ constantly one. Every finite test can be fitted by a finitely supported correction while the global distance is one.

# Complex-linear correction spaces separate two thresholds

Assume now that each $V_i,W_i$ is a finite-dimensional complex Hilbert space and $E$ is the finite product of complex-linear map spaces. Use the maximum operator norm as before. Let $B$ run over complex subspaces of complex dimension $m<\dim_{\mathbb C}E$. For a downward closed nonempty collection $\mathcal F$ of dimension tuples the following criteria are sharp. All ranks and dimensions in the tuples are complex, with $0\le r_i\le\min(\dim V_i,\dim W_i)$.

* Local zero error implies global zero error for every $B,A$ precisely when $\mathcal F$ contains every tuple satisfying $\sum_i r_i(r_i+1)/2\le m+1$.
* Local error equals global error for every $B,A$ precisely when $\mathcal F$ contains every tuple satisfying $\sum_i r_i^2\le 2m+1$.

For example, in one $3\times3$ block and $m=4$, testing all complex planes suffices for exact solvability. Recovering every error requires the entire space.

## Zero detection

Write $N=B^\perp$ for the Hermitian annihilator, equivalent to the real annihilator under the real part of the trace pairing because $iB=B$. Zero detection means precisely that $N$ is spanned over $\mathbb C$ by its admitted rank tuples, by the same restriction argument as over the reals.

We need the elementary bound that a complex linear space $L$ of nilpotent $r\times r$ matrices has dimension at most $r(r-1)/2$. For $r=1$ this is immediate. For $r>1$, fix a nonzero $v$ and set $q=\dim Lv$. The subspace $L_0$ killing $v$ has codimension $q$ and induces a nilpotent matrix space on the quotient by $\mathbb Cv$.

The kernel of this quotient representation consists of maps $v f$ with $f(v)=0$. Since $\operatorname{tr}(XY)=0$ for $X,Y\in L$ by expanding $\operatorname{tr}((X+Y)^2)=0$, such an $f$ also kills $Lv$. Nilpotence gives $Lv\cap\mathbb Cv=0$. The kernel therefore has dimension at most $r-1-q$. Induction gives
$$
\dim L\le q+(r-1)(r-2)/2+(r-1-q)=r(r-1)/2.
$$

Suppose the admitted witnesses fail to span $N$. Choose a complex linear functional $f$ on $N$ vanishing on them but nonzero on some $S$. Normalize $f(S)=1$, minimizing the sum of ranks $r_i=\operatorname{rank} S_i$ among such witnesses. Let $M$ be the product of square corners supported on the row and column spaces of the $S_i$, so $S_i$ is invertible on every nonempty corner. The space $H=M\cap N\cap\ker f$ has complex dimension at least $\sum_i r_i^2-m-1$, interpreting $f$ on $M\cap N$. For every $X\in H$ and $z\in\mathbb C$, each nonempty corner of $S+zX$ is invertible by minimality. Thus $S_i^{-1}X_i$ has no nonzero eigenvalue and is nilpotent. Applying the bound to each projected space yields
$$
\sum_i r_i^2-m-1\le\dim H\le\sum_i r_i(r_i-1)/2.
$$
The tuple $r$ therefore satisfies the first threshold but is inadmissible.

Conversely take an omitted tuple satisfying the first threshold. Embed $I_{r_i}$ in each selected corner and write $A$ for this tuple of identities extended by zero. Take $B_0$ to consist of lower triangular matrices on the corners with total trace zero and zero elsewhere. Then $\dim_{\mathbb C}B_0=\sum_i r_i(r_i+1)/2-1\le m$. Enlarge to an $m$-plane $B\subset A^\perp$. Every witness in $B^\perp$ compresses on these corners to upper triangular matrices with one common diagonal scalar. If this scalar is nonzero, every block has rank at least $r_i$, preventing admission. Thus all admitted witnesses pair to zero with $A$, yet $A\in B^\perp$ is nonzero.

## Equality of errors

Use the real part of the trace pairing. The dual norm and restriction formulas carry over unchanged. For an extreme dual witness the Hermitian perturbations $H_i$ of its positive singular value blocks have real dimension $\sum_i r_i^2$. Orthogonality to $B$ imposes at most $2m$ real equations and preserving total trace adds one. The perturbation argument therefore gives the second threshold.

For sharpness fix an omitted tuple satisfying the second threshold and let $A$ be the same corner identity tuple. Let $H_1,\ldots,H_s$ be a real basis of the Hermitian matrices on these corners with total trace zero, where $s=\sum_i r_i^2-1\le2m$. Append a zero matrix if $s$ is odd. Take the complex span of the pairs $H_1+iH_2,H_3+iH_4,\ldots$, and enlarge it to an $m$-plane $B\subset A^\perp$.

The unrestricted distance is one by $T=0$ and $S=A/\sum_i r_i$. Any dual unit witness attaining one against $A$ must be positive semidefinite and supported on the selected corners. Indeed each positive singular value term must saturate the real pairing against the corresponding partial identity, forcing its two singular vectors to lie in the matched corners with equal coordinates. For such witnesses the pairing with each $H_j$ is real, so orthogonality to the paired generators forces orthogonality separately to all the $H_j$. Thus $S$ is the unique maximizer. Its tuple is omitted and the admitted set is compact, proving a strict error gap.

## A dimension-only stability bound at the zero threshold

The first criterion is also equivalent to the existence of a single $L_m<\infty$ with $d\le L_m d_{\mathcal F}$ for every choice of blocks, every $m$-plane and every input, provided the first profile condition is imposed in each system.

To see this, for a tuple of positive ranks with $\sum_i r_i^2\le2m+1$, consider subspaces of $\bigoplus_i M_{r_i}(\mathbb C)$ of dimension strictly greater than $\sum_i r_i(r_i-1)/2$. Each contains a tuple $Y$ with $\max_i\|Y_i\|_{\rm op}=1$ and some nonzero eigenvalue in a block, by the nilpotent space bound. There is a positive uniform lower bound $c_m$ on the magnitude of the eigenvalue one can obtain. Otherwise take subspaces of fixed dimension for a fixed tuple tending to a limit in the compact Grassmannian. Every norm-one element of the limit is a limit of norm-one elements of those subspaces by orthogonal projection and normalization. Continuity of spectral radius would make every block nilpotent throughout the limit, a contradiction. There are only finitely many tuples of positive ranks and dimensions to consider.

Fix $A$ of positive distance and a norm-one extreme global witness $S$ in the dual ball of $N$. Let $f(X)=\operatorname{tr}(A^*X)$, summed over the blocks. Its real part at $S$ is $d(A)$. Whenever the current tuple is inadmissible, discard zero corners and take $H=M\cap N\cap\ker f$ as above. The first profile condition gives
$$
\dim H\ge\sum_i r_i^2-m-1>\sum_i r_i(r_i-1)/2 .
$$
The same dimension holds for the space of tuples $Y_i=S_i^{-1}X_i$, $X\in H$, computed on the current corners. Choose such $Y$ with maximum operator norm one and an eigenvalue $|\lambda|\ge c_m$. Then $S-X/\lambda$ preserves $f$, stays in $N$, does not increase any rank and decreases at least one. Its dual norm is at most $(1+1/c_m)\|S\|'$ by $\|S_iY_i\|_*\le\|S_i\|_*\|Y_i\|_{\rm op}$. The initial rank sum is at most $2m+1$ by the Hermitian perturbation argument. Hence after at most that many steps we have an admitted witness with unchanged pairing and norm at most $(1+1/c_m)^{2m+1}$. Normalizing it proves the assertion. Conversely a finite uniform bound implies zero detection.
