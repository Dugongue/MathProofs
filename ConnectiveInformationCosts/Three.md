# Three copies attain the full threshold for simultaneous probes

On $\mathbb C^d\otimes\mathbb C^n$ a common answer acts by $T\otimes I_n$ with the same $d\times d$ matrix $T$ on every copy. For a target operator $A$ put
$$
 e(A)=\min_T\|A-T\otimes I_n\|_{\rm op},\qquad
 e_k(A)=\sup_{\dim U\le k}\min_T\|(A-T\otimes I_n)|_U\|_{\rm op}.
$$
The answer may depend on the tested subspace $U$. Let $h(d,n)$ be the least $k$ giving $e_k=e$ for every $A$.

**Theorem.** For every $d\ge1$ and $n\ge3$,
$$
 h(d,n)=\lfloor\sqrt{2d^2+1}\rfloor .
$$

The main ingredient is a compression theorem. Three generic $d$-dimensional isometric embeddings into $\mathbb C^r$, where $r=\lfloor\sqrt{2d^2+1}\rfloor$, have the following property. If a Hermitian matrix has the same compression along all three embeddings, it is scalar. Generic here means outside a semialgebraic subset of strictly smaller real dimension. The dimension bound is necessary since equality of three Hermitian compressions gives at most $2d^2$ real equations and scalar matrices are always solutions.

## 1. Reduction to a Hermitian kernel

By trace duality $h(d,n)$ is the maximum rank of an extreme point of the nuclear unit ball with zero partial trace over $\mathbb C^n$. Indeed the annihilator of the response space consists exactly of these partial-trace-zero matrices without the norm bound. Separation expresses the distance as the support function of its nuclear unit ball. Testing $k$ directions restricts the dual witnesses to rank at most $k$, by extending witnesses by zero on the orthogonal complement and conversely choosing the range of the adjoint as the tested space. Equality of support functions means equality of compact convex hulls, equivalent to including every extreme point.

For a rank $s$ unit witness $UHV^*$, take isometries $U,V$ from $\mathbb C^s$ to $\mathbb C^d\otimes\mathbb C^n$ and $H$ positive definite of trace one. Extremality is equivalent to injectivity of $Z\mapsto\operatorname{Tr}_n(UZV^*)$ on traceless Hermitian $Z$. Indeed a nonzero traceless Hermitian kernel element perturbs $H$ in both directions. Conversely every midpoint decomposition in the ball attains real trace pairing one with the polar isometry $UV^*$ on both summands. Equality for each singular term forces both summands to have the same outer isometries and positive semidefinite middle factors of trace one. Taking their difference gives the criterion. Consequently $s^2-1\le2d^2$.

For the converse take $r=\lfloor\sqrt{2d^2+1}\rfloor$. Let $W_1,W_2,W_3: \mathbb C^d\to\mathbb C^r$ be isometries with the compression property above. Their ranges span $\mathbb C^r$. Otherwise projection onto a nonzero vector perpendicular to all three gives a nonscalar witness with zero compressions. Put $M=\sum_{j=1}^3W_jW_j^*$ and let $\omega$ be a primitive cube root of unity. As components of $U,V$ in the first three copies take
$$
 U_j=W_j^*M^{-1/2},\qquad V_j=\bar\omega^{j-1}W_j^*M^{-1/2},
$$
with zero components elsewhere. They are isometries. For Hermitian $Z$,
$$
 \operatorname{Tr}_n(UZV^*)=\sum_{j=1}^3\omega^{j-1}W_j^* M^{-1/2} Z M^{-1/2} W_j .
$$
Taking the Hermitian and skew-Hermitian parts shows that this vanishes precisely when all three compressions agree. The Hermitian kernel is therefore spanned by $M$. Set $H=M/\operatorname{tr}M$ to obtain the required extreme rank $r$ witness.

## 2. Fibers of one compression

The compression property is immediate for $r=1$. Otherwise write $p=r-d\ge1$. Dimensions from now on are real. We use standard dimension facts for semialgebraic sets. Projection does not increase dimension, the dimension of a base plus a uniform bound for its fibers bounds the total dimension, and dimensions add for products. All strata used below are specified by polynomial conditions in real and imaginary parts, including eigenvalue and rank conditions. A complex $k$-plane in dimension $m$ has $2k(m-k)$ parameters by Grassmannian charts. An isometry of $\mathbb C^k$ into $\mathbb C^m$ has $2mk-k^2$ parameters, by successive choices of orthonormal columns.

Fix a Hermitian matrix $X$ on $\mathbb C^r$ with distinct eigenvalues $\lambda_j$ of multiplicities $q_j$, and fix a Hermitian matrix $B$ on $\mathbb C^d$. Let $b_j$ be the multiplicity of $\lambda_j$ in $B$, possibly zero. For an isometry $W$ satisfying $W^*XW=B$ write
$$
 h_j=\dim_{\mathbb C}(\operatorname{im}W\cap\ker(X-\lambda_j I)),\qquad h=\sum_j h_j.
$$
First,
$$
 b_j+q_j-p\le 2h_j .
$$
Split $X$ along the range of $W$ and its orthogonal complement as $\begin{pmatrix} B&C^*\\C&D\end{pmatrix}$. The restriction of $C$ to the $\lambda_j$-eigenspace of $B$ has rank $b_j-h_j$. The projection of the $\lambda_j$-eigenspace of $X$ to the second summand has dimension $q_j-h_j$ and is orthogonal to this image by the first block eigenvector equation. The two dimensions sum to at most $p$.

We next bound the dimension of this stratum of the fiber at $B$. For each $j$, choose the $h_j$-dimensional preimage of the intersection inside the corresponding eigenspace of $B$, and an isometry from it into the eigenspace of $X$. This accounts for
$$
 \sum_j\big(2h_j(b_j-h_j)+2q_jh_j-h_j^2\big)
$$
parameters. After removing these orthogonal subspaces in domain and codomain, the remaining isometry is from dimension $d-h$ to dimension $r-h$, has prescribed compression, and its range contains no eigenvector of the remaining Hermitian operator.

At any such isometry the compression map onto Hermitian matrices is a submersion. Indeed vary the isometry $W'$ by left multiplication by unitaries with arbitrary skew-Hermitian infinitesimal generator $K$. A Hermitian matrix $Y$ orthogonal to every resulting differential satisfies
$$
 \operatorname{tr}(Y\,W'^*[X',K]W')=0\quad\text{for all }K,
$$
where $X'$ is the remaining Hermitian operator. Cyclicity and nondegeneracy of the real trace pairing on skew-Hermitian matrices imply $[W'YW'^*,X']=0$. The range of $W'YW'^*$ would then be an invariant subspace inside the range of $W'$, hence would contain an eigenvector if nonzero. Thus $Y=0$, proving surjectivity. The implicit function theorem gives fiber dimension
$$
 2(r-h)(d-h)-2(d-h)^2 = 2p(d-h).
$$

Subtracting the sum of the two dimension bounds from the full isometry dimension $2rd-d^2$ shows that the codimension of the original fiber is at least
$$
 d^2-\sum_j h_j\big(2(b_j+q_j-p)-3h_j\big)
 \ \ge\ d^2-\tfrac14\sum_j(b_j+q_j-p)_+^2 .
$$
For the second inequality, $t(2a-3t)$ on $t\ge\max(0,a/2)$ is bounded above by $a_+^2/4$, using the first bound on $h_j$.

## 3. Three compressions and repeated eigenvalues

For fixed $X$, the possible common matrices $B$ with prescribed multiplicities $b_j$ have dimension at most $d^2-\sum_j b_j^2$. In fact choose mutually orthogonal eigenspaces of those dimensions successively and an arbitrary Hermitian matrix on their orthogonal complement. Thus the codimension of triples of isometries giving equal compressions is at least
$$
 2d^2-\sum_j D_j,\qquad
 D_j=\tfrac34(b_j+q_j-p)_+^2-b_j^2,
$$
on each multiplicity stratum. This follows by taking the product of the three fibers and allowing $B$ to vary.

To rule out nonscalar $X$, we may impose trace zero and Frobenius norm one by subtracting a scalar and rescaling. For a fixed list of $k\ge2$ multiplicities $q_j$, these matrices have dimension
$$
 r^2-\sum_j q_j^2+k-2 .
$$
Indeed choosing all the mutually orthogonal eigenspaces costs the first two terms. The $k$ real eigenvalues satisfy one weighted linear equation and one weighted sphere equation. We will show that the codimension bound above strictly exceeds this dimension.

Put $a=q_j-p$. If $a\le0$ then $D_j\le0$. If $0<a\le d/3$, maximizing the concave quadratic $\tfrac34(b+a)^2-b^2$ over $0\le b\le d$ gives $3a^2$ at $b=3a$. Since $p\ge\lfloor d/3\rfloor$ and $a$ is an integer, $q_j=p+a\ge2a$. Hence in both cases
$$
 D_j\le q_j^2-1.
$$

There can be at most one index with $a>d/3$. Indeed such $q_j$ is at least $p+\lfloor d/3\rfloor+1$, which exceeds $r/2$. For the latter inequality, $r\ge2\lfloor(2d-1)/3\rfloor+1$ follows by squaring separately for $d=3m,3m+1,3m+2$, when the right side is respectively $4m-1,4m+1,4m+3$. Equivalently $r>2(d-\lfloor d/3\rfloor-1)$.

For this exceptional index the quadratic is maximized at $b=d$. Putting $t=r-q_j$ gives
$$
 D_j\le \tfrac34(2d-t)^2-d^2
 = 2d^2-r^2+q_j^2-(3d-2r)t-\tfrac14t^2
 \le 2d^2-r^2+q_j^2,
$$
because $2r\le3d$.

Without an exceptional index the codimension is at least $2d^2-\sum_j q_j^2+k$. This strictly exceeds the dimension of the normalized $X$ since $r^2\le2d^2+1$. With an exceptional index the codimension is at least $r^2-\sum_j q_j^2+k-1$, again strictly greater. In either case the incidence of triples and normalized $X$ has dimension below that of the full space of triples. Projecting and taking the finite union over possible multiplicities proves the generic compression property and the theorem. $\square$
