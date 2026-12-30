# Signed trace defects for near-extremal Grothendieck matrices

For a finite real matrix $A$ write $S(A)$ for its maximum bilinear score on signs and $V(A)$ for its maximum on vectors of norm one in a common real Hilbert space. Put $K=\sup V(A)/S(A)$ over nonzero matrices. Use the normalization $V(A)=1$.

**Theorem.** For each $\alpha>0$ and integer $d\ge1$ there are $\eta>0$ and an integer $N$ such that the following holds. Suppose
$$
 S(A)\le 1/K+\eta,\qquad
 t_{ij}=\langle u_i,v_j\rangle,\qquad \sum_{ij}a_{ij}t_{ij}\ge1-\eta
$$
for unit vectors $u_i,v_j$. Choose any rows $I$ of score $\sum_{i\in I,j}a_{ij}t_{ij}\ge\alpha$, any matrix $B$ on these rows with $S(B-A_{I,*})\le\eta$, and any orthogonal projections $P_i$ of ranks at most $d$ containing $u_i$ in their ranges. Write $q_{ij}=\|P_iv_j\|^2$. Then for some $h,k\ge0$ with $h+k\le N$,
$$
       \left|\sum_{i\in I,j} b_{ij}t_{ij}^{2h+1}q_{ij}^k(1-q_{ij})\right|
                          \ge\eta.                                  \tag{1}
$$
The same conclusion holds for columns. In particular
$$
                \sum_{i\in I,j}|b_{ij}t_{ij}|(1-q_{ij})\ge\eta.
$$

There is **no absolute mass bound**. Even the signed defects cannot cancel at every bounded order. In [the previous moment theorem](../ExactRankAndFieldTests/Analytic39.md), bounded absolute mass allowed a leakage bound independent of the fixed projection dimension. Here the gap may depend on $d$. The argument uses the Gaussian and Fourier results of [Singh](https://hexagonmath.org/2612.12164v1) as preprint inputs.

## 1. A limiting trace identity

Suppose (1) fails along a sequence with $\eta\to0$ and $N\to\infty$. Pass to subsequences as needed. Identify each projected space with a subspace of $\mathbb R^D$, where $D=\max(2,d)$, sending $u_i$ to $e=e_1$. Denote the projected column vectors there by $w_{ij}$. Average independently in each row over orthogonal transformations fixing $e$ and write $\mathcal P_m$ for this averaging on tensors of order $m$.

For every odd $m$ take the limits
$$
 C_m=\lim\sum_{i\in I,j}a_{ij}\mathcal P_m(w_{ij}^{\otimes m}),\qquad
 \tau_m=\lim\sum_{ij}a_{ij}t_{ij}^{m}.
$$
The first sum has Hilbert norm at most one. Indeed testing against a unit tensor uses row vectors obtained by pulling the test tensor back through each frame projection and column vectors $v_j^{\otimes m}$, so the bound follows from $V(A)=1$ by convexity. This also gives $|\tau_m|\le1$ and allows $a$ to be replaced by $b$ in $C_m$ at cost at most $K\eta$ by Grothendieck's inequality. Here $\tau_1=1$ and $C_1=c e$ with $c\ge\alpha$.

Crucially the tensors are symmetric and
$$
                        \operatorname{Tr} C_{m+2}=C_m                 \tag{2}
$$
where two slots are contracted against the dimension-$D$ identity. Indeed the trace defect before passing to the limit is the sum of the averaged $m$-th tensors with the extra factor $1-q_{ij}$. Use $b$ in both limiting tensors, so even the trace is taken only in fixed dimension. After averaging, every component of the $m$-th tensor is a fixed linear combination of
$$
                       t^{m-2k}(q-t^2)^k,\quad 0\le2k\le m,
$$
by rotation of the perpendicular part and cancellation of its odd moments. The failed tests thus imply (2).

## 2. Gaussian transfer and dilation

Use countably many independent standard Gaussian coordinates $X_s$ with positive integer grades $a_s$, infinitely many of each grade, and independent standard Gaussian tensors $Y_s$ on $\mathbb R^D$ of orders $a_s$. Use all ordered entries. Call a function odd if it changes sign under $X_s\mapsto(-1)^{a_s}X_s$. Define a linear map $U$ on odd Gaussian $L^2$ by sending a normalized Hermite monomial of multi-index $\beta$ to the normalized Gaussian chaos specified by
$$
                  C_m,\qquad m=\sum_s a_s\beta_s .
$$
Group the slots into $\beta_s$ blocks of size $a_s$ for each $s$. This is an isometric tensor-to-chaos identification on tensors symmetric within each collection of equal-row blocks. Different $\beta$ give orthogonal spaces. Hence $U$ is a contraction. In particular it commutes with orthogonal mixing of finitely many indices of the same grade, acting on the scalar side and on their corresponding entire tensor rows. This follows by linearity on Wick products, since the coefficient tensor depends only on total grade.

We record two properties of the map.

**Responses.** For bounded odd $g$, $Ug$ is the weak Gaussian $L^2$ limit of
$$
 \sum_{i\in I,j}a_{ij}\ \mathbb E_{\rho,Z}
  g\left(\left(\langle Y_s,(\rho w_{ij})^{\otimes a_s}\rangle
             +\sqrt{1-q_{ij}^{a_s}}Z_s\right)_s\right),               \tag{3}
$$
where $\rho$ is uniform in the stabilizer of $e$ and $Z$ consists of fresh standard normals. Indeed the Hermite generating function gives exactly the finite tensors defining $C_m$ in each chaos, and the norm bound works before passage to the limit as well. In fact convergence is strong by truncation.

**Dilation.** Let $D_\sigma$ scale finitely many scalar coordinates by arbitrary factors $\sigma_s\ge1$, and on the tensor side scale the corresponding entire tensor rows. Then
$$
 (Ug)(D_\sigma Y)=U(g\circ D_\sigma)(Y),\qquad
 \|(Ug)(D_\sigma Y)\|_2\le\|g\|_\infty.                              \tag{4}
$$
For polynomials this follows from (2). In detail use the Wick exponential
$\exp(\langle h,Y_s\rangle-\|h\|^2/2)$. Scaling $Y_s$ replaces $h$ by $\sigma_s h$ in the Wick exponential and multiplies it by $\exp((\sigma_s^2-1)\|h\|^2/2)$. Thus at any homogeneous Wick degree the expansion contracts pairs of row blocks by the Euclidean identity, with the same pairing coefficients as for the scalar Hermite expansion. Each block pair removes $2a_s$ slots by $a_s$ ordinary traces. By symmetry and (2) the resulting tensor is exactly that for the remaining grade, which is still odd. This proves the identity term by term. Approximate $g$ by odd cylinder polynomials in the scaled Gaussian $L^2$ law, hence also in the original law by bounded density ratio. The left sides converge in probability under the original law of $Y$ because the changed tensor law is absolutely continuous. The right sides converge in $L^2$ by contraction. This proves (4), including after mixing equal grades.

It would be incorrect to dilate the frame and assume that the conditional distribution of the omitted coordinates in (3) changed as well. Identity (4) holds for the limit by its traces and does not need that assertion for the finite sums.

## 3. Sign constraints

Use the graded Gaussian correlation law of Singh Lemma 1, as described in [the previous argument, §1](../ExactRankAndFieldTests/Analytic39.md). Write $c_m$ for the inner products of the grade-$m$ projections of odd signs $f,g$. With $\lambda=1/K$ the law has $\mathbb E c_m=\lambda 1_{m=1}$, and $\sum|c_m|\le1$.

Let $f_t$ denote Gaussian noise averaging at correlations $t^{a_s}$, and put $X_s=\langle Y_s,e^{\otimes a_s}\rangle$. For each such pair and $0<t\le1$ put $R=Ug$. Then
$$
 0\le\mathbb E_Y(|R|-f_t(X)R)\le D_t,\qquad
                  D_t=\lambda-\sum_m c_m t^m\tau_m .                \tag{5}
$$
To verify this, evaluate $f_t,g$ on the original row and column vectors using common ambient standard Gaussian tensors, with the coordinate at a vector $v$ obtained by contraction against $v^{\otimes a_s}$. The expected score is $\sum_m c_m t^m\sum_{ij}a_{ij}t_{ij}^m$. Replacing row values on $I$ by best signs increases it by at most its deficit from $S(A)$. Rotate each row experiment into its frame and condition on the frame entries, padding the ambient dimension if necessary. The conditional column terms are those of (3) because of the Gaussian residuals. Row values are $f_t(X)$ in every frame. By convexity the gain cannot increase on conditioning, averaging the frames and summing before taking absolute value. Pass to the limit using (3) and absolute summability. The same argument interchanges $f,g$.

Since $\mathbb E D_t=\lambda(1-t)$, almost surely
$$
        D_1=0,\qquad \sum_{\ell\ge1}2^{3\ell/4}D_{1-2^{-\ell}}<\infty.
$$
For every such pair we have $R=f(X)|R|$ by (5). Moreover the tensors $C_m$ cannot all be $c e^{\otimes m}$. Otherwise $R=c g(X)$ always, forcing $f=g$ almost surely for every pair as above, whereas $\mathbb E\sum_m c_m=\lambda<1$. By (2), $C_m=c e^{\otimes m}$ holds exactly on an initial finite set of odd grades.

## 4. Fourier contradiction

We spell out the transfer of the [finite-frame proof, §§3–4](../ArithmeticRankAndLocalDimension/Groth38.md). Choose a pair as above with
$\operatorname{Im}\sum c_m i^m>2\log(1+\sqrt2)/\pi$,
possible because the expectation is $\lambda$ and by [Braverman, Makarychev, Makarychev and Naor](https://arxiv.org/abs/1103.6161). A pair using only one common grade-one direction, allowing conditioning one function on that direction, cannot satisfy this strict inequality by the one-variable bound in [Singh §9](https://hexagonmath.org/2612.12164v1).

On any finite prefix of tensor rows, write $x$ for the scalar entries at $e$ and $z$ for all the others. By (4) the expected integral of $|R|^2$ on a ball of radius $s\ge1$ is $O(s^N)$ in prefix dimension $N$, averaging over the Gaussian tail. Indeed use the scaled density there, bounded below by a constant times $s^{-N}$. Thus the sections have polynomially weighted square integrability almost surely. Also if a section is polynomial in the perpendicular entries of any one row, it must be constant in them almost surely. To see this dilate that row alone. Its one scalar density loses at most a factor $s$ relative to the original, while the perpendicular mean square of a nonconstant polynomial grows at least as $s^2$. Apply Fatou and (4), also after orthogonal mixing. This applies to $R_\pm=\max(\pm R,0)$ as well.

In frequencies $(p,\omega)$ dual to $(x,z)$ the transform of $R$ is annihilated by every polynomial vanishing on the closed cone
$$
             \{(\xi_s v^{\otimes a_s})_s: \ \|v\|=1,\ \xi_s\in\mathbb R\}.
$$
Indeed each summand of (3), for fixed rotation and residual, factors on the prefix through evaluations at one direction, or is constant. The corresponding differential equations pass to the limit against compactly supported smooth tests and bounded tail functions by local convergence in (3).
 Use countable dense tests and polynomial bases in each degree, then temperedness. In particular the support is on this cone, which is algebraic by the rank-at-most-one condition on the matrix formed by concatenating the first-slot flattenings, together with full symmetry in every row.

Equations at most linear jointly in $p$ hold also for $|R|$ and $R_\pm$. Indeed (5) bounds $\mathbb E |R|1_{f(X)\ne f(X')}$ by $D_t/2$ for the noisy copy $X'$. Gaussian differentiation and Hölder against the fresh normal of fourth moment three give
$$
 \mathbb E |R|\,|\partial_s f_t(X)|\le C(1-t^2)^{-1/2}D_t^{3/4}.
$$
This is summable on the dyadic sequence above, as is the mean error of $f_tR$ from $|R|$. Apply the product rule on almost every tail, where these errors and the products $R\partial_s f_t$ tend to zero locally in $L^1$. All remaining error terms are perpendicular derivatives of these products, so vanish distributionally.

The remaining steps use precisely the Fourier separation in [Singh, Lemma 3](https://hexagonmath.org/pdf/2612.12164v1#page=7) and the tail argument of the finite-frame proof. Here are the details to specify which hypotheses enter.

* For a row $r$ of grade at least two, on each chart $\omega_{r,l\cdots l}\ne0$ with $l\ne1$, the cone relations
$p_s\omega_{r,l\cdots l}=\omega_{r,1l\cdots l}\omega_{s,l1\cdots1}$ solve for all $p_s$ as $\beta_s(\omega)$. Thus partial transforms in $z$ of $R,|R|$ take the forms $e^{i\beta\cdot x}U_0(\omega),e^{i\beta\cdot x}V_0(\omega)$ by the first-order equations. Their sign relation gives $V_0=f(X)U_0$ for almost every $x$ by local testing.
 When both signs occur on the section, the transforms vanish there on the chart. These charts cover the cone where row $r$ has perpendicular frequency. The distributional support theorem for a linear subspace therefore gives polynomial dependence on those perpendicular entries, hence independence by (4). Almost surely both signs occur eventually on growing prefixes by reverse martingale convergence. This removes all higher-grade perpendicular entries from $R$.
* Whenever $R$ ignores the perpendicular entries of one row, $g$ ignores that coordinate. Indeed each nonzero Hermite coefficient of $g$ involving the row forces $C_m$ to be pure scalar in that row's tensor slots. By symmetry and (2) this makes $C_m=c e^{\otimes m}$. Only finitely many grades permit it, so $g$ is polynomial in this coordinate and bounded, hence independent. The same holds after orthogonal mixing. Apply this also with $f,g$ interchanged. Both signs now use grade-one coordinates only.
* In grade one the cone consists of rank-at-most-one matrices. All minors of order two annihilate the transforms of $R_\pm$, and generate the smooth vanishing ideal on charts with a nonzero perpendicular pivot by solving for entries off its row and column. The separation condition $R_+(x,z)R_-(x,w)=0$ holds almost everywhere by the sign relation, and both factors have polynomially weighted square integrability. Singh's Lemma 3 gives the same column line for any two support points from opposite transforms with nonzero perpendicular frequencies.
* Some first $h$ perpendicular rows have genuine influence on $R_+$ on a positive measure of sections, and likewise on $R_-$ by oddness. Otherwise $R$ ignores all perpendicular rows, forcing $g$ constant by the second step. The two conditional-variance events for these rows have eventually positive conditional probabilities given the tails past $n$, by reverse martingale convergence. On those sections each transform has perpendicular frequencies projecting nontrivially onto the first $h$ rows by the polynomial argument. Thus all perpendicular frequency columns lie on a common line $L_n$, measurable from the tail by countable open-chart tests.
* For $n'>n$ the perpendicular spectra of shorter sections lie columnwise in the projection of $L_{n'}$ whenever it exists, almost surely. On longer sections sufficiently high derivatives along each perpendicular column orthogonal to the line vanish by distributional support. Restrict to directions on the first $n$ rows and use Fubini with measurable bases and countable tests. When both lines exist the projection therefore equals $L_n$. Hence for every $r\ge h$ the projections onto the first $r$ rows are eventually a fixed nonzero line almost surely, deterministic by tail triviality. They contain the perpendicular spectra of almost all length-$r$ sections. Rotation and the polynomial argument now give independence of all perpendicular entries in directions orthogonal to this deterministic line, and hence $g$ ignores those directions. Their increasing union has closure of codimension at most one, since modulo the union all finite vectors are multiples of one fixed vector in the first $h$ rows. This independence passes to the closure by continuity of Hermite tensors in each slot.

Thus $g$ uses one grade-one Gaussian direction. Conditioning $f$ on it preserves the correlation coefficients and contradicts the one-variable bound. This proves (1).
