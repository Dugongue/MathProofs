# A leakage formula and a smaller interval for ternary completions

For the [three completion costs](../TernaryCompletion/Completion.md) $p,q,t$ of a nonzero Hermitian three-by-three block matrix with zero diagonal blocks, put
$$
 r=q/p,\qquad R=\frac{p+q}{t+q},\qquad
 \ell=\frac{2r-1}{1+r}.
$$
The full physical question asks whether $R\le1+s_*$ in every matrix size, where $v=1/(1+s_*)$ is the [six-dimensional minimum](../TernaryPhaseOptimum/Root.md).

**Results.**

* For $r\ge14/25$ we have $R<1+s_*$. In particular the range of ratios to consider shrinks from $[1/2,3/5)$ to $[1/2,14/25)$.
* The entire constrained supremum at $r\le r_0$ is the reciprocal of a physical visibility with a budget on dual mass outside the input ranges. At $r_0=1/2$ this is precisely the problem with marginal inequalities compressed to the target ranges. We give a dimension-free modulus at this endpoint.
* For every pairwise unbiased triple at the least selected-sum threshold, the compressed visibility is at least $12/17$. The balanced quaternionic triple has ordinary generalized visibility **below** $12/17$, so the distinction is strict. This gives a strict comparison for a dimension-independent neighborhood at and near $r=1/2$.

Throughout, inputs are three ternary projective measurements on a finite-dimensional complex space. Label the nine projections by $P_i$. A selection $C$ chooses one label per measurement. A parent is a POVM on selections with marginals $M_i$.

## 1. The exact leakage formula

Use positive tests $Y_i$ and a Hermitian bound $Z$ satisfying
$$
 \sum_{i\in C}Y_i\le Z\quad\text{for each }C.
$$
Write
$$
 N=\sum_i\operatorname{Tr}(P_iY_i),\qquad
 L=\sum_i\operatorname{Tr}((I-P_i)Y_i),\qquad T=\operatorname{Tr} Z .
$$
For $0\le d\le1$ define $h(d)$ to be the infimum of $T$ over all dimensions, inputs and feasible tests with $N=1,L\le d$. The normalization is equivalent to dividing costs and leakage by $N$ for $N>0$.

**Proposition.**
$$
 h(d)=\inf_{r\le(1+d)/(2-d)}\frac{t+q}{p+q}. \tag{1}
$$
More precisely each completion produces physical data with $T/N=1/R$ and $L/N=\ell$ exactly. Conversely physical data yield a completion with both ratios no larger, provided $T/N<1$.

**From completions to measurements.** Use the incidence graph in [the regular group construction](../TernaryCube/Three.md), writing $s_0=1,s_1=u,s_2=v$. For each line $h$ its points in order are $g_j=s_j^{-1}h$. Choose the minimizing positive completion $G$ with off-diagonal $E$ and trace $q$, a minimizer $D$ for $t$, and maximizing isometries $W_j$ for $p$ in [the completion formula](../TernaryCompletion/Completion.md). Pad all matrices by zeros so that $W_j$ extend to unitaries. Put $S=D+\sum_jG_{jj}$.

On every line place the matrix $G$ in the point order above, extending by zero to the total point space. Denote this copy by $G_h$. Then
$$
 \sum_h G_h\le\bigoplus_g S ,
$$
since the off-diagonal part is exactly $\sum_{i\ne j} E_{ij}\otimes\lambda(s_i^{-1}s_j)$ in the regular test defining $t$, up to factor order. For each of the three coordinate directions form the input projection of outcome zero by taking on each parallel line the projection onto the isometric column
$$
 3^{-1/2}(W_0^*,W_1^*,W_2^*)^{\mathsf T}.
$$
Use $\sum_{h\ \mathrm{parallel}}G_h$ as the corresponding test. Obtain the other outcomes and tests by Fourier modulation of the varying point coordinate, as in [the incidence construction](../TernaryPhaseOptimum/Incidence.md). This gives projective measurements. Any selection of tests sums to a diagonal unitary conjugate of $\sum_h G_h$, since modulation in perpendicular directions is constant along a line. Thus $Z=\bigoplus_g S$ works. The three outcomes cancel the factor $1/3$ from the isometric columns, giving
$$
 T=27(t+q),\qquad N=27(p+q),\qquad N+L=81q .
$$

**From measurements to completions.** Take the direct sum of the 27 cyclic outcome relabelings, scaling tests and bound by $1/27$. The three numbers $T,N,L$ are unchanged. As in Section 1 of the incidence construction, diagonalize the translation action on summands. Its characters are point coordinates and every zero-outcome input projection has isometric columns on its lines with three unitary entries divided by $\sqrt3$. The zero-outcome tests also split into positive matrices $G_h$ on lines, by invariance under perpendicular translations. The bound splits into point matrices $S_g$. We have $\sum_h G_h\le\bigoplus_g S_g$.

Write $K$ for the direct sum of the point spaces. Reorder $\bigoplus_h G_h$ as a three-by-three matrix $G$ on $K^3$ by identifying the $j$-th position of line $h$ with point $s_j^{-1}h$ in copy $j$. Write $E$ for its off-diagonal part and $b=\sum_j\operatorname{Tr}G_{jj}=(N+L)/3$. Each column entry of the input, with its factor $\sqrt3$ restored and adjointed, gives a unitary from point to line. Assembling these by position yields three unitaries from $K$ to the sum of line domains. They witness $p\ge N-b$ by the same trace pairing as before, while $q\le b$.

The operator $D=\bigoplus_g S_g-\sum_jG_{jj}$ is point diagonal and dominates $\sum_{i\ne j} E_{ij}$ on $K$. Each $E_{ij}$ has nonzero blocks only from $g'$ to $g$ with $g(g')^{-1}=s_i^{-1}s_j$. Thus tensoring the inequality by the identity on the group space and conjugating by the unitary with point blocks $I\otimes\lambda(g)$ gives the regular constraint. Hence $t\le T-b$. For $N>T$ this forces $E\ne0$, and
$$
 \frac{t+q}{p+q}\le\frac{t+b}{p+b}\le T/N,\qquad
 \frac{2q-p}{p+q}=\frac{3q}{p+q}-1\le\frac{3b}{N}-1=L/N.
$$
Here $t\le p$ by the completion formula. Ratios $T/N\ge1$ are irrelevant to (1), since nonzero completions at $r=1/2$ exist and have $t\le p$. This proves (1).

## 2. A primal description and a modulus at zero

Let $\beta$ be the worst over inputs of the largest $\eta$ admitting a parent with
$$
 P_iM_iP_i\ge \eta P_i \qquad\text{for all }i.
$$
Then $h(0)=\beta$. In fact zero leakage forces $Y_i=P_iY_iP_i$ by positivity. For a fixed input the maximization of $\eta$ in the displayed inequalities has precisely the dual minimization of $T$ at $N=1$ over such tests. This follows by using positive multipliers on the ranges of the $P_i$ and a Hermitian multiplier $Z$ for normalization. The uniform parent at negative $\eta$ is strictly feasible on these ranges.

More generally let $g(x)$, for $x\ge0$, be the infimum over inputs of the largest $\eta$ admitting
$$
 M_i\ge \eta P_i-x(I-P_i)\qquad\text{for all }i .
$$
Then
$$
 h(d)=\sup_{x\ge0}\big(g(x)-dx\big),\qquad
 \big(\sqrt\beta-\sqrt{d(1-\beta)}\big)_+^2\le h(d)\le\beta . \tag{2}
$$
Thus the reduction to compressed inequalities has a uniform error bound as the leakage budget decreases to zero.

Indeed the same duality gives $g(x)=\inf_{N=1}(T+xL)$, so $g(x)-dx\le h(d)$. For any effect $M$ with $PMP\ge\eta P$ and $x>0$, the scalar chord for $1/(x+t)$ on $[0,1]$ gives
$$
 P(M+xI)^{-1}P\le\frac{x+1-\eta}{x(x+1)}P.
$$
By the contraction criterion this means $M+xI\ge x(x+1)P/(x+1-\eta)$, or $M\ge x\eta P/(x+1-\eta)-x(I-P)$. Consequently $g(x)\ge x\beta/(x+1-\beta)$. Maximizing this lower bound minus $dx$ proves the lower estimate, including by limits at zero. The upper estimate follows by monotonicity. This proves equality in the first formula at $d=0$.

For positive $d$ extend the budget function by the same definition to all $d\ge0$. It is nonincreasing and convex by direct sums with tests and bounds scaled by the convex weights. Take a supporting line at $d$ of slope $-x\le0$. Since $T\ge h(L)$ for normalized tests, $g(x)\ge h(d)+xd$, proving the formula.

## 3. Removing ratios at least $14/25$

The [symbolic parent, Sections 1 to 4](../TernaryMeasurementGap/Parent.md) has a useful simultaneous lower bound on both parts of each marginal:
$$
 M_i\ge \eta P_i+\mu(I-P_i),\quad
 \eta=(1+b)/3,\qquad
 \mu=\frac{2(a^2+u/3)}{9(a^2+2u/3+2(v_1+\lambda)/9)} .
$$
Here $b>1$ satisfies $b^3-b=2/9$,
$$
 \lambda=1+b,\quad a=b^2-1/3,\quad c=2a-2/3,\quad
 u=b(c+\lambda),\quad v_1=c+\lambda^2 .
$$
Indeed retain both terms $(a^2+u/3)(I-P_i)/3$ from the two other distinguished settings in Section 3 there and divide by the marginal normalizer $9j$. All remaining discarded terms are positive.

We record strict rational bounds to compare the constants. Substitution in the increasing cubic gives $2193/2000<b<11/10$, hence $a>868/1000$, $u>346/100$ and $v_1+\lambda<761/100$. These imply
$$
 1199a^2+(398/3)u>178(v_1+\lambda),
$$
which gives $\mu>89/1000$. On the other side, take $y=3/20$ and the auxiliary parameter $r_{\rm ph}=3/2$ in [phase elimination, Section 1](../TernaryPhaseOptimum/Phase.md). These are interior and give $x_*=19/110$ with matrix entries
$$
 m_{11}=7858/10285>191/250,\qquad m_{22}=11/10,\qquad m_{12}^2=57/275 .
$$
Since $(3543/2500-191/250)(3543/2500-11/10)<57/275$, we have $1+s_*>3543/2500$.

Testing the simultaneous marginal inequality gives
$$
 T\ge\sum_i\operatorname{Tr}(Y_i M_i)\ge\eta N+\mu L .
$$
The first step uses parent positivity and the selection constraints. For a completion use its exact physical realization from Section 1. When $r\ge14/25$, $\ell\ge1/13$, so
$$
 \frac{t+q}{p+q}\ge\eta+\mu\ell>
 \frac{4193}{6000}+\frac{89}{13000}>\frac{2500}{3543}>v.
$$
This proves the claimed comparison. In fact the unrestricted physical visibility equals $h(1/13)$, since the full infimum is at most $v$ and the complementary range has a uniform strict gap above $v$.

## 4. A strict compressed bound at the unbiased selected-sum minimum

Suppose the triple obeys $PQP=P/3$ for each ordered pair of projections in different measurements, and all selected sums have norm at most $1+h_*$ where $h_*>1$ solves $h_*^3-h_*=1/3$. This is the [least possible threshold](../PhysicalTernary/Angles.md) for pairwise unbiased projective triples. We show the compressed visibility is at least $12/17$.

By [simultaneous splitting](../TernaryCube/Splitting.md) the triple is a direct sum of ordinary qutrit triples and quaternionic triples. Direct sums of parents preserve the bound. The ordinary triples already have [generalized visibility](../PhysicalTernary/Unbiased.md) $(1+h_*)/3>12/17$. By [the quaternionic classification](../TernaryPhaseOptimum/Rotation.md) the other summands have, up to equivalence, the form
$$
 \begin{aligned}
 p_a&=(1,\omega^a,\omega^{-a})^{\mathsf T}/\sqrt3,\qquad
 q_b=(1,\omega^{b+1},\omega^{1-b})^{\mathsf T}/\sqrt3,\\
 r_0&=e_0,\quad r_+=(0,\cos t,\sin t\,\mathrm j)^{\mathsf T},
 \quad r_-=(0,\sin t\,\mathrm j,\cos t)^{\mathsf T}.
 \end{aligned}
$$
Here $\omega=\exp(2\pi\mathrm i/3)$ and the displayed columns denote quaternionic lines.

Use the zero-leakage dual and average under the symmetries in Section 1 of the quaternionic classification. This preserves support on each input range. In the quaternionic representation each supported positive test is a scalar multiple of the corresponding line projection. The weights are a common $\alpha$ for $p_a,q_b$, another $\beta_0$ for $r_0$ and a common $\gamma$ for $r_\pm$. We may assume $Z^{1/2}=\operatorname{diag}(s,t_0,t_0)$ with $s,t_0>0$, adding a small scalar to $Z$ and passing to the limit. The case $\alpha=0$ gives $N/T\le1$ by testing on the three orthogonal last lines. Otherwise put
$$
 x=\alpha/(3s^2),\qquad y=\alpha/(3t_0^2),\qquad
 c_0=\beta_0/s^2,\qquad d_0=\gamma/t_0^2 .
$$
Taking half the complex trace throughout gives
$$
 \frac NT=\frac{18xy+c_0y+2d_0x}{y+2x}. \tag{3}
$$
The [two inverse bounds](../TernaryPhaseOptimum/Rotation.md) in equation (1) there have relative cosine $-1/2$, since whitening the first two supported tests uses the original phases. Keep the $m=-1$ bound for $c_0$ and the $m=2$ bound for $d_0$. As in [the two thresholds](../TernaryPhaseOptimum/Phase.md) we obtain
$$
 0<y<1/4,\qquad c_0\le1-\frac{xB}{D},\qquad
 d_0\le 2-\frac{1-2x}{A-Bx},
 \qquad A=1-2y,\quad B=2-3y,\quad D=(1-y)(1-3y).
$$
Here $A-Bx>0$ by strict pair feasibility. It suffices to prove
$$
 18y-yB/D+7/6-\frac{2(1-2x)}{A-Bx}-\frac{5y}{12x}\le0 ,
$$
by subtracting $17/12$ in (3) and clearing the denominator. Put $z=x/(A-Bx)>0$. The two subtracted fractions together equal
$$
 \frac2A+\frac yA\left(2z+\frac5{12z}+\frac{5B}{12}\right)
 \ge\frac2A+\frac yA\left(\frac95+\frac{5B}{12}\right).
$$
The remaining upper bound is
$$
 F(y)=\frac{139y}{8}-\frac56-\frac{y}{2(1-y)}-\frac{3y}{2(1-3y)}
 -\frac{721y}{120(1-2y)}.
$$
On $0<y<1/4$ one has $F''(y)\le-34$ by differentiating the fractions. At $y_0=3/20$, substitution gives $F(y_0)<-1/100$ and $-3/5<F'(y_0)<0$. Thus
$$
 F(y)<-1/100+(3/5)|y-y_0|-17(y-y_0)^2<0 .
$$
This proves the compressed bound for all the stated inputs. The [balanced witness](../PhysicalTernary/Symmetry.md) has ordinary visibility below $12/17$ and [attains the threshold](../PhysicalTernary/Angles.md), proving the strict distinction.

## 5. A neighborhood in unbounded sizes

For a fixed positive tolerance there is a dimension-independent neighborhood of the preceding hypotheses on which compressed visibility is at least $12/17$ minus that tolerance. Concretely one may allow both
$$
 \max_{P,Q}\|PQP-P/3\|\le\delta,\qquad
 \max_C\left\|\sum_{i\in C}P_i\right\|\le1+h_*+\delta
$$
for sufficiently small $\delta>0$, with ordered pairs from distinct settings and exact projectivity.

Here are the modifications to [dimension-free stability](../TernaryCompletion/Stability.md). Its Sections 1 to 3 give the exact three- and six-dimensional matrix fibers in the generated von Neumann algebra for arbitrary Hilbert spaces. On each fiber use Section 4 above. The finite nets of normalized parents used in the stability proof work for compressed inequalities as well, since compression does not increase the norm of an error. Taking a weak operator cluster point therefore gives a parent at $12/17$ in the generated von Neumann algebra of any exact triple. In the universal representation use the same convex norm approximation argument on residuals $P_i M_i P_i-(12/17)P_i$, subtracting independent positive slacks in the corners $P_i\mathcal A P_i$ of the universal algebra. Strong approximation of the slacks can be compressed into those corners. Normalization correction and a small mixture with the uniform parent give strictly positive effects and strict marginal inequalities **in the corners** at the reduced target. Approximate by polynomials and correct normalization once more. Adding $I-P_i$ to each compressed residual gives strict positivity on the full space, so the same product quotient argument gives the asserted uniform neighborhood.

In particular take tolerance $1/10000$. For a completion whose realization in Section 1 lies in this neighborhood and whose $\ell\le10^{-8}$, the single-input bound from Section 2 gives
$$
 \frac{t+q}{p+q}\ge\frac{12}{17}-\frac{2}{10000}>\frac{2500}{3543}>v .
$$
Indeed expanding the square loses at most $\sqrt{\ell}$ from the available compressed visibility. This conclusion requires only one allowed choice of the maximizing isometries and unitary extensions in Section 1. The unrestricted comparison at smaller ratios without the stated hypotheses remains open.
