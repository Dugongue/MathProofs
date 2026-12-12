# Fourier tests of partial contractions with two arbitrary matrix coefficients

**Research draft.** Fix a finite field $k=\mathbb F_q$ of characteristic two. Let $T$ be uniform on the $n$-cube and $U=\nabla D(T)$ the contragredient [determinant gradient](../TensorGradientRanks/Gradient.md). Use the direct action on the three modes. For matrices $C,B$ put
$$
          F(C,B)=\langle U,(C\otimes B\otimes I)T\rangle,
$$
where the pairing is entrywise. Let $\chi$ be any nontrivial additive character of $k$.

**Theorem.** For all nonscalar $C$ and $B$, regardless of rank, and every $\lambda\in k$,
$$
          \left|\mathbb E\chi\big(F(C,B)+\lambda D(T)\big)\right|
                             =O_q(q^{-n}).
          \tag{1}
$$
If $C=cI$ then $F(C,B)=c\operatorname{tr}(B)D(T)$. The analogous identity holds for scalar $B$. These cases are determined by [the determinant distribution](../TensorGradientRanks/Gradient.md).

There are two useful interpretations.

* For nonzero labels $x,y$ with $x^{\mathsf T}y=0$, the product $P=T_x U_y^{\mathsf T}$ is always traceless. Inside the traceless matrices it has Fourier bias $O_q(q^{-n})$ against every nonconstant linear test. The case $x^{\mathsf T}y\ne0$ has the more precise rank classification of [the transverse product bound, §6](GradientBias.md).
* For fixed nonscalar $B$, put $M_{ij}=\operatorname{tr}(B T_i U_j^{\mathsf T})$. Its trace is $\operatorname{tr}(B)D(T)$. Conditional on any $D(T)=b$, the matrix $M$ has Fourier bias $O_q(q^{-n})$ in the corresponding affine trace hyperplane. In particular the probability of any prescribed system of $a$ independent linear equations on this hyperplane is $q^{-a}+O_q(q^{-n})$.

Here $T_x=\sum_i x_i T_i$ and $U_y=\sum_j y_j U_j$ with the labels in dual coordinates. The formulas follow by cofactor expansion and
$$
            F(C,B)=\sum_{i,j} C_{ji} M_{ij}
                    =\operatorname{tr}(CM).
            \tag{2}
$$
Conditional estimates follow by expanding the indicator of $D(T)=b$ in the $q$ characters, using (1), and dividing by $q^{-1}+O_q(q^{-2n})$. The trace identities are the reason for specifying the affine hyperplanes.

## 1. A conjugation lemma

Let $P$ be a random $n$-square matrix with conjugation-invariant distribution and put
$$
              Q(P)=\max_{\mu\in k}|\ker(P-\mu I)|.
$$
These are cardinalities, counting the zero vector. Suppose $\mathbb E Q(P)=O_q(1)$. For any $J$ such that $\operatorname{rank}(J-\mu I)\ge2$ for every $\mu\in k$, we claim
$$
                    \left|\mathbb E\chi(\operatorname{tr}(JP))\right|
                               =O_q(q^{-n}).
                    \tag{3}
$$
The same estimate holds with a multiplier of modulus at most one that is jointly invariant in distribution when $P$ is conjugated and the multiplier is left fixed. We may treat $n\ge6$, absorbing smaller sizes into constants.

### A subspace for the test matrix

Set $m=\lfloor n/2\rfloor$. There is an $m$-space $W$ on which the map $J$ followed by quotient modulo $W$ has rank $r$ between two and three. First choose $v_1,v_2$ with $v_1,Jv_1,v_2,Jv_2$ independent.

To prove existence start with $v,Jv$ independent, possible because $J$ is nonscalar. Put $H=\langle v,Jv\rangle$. If $w,Jw$ are independent modulo $H$ for some $w$, we are done. Otherwise $Jw\in H+kw$ for every $w\notin H$. Comparing $w$ with $w+h$ for $h\in H$ gives $Jh\in H+kw$ for all such $w$, hence $JH\subseteq H$. The induced map on the quotient is scalar, say $\mu$. Thus $R=J-\mu I$ has image $H$ by the assumed rank bound. Choose two vectors independent modulo $H$ whose $R$-images are independent. If $R(H)=0$ use the surjection on the quotient. If $R(H)=H$ adjust any independent lifts by vectors of $H$. If $R(H)$ is a line, choose the first vector with image outside that line and adjust a second independent lift by a vector of $H$ to avoid the span of the first image. This proves the existence in all cases.

Choose a complement $L$ to $\langle Jv_1,Jv_2\rangle$ containing $v_1,v_2$. The projection of $J|_L$ into $L$ along this complement kills both $v_i$ and thus induces an operator on $L/\langle v_1,v_2\rangle$. For any operator one can find a subspace of any prescribed dimension whose image adds at most one dimension. Indeed extend a basis along successive iterates of a vector until dependence, then restart on the quotient by the invariant span. Every initial segment has the required property. Apply this at dimension $m-2$ on that quotient and lift by full preimage in $L$ to obtain $W$. The two independent $Jv_i$ outside $L$ give the lower rank bound, and the possible extra dimension gives the upper one.

### Averaging the shears

Use coordinates beginning with $W$. Write $J_{21}$ and $P_{21}$ for their lower left blocks, with ranks $r$ and $s$. Average over conjugation by the shears
$$
                      g_X=\begin{pmatrix}I&X\\ 0&I\end{pmatrix},
$$
where $X$ is uniform. The phase $\operatorname{tr}(Jg_X P g_X^{-1})$ is an affine function of $X$ plus, up to sign, the quadratic term
$$
                         \operatorname{tr}(J_{21} X P_{21} X).
$$
Choose bases in $W$ and its complement so $J_{21}$ is a rectangular matrix with a leading identity of side $r$ and all other entries zero. Partition $X$ into blocks $A,B',C',E$ with leading block of side $r$, and let $P'$ be the submatrix of $P_{21}$ deleting the first $r$ rows and columns. At fixed $A,E$, the only bilinear term in $B',C'$ is
$$
                         \operatorname{tr}(B' P' C').
$$
Every other term is affine in the pair. Averaging over $B'$ forces $r\operatorname{rank}P'$ independent linear conditions on $C'$ if they are consistent. Thus the absolute average is at most
$$
                q^{-r\operatorname{rank}P'}
                 \le q^{-r(s-2r)}\le q^{18}q^{-2s}.
                 \tag{4}
$$

### A second moment for a random half-dimensional subspace

Conjugation invariance lets us estimate $\mathbb E q^{-2s}$ by taking $W$ uniform independently of $P$, since $s$ is the rank of $W\to k^n/W$ induced by $P$. Put
$$
              H_W=|\{u\in W:Pu\in W\}|=q^{m-s}.
$$
We show $\mathbb E H_W^2=O_q(1)$. For fixed $P$ count ordered pairs $u,v$ according to $d=\dim\langle u,v,Pu,Pv\rangle$. The chance that $W$ contains their span is at most $O_q(q^{-d(n-m)})$ by counting independent frames.

There are at most $q^{2n}$ pairs for $d\ge3$. Those with $d=4$ already have bounded contribution. When $d=3$ the vectors $u,v$ must be independent and some nonzero combination $w$ satisfies $Pw\in\langle u,v\rangle$. Choose one of the boundedly many changes of ordered basis with $w$ first and write $Pw=aw+bz$ for its partner $z$. If $b\ne0$, $w,a,b$ determine $z$. Otherwise $w$ belongs to an eigenspace. The resulting count is $O_q(q^n(1+Q(P)))$.

For $d=2$, dependent pairs number $O_q(q^n)$. Independent pairs span an invariant plane. If the restricted action is nonscalar, a vector and its image form a basis, leaving at most $O_q(q^n)$ pairs by changing basis within the plane. Scalar restriction contributes at most $O_q(Q(P)^2)$ pairs. The cases $d=1,0$ cost $O_q(Q(P))$ and one pair respectively. Since $Q(P)^2\le q^n Q(P)$ and $\mathbb E Q(P)=O_q(1)$, all these counts times the corresponding containment probabilities sum to $O_q(1)$. Therefore
$$
              \mathbb E q^{-2s}=q^{-2m}\mathbb E H_W^2=O_q(q^{-n}).
$$
Together with (4) this proves (3), including the version with the invariant multiplier.

## 2. Obtaining the moment from rank-one tests

If for every nonzero $x,y$ we have
$$
                |\mathbb E\chi(y^{\mathsf T}P x)|=O_q(q^{-n}),
                \tag{5}
$$
then $\mathbb E Q(P)=O_q(1)$. For each fixed $x\ne0$ and scalar $\mu$, expand the indicator of $Px=\mu x$ in characters of $k^n$. Its expectation is at most $q^{-n}+O_q(q^{-n})$. Sum over $x$ and $\mu$ and include the zero vector. This proves the required bound.

Take first $P=T_xU_y^{\mathsf T}$ with $x,y$ nonzero and orthogonal. It has conjugation-invariant distribution. Indeed conjugate by an arbitrary basis change in the second mode and use a third-mode change with reciprocal determinant to keep $D$ fixed. The contracted third indices cancel. Any rank-one test on $P$ is a sum of $n$ products of linear forms of $T$ with linear forms of $U$, independent within each of the two lists since distinct third labels are used. Therefore [the bilinear estimate, §5](GradientBias.md) proves (5). Apply (3) to get the bound for all matrix tests except scalars plus matrices of rank at most one. As $\operatorname{tr}P=0$, a scalar shift of a rank-one test has no effect. This proves the orthogonal-label assertion.

## 3. A second application across the label mode

Fix $B$ nonscalar. We first prove (1) for rank-one $C=y x^{\mathsf T}$ with $x,y\ne0$, so
$$
                 F(C,B)=\operatorname{tr}(B T_x U_y^{\mathsf T}).
$$
If $x^{\mathsf T}y\ne0$, use $\operatorname{tr}(T_x U_y^{\mathsf T})=(x^{\mathsf T}y) D(T)$ to absorb the scalar shift into $B$. The new coefficient is nonzero, so the [transverse product estimate, §6](GradientBias.md) applies.

If $x^{\mathsf T}y=0$ and $\lambda=0$ we have proved the result in §2. If $\lambda\ne0$, change the first basis to put $x,y$ at distinct coordinate positions, up to nonzero factors. This uses their dual transformation laws and orthogonality. The nonzero determinant factors from the basis change preserve nonvanishing of the coefficient of $D$. Conditional on all first-mode slices except the one at the position of $y$, both $T_x$ and $U_y$ are fixed. The scalar $D(T)$ is uniform upon exposing the remaining slice unless its cofactor matrix vanishes. That event has probability $O_q(q^{-2n})$ by [the cofactor estimate](../TensorGradientRanks/Gradient.md).

Finally $M$ in (2) is jointly conjugation invariant with $D(T)$ fixed, using a compensating change in the third mode as before. The rank-one tests just proved at $\lambda=0$ give (5) for $M$. Apply the conjugation lemma with invariant multiplier $\chi(\lambda D(T))$. This proves (1) whenever $C$ has rank distance at least two from the scalars. For a scalar plus a rank-one matrix absorb the scalar contribution $\operatorname{tr}(B)D(T)$ times that scalar into $\lambda$. This finishes the proof. $\square$

## 4. A nonscalar operator on the space of matrices

Write $X$ for the first and $Y$ for the second mode. Define
$$
          \Phi:\operatorname{End}(X)\longrightarrow\operatorname{End}(Y),
          \qquad \Phi(y x^{\mathsf T})=T_x U_y^{\mathsf T}.
$$
This formula extends linearly. Use the nondegenerate trace pairings $(A,B)\mapsto\operatorname{tr}(AB)$ to form the adjoint $\Phi^*$. Under basis changes $f,g,h$ on the modes, $\Phi$ transforms by applying conjugation by $f^{-1}$ on its input, conjugation by $g$ on its output, and the determinant product $\delta=\det(f)\det(g)\det(h)$ as a scalar factor. Consequently
$$
                         \Theta=\Phi^*\Phi
$$
is an intrinsic operator on the $n^2$-dimensional matrix space $\operatorname{End}(X)$, with weight $\delta^2$ and change of basis $A\mapsto fAf^{-1}$.

**Proposition.** Except with probability $q^{-n+O_q(\sqrt n)}$ the map $\Theta$ is not of the form
$$
                         A\longmapsto a A+b\operatorname{tr}(A) I
                         \qquad(a,b\in k).
                         \tag{7}
$$
In particular it is nonscalar. This is a statement on $\operatorname{End}(X)$. It does not produce a nonscalar endomorphism of the original $n$-dimensional mode $X$.

Let $h_0=\lceil3\sqrt n\rceil$. Expose all first-mode slices except $T_1$. The matrix $V=U_1^{\mathsf T}$ is now fixed. By [the single-slice tail, §5](../TensorGradientRanks/Gradient.md), its rank exceeds $n/2+h_0$ except with probability $q^{-n+O_q(\sqrt n)}$. Require also that every nontrivial combination of $T_2,\ldots,T_n$ has rank at least $n-h_0$. Failure costs at most $4q^{n-h_0^2}$ by summing over labels and over $h_0$-dimensional kernel spaces. Both tests use only exposed entries.

If (7) holds, then for every $i>1$,
$$
                \operatorname{tr}(T_1 V T_i V)
             =  \operatorname{tr}\big(\Theta(E_{11}) E_{1i}\big)=0
$$
where $E_{ij}$ are matrix units. These are $n-1$ independent linear equations on the fresh uniform slice $T_1$. Indeed a nontrivial combination $S$ of $T_2,\ldots,T_n$ satisfies
$$
               \operatorname{rank}(V S V)
                 \ge 2\operatorname{rank}V+\operatorname{rank}S-2n>0.
$$
Thus the probability on the good exposures is at most $q^{-(n-1)}$. This proves the proposition. Since (7) is invariant under conjugation and nonzero rescaling, the bound applies simultaneously in every presentation. $\square$

### Scope

The theorem controls linear tests on the output matrix at each prescribed nonscalar coefficient. Choosing $B$ from the same random tensor can change its distribution. The theorem does not establish a nonscalar intrinsic operator when no coefficient is supplied.
