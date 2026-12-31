# Sharp selected-sum bound for pairwise unbiased ternary measurements

Let $P,Q,R$ be three projective measurements, each with three outcomes, on a nonzero finite-dimensional complex Hilbert space. Assume **pairwise mutual unbiasedness** in the sandwich sense $P_i Q_b P_i=P_i/3$ and likewise for every ordered pair of distinct settings. For a triple of selected outcomes take the operator norm of the sum of their projections. Let
$$
 L=1+h,\qquad h^3-h=1/3,\qquad h>1 .
$$

**Theorem.** For every fixed outcome $R_c$,
$$
 \max_{i,b}\|P_i+Q_b+R_c\|\ \ge\ L .
$$
The bound is sharp. An ordinary qutrit triple attains it. In particular the minimum over pairwise unbiased ternary triples in arbitrary finite dimension of the maximum selected-sum norm is exactly $L$. We give a spectral equality criterion in Section 4.

For generalized compatibility visibility, testing each parent effect against the sum it selects gives the upper bound $\max_{i,b,c}\|P_i+Q_b+R_c\|/3$ by summation and the marginal inequalities. The theorem therefore identifies the best possible bound obtainable in this manner on this class. Yet [a pairwise unbiased triple on complex dimension six](Symmetry.md) has visibility strictly less than $12/17<L/3$. This proves a strict separation between the optimized selected-sum estimate and the optimized physical visibility even **within** the pairwise unbiased class. It is distinct from the question of using a polynomial in the three selected projections to construct a parent.

We use the overlap normal form in [Designolle and Farkas, Appendix B](https://arxiv.org/abs/2609.20728v1), also recalled in [the orientation argument](Unbiased.md). Their work treats selected-sum bounds and the obstruction to exact three-fold unbiasedness. We use an additional trace identity on the two orientation spaces.

## 1. A fixed third column

Write $R_c=R_*$ and $\omega=\exp(2\pi\mathrm i/3)$. The ambient space is $K^3$. Take $P_i$ to be the coordinate projections for $i=0,1,2$. The isometries for $Q_b$ and $R_*$ have respective columns
$$
 3^{-1/2}(I,U^b,U^{2b})^{\mathsf T},\qquad
 3^{-1/2}(I,V,W)^{\mathsf T}.
$$
Here $U,V,W$ are unitaries on $K$ with $U^2+U+I=0$. For the last column, the coordinate maps scaled by $\sqrt3$ are unitary by the two sandwich relations, and the first can be taken to be the identity by choosing the domain identification.

Let $V_0=I,V_1=V,V_2=W$, and for each $b$ write $H_i=U^{-ib} V_i$. The overlap between the two isometries is $\sum_i H_i/3$, so $\sum_i H_i$ times its adjoint is $3I$. Define $\operatorname{Re}M=(M+M^*)/2$ and
$$
 A=V,\qquad B=WV^*,\qquad C=W^*.
$$
We have $CBA=I$ and
$$
 0=\operatorname{Re}\left(H_1 H_0^*+H_2 H_1^*+H_0 H_2^*\right)
   =\operatorname{Re}\left(U^{-b} A+U^b B U^b+C U^{-b}\right). \tag{1}
$$

Take either nonempty eigenspace $E$ of $U$, with eigenvalue $\zeta=\omega$ or $\omega^2$, and write $F=E^\perp$. Relative to $E\oplus F$ we claim
$$
 A=\begin{pmatrix}a&x\\-x^*&a'\end{pmatrix},\qquad
 B=\begin{pmatrix}b_0&y\\-y^*&b_0'\end{pmatrix},\qquad
 C=\begin{pmatrix}c_0&z\\-z^*&c_0'\end{pmatrix},
$$
where $a+b_0+c_0=0$ and $a'+b_0'+c_0'=0$. Indeed the $E$ diagonal in (1) is the real part of $\zeta^{-b}(a+b_0+c_0)$, yielding the assertion by varying $b$, and likewise for $F$. The off-diagonal blocks of the three real parts in (1) are respectively $\zeta^{-b}$, $1$, $\zeta^b$ times the corresponding blocks at $b=0$. Fourier independence makes them separately zero. All six diagonal blocks are normal by unitarity. In particular $xx^*=I-aa^*$ and $x a'=a^*x$, and likewise for the other two matrices.

## 2. The trace identity

Write $B_0=b_0$ temporarily to distinguish the compression from the outcome index. Taking the two diagonal blocks of $BA=C^*$ gives
$$
 yx^*=B_0 a+a^*+B_0^*=:D,\qquad
 y^*x=b_0'a'+(a')^*+(b_0')^* .
$$
Multiply the second identity on the left by $y$ and on the right by $x^*$. The intertwining identities from Section 1 give
$$
 (I-B_0 B_0^*)(I-aa^*)=B_0^* D a^*+D a+B_0 D .
$$
Expand and take real traces. The fourth-degree terms cancel by cyclicity and normality. What remains is
$$
 0=\operatorname{Tr} I-2\operatorname{Tr}(aa^*+B_0B_0^*)
 -2\operatorname{Re}\operatorname{Tr}(a^* B_0+B_0 a^2+B_0^2 a).
$$
Since $c_0=-a-B_0$, this reads
$$
 0=\operatorname{Tr}(I-aa^*-B_0B_0^*-c_0c_0^*)
    +2\operatorname{Re}\operatorname{Tr}(a B_0 c_0).
$$
Cyclicity also gives $\operatorname{Tr}(a^3+B_0^3+c_0^3)=3\operatorname{Tr}(a B_0 c_0)$. Thus
$$
 \sum_{M\ \mathrm{in}\ (a,b_0,c_0)}
 \operatorname{Tr}\left(I-3 M M^*+2\operatorname{Re}(M^3)\right)=0 . \tag{2}
$$
No commutation between the three compressions was used.

For a normal $M$, the trace in (2) is the sum with multiplicities over eigenvalues $s$ of
$$
 1-3|s|^2+2\operatorname{Re}(s^3)
 =\prod_{j=0}^2(1+2\operatorname{Re}(\omega^j s)).
$$
Consequently at least one compression has an eigenvalue $s$ with $\operatorname{Re}(\omega^j s)\le-1/2$ for some $j$. This argument applies on **each** nonempty orientation space.

## 3. From an edge to a sum

For the eigenvalue just obtained choose $b$ so $\zeta^{-b}=\omega^j$. The corresponding edge $\operatorname{Re}(H_iH_l^*)$ has an eigenvalue at most $-1/2$, since each real part preserves both orientation spaces. Let $k$ be the remaining coordinate. By (1),
$$
 \operatorname{Re}\left(\sum_t H_t H_k^*\right)=I-\operatorname{Re}(H_i H_l^*).
$$
On coordinate $k$, the operator $P_k Q_b R_* P_k$ conjugated by $U^{kb}$ (multiplying on the left by $U^{-kb}$) is $\sum_t H_t H_k^*/9$. Thus the real part of this product on that coordinate has an eigenvalue at least $1/6$.

For clarity, let $J_1,J_2,J_3$ be the isometries for $P_k,Q_b,R_*$. Their off-diagonal overlaps $J_i^* J_j$ are unitaries divided by $\sqrt3$. Changing the domain bases makes the first two successive overlaps $I/\sqrt3$ and the last $\Theta/\sqrt3$ for a unitary $\Theta$. The cyclic product on the first domain is then $\Theta/(3\sqrt3)$ up to conjugation. The nonzero spectrum of the sum of projections is the nonzero spectrum of the three-column Gram matrix. Upon diagonalizing $\Theta$, its blocks have characteristic polynomials at $1+x$ given by
$$
 x^3-x-\frac{2\operatorname{Re}\theta}{3\sqrt3}
$$
for eigenvalues $\theta$ of $\Theta$, by the three-by-three determinant. The real-part bound just proved supplies a block whose polynomial is nonpositive at $h$, hence whose top eigenvalue is at least $L$. This proves the result.

## 4. Equality

With $R_*$ fixed the maximum is $L$ exactly when the spectra of all three diagonal compressions on **each** nonempty orientation space lie on the boundary of the triangle with vertices $1,\omega,\omega^2$. Indeed the closed triangle is specified by the three inequalities $\operatorname{Re}(\omega^j s)\ge-1/2$. A violation gives a strictly larger top eigenvalue by Section 3. If all inequalities hold, (2) is a sum of nonnegative terms, each of which must vanish, so every point is on the boundary. Conversely under the inequalities every edge real part is bounded below by $-I/2$ by Section 1. Reversing the calculation in Section 3 bounds every sum norm above by $L$, since the scalar cubic is strictly increasing above $h$. This proves the criterion. The [ordinary qutrit calculation](Unbiased.md) provides equality for every choice of the fixed outcome. $\square$

## 5. Two minimizers with different physical visibility

Consider the pairwise unbiased triple in [Symmetry, Section 5](Symmetry.md). It also attains the minimum $L$ of the maximum selected-sum norm. Indeed its isometries come from quaternionic unit columns. For $m=2$ if the two cyclic labels coincide and $m=-1$ otherwise, the real cyclic products on the first line are scalars
$$
 \frac{\operatorname{Re}(1+m\omega)}9\quad(r_0),\qquad
 \frac{m\operatorname{Re}((1+m\omega)\bar\omega)}{18}\quad(r_\pm).
$$
These follow from the two overlap calculations in [Examples, Section 2](Examples.md) with equal amplitudes and $w=\omega$. The values for $m=2$ are $0,1/6$ respectively and those for $m=-1$ are $1/6,1/12$. Hence the Gram formula gives maximum norm $L$.

Now take two copies of the ordinary qutrit triple in direct sum, grouping the same outcomes. Both examples have dimension six, rank two at every outcome, the same pairwise sandwich identities and the same optimal maximum selected-sum norm. The doubled triple has visibility $L/3$ by compression and direct sums, while the quaternionic example has visibility strictly below $12/17$. Thus even among minimizers of the selected-sum norm the generalized visibility is not constant.
