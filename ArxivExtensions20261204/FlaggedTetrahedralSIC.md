# Exact projective simulability of a flagged tetrahedral SIC

Let \(d\ge2\), \(m=d-2\), and \(\mathbb C^d=Q\oplus F\), where \(Q=\mathbb C^2\) and \(F\) has orthonormal basis \(f_1,\ldots,f_m\). Let \(n_1,\ldots,n_4\) be the tetrahedral unit vectors in \(\mathbb R^3\), with distinct pairwise inner products \(-1/3\). Use the four effects \(\frac14(I_Q+n_i\cdot\sigma)\oplus0_F\) and the \(m\) effects \(f_jf_j^*\). Apply the depolarizing channel \(\Phi_v(X)=vX+(1-v)\operatorname{tr}(X)I_d/d\) to each effect. The measurement is projective-simulable if it is a convex combination of projective measurements on \(\mathbb C^d\) with classical post-processing. Equivalently, it is a convex combination of projective measurements with these outcome labels, allowing zero projections. A stochastic relabeling is a random deterministic relabeling, and coarse graining preserves a projective measurement for each deterministic relabeling.

Set \(a=1/\sqrt3\), \(b=\sqrt{2/3}\), and \(\ell=3-4/\sqrt3\).

**Theorem.** The depolarized measurement is projective-simulable exactly for \(0\le v\le v_d\), where
\[
 v_d =
 \begin{cases}
 1-\dfrac{d}{d+4+(d-2)\sqrt3+2\sqrt{6+2\sqrt3(d-2)}},& 2\le d\le48,\\[6pt]
 \dfrac23+\dfrac{2\ell}{3((1-\ell)d+2\ell)},&d\ge49.
 \end{cases}
\]
The same threshold holds if all flags are merged into one outcome. In particular, both thresholds converge to \(2/3\).

The first branch is the visibility in Appendix E.1, Eq. (48), of Cobucci, Brinster, Khandelwal, Kampermann, Bruß, Wyderka, and Tavakoli. Their explicit projective simulation is for \(3\le d\le14\), with numerical upper bounds. The formula here continues that branch through \(d=48\) with an analytic upper bound and changes branch at \(d=49\). For \(d\ge49\) the exact threshold of the flagged tetrahedron is strictly higher than Eq. (48). This addresses the visibility of this specific measurement. [Source and measurement definition](https://arxiv.org/html/2508.03652v2#A5.SS1)

## 1. Bounds on compressed projective measurements

For a projective measurement \(P\) with the four tetrahedral labels and any number of flag labels, write \(X_i=P_i|_Q\) for compression to the qubit. Define
\[
 k=\sum_{i=1}^4\operatorname{tr}(P_i),\quad
 T=\sum_{i=1}^4\operatorname{tr}(X_i),\quad
 S=\sum_{i=1}^4\operatorname{tr}((n_i\cdot\sigma)X_i).
\]
The integer \(k\) bounds the number \(r\) of active tetrahedral labels. The \(X_i\) are positive and their sum is at most \(I_Q\). At depolarized visibility \(v\), with \(\epsilon=(1-v)/d\), linearity gives
\[
 k=2,\qquad T=2v+4\epsilon=2-2m\epsilon,\qquad S=2v.
 \tag{1}
\]
For a parameter \(\lambda\in[b-a,\ell]\), we bound \(S-\lambda T\) by a function of \(k\).

For any \(r\) active labels, a positive \(2\times2\) matrix \(Y\) dominating every \(n_i\cdot\sigma-\lambda I_Q\) on those labels gives \(S-\lambda T\le\operatorname{tr}Y\). For \(r=0,1,4\), use respectively the bounds \(0,1-\lambda,2(1-\lambda)\). For one label take \(Y=(1-\lambda)(I_Q+n_i\cdot\sigma)/2\). For four labels take \(Y=(1-\lambda)I_Q\). For \(r=2\) or \(3\), let \(u\) be the unit vector along the sum of the active \(n_i\). Their components along \(u\) equal \(a_r=\sqrt{(4-r)/(3r)}\), and the perpendicular components have norm \(b_r=\sqrt{1-a_r^2}\). If \(\lambda\le b_r-a_r\), take \(Y=(b_r-\lambda)I_Q+a_r u\cdot\sigma\). It is positive and every corresponding difference \(Y-(n_i\cdot\sigma-\lambda I_Q)\) has eigenvalues \(0,2b_r\). If \(\lambda\ge b_r-a_r\), take \(Y=y(I_Q+u\cdot\sigma)\) with \(y=(1-\lambda^2)/(2(a_r+\lambda))\). The nonnegative scalar \(y+\lambda\) equals \(\sqrt{(y-a_r)^2+b_r^2}\), so the differences are positive. Thus, abbreviating the displayed bounds by \(F_r\),
\[
 F_0=0,\quad F_1=1-\lambda,\quad F_2=\frac{1-\lambda^2}{a+\lambda},
 \quad F_4=2(1-\lambda),
\qquad
 F_3=\begin{cases}
  2(b_3-\lambda)&\lambda\le b_3-a_3,\\
  (1-\lambda^2)/(a_3+\lambda)&\lambda\ge b_3-a_3 .
 \end{cases}
\]

The line \(F_2+(k-2)(F_2-F_1)\) dominates all these bounds for \(k\ge r\). Its slope is nonnegative since \(a<1\). At \(r=0\) the inequality follows from \(F_2\le2F_1\), or \(1+\lambda\le2(a+\lambda)\). At \(r=1,2\) it is an equality. At \(r=4\) it follows from \(3F_2\ge4F_1\), or \(\lambda\le3-4a=\ell\). For \(r=3\) we need \(F_3\le2F_2-F_1\). On the upper branch for \(F_3\), after dividing by \(1-\lambda>0\) and clearing the positive denominators, the inequality is
\[
 \tfrac23(2-3a)(\lambda-a)\ge0 .
\]
Here \(b_3-a_3=(2\sqrt2-1)/3>a\). On the lower branch, clearing \(a+\lambda\) produces
\[
 \lambda^2+(3a-p)\lambda+2-ap\ge0,\qquad p=1+2b_3=1+4\sqrt2/3.
\]
Its discriminant is \(p^2-5-2ap<0\). In fact \(0<p-a<4a\), since \(3+4\sqrt2<5\sqrt3\), which follows by squaring \(52>30\sqrt3\). This proves the bound. Averaging the line over projective measurements of mean rank count \(k=2\) gives the necessary inequality
\[
 S-\lambda T\le F_2(\lambda)\qquad(b-a\le\lambda\le\ell).
 \tag{2}
\]

## 2. Three projective measurements giving the sharp bounds

We give measurements with attainable triples \((k,T,S)\) and with a record of the flagged mass on \(F\). The one- and four-label constructions use \(m\ge2\). The two-label construction uses \(m\ge1\) when \(T<2\), and works in \(d=2\) at \(T=2\).

**One tetrahedral label.** Put a rank-one eigenprojection for \(n_i\cdot\sigma\) with eigenvalue \(1\) in label \(i\). Assign the complementary qubit projection to any flag and every flag axis to its matching label. This has \((k,T,S)=(1,1,1)\).

**Four tetrahedral labels.** Write the qubit SIC effects as \(z_i z_i^*\) with \(z_i\in Q\). The \(2\times4\) matrix with columns \(z_i\) has orthonormal rows. Complete its rows to a \(4\times4\) unitary and interpret the extra two rows on \(f_1,f_2\). Assign its four column projections to the four corresponding SIC labels. Assign the other flag axes to their matching labels. This has \((k,T,S)=(4,2,2)\).

**Two tetrahedral labels.** For their directions write \(n_i=a u+b w\) and \(n_j=a u-b w\), with unit perpendicular vectors \(u,w\). Choose a basis \(e_0,e_1\) of \(Q\) such that \(u\cdot\sigma\) is diagonal with entries \(1,-1\), and \(w\cdot\sigma\) interchanges the two vectors. Given \(T\in[1,2]\), let \(s=\sqrt{T-1}\). Assign the two orthonormal vectors
\[
 \tfrac1{\sqrt2}(e_0+s e_1+\sqrt{1-s^2}f_1),
 \qquad \tfrac1{\sqrt2}(e_0-s e_1-\sqrt{1-s^2}f_1)
\]
to labels \(i,j\). Assign \(\sqrt{1-s^2}e_1-s f_1\) to flag \(1\), and every other flag axis to its own label. At \(T=2\) one can simply use \((e_0\pm e_1)/\sqrt2\) and assign every flag axis to itself. The compressed projectors have diagonal entries \(1/2,s^2/2\) and opposite off-diagonal entries \(s/2,-s/2\). This gives
\[
 k=2,\qquad S=g(T):=a(2-T)+2b\sqrt{T-1}.
 \tag{3}
\]
For \(T=1+b^2/(a+\lambda)^2\), one has \(g'(T)=\lambda\) and \(g(T)-\lambda T=F_2(\lambda)\).

In all three constructions,
\[
 W:=\sum_{j=1}^{m}\langle f_j,P_{\mathrm{flag}\ j} f_j\rangle=m-k+T .
 \tag{4}
\]
For one label the flagged mass is \(m\), for four it is \(m-2\), and for two it is \(m-1+s^2\). These values are also the traces of the total flag projection compressed to \(F\). The lower value obtainable by independently applying a uniform random permutation to the flag labels alone is \(W/m\) when \(m>0\), because every flag projection contributes equally to the averaged matched trace. This extra relabeling leaves \(k,T,S\) unchanged.

## 3. Matching every effect after averaging

Take any mixture of the three constructions with the desired average \(k,T,S\) from (1). Average each branch over proper tetrahedral rotations acting on \(Q\), with their induced permutations of the four SIC labels, and over signed permutation matrices on \(F\), with corresponding permutations of flag labels. The sign average removes all off-diagonal entries on \(F\) and cross terms between \(Q\) and \(F\). Tetrahedral rotations are implemented by qubit unitaries through the Pauli representation. Their action is transitive on labels and the stabilizer of each vertex fixes only its own vector direction. Consequently the SIC outcome \(i\) on \(Q\) becomes \(\frac{T}{8} I_Q+\frac{S}{8}n_i\cdot\sigma\). Its block on \(F\) is \(\frac{k-T}{4m}I_F\) for \(m>0\). The flag blocks on \(Q\) are \(\frac{2-T}{2m}I_Q\), since a tetrahedral-invariant qubit matrix is scalar. The flag blocks on \(F\) have a common matching diagonal value \(W/m\) and a common other diagonal value. The latter is determined by normalization when \(m>1\).

By (4) the averaged matched trace before optional independent flag relabeling is \(W_{\max}=m-2+T=m(1-2\epsilon)\). At the target it is \(W_{\mathrm{target}}=m(v+\epsilon)\). The differences from the two available endpoints are
\[
 W_{\max}-W_{\mathrm{target}}=m(m-1)\epsilon,\qquad
 W_{\mathrm{target}}-W_{\max}/m=(m-1)v .
\]
Thus flag relabeling can realize precisely \(W_{\mathrm{target}}\). For \(m=1\) it is already attained. Substituting (1) gives the desired SIC and flag effects block by block. At \(m=0\) the tetrahedral average alone suffices. This proves equality of all the effects, including each individual rank-one flag's depolarization.

## 4. Locating the switch

Define \(T_* = 1+b^2/(a+\ell)^2\) and \(D=(1-\ell)d+2\ell\). At \(\lambda=\ell\), the bound (2) becomes
\[
 S-\ell T\le \tfrac43(1-\ell).
\]
Its intersection with (1) is
\[
 v_{\mathrm{mix}}=\tfrac23+\frac{2\ell}{3D},
 \qquad T_{\mathrm{mix}}=\tfrac43+\frac{4}{3D}.
 \tag{5}
\]
There is a projective mixture with this point precisely when it lies in the line segment we now exhibit. The one-label and four-label branches with weights \(2/3,1/3\) give an average with \(k=2\) and \(T=S=4/3\), saturating the line. The two-label branch with \(T=T_*\) also saturates it. Every \(T\) between \(4/3\) and \(T_*\) on this line therefore has the required construction.

The condition \(T_{\mathrm{mix}}\le T_*\) is
\[
 D\ge \frac{4}{3(T_*-4/3)}=6+6\sqrt3
 \quad\Longleftrightarrow\quad
 d\ge13(2+\sqrt3).
\]
This lies strictly between \(48\) and \(49\). For integer \(d\ge49\), the construction from Section 3 and the bound (2) at \(\ell\) prove exactly the second branch.

For \(3\le d\le48\), the line of target points \(S=2v,\ T=2v+4(1-v)/d\) has slope \(d/(d-2)>1\) in \((T,S)\). It crosses the tangent of slope \(\ell\) at \(T=T_{\mathrm{mix}}>T_*\), so at \(T_*\) it lies strictly below \(g(T_*)\). At \(T=2\) it has \(S=2>g(2)=2b\). On \([T_*,2]\) the strictly concave \(g\) has derivative between \(b-a\) and \(\ell\). There is a unique intersection \(T_{\mathrm{pair}}\) on this interval. The two-label construction and Section 3 realize it. Inequality (2) for \(\lambda=g'(T_{\mathrm{pair}})\) excludes all higher visibility, because \(S-\lambda T\) increases strictly with \(v\). In \(d=2\), take \(T=2\) and \(\lambda=b-a\). This gives \(v_2=b\).

The pair solution can also be written in radicals. At the intersection,
\[
 1-(d+am)\epsilon=b\sqrt{1-2m\epsilon}.
\]
The squared equation for \(x=1/\epsilon\) has roots \(x=C\pm2\sqrt{6+2\sqrt3m}\), with \(C=d+4+\sqrt3m\). For \(m\ge1\) the minus root is below \(3m\), since \(6-(2-\sqrt3)m\le4+\sqrt3<2\sqrt{6+2\sqrt3}\). The relevant \(T_{\mathrm{pair}}\) exceeds \(4/3\), which requires \(x>3m\). This selects the plus root and proves the first branch, whose expression gives \(b\) also at \(d=2\).

For \(d\ge49\), \(4/3<T_{\mathrm{mix}}<T_*\). Strict concavity gives \(g(T_{\mathrm{mix}})\) strictly below the common tangent there. The plus root \(x=6+(1+\sqrt3)m+2\sqrt{6+2\sqrt3m}\) exceeds both \(d+am\) and \((1+\sqrt3)m\). It satisfies the unsquared pair equation and gives \(T>2/(1+a)\), where \(g'\le1\). The target line's slope exceeds \(1\), so the unique pair intersection in this interval has smaller \(T\) and smaller visibility than (5). Thus the exact threshold in this range strictly exceeds the extrapolation of Eq. (48).

The zero-visibility POVM is realized by outputting its trace probabilities independently of the measured system. Convexity supplies every lower visibility once the threshold is attained. Coarse graining preserves the attained simulation and leaves \((k,T,S)\) unchanged for any projective decomposition. Inequality (2) therefore applies to the single-flag measurement as well.
