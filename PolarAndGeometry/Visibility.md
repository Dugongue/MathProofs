# A sharp tracial score inequality for three projective measurements

Given several projective measurements, maximize the weighted overlap of their effects with the marginals of **one joint measurement**. We prove a sharp polynomial lower bound for three settings, arbitrary positive weights and arbitrary ranks. A dimension-free stability estimate characterizes approach to the bound. A second theorem treats any number of settings and realizes a whole region of exact white-noise marginals simultaneously by changing the original measurements a little.

## 1. Statement

Let $\mathcal M$ be a finite von Neumann algebra with faithful normal tracial state $\tau$, and write $\|X\|_2^2=\tau(X^*X)$. Matrices carry normalized trace. Each of $k$ rows of projections $P_{ia}$, $1\le a\le n$, sums to $I$. Zero projections are allowed. Write $s$ for a string of outcomes, $P_i=P_{i,s_i}$, $S_s(w)=\sum_i w_iP_i$. Use the simplex $\Delta_k$ of nonnegative weights of sum one. Set

$$
 L_P(w)=\max_{G_s\ge0,\ \sum_sG_s=I}
            \sum_s\tau(S_s(w)G_s),\qquad
 \mu_A(z)=\prod_{i\in A}(1-(w_i/n)\partial_z)z^n.
$$

Write $\lambda(w)$ for the largest root with $A=[k]$. For any $B$ let $W_B$ be the sum of the words using the $P_j$, $j\in B$, once each, over all permutations. Include $W_\varnothing=I$. Define

$$
 e(P)=\max_{s,i,B\subseteq[k]\setminus\{i\}}
 \left\|P_iW_BP_i-|B|!\,n^{-|B|}P_i\right\|_2 .
$$

Vanishing means algebraic higher-order unbiasedness in the cycle formulation. We take $n\ge2$.

**Theorem 1.** For $k=3$, each strictly positive $w\in\Delta_3$ satisfies

$$
 c_{n,w}\,e(P)^2\ \le\ L_P(w)-\lambda(w)\ \le\ C_n\,e(P)
 \tag{1}
$$

with positive constants independent of the algebra. In particular, equality at a single positive weight is equivalent to all the unbiasedness relations. The lower bound $L_P(w)\ge\lambda(w)$ extends to boundary weights by continuity. At equal weights the value on unbiased triples is $(1+c)/3$, where $c$ is the largest root of $c^3-3c/n-2/n^2=0$.

The benchmark is attained whenever an unbiased triple exists. We make no existence assertion at an arbitrary outcome number. Since $L_P(w)\le\max_s\|S_s(w)\|$, the lower bound strengthens the three-setting case of [Ganz, *A sharp selected-sum inequality for projective measurements of arbitrary rank*](https://hexagonmath.org/2701.01810v1). The new ingredient is a positive remainder for a **nonscalar** common majorant of the selected sums. The score uses a trace objective. It does not require operator domination by the marginals.

## 2. A bounded optimal majorant

The maximum exists by ultraweak compactness. For an optimal parent $G$, set $C=\sum_s S_s G_s$. Conjugating every $G_s$ by $\exp(itH)$ for arbitrary self-adjoint $H$ and differentiating at zero shows $\tau(i(C^*-C)H)=0$ for all $H$, hence $C=C^*$. For $H\ge0$, replace every effect by $(I-tH)^{1/2}G_s(I-tH)^{1/2}$ and add $tH$ to one selected effect. The right derivative of the score is nonpositive, so $\tau((S_s-C)H)\le0$. Thus

$$
 C\ge S_s\quad\text{for every }s,\qquad \tau C=L_P(w).
$$

Moreover $C\le I$. In fact $C=\sum_i w_i\sum_aP_{ia}M_{ia}$ with $M_{ia}$ the parent marginals. The row of projections has norm one, and the column of $M_{ia}$ has norm at most one since $\sum_aM_{ia}^2\le I$.

## 3. A two-row identity for a three-row majorant

Leave out a row of **largest** weight $b$. Call the other weights $u,v$ and their independently uniformly selected letters $X,Y$. Set $p=1/n$, $t=\lambda(w)$, $S=uX+vY$, $B=C-S$. For each outcome $Z$ in the omitted row,

$$
 B\ge b Z,\qquad I\ge B\ge bp I,\qquad
 b Z B^{-1} Z\le Z.
$$

The lower bound on $B$ follows by averaging and the last inequality by conjugating with $B^{-1/2}$. Taking traces and summing over the row gives $\tau B^{-1}\le1/b$.

For any subset $T$ put $g_T(z)=\mu'_T(z)/(n\mu_T(z))$. Inserting a row of weight $a$ multiplies $\mu_T$ by $1-ag_T$. The normalized logarithmic derivative is the mean of $(z-r)^{-1}$ over roots with multiplicities. It decreases from positive infinity to zero to the right of the largest root. Between consecutive distinct roots it decreases from positive to negative infinity. These facts, accounting also for the multiplicities lost upon differentiation, show inductively that roots stay real and nonnegative and each positive insertion gives a strictly larger simple top root. In particular $t>\max(u,v,b)$, and for the pair $T$,

$$
 g=g_T(t)=1/b,\qquad
 \mu_T(z)=z^{n-2}((z-u)(z-v)-uvp).
$$

Write $D=(t-u)(t-v)-uvp$. Expanding the top-root equation gives

$$
 (t-b)D=pb(u(t-v)+v(t-u))+2p^2uvb .
$$

As $b\ge u,v$, it follows that $D\ge2puv$. With $d=1/(tD)$ we have

$$
 \frac{duvp}{g}=\frac{buvp}{tD}\le\frac12.
 \tag{2}
$$

Take

$$
 H=t^{-1}I+d\big((t-u-v)S+S^2\big),\qquad
 U=XYX-pX,\quad V=YXY-pY,\quad E=u^2vU+uv^2V .
$$

All expectations below average over $X,Y$. Direct expansion gives

$$
 (tI-S)H=I-dE,\quad
 \mathbb E E=0,\quad \mathbb E H=gI .
$$

For the last equality the scalar is $t^{-1}+dp((u+v)t-2uv(1-p))$.

Define $Q=\mathbb E(XYXY)-p^3 I$. Its **trace** $q$ is nonnegative. In fact

$$
 q=\mathbb E\|U\|_2^2=\mathbb E\|V\|_2^2
$$

by cycling inside the trace and using $\mathbb E_X X=\mathbb E_Y Y=pI$. There is no assumption on the sign of $Q$. For self-adjoint $A$ one has

$$
 |\tau(AQ)|=|\mathbb E\tau(UA' )|
 \le p\sqrt q\,\|A\|_2,\qquad A'=YAX .
 \tag{3}
$$

Indeed $\mathbb E UY=Q$, $XU=U$, and $\mathbb E\|YAX\|_2^2=p^2\|A\|_2^2$.

Two moment identities are

$$
 \mathbb E H^2=hI+d^2u^2v^2(Q+Q^*),\qquad
 \mathbb E\tau(HE)=d\,u^2v^2(2t+u+v)q .
 \tag{4}
$$

Here $h$ is a real scalar depending only on the weights and $n$. Every word of length at most four except the two alternating words of length four has scalar mean after reducing repetitions and averaging a singleton letter. This proves the first formula, with $h>0$ since $H^2$ has mean at least $g^2 I$ when the two rows are mutually unbiased (take coordinate and Fourier bases in dimension $n$). For the second formula, $\mathbb E\tau(XU)=0$, $\mathbb E\tau(YU)=q$ and $\mathbb E\tau((XY+YX)U)=2q$ by $XU=UX=U$. Exchanging the letters gives the corresponding identities for $V$. Hence the means of $\tau(SE)$ and $\tau(S^2E)$ are $2u^2v^2q$ and $3(u+v)u^2v^2q$, respectively.

## 4. The positive remainder

Set $A=C-tI$, $\delta=\tau A$. Completing the square gives

$$
 \tau B^{-1}=2\tau H-\tau(BH^2)+
    \tau((I-BH)^*B^{-1}(I-BH)).
$$

Write $R$ for the mean of the last term. Since $B\le I$ and $\mathbb E(I-BH)=-gA$, we have $R\ge g^2\|A\|_2^2$. Equations (3) and (4) now give

$$
\begin{aligned}
 g\ge\mathbb E\tau B^{-1}
 &=g-h\delta+d^2u^2v^2(2t+u+v)q
       -2d^2u^2v^2\operatorname{Re}\tau(AQ)+R\\
 &\ge g-h\delta+d^2u^2v^2(2t+u+v-1/2)q+R/2.
\end{aligned}
\tag{5}
$$

In the second line use $2d^2u^2v^2p\sqrt q\,\|A\|_2\le R/2+2d^2u^2v^2(duvp/g)^2q$ and (2). Since $t>b\ge1/3$, the coefficient of $q$ is strictly positive. This proves the score lower bound.

For stability, all constants may depend on the fixed positive weights and $n$. Equation (5) yields $q+R=O(\delta)$ and $0\le g-\mathbb E\tau B^{-1}\le h\delta$. There are only finitely many choices of the outcomes, with number independent of the dimension. Thus for every selection

$$
 \|U\|_2+\|V\|_2+\|H-B^{-1}\|_2=O(\sqrt\delta),
 \qquad \|ZHZ-gZ\|_2=O(\sqrt\delta).
$$

For the first estimate use $B^{-1}\le(bp)^{-1}I$. For the second, $gZ-ZB^{-1}Z$ is positive, bounded by $gI$, and its trace summed over $Z$ is $g-\tau B^{-1}$.

Averaging $H$ over $Y$ leaves a scalar plus $du(t-u-v+u+2vp)X$, whose coefficient is positive. Its full mean is $gI$. This gives $\|ZXZ-pZ\|_2=O(\sqrt\delta)$, and similarly with $Y$. The trace identity for $q$ applied to these pairs gives both reversed estimates. Expanding $ZHZ-gZ$ now gives
$\|Z(XY+YX)Z-2p^2Z\|_2=O(\sqrt\delta)$
since the coefficient of $XY+YX$ is $duv>0$ and the scalar mean accounts for $2p^2$.

Finally multiply the last relation on both sides by $X$. Substituting $XZX=pX+O_2(\sqrt\delta)$ on the left of the first word, on the right of the second word and in the target gives $pX(YZ+ZY)X=2p^3X+O_2(\sqrt\delta)$. Here $O_2$ refers to the tracial norm, which tolerates bounded factors on both sides. Repeating with $Y$ completes the lower estimate of (1).

## 5. One perturbation for all weights and both noise models

For general $k\ge2$ set

$$
 V_*=\{x\in[0,1]^k:v\cdot x\le\lambda(v)\text{ for all }v\in\Delta_k\},
 \qquad D_*=\{r\in[0,1]^k:p\mathbf1+(1-p)r\in V_*\}.
$$

A POVM tuple $A$ has generalized region $V(A)$ of all $x\in[0,1]^k$ for which a parent has marginals $M_{ia}\ge x_i A_{ia}$. Its white-noise region $D(A)$ consists of $r\in[0,1]^k$ for which a parent has marginals $r_i A_{ia}+(1-r_i)pI$ exactly. All operators belong to the same algebra.

**Theorem 2.** For each projective tuple $P$ there is a single POVM tuple $A$ in the same algebra with

$$
 \max_{i,a}\|A_{ia}-P_{ia}\|_2\le C_{k,n}e(P),\qquad
 V_*\subseteq V(A),\quad D_*\subseteq D(A).
$$

Both inclusions have Hausdorff error at most $C_{k,n}e(P)$. Moreover $L_P(v)\le\lambda(v)+C_{k,n}e(P)$ uniformly on the simplex.

Thus small tracial error can be exchanged for exact marginal constraints without discarding a subspace or making a separate change to the tuple at each support direction. The signed parent and the contour comparison below follow [Ganz, §§6, 8–11](https://hexagonmath.org/pdf/2701.01810v1). The simultaneous repair uses the finite span of a continuum of coefficient vectors.

**Proof.** Use weights $v$ in place of $w$. For the full index set $K=[k]$, let $\lambda=\lambda(v)$, $\alpha_i=\partial_{v_i}\lambda$. The top root is simple even on the boundary, since we may add a positive weight last. All roots are in $[0,1]$ since they are nonnegative with sum one. The functions $\lambda,\mu_K'(\lambda)$ are bounded away from zero on the simplex. Also

$$
 \alpha_i=\frac{\mu_{K-i}'(\lambda)}{n\mu_K'(\lambda)}\in[p,1].
$$

Indeed this follows by implicit differentiation. For a zero weight $\alpha_i=p$ and otherwise the ratio equals $(\sum y_j)^2/(n\sum y_j^2)$ with $y_j$ the positive reciprocal distances of $\lambda$ from the roots of $\mu_{K-i}$. We use Euler's identity $v\cdot\alpha(v)=\lambda(v)$.

For each selection define
$$
 H_A(z)=\sum_{B\subseteq A}
  \frac{v_B\mu_{A\setminus B}(z)}{z^{|B|+1}\mu_A(z)}W_B,
 \qquad v_B=\prod_{i\in B}v_i .
$$

Grouping by first letter gives
$zH_A=I+\sum_{i\in A}v_i(\mu_{A-i}/\mu_A)P_iH_{A-i}$.
The mean over the independent outcomes is $g_A I$, by induction using
$zg_A=1+p\sum_{i\in A}v_i(\mu_{A-i}/\mu_A)g_{A-i}$,
which follows from homogeneity of $\mu_A$. On $|z|=3$ the coefficients are uniformly bounded, hence for $i\notin T$ the definition of $e=e(P)$ gives
$\|P_i H_T P_i-g_TP_i\|_2=O(e)$.

Write $R_A=(zI-\sum_{i\in A}v_iP_i)^{-1}$. On this circle $\|R_A-H_A\|_2=O(e)$ by induction. Indeed for $T=A-i$,

$$
 P_iR_A=(I-v_iP_iR_TP_i)^{-1}P_iR_T .
$$

By the induction hypothesis the compression in the inverse differs from $g_TP_i$ by $O_2(e)$. Both inverses have norm at most two since $\|R_T\|,|g_T|\le1/2$. Subtracting the inverses gives $P_iR_A=(\mu_T/\mu_A)P_iH_T+O_2(e)$. Sum with weights and use the recursion for $H_A$. All implicit constants in this section depend only on $k,n$.

Set $D(z)=z^{k+1}\mu_K(z)$ and $F(z)=D(z)/((z-\lambda)D'(\lambda))$. Let $J_s$ be the residue of $H_K$ at $\lambda$. These self-adjoint operators and the polynomial coefficients are uniformly bounded. Multiplying $H_K$ by $D$ clears all denominators. Integrating the resolvent comparison on the circle against $D$ and against $F^2$ therefore gives

$$
 \|D(S_s)\|_2=O(e),\qquad \|F(S_s)^2-J_s\|_2=O(e).
 \tag{6}
$$

For $x\ge\lambda$, $D(x)\ge D'(\lambda)(x-\lambda)$ by factoring all the roots. Thus $\|(S_s-\lambda I)_+\|_2=O(e)$, and summing against any parent proves the claimed upper score bound. In particular this completes (1).

We detail the marginal identities. With $i$ fixed, the conditional mean of $H_K$ given $P_i$ is of the form $g_K I+U(nP_i-I)$, because each word uses a letter at most once. Here $U$ is the contribution from sets containing $i$ to the scalar mean,
$$
 U=\frac{v_i}{nz^2\mu_K}
   \sum_{B\subseteq T} (|B|+1)!\frac{v_B}{(nz)^{|B|}}\mu_{T\setminus B},
 \qquad T=K-i .
$$
The sum is $z^2\mu_T''/(n(n-1))$. For a monomial of degree $a$ in distinct weights the normalized coefficient is
$a![x^a](1-x)^n/(1-x)^2=(-1)^a(n-2)_a$
by the binomial series, with falling factorial notation after factoring out $z^{n-a}/n^a$. Thus $g_K+(n-1)U=\mu_T'/(n\mu_K)$. Taking residues of the mean and conditional mean shows that $c_0 J_s$, $c_0=n^{1-k}$, sum to $I$ and have marginals

$$
 \alpha_i P_{ia}+\frac{1-\alpha_i}{n-1}(I-P_{ia})
 =r_iP_{ia}+(1-r_i)pI,\qquad r_i=(\alpha_i-p)/(1-p).
 \tag{7}
$$

For a fixed $s$ express $F(S_s(v))^2-J_s(v)$ as a linear combination of the fixed list of words of length at most $2(k+n)$ in the selected letters. Use real coefficient vectors with no reductions, hence independent of $P$ and $s$. Choose a basis from these vectors as $v$ varies and call its weights $v^{(j)}$. Every vector of the family is a combination of this finite basis with coordinates bounded in absolute value by some $B_0=B_0(k,n)$, by compactness. Denote the evaluated differences at these weights by $E_{sj}$. By (6) the positive operator

$$
 N=n^k c_0 B_0\sum_{s,j}|E_{sj}|
$$

has $\|N\|_2=O(e)$. For every $v,s$, the operator $c_0J_s(v)+N/n^k$ is positive since $F(S_s(v))^2$ is positive and each signed difference is dominated in order by the sum of the absolute values with these coefficient bounds. These repaired effects sum to $I+N$.

With $B=(I+N)^{-1/2}$, define $A_{ia}=B(P_{ia}+N/n)B$. These are POVMs with the required error since $\|B-I\|_2\le\|N\|_2/2$. Congruence of every repaired parent by this same $B$ gives exactly (7) with $A$ in place of $P$. The marginals also dominate $\alpha_i A_{ia}$ since $A_{ia}\le I$.

Mixing parents and replacing selected outputs independently by uniform noise gives every point in the downward convex hull of the $r(v)$ for white noise. For generalized noise, convexity and downward closure give the corresponding hull of the $\alpha(v)$. Each target region lies inside its respective hull by separation. Indeed for a compact convex downward subset of the nonnegative cube its support at any vector equals its support at the positive part of that vector. For nonnegative normals the assertion follows by Euler's identity at the normalized normal and the defining inequalities of the target.

Finally test the exact marginals of any feasible white-noise vector against $P_{ia}$, sum over $a$ and weight with $v_i$. The result is $v\cdot(p\mathbf1+(1-p)r)+O(e)$ by Cauchy–Schwarz. For generalized feasibility the corresponding test gives at least $v\cdot x-O(e)$. Both are at most $L_P(v)$. Thus the defining inequalities of each target hold up to additive $O(e)$. For $V_*$, scaling toward zero by a factor $1/(1+C e)$ suffices because $\min_v\lambda(v)>0$. For $D_*$ use $\min_v(\lambda(v)-p)>0$. Indeed the $n$ roots have mean $p$ and a simple largest root. Compactness gives strict uniform separation. This proves the Hausdorff estimates. $\square$

## 6. Sharp powers and scope

Both powers of the defect in (1) are needed already for binary measurements with equal weights. The three Pauli involutions anticommute and give an unbiased triple by taking their sign projections. Perturb the second involution to $\cos(\theta)\sigma_y+\sin(\theta)\sigma_x$ and retain $\sigma_x,\sigma_z$. Each relation has error $O(|\theta|)$ by polynomial dependence. For $0<\theta<\pi/2$ the score is
$$
 \frac12+\frac{\sqrt{3+2\sin\theta}}6 .
$$
Indeed a signed sum of the three unit Bloch vectors has maximum length $\sqrt{3+2\sin\theta}$, and the two opposite maximizing strings have complementary top projections. Those projections as parent effects attain the norm bound. This gives linear growth. Instead take block sums of many copies of the unbiased triple with one fixed perturbed copy. The score is the dimension-weighted mean by compression to the blocks and direct sum of optimal parents. The defect scales as the square root of the dimension fraction of the perturbed block, giving quadratic growth in the defect.

In particular for fixed $n$ and three settings, approach to $\lambda$ in the optimal tracial score for any one positive weight in finite matrices is equivalent to existence of a sequence of projective triples with $e\to0$. It then gives approach uniformly at **all** weights by (1) and continuity of the lower bound. Equivalently there is an exact unbiased triple in a tracial matrix ultraproduct. One direction follows by taking sequences modulo vanishing normalized $2$-norm along a free ultrafilter. Conversely lift each row separately. Lift its first projection by a bounded self-adjoint sequence followed by a spectral cut at $1/2$, which changes it by vanishing $2$-norm since $|x-\mathbf1_{[1/2,\infty)}(x)|\le2|x^2-x|$. Compress the next lift to the remaining corner and repeat, using the complement for the last projection. The finitely many relations now have arbitrarily small simultaneous errors at matrix indices. By Theorem 2, in this case there are finite-dimensional POVMs whose two compatibility regions contain the target regions and converge to them in Hausdorff distance.

The [Omega Institute equality analysis](https://github.com/the-omega-institute/trureturing-source-theories/blob/18a38a43eae5c11a780bf50d2f848cb1c420bad9/docs/develop/theory/MUB_TRIPLE_VISIBILITY_EQUALITY_RIGIDITY.md) concerns the physical generalized visibility of triples and discusses tracial realizations in its last section. The results here do not require its certificates. See also [Designolle and Farkas](https://arxiv.org/abs/2609.20728) for higher-order unbiased measurements and [Ganz](https://hexagonmath.org/2612.00398v1) for four-outcome visibility. Our approach criterion concerns a tracial **score**. Small score forces a nearby tuple with the predicted physical regions. The claim that small physical visibility alone implies small score for the original tuple would fail under direct sums, where common visibility takes a minimum and the score takes an average.
