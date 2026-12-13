# Recovering marked maps through a small contraction quotient

Fix a finite field $k=\mathbb F_q$. Use the hidden tangent detector and all notation of [From a detector of hidden tangent conditions to ordinary tensor search](TangentDetector.md).

**Theorem.** With a sufficiently large choice of the constant $C_q$ in $L=\lceil C_q n^{1/4}\rceil$, the time bound of the detector theorem improves to
$$
                       (1+T)q^{O_q(n^{1/4})}\operatorname{poly}_q(1/\epsilon).
$$
The hypotheses, verification, per-pair success probability and eligible source fraction are unchanged up to the field-dependent constants. In particular this is a conditional comparison algorithm.

We replace the guesses for whole maps on kernels and cokernels by guesses for a constant number of individual vectors. Small random rectangular matrix lists then determine all remaining maps by linear equations.

## A rectangular matrix estimate

Let $4L\le d\le 6L$, $L\le c\le 2L$ and let $R_1,\ldots,R_b$ be independent uniform $d$-by-$c$ matrices, where $b=100$. Except with probability at most $q^{-2L}$ for large $L$, the equations
$$
                       D R_j=R_j C \quad(1\le j\le b)
$$
admit only common scalar pairs of square matrices $D,C$.

Indeed use the defect of an operator, its dimension minus the largest geometric eigenspace dimension over the algebraic closure. For defects $u,v$ the equations on one rectangular matrix have codimension at least $\max(cu,dv)\ge L(u+v)/2$, by triangularization on either side. The number of size-$s$ operators of defect $w$ is at most $q^{2sw+1}$. If $w<s/2$, a largest eigenvalue is rational by Frobenius, and counting rank-$w$ factorizations after subtracting that scalar gives the estimate. If $w\ge s/2$ the trivial count suffices. Thus for $u+v>0$ the union bound is at most the sum of $q^{2+12L(u+v)-50L(u+v)}$ over the possible defects. Unequal scalars require every matrix to be zero. This proves the estimate.

## Choosing distinct types

Write $\mu_c$ for the expected number of marks of type $c$, and $\mu=\sum_{c=L}^{2L}\mu_c$. Choose positive constants $\beta_q,B_q$ independent of $C_q$ such that $\beta_q\le\mu_c\le B_q$ for large $n$. We use
$$
                   a=\left\lceil 2\sqrt n/L\right\rceil,\qquad
                   m=a+1+b .
$$
Choose $C_q$ large enough that $m\le\eta L$, for a small constant $\eta$ to be specified. This is possible since $m/L\to2/C_q^2$.

With failure probability $q^{-\Omega_q(L)}$ the detected points include at least $m$ different types. To see this, use the detector theorem's lower count $J\ge\mu/3$ and its factorial-moment estimate for the number $J_S$ of marked points with types in any fixed subset $S$ of at most $\eta L$ types. The estimate holds uniformly after restricting the sum over type choices to $S$, by the same proof. For $j=\lfloor\mu/6\rfloor$ it gives
$$
         \Pr[J_S\ge\mu/3]\le
          \left(\frac{6 B_q\eta L}{\mu}\right)^j
                       +q^{-n+O_q(L^2)} .
$$
Taking $\eta$ sufficiently small allows a union bound over at most $2^{L+1}$ subsets. We also require $m\le B_q L$ and
$$
                 \left(\frac{e B_q(L+1)}m\right)^m\le q^{L/4}.
                 \tag{1}
$$
Making $\eta$ smaller ensures both, since $x\log(1/x)$ tends to zero at zero. We keep the earlier cap of $\lceil4\mu\rceil$ on the number of points.

Consider any tuple of $m$ marks in strictly increasing order of type. Use its first $a$ marks as the main indices $I$, its next mark as index $0$ and its last $b$ as indices in $J_0$. As in the detector proof, outside probability $q^{-n+O_q(L^2)}$ the labels are independent and the sums of the kernels $K_i$ and of the cokernel duals $H_i$ are both direct, simultaneously for every such tuple. The joint contractions of the main marks alone span $X^*$ by that proof.

## The small quotient

Write $\Phi(y,\ell)=\ell A(-)y\in X^*$. Work first in the abstract direct sum of cells $K_i\otimes H_j$ for $i\ne j$. Their images are taken by $\Phi$. All choices below that use random vectors are uniform in their specified sets.

Take a fixed ordering from the indices on the cells $K_i\otimes H_j$ with $i,j\in I$, $i\ne j$. Use the longest prefix of total dimension at most $n-4L$. Their available dimension is at least $a(a-1)L^2>n$ for large $n$. The difference between $n$ and the chosen dimension is between $4L$ and $4L+4L^2$.

To reduce this difference further, choose a constant number $r_0$ of independent vectors $v_{0,1},\ldots,v_{0,r_0}$ in $H_0$. Include the spaces
$$
                 K_i\otimes k v_{0,j}\qquad(i\in I)
$$
in order first by $j$ and then by $i$, stopping just before the total dimension would exceed $n-4L$. There is enough capacity since $r_0 a L>4L^2$ for a sufficiently large constant depending only on $C_q$. Each increment has size at most $2L$. Call the resulting abstract space $W$, so $\dim W=n-d$ with $4L\le d\le6L$. Put
$$
                  U=\Phi(W)\subseteq X^*,\qquad D=X^*/U.
$$

For each $j\in J_0$ choose nonzero $v_j\in H_j$ and $u_j\in K_j$ independently. Form for every $i\in I$ two lists of projected maps
$$
 \begin{aligned}
        R_{ij}&: K_i\to D,\quad y\mapsto \Phi(y,v_j)\bmod U,\\
        S_{ij}&: H_i\to D,\quad \ell\mapsto\Phi(u_j,\ell)\bmod U .
 \end{aligned}
$$
Call the choices successful if $\dim D=d$ and each of these $2a$ lists indexed by $j$ has only scalar intertwining pairs as in the rectangular estimate.

## Why the projections are uniform

We show that except for a set of sources of probability $q^{-\Omega_q(L)}$, every indicated increasing tuple has success probability at least $1/2$ over the vector choices. This formulation makes eligibility invariant under changes of basis.

Use the same first $m$ labels and conditional distributions as in the counting proof of the detector theorem. Denote the span of these labels by $X_0$. Expose their matrices and witnesses and fix the auxiliary vector choices, which use only the kernel and cokernel spaces and independent randomness. The other basis slices are uniform subject to annihilating the $m$ witnesses. These constraints involve only the diagonal cells $K_i\otimes H_i$. Thus their evaluations on any basis of $W$, together with the evaluations for all $R_{ij}, S_{ij}$ before projection, are independent uniform scalars. Indeed these vectors are linearly independent in off-diagonal cells, disjoint from the diagonal sum.

First require $U$ to restrict onto $X_0^*$. A failure would give a nonzero combination of the first $m$ matrices vanishing on $W$. Choose an active index $i$ in the combination and omit all cells involving index $i$. The remaining part has dimension at least
$$
                  n-d-8m L^2=n-o(n).
$$
It lies in the tensor product of the sums of $K_j,H_j$ with $j\ne i$, so injects into the domain for evaluating the reduced isomorphism of $M_i$. As in the joint contraction proof, omit the cross conditions on the first $m$ matrices. The remaining evaluations prescribe independent linear coordinates of this uniformly invertible matrix conditional on the others. Their probability is at most $q^{-n+o(n)}/C_\infty$. Union over $q^m$ combinations and use the unconditioned tuple weight bound $\mu^m q^{m(m-1)}=q^{o(n)}$ from the detector proof. Thus the expected total mass of such failures, summing over tuples and averaging vector choices, is $q^{-n+o(n)}$.

Given surjectivity onto $X_0^*$, the restriction kernel in $W$ has dimension $n-d-m$. Its images in $X_0^\perp$ form a uniform matrix of size $(n-m)$ by $(n-d-m)$ by the off-diagonal independence. The probability it fails to have full column rank is at most $q^{-d}$ by a union bound over nonzero vectors. On full rank we have $\dim D=d$. The restriction surjectivity also gives $X_0^\perp+U=X^*$. Thus conditional on $U$, the preprojection evaluations for the remaining lists, whose coordinates outside $X_0$ are fresh uniform variables, project independently and uniformly onto $D$. The rectangular estimate gives conditional failure probability at most $2a q^{-2L}$ for the lists.

For these latter failures we retain all cross conditions on the first $m$ matrices. The expected number of ordered tuples of marks with independent points and direct supports and with strictly increasing types is at most
$$
              (1+q^{-n+O_q(L^2)})\frac{\mu^m}{m!}.
$$
Indeed the independent-point witness estimate in [the factorial moment proof](../TensorProjectivePencils/RigidLocal.md) bounds the expectation before removing duplicate witness lines, with uniform relative error for every choice of types. The sum of products $\prod_i\mu_{c_i}$ over strictly increasing choices is at most $\mu^m/m!$. By (1) this expected count is at most $2q^{L/4}$. Consequently the expected sum over these tuples of their vector-choice failure probabilities is at most
$$
              q^{-n+o(n)}+2q^{L/4}(q^{-4L}+2a q^{-2L})
                       =q^{-\Omega_q(L)} .
$$
Markov's inequality proves the simultaneous success claim.

## Linear recovery

Use the mark decoder of the detector theorem on both sides. On the source take any increasing tuple of $m$ marks. Sample the auxiliary vectors and test success by ranks and linear equations. Repeat up to $O(n^3)$ times with a sufficiently large constant. On an eligible source one obtains a successful choice except with probability at most $q^{-12n^3}$. Keep just one successful set of vectors.

Try every target subset with the same distinct types, matching in increasing order. There are at most $2^{\lceil4\mu\rceil}$ subsets. Guess all images of the chosen vectors in the corresponding kernel and cokernel dual spaces. The number of guesses is at most $q^{2L(r_0+2b)}$. Reject invalid dependencies or dimensions. Each fixed match and guess defines the target $W',U',D'$ and its lists $R'_{ij},S'_{ij}$. For a transporter respecting the guesses, $\Phi$ is carried to $\Phi'$ by the inverse dual first map, and $U$ is carried to $U'$. This follows because the cells used in full are defined by their indices, and the partial cells use only the guessed images of the individual vectors.

Solve the linear equations for maps $P:D\to D'$, $Q_i:K_i\to K'_i$ and $V_i:H_i\to H'_i$,
$$
             P R_{ij}=R'_{ij}Q_i,\qquad
             P S_{ij}=S'_{ij}V_i .
$$
If a transporter respecting the guesses exists, this system has an invertible tuple of solutions. Composing with its inverse identifies all solutions with source endomorphism tuples. Success of the vector choice forces every individual pair to be a common scalar pair. Since the $D$ map is shared by all of them, the entire system has dimension one.

Thus only one-dimensional solution spaces need be tried, with all nonzero scalings. Use the resulting maps on the main kernels and cokernel duals to recover the first matrix by the joint contraction span. Finish by the fixed-first-matrix intertwining equations of the detector proof. Verify each map and suppress repetitions. Every actual transporter is covered by one of the guesses and the preceding argument. The number of guesses and the time outside detection are $q^{O_q(L)}\operatorname{poly}_q(n)$. Together with the decoder this proves the theorem. $\square$
