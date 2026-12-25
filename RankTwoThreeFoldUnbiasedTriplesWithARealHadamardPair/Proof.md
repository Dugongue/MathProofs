# Rank-two three-fold unbiased triples with a real Hadamard pair: proofs

## 1. Definitions

A **projective triple with four outcomes** on $\mathbb C^D$ consists of three projection-valued measures $(P_{a|x})_{a=0}^3$, $x=1,2,3$: orthogonal projections with $\sum_aP_{a|x}=I$. Following Designolle and Farkas, the triple is **three-fold unbiased** (a 3-UM) if for all outcomes and all distinct settings $i,j,k$, writing $X_i=P_{s_i|i}$,
$$X_iX_jX_i=\tfrac14X_i,\qquad X_i(X_jX_k+X_kX_j)X_i=\tfrac18X_i. \tag{1.1}$$
Taking traces in the first relation gives $\operatorname{tr}X_i=\operatorname{tr}X_j$, so all projections have a common rank $m$ and $D=4m$. We study **rank two**: $D=8$, all $P_{a|x}$ of rank $2$.

Two triples are **equivalent** if one is obtained from the other by a unitary conjugation, permutations of the outcomes within each setting, and a permutation of the settings.

**Quaternions.** We identify the quaternions $\mathbb H$ with the real span of $I,\ \mathbf i=i\sigma_z,\ \mathbf j=i\sigma_y,\ \mathbf k=i\sigma_x$ in $M_2(\mathbb C)$; one checks $\mathbf i^2=\mathbf j^2=\mathbf k^2=-1$ and $\mathbf i\mathbf j=\mathbf k$, $\mathbf j\mathbf k=\mathbf i$, $\mathbf k\mathbf i=\mathbf j$. Under this identification the conjugate transpose is quaternion conjugation $q\mapsto\bar q$, $\operatorname{tr}q=2\operatorname{Re}q$, the unit quaternions are $SU(2)$, and $\mathbb C=\mathbb R+\mathbb R\mathbf i\subset\mathbb H$ consists of the matrices $\operatorname{diag}(\lambda,\bar\lambda)$. For $c\in\mathbb C$ we have $\mathbf jc=\bar c\,\mathbf j$ and $\mathbf kc=\bar c\,\mathbf k$. We write $\langle p,q\rangle=\operatorname{Re}(p\bar q)$ for the Euclidean inner product on $\mathbb H=\mathbb R^4$. For pure quaternions $p,q$: $pq+qp=-2\langle p,q\rangle$ and $\operatorname{Re}(pq)=-\langle p,q\rangle$.

Put $f=(f_0,f_1,f_2,f_3)=(1,\mathbf i,\mathbf j,\mathbf k)$, and identify $\{0,1,2,3\}$ with $\mathbb Z_2^2$ by $1=(1,0)$, $2=(0,1)$, $3=(1,1)$; then $f_ef_s=\pm f_{e+s}$. Let $h$ be the $4\times4$ Sylvester matrix $h_{eb}=(-1)^{\langle e,b\rangle}$:
$$h=\begin{pmatrix}1&1&1&1\\1&-1&1&-1\\1&1&-1&-1\\1&-1&-1&1\end{pmatrix},\qquad hh^{\mathsf T}=4I .$$

## 2. Normal form

**Lemma 2.1.** Every rank-two triple is unitarily equivalent to one of the form
$$P_{a|1}=V_a=|a\rangle\langle a|\otimes I_2,\qquad P_{b|2}=U_b=W_bW_b^*,\qquad P_{d|3}=T_d=Z_dZ_d^*$$
on $\mathbb C^4\otimes\mathbb C^2$, with isometries $W_b=\tfrac12\sum_e|e\rangle\otimes H_{eb}$ and $Z_d=\tfrac12\sum_e|e\rangle\otimes K_{ed}$, provided settings $1$ and $2$, and settings $1$ and $3$, satisfy the first relation of (1.1). In that case all blocks $H_{eb},K_{ed}$ are $2\times 2$ unitaries.

*Proof.* Diagonalise setting $1$. Choose isometries $W_b:\mathbb C^2\to\mathbb C^8$ with range $\operatorname{ran}U_b$, and define $H_{eb}=2(\langle e|\otimes I)W_b$. Then $V_eU_bV_e=\tfrac14V_e$ reads $\tfrac14H_{eb}H_{eb}^*=\tfrac14 I$, so $H_{eb}$ is unitary. The same for setting $3$. ∎

Put $B_{bd}=\tfrac12\sum_eH_{eb}^*K_{ed}$, so that $W_b^*Z_d=\tfrac12B_{bd}$, and $J_{abd}=H_{ab}B_{bd}K_{ad}^*$.

**Gauge.** Replacing $W_b$ by $W_bX_b$ and $Z_d$ by $Z_dY_d$ ($X_b,Y_d\in U(2)$) does not change the projections; conjugating by $\sum_e|e\rangle\langle e|\otimes R_e^*$ ($R_e\in U(2)$) fixes every $V_a$. Together these act by $H_{eb}\mapsto R_e^*H_{eb}X_b$, $K_{ed}\mapsto R_e^*K_{ed}Y_d$. Relabelling outcomes of setting $1$ permutes the rows of $H$ and $K$ simultaneously; relabelling setting $2$ (resp. $3$) permutes the columns of $H$ (resp. $K$).

**Proposition 2.2.** A triple in the form of Lemma 2.1 (blocks unitary) is a 3-UM if and only if

- (C1) $\sum_eH_{eb}^*H_{eb'}=4\delta_{bb'}I$ and $\sum_eK_{ed}^*K_{ed'}=4\delta_{dd'}I$;
- (C3) every $B_{bd}$ is unitary;
- (C4) $J_{abd}+J_{abd}^*=I$ for all $a,b,d$.

*Proof.* (C1) says $W_b^*W_{b'}=\delta_{bb'}I$, i.e. the $U_b$ are orthogonal rank-$2$ projections, which then sum to $I$ by dimension; the same for $T_d$. The first relation of (1.1) for settings $(1,2)$ and $(1,3)$ in either order is the unitarity of the blocks. For settings $(2,3)$: $U_bT_dU_b=W_b(W_b^*Z_dZ_d^*W_b)W_b^*=\tfrac14W_bB_{bd}B_{bd}^*W_b^*$, so $U_bT_dU_b=\frac14U_b$ iff $B_{bd}B_{bd}^*=I$; the other order gives $B_{bd}^*B_{bd}=I$, the same condition. This is (C3).

For the second relation with pivot $X_i=V_a$:
$$(\langle a|\otimes I)\,U_bT_d\,(|a\rangle\otimes I)=\tfrac12H_{ab}\cdot\tfrac12B_{bd}\cdot\tfrac12K_{ad}^*=\tfrac18J_{abd},$$
and the term $T_dU_b$ gives $\frac18J_{abd}^*$; so the relation is (C4). With pivot $U_b$ the same computation gives the condition $J'+J'^*=I$ for $J'=H_{ab}^*K_{ad}B_{bd}^*=H_{ab}^*J_{abd}^*H_{ab}$, and with pivot $T_d$ it gives $J''+J''^*=I$ for $J''=K_{ad}^*H_{ab}B_{bd}=K_{ad}^*J_{abd}K_{ad}$. These are unitary conjugates of $J_{abd}^*$ and $J_{abd}$, so all three pivots give the same condition (C4). ∎

## 3. The quaternionic reduction

**Proposition 3.1.** Let a rank-two 3-UM be in the form of Lemma 2.1. Each $J_{abd}$ is unitary with eigenvalues in $\{\omega,\bar\omega\}$, $\omega=e^{i\pi/3}$. If no $J_{abd}$ is scalar, then after a gauge every block $H_{eb},K_{ed}$ lies in $SU(2)$, i.e. is a unit quaternion.

*Proof.* $J$ is a product of unitaries, hence normal, and $J+J^*=I$ forces every eigenvalue $\lambda$ to satisfy $|\lambda|=1$, $\operatorname{Re}\lambda=\frac12$. If $J$ is not scalar its eigenvalues are $\omega,\bar\omega$ and $\det J=1$. Use the gauge to make $H_{0b}=I$ (choose $X_b=H_{0b}^*$), then $H_{e0}=I$ (choose $R_e=H_{e0}$ for $e\ge1$, $R_0=I$), and $K_{0d}=I$ (choose $Y_d=K_{0d}^*$). Then $J_{0bd}=B_{bd}$ gives $\det B_{bd}=1$; $J_{a0d}=B_{0d}K_{ad}^*$ gives $\det K_{ad}=1$; and finally $\det H_{ab}=\det J_{abd}\,\det K_{ad}/\det B_{bd}=1$. ∎

## 4. Triples containing a real Hadamard pair

**Definition.** Settings $x\ne y$ form a **real Hadamard pair** if
$$16\,P_{a|x}P_{b|y}P_{a'|x}P_{b'|y}P_{a|x}\in\{P_{a|x},-P_{a|x}\}\quad\text{for all }a,a',b,b'.$$
This is invariant under equivalence.

**Lemma 4.1.** In the form of Lemma 2.1, $16\,V_aU_bV_{a'}U_{b'}V_a=|a\rangle\langle a|\otimes H_{ab}H_{a'b}^*H_{a'b'}H_{ab'}^*$. Settings $1,2$ form a real Hadamard pair iff, after a gauge, every $H_{eb}\in\{\pm I\}$; and then, after a further gauge and relabelling of outcomes, $H_{eb}=h_{eb}I$.

*Proof.* The formula follows from $(\langle a|\otimes I)W_b=\frac12H_{ab}$. If all four-fold products are $\pm I$, gauge to $H_{0b}=H_{e0}=I$ as in Proposition 3.1; the product for $(a,a',b,b')=(e,0,0,b)$ is $H_{eb}^*$, so $H_{eb}=\pm I$. The converse is clear. Now $H=(\epsilon_{eb}I)$ with $(\epsilon_{eb})$ a real $\pm1$ matrix whose columns are orthogonal by (C1), i.e. a $4\times4$ Hadamard matrix. Negating a row ($R_e=-I$) or a column ($X_b=-I$) we may make the first row and column all $+1$. Each other row is orthogonal to the first, so it has exactly one $+1$ among its last three entries, and it is determined by the position of that entry. Two of these rows with the same position would be equal, not orthogonal; so the three positions are distinct, and after permuting rows (relabelling setting $1$) the matrix is $h$. ∎

**Definition (the family $\mathcal F_3$).** For a unit quaternion $r$ let $p_d=f_dr$, an orthonormal basis of $\mathbb H$, and let $\mathcal F_3(r)$ be the triple given by
$$H_{eb}=h_{eb},\qquad K_{ed}=p_df_e=f_d\,r\,f_e .$$
Changing $r$ to $-r$ changes $K$ by the gauge $Y_d=-I$, so $\mathcal F_3(r)$ depends only on the rotation $R\in SO(3)$, $R(x)=\bar rxr$ of the pure quaternions.

**Proposition 4.2.** Every $\mathcal F_3(r)$ is a rank-two 3-UM.

*Proof.* (C1) for $H$ is $hh^{\mathsf T}=4I$. For $K$: $\sum_e\bar f_e\,\bar p_dp_{d'}\,f_e=4\operatorname{Re}(\bar p_dp_{d'})=4\delta_{dd'}$, using the identity $\sum_e\bar f_e\,x\,f_e=4\operatorname{Re}x$ (check it on $x=1,\mathbf i,\mathbf j,\mathbf k$: for $x=\mathbf i$ the four terms are $\mathbf i,\mathbf i,-\mathbf i,-\mathbf i$).

For (C4): with $H=h$ real, $J_{abd}=\frac12h_{ab}\sum_eh_{eb}K_{ed}\bar K_{ad}$ and
$$\operatorname{Re}J_{abd}=\tfrac12\Big(1+h_{ab}\sum_{e\ne a}h_{eb}\operatorname{Re}(K_{ed}\bar K_{ad})\Big).$$
For $e\ne a$, $K_{ed}\bar K_{ad}=p_d(f_e\bar f_a)\bar p_d$ is the conjugate by $p_d$ of the pure unit $f_e\bar f_a=\pm f_{e+a}$, hence pure. So $\operatorname{Re}J=\frac12$, which is (C4).

For (C3): $B_{bd}\bar B_{bd}=\frac14\sum_{e,e'}h_{eb}h_{e'b}K_{ed}\bar K_{e'd}=1+\frac14\sum_{e\ne e'}h_{eb}h_{e'b}K_{ed}\bar K_{e'd}$, and the last sum vanishes because the terms $(e,e')$ and $(e',e)$ are conjugate pure quaternions, so they cancel. Hence $B_{bd}$ is a unit quaternion. Proposition 2.2 applies. ∎

**Theorem 4.3.** A rank-two 3-UM in which two settings form a real Hadamard pair is equivalent to $\mathcal F_3(r)$ for some unit quaternion $r$.

*Proof.* Permute settings so that settings $1,2$ form the real pair, and use Lemma 4.1 to reach $H_{eb}=h_{eb}I$. The only remaining gauge preserving this is $R_e=X_b=g$ for all $e,b$ (and arbitrary $Y_d$), acting by $K_{ed}\mapsto g^*K_{ed}Y_d$.

*Step 1.* As in the proof of Proposition 4.2, with $H=h$ condition (C4) reads $\sum_eh_{eb}\Xi_e=h_{ab}I$ for all $b$, where $\Xi_e=\frac12(K_{ed}K_{ad}^*+K_{ad}K_{ed}^*)$ (for fixed $a,d$). Since $h$ is invertible with $h^{-1}=\frac14h^{\mathsf T}$, this gives $\Xi_e=\frac14\sum_bh_{eb}h_{ab}I=\delta_{ea}I$. So **$K_{ed}K_{ad}^*$ is skew-Hermitian for all $e\ne a$ and all $d$.**

*Step 2.* Fix $d$ and put $M_e=K_{ed}K_{0d}^*$ for $e=1,2,3$. Each $M_e$ is a skew-Hermitian unitary, so $M_e^2=-I$; write $M_e=iA_e$ with $A_e$ Hermitian and $A_e^2=I$. For $e\ne e'$ in $\{1,2,3\}$, $M_eM_{e'}^*=K_{ed}K_{e'd}^*$ is skew-Hermitian, so $M_eM_{e'}=-M_eM_{e'}^*$ is skew-Hermitian, i.e. $M_eM_{e'}+M_{e'}M_e=0$. A central $M_e=\pm iI$ cannot anticommute with an invertible matrix, so $A_e\ne\pm I$, $\operatorname{tr}A_e=0$, $\det M_e=-\det A_e=1$: each $M_e$ is a pure unit quaternion. Anticommuting pure quaternions are orthogonal, so $(M_1,M_2,M_3)$ is an orthonormal frame of the pure quaternions, and $M_3=\pm M_1M_2$. Since $SU(2)\to SO(3)$ is onto, there is a unit quaternion $g_d$ with $M_1=g_d\mathbf i\bar g_d$, $M_2=g_d\mathbf j\bar g_d$, hence $M_3=s_d\,g_d\mathbf k\bar g_d$ with $s_d=\pm1$. Thus
$$K_{ed}=g_d\,f^{(s_d)}_e\,\bar g_d\,K_{0d},\qquad f^{(\pm)}=(1,\mathbf i,\mathbf j,\pm\mathbf k).$$
Using the gauge $Y_d=K_{0d}^*g_d$ we get $K_{ed}=g_d\,f^{(s_d)}_e$. All blocks are now unit quaternions.

*Step 3.* Apply (C1) to $K$ for $d\ne d'$, with $\rho=\bar g_dg_{d'}$, a unit quaternion. If $s_d=s_{d'}$, the identity of Proposition 4.2 gives $0=\sum_e\overline{f_e^{(s)}}\rho f_e^{(s)}=4\operatorname{Re}\rho$. If $s_d\ne s_{d'}$, the sum is $\sum_{e\le2}\bar f_e\rho f_e-\bar{\mathbf k}\rho\mathbf k=4\operatorname{Re}\rho-2\bar{\mathbf k}\rho\mathbf k$; if this vanished then $\bar{\mathbf k}\rho\mathbf k=2\operatorname{Re}\rho$ would be real, so $\rho$ would be real and equal to $2\rho$, i.e. $\rho=0$, which is impossible. Hence all $s_d$ are equal, and $(g_0,\dots,g_3)$ is an orthonormal basis of $\mathbb H$.

*Step 4.* If all $s_d=-1$, relabel outcomes $1\leftrightarrow2$ of setting $1$. This is the linear map of $\mathbb Z_2^2$ swapping coordinates, so relabelling setting $2$ by the same swap restores $H=h$. The new $K$ has rows $g_d(1,\mathbf j,\mathbf i,-\mathbf k)$. The map $\mathbf i\mapsto\mathbf j$, $\mathbf j\mapsto\mathbf i$, $\mathbf k\mapsto-\mathbf k$ is a rotation of the pure quaternions, hence equal to $x\mapsto cx\bar c$ for a unit quaternion $c$; so $K_{ed}=g_dcf_e\bar c$, and the gauge $Y_d=c$ gives $K_{ed}=(g_dc)f_e$ with $(g_dc)_d$ still orthonormal. So we may assume $K_{ed}=g_df_e$ with $(g_d)$ an orthonormal basis.

*Step 5.* Left-multiplying all $g_d$ by a common unit quaternion is the gauge $R_e=X_b$ constant (with $Y_d=I$), and changing the sign of one $g_d$ is the gauge $Y_d=-I$. Left-multiply by $\bar g_0$: the basis becomes $(1,g_1',g_2',g_3')$ with $(g'_1,g'_2,g'_3)$ an orthonormal frame of pure quaternions; after changing the sign of $g'_3$ if necessary, $g_1'g_2'=g_3'$. Then there is a unit $r$ with $g'_e=\bar rf_er$ for $e=1,2,3$, so the basis is $\bar r\,(f_dr)_d$; one more left multiplication by $r$ gives $K_{ed}=f_drf_e$. ∎

## 5. Invariants and the dimension of the family

For settings $x\ne y$ put
$$c_{xy}(a,b,e,f)=8\operatorname{tr}\big(P_{a|x}P_{b|y}P_{e|x}P_{f|y}\big),$$
and let $\mathcal M_{xy}$ be the multiset of these $256$ numbers. By cyclicity of the trace $\mathcal M_{xy}=\mathcal M_{yx}$, and the unordered collection $\{\mathcal M_{12},\mathcal M_{13},\mathcal M_{23}\}$ is an invariant of the equivalence class. When all blocks are quaternions, the computation of Lemma 4.1 gives $c_{13}(a,b,e,f)=\operatorname{Re}\big(K_{ab}\bar K_{eb}K_{ef}\bar K_{af}\big)$.

**Proposition 5.1.** For $\mathcal F_3(r)$ with rotation $R$ and matrix $(R_{ts})_{s,t\in\{1,2,3\}}$ in the basis $(\mathbf i,\mathbf j,\mathbf k)$, $c_{13}(a,b,e,f)=1$ if $a=e$ or $b=f$, and otherwise $c_{13}(a,b,e,f)=2R_{ts}^2-1$ with $t=a+e$, $s=b+f$ in $\mathbb Z_2^2$.

*Proof.* With $K_{ab}=p_bf_a$, cyclic invariance of $\operatorname{Re}$ gives $c_{13}=\operatorname{Re}(wu\bar w\bar u)$ with $w=\bar p_fp_b=\bar r\,\bar f_ff_b\,r=\pm R(f_s)$ and $u=f_a\bar f_e=\pm f_t$. If $s=0$ or $t=0$ the value is $1$. Otherwise $w,u$ are pure units, $\bar w=-w$, $\bar u=-u$, and $\operatorname{Re}\big((wu)^2\big)=2(\operatorname{Re}wu)^2-1=2\langle w,u\rangle^2-1=2R_{ts}^2-1$. ∎

**Corollary 5.2.** Each equivalence class contains $\mathcal F_3(r)$ for only finitely many rotations $R$. In particular the classes of the family $\mathcal F_3$ form a three-parameter family: uncountably many pairwise inequivalent rank-two 3-UMs.

*Proof.* In $\mathcal M_{13}$ each pair $(t,s)$ with $t,s\ne0$ is realised by exactly $16$ quadruples, and $7\cdot16$ quadruples have $t=0$ or $s=0$. So $\mathcal M_{13}$ determines the multiset of the nine numbers $R_{ts}^2$. A class determines $\mathcal M_{13}$ up to three choices, and a multiset of nine squared entries is realised by at most $9!\cdot2^9$ matrices. ∎

## 6. A second family, without real pairs

For $\alpha,\beta\in\mathbb R$ let $u=e^{i\alpha}=\cos\alpha+\mathbf i\sin\alpha$ and $z=e^{i\beta}$ in $\mathbb C\subset\mathbb H$, and let $\mathcal F_2(\alpha,\beta)$ be given by (rows $e$, columns $b$ resp. $d$)
$$H=\begin{pmatrix}1&1&1&1\\1&-1&u&-u\\1&1&-1&-1\\1&-1&-u&u\end{pmatrix},\qquad K=\begin{pmatrix}1&1&1&1\\ \mathbf j&z\mathbf j&-\mathbf j&-z\mathbf j\\ \mathbf i&-\mathbf i&\mathbf i&-\mathbf i\\ \mathbf k&-z\mathbf k&-\mathbf k&z\mathbf k\end{pmatrix}.$$
Write $K_{ed}=c_{ed}\,g_e$ with $g=(1,\mathbf j,\mathbf i,\mathbf k)$ and complex coefficients $c$ with rows $(1,1,1,1)$, $(1,z,-1,-z)$, $(1,-1,1,-1)$, $(1,-z,-1,z)$; note $c_{3d}=\epsilon_dc_{1d}$ with $\epsilon=(1,-1,1,-1)$. Write $H_{eb}=h_{eb}\varphi_{eb}$ with $\varphi_{eb}=u$ if $e\in\{1,3\}$ and $b\in\{2,3\}$, and $\varphi_{eb}=1$ otherwise.

**Proposition 6.1.** Every $\mathcal F_2(\alpha,\beta)$ is a rank-two 3-UM.

*Proof.* (C1) for $H$: $\sum_e\bar H_{eb}H_{eb'}=\sum_eh_{eb}h_{eb'}\bar\varphi_{eb}\varphi_{eb'}$. If $b,b'$ lie in the same half $\{0,1\}$ or $\{2,3\}$, all $\bar\varphi\varphi=1$ and the sum is $4\delta_{bb'}$. If $b\in\{0,1\}$, $b'\in\{2,3\}$, the sum is $(h_{0b}h_{0b'}+h_{2b}h_{2b'})+u(h_{1b}h_{1b'}+h_{3b}h_{3b'})$; here $h_{2b}h_{2b'}=-1$, and since row $3$ of $h$ is the entrywise product of rows $1$ and $2$, $h_{3b}h_{3b'}=-h_{1b}h_{1b'}$; both brackets vanish.

(C1) for $K$: since $\bar g_ewg_e=w$ for $g_e\in\{1,\mathbf i\}$ and $=\bar w$ for $g_e\in\{\mathbf j,\mathbf k\}$ ($w\in\mathbb C$), we get $\sum_e\bar K_{ed}K_{ed'}=w_0+w_2+\bar w_1+\bar w_3$ with $w_e=\bar c_{ed}c_{ed'}$. For $d=d'$ this is $4$. For $d\ne d'$ it equals $(1+\epsilon_d\epsilon_{d'})\big(1+\overline{\bar c_{1d}c_{1d'}}\big)$, which vanishes: if $d\not\equiv d'\pmod2$ the first factor is $0$, and for $\{d,d'\}=\{0,2\}$ or $\{1,3\}$ one has $\bar c_{1d}c_{1d'}=-1$.

*Key observation.* Let $e\ne a$ and put $\eta=H_{ab}\bar H_{eb}\in\mathbb C$, $Q=K_{ed}\bar K_{ad}=c_{ed}\,(g_e\bar g_a)\,\bar c_{ad}$. Then $\operatorname{Re}(\eta Q)=0$. Indeed $g_e\bar g_a$ is $\pm\mathbf i$ when $\{e,a\}=\{0,2\}$ or $\{1,3\}$, and is $\pm\mathbf j$ or $\pm\mathbf k$ otherwise. In the second case $Q\in\mathbb C\mathbf j+\mathbb C\mathbf k$ (using $\mathbf j\bar c=c\mathbf j$, $\mathbf k\bar c=c\mathbf k$), so $\eta Q$ has real part $0$. In the first case $Q=\pm c_{ed}\bar c_{ad}\,\mathbf i$ and both $\eta$ and $c_{ed}\bar c_{ad}$ are real: rows $0,2$ of $H$ and $c$ are real, $\varphi_{1b}=\varphi_{3b}$, and $c_{3d}=\epsilon_dc_{1d}$. So $\eta Q\in\mathbb R\mathbf i$.

(C4): $\operatorname{Re}J_{abd}=\frac12\sum_e\operatorname{Re}(H_{ab}\bar H_{eb}K_{ed}\bar K_{ad})=\frac12\big(1+\sum_{e\ne a}\operatorname{Re}(\eta Q)\big)=\frac12$, which for a quaternion is $J+J^*=I$.

(C3): $B_{bd}\bar B_{bd}=\frac14\sum_{e,e'}\bar H_{eb}K_{ed}\bar K_{e'd}H_{e'b}=1+\frac14\sum_{e\ne e'}X_{ee'}$ with $X_{e'e}=\bar X_{ee'}$, so the sum is $\frac12\sum_{e<e'}\operatorname{Re}X_{ee'}$, and $\operatorname{Re}X_{ee'}=\operatorname{Re}(H_{e'b}\bar H_{eb}K_{ed}\bar K_{e'd})=0$ by the key observation (with $a=e'$). So $B_{bd}$ is a unit quaternion. Proposition 2.2 applies. ∎

**Proposition 6.2.** If $\alpha\notin\pi\mathbb Z$ and $\beta\notin\pi\mathbb Z$, no two settings of $\mathcal F_2(\alpha,\beta)$ form a real Hadamard pair. Consequently $\mathcal F_2(\alpha,\beta)$ is not equivalent to any member of $\mathcal F_3$.

*Proof.* By Lemma 4.1 and its analogues for the other pairs, a pair is real iff all its four-fold products of blocks are $\pm1$; these products are invariant under gauge up to conjugation.

Pair $(1,2)$: $H_{00}\bar H_{10}H_{12}\bar H_{02}=u\ne\pm1$.

Pair $(1,3)$: $K_{00}\bar K_{10}K_{11}\bar K_{01}=-\mathbf jz\mathbf j=\bar z\ne\pm1$.

Pair $(2,3)$: here $16\,U_bT_dU_{b'}T_{d'}U_b=W_b\,(B_{bd}\bar B_{b'd}B_{b'd'}\bar B_{bd'})\,W_b^*$. From the definition, $B_{00}=\frac12(1+\mathbf i+\mathbf j+\mathbf k)$, $B_{10}=\frac12(1+\mathbf i-\mathbf j-\mathbf k)$, $B_{01}=\frac12(1-\mathbf i+z\mathbf j-z\mathbf k)$, $B_{11}=\frac12(1-\mathbf i-z\mathbf j+z\mathbf k)$. One computes $B_{00}\bar B_{10}=\mathbf k$. With $P=1-\mathbf i$ and $Q=-\mathbf j+\mathbf k$ we have $2B_{11}=P+zQ$, $2\bar B_{01}=\bar P+zQ$, $Q\bar P=PQ$, $zQzQ=Q^2=-2$ and $PQ=2\mathbf k$, so $4B_{11}\bar B_{01}=2+2zPQ-2=4z\mathbf k$. Hence $B_{00}\bar B_{10}B_{11}\bar B_{01}=\mathbf kz\mathbf k=-\bar z\ne\pm1$.

The last sentence follows from Theorem 4.3, since every member of $\mathcal F_3$ has the real pair $(1,2)$. ∎
