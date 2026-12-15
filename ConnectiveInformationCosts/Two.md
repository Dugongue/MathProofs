# Two copies by coupled chains

For the distance from a target operator on $\mathbb C^d\otimes\mathbb C^2$ to $\{T\otimes I_2:T\in M_d(\mathbb C)\}$, let $h(d,2)$ be the least dimension of simultaneous input tests that recover the full distance on every target. The correcting matrix may depend on the tested subspace. Thus recovery means
$$
 \sup_{\dim U\le h(d,2)}\min_T \|(A-T\otimes I_2)|_U\|_{\rm op}
 =
 \min_T\|A-T\otimes I_2\|_{\rm op}
$$
for every $A$.

**Theorem.** For $d\ge3$,
$$
 d+\lfloor d/3\rfloor\le h(d,2)\le\lfloor\sqrt{2d^2+1}\rfloor .
$$
For instance this determines $h(3,2)=4$, $h(4,2)=5$, $h(6,2)=8$ and $h(7,2)=9$.

## 1. The criterion

By trace duality $h(d,2)$ is the maximum rank of an extreme point of the nuclear unit ball with zero partial trace over the second factor. Restricting the tests to dimension at most $k$ restricts the dual witnesses to rank at most $k$, by extending by zero. Equal support functions mean equal compact convex hulls.

A unit witness $UHV^*$ of rank $r$, with $U,V$ isometries and $H$ positive definite of trace one, is extreme exactly when the Hermitian kernel of $Z\mapsto\operatorname{Tr}_2(UZV^*)$ is the line through $H$. Otherwise subtracting a multiple of $H$ gives a traceless perturbation. Conversely a midpoint decomposition must pair to one with the polar isometry $UV^*$ in both summands, forcing both to have the same outer isometries with positive semidefinite middle factors of trace one. This proves $r^2-1\le2d^2$.

It therefore suffices to find $d\times r$ matrices $P_1,P_2,Q_1,Q_2$ such that
$$
 L(Z)=P_1 Z Q_1^*+P_2 Z Q_2^*,\qquad
 \ker L\cap\operatorname{Herm}_r=\mathbb R I_r,\qquad
 M=\sum_jP_j^*P_j=\sum_jQ_j^*Q_j>0 .
$$
Indeed take components $P_jM^{-1/2}$ and $Q_jM^{-1/2}$ for $U$ and $V$ respectively, and use $H=M/\operatorname{tr}M$.

## 2. The unperturbed chains

Put $p=\lfloor d/3\rfloor$, $r=d+p$, and choose $b_1,\ldots,b_p\ge3$ with sum $d$. Use output coordinates $(i,t)$ with $1\le i\le p$, $1\le t\le b_i$. The input coordinates have one extra position $t=b_i+1$ at the end of each chain. Denote the output and input basis vectors by $e_{it}$ and $f_{it}$ and write $l_i=b_i+1$.

Choose positive real weights $a_{it}$ with $a_{i1}=a_{i l_i}=1$, all interior weights different from one, and put $c_{it}=1/a_{i,t+1}$ on output indices. Require the ratios $c_{it}/a_{it}$ pairwise distinct. For example let the interior $a$ be powers of two whose exponents are distinct powers of two. Adjacent sums of the exponents are distinct by binary expansion, since each chain has at least two interior positions.

For each output index set
$$
 P_1 f_{it}=a_{it}e_{it},\quad Q_1 f_{it}=a_{it}^{-1}e_{it},\qquad
 P_2 f_{i,t+1}=c_{it}e_{it},\quad Q_2 f_{i,t+1}=-c_{it}^{-1}e_{it}.
$$
Unlisted values vanish. The Gram sums agree and are positive diagonal, and $P_1Q_1^*=I_d=-P_2Q_2^*$.

Write $L_0$ for this map. For output indices $x,y$ and their successors $x^+,y^+$ as input indices,
$$
 L_0(Z)_{xy}=(a_x/a_y)Z_{xy}-(c_x/c_y)Z_{x^+y^+}.
$$
If $x\ne y$ and $Z$ is Hermitian, vanishing of entries $xy,yx$ forces both displayed entries of $Z$ to vanish by distinctness of the ratios. The diagonal equations give a constant $\lambda_i$ on each chain. Thus every Hermitian kernel element is a diagonal of those constants plus arbitrary couplings
$$
 K_{ij}=Z_{i1,j l_j}
$$
and their conjugates. These are exactly the pairs of positions missed by both squares in the formula for $L_0$.

## 3. Preserving the two identities to first order

Let $\epsilon$ be real and $\alpha_i=a_{i2}$. Change the first slot of the two lists as follows, keeping every other entry unchanged,
$$
 P_1 f_{i l_i}=\epsilon\alpha_i^{-2}e_{i2},\quad
 Q_1 f_{i l_i}=\epsilon e_{i2},\quad
 Q_1 f_{i2}=(\alpha_i^{-1}-\epsilon^2\alpha_i^{-3})e_{i2}.
$$
The last correction keeps $P_1Q_1^*=I_d$ exactly. The first derivatives of the Gram sums still agree, since the only new first-order entries and their conjugates are at $(i2,i l_i)$ and have coefficient $\alpha_i^{-1}$ on both sides.

Now premultiply both $P_1,Q_1$ by the same unitary $\exp(\epsilon D)$, where $D$ is skew-Hermitian, supported on the second positions, with every off-diagonal entry between distinct second positions nonzero. This preserves the product and the Gram sums. For a single chain take $D=0$.

Finally let $F=\sum P_j^*P_j$, $G=\sum Q_j^*Q_j$ at this stage. Both remain positive for small $\epsilon$ and $F-G=O(\epsilon^2)$. Put
$$
 Y=F^{-1/2}(F^{1/2}GF^{1/2})^{1/2}F^{-1/2}.
$$
Then $YFY=G$ and $Y=I+O(\epsilon^2)$ by smoothness of the positive square root on positive definite matrices. The latter also follows from the implicit function theorem, since at a positive square root $R$ the derivative $X\mapsto RX+XR$ is invertible by diagonalization. Replace every $P_j$ by $P_jY^{1/2}$ and every $Q_j$ by $Q_jY^{-1/2}$. This makes the Gram sums equal, preserves $L(I_r)=0$, and leaves the first derivative unchanged. Denote the resulting map by $L_\epsilon$.

## 4. First-order obstructions eliminate all extra directions

If nonzero traceless Hermitian kernel elements exist for arbitrarily small nonzero $\epsilon$, choose them with Frobenius norm one and take a convergent subsequence as $\epsilon\to0$. The limit $Z$ is a normalized traceless Hermitian member of the kernel of $L_0$. Furthermore some Hermitian matrix $X$ must satisfy
$$
 L_0(X)+L'_0(Z)=0 .
$$
Indeed, for each such kernel element $Z_\epsilon$, the matrix $(L_\epsilon-L_0)(Z_\epsilon)/\epsilon$ is in the image of $L_0$ on Hermitian matrices, a closed real subspace. Take the limit.

For this $Z$, the only possibly nonzero entries of $L'_0(Z)$ are
$$
 (i1,j2):K_{ij},\qquad
 (j2,i1): \alpha_j^{-2}\bar K_{ij},\qquad
 (i2,j2):D_{i2,j2}(\lambda_j-\lambda_i).
$$
The first two come from the added end columns and the last from differentiating the unitary conjugation of the first-slot product.

At $(i2,j3)$ and its reverse the derivative is zero. Since every chain has a third output position, the two-entry rule for $L_0$ gives $X_{i2,j3}=0$. Thus at $(i1,j2)$ and the conjugate reverse the equations reduce to
$$
 \alpha_j^{-1}X_{i1,j2}+K_{ij}=0,\qquad
 \alpha_j X_{i1,j2}+\alpha_j^{-2}K_{ij}=0 .
$$
As $\alpha_j>0$ and $\alpha_j\ne1$, this kills every $K_{ij}$.

For $i\ne j$ the entries $(i1,j1)$ and $(i3,j3)$ and their reverses likewise have zero derivative. The former pair forces $X_{i2,j2}=0$ and the latter forces $X_{i3,j3}=0$. Consequently the $(i2,j2)$ equation gives $\lambda_i=\lambda_j$. This leaves $Z$ scalar, contradicting its zero trace and norm one. Hence all sufficiently small nonzero perturbations satisfy the criterion in Section 1. $\square$
