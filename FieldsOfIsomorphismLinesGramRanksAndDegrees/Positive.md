# Strictly positive definite Gram instances from five-cycles

A rational symmetric matrix is doubly nonnegative when it is positive semidefinite and entrywise nonnegative. Let $c_F$ denote minimum nonnegative Gram width over a subfield $F\subseteq\mathbb R$, including infinity for infeasibility. This note proves the strict positivity reduction used in [Gram.md](Gram.md) and applies it to [Majumdar's squared Frobenius question, Definition 6.2](https://arxiv.org/pdf/2603.19976#page=25).

**Theorem.** For every rational doubly nonnegative $W$ of order $n\ge1$ with positive diagonal there is a rational entrywise strictly positive, positive definite $T$ of order $2n+1+4t$ satisfying

$$
c_F(T)=c_F(W)+2t^2+2t-1
$$

simultaneously for every subfield $F$ of $\mathbb R$. One may choose any $t\ge2n+3$. The construction has polynomial bit complexity in $t$ and the input size. Each output has a specified nonzero copositive witness with zero inner product against $T$.

No factorization of $W$ is needed to construct $T$. Zero diagonal rows in a doubly nonnegative input can be deleted since positive semidefiniteness forces their rows and columns to vanish.

## 1. Restricting the columns on one cycle

Index the vertices of a five-cycle cyclically by $0,\ldots,4$. Write $A$ for its adjacency matrix, $J$ for the all-ones matrix, $H=J-2A$ for the Horn matrix, $U=2I+A$, and $u_j$ for column $j$ of $U$. The matrix $U$ is invertible since its quadratic form is the sum over edges of $(z_i+z_j)^2$, with trivial kernel on an odd cycle.

Suppose the Gram matrix of five nonnegative rows is a nonnegative linear combination of the $u_ju_j^\top$. We claim that every column of these rows belongs to one of the five rays $\mathbb R_{\ge0}u_j$.

First $z^\top H z=(\sum_i z_i)^2-4\sum_i z_iz_{i+1}\ge0$ for $z\ge0$. To see this, fix the sum and move the mass of two nonadjacent positive vertices to whichever one has larger neighbor sum. The edge sum cannot decrease. Iterating reduces to a clique, where the inequality holds by the two-variable product bound. Since every $u_j$ is a zero, taking the matrix inner product with $H$ forces every column to be a zero.

For a nonzero zero of $H$, normalize the sum to 1. The edge sum is maximal at $1/4$, so all positive vertices have the same neighbor sum by exchanging infinitesimal mass. This common value is $1/2$ by taking the weighted average. Five positive vertices would make the total neighbor sum $5/2$ instead of 2. Four consecutive positive vertices would force both internal vertices to have mass $1/2$, leaving no mass for the endpoints. On at most three vertices there are no isolated positive vertices. The support therefore lies on a path of three vertices with masses $(a,a+b,b)$, allowing one endpoint to vanish, up to rescaling.

On such a path the second quadratic form

$$
\|z\|^2-6\sum_{j=0}^4 z_{j-1}z_{j+1}=2(a-b)^2
$$

is nonnegative and vanishes on all $u_j$. Its sum over the columns is fixed by the Gram matrix and equals zero. Therefore $a=b$, proving the claim. The order of these two arguments matters because the second form was used only on zeros of the first.

## 2. A family of rays with recoverable weights

Take $t$ five-cycles sharing only vertex 0, whose coordinate is $c$. Denote the resulting $1+4t$ coordinates by $z$ and their restrictions by $z^{(j)}$ for cycle labels $j$. Use $n$ labels $i$, another $n$ distinct labels $i'$, a special label $P$, and at least two helper labels $h,k$. Put

$$
y^{(j)}=U^{-1}z^{(j)},\qquad b_j=y^{(j)}_1+y^{(j)}_4,\qquad
d_j=y^{(j)}_2+y^{(j)}_3,\qquad a=\sum_j b_j.
$$

Consider the following finite list of normalized vectors in the $z$ coordinates.

1. Take $c=1$. Choose one or two active labels, assigning each local vector $u_1$ or $u_4$ independently. Use $u_0/2$ on every inactive label.
2. Take $c=0$. Choose just one label with local vector $u_2$ or $u_3$, all others zero.

Denote the first kind of vector having only $P$ active with vector $u_1$ by $p$. Call the other vectors auxiliary. Their number is

$$
D=2t+4\binom t2+2t-1=2t^2+2t-1.
$$

**Recovery.** If a Gram matrix is a nonnegative combination of outer products from the list, every nonnegative factor column lies on a listed ray or is zero. Moreover the total squared scale on each ray is fixed.

Indeed, Section 1 applies to every local block. With $c>0$, divide by $c$ to get the first kind of local choices, initially with arbitrary number of active labels. With $c=0$, each local vector is zero or a multiple of $u_2$ or $u_3$. Thus $(a-c)(a-2c)$ is nonnegative, by integrality of $a/c$ when $c>0$, and zero when $c=0$. Its sum is prescribed to be zero. This leaves one or two active labels when $c>0$. The products $d_jd_\ell$ for $j\ne\ell$ are nonnegative and have sum zero over columns, so at most one label is used when $c=0$.

Each oriented pair of active labels has its total squared scale given by the sum of the products of the two selected $y$ coordinates of indices 1 or 4. Each such product isolates that pair. Single-label masses follow by subtracting the pair contributions from the corresponding sums of squares. The isolated $c=0$ masses are the sums of squares in indices 2 and 3. All these quantities are linear functions of the Gram matrix.

## 3. Adding two blocks of $n$ coordinates

Call the two new coordinate blocks $X,Y$. Define linear functions of $z$ by

$$
g=a-y^{(P)}_1+\sum_j d_j,\qquad r_i=b_{i'}.
$$

On $p$ the value of $g$ is zero. On every normalized auxiliary vector $v$ it is 1 or 2. Extend each $v$ to $w_v=(X,Y,v)$ by taking

$$
X_i=(3-g)b_i,\qquad
Y_i=\frac{g}{2}(1-b_i)(1-r_i),
$$

evaluated at $v$. Define a linear map $Lx=(x,x,(\sum_i x_i)p)$, and set

$$
T=LWL^\top+\sum_{v\ne p} w_vw_v^\top.
$$

Here and below the sum ranges over the normalized auxiliary vectors. This is an explicit rational formula.

For fixed $z$ consider the quadratic form

$$
q_i=(X_i-Y_i)^2+2(g-3b_i)X_i+2(3b_i-g/2+3r_i)Y_i.
$$

On an auxiliary vector, the sum of the two linear coefficients after dividing by 2 is $g/2+3r_i>0$. A minimum in the nonnegative quadrant must have $X_i=0$ or $Y_i=0$, since reducing two positive coordinates equally decreases the objective. If $b_i=1$, the first coefficient is negative and the second positive. The unique minimum has $X_i=3-g$, $Y_i=0$. When $b_i=0$, the first coefficient is positive, and the minimum has $X_i=0$ with $Y_i=g/2$ for $r_i=0$ and $Y_i=0$ for $r_i=1$. These are exactly the prescribed extensions. Scaling the ray by $\lambda>0$ scales these minimizers by $\lambda$ and the minimum by $\lambda^2$. At zero or on the distinguished ray through $p$, $q_i=(X_i-Y_i)^2$.

In a nonnegative factorization of $T$, the $z$ block has the stated ray representation with auxiliary masses 1 and distinguished mass $\mathbf 1^\top W\mathbf 1$. Recovery fixes these masses. The sum of $q_i$ over columns is determined by $T$. The term $LWL^\top$ contributes zero since $q_i$ vanishes identically on the image of $L$. All auxiliary terms attain their minima. Therefore every column must individually attain its minimum, for each $i$. In particular all columns with auxiliary $z$ are multiples of their prescribed extensions, with total outer product exactly $\sum_{v\ne p}w_vw_v^\top$.

Deleting those columns costs at least $D$ columns and leaves Gram matrix $LWL^\top$. Its $X$ rows realize $W$ over the original field, including any columns with $z=0$. Conversely applying $L$ to each nonnegative factor column of $W$ and adjoining the $D$ rational extensions realizes $T$. This proves the additive identity, including the case of infinite width. The argument also preserves the corresponding additive identity for widths counting terms with separate positive weights in $F$, by using weighted sums throughout.

## 4. Why the output has both positivity properties

**Entrywise positivity.** The distinguished vector $p$ has positive mass because $W$ has positive diagonal and nonnegative entries. Every local pair of cycle vertices belongs to the support of some $u_j$. All five choices occur with positive mass. Across different cycles any two noncentral coordinates can be made positive by activating the two labels and choosing suitable orientations. The shared coordinate is positive on those vectors too.

For $i\ne j$, the product $X_iX_j$ is positive on a pair of active labels $i,j$, and $X_iY_j$ is positive on the single active label $i$. A helper alone gives all $Y_i$ positive. The entries between $X_i$ and $Y_i$ receive $W_{ii}>0$. For $X_i$ against a noncentral cycle coordinate choose label $i$ and the required label, using just $i$ when they coincide. For $Y_i$ against a noncentral coordinate on any cycle use an isolated $c=0$ vector there, since the two choices $u_2,u_3$ cover vertices 1 through 4. A helper supplies the pair $Y_i,c$, and label $i$ supplies $X_i,c$. All other contributions are entrywise nonnegative.

**Positive definiteness.** In fact the auxiliary vectors alone span the ambient space. Suppose the linear form $\alpha\cdot X+\beta\cdot Y+\ell(z)$ vanishes on them. On normalized auxiliary vectors this says that the linear function

$$
M(z)=\ell(z)+3\sum_i\alpha_i b_i+\frac{g}{2}\sum_i\beta_i
$$

equals

$$
\sum_i\left[(\alpha_i+\beta_i/2)b_i g
+(\beta_i/2)r_i g-(\beta_i/2)b_i r_i g\right].
$$

On the $c=1$ list a linear function of $z$ is a constant plus a sum of coefficients of oriented active labels, since each activation replaces one fixed baseline. Single activations of helpers $h,k$ and their pair have right side zero. Hence the constant and the helper coefficients vanish. A single activation of variable label $i$ has right side $\alpha_i+\beta_i/2$, while adding a helper doubles this value without changing the left side. Thus $\alpha_i+\beta_i/2=0$. The same comparison for label $i'$ gives $\beta_i/2=0$. It follows that $\alpha=\beta=0$.

Now $\ell$ vanishes on all auxiliary vectors. All oriented single activations except $p$ force their coefficients to vanish. Adding a helper to the missing activation forces its coefficient to vanish as well. The isolated vectors give zero coefficients on $y_2^{(j)},y_3^{(j)}$. These tests determine the whole linear form since $c$ and the four coordinates $y^{(j)}_1,\ldots,y^{(j)}_4$ for each $j$ are independent coordinates, with $2y_0^{(j)}=c-y_1^{(j)}-y_4^{(j)}$. Hence $\ell=0$. The auxiliary outer products sum to a positive definite matrix and $LWL^\top$ is positive semidefinite.

Finally embed $H$ on any one cycle, extending by zeros elsewhere. This gives a copositive matrix with zero inner product against $T$. Consequently when $T$ is CP it lies on the boundary of the CP cone despite the two strict positivity properties. $\square$

## 5. Fixed positive squared Frobenius tolerance

**Corollary.** For each fixed rational $\tau>0$, deciding whether

$$
\|B-CC^\top\|_F^2\le\tau,\qquad C\in F_{\ge0}^{N\times k}
$$

is $\exists F$-complete for $F=\mathbb R,\mathbb Q$, even for rational entrywise strictly positive, positive definite input $B$ and variable width $k$. Here $\exists F$ is as in [Gram.md](Gram.md). This result concerns the exact decision boundary and makes no approximation-gap claim.

**Proof.** Start with the exact instances in [Gram.md](Gram.md) using at least eight cycles in the construction above. For $\tau=1$ one can simply take $Q=H/5$ embedded on one cycle. For arbitrary fixed $\tau$ let $H_j$ be the embedded Horn matrices on eight cycles. Their squared Frobenius norms are 25 and their pairwise inner products are 1 because only the central diagonal entry is shared. Set $Q=\sum_{j=1}^8\lambda_jH_j$ with coefficients in four pairs $a+b_i,a-b_i$. Then

$$
\|Q\|_F^2=256a^2+48\sum_{i=1}^4 b_i^2.
$$

Choose a positive rational $a$ just below $\sqrt\tau/16$ so that $0<(\tau-256a^2)/48<a^2$. Represent this rational by four rational squares $b_i^2$. All coefficients are positive and may be fixed once for the given tolerance. Thus $Q$ is rational copositive with squared norm $\tau$ and $\langle Q,T\rangle=0$.

Choose an integer square $K$ large enough that $B=KT-Q$ is entrywise strictly positive and positive definite. For instance, take $K$ larger than both $\max_{ij}|Q_{ij}|/\min_{ij}T_{ij}$ and $\|Q\|_F\|T^{-1}\|_F$. Rational upper bounds using sums of absolute values and the determinant formula for the inverse have polynomial bit length. For any CP matrix $Z$ one has

$$
\|B-Z\|_F^2=\tau+\|KT-Z\|_F^2+2\langle Q,Z\rangle\ge\tau.
$$

Equality occurs exactly at $Z=KT$ when feasible. Since $\sqrt K$ is rational, this preserves the exact width question over either field. Membership follows from the width cap of [Gram.md](Gram.md) applied to the candidate $Z$ itself and the polynomial norm inequality. $\square$

The inputs to this last reduction are outside the CP cone, since $\langle Q,B\rangle=-\tau$. Its conclusion does not address the variant where the approximate target itself is promised CP. The exact decision problem in Sections 1–4 does retain a CP promise whenever the starting instance has one.
