# Recovering comparisons of independent-entry tensors by differentiating a blow-up

Let $k=\mathbb F_4$, write $\sigma:x\mapsto x^2$, and consider
$$
 T\in X\otimes Z\otimes Y,\qquad
      \dim X=n,\quad \dim Z=a,\quad
      \dim Y=m=a(n-1)/2 .
$$
Use independent general linear maps $(g,h,f)$ in that order. Assume $12\mid a$ and $a\ge n^{10}$.

## 1. Result

**Theorem.** There is a deterministic polynomial-time test on the source entries. If it passes, all comparisons to any target can be enumerated deterministically in polynomial time, **without a TI oracle**. In particular this gives witnesses and exact counts for every simultaneous determinant triple. For independent uniform source entries, with probability $1-4^{-\Omega(\log^2 n)}$ the test passes even after arbitrary changes of bases. A failure of the test makes no assertion about the existence of comparisons.

The dimensions include, for example, $3\mid n$ and $a$ polynomial in $n$. Then all three mode dimensions are multiples of three and central scalar changes have trivial determinant image. The determinant character of the square exterior matrix in [Orientation](Orientation.md) is trivial too. In particular a single such character with scalar corrections cannot decide all determinant questions. The argument recovers the comparison on $X$ itself.

The new ingredient is a **uniform distribution on a space of coefficient tensors**. In the invertible case we differentiate the determinant with respect to the coefficient matrices used in the blow-up, keeping the input tensor fixed. We prove uniformity by resampling just one tensor column, using strict expansion to control all derivatives simultaneously. In the singular case pair a left and a right kernel vector. The resulting tensor lies in the same space, and an incidence count suffices in place of conditional uniformity. The second ingredient uses the Frobenius automorphism to extract many random ordinary matrix comparisons from a single such tensor.

For context see [Li, Li, Qiao, Tao and Wang, §1.3](https://arxiv.org/pdf/2604.00591#page=8) on independent entries and [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) on determinant constraints. This develops the reverse-index construction in [Extraction](Extraction.md) and the moment method in [OrbitSeed](OrbitSeed.md). The distinction between a shared index and independent copies in [OpenAI, *Arithmetic tensor geometry*, §1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf) is relevant here. We differentiate using exactly the same coefficient change in all blocks. This is an independent-entry theorem in a rectangular format. It leaves large cubes and the unrestricted problem open.

## 2. Coefficients and the two contractions

Put $E=X$, $F=\bigwedge^2 X$, $d=n$, $e=\binom n2$. Use the coefficient tuple
$$
     M_x:E\to F,\qquad v\mapsto x\wedge v.
$$
For any linear coefficient change $D:X\to\operatorname{Hom}(E,F)$ write $A_D=\sum_i D_{e_i}\otimes T_i$ in coordinates $T=\sum_i e_i\otimes T_i$, with $T_i:Y^*\to Z$. Set $A=A_M$, square of size $dm=ea$. Let
$$
             \mathcal D=\{D:D_x=P M_x+M_xQ\}
$$
where $P,Q$ range over endomorphisms of $F,E$ respectively. Write $\mathcal W=\mathcal D^\perp\le X\otimes E\otimes F^*$ for the annihilator under the natural pairing. We specify $W$ by its value at every $D$.
$$
\begin{array}{ll}
 A\text{ invertible}: & W(D)=\operatorname{tr}(A^{-1}A_D),\\
 A\text{ singular}: & W(D)=s A_D r,\qquad 0\ne r\in\ker A,\quad
                                  0\ne s\in\ker A^t .
\end{array}
\tag{1}
$$
Here $s$ acts as a row. In both cases $W\in\mathcal W$. For the inverse contraction the value on $\mathcal D$ is $a\operatorname{tr}P+m\operatorname{tr}Q=0$ in $k$. For the other it vanishes by the kernel equations.

All these tensors are computable by linear algebra. Under comparisons $W$ transforms by $g$ on $X,E$ and the inverse dual action on the exterior factor, that is, by
$$
                         (g\otimes g) W(\bigwedge^2g)^{-1}
$$
as a map on $\bigwedge^2 X$. In the singular case this holds when the two kernel vectors are transported by the induced domain and dual codomain maps. We can try all their images for logarithmic corank.

For the probability proofs write $q=4$. We first record a property of $M$ and its transposed tuple. For $0<U<E$ of dimension $j$,
$$
       \dim \sum_x M_x U-\frac ed j=\frac{j(n-j)}2>0,
$$
and the full source spans the full target under the tuple. Its endomorphisms, meaning pairs satisfying $P M_x=M_xQ$, are scalar since $Q$ preserves $\ker M_x=kx$ for each nonzero $x$. The dual tuple has the same properties with reciprocal slope. Indeed for $V\le F^*$ put $U=(\sum_x M_x^t V)^\perp$. Then $M_x U\subseteq V^\perp$ and the inequalities follow by taking dimensions. By [OrbitSeed, Section 4.1](OrbitSeed.md), for any number of parallel copies, the dimension inequality is non-strict and equality holds exactly on the subspaces which are the full input space tensored with a subspace of the copy coordinates. This follows by projecting away one copy, intersecting with it and observing that a zero-defect graph is a tuple endomorphism on each remaining copy.

## 3. The inverse contraction is uniform apart from a rare event

We prove for every $\mathcal B\subseteq\mathcal W$ that
$$
 \Pr(A\text{ invertible and } W\in\mathcal B)
       \le \frac{|\mathcal B|}{|\mathcal W|}+q^{-\Omega(a)}.
 \tag{2}
$$
Delete the last column of each $T_i$. Write $A_0$ for the resulting matrix, $A_{D,0}$ for its variation, and $U$ for the last $d$ columns of $A$, so $A=[A_0,U]$. Write $U_D$ for their variation. We need only consider $A_0$ of full column rank. Choose a basis $s_1,\ldots,s_d$ of its left kernel, stacked as a matrix $S$. For each $D$ choose $S'$ satisfying
$$
                    S'A_0+S A_{D,0}=0 .
 \tag{3}
$$
We claim that except on an event of probability $q^{-\Omega(a)}$ over the first columns, **for every** $D\notin\mathcal D$ and every choice in (3), the map
$$
 Z\longrightarrow (F^*)^d\oplus(F^*)^d
 \tag{4}
$$
whose components are the rows of $S,S'$ viewed in $F^*\otimes Z^*$ is surjective. The claim only concerns $A_0$ of full column rank.

### 3.1. Counting the exceptional events

Consider the linear tuple on $F^*\oplus F^*$ given by
$$
 N_x=\begin{pmatrix}M_x^t&0\\D_x^t&M_x^t\end{pmatrix}
$$
and take $d$ parallel copies. For any subspace $J$ of its input write $NJ=\sum_x N_xJ$. Project onto the first half and intersect with the second half. The two ordinary dual tuple inequalities yield
$$
                   \dim NJ\ge(d/e)\dim J .
$$
Suppose $J$ is the image in (4) and equality holds. Both half inequalities are then equalities. The first projection is the full first half by the parallel-copy equality description and independence of the rows of $S$. The intersection with the second half is $F^*\otimes V$ for a subspace $V\le k^d$. The intersection of $NJ$ with the second output half is exactly $E^*\otimes V$ by equality of dimensions.

If $V$ is proper, choose a linear functional $\lambda$ on $k^d$ vanishing on $V$ and a vector $v$ with $\lambda(v)=1$. In $J$ take lifts of $u\otimes v$ from the first half and apply $\lambda$ to the second components. This gives a well-defined linear map $B:F^*\to F^*$. The same operation on $NJ$ gives $C:E^*\to E^*$. Applying $N_x$ to those lifts gives
$$
                   D_x^t+M_x^tB=C M_x^t ,
$$
contradicting $D\notin\mathcal D$. Thus equality forces (4) onto.

For fixed $D,J$, there are at most $q^{a\dim J}$ choices of arrays $S,S'$ of image $J$. The probability of their simultaneous row equations $SA_0=0$ and (3) is $q^{-(m-1)\dim NJ}$, since each of the $m-1$ independent tensor columns is uniform and the equations on it range over $NJ$. A strict inequality of dimensions has gap at least $1/e$, so the combined exponent is at most
$$
                 -m/e+2d^2=-a/d+2d^2 .
$$
In this particular tuple $d/e=2/(n-1)$ and the gap is at least $1/(n-1)$, improving the bound to $-a/2+2d^2$. There are at most $q^{nde}$ choices of $D$ and $q^{(2de)^2}$ subspaces $J$. The assumption on $a$ proves the claim by a union bound.

### 3.2. The last column

Now fix good first columns and condition on $C_0=SU$ at any invertible value of positive probability. The last tensor column remains uniform on an affine subspace. Complete $S$ to an invertible matrix of rows by putting rows $R$ above it such that $R A_0=I$. Over the dual numbers with parameter $\epsilon$, multiply $A+\epsilon A_D$ on the left by the rows $R,S+\epsilon S'$. The lower left block vanishes by (3). Differentiating the product of the two diagonal determinants and removing the determinant of this row change gives
$$
 W(D)=\text{constant}+
           \operatorname{tr}\left(C_0^{-1}(S'U+S U_D)\right),
 \tag{5}
$$
where the constant depends only on the fixed data and $D,S'$. This uses the identity $[\epsilon]\det(I+\epsilon B)=\operatorname{tr}B$.

Hence $W$ is affine linear on the conditioned columns. For any $D\notin\mathcal D$ the last term varies nontrivially. Indeed vary just one last column vector $z_i\in Z$ of $T_i$ by a vector killed by all the $S$ rows in (4), with arbitrary prescribed values in the $S'$ rows. This is possible by surjectivity. Then $SU$ and $S U_D$ stay fixed while $S'U$ varies by $B_0 M_{e_i}$ for an arbitrary $B_0:F\to k^d$. Its pairing with $C_0^{-1}$ is nonzero for some $B_0$. Thus the image has no extra linear equation inside $\mathcal W$ and is all of $\mathcal W$, proving (2).

## 4. Singular matrices

For the same $\mathcal B$ we claim
$$
 \Pr(\exists\ 0\ne r,\ 0\ne s\text{ as in (1) with }W\in\mathcal B)
        \le q\,\frac{|\mathcal B|}{|\mathcal W|}+q^{-\Omega(a)}.
 \tag{6}
$$
First, except with probability $q^{-\Omega(a)}$ every nonzero right kernel vector has full rank as a map $Y\to E$, and similarly every left kernel vector as a map $Z\to F^*$. For a fixed image $J\le E$ the expected number of such right vectors is at most $q^{m\dim J-a\dim MJ}$. For proper nonzero $J$ use Section 2, and for left vectors use the dual inequality with gap at least $1/(n-1)$. The subspace counts are bounded by $q^{\max(d^2,e^2)}$.

For a fixed full-rank pair $r,s$, choose coordinates on $Y,Z$ so these maps are projections onto the first $d,e$ coordinates respectively. The corner consisting of the first $e$ rows and first $d$ columns of each $T_i$ identifies with $X\otimes E\otimes F^*$, and the resulting $W$ in (1) is precisely this corner under that identification. The equations on it are exactly membership in $\mathcal W$. Indeed $Ar=0$ in those rows gives vanishing against $P M_x$ for every $P$, and $sA=0$ in those columns gives vanishing against $M_x Q$ for every $Q$. These $e^2+d^2$ conditions have a single dependence by the scalar endomorphism property, so $\dim\mathcal D=e^2+d^2-1$. The other rows contribute $e(a-e)$ independent conditions, and the other columns $d(m-d)$ independent conditions, on disjoint entries. They have these ranks by spanning for $M$ and $M^t$. Thus the total probability of the pair is $q^{-2md+1}$ and its conditional corner is uniform in $\mathcal W$. Sum over at most $q^{2md}$ pairs. This proves (6) without any independence assumption on the chosen kernel bases.

## 5. Obtaining a random alternating map and fresh forms

For the next three sections take $W$ uniform in $\mathcal W$. We use characteristic two explicitly. Let $\Gamma^2 X$ be the subspace of symmetric tensors in $X\otimes X$, with dual $S^2 X^*$, the space of formal quadratic forms. Write $X^\sigma$ for the Frobenius twist, on which $g$ acts by $g^\sigma$ entrywise. There is a surjection
$$
          \pi:\Gamma^2 X\to X^\sigma
$$
taking the diagonal entries in coordinates. Its kernel is the copy of $\Lambda^2 X$ sending $u\wedge v$ to $u\otimes v+v\otimes u$.

In coordinates write $W^{ij}_{kl}$ for the output coefficients of $W(e_k\wedge e_l)$. The two conditions defining $\mathcal W$ are
$$
            W^{ij}_{kl}=W^{ji}_{kl},\qquad
            \sum_i W^{ij}_{il}=0\quad \text{for all } j,l.
 \tag{7}
$$
These follow by pairing with the two kinds of coefficient changes in Section 4. In particular the map
$$
                   C(x,y)=\pi W(x\wedge y)
$$
is an alternating bilinear map into $X^\sigma$.

**Sampling lemma.** The table of $C$ is uniform among all such alternating maps. After fixing $C$ consider a list of quadratic forms $Q_i\in S^2 X^*$. If their polars are independent and every nonzero combination of the polars has matrix rank greater than four, the forms
$$
                   W^* Q_i\in\bigwedge^2 X^*
$$
are independent uniform alternating forms. Here $W^*$ uses the target $\Gamma^2 X$ for $W$. In particular, on $u\otimes u$ the functional $Q_i$ has its quadratic value, and on $u\otimes v+v\otimes u$ it has the polar value. The same conclusion applies sequentially, conditional on the preceding answers to such evaluations.

To prove this, view the last equations of (7) as a contraction to $\operatorname{End}(X)$ pairing with a matrix variable $B$. Restrict the varying part of $W$ to $\Lambda^2 X\otimes\Lambda^2 X^*$, which fixes the diagonals. The dual contraction on this part is, up to a transpose convention, the operator
$$
             u\wedge v\longmapsto Bu\wedge v+u\wedge Bv .
 \tag{8}
$$
This follows by inserting the symmetric representative of a wedge. Its kernel as a function of $B$ is the scalar matrices, by using distinct basis indices to kill off-diagonal entries and comparing diagonal entries. Thus the contraction onto trace-zero matrices is surjective. On arbitrary symmetric outputs the contraction has trace zero by cancellation in (7), so every prescribed diagonal table is achievable.

On the varying part, the dual of the list of evaluations is the space of operators on $\Lambda^2 X$ of the form $\sum_i v_i\otimes\operatorname{pol}(Q_i)$ with arbitrary $v_i\in\Lambda^2 X$. No nonzero such operator can equal (8). Indeed the transpose of (8) takes a decomposable covector wedge to a sum of two decomposable wedges, of rank at most four, whereas the transpose of a list operator takes values in the polar span. Decomposable wedges span. Independence of the polars proves full joint rank of the evaluations even after fixing the contraction. For a sequential choice, fix the transcript up to the preceding step. It specifies exactly the earlier affine equations, so the same linear argument applies.

## 6. The Hermitian form and the quadratic evaluations

Put $B_x y=C(x,y)$, using matrices in the chosen bases, and form
$$
          H(x^\sigma,y)=\operatorname{tr}(B_x^\sigma B_y)
                       =(x^\sigma)^t H y.
 \tag{9}
$$
The map $x\mapsto x^\sigma$ is entrywise squaring into the twisted copy. Thus $H$ also denotes a bilinear pairing $X^\sigma\times X\to k$. It is Hermitian since $\sigma^2=1$ and trace is cyclic. It transports under $g$ because $B'_{gx}=g^\sigma B_x g^{-1}$. Define
$$
                    Q_y(x)= C(y,x)^t H x .
 \tag{10}
$$
The quadratic form depends linearly on $y$. We need the following properties, in fixed coordinates or after arbitrary changes of bases.

1. Except with probability $q^{-\Omega(\log^2 n)}$, the radical of $H$ has dimension at most $\lceil\log_q n\rceil$.
2. Except with probability $q^{-\Omega(n^2)}$, every $Q_y$ for $y\ne0$ has polar of rank greater than four.

Here are details that account for the dependence of $H$ on $C$. For a coordinate space $S$ of size $l\le n/8$ let $J$ denote the complementary indices. Expose all $B_i=B_{e_i}$ with $i\in S$, i.e. all values of $C$ with one argument in that space. The entries $H_{ij}$ for $i\in S,\ j\in J$ are then affine linear in the fresh $C(e_j,e_k)$ for distinct $j,k\in J$. These entries are conditionally uniform jointly except on an exposure event of probability $q^{-\Omega(n^2)}$.

Indeed, a linear dependence with coefficients $z_{ij}$ would require
$$
        \sum_{i\in S} z_{ij} B_i^\sigma(k,-)
              =\sum_{i\in S} z_{ik} B_i^\sigma(j,-)\qquad(j,k\in J).
 \tag{11}
$$
If column $j$ of $z$ is nonzero this forces the indicated nontrivial combination of the $B_i^\sigma$ to have rank at most $l$ on rows $J$, by the span of the $l$ rows on the right. On rows and columns $J$ that combination is a uniform square matrix before exposure. The probability is $q^{-\Omega(n^2)}$ by counting kernels and taking a union bound over $q^l$ combinations.

To bound the radical take $l=\lceil\log_q n\rceil$. Vanishing of the cross rectangle costs $q^{-l(n-l)}$ on good exposures. Among exposed entries, vanishing of the strictly upper triangle of $H_{SS}$ costs at most $q^{-\binom l2}+q^{-\Omega(n^2)}$. Indeed after fixing entries involving $S$ in the rows or columns of each $B_i$, the blocks $B_i(J,J)$ remain independent uniform matrices. Expose them in order. For the next matrix the required pairings with earlier ones are affine linear and independent if the preceding blocks are independent as vectors, by the trace pairing. Failure of this independence costs $q^{-\Omega(n^2)}$. Combining the two bounds, then taking a union over $O_q(q^{l(n-l)})$ possible $l$-spaces, proves the first property by basis invariance.

For the second, fix $y=e_1\in S$ and $l=\lfloor n/8\rfloor$. The matrix of the quadratic (10) restricted to $S$ is
$$
                 B_y(S,S)^t H_{SS}+B_y(J,S)^t H_{JS}.
$$
With failure $q^{-\Omega(n^2)}$, $B_y(J,S)$ has rank at least $l/2$ by the uniform columns except the zero column at $y$. Choose $\lfloor l/2\rfloor$ independent columns on this exposure. On the corresponding principal block the displayed matrix is uniform by (11) and Hermitian symmetry. Its polar is a uniform alternating matrix on that block. The probability of rank at most four is $q^{-\Omega(n^2)}$, even bounding the number of rank-four-or-less matrices by all factorizations through four coordinates. Sum over all nonzero $y$ by basis invariance. This proves the assertions.

## 7. Producing an ordered tuple of matrices

We now describe two equivariant procedures. Both give $32$ matrices of size $n$, transforming by common invertible row and column changes. The right change of basis is $g$ in the equations $P D_i=D_i' g$.

### 7.1. Invertible $H$

Set $C_0=C$. Use $H$ fixed throughout the recursion. Given $C_j$, form
$$
 Q_{j,y}(x)=C_j(y,x)^t H x,\qquad
       C_{j+1}(x,z)^t H y=(W^*Q_{j,y})(x,z).
 \tag{12}
$$
This determines the next alternating map because $H$ is invertible. Use $j=0,\ldots,31$. By Sections 5 and 6 the first list indexed by a basis of $y$ gives a fresh uniform $C_1$. For each fresh map, its next list extends the polar-span condition with failure probability $q^{-\Omega(n^2)}$. To see this, fix $y\ne0$ and condition on all data before this map was generated. The matrix of $C_j(y,-)$ is uniform subject to killing $y$. On a complement of $ky$ the polar in (12) is a uniform alternating form since $H$ is nonsingular. Adding any fixed combination of the previous polars preserves this bound on the restricted space. Union over at most $q^{32n}$ choices of $y$ and coefficients. Thus one can couple the resulting list with 32 independent uniform alternating maps, with disagreement probability $q^{-\Omega(n^2)}$ apart from the exceptions of Section 6.

Writing $B_{j,y}=C_j(y,-)$, take the matrices of
$$
                    (x^\sigma,y)\longmapsto
                     \operatorname{tr}(B_x^\sigma B_{j,y}),
                     \qquad j=1,\ldots,32 .
 \tag{13}
$$
For all but a $q^{-\Omega(n^2)}$ fraction of the original $C$, this map from a fresh alternating table to a matrix is surjective. We verify it here.

A nonzero dependence would give a nonzero $n$-by-$n$ matrix $R$ whose $j$th column contains the dependence coefficients for column $j$ of (13). Write $A(v)=\sum_i v_i B_i^\sigma$, using the original basis matrices of Section 6. As in (11), the equations are
$$
                       z^t A(Rx)y=x^t A(Rz)y
                        \qquad(x,y,z\in k^n).
 \tag{14}
$$
If $R$ has rank $0<r<n$, all outputs $A(\operatorname{im}R)X$ lie in $(\ker R)^\perp$. For fixed input and output spaces of dimensions $r,r$ this costs
$$
                  q^{-(n-r)(r(n-r)+\binom r2)}
$$
since $A(v)y$ is a uniform alternating table in $v,y$. Sum over the $O_q(q^{2r(n-r)})$ choices and all $r$. For invertible $R$, replace $y$ by $Rw$ in (14). The trilinear form $z^t A(Rx)Rw$ is then symmetric in the first two variables and alternating in the last two, hence alternating in all three in characteristic two. For fixed $R$ this costs $q^{\binom n3-n\binom n2}$ since the original table is uniform. Sum over at most $q^{n^2}$ choices. This proves the claimed surjectivity. Consequently (13) gives the desired coupling to independent uniform square matrices.

### 7.2. Singular $H$

Choose and mark any nonzero $u$ in its radical. On the target try all nonzero vectors of the corresponding radical as its image. Use
$$
             P_u=B_u^\sigma B_u,\qquad
             D_1=W^* Q_u,\qquad
             D_{j+1}=W^*(x\mapsto D_j(x,P_u x))
                    \quad(1\le j<32).
 \tag{15}
$$
Here $P_u$ acts by conjugation under $g$ and the $D_j$ are alternating forms on $X$. For each fixed nonzero $u$ they can be coupled with independent uniform alternating forms, apart from the polar exception of Section 6 and probability $q^{-\Omega(n^2)}$.

Indeed the map
$$
              D\longmapsto DP_u+P_u^tD
$$
on alternating matrices has rank $\Omega(n^2)$ except with probability $q^{-\Omega(n^2)}$ over $C$. To prove this take $u=e_1$ and disjoint index sets $I,J,L$ each of size $l=\lfloor n/5\rfloor$ outside that coordinate. Write $B=B_u$. The $I,J$ block of $P_u$ contains the summand $B(I,L)^\sigma B(L,J)$. Holding every other entry of $B$ fixed, this product uses independent uniform rectangular entries, and all other summands in the block are fixed. The second matrix has rank at least $l/2$ with the required probability. Restrict to $\lfloor l/2\rfloor$ independent columns there, making the corresponding columns of the block of $P_u$ uniform. Thus this block has rank at least $l/4$ with the required probability. For $D$ supported on $I,I$, the $I,J$ block of the displayed map is $D(I,I)P_u(I,J)$. Its rank as a linear mapping on alternating matrices is $\Omega(l^2)$ by counting the alternating forms vanishing on the column space.

The first polar is good by Section 6. At each subsequent step, for an independent uniform alternating $D_j$, the probability that the next polar plus a fixed combination of previous ones has rank at most four is $q^{-\Omega(n^2)}$, by the rank bound just proved and the $q^{O(n)}$ possible small-rank matrices. Use the sequential sampling lemma as in (12). This holds simultaneously as a success bound for every possible $u$ by a union bound. There is no need for independence between choices of $u$.

### 7.3. The common linear test

For both kinds of resulting list require
$$
        \{(P,Q): P D_j=D_j Q\ \text{for all } j\}
                   =k(I,I).
 \tag{16}
$$
Here $D_j$ denotes (13) or (15). For independent uniform square matrices this holds with probability $1-q^{-\Omega(n)}$ by [Higher, Section 5](Higher.md). For independent uniform alternating matrices the same estimate holds as follows.

First, except with exponentially small probability the tuple strictly expands over $k$. For fixed spaces of dimensions $r$ and $n-r$ its vanishing on their product requires at least $r(n-r)/3$ independent conditions per form for $n\ge6$. The wedge span has dimension $r(n-r)-s(s+1)/2$ where $s$ is the intersection dimension, by adapted bases. Sum over $O_q(q^{2r(n-r)})$ pairs for $0<r<n$. Consequently, as in [Stable, Section 3](Stable.md), every nonzero pair in (16) is invertible, so a nonscalar pair must have no rational eigenvalue on either side. Its generalized eigenspaces over the closure have dimensions at most $n/2$ by Frobenius. Take a sum of generalized eigenspaces of $Q$ of total dimension between $n/4$ and $3n/4$, by adding until first reaching $n/4$. If the corresponding sum for $P$ has larger dimension, use the complementary eigenvalue set instead. We now have a subspace of dimension $j$ in this interval which every $D_j$ in the tuple must send into a space of dimension at most $j$. Thus the equations over the closure impose at least $j(n-j)/3\ge n^2/16$ conditions per matrix. To obtain a strict margin in the union bound, for all sufficiently large $n$ use the sharper $0.45j(n-j)$ from the same wedge formula. Rank of the original equations is preserved by extension. The $q^{2n^2}$ possible pairs are therefore covered by 32 independent forms.

For (15) the $q^{-\Omega(n)}$ failure bound for (16) is used **only for the chosen mark**. Conditional on $C$ the mark is fixed, so there is no union over $q^n$ vectors at this step. For basis-independent success one can instead sum over the polynomial number of marks in the radical on the event of Section 6. The couplings above are conditional on $C$ satisfying the stated tests and rank bounds. Thus (16) succeeds on all these marks with the claimed overall probability.

## 8. The algorithm and its success probability

Compute $A$ and require its corank $t$ to be at most $\lceil\log_q n\rceil$. If $t>0$ choose a nonzero vector in each of the two kernels in (1). Form $W$, $C$ and $H$. Bound the radical dimension as in Section 6. In the singular Hermitian case mark one nonzero vector in the radical. Compute the appropriate tuple of Section 7 and require (16). These are source tests. We also require that the ordered matrix tuple $T_i:Y^*\to Z$ have only scalar simultaneous endomorphism pairs. We justify this last test below.

On the target, reject a mismatch of $t$ and try the possible images of both kernel vectors if used, at most $q^{2t}$ choices. For each choice form $W',C',H'$, skipping mismatched radical dimensions. In the singular Hermitian case enumerate the images of the marked vector in the radical, at most $q^{\lceil\log_q n\rceil}$ choices. For the resulting matrix tuple solve
$$
                         P D_j=D'_j G\quad(1\le j\le32).
$$
Every genuine comparison supplies an invertible solution with $G=g$ and $P=(g^\sigma)^{-t}$ in (13) or $P=g^{-t}$ in (15). If any invertible solution exists the whole space is a line by (16). Keep only lines with invertible generators and try each nonzero common multiple. For each candidate $g$ solve for the other two maps by writing the target with first basis $g e_i$, obtaining matrices $T'_i$ in those coordinates. The required equation is $hT_i=T'_i f^{-t}$. Solve in $h,f^{-t}$ by linear algebra. The ordered tuple test again implies that an invertible solution forces the space to be a line. Try all nonzero multiples of an invertible generator, verify the original tensor comparison and remove duplicate triples. This is exhaustive on any passing source independently of the distribution. Grouping by the three ordinary determinants gives the stated outputs.

For the ordered tuple test first prove strict expansion with slope $a/m$. A fixed $j$-space mapping into a fixed $l$-space with $1\le j<m$ and $l\le aj/m$ costs probability $q^{-nj(a-l)}$. Put $x=j/m$ and $y=l/a\le x$. The exponent for counting the two spaces is bounded by
$$
                 j(m-j)+l(a-l)\le (m^2+a^2)x(1-y).
$$
The probability exponent is $nma\,x(1-y)$, with $nma-m^2-a^2=\Omega(m^2)$ and $x(1-y)\ge x(1-x)$. Sum over dimensions and also exclude failure to span the whole output, of probability at most $q^{a-nm}$. This proves expansion with exponentially high probability. Kernels and images then show that every nonzero endomorphism pair is invertible, using the slope $a/m$ on both spaces as in Section 7. A nonscalar pair therefore has no rational eigenvalue and the largest geometric eigenspace of its output component has dimension at most $a/2$. By the Jordan block argument of [Stable, Section 3](Stable.md), the intertwining equation costs at least $am/2$ conditions per matrix. Summing over the at most $q^{a^2+m^2}$ pairs works since
$$
                   nam/2-m^2-a^2=a^2(n-5)/4 .
$$

Finally the corank cutoff fails with probability $q^{-\Omega(\log^2 n)}$ by [OrbitSeed, Section 4](OrbitSeed.md), applied with $d=n$, $e=\binom n2$, denominator of $e/d$ at most two, and $a\ge n^{10}$. The independent square law at the cutoff has that bound by counting subspaces in its kernel. For uniform $W\in\mathcal W$, Sections 5–7 bound the exceptional fraction by $q^{-\Omega(\log^2 n)}$, including the possibility of any bad radical mark when the dimension passes. Apply (2) and (6). The latter estimate controls every nonzero choice of the two kernel vectors at once. The construction is equivariant with these marks, and the tested dimensions and endomorphism spaces are invariant. This proves the source guarantee under arbitrary changes of bases and completes the theorem.

The use of the field of four elements is substantive. Characteristic two makes diagonal extraction possible, and the order-two Frobenius makes (9) an ordinary Hermitian pairing. The uniformity arguments for derivatives and kernel pairs are separate from those operations.
