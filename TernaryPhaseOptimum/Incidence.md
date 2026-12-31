# Measurement visibility as the factorization norm of a partial unitary matrix

Generalized joint measurability for an arbitrary number of finite measurements is equivalent, after a symmetry enlargement, to a matrix completion problem on a fixed point-line incidence graph. The graph depends only on the outcome counts. There is also an equivalent norm problem for a Schur multiplier restricted to matrices supported on this graph. For each fixed edge size the latter norm stabilizes at that same amplification size.

For three ternary measurements the graph has 27 point vertices, 27 line vertices and 81 edges. In the subclass of pairwise mutually unbiased measurements, scalar edge phases force the ordinary qutrit value. Two-dimensional unitary labels already allow strictly greater incompatibility. This distinguishes the two levels without any assumption that the dimension-free extremum is attained.

## 1. The incidence model

Let $n_i\ge2$ be the number of outcomes of setting $i$ for $1\le i\le k$. Let $V=\prod_i\mathbb Z_{n_i}$ and take all coordinate lines $\mathcal L$, each obtained by varying one coordinate and fixing all the others. Use $v\sim L$ for incidence and $L\parallel i$ for direction. Put $N=|V|$, $\zeta_i=\exp(2\pi\mathrm i/n_i)$.

Fix any size $r\ge1$ and unitary matrices $U_{vL}$ on $\mathbb C^r$ at incidences. Define the column $W_L$ by stacking the $U_{vL}$ in the point spaces along the line. Use the following projections on $\bigoplus_{v\in V}\mathbb C^r$:
$$
 P_{i,0}=\bigoplus_{L\parallel i} W_L W_L^*/n_i,\qquad
 P_{i,a}=D_{ae_i}P_{i,0}D_{ae_i}^*,\qquad
 D_g|_v=\prod_i\zeta_i^{g_i v_i} I_r .
$$
Here $e_i$ is the unit coordinate. Each column scaled by $1/\sqrt{n_i}$ is an isometry. The Fourier translates on its line have pairwise orthogonal ranges by the root-of-unity sum, so each setting forms a projective measurement. Denote this family by $P(U)$.

For any measurement family $E$, write $\eta(E)$ for the largest $\eta$ such that positive effects $G_g$ on the joint outcomes sum to the identity and have marginals dominating $\eta E_{i,a}$. The infimum over finite complex dimensions and all POVMs with the given counts is denoted by $\chi$. See [Designolle](https://arxiv.org/abs/2509.10381v4) for the generalized visibility and [the earlier block formulation](../PhysicalTernary/Symmetry.md) for the unrestricted three-setting case.

**Theorem 1.** One has
$$
 \chi=\inf_{r,U}\eta(P(U)).
$$
More precisely, every projective family on dimension $r$ has exactly the same visibility as some incidence family of edge size $r$.

**Proof.** General POVMs admit simultaneous projective dilation. Use the isometry with components $\sqrt{E_{i,a}}$ for each setting into its own coordinate decomposition, padding the ambient spaces to the same dimension and extending the isometries on the same initial copy to unitaries. Compressing a parent of the dilations yields a parent of the original family. This proves it suffices to take projective measurements.

For projective inputs $P$ on dimension $r$, use the orthogonal direct sum of all relabelings $P_{i,a-g_i}$ over $g\in V$. Visibility is unchanged by summing parents and by compression to an original summand. Translation acts regularly on the summands, carrying label $a$ to $a+g_i$ under translation by $g$. Diagonalize this action by Fourier transform. Every character has multiplicity $r$ and the action is $D_g$. A zero-outcome projector of setting $i$ commutes with every $D_g$ for $g_i=0$, hence is block diagonal along lines in direction $i$. On each such line the point diagonal blocks equal $I_r/n_i$ by completeness. Its rank is therefore $r$ by the trace. Writing the projection as an isometry times its adjoint yields precisely the unitary blocks divided by $\sqrt{n_i}$. This proves the claim. $\square$

## 2. Three exact norms for each labeling

Define the partial factorization cost $\gamma(U)$ as the minimum of $\max_v\|V_v\|$ over linear maps $V_v,T_L$ from $\mathbb C^r$ into one common finite-dimensional space, with
$$
 V_v^*T_L=U_{vL}\quad(v\sim L),\qquad \|T_L\|\le1 .
$$
No values are prescribed off the graph. For amplification size $m$ let
$$
 b_m(U)=\max_{\|X\|\le1}\ \big\|[X_{vL}\otimes U_{vL}]_{v,L}\big\|,
$$
where $X$ is any point-by-line matrix of complex $m$-by-$m$ blocks supported on incidences. The output matrix has zero blocks elsewhere. Norms are ordinary operator norms.

**Theorem 2.** For each labeling,
$$
 \eta(P(U))^{-1}=\gamma(U)^2=b_r(U)^2=\sup_{m\ge1}b_m(U)^2 . \tag{1}
$$
Equivalently the unrestricted inverse square-root visibility is the least constant $B$ in the inequality
$$
 \big\|[X_{vL}\otimes U_{vL}]\big\|\le B\|X\|
$$
over all unitary edge labels and all incidence-supported block matrices. For equal edge and amplification sizes alone the least constant is already the same.

**Proof.** Average the parent over translations acting by $D_g$ and simultaneous relabeling. The new parent has effects $D_g H D_g^*/N$ for some $H\ge0$. Normalization means $H_{vv}=I_r$ for every point. Averaging over all labels except setting $i$ gives its zero-outcome marginal $\bigoplus_{L\parallel i}H[L,L]/n_i$. The other marginals follow by covariance. Consequently
$$
 \eta(P(U))^{-1}=\min\{t:H\ge0,\ H_{vv}\le t I_r,\ H[L,L]\ge W_L W_L^*\text{ for all }L\}. \tag{2}
$$
Indeed rescale the parent seed by $1/\eta$ in one direction, and pad the diagonal blocks to $tI_r$ before dividing by $t$ in the other. A large positive scalar matrix gives strict feasibility. The minimum is attained by finite-dimensional compactness on bounded cost intervals.

Write $H_{vw}=V_v^* V_w$. The line inequality means the map $\sum_{v\sim L}V_v h_v\mapsto\sum_{v\sim L}U_{vL}^* h_v$ is well defined and contractive. Extend it by zero on the orthogonal complement and take its adjoint to obtain $T_L$. Conversely the existence of such contractions gives the line inequalities. This proves the first equality in (1). Factoring the multiplier by the block diagonal maps $I_m\otimes V_v^*$ and $I_m\otimes T_L$ on either side of $X\otimes I$ gives $b_m(U)\le\gamma(U)$ for every $m$.

For the reverse inequality use the dual of (2). It maximizes
$$
 \sum_L\operatorname{Tr}(W_L^* A_L W_L),\qquad
 A_L\ge0,\quad \sum_L A_L\le \bigoplus_v\rho_v,\quad
 \rho_v\ge0,\quad\sum_v\operatorname{Tr}\rho_v=1,
$$
where each $A_L$ is supported on its line. These constraints follow by taking multipliers $\rho_v$ for the diagonal bounds and $A_L$ for the line bounds, leaving $H$ positive. Finite-dimensional semidefinite duality applies by strict feasibility. We may replace each $A_L$ by
$$
 A_L^{1/2}\Pi_{\operatorname{ran}(A_L^{1/2}W_L)} A_L^{1/2}.
$$
This decreases it, keeps its objective contribution unchanged and gives rank at most $r$. Thus $A_L=B_LB_L^*$ with a block column of width $r$ supported on $L$. Assemble the columns as $B$. Since $BB^*\le\bigoplus_v\rho_v$, we can write $B=(\bigoplus_v\sqrt{\rho_v})X$ with $X$ contractive and incidence-supported, using the inverse on the support and zero on the kernel.

Now the objective becomes
$$
 \sum_L\left\|\sum_{v\sim L} X_{vL}^*\sqrt{\rho_v}\,U_{vL}\right\|_{\rm HS}^2.
$$
Under the isometry sending a matrix $M$ to $\sum_{ij}M_{ij}e_i\otimes e_j$, this is the squared norm of the adjoint of $[X_{vL}\otimes\overline{U}_{vL}]$ on the unit vector with point components $\sqrt{\rho_v}$. Complex conjugating both factors of the block matrix preserves norm, so this is at most $b_r(U)^2$. This proves (1). $\square$

For background on factorization of Schur multipliers and the distinction between a supported matrix and a restriction to a pattern, see [Davidson and Donsig](https://arxiv.org/abs/math/0506073). Here the input must be supported on the incidences and the factors are free off that pattern. The proof gives the equality directly without invoking a multiplier extension theorem.

## 3. Pairwise unbiased ternary labels

Now put $k=n_1=n_2=n_3=3$, $\omega=\exp(2\pi\mathrm i/3)$. Call a labeling unbiased if different settings of $P(U)$ satisfy all ordered sandwich identities $P_{i,a}P_{j,b}P_{i,a}=P_{i,a}/3$. This is pairwise mutual unbiasedness, with no higher-order condition. Let $h>1$ solve $h^3-h=1/3$.

**Theorem 3.** Every unbiased scalar labeling has
$$
 \eta(P(U))=(1+h)/3 .
$$
There exists an unbiased labeling of size two with
$$
 \eta(P(U))<12/17<(1+h)/3 .
$$
Thus size two is the first size that beats the scalar benchmark in this subclass. Equivalently the squared factorization costs reach strictly higher values there.

**Proof for scalar labels.** Form unitaries
$$
 X_i=\sum_{a=0}^2\omega^{-a} P_{i,a}.
$$
In the point basis $X_i$ advances coordinate $i$ by one, with a scalar phase at each step. In fact the Fourier sum defining its $(v,w)$ entry vanishes unless $v=w+e_i$, and the remaining entry is $U_{vL}\overline{U_{wL}}$ on their common line. Consequently
$$
 X_i X_j=\Phi_{ij} X_j X_i
$$
for a diagonal unitary $\Phi_{ij}$, whose diagonal function we denote by $\phi_{ij}$. Pairwise unbiasedness gives $P_{i,a}X_j P_{i,a}=0$ for $i\ne j$. Summing and expanding the three spectral projections, or averaging conjugation by the three powers of $X_i$, gives
$$
 X_j+X_i X_j X_i^*+X_i^* X_j X_i=0 .
$$
Multiply on the right by $X_j^*$. On each point we obtain
$$
 1+\phi_{ij}(v)+\overline{\phi_{ij}(v+e_i)}=0 .
$$
Two unit scalars summing to $-1$ are the two primitive cube roots. Hence $\phi_{ij}$ takes only these values and is constant along coordinate $i$. Exchanging $i,j$ and using $\Phi_{ji}=\Phi_{ij}^*$ gives constancy along $j$ too.

In three coordinates each phase now depends only on the remaining coordinate. Compare the two ways of reversing $X_1X_2X_3$ by adjacent swaps. Moving diagonal functions past $X_i$ shifts their argument by $-e_i$, giving
$$
 \phi_{12}(v)\phi_{13}(v-e_2)\phi_{23}(v)
 =
 \phi_{23}(v-e_1)\phi_{13}(v)\phi_{12}(v-e_3).
$$
After division, the three ratios depend on separate coordinates and have constant product, so each ratio is constant. A nontrivial cube-root ratio would force all three cube roots to occur, including one. Thus every commutator phase is constant.

In particular $X_1,X_2$ satisfy a scalar Weyl relation. By relabeling we may take the phase $\omega$. Choose an orthonormal basis in the eigenvalue-one space of $X_1$, carrying it by $X_2$ and $X_2^2$ to the other two eigenspaces. Since $X_2^3=I$, the resulting pair is the ordinary clock and shift tensored with an identity. The [orientation splitting theorem](../PhysicalTernary/Unbiased.md) now applies, giving the asserted visibility. Such scalar labels exist, for instance take advancing shifts with phases $\omega^{\sum_{j<i} v_j}$ on the step out of $v$. They have cube identity and pairwise primitive commutation phases, hence unbiased eigenprojections by cyclic permutation of eigenspaces. Their spectral projections are of the incidence form by the character argument in Section 1.

**Proof for size two.** Use the pairwise unbiased triple in [Section 5 of the six-dimensional symmetry reduction](../PhysicalTernary/Symmetry.md), with $w=\omega$. It has visibility below $12/17$. The coordinate unitary with quaternionic entries $(1,\omega,\bar\omega)$ on the diagonal simultaneously advances the first two outcome labels and fixes each outcome in the last setting, by the formulas for the columns. In the complex representation it has all three cube roots as eigenvalues with multiplicity two each.

Write $\mathbb Z_3^3=H\oplus M$ with $H$ generated by $(1,1,0)$ and $M$ generated by $e_1,e_3$. Take the direct sum of the six-dimensional triple over just the nine relabelings $m\in M$, placing $P_{i,a-m_i}$ on summand $m$. Act by $M$ via translations of these summands and by the generator of $H$ through the indicated coordinate unitary on each summand. The actions commute and implement all label shifts. Every character of $H\oplus M$ occurs with multiplicity two since the $M$ action is regular. By the argument of Section 1 this is an edge-size-two incidence family. Pairwise unbiasedness and visibility are preserved by the relabeled direct sum. Finally $(19/17)^3-19/17<1/3$ gives the strict scalar comparison. $\square$

This separation concerns the unbiased subclass. The unrestricted supremum in (1) still ranges over all edge sizes and all labels. Neither (1) nor the size-two example assumes an optimal dimension.

## 4. A trace norm formulation and an attained comparison value

For any pattern above one may eliminate the edge labels altogether. For fixed $r$, maximize
$$
 \sum_{v\sim L}\big\| \rho_v^{1/2} X_{vL}\sigma_L^{1/2}\big\|_1 \tag{3}
$$
over block contractions $X$ of size $r$ supported on the pattern and positive $r$-by-$r$ matrices satisfying
$\sum_v\operatorname{Tr}\rho_v=\sum_L\operatorname{Tr}\sigma_L=1$.
Here $\|\cdot\|_1$ denotes the sum of the singular values. The resulting maximum is exactly $\max_U b_r(U)$.

Indeed pair the amplified matrix with two unit vectors having point and line components represented by matrices $A_v,B_L$ under the vectorization used above. The edge contribution is
$\operatorname{Tr}(A_v^* X_{vL} B_L U_{vL}^{\mathsf T})$.
Maximizing over the independent unitaries gives the sum of the trace norms by polar decomposition, with no cancellation of phases. Polar decompositions of $A_v,B_L$ remove their right unitary factors without changing these norms, leaving square roots as in (3). The converse uses the same operations in reverse.

For equal outcome counts one can require all point traces to be equal and all line traces to be equal in taking the supremum over sizes. Indeed form the direct sum over the finite group of coordinate and label permutations, acting transitively on points and on lines. Divide both families of density blocks by the group order after direct sum. The contraction condition persists, and the sum of the trace norms is unchanged by block additivity.

For three ternary measurements, let $s_*$ be the algebraic number specified in [Root](Root.md). There is an edge-size-two instance attaining $\sqrt{1+s_*}$ in (3). To see this, use a minimizing phase from that theorem in the construction with $H\oplus M$ in Section 3. The simultaneous shift symmetry and its multiplicities hold for every phase, so the associated labeling has $b_2(U)^2=1+s_*$. For clarity this implies a value **at least** $\sqrt{1+s_*}$ in the trace norm optimization after removing the labels. If removal increases the score, scale $X$ down to attain equality.

Thus optimality of the phase family for the dimension-free physical problem is equivalent to the single inequality
$$
 \sum_{v\sim L}\|\rho_v^{1/2} X_{vL}\sigma_L^{1/2}\|_1\le\sqrt{1+s_*}
$$
for arbitrary block sizes on this 81-edge pattern, even with the trace equalizations just proved. This formulation supplies the matching example but leaves the universal upper inequality undecided.
