# A free diagonal and the border rank of a complete cubic

We give a reduction for a single homogeneous cubic with all coefficients specified. All ranks and completions below are over $\mathbb C$ unless another field is specified. All input coefficients in the reduction are rational. These are informal proofs.

**Theorem.** Under deterministic polynomial-time many-one reductions it is NP-hard to distinguish the following two cases for an explicitly specified symmetric three-tensor and integer $r$.

* It has symmetric border rank at most $r$.
* It has ordinary border rank greater than $r$.

In fact the second inequality also holds for border cactus rank using the common-subspace theorem of [David Ganz, *Constant-factor hardness of complex tensor border rank*, Theorem 2.3](https://hexagonmath.org/pdf/2612.02657v1#page=10). The ordinary border-rank assertion has a short self-contained lower bound below. The two alternatives imply NP-hardness of deciding each of ordinary and symmetric border rank on symmetric tensors. Our construction uses one distinguished variable and a sum of cubes of individual coordinates.

## The diagonal invariant

For a symmetric $m\times m$ matrix $Q$, define

$$
 b(Q)=\min_{S\subseteq [m],\ D\ {\rm diagonal\ on}\ S}
 \big(m-|S|+\operatorname{rank}(Q_{SS}-D)\big).
$$

Each discarded coordinate costs one. The invariant ignores the diagonal, is unchanged under nonzero scalar multiplication, and adds on block-diagonal sums by splitting $S$ and $D$.

Consider the cubic and its symmetric tensor

$$
 F_Q(x,z)=\sum_{i=1}^m x_i^3+3z\,x^\top Qx,\qquad T_Q\in\operatorname{Sym}^3(\mathbb C^{m+1}).
$$

We use the convention $T_Q((x,z),(x,z),(x,z))=F_Q(x,z)$. Write $\underline R$ for ordinary border rank and $\underline R_{\rm sym}$ for symmetric border rank using cubes of linear forms. We prove

$$
 m+b(Q)\ \le\ \underline R(T_Q)\ \le\ \underline R_{\rm sym}(T_Q)\ \le\ m+b(Q)+2. \tag{1}
$$

### Lower bound

Restrict the first and third arguments to $z=0$, keeping every coordinate of the middle argument. The matrix from contracting the first slot against $y\in\mathbb C^m$ is

$$
 \begin{pmatrix}\operatorname{diag}(y)\\ (Qy)^\top\end{pmatrix}.
$$

At $u=(1,\ldots,1)$ the top block is invertible. We recall the relevant instance of Ganz's common-subspace argument. For a decomposition with $m+k$ terms, allowing $u$ to vary slightly to avoid any vanishing nonzero first-factor evaluations, make constant row operations so the value at $u$ is $\binom{I}{0}$. After absorbing the evaluations into the factors, the resulting pencil is $\binom{P}{p}D(y)C$, with $D$ diagonal, $D(u)=I$, $PC=I_m$ and $pC=0$. Set $K=I-CP$, of rank $k$. The kernel of $y\mapsto pD(y)K$ has codimension at most $k$. On that kernel, $pD(y)=pD(y)CP$. Thus the top and bottom blocks $M(y),w(y)$ satisfy

$$
 w(y)M(t)=pD(y)D(t)C=w(t)M(y)
$$

on all pairs from this common subspace. Zero terms can be omitted. In taking a border limit choose evaluation vectors tending to the stated $u$ and normalize by multiplying the top rows by the inverse top block at the evaluation vector, then clearing the bottom row there. The operations converge because the limiting top block is invertible. If $k<m$, take a convergent subsequence of $(m-k)$-planes in the compact complex Grassmannian. The displayed identities are closed on the planes. For $k\ge m$ the desired bound already holds. This also explains the argument over real Euclidean limits. For border cactus rank the same property is exactly the cited theorem, applied to the projected tensor, or to the corresponding submatrix of the full contraction pencil.

In the present pencil $M(y)=\operatorname{diag}(y)$ and $w(y)_i=(Qy)_i-(Qu)_i y_i$. The correction cancels, so on a subspace $L$ of dimension at least $m-k$,

$$
 (Qy)_i t_i=(Qt)_i y_i\qquad(y,t\in L,\ 1\le i\le m).
$$

Take $S$ to be the coordinates that do not vanish identically on $L$. For each $i\in S$ there is a constant $d_i$ with $(Qy)_i=d_i y_i$ throughout $L$. Therefore $Q_{SS}-\operatorname{diag}(d_i)$ has nullity at least $\dim L$ and $b(Q)\le k$. This proves the lower bound in (1).

### Upper bound

First take a diagonal $D=\operatorname{diag}(d_i)$ on all coordinates with $\operatorname{rank}(Q-D)=b$. Subtract $\sum_i(x_i+d_i z)^3$. The remainder is

$$
 3z\sum_{\ell=1}^b l_\ell(x)^2+3z^2 L(x)+c z^3
$$

by diagonalizing a symmetric matrix. This has symmetric border rank at most $b+2$. Indeed take $b+1$ linear forms $v_i$ of sum zero and sum of squares $\sum l_\ell^2$. To obtain them choose a complex orthonormal basis of the sum-zero subspace of $\mathbb C^{b+1}$ for the ordinary bilinear dot product and use its vectors as coefficient columns on the $l_\ell$. In

$$
 \epsilon^{-2}\left(\sum_{i=1}^{b+1}(z+\epsilon v_i+\epsilon^2 L_i)^3
      -(b+1)z^3\right)+cz^3,
 \qquad \sum L_i=L,
$$

the last two pure $z^3$ terms combine. The limit is the required remainder. Scalars can be absorbed by cube roots over $\mathbb C$.

If a minimizing set $S$ omits coordinates $J$, set $A=Q_{SS}-D$ and use order $S,J$. For large $t$ take $C_t=Q_{JJ}+tI$ and set

$$
 R_t=\begin{pmatrix}
 A+Q_{SJ} C_t^{-1}Q_{JS}&Q_{SJ}\\
 Q_{JS}&C_t
 \end{pmatrix}.
$$

Its rank is $\operatorname{rank} A+|J|$ by the Schur complement. Adding the diagonal with blocks $D,-tI$ gives matrices tending to $Q$. The preceding bound applies to every such matrix with $b=b(Q)$. Closedness proves (1), even if some shifted cubic terms diverge.

### Real upper bounds

When the diagonal and all matrix entries are real, the same construction works for real Euclidean border rank. If the rank-$b$ quadratic has inertia $(p,q)$, take $b+1$ nonzero weights $\alpha_i$ with $p+1$ positive, $q$ negative and positive sum. The diagonal form of weights on the hyperplane $\sum_i\alpha_i s_i=0$ has inertia $(p,q)$, since the orthogonal complementary line of all ones is positive. By congruence choose linear forms $v_i$ in that hyperplane representing the desired quadratic by $\sum_i\alpha_i v_i^2$. Weight the corresponding cubes by $\alpha_i$, require $\sum_i\alpha_i L_i=L$, and replace $b+1$ in the cancellation by $\sum_i\alpha_i$. Real cube roots suffice. The lower bound for arbitrary real limits follows by extension to $\mathbb C$. Every affirmative witness in the reduction below uses a real diagonal.

## A rational binary choice with all off-diagonals fixed

The two possible completions in this size have a classical precedent in factor analysis. See [Bekker and ten Berge, *Generic global identification in factor analysis* (1997)](https://www.sciencedirect.com/science/article/pii/S0024379596003631) for the second solution with six variables and three factors. Here the needed properties include an explicit rational choice, control of all discarded coordinates and unrestricted complex diagonal entries.

Use the six rows $u_i=(1,i,i^3)$ of a matrix $U$, for $1\le i\le6$, and the rational projection

$$
 P=U(U^\top U)^{-1}U^\top.
$$

Any three rows are independent, since a nonzero cubic with zero quadratic coefficient cannot have three distinct positive roots. The six outer products $u_i^\top u_i$ form a basis of the symmetric three-by-three matrices. Their evaluation matrix uses exponents $0,1,2,3,4,6$ and a polynomial in that span vanishing at all six points would have to be a multiple of their monic root polynomial, which has nonzero degree-five coefficient. These arguments work over $\mathbb C$.

**Lemma.** With the off-diagonal entries of $P$ fixed, the only rank-at-most-three completions are $P$ and $P-I$. Deleting $j$ coordinates for $1\le j\le3$ leaves no completion of rank at most $3-j$.

**Proof.** Retain $6-j$ coordinates, with $0\le j\le3$, and change the diagonal by a matrix $D$. If at least three retained entries are unchanged, the corresponding principal three-by-three block of $P$ is invertible by positive definiteness of $(U^\top U)^{-1}$ over the reals and independence. Rank at most three then forces all retained entries by Schur complementation. This gives only $j=0$ and no change.

If $q<3$ retained entries are unchanged, their invertible principal block can again be eliminated. For $q=0$ no elimination is needed. The difference of the two Schur complements has rank $6-j-q$ since all remaining diagonals change, while their ranks are at most $3-q$ and $3-j-q$. If $q>3-j$ the rank requirement is already impossible. Otherwise the rank inequality gives $6-j-q\le6-j-2q$, forcing $q=0$.

Thus $D$ is invertible on the retained set $S$. The matrix $D+U_S(U^\top U)^{-1}U_S^\top$ must have nullity at least three. Solving its kernel equation shows this nullity equals that of $U^\top U+U_S^\top D^{-1}U_S$ on a three-dimensional space. Hence

$$
 \sum_{i\in S} D_{ii}^{-1} u_i^\top u_i=-\sum_{i=1}^6 u_i^\top u_i.
$$

Independence requires $S=[6]$ and $D=-I$. Both stated completions work because $P$ is an idempotent of rank three. $\square$

In particular the leading five-by-five block $B$ has $b(B)=3$. Deleting $j$ of its coordinates and attaining rank at most $2-j$ would contradict the lemma with $1+j$ deletions from the full six. Write $v=P_{[5],6}$ and $\lambda=P_{66}$.

## Encoding an integer subset sum

Given positive integers $a_1,\ldots,a_k$ and target $t$, form a symmetric matrix $Q$ on $m=5k+2$ coordinates. Begin with $k$ independent blocks $B$, with all off-block entries zero. Add two probe coordinates $X,Y$. Their columns on block $i$ are $v$ and $a_i v$ and their mutual entry is

$$
 Q_{XY}=\lambda\sum_i a_i-t.
$$

The diagonals may be zero. We claim

$$
 b(Q)\le3k\quad\Longleftrightarrow\quad
 \exists I\subseteq[k]\ \ \sum_{i\in I}a_i=t. \tag{2}
$$

A cost at most $3k$ leaves both probes intact, because the old blocks already cost at least $3k$. Each old block attains its floor, and adding the probes does not increase rank. Let $B_i'$ denote a retained diagonal completion on block $i$, with $j_i$ deletions and rank $3-j_i$. The retained part $v_i$ of $v$ lies in its column space. Choose $w_i$ with $B_i'w_i=v_i$. Appending $v_i$ and diagonal $v_i^\top w_i$ leaves that rank unchanged. By the lemma $j_i=0$ and $v_i^\top w_i\in\{\lambda,\lambda-1\}$. The Schur complement of the probes relative to the old column spaces must vanish. Explicitly, subtract from each probe column its expression on the old rows and do the matching row operations. The new probe block has rank zero. This yields $Q_{XY}=\sum_i a_i v_i^\top w_i$, giving the required subset.

Conversely choose the sixth-entry value $\lambda-1$ on the chosen blocks and $\lambda$ on the others. Restrict the corresponding completions from the lemma to the first five coordinates. They have rank three by the floor. Extend the two probes by their linear combinations of these columns, using coefficients $w_i$ and $a_iw_i$ on each block. The off-diagonal entry is correct and the probe diagonals are free. This proves (2).

## Reading the gap from one cubic

Take $\widehat Q$ to be three block-diagonal copies of $Q$. Use a single $z$ in $F_{\widehat Q}$. The threshold is $r=3m+9k+2$. An affirmative subset sum gives symmetric border rank at most $r$. A negative instance gives ordinary border rank at least $3m+9k+3$ by (1) and additivity of $b$. The reduction uses polynomial bit length and fixed rational gadget entries. Clearing denominators by common scaling does not change ranks. NP-hardness follows from the classical [subset sum problem, Karp's list of complete problems](https://doi.org/10.1007/978-1-4684-2001-2_9). More generally taking $q$ copies creates a gap of at least $q-2$. This argument uses no direct-sum assertion about border rank.

The polynomial under test is a single complete cubic. Its distinguished-variable form and the free-diagonal minimization are properties of the construction; no entries are left unspecified in the rank instance.

