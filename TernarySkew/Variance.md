# Sharp variance of three-fold overlaps

Consider three pairwise mutually unbiased ternary projective measurements on a nonzero finite-dimensional complex space. This means $STS=S/3$ in both orders for outcomes of distinct settings. Fix one outcome $R$ of the last measurement and denote the other two measurements by $P_i,Q_s$ with $i,s\in\mathbb Z/3$. Set
$$
 D_{is}= R(P_i Q_s+Q_s P_i)R-\tfrac29 R.
$$
The mean of $D_{is}$ over both indices is zero.

**Theorem.** On the range of $R$ one has
$$
 \boxed{\frac1{162}I\ \le\ \frac19\sum_{i,s}D_{is}^2\ \le\ \frac2{81}I.} \tag{1}
$$
Both endpoints are attained, even at different outcomes of the same triple. This is an operator bound on every fixed outcome. There is no assumption on the maximum norm of selected sums.

## 1. An identity with three reflections

Use the [orientation and overlap identities](../PhysicalTernary/Angles.md), Section 1. In their coordinates the range of $R$ is identified with $K$ by the column with entries $V_i/\sqrt3$ where $V_0=I$ and the three $V_i$ are unitary. The $P_i$ are coordinate projections and $Q_s$ has column with entries $U^{is}/\sqrt3$, where $U$ has eigenvalues among $\omega,\bar\omega$ for $\omega=\exp(2\pi\mathrm i/3)$. Write $J$ for the reflection which is $+1$ on the first eigenspace and $-1$ on the second. Put $J_i=V_i^* J V_i$.

We prove the exact identity
$$
 \frac19\sum_{i,s}D_{is}^2
 =\frac{3I+(J_0+J_1+J_2)^2}{486}. \tag{2}
$$
For fixed $s$ write $H_i=U^{-is}V_i$. The overlap of $Q_s$ and $R$ gives that $\sum_i H_i$ is $\sqrt3$ times a unitary. Put $g_{ij}=\operatorname{Re}(H_i^*H_j)$ for $i\ne j$, with $\operatorname{Re} B=(B+B^*)/2$. Thus $g_{01}+g_{12}+g_{20}=0$. Multiplication of the columns gives
$$
 D_{is}=\tfrac29\sum_{j\ne i}g_{ij},\qquad
 \sum_i D_{is}^2=\tfrac4{81}\sum_{i<j} g_{ij}^2 .
$$
Indeed each incident sum equals the negative of the opposite entry.

For an ordered pair $i\ne j$ put $B=V_j V_i^*$. The off-diagonal blocks of $B$ in the two orientations are negatives of one another's adjoints, by the overlap identities and their adjoints. Its diagonal blocks are normal. In particular
$$
 \operatorname{Re}(H_jH_i^*)=\operatorname{Re}(U^{-js} B U^{is})
$$
is block diagonal, since the same scalar multiplies the two contributions to either off-diagonal block. Each diagonal block is the real part of the corresponding block of $B$ multiplied inside the real part by $\omega^{\pm (i-j)s}$. Its square averaged over $s$ is half that block's squared modulus by normality. Conjugating back by $H_i$, whose $U$ power commutes with the block diagonal real part, gives
$$
 \frac13\sum_s g_{ij}^2
 =\frac12 V_i^*\left|\frac{B+JBJ}{2}\right|^2 V_i
 =\frac14(I+\operatorname{Re}(J_j J_i)).
$$
Summing over the three unordered pairs proves (2). The square of the sum of the reflections lies between zero and $9I$, proving (1).

For the balanced triple at $w=\omega$ use [the real cyclic products](../PhysicalTernary/Angles.md), Section 5. For $r_0$ the values of $D_{is}$ are $-2/9$ on equal indices and $1/9$ otherwise, giving $2/81$. For $r_\pm$ they are $1/9$ on equal indices and $-1/18$ otherwise, giving $1/162$. These values are scalars on the respective ranges.

## 2. Visibility consequences

Use the constants and parent of [the simultaneous marginal bound](Marginal.md), with $R$ as distinguished projection. Write $X=P_i-I/3$, $Y=Q_s-I/3$ and $K'=\mathbb E[(XY+YX)R(XY+YX)]$. By unbiasedness both directed defects vanish and
$$
 \mathbb E XRX=\mathbb E YRY=(I-R)/9 .
$$
The exact marginal identity and orthogonality of the three centered terms there yield
$$
 M_R=\eta R+\nu(I-R)+\frac{K'}{9j},\qquad
 \nu=\kappa+\frac{2}{81j}\left(\lambda/3+(b+2/3)^2\right).
$$
Since $R(XY+YX)R=D_{is}$, the compressed marginal dominates $(\eta+1/(162\cdot9j))R$.

For the ordinary generalized visibility we also have the universal guarantee on this input class
$$
 \eta_g\ge\eta+\frac{1}{162(9j+16/(81\nu))}.
$$
Indeed $0\le K'\le(16/81)I$ by the two-term square inequality and $\mathbb E X^2=\mathbb E Y^2=2I/9$, using independence in each ordered product. For $u_0$ in the range of $R$ and $v$ perpendicular to it,
$$
 \nu\|v\|^2+\frac{\|(K')^{1/2}(u_0+v)\|^2}{9j}
 \ge\frac{\|(K')^{1/2}u_0\|^2}{9j+\|K'\|/\nu}
$$
by the triangle inequality and weighted Cauchy-Schwarz. Apply (1) and use the same parent for all outcomes. This gives a quantitative improvement over the selected-parent constant under exact pairwise unbiasedness, without deciding the unrestricted optimum. $\square$
