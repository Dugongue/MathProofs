# A finite tensor obstruction in an operator formulation of graph capacity

This note tests a possible source of upper bounds for [ProofAtlas 275](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). Consider [Alexander Meiburg, *Bounding the Graph Capacity with Quantum Mechanics and Finite Automata*, v1, Sections 6.2–6.5 and Appendix C](https://arxiv.org/pdf/2403.10985v1#page=11). We analyze equations (11)–(18) with the projection interpretation of Section 6.4. The direction of the invariance equations matters.

**Result.** For finite tensor factors the supremum of the real right eigenvalue objective is exactly the independence number. This applies both with the cross product inequality printed before (11) and with ordinary individual contractions in its place. In the latter variant, arbitrary-dimensional commuting operators can give a strictly larger value even on a complete graph. The two readings of that inequality should be distinguished.

## 1. Assumptions

Let $G$ be a simple graph on $q\ge1$ symbols. Write $A_i=U_{i,0}$, $B_i=U_{0,i}$ and $T_{ij}=A_i B_j$. The two families commute across sides and a self-adjoint involution swaps them. Let $D,F$ be orthogonal projections with $D\le F$. We impose

$$
 D T_{ii} D T_{ii}^* D=T_{ii}D T_{ii}^*,\qquad
 F T_{ij} F T_{ij}^* F=T_{ij}F T_{ij}^*
$$

for all $i$ in the first equation and all equal or adjacent $i,j$ in the second. On ordered adjacent pairs also impose

$$
 F T_{ij} D T_{ij}^* F=0.
$$

We take the supremum of achievable nonnegative real right eigenvalues of $M=D(\sum_i T_{ii})D$. Equivalently a positive eigenvalue $\lambda$ with unit vector $v$ can be witnessed by $P=\lambda vv^*$ satisfying $MP=P^2$. We explicitly impose projection identities for $D,F$ as used in Section 6.4. The result makes no claim for a relaxation with arbitrary Hermitian matrices in their place.

For the finite tensor version the space is $\mathcal H_L\otimes\mathcal H_R$ with $A_i=a_i\otimes I$, $B_i=I\otimes b_i$. The only norm hypothesis needed below is $\|T_{ii}\|\le1$. Ordinary contractions imply it. So does the printed inequality $0\preceq A_i B_i^*\preceq I$ in the tensor version, because both product norms are $\|a_i\|\,\|b_i\|$.

Compress the first equality on both sides by $I-D$. The resulting zero product $XX^*=0$ gives $(I-D)T_{ii}D=0$. Likewise $(I-F)T_{ij}F=0$ on confusable pairs. Thus $T_{ij}D$ already lands in the range of $F$ on these pairs. The vanishing equation now gives

$$
 T_{ij}D=0 \qquad(i\sim j).
$$

In particular, two adjacent symbols cannot both act nontrivially on the two sides of a diagonal product vector in the manner required to branch into different paired states.

## 2. Finite tensor value

Put $\alpha=\alpha(G)$. Identify $d$ in the range of $D$ with its coefficient matrix. Every child $T_{ii}d=a_i d b_i^{\mathsf T}$ remains in that range and has matrix rank at most the parent's rank $r$. If a nonzero child retains rank $r$, then $a_i$ is injective on the image of $d$. For every neighbor $j$ the equality $a_i d b_j^{\mathsf T}=0$ forces $d b_j^{\mathsf T}=0$ and hence $T_{jj}d=0$. The symbols retaining positive rank therefore form an independent set.

On any nonzero branch from $d$ the rank can drop at most $r-1$ times. There are at most $q$ choices at a drop and at most $\alpha$ otherwise. Each term has norm at most $\|d\|$, so

$$
 \|M^n d\|\le \|d\|\sum_{k=0}^{\min(n,r-1)}\binom nk q^k\alpha^{n-k}.
$$

A positive right eigenvalue has its eigenvectors in the range of $D$. Taking $n$th roots bounds it by $\alpha$. Equality is possible with scalar factors, $D=F=1$, identity swap and $a_i=b_i$ the indicator of a maximum independent set.

For $C_5$ this value is two, yet $(i,2i\bmod 5)$ gives a five-word code of length two. Hence the finite tensor formulation under these hypotheses cannot represent Shannon capacity. This discrepancy occurs before taking any limit of polynomial optimization relaxations.

## 3. Dimension and the contraction convention

For this section only, use individual contractions in place of the cross product positivity condition. Assume the two sides commute also with each other's adjoints. For $K_q$ the commuting supremum is $\sqrt q$, even when one requires a spatial tensor product with infinite factors.

First, if $A_iB_j d=0$ for all $i\ne j$, then

$$
 \sum_i\|A_iB_i d\|^2\le\|d\|^2.
$$

Induct on the number of indices. For a chosen $i$ let $Q$ project onto $(\ker B_i)^\perp$. Every $A_j$ commutes with $Q$ by spectral calculus. For $j\ne i$, $A_jd\in\ker B_i$, hence $A_jQd=0$. Replacing $d$ by $(I-Q)d$ therefore leaves every product $A_j B_k d$ with $j\ne i$ unchanged. Apply induction to the remaining indices and bound the $i$th term by $\|Qd\|^2$. This proves the inequality. Cauchy–Schwarz now bounds $\|M\|$ by $\sqrt q$.

For the lower bound each factor has orthonormal basis the finite strings over $q$ symbols, including the empty string. On its own factor each operator deletes its specified first symbol and gives zero on a mismatch or the empty string. Use the flip for the swap and $D=F$ the projection onto the closed span of $|w,w\rangle$. Equal deletions preserve this subspace and unequal deletions annihilate it, verifying all projection equations. For $0<\lambda<\sqrt q$ the nonzero vector

$$
 v_\lambda=\sum_w(\lambda/q)^{|w|}|w,w\rangle
$$

has squared norm $\sum_{\ell\ge0}(\lambda^2/q)^\ell<\infty$ and satisfies $Mv_\lambda=\lambda v_\lambda$. The eigenvalue witnesses $P$ of Section 1 also apply if a largest eigenvalue does not exist for a particular $M$.

Thus the finite tensor and unrestricted commuting values differ for $q>1$ under the individual contraction convention. Under that convention allowing infinite spatial factors already produces the excess over $\Theta(K_q)=1$. There is no spatial-versus-commuting separation on this example if infinite spatial factors are included. The deletion example does **not** satisfy cross product positivity, so it makes no assertion about the commuting supremum with that extra condition.

Even replacing forward invariance of $F$ by $F T_{ij}(I-F)=0$ alone would leave this example available. Keep $D$ and take $F$ to project onto all equal-length pairs. Simultaneous successful deletions preserve the length difference. Further changes would be needed to obtain a uniform capacity bound by this route.
