# Visibility with unequal noise, losses and rank-one refinements

These are informal deductions. We use the rank-two Hadamard–Clifford triple on $H=\mathbb C^8$ of [Designolle and Farkas, Section IV and Theorem 7](https://arxiv.org/abs/2609.20728), as in [Sharp universal incompatibility, Sharpness](../SharpUniversalIncompatibility/SharpUniversalIncompatibility.md). Write $P_{xa}$ for its projections, with three settings and four outcomes. Our inputs are pairwise unbiasedness $PQP=P/4$ across settings and the spectrum of any selected sum $P+Q+R$. Its distinct nonzero eigenvalues are the roots of

$$
z^3-3z^2+9z/4-3/8=0,
$$

with maximum $L=1+\cos(\pi/9)$. A joint parent consists of positive operators indexed by outcome strings summing to the identity. Its marginal at $x,a$ sums the operators with that outcome. Generalized visibility asks for the largest factor by which the original effects can be multiplied while remaining dominated by the corresponding parent marginals.

## 1. The entire asymmetric region

Allow a separate factor $v_x\in[0,1]$ for each setting. The feasible region is exactly the intersection, over all positive weights $w_x$, of the half-spaces

$$
\sum_x w_xv_x\le \lambda(w),
$$

where $\lambda$ is the largest root of

$$
z^3-(\sum_x w_x)z^2+\tfrac34(\sum_{x<y}w_xw_y)z-\tfrac38 w_1w_2w_3=0.
$$

**Proof.** For each outcome string choose isometries onto the three ranges. The cross Gram blocks are half unitaries by unbiasedness. Changing bases within the ranges makes blocks 12 and 13 half identities. Diagonalize the remaining unitary by a common basis change. This splits the Gram matrix into two scalar three by three matrices with diagonal one and off-diagonal entries $1/2,1/2,u/2$ above the diagonal, $|u|=1$. Each has determinant $(1+\Re u)/4$. A singular block would have the two nonzero eigenvalues $3/2,3/2$ by trace and second elementary coefficient, contrary to the given spectrum. Every block has simple spectrum unless $u$ is real (the centered characteristic equation is $y^3-3y/4-\Re u/4=0$). For $u=1$ the eigenvalue 2 is excluded. Thus both blocks have all three prescribed roots and $\Re u=1/2$.

Scaling the three columns of the isometry array by $\sqrt{w_x}$ now gives the displayed cubic for each block. Its largest root is simple within each block. Indeed a repeated eigenvalue would make the block minus a scalar matrix have rank at most one, forcing the cyclic off-diagonal product to be real. The weighted sum $S=\sum_x w_xP_{xa_x}$ has the same nonzero spectrum. Taking traces against the original projections in the marginal inequalities gives $8\sum_x w_xv_x\le\sum_{\mathbf a}\operatorname{tr}(S G_{\mathbf a})\le 8\lambda$.

For attainment let $T_{\mathbf a}$ be the top spectral projection of $S$. It is a polynomial of degree at most three in $S$ by interpolation on zero and the three roots. Summing over all labels except one gives a linear combination of $I$ and the remaining projection with coefficients independent of its label. Indeed, in every word sum out any unfixed label appearing once using completeness (absent labels give factors of four). Repeated letters reduce by idempotence or $PQP=P/4$. Therefore the total sum is scalar and equals $16I$ by trace. Use $G_{\mathbf a}=T_{\mathbf a}/16$. Each marginal acts by a scalar $v_x$ on the specified range, independently of the outcome, and is positive on its complement. This gives equality in both trace bounds. Finally the feasible region is compact, convex and downward closed in the positive orthant. Separating a nonnegative exterior point needs only nonnegative weights, since negative coefficients can be replaced by zero using downward closure. Approximate by positive weights. This proves the claim.

## 2. Exact generalized visibility with detector loss

Replace each measurement by the five effects $pP_{xa}$ and $(1-p)I$ for a common efficiency $0\le p\le1$. Define $f$ by linear interpolation at $(0,0),(1,1),(2,3/2),(3,L)$. The exact visibility is the largest $\eta\in[0,1]$ satisfying

$$
3\eta p\le f(3-3\eta(1-p)).
$$

In particular it is one precisely for $p\le1/3$.

**Proof.** Sample a parent string with probability equal to its normalized trace. If $s$ settings click, the norm of the sum of their selected projections is $f(s)$ by the pair Gram formula and the triple spectrum. The no-click constraints give $\mathbb E s\le3-3\eta(1-p)$. Taking traces against the clicked projections gives $3\eta p\le\mathbb E f(s)$. Concavity and monotonicity prove necessity.

For each fixed $s$, pick a uniformly random subset of that size and output no-click elsewhere. On that subset use the normalized top projections from the first proof at equal weights. For a pair the identical construction works by interpolation at $0,1/2,3/2$ and the same word argument. For one setting measure directly and for zero use the identity. Conditional on inclusion, the marginal acts on each target range by $f(s)/s$ for $s>0$, by symmetry of the word coefficients and trace saturation. Thus the unconditional click marginal dominates $f(s)P_{xa}/3$ and the no-click marginal equals $(1-s/3)I$. Mix adjacent subset sizes to obtain mean $3-3\eta(1-p)$. This realizes every stated feasible value. Substitution of $\eta=1$ proves the last assertion.

## 3. Rigidity of auxiliary measurements

At each setting independently choose a rank-one POVM $E_{xj}$ on a common finite-dimensional auxiliary space $K$, with nonzero effects on distinct rays within each setting. Measure $P_{xa}\otimes E_{xj}$, reporting both labels. Its generalized visibility equals $L/3$ **if and only if** the three auxiliary POVMs agree up to relabeling. Every optimal parent in the equality case reports the same auxiliary ray at all settings.

**Proof.** Summing over auxiliary labels in the marginal bounds and tracing against $P_{xa}\otimes I$ gives the same upper bound $L/3$. Equal auxiliary POVMs attain it by tensoring the equal-weight parent from Section 1 with a single shared auxiliary measurement.

Suppose equality holds. Each positive parent effect has range in the top eigenspace of $(P+Q+R)\otimes I$ for its three base labels, since the nonnegative trace deficits all vanish. Also every marginal for $(x,a,j)$ compressed by $P_{xa}\otimes I$ equals $(L/3)P_{xa}\otimes E_{xj}$, since each compressed difference is positive with trace zero. Consequently the projection of the range of each contributing parent effect lies in $H\otimes\operatorname{ran}E_{xj}$.

On the base top eigenspace each selected projection is injective. A vector killed by it would give the other pair Rayleigh quotient $L>3/2$. Applying a left inverse on the image shows that even before compression the parent range lies in $H\otimes\operatorname{ran}E_{xj}$. Intersecting the three requirements forces identical rays for any nonzero effect.

For a common ray with unit vector $u$, collect all its parent effects as $B_{\mathbf a}\otimes uu^*$. Write $E_{xj}=b_x uu^*$ on this ray. Summing the compressed equalities over outcomes gives
$\sum_{\mathbf a}\operatorname{tr}(P_{xa_x} B_{\mathbf a})=8(L/3)b_x$.
On the top eigenspace the compression of each selected projection is $(L/3)I$. Indeed the inequality $S(w)\le\lambda(w)I$ is tight there at unit weights. Differentiating the scalar inequality on each unit top vector gives the partial derivative of the simple cubic root, equal to $L/3$ by symmetry and homogeneity. Hence $8b_x=\sum_{\mathbf a}\operatorname{tr} B_{\mathbf a}$ independently of setting. Every original ray occurs by the marginal bounds. This proves the assertion.

**Application to entangled frames.** For every $d\ge2$ and $r\in[1/d,1]$, [the all-purities frame theorem](../ETFAllDimensionsAllPurities.lean), `equiangular_tight_frame_every_reduced_purity`, supplies $d^2+1$ unit vectors on $\mathbb C^d\otimes\mathbb C^d$ with both reduced purities $r$, squared off-diagonal overlaps $d^{-4}$ and frame operator $(d^2+1)I/d^2$. Scaling the ray projections by $d^2/(d^2+1)$ gives the required POVM. Auxiliary frames of differing purities therefore force strictly smaller visibility. Even at identical purity a local unitary changing the ray set forces strict loss. Such a unitary exists since a connected local unitary group preserving a finite set would fix every ray, impossible for the full unitary action on the first factor.

