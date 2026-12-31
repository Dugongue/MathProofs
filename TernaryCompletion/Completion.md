# Two positive completions for the three-matrix inequality

We give a density-free variational formula for the unrestricted physical optimum. The variables are the three off-diagonal blocks of one Hermitian matrix. The numerator is the sum of the least traces needed to complete those blocks and their negatives to positive matrices. The denominator replaces one completion by a common upper bound for eleven Hermitian matrices.

A short-path inequality proves the sharp comparison, in fact a strict improvement, throughout an explicit range of the two completion costs. We include a refinement involving products around the coordinate squares. The range does not exhaust the unrestricted problem.

## 1. Three trace minima

Use the group $G$ of order 27, generators $u,v$, and eleven representations from [Three coefficients, Sections 1 and 2](../TernaryCube/Three.md). Put $(s_0,s_1,s_2)=(1,u,v)$. Let $E$ be a self-adjoint three-by-three block matrix on $K^3$ with zero diagonal blocks, $K$ any finite-dimensional complex space. Define
$$
 \begin{aligned}
 p(E)&=\min\{\textstyle\sum_i\operatorname{Tr} H_i: \ \operatorname{diag}(H_i)-E\ge0\},\\
 q(E)&=p(-E),\\
 t(E)&=\min\{\operatorname{Tr} D: \ D\otimes I\ge
 \textstyle\sum_{i\ne j} E_{ij}\otimes\pi(s_i^{-1}s_j)
 \text{ for all eleven }\pi\}.
 \end{aligned}
$$
All minimizations use Hermitian variables. In the last one we may equivalently use just the left regular representation $\lambda$ by the decomposition in the cited result. In particular $D\ge0$ by compression to a group coordinate, and the other two problems also have positive diagonal variables. Large scalars are feasible, so all minima exist by compactness of bounded trace sublevels.

**Theorem 1.** Writing $\chi$ for the infimum generalized visibility over arbitrary finite-dimensional triples of ternary measurements,
$$
 \boxed{\displaystyle \chi^{-1}=\sup_{K,E\ne0}\frac{p(E)+q(E)}{t(E)+q(E)}.} \tag{1}
$$
At block size $m=\dim K$, each quotient is attained or exceeded by a three-coefficient norm ratio **squared** with both coefficient and label sizes at most $2m$. Conversely each squared ratio greater than one, with coefficient size $m$, is bounded by a quotient of size $m$.

The norm ratios are
$$
 \frac{\|\sum_i A_i\otimes L_i\|}{\|\sum_i A_i\otimes\lambda(s_i)\|}
$$
for arbitrary unitaries $L_i$. One may normalize $L_0=I$ by a common left multiplication. The denominator is the eleven-test norm. The [three-coefficient theorem](../TernaryCube/Three.md) identifies the supremum of the squared ratios with $\chi^{-1}$.

By positive matrix duality,
$$
 p(E)=\max\big\{\operatorname{Tr}(E C): C\ge0,\ C_{ii}=I\big\}
 =\max_{W_i}\sum_{i\ne j}\operatorname{Tr}(E_{ij}W_j^*W_i), \tag{2}
$$
where $W_i$ are isometries from $K$ to a common space. Indeed the diagonal constraints are the equations for the multiplier of the positive completion, strict feasibility holds, and factoring $C$ gives the isometries. For $E\ne0$, testing $I+\epsilon E$ at small positive $\epsilon$ proves $p>0$, and similarly $q>0$. Also $t\le p$ by testing a completion on the column with entries $I\otimes\lambda(s_i)$. Finally
$$
 p/2\le q\le 2p .
$$
Indeed twisting the $W_i$ by the phases $\omega^i$ or $\omega^{-i}$ for $\omega=e^{2\pi\mathrm i/3}$ gives two scores summing to $-p$ at a maximizer in (2). Then interchange the signs.

## 2. Proof of the quotient

Normalize the denominator to one. A norm-testing unit vector for the numerator has the form
$$
 (\sqrt{\sigma}\otimes J)\sum_a e_a\otimes e_a ,
$$
with $\sigma$ a density on $K$, $J$ an isometry and $(e_a)$ a fixed orthonormal basis, by polar decomposition, padding the label space by a direct sum if needed. Put $B_i=A_i\sqrt{\sigma}$, $G_{ij}=B_i^* B_j$, $E_{ij}=G_{ij}$ off the diagonal, and $d=\sum_i\operatorname{Tr}G_{ii}$. Squaring the regular test and conjugating by $\sqrt\sigma$ on the first factor shows that $D=\sigma-\sum_iG_{ii}$ is feasible for $t$. Also $G\ge0$ gives $d\ge q$.

The squared output norm is
$$
 d+\sum_{i\ne j}\operatorname{Tr}(E_{ij}W_j^*W_i),\qquad W_i=\overline{L_i J},
$$
by the vectorization identity. Hence the squared ratio is bounded by
$$
 \frac{d+p}{d+\operatorname{Tr}D}\le\frac{d+p}{d+t}\le\frac{q+p}{q+t}
$$
for $E\ne0$, since $p\ge t$. For $E=0$ the ratio is at most one.

Conversely take a minimizing completion $G$ with off-diagonal $E$ for $q$, and a minimizer $D$ for $t$. Factor $G_{ij}=B_i^* B_j$ and put $S=D+\sum_iG_{ii}$. Then $\operatorname{Tr}S=t+q$ and $B_i$ vanish on its kernel. Set $A_i=B_i S^{-1/2}$ with inverse on the support. The regular test now has norm at most one. Choose the $W_i$ attaining (2), and extend $\bar W_i$ from a common domain copy of $K$ to unitaries $L_i$ on the target space. With $\sigma=S/(t+q)$ the same vectorization gives squared output $(p+q)/(t+q)$.

For the size bound the rank of $G$ is at most $2m$, since its trace pairing with an optimizer of (2) for $-E$ is zero and that positive optimizer has rank at least $m$. Thus pad the coefficient maps by zeros to square matrices of size $2m$. For (2) take an extreme maximizer. Its rank $r$ obeys $r^2\le3m^2$, since otherwise a nonzero Hermitian perturbation on its support with all three diagonal blocks zero would exist by dimension, and both signs of a small multiple would be feasible. This bounds the label size as well and proves (1). $\square$

## 3. The short-path estimate

**Theorem 2.** For every real $a$,
$$
 (3+12a^2)t\ \ge\ (1+4a+2a^2)p-4a^2 q . \tag{3}
$$
In particular
$$
 q\ge \tfrac35 p,\quad E\ne0
 \quad\Longrightarrow\quad
 \frac{p+q}{t+q}<\frac{17}{12}<1+s_* ,
$$
with the [algebraic phase parameter](../TernaryPhaseOptimum/Root.md). This includes all triples with a zero off-diagonal pair, since changing the signs on the two remaining pairs simultaneously is then diagonal unitary conjugation, so $q=p$.

Use the point-line graph in [the regular action](../TernaryCube/Three.md), with points indexed by $g$ and lines by $h$. In the regular test the block at row $g_i=s_i^{-1}h$, column $g_j=s_j^{-1}h$ is $E_{ij}$ for $i\ne j$. Two distinct collinear points determine their line uniquely. Choose the isometries $W_i$ of (2) and extend them to unitaries from an enlarged space $K'$ onto a common space, writing $J: K\to K'$ for the inclusion. On an incidence from $g_i$ to $h$ use this extended unitary of index $i$, and use its adjoint in reverse. Transport along a path means compose these maps in traversal order.

For every point $g$ define a column $V_g$ from $K$ into the direct sum of the line spaces. In the component of each line at distance one use transport from $g$ after $J$. For each line at distance three use $a$ times transport along the unique shortest path after $J$. All other components vanish. There are three lines of the first kind and twelve of the second, since a line at distance three differs from $g$ in exactly one of its two fixed coordinates. Therefore $V_g^*V_g=(3+12a^2)I$.

Pair the regular inequality defining $t$ with the positive matrix $[V_g^* V_{g'}]_{g,g'}$, ordering the group coordinate first. The left trace is $27(3+12a^2)t$ at an optimizer. For the right trace group the terms by line $h$, obtaining
$$
 \sum_h\sum_{i\ne j}\operatorname{Tr}(E_{ij} V_{g_j}^*V_{g_i}).
$$
Fix a line $h$ and a pair $i,j$ on it. Its common contributions are as follows.

* The line $h$ gives $W_j^*W_i$.
* The six other lines meeting $h$ give $(4a+2a^2)W_j^*W_i$. Indeed four pass through one of the chosen points and two through the third point. In each product the common final transport cancels, leaving just the passage through $h$.
* The four parallel lines displaced in one fixed coordinate contribute with weight $a^2$. For each such line $l$ and all three points on $h$, let $W_{l,i}$ be the isometry given by transport to $l$ along the shortest path after $J$. The contribution for this $l$ summed over ordered pairs, before the weight, is
$$
 p_{h,l}=\sum_{i\ne j}\operatorname{Tr}(E_{ij}W_{l,j}^* W_{l,i})\ge -q
$$
by (2) for $-E$. Here the paths go across to the corresponding points on $l$ and then into $l$. Comparing this transport to the direct one around the square is the only place the short paths can disagree.
* No further line contributes. A nonparallel line missing $h$ differs in the fixed coordinate shared with $h$, so to lie at distance at most three from both points it would have to agree with both of their different coordinates along $h$.

Summing and dividing by 27 proves (3). For the consequence take $a=3/10$. Then $17(3+12a^2)t-(3+12a^2)(12p-5q)$ is at least
$$
 (-19+68a-110a^2)p+(15-8a^2)q ,
$$
strictly positive for $q\ge3p/5$. This proves the claim. $\square$

## 4. Keeping the square contributions

Set $r=q/p$ and $z=(108p)^{-1}\sum_{h,l}p_{h,l}$ for the four displacements above. For any maximizing isometries and any chosen extensions the actual estimate is
$$
 \frac{t}{p}\ge\max_a\frac{1+4a+(2+4z)a^2}{3+12a^2}
 =\lambda_{\max}\begin{pmatrix}1/3&1/3\\1/3&(1+2z)/6\end{pmatrix}.
$$
This is the Rayleigh quotient on $(1,2a)$. One may use this bound whenever the particular transports give more than $z\ge-r$. For example $z\ge-1/4$ suffices for a strict comparison at every $r\ge1/2$. Indeed substituting $a=1/3$ gives $t/p\ge66/117$ and the target $(12-5r)/17$ is at most $19/34$. The estimate leaves open the sharp comparison when both the completion ratio and these square contributions are low.


## 5. A weighted test including the endpoint $q=p/2$

For an optimizer of (2) extend the isometries to unitaries $W_i$ as in Section 3, padding $E,G,H_i,D,B_i$ by zero on the added domain coordinates. Here $H_i$ minimize $p$, $G$ minimizes $q$ as in Section 2, and $D$ minimizes $t$. There is a useful description of the lower endpoint:
$$
 \sum_{i<j}\|B_i W_i^*-B_j W_j^*\|_{\rm HS}^2=2q-p .
$$
Indeed the sum of the squared norms of the three maps is $q$, and their sum has squared norm $p+q$ by (2). In particular $q=p/2$ exactly when the three maps coincide. In that case $E_{ij}=W_i^* Y^*Y W_j$ off the diagonal for a common $Y$. Conversely any such expression, with unitary $W_i$, has $p=6\operatorname{Tr}(Y^*Y)$ and $q=3\operatorname{Tr}(Y^*Y)$ by using these maps in (2), completing with the same formula on the diagonal for $q$, and using $p\le2q$.

Define
$$
 \Delta_i=(G_{ii}+H_i)/(p+q),\qquad \sum_i\operatorname{Tr}\Delta_i=1 .
$$
All three are positive. Fix an ordering $i,j,k$ of the indices. Write $U=W_i^* W_j$, $V=W_i^* W_k$. Let $\zeta$ be a cube root of unity, and set
$$
 w_l=15^{-1/2}\cos(\pi l/30)\quad(-14\le l\le14),
 \qquad V_l=\zeta^{-l}U^{-l}VU^l .
$$
Put
$$
 e_{ijk}=(1-\cos(\pi/30))\operatorname{Tr}\Delta_j
 +\tfrac12\sum_l w_l^2\|(V_l-V)\sqrt{\Delta_k}\|_{\rm HS}^2 .
$$

**Theorem 3.** If $e_{ijk}\le1/238$ for any ordering and choice of phase, then
$$
 \frac{p+q}{t+q}<(119/100)^2<17/12 .
$$
In particular this holds whenever, for some ordering and cube root $\zeta$,
$$
 \|VU-\zeta UV\|\le1/100 .
$$
The criterion concerns an optimizing triple in (2). It does not assume that arbitrary input labels are optimizers. The weighted formulation does not even require control on vectors in the kernel of $\Delta_k$.

**Proof.** Let $F=\sum_a W_a B_a^*$. Complementary slackness for $p$ gives $(\operatorname{diag}(H_a)-E)C=0$ since the two positive matrices have zero trace pairing. Factoring $C$ gives $\sum_{b\ne a} E_{ab} W_b^*=H_a W_a^*$, since the range of a finite matrix times its adjoint is its range. Consequently
$$
 \|F\|_{\rm HS}^2=p+q,\qquad
 B_a^* F^*=(p+q)\Delta_a W_a^* . \tag{4}
$$
We can left multiply all $W_a$ by $W_i^*$ first, so the list in the chosen order is $I,U,V$.

For any triple $W'_a$ that is a common isometric compression of a triple $I,U',V'$ with $V'U'=\zeta U'V'$, one has
$$
 \left\|\sum_a W'_a B_a^*\right\|_{\rm HS}\le c\sqrt{q+t},\qquad
 c=2\sqrt3\sin(\pi/9)<237/200 . \tag{5}
$$
Indeed use the whitened coefficients from Section 2 and the [exact commutation-phase estimate](../TernaryCube/Three.md), Sections 4 and 6, on the conjugate labels. Compression preserves that upper bound. Applying the vectorization argument with $\sigma=S/(t+q)$ proves (5), since the squared output is $\|\sum_a W'_a B_a^*\|_{\rm HS}^2/(q+t)$ also for compressed labels. Reordering the coefficients preserves the regular denominator by the [permutation argument](Quaternion.md), Section 1.

Use a cycle of length 33 and the backward shift $U'$ on its first factor. Let $V'$ act at index $l$ by $\zeta^{-l}V$. Thus $V'U'=\zeta U'V'$. Compress by the isometry
$$
 \xi\longmapsto\sum_{l=-14}^{14} w_l e_l\otimes U^l \xi .
$$
Here $\sum_l w_l^2=1$ by the roots of unity sum. The resulting list is
$$
 W'_i=I,\qquad W'_j=\cos(\pi/30)U,\qquad W'_k=\sum_l w_l^2 V_l,
$$
by the cosine addition formula with zero boundary values at $\pm15$. Using (4), and $\operatorname{Re}(V^*V_l)=I-(V_l-V)^*(V_l-V)/2$, we have
$$
 \operatorname{Re}\operatorname{Tr}\left(F^*\sum_a W'_a B_a^*\right)
 =(p+q)(1-e_{ijk}).
$$
Hence by (5) and Cauchy-Schwarz the square root of the quotient is at most $c/(1-e_{ijk})$ when $e_{ijk}<1$. The claimed threshold follows from $(237/200)(238/237)=119/100$.

Finally, the norm defect $\delta=\|VU-\zeta UV\|$ is preserved under cyclic reordering. Indeed the new pair is $U^*V,U^*$ and multiplying its defect on the left by $U^2$ and on the right by $U$ gives the old defect. For each ordering $\|V_l-V\|\le |l|\delta$ by telescoping. Also $\sum l^2w_l^2\le98$, since $l^2\le14|l|$ and the mean absolute index is at most seven by pairing positive indices $l,15-l$ and using the mass $1/15$ at zero. Averaging the three cyclic errors therefore gives at most
$$
 \tfrac13\big(1-\cos(\pi/30)+49\delta^2\big)
 \le\tfrac13(1/180+49/10000)<1/238
$$
when $\delta\le1/100$. This proves the last assertion. $\square$
