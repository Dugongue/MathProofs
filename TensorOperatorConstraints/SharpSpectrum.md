# Quadratic rank bounds for the two intrinsic operators on matrices

**Research draft.** Fix a finite field $k=\mathbb F_q$ of characteristic two. Let $T\in X\otimes Y\otimes Z$ have three distinguished modes of dimension $n$ and write $U=\nabla D(T)$ for the [mixed discriminant gradient](../TensorGradientRanks/Gradient.md). For first-mode slices $T_i,U_i$ and matrix units $E_{ij}$ on $X$, put
$$
      \Phi_Y(E_{ij})=T_j U_i^{\mathsf T},\qquad
      \Phi_Z(E_{ij})=T_j^{\mathsf T}U_i,\qquad
      \Theta_Y=\Phi_Y^*\Phi_Y,\qquad \Theta_Z=\Phi_Z^*\Phi_Z.
$$
Adjoints use the nondegenerate trace pairing $\operatorname{tr}(AB)$ on each matrix space. Thus $\Theta_Y,\Theta_Z$ are the two versions of the [intrinsic operator on matrices](../TensorTraceExtensions/Orthogonal.md). They act on $\operatorname{End}(X)$ of dimension $N=n^2$. Under a change of bases $(f,g,h)$ they transform by similarity under $A\mapsto fAf^{-1}$ and the same scalar weight $(\det f\det g\det h)^2$.

**Theorem.** There are absolute constants $c,c'>0$ with the following property for all sufficiently large $n$. Fix any family $\mathcal R$ of at most $q^{c'n^3}$ linear maps on $\operatorname{End}(X)$, independently of $T$. For a uniform source, except with probability $O_q(q^{-2n})$,
$$
              \operatorname{rank}(\alpha\Theta_Y+\beta\Theta_Z-R)
                           \ \ge\ c n^2
              \tag{1}
$$
simultaneously for $(\alpha,\beta)\in k^2\setminus\{(0,0)\}$ and $R\in\mathcal R$. This also holds conditional on any fixed value of $D$. In particular one can take all
$$
                 R(A)=a A+b\operatorname{tr}(A)I .
$$
For these shifts the result is simultaneous in every presentation, and over the algebraic closure with $c$ replaced by $c/3$. Thus every geometric eigenspace of every nonzero linear combination has codimension at least $(c/3)n^2$. Here the linear combination refers to coefficients not both zero.

The argument uses the slice estimates behind [the sharper Fourier bounds](../TensorGeometricComparison/SharpBias.md). The [third moment, §4](../TensorTraceExtensions/ThirdMoment.md) is the only distributional bound on the gradient needed. We expose ordinary slices and prove a statement uniform over a short list of possible gradient slices. This avoids treating the gradient as independent of the tensor.

## 1. Products of matrices from a space of large minimum rank

Set $l=32$, $\eta=1/400$, and $\gamma=\eta^2/(8l)$. Suppose a matrix space $\mathcal V$ has every nonzero element of rank at least $\eta n$. Consider any operator on square matrices
$$
                  Y\longmapsto\sum_{i=1}^s A_i Y B_i
$$
where $1\le s\le2l$, the $A_i\in\mathcal V$ are linearly independent and the $B_i\in\mathcal V$ are nonzero. Its rank is at least $\gamma n^2$.

Indeed choose $h=\lfloor\eta n/(2s)\rfloor$ vectors $v_j$ making all $A_i v_j$ independent. After the first $j$ vectors, the probability a uniform next vector violates independence is at most $q^{s+sj-\eta n}$. For each nonzero coefficient vector the corresponding matrix has rank at least $\eta n$, and its image of the new vector must lie in a space of dimension $sj$. Thus the choice is possible at every step for large $n$. Restrict $Y$ to $\sum_j v_j z_j^{\mathsf T}$. In the resulting output the independent column vectors $A_i v_j$ let us read off each row $z_j^{\mathsf T}B_i$. Using just $i=1$ gives rank at least $h\eta n\ge\gamma n^2$.

In particular the bound applies to every nonzero coefficient tensor in $\mathcal V\otimes\mathcal V$ expressible as a sum of at most $2l$ simple tensors, acting by left and right multiplication. Take a basis of the first factors, collect the terms and remove zero second factors.

## 2. The rectangular block to test

Set
$$
           \delta=\gamma/(1000l),\quad t=\lfloor\delta n\rfloor,
           \quad m=\lfloor n/2\rfloor,\quad d=\lfloor mt/16\rfloor .
$$
All estimates are asymptotic, in particular $t>2l$. For now fix **any** ordered independent list $V_1,\ldots,V_t$ spanning a matrix space $\mathcal V$ as in §1. Later we take $V_i=U_i^{\mathsf T}$. Fix $(\alpha,\beta)\ne(0,0)$.

Consider the rectangular matrix with rows $(x,i)$ and columns $(z,j)$ for
$$
           1\le x\le m<z\le n,\qquad 1\le i,j\le t
$$
and entries
$$
         \alpha\operatorname{tr}(T_x V_i T_z V_j)
           +\beta\operatorname{tr}(T_x V_j T_z V_i) -R_{xi,zj}.
           \tag{2}
$$
Here $R_{xi,zj}=\operatorname{tr}(R(E_{ix})E_{jz})$ is prescribed. For the actual gradient list, (2) is a submatrix of the bilinear form obtained by pairing the operator in (1) with the trace pairing. For the second term this follows by transposing the product and cyclically rotating the trace. Thus its rank is a lower bound in (1).

The two sets of ordinary slices $T_x$ and $T_z$ are independent. We first use the $m$ left slices to control the coefficient rank of several simultaneous columns coming from one right slice.

## 3. The left slices

For every ordered independent list $W_1,\ldots,W_l$ in $\mathcal V$ we claim that the matrices
$$
            \alpha W_j T_x V_i+\beta V_i T_x W_j,
                       \quad x\le m,\ i\le t,\ j\le l,
                       \tag{3}
$$
span dimension at least $lmt/2$ except with probability at most $q^{-\gamma n^3/24}$ for the fixed list $V_i$ and coefficients. The probability includes the union over the $W_j$.

Choose a basis $A_1,\ldots,A_{t-l}$ of a complement to the span of the $W_j$ in $\mathcal V$. Retain the matrices in (3) with the $V_i$ replaced by the $A_i$, using linear combinations. For one fixed $x$ any nonzero coefficient array in the $l(t-l)$ slots gives an operator in the variable $T_x$ of rank at least $\gamma n^2$. Indeed its coefficient tensor is
$$
       \sum_{i,j} c_{ij}
                 (\alpha W_j\otimes A_i+\beta A_i\otimes W_j).
$$
The two orientations are in disjoint tensor blocks, so it is nonzero even if $\alpha=\beta$. Collecting for each $j$ writes it as at most $2l$ simple tensors. Apply §1.

Expose the left slices successively. At each step failure to add all $l(t-l)$ new dimensions requires one of these nontrivial combinations to enter the previous span, of dimension at most $mlt$. Thus the conditional failure probability is at most
$$
          q^{lt+mlt-\gamma n^2}\le q^{-\gamma n^2/2}.
$$
Fewer than $m/4$ failed steps give dimension at least $(3m/4)l(t-l)\ge lmt/2$ for large $n$. By the conditional bound the probability of at least $m/4$ failures is at most $2^m q^{-\gamma n^2m/8}$. There are at most $q^{lt}$ choices of the $W_j$. The union proves the claim.

## 4. The right slices

Condition on left slices satisfying §3. Reveal the right slices one by one, adding the $t$ columns of (2) for each new slice. Suppose the accumulated column span has dimension less than $d$. If a step increases its dimension by at most $t-l$, some $l$ independent linear combinations of the new columns belong to the preceding span. Such combinations give $l$ independent $W_j$ in $\mathcal V$ by using their coefficients on the list $V_i$.

For fixed combinations the joint linear map from the fresh matrix $T_z$ to those $l$ columns, before subtracting the prescribed shifts, has rank at least $lmt/2$. Indeed its coefficient matrices for the trace pairing are exactly (3). The product of $l$ copies of the preceding span has dimension at most $ld$. Thus the probability of this event at the given step, including the choices of combinations, is at most
$$
                  q^{lt+ld-lmt/2}\le q^{-lmt/3}.
$$
This uses the independence of $T_z$ from everything exposed previously. The affine shifts preserve the bound.

If the final rank is below $d$, at most $d/(t-l)\le m/8$ steps added more than $t-l$ dimensions. In particular at least $3n/8$ steps had the small increment just bounded while the preceding span was below $d$. Hence the conditional probability of final rank below $d$ is at most
$$
                   2^n q^{-lmtn/8}
                   \le q^{-1.8tn^2}
                   \tag{4}
$$
for large $n$, since $l=32$ and $m=\lfloor n/2\rfloor$.

## 5. Substituting the actual gradient

Take $c'=\delta/8$. The number of possible ordered lists $V_1,\ldots,V_t$ is at most $q^{tn^2}$. The number of coefficient pairs is at most $q^2$ and the number of shifts is at most $q^{c'n^3}$. The two failure bounds $q^{-\gamma n^3/24}$ and (4) survive the union over all these choices with remaining failure $q^{-\Omega(n^3)}$. Thus the conclusion holds for all eligible lists, including a list chosen using the entire source.

Now take $V_i=U_i^{\mathsf T}$, $1\le i\le t$. By [the third moment slice estimate](../TensorTraceExtensions/ThirdMoment.md), a fixed nonzero combination has rank below $\eta n$ with probability at most
$$
                     O_q(n^2) q^{3\eta n-2.01 n}.
$$
Summing over the at most $q^t$ choices costs $O_q(q^{-2n})$ since $3/400+\delta<0.01$. Outside this failure the list is independent and has the required minimum rank. Consequently (1) holds with $c=\delta/40$, since $d\ge c n^2$ for large $n$. The [determinant distribution](../TensorGradientRanks/Gradient.md) gives each fixed fiber probability $q^{-1}+O_q(q^{-2n})$, so conditioning on a fiber costs only a constant factor.

### Shifts and geometric eigenspaces

The particular shifts $A\mapsto a A+b\operatorname{tr}(A) I$ are stable as a family under conjugation and scalar rescaling. This proves the assertion over all presentations for those shifts. To pass to arbitrary extension coefficients first omit the trace term. If $\alpha,\beta,a$ are algebraic with $(\alpha,\beta)\ne(0,0)$, expand their coefficient triple in a ground basis of the span of its three entries. The ground coefficient triples in this expansion are linear combinations over the extension of the first at most three Frobenius conjugates of the original triple. Indeed the Moore matrix on the basis elements is invertible, since a nonzero linearized polynomial with powers through $q^{h-1}$ cannot vanish on an $h$-space. At least one ground triple has a nonzero first or second coefficient. Every conjugate matrix has the same rank, so the original rank is at least $d/3$ by subadditivity. A trace term changes rank by at most one, leaving $d/3-1\ge(c/3)n^2$ for large $n$. This proves the geometric assertion. $\square$

## 6. Consequences and limits

* For each of the two operators, every geometric eigenspace has dimension at most $(1-c/3)N$. In particular each $\Phi$ has rank at least $cN$ by (1) with zero shift. The conclusions for the three choices of the first mode hold simultaneously by a finite union.
* One may simultaneously subtract any sum of $\lfloor c'n/2\rfloor$ maps $A\mapsto P_i A Q_i$ with arbitrary ground matrices $P_i,Q_i$. Indeed there are at most $q^{2n^2\lfloor c'n/2\rfloor}$ choices. This family is stable under presentation changes. Thus no such sum agrees with a nonzero ground combination of the intrinsic operators on a subspace of codimension less than $cN$.
* In fixed matrix-unit coordinates one can instead allow changes to any $\lfloor c'n^3/(1+4\log_q n)\rfloor$ entries of the $N$ by $N$ operator matrix. List the changed positions and values, padding by zero changes. There are at most $q^{c'n^3}$ possible error matrices. The resulting matrices still have rank at least $cN$. This last statement is in fixed coordinates.

The constants are small. A lower bound on rank distance from the scalars excludes very large eigenspaces, but by itself gives neither a growing lower bound on the minimal polynomial degree nor a small distinguished eigenspace. The operators act on matrices. No intrinsic nonscalar endomorphism of the original mode is obtained here.
