# A parent for nearly commuting ternary pairs and an exact visibility region

A simultaneous guarantee $(t_1,\ldots,t_{k+1})$ means a single joint measurement whose $i$-th marginal dominates $t_i$ times the prescribed measurement, outcome by outcome. The constant-coordinate case gives generalized visibility as in [Designolle](https://arxiv.org/abs/2509.10381v4). All spaces are finite dimensional and complex.

We give an exact universal region for compatible measurements against one arbitrary measurement, then a sufficient criterion for the [twelve-edge cube](../TernaryIncidenceBounds/Cubes.md) allowing noncommutation. In particular, two ternary projective measurements satisfying the bounds of Section 3 admit visibility strictly greater than $12/17$ against **any** third POVM, regardless of dimension and number of third outcomes.

## 1. Simultaneous region with a compatible subfamily

Fix counts $n_i$ for $1\le i\le k$, write $G=\prod_i\mathbb Z_{n_i}$ and $N=|G|$. The first $k$ POVMs admit a joint measurement. The last POVM is unrestricted in form and number of outcomes.

**Theorem.** A nonnegative vector is guaranteed for every such input if and only if there is a nonnegative real array $f$ on $G$ with
$$
 \sum_g f(g)^2=1,\qquad
 t_i\le\sum_{g\colon g_i=0} f(g)^2,\qquad
 t_{k+1}\le \frac1N\Big(\sum_g f(g)\Big)^2. \tag{1}
$$
A single example tests the entire region, consisting of the coordinate measurements on $\ell^2(G)$ and the full Fourier basis measurement.

**Sufficiency.** Take the joint measurement to be projective with projections $F_g$. Indeed dilate a joint POVM by the isometry with components its positive square roots. Extend the last POVM arbitrarily to the orthogonal complement and compress the resulting parent back. Write $R_c$ for the last effects. Set
$$
 L_a=\sum_g f(g-a)F_g,\qquad H_{a,c}=L_a R_c L_a^*.
$$
Summing over $c$ gives $L_a^2$, and summing also over $a$ gives the identity. On the range of $F_g$ the marginal at $a_i=g_i$ equals the $i$-th slice sum in (1). Finally $\sum_a L_a=(\sum_g f(g))I$, so
$$
 \sum_a L_a R_c L_a^*\ge \frac1N\Big(\sum_a L_a\Big) R_c\Big(\sum_a L_a\Big)^*
$$
by subtracting the mean inside the squares.

**Necessity.** In the stated example the input effects are $P_{i,b}$ projecting onto fibers $g_i=b$, and $R_\chi$ projecting onto the vector with entries $\chi(g)/\sqrt N$ for characters $\chi$ of $G$. Translations and multiplications by characters act by conjugation as a group since they commute up to phases. They act transitively on the joint labels $(a,\chi)$ and preserve the inputs up to these permutations. Average a parent to obtain a covariant one. Its effect at $(0,1)$ has trace $1/N$ by transitivity. Let $\rho$ be $N$ times this effect.

Test each marginal inequality against the designated projection and sum over its labels. The resulting lower bound is $Nt_i$ since the ranks sum to $N$. All $N^2$ terms on the parent side equal $\operatorname{Tr}(\rho P_{i,0})/N$ by covariance. Similarly the last measurement gives $t_{k+1}\le\operatorname{Tr}(\rho R_1)$. Now take $f(g)=\sqrt{\rho_{gg}}$. The diagonal gives the first $k$ bounds and $|\rho_{gh}|\le f(g)f(h)$ gives the last one. $\square$

## 2. The sharp compatible-pair constant

For two compatible ternary POVMs let $r>0$ be the unique value for which
$$
 x=1/r,\qquad y=1/(r+1),\qquad z=1/(r+2),
 \qquad x^2+2y^2=(x+4y+4z)^2/9.
$$
The exact worst visibility with any third measurement is
$$
 \tau=\frac{x^2+2y^2}{x^2+4y^2+4z^2}>\frac{18}{25}.
$$
The upper example uses nine third outcomes. This supplies a lower bound when all three counts are ternary.

Let $d(g)$ count nonzero coordinates. Normalize $f(g)=1/(r+d(g))$ to have squared norm one. The two slice probabilities are equal to $1-\tfrac12\sum d(g) f(g)^2$, strictly decreasing from one to $1/3$ as $r$ increases. Indeed the ratio of squared masses for larger $r$ to those for smaller $r$ strictly increases with $d$, so the mean of $d$ increases by strict positive covariance. The Fourier probability increases strictly from $1/9$ to one. Writing $S_j=\sum_g(r+d(g))^{-j}$, the derivative of $S_1^2/S_2$ is positive since $S_1 S_3>S_2^2$. Thus the stated crossing exists and is unique.

At this $r$, any unit array with both slice probabilities greater than $\tau$ has mean distance strictly below $2(1-\tau)$. By Cauchy-Schwarz,
$$
 \Big(\sum_g f(g)\Big)^2\le S_1\Big(r+\sum_g d(g) f(g)^2\Big),
$$
with equality for the normalized reciprocal array. Thus such an array has Fourier probability below $\tau$. Finally the product of two copies of $(\sqrt{18},\sqrt{7/2},\sqrt{7/2})/5$ has slice probabilities $18/25$ and Fourier probability $(32+12\sqrt7)^2/75^2>18/25$. Increasing the first probability slightly in each unit factor preserves the strict Fourier inequality.

## 3. A noncommuting extension

**Theorem.** Take two ternary projective measurements $(P_a),(Q_b)$ and any third POVM $(R_c)$. For each $Q=Q_b$ put $T_a=QP_aQ$ on $\operatorname{ran}Q$. Suppose
$$
 I-\sum_a T_a^2\le I/4 \tag{2}
$$
for every $b$, and likewise with the measurements reversed. Then generalized visibility exceeds $12/17$.

The left side of (2) is $\sum_a QP_a(I-Q)P_aQ$ on this range. Thus the criterion includes a neighborhood of every commuting pair and allows different local overlaps. We use two orders of multiplication to keep the third marginal large.

In this section set $x=70,y=33,z=12$, and let $f$ on $(\mathbb Z/3)^2$ have these values at distances zero, one, two respectively. Define
$$
 n=x^2+4y^2+4z^2=9832,\qquad
 L_{ab}=\sum_{i,j} f(i-a,j-b)P_iQ_j.
$$
Use the parent
$$
 H_{abc}=\frac{L_{ab}R_c L_{ab}^*+L_{ab}^*R_c L_{ab}}{2n}.
$$
Summation over $b$ in $\sum_b L_{ab}L_{ab}^*$ yields $tP_a+\beta(I-P_a)$, with
$$
 t=x^2+2y^2=7078,\qquad \beta=y^2+2z^2=1377.
$$
Indeed the middle $Q_j$ products force equal indices and the sum over $b$ leaves a coefficient independent of $j$. Thus $t+2\beta=n$ ensures normalization, using the reversed order for the adjoints. Also $\sum_{ab}L_{ab}=(x+4y+4z)I=250I$, so the mean inequality of Section 1 gives a third marginal at least $62500 R_c/(9n)>(12/17)R_c$ for nonzero $R_c$ in the sense of the coefficient.

For $Q=Q_b$, summing $L_{ab}L_{ab}^*$ over $a$ instead gives
$$
 \beta I+(t-\beta-2\delta)Q+2\delta\sum_i P_i Q P_i,\qquad
 2\delta=(x-y)^2-(y-z)^2=928.
$$
Indeed in blocks $P_i,P_l$ with $i\ne l$, the target and other coefficients before summing the $Q_j$ are $2xy+y^2$ and $2yz+z^2$. Their difference is $t-\beta-2\delta$. Diagonal blocks have coefficients $t,\beta$. Including the reversed order therefore gives the full marginal times $n$ as
$$
 M=B+(t-\beta-\delta)Q,\qquad B=\beta I+\delta\sum_i P_i Q P_i .
$$
By conjugating with $B^{-1/2}$, $B\ge uQ$ for $u>0$ if $QB^{-1}Q\le I/u$ on $\operatorname{ran}Q$. There
$$
 QB^{-1}Q=\sum_i \frac{T_i}{\beta+\delta T_i}.
$$
This follows from the $P_i$ diagonal blocks using $(\beta+\delta AA^*)^{-1}A=A(\beta+\delta A^*A)^{-1}$ for $A=P_i Q$ between the indicated ranges.

Put $D=\sum_i T_i(I-T_i)$ and $C=\sum_i T_i^2(I-T_i)$. We have $3C\ge D$, even without commutation. Indeed
$$
 C=\sum_j\sum_{i\ne j}T_i T_j T_i
 \ge \tfrac12\sum_j(I-T_j)T_j(I-T_j)=\tfrac12(D-C)
$$
by the two-term square inequality. For $0\le v\le1$ use
$$
 \frac{v}{\beta+\delta v}
 =\frac1{\beta+\delta}\left(v+\frac{\delta v(1-v)}{\beta+\delta v}\right),\qquad
 \frac1{\beta+\delta v}\le\frac1\beta\left(1-\frac{\delta v}{\beta+\delta}\right).
$$
Summing by functional calculus and using $D\le I/4$ gives
$$
 QB^{-1}Q\le\frac{1+h/\beta}{\beta+\delta} I,\qquad
 h=\frac{\delta}{4}\left(1-\frac{\delta}{3(\beta+\delta)}\right)<107 .
$$
Consequently
$$
 M\ge\left(t-\frac{(\beta+\delta)h}{\beta+h}\right)Q
 \ge \left(7078-\frac{1841\cdot107}{1484}\right)Q
$$
and the coefficient exceeds $12n/17$. The other marginal follows by the reversed hypothesis, proving the theorem. $\square$

## 4. Direct passage from a cube to a labeled grid

Use the notation of [the single cube, Section 3](../TernaryIncidenceBounds/Cubes.md), and [the incidence measurements and dual, Sections 1 and 2](../TernaryPhaseOptimum/Incidence.md). Write $m=\max_S\dim K_S$.

**Theorem.** Every cube score for $k$ settings occurs as a feasible incidence dual score with unitary labels of size $m$. In particular the physical witness dimension is at most $3^k m$. Conversely an incidence score of label size $r$ yields at least that cube score with vertex dimensions at most $2^k r$.

To see this, split $K_S$ into joint eigenspaces of its reflections. Label them by points of $(\mathbb Z/3)^k$ with nonzero support $S$, recording signs as $1,-1$. An edge adding $i$ splits, by commutation with the shared reflections, over the signs on $S\setminus\{i\}$. Each piece of its positive matrix is a positive matrix on a coordinate line, ordered as the zero position and the two nonzero positions. Write it as
$$
 Y=\begin{pmatrix} A&D\\D^*&B\end{pmatrix}.
$$
All terms of the cube score split additively over these pieces. The normalization and global upper bound are exactly the incidence dual normalization and upper bound since the vertex budgets are diagonal over joint eigenspaces.

Pad each point space to dimension $m$, extending budgets and tests by zero. On the last two positions of a line its original effect is
$$
 E=\tfrac12\begin{pmatrix} I&T\\T^*&I\end{pmatrix}
$$
for a contraction $T$ by reflection covariance. Extend $T$ to a unitary $V$ between the two padded spaces. This is possible because the original dimensions sum to at most $m$. In detail, append $(I-T^*T)^{1/2}$ in the unused target to obtain an isometry on the original domain, then complete to a unitary. Thus $E$ is the compression of $LL^*$ with $L=(V,I)^{\mathsf T}/\sqrt2$. The line column
$$
 W=(I,\sqrt2 L U)^{\mathsf T}
$$
in stacked block notation has three unitary entries for any unitary $U$ of size $m$. With $Y$ extended by zero, maximizing $\operatorname{Tr}(W^* YW)$ over $U$ gives
$$
 \operatorname{Tr} A+2\operatorname{Tr}(EB)
     +2\sqrt2\operatorname{Tr}\sqrt{D E D^*},
$$
by polar decomposition of the padded $DL$. The choices are independent across lines. This proves the forward claim.

Conversely group the point spaces by support with the indicated sign reflections. Right-normalize each incidence column to first entry $I$. The other entries divided by $\sqrt2$ form an isometry whose range projection has the required effect symmetry. Group these effects and the line tests by edges. Maximizing the cross term as above only increases the score, proving the converse. $\square$

In particular a violation for three settings at cube size $m$ gives physical dimension at most $27m$. The [six-dimensional optimum within the phase family](../TernaryPhaseOptimum/Root.md) already yields at least the corresponding inverse visibility at cube size 16. Indeed the simultaneous shift of the first two cyclic labels has three eigenspaces of dimension two and fixes the last measurement for every phase. Thus the nine translated copies in [the size-two construction](../TernaryPhaseOptimum/Incidence.md) work at every phase. Apply the converse with $r=2$.

## 5. A sufficient test on the lines

Take the labels realizing a cube score by Section 4. In each coordinate plane of one fixed pair of directions, write its points as $(i,j)$ with $i,j$ modulo three. Write $U_{ij}$ for the label on the line varying $i$, and $V_{ij}$ for the label on the line varying $j$. Put
$$
 C_{il}=\tfrac13\sum_j V_{ij}^* U_{ij} U_{lj}^* V_{lj}.
$$
If in every such plane
$$
 \sum_{l\ne i} C_{il} C_{il}^*\ge \tfrac54 I\qquad\text{for every }i, \tag{3}
$$
and the same inequalities hold with the directions exchanged, then for three settings the cube score is strictly below $17/12<1+s_*$.

Indeed let $P_a$ vary in the first direction and $Q_b$ in the second, in the sense of the incidence construction. Identify the range of $Q_b$ in the plane with the three line domains using columns with entries $\omega^{bj} V_{ij}/\sqrt3$, where $\omega=e^{2\pi\mathrm i/3}$. Then $T_a=Q_b P_a Q_b$ on this range has $(i,l)$ block $\omega^{a(i-l)} C_{il}/3$ by multiplication of the line columns. The $b$ phases cancel. Hence $\sum_a T_a^2$ is block diagonal with $i$-th block
$$
 \tfrac13\left(I+\sum_{l\ne i} C_{il}C_{il}^*\right).
$$
Thus (3) and its reverse give exactly (2) in both orders. Section 3 supplies the parent, and duality bounds the score. This argument applies if any choice of the maximizing polar factors satisfies (3) in both directions. It leaves the general cube inequality open.
