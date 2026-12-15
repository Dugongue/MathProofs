# A two-dimensional factor separates detection from exact error

Let $D=\mathbb C^d$, $K=\mathbb C^n$ with $d\ge1$ and $n\ge2$. The candidate responses on $D\otimes K$ are $T\otimes I_K$, with one common matrix $T$ on $D$. For a target operator $A$ put
$$
 e(A)=\min_T\|A-T\otimes I_K\|_{\rm op},\qquad
 e_k(A)=\sup_{\dim U\le k}\min_T\|(A-T\otimes I_K)|_U\|_{\rm op}.
$$
All subspaces and operators are complex. The answer $T$ can depend on $U$. Write $h(d,n)$ for the least $k$ giving $e_k=e$ on every target. This measures how many simultaneous probes recover the full distance to the allowed responses.

**Theorem.** The following hold for all $d,n$ as above.
$$
 e_1(A)\le e(A)\le \frac{n^2-1}{2\lfloor n^2/4\rfloor}\,e_1(A)\le 2e_1(A),
 \qquad
 d\le h(d,n)\le \lfloor\sqrt{2d^2+1}\rfloor .
$$
The upper bound on $h$ is attained for every $d$ when $n$ is sufficiently large. For $n=2$ the approximation factor displayed is $3/2$ independent of $d$, although exact recovery needs at least $d$ probes. We make no assertion of sharpness for the displayed approximation factor.

## 1. Extreme witnesses

Use the trace inner product with its real part for separation. The annihilator of the response space is
$$
 C=\{S: \operatorname{Tr}_K S=0\}=M_d(\mathbb C)\otimes\mathfrak{sl}_n(\mathbb C),
$$
where $\operatorname{Tr}_K$ sums diagonal $d\times d$ blocks in an orthonormal basis of $K$. Write $\|\cdot\|_*$ for the nuclear norm, the sum of singular values, and $B=\{S\in C: \|S\|_*\le1\}$.

By duality of the operator and nuclear norms and separation from the response subspace,
$$
 e(A)=\max_{S\in B}\operatorname{Re}\operatorname{tr}(S^*A),\qquad
 e_k(A)=\max_{S\in B,\ \operatorname{rank}S\le k}\operatorname{Re}\operatorname{tr}(S^*A).
$$
Indeed a dual witness for restriction to $U$ extends by zero on $U^\perp$, and conversely a witness of rank at most $k$ is such an extension with $U=\operatorname{im}S^*$. The duality follows by bounding each singular term against the operator unit ball, with equality on its polar isometry. Thus $h$ is the maximum rank of an extreme point of $B$. A compact convex set in finite dimension is the convex hull of its extreme points. Conversely, the convex hull of the compact rank-restricted subset is compact, and if its support function agrees with that of $B$, separation forces equality and every extreme point must belong to that subset.

For a nuclear unit $S=UHV^*$ of rank $r$, take isometries $U,V: \mathbb C^r\to D\otimes K$ and $H$ positive definite of trace one. The exact extremality condition is
$$
 Z=Z^*,\quad\operatorname{tr} Z=0,\quad\operatorname{Tr}_K(UZV^*)=0
 \quad\Longrightarrow\quad Z=0.
$$
Indeed a nonzero $Z$ gives perturbations $H\pm tZ$ still positive for small $t$. Conversely, in any midpoint decomposition in $B$ both members must attain real pairing one with $UV^*$. Equality in the singular value estimate forces each right singular vector for a positive singular value to lie in $\operatorname{im}V$ and its left partner to be the image under $UV^*$. Both members therefore have the same form with positive semidefinite middle matrices of trace one. Their difference gives the required $Z$. Since a nonzero extreme point has norm one by scaling, the real dimension count $r^2-1\le2d^2$ proves the upper bound.

## 2. Two slots suffice for rank $d$

Let $N$ be the size $d$ Jordan block with eigenvalue zero and ones on the first superdiagonal. Put $X=I+\epsilon N$ for small positive $\epsilon$. There are positive definite matrices $P,Q$ satisfying
$$
 P^2+X^*P^2X=I,\qquad Q^2+X^{-1}Q^2 X^{-*}=I,
$$
where $X^{-*}=(X^{-1})^*$. These equations are linear on Hermitian matrices in the unknowns $P^2,Q^2$. At $\epsilon=0$ the maps are twice the identity and both solutions are $I/2$. Invertibility and positivity persist by continuity, so take the positive square roots.

Define isometries by their components in the first two slots of $K$, zero elsewhere,
$$
 U=\begin{bmatrix}P\\PX\end{bmatrix},\qquad V=\begin{bmatrix}Q\\-QX^{-*}\end{bmatrix}.
$$
The partial trace of $UZV^*$ is $P(Z-XZX^{-1})Q$. It vanishes on the identity. If it vanishes on a Hermitian $Z$, then $Z$ commutes with $N$ and $N^*$. Such $Z$ is scalar, since it preserves the one-dimensional kernel of $N$ and successive applications of $N^*$ to the first basis vector give a basis. Thus $UI_d V^*/d$ is extreme of rank $d$. In contrast, the rank-one elements span $C$ because off-diagonal matrix units and the traceless rank-one matrices $(e_i+e_j)(e_i-e_j)^*$ span $\mathfrak{sl}_n$, and ordinary matrix units span $M_d$.

## 3. Attaining the upper rank

Set $r=\lfloor\sqrt{2d^2+1}\rfloor$. Choose a real-linear injection from traceless Hermitian $r\times r$ matrices to $M_d(\mathbb C)$, possible since $r^2-1\le2d^2$. Extend it by zero on $I_r$ and then by complex linearity to a map $L:M_r(\mathbb C)\to M_d(\mathbb C)$. Such an extension exists because every complex matrix is uniquely Hermitian plus $i$ times Hermitian.

One can write
$$
 L(Z)=\sum_{j=1}^{dr} P_j Z Q_j^*
$$
with $d\times r$ matrices. Indeed arrange the coefficient of $Z_{ab}$ in the $(p,q)$ output into a matrix indexed by $(p,a)$ and $(q,b)$. A sum of at most $dr$ outer products gives the formula by reshaping both factors. Rescale all $P_j,Q_j$ by the same small positive factor so both sums $\sum_j P_j^*P_j$ and $\sum_j Q_j^*Q_j$ are bounded above by the identity. This changes $L$ by a nonzero scalar. Complete each sum to the identity by adding at most $\lceil r/d\rceil$ slots with the other factor zero, splitting the rows of the positive square root of each deficit into groups of at most $d$. Stack the $P_j$ and $Q_j$ as components of isometries $U,V$.

For $n\ge dr+2\lceil r/d\rceil$, padding with zeros if necessary, $\operatorname{Tr}_K(UZV^*)$ is a nonzero multiple of $L(Z)$. Thus $UI_rV^*/r$ is extreme and has the required rank.

## 4. Uniform stability by complementary cuts

Let $P$ be an orthogonal projection on $K$ and $Q=I-P$. Suppress the tensor identity on $D$ and put
$$
 \Delta_P(S)=PSQ+QSP.
$$
This operator has nuclear norm at most $\|S\|_*$ since it is half the difference of $S$ and its conjugate by $P-Q$. The two rectangular parts have mutually orthogonal initial and final spaces, so their nuclear norms add. Each singular term in either part has zero partial trace because the two vectors are supported on orthogonal subspaces of $K$. Thus $\Delta_P(S)$ decomposes into rank-one elements of $C$ with total nuclear norm at most $\|S\|_*$.

We exhibit a finite average of such cuts equal on $C$ to a positive scalar times the identity. In any orthonormal basis of $K$, average over projections onto subsets of size $k=\lfloor n/2\rfloor$. The result is
$$
 \frac{2k(n-k)}{n(n-1)}(S-\mathcal D(S)),
$$
where $\mathcal D$ keeps only diagonal blocks in that basis. This is the fraction of subsets separating any two distinct indices.

To average the diagonal maps, use the coordinate basis with weight $1/(n+1)$ and with remaining weight use the Fourier basis with independent coordinate phases uniformly taken from the cube roots of unity. On a matrix $Y$ on $K$, the phase-averaged Fourier diagonal map has diagonal entries $\operatorname{tr}(Y)/n$ and off-diagonal entries $Y_{ab}/n$. Indeed for a basis vector $v$ the term $vv^*Yvv^*$ has $(a,b)$ entry $\sum_{p,q}v_a\bar v_p Y_{pq}v_q\bar v_b$. After averaging, only terms with equal multisets $\{a,q\}=\{p,b\}$ survive, each with coefficient $1/n^2$ per vector as every entry has modulus $1/\sqrt n$.

Combining the two kinds of bases gives $(Y+\operatorname{tr}(Y)I)/(n+1)$. Applying this formula to each $K$-matrix coefficient of $S\in C$ leaves $S/(n+1)$. The combined cut average on $C$ is therefore
$$
 \frac{2k(n-k)}{n^2-1}\,S .
$$
Pair each cut with $A$ and apply the rank-one dual bound termwise in the singular decompositions above. Maximizing over $S\in B$ gives exactly the claimed stability estimate. $\square$

The example separates three operations on the same problem. Rank-one witnesses span the annihilator, they decompose every normalized witness at uniformly bounded total cost, and yet their convex hull can omit extreme points whose ranks grow without bound even when the common extra factor has dimension two.
