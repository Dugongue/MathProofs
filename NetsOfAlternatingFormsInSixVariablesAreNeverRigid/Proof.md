# Nets of alternating forms in six variables are never rigid: proofs

## 1. Setting

Let $F$ be a field and $V=F^n$. An alternating matrix $A$ ($A^{\mathsf T}=-A$, zero diagonal) is identified with the alternating form $(x,y)\mapsto x^{\mathsf T}Ay$. Write $\Lambda(n,F)$ for the space of these, $N=\binom n2=\dim\Lambda(n,F)$, and $\Lambda(n,q)=\Lambda(n,\mathbb F_q)$. The group $GL_n(F)$ acts by $A\mapsto P^{\mathsf T}AP$, i.e. by $\omega\mapsto\omega(P\cdot,P\cdot)$. For a subspace $S$ put
$$\operatorname{Aut}(S)=\{P\in GL_n(F):P^{\mathsf T}SP=S\},$$
which always contains the scalars $F^\times I$. For $F=\mathbb F_q$, $S$ is **rigid** if $\operatorname{Aut}(S)=\mathbb F_q^\times I$.

For a subspace $S$ of alternating forms on $K^n$, $K$ algebraically closed, put
$$H_S=\{P\in GL_n(K):P^{\mathsf T}SP=S\}.$$
For $S\le\Lambda(n,\mathbb F_q)$ we apply this to the extension of scalars of $S$ to $K=\overline{\mathbb F}_q$. This is a Zariski-closed subgroup of $GL_n$; by $\dim H_S$ we mean its dimension as an algebraic variety.

**Duality.** Pair $\Lambda(n,F)$ with itself by $\langle A,B\rangle=\sum_{i<j}A_{ij}B_{ij}$; this is non-degenerate in every characteristic. Viewing $B$ as the bivector $\sum_{i<j}B_{ij}e_i\wedge e_j$, we have $\langle P^{\mathsf T}AP,B\rangle=\langle A,PBP^{\mathsf T}\rangle$, because both sides are the value of the form $A$ on $(\wedge^2P)(B)$. Hence $P^{\mathsf T}SP=S$ if and only if $PS^{\perp}P^{\mathsf T}=S^\perp$, i.e. $\operatorname{Aut}(S^\perp)=\operatorname{Aut}(S)^{\mathsf T}$. Since transposition fixes scalars, $S$ is rigid if and only if $S^\perp$ is, and $\dim S^\perp=N-\dim S$. The same identity shows $\dim H_{S^\perp}=\dim H_S$.

## 2. A positive-dimensional stabiliser has rational points when $q\ge3$

We work with linear algebraic groups in the sense of Borel's book: Zariski-closed subgroups of $GL_n(\overline{\mathbb F}_q)$, with an $\mathbb F_q$-structure when they are stable under the Frobenius map $F:(a_{ij})\mapsto(a_{ij}^q)$. For such a group $G$, $G(\mathbb F_q)=G^F$ is the set of $F$-fixed points. We use **Lang's theorem** [Lang 1956]: if $G$ is connected and $F$-stable, the map $g\mapsto g^{-1}F(g)$ is surjective on $G$.

**Lemma 2.1.** Let $q\ge3$ and let $K$ be a connected linear algebraic group defined over $\mathbb F_q$ with $\dim K\ge1$. Then $K(\mathbb F_q)\ne\{1\}$.

*Proof.* *Case 1: $K$ is unipotent.* A connected unipotent group over a perfect field is split over that field [Borel, Corollary 15.5(ii)]: it has a chain of connected closed $F$-stable subgroups $K=K_0\supset K_1\supset\cdots\supset K_d=1$, each normal in the previous one, with $K_{i}/K_{i+1}\cong\mathbb G_a$ over $\mathbb F_q$. For a connected $F$-stable normal subgroup $L\le G$, Lang's theorem for $L$ gives that $G^F\to(G/L)^F$ is surjective: if $x\in(G/L)^F$ lifts to $g$, then $F(g)=g\ell$ with $\ell\in L$; write $\ell=y\,F(y)^{-1}$ with $y\in L$ (apply Lang to $y^{-1}$), and then $gy$ is $F$-fixed and lies over $x$. Hence $|K(\mathbb F_q)|=\prod_i|\mathbb G_a(\mathbb F_q)|=q^d\ge q>1$.

*Case 2: $K$ is not unipotent.* Then $K$ contains a semisimple element $s\ne1$ (Jordan decomposition), and every semisimple element of a connected group lies in a maximal torus [Borel, Theorem 11.10]; so the maximal tori of $K$ are non-trivial. By Grothendieck's theorem [Borel, Theorem 18.2(i)] $K$ has a maximal torus $T$ defined over $\mathbb F_q$; let $t=\dim T\ge1$. It suffices to show $|T(\mathbb F_q)|\ge(q-1)^t$.

Let $X=X(T)$ be the character lattice, of rank $t$. Since $T$ splits over a finite extension of $\mathbb F_q$, the Frobenius acts on $X$ by $\chi\mapsto\chi\circ F=q\,\tau(\chi)$ for an automorphism $\tau$ of $X$ of finite order [Borel, §8.12; Carter, §3.1]. Points of $T$ correspond to homomorphisms $X\to\overline{\mathbb F}_q^{\times}$, $x\mapsto(\chi\mapsto\chi(x))$, and $x$ is $F$-fixed exactly when $\chi(x)=\chi(F(x))$ for all $\chi$, i.e. when the corresponding homomorphism kills $(q\tau-1)X$. All eigenvalues of $q\tau-1$ have the form $q\zeta-1$ with $\zeta$ a root of unity, so $q\tau-1$ is injective and $Y=X/(q\tau-1)X$ is finite of order $|\det(q\tau-1)|=\prod_{i=1}^t|q\zeta_i-1|\ge(q-1)^t$. Moreover $\det(q\tau-1)\equiv\det(-1)=\pm1\pmod q$, so $|Y|$ is prime to the characteristic, and $\operatorname{Hom}(Y,\overline{\mathbb F}_q^\times)$ has exactly $|Y|$ elements. Thus $|T(\mathbb F_q)|=|Y|\ge(q-1)^t\ge2$. ∎

The hypothesis $q\ge3$ is used only in Case 2: the split torus $\mathbb G_m$ has a single $\mathbb F_2$-point.

**Lemma 2.2.** Let $G$ be a connected linear algebraic group defined over $\mathbb F_q$ and $Z\le G$ a central subgroup defined over $\mathbb F_q$ and isomorphic to $\mathbb G_m$. Then $G(\mathbb F_q)\to(G/Z)(\mathbb F_q)$ is surjective.

*Proof.* This is the surjectivity argument in Case 1 above, applied with $L=Z$, which is connected. ∎

**Theorem 2.3.** Let $q\ge3$ and let $S\le\Lambda(n,q)$. If $\dim H_S\ge2$, then $S$ is not rigid.

*Proof.* $H_S$ is Zariski closed and, because $S$ is defined over $\mathbb F_q$, stable under Frobenius; so $H_S$ and its identity component $H_S^\circ$ are defined over $\mathbb F_q$ [Borel, AG.14.4 and §1.2]. The scalar subgroup $Z\cong\mathbb G_m$ is connected, central and contained in $H_S^\circ$. The quotient $K=H_S^\circ/Z$ is a connected linear algebraic group defined over $\mathbb F_q$ [Borel, Theorem 6.8], of dimension $\dim H_S-1\ge1$. By Lemma 2.1 there is $x\in K(\mathbb F_q)$, $x\ne1$, and by Lemma 2.2 it lifts to $P\in H_S^\circ(\mathbb F_q)\subseteq GL_n(q)$. Then $P^{\mathsf T}SP=S$, and $P$ is not scalar because its image in $K$ is not trivial. ∎

## 3. The counting criterion

**Theorem 3.1.** Let $1\le m\le N-1$. If $m(N-m)<n^2-1$, then for every prime power $q$ no $m$-dimensional subspace of $\Lambda(n,q)$ is rigid.

*Proof.* If $S$ is rigid, its orbit under $GL_n(q)$ in the Grassmannian $\mathrm{Gr}(m,\Lambda(n,q))$ has $|GL_n(q)|/(q-1)$ elements. It therefore suffices to show
$$|GL_n(q)|>(q-1)\,\Big[{N\atop m}\Big]_q. \tag{3.1}$$
Put $c_q=\prod_{i\ge1}(1-q^{-i})$. Then $|GL_n(q)|=q^{n^2}\prod_{i=1}^n(1-q^{-i})\ge c_q\,q^{n^2}$, and
$$\Big[{N\atop m}\Big]_q=q^{m(N-m)}\prod_{i=0}^{m-1}\frac{1-q^{-(N-i)}}{1-q^{-(m-i)}}\le\frac{q^{m(N-m)}}{c_q}.$$
With $D=n^2-m(N-m)$ the ratio of the two sides of (3.1) is at least $c_q^2q^D/(q-1)$.

From $\prod(1-x_i)\ge1-\sum x_i$ we get $c_q\ge1-\frac1{q-1}$, so $c_3\ge\frac12$; $c_q$ increases with $q$, and $q^2/(q-1)=q+1+\frac1{q-1}$ increases for $q\ge2$. Hence for $q\ge3$ and $D\ge2$ the ratio is at least $\frac14\cdot\frac92=\frac98>1$.

For $q=2$: $c_2\ge\frac12\cdot\frac34\cdot\frac78\cdot\big(1-\sum_{i\ge4}2^{-i}\big)=\frac{21}{64}\cdot\frac78=\frac{147}{512}$, so the ratio is at least $2^D(147/512)^2$, which exceeds $1$ as soon as $D\ge4$, because $16\cdot147^2=345744>262144=512^2$.

It remains to check that $D\ge2$ forces $D\ge4$. By the symmetry $m\leftrightarrow N-m$ we may take $m\le N/2$. For $m=1$, $D=\frac{n^2+n}2+1\ge7$ ($n\ge3$); for $m=2$, $D=n+4\ge7$. For $m=3$, $D=9-\frac{n^2-3n}2$, which equals $7$ at $n=4$, $4$ at $n=5$, $0$ at $n=6$, and is negative for $n\ge7$. For $m\ge3$ and $n\ge6$ we have $m(N-m)\ge3(N-3)$ and $3(N-3)-(n^2-1)=\frac{n^2-3n-16}2\ge1>0$, so $D<2$. For $n=5$, $m=4,5$ give $D=1,0$. So every case with $D\ge2$ has $D\ge4$. ∎

**Remark 3.2.** For $q\ge3$, Theorem 3.1 also follows from Theorem 2.3: the $GL_n$-orbit of $S$ in the Grassmannian has dimension at most $m(N-m)$, so $\dim H_S\ge n^2-m(N-m)\ge2$.

The list of excluded cases is: for $n\ge6$, exactly $m\in\{1,2,N-2,N-1\}$; for $3\le n\le5$, every $1\le m\le N-1$ except $(n,m)\in\{(5,4),(5,5),(5,6)\}$. For $q\ge3$ the cases $(5,4)$ and $(5,6)$ are settled (no rigid subspaces) in the package *Four-dimensional spaces of alternating forms in five variables are not rigid*, which cites Theorems 2.3 and 3.1 from here.

## 4. Isotropic decompositions of nets of alternating forms on six-space

In this section $K$ is an algebraically closed field of any characteristic and $V=K^6$. A pair of $3$-dimensional subspaces $(V_1,V_2)$ with $V=V_1\oplus V_2$ is an **isotropic decomposition** of a subspace $S$ of alternating forms if every $\omega\in S$ vanishes on $V_1\times V_1$ and on $V_2\times V_2$.

Choose coordinates $V=K^3\oplus K^3$. For $X\in M_3(K)$ define
$$\omega_X\big((v_1,v_2),(v_1',v_2')\big)=v_1^{\mathsf T}Xv_2'-v_1'^{\mathsf T}Xv_2 ,$$
the form with matrix $\begin{pmatrix}0&X\\-X^{\mathsf T}&0\end{pmatrix}$; it is alternating in every characteristic. The forms vanishing on $V_1\times V_1$ and $V_2\times V_2$ are exactly the $\omega_X$, a $9$-dimensional space $\mathrm{Blk}(V_1,V_2)$.

**Theorem 4.1.** The set of $3$-dimensional subspaces $S\le\Lambda^2V^*$ that admit an isotropic decomposition contains a dense open subset of the Grassmannian $\mathrm{Gr}(3,\Lambda^2V^*)$ (which has dimension $3\cdot12=36$).

*Proof.* Let $U\subset\mathrm{Gr}(3,V)\times\mathrm{Gr}(3,V)$ be the open set of complementary pairs; it is the homogeneous space $GL_6/(GL_3\times GL_3)$, irreducible of dimension $36-18=18$. Let
$$I=\{(V_1,V_2,S):(V_1,V_2)\in U,\ S\in\mathrm{Gr}(3,\mathrm{Blk}(V_1,V_2))\}.$$
The projection $I\to U$ is a $GL_6$-equivariant fibre bundle with fibre $\mathrm{Gr}(3,9)$, of dimension $18$; so $I$ is irreducible of dimension $36$. Let $\pi:I\to\mathrm{Gr}(3,\Lambda^2V^*)$ be the third projection. Its fibre over $S$ is the set of isotropic decompositions of $S$.

Consider the point $(V_1^0,V_2^0,S_0)$ with $V_1^0=K^3\oplus0$, $V_2^0=0\oplus K^3$ and
$$S_0=\langle\omega_I,\ \omega_\Delta,\ \omega_E\rangle,\qquad \Delta=\operatorname{diag}(\delta_1,\delta_2,\delta_3)\ (\delta_i\text{ pairwise distinct}),\qquad E=E_{12}+E_{23}+E_{31},$$
where $E_{ij}$ are matrix units. The matrices $I,\Delta,E$ are linearly independent, so $\dim S_0=3$.

*Claim: $(V_1^0,V_2^0)$ is an isolated point of $\pi^{-1}(S_0)$.* The fibre is contained in $\mathrm{Iso}(S_0)\times\mathrm{Iso}(S_0)$, where $\mathrm{Iso}(S_0)\subset\mathrm{Gr}(3,V)$ is the closed subscheme of $3$-spaces on which all forms of $S_0$ vanish. It suffices to show that the Zariski tangent space of $\mathrm{Iso}(S_0)$ is zero at $V_1^0$ and at $V_2^0$.

A tangent vector to $\mathrm{Gr}(3,V)$ at $V_1^0$ is a linear map $\varphi:V_1^0\to V/V_1^0\cong V_2^0$, i.e. a matrix $\varphi\in M_3(K)$, corresponding to the first-order family $\{w+\varepsilon\varphi w\}$. The condition that $\omega_X$ vanish on it to first order is $\omega_X(\varphi w,w')+\omega_X(w,\varphi w')=0$ for $w,w'\in V_1^0$, i.e. $w^{\mathsf T}X\varphi w'-w'^{\mathsf T}X\varphi w=0$, i.e. **$X\varphi$ is symmetric**. For $X=I$: $\varphi$ is symmetric. For $X=\Delta$: $\Delta\varphi$ is symmetric, so $\Delta\varphi=\varphi^{\mathsf T}\Delta=\varphi\Delta$, so $(\delta_i-\delta_j)\varphi_{ij}=0$ and $\varphi$ is diagonal. For $X=E$: $E\varphi$ has entries $(E\varphi)_{12}=\varphi_{22}$, $(E\varphi)_{23}=\varphi_{33}$, $(E\varphi)_{31}=\varphi_{11}$ and all others zero; symmetry forces $\varphi_{11}=\varphi_{22}=\varphi_{33}=0$. So $\varphi=0$.

At $V_2^0$ a tangent vector is $\psi\in M_3(K)$, $\psi:V_2^0\to V_1^0$, and the same computation gives the condition $\omega_X(\psi w,w')+\omega_X(w,\psi w')=w^{\mathsf T}\psi^{\mathsf T}Xw'-w'^{\mathsf T}\psi^{\mathsf T}Xw=0$, i.e. $X^{\mathsf T}\psi$ symmetric. With $X^{\mathsf T}\in\{I,\Delta,E^{\mathsf T}\}$, $E^{\mathsf T}=E_{21}+E_{32}+E_{13}$, the same three steps give $\psi=0$. This proves the claim.

By upper semicontinuity of fibre dimension [EGA IV, Théorème 13.1.3] and the fact that every component of a non-empty fibre of $\pi$ has dimension at least $\dim I-\dim\overline{\pi(I)}$ [Hartshorne, Exercise II.3.22(b)], the existence of an isolated point in a fibre gives $\dim\overline{\pi(I)}\ge\dim I=36$. Hence $\pi$ is dominant, and by Chevalley's theorem its image, being constructible and dense, contains a dense open subset. ∎

**Lemma 4.2.** If $S$ has an isotropic decomposition $(V_1,V_2)$, then $H_S$ contains the $2$-dimensional torus $\{t\,\mathrm{id}_{V_1}\oplus s\,\mathrm{id}_{V_2}:s,t\in K^\times\}$.

*Proof.* In adapted coordinates, $P=\operatorname{diag}(tI_3,sI_3)$ satisfies $\omega_X(P\cdot,P\cdot)=ts\,\omega_X$ for every $X$, so $P^{\mathsf T}SP=S$. ∎

**Lemma 4.3.** For an algebraic group $G$ acting on a variety $Y$, the function $y\mapsto\dim G_y$ is upper semicontinuous.

*Proof.* Let $\Gamma=\{(g,y):g\cdot y=y\}\subseteq G\times Y$, closed, with projection $p:\Gamma\to Y$, whose fibre over $y$ is $G_y$. By [EGA IV, 13.1.3] the function $\gamma\mapsto\dim_\gamma p^{-1}(p(\gamma))$ is upper semicontinuous on $\Gamma$. Compose with the section $y\mapsto(e,y)$; since $G_y$ is a group, its local dimension at $e$ is $\dim G_y$. ∎

**Corollary 4.4.** Every $3$-dimensional subspace $S\le\Lambda^2V^*$ satisfies $\dim H_S\ge2$. By duality, the same holds for every $12$-dimensional subspace.

*Proof.* By Theorem 4.1 and Lemma 4.2 the closed set (Lemma 4.3, applied to $GL_6$ acting on $\mathrm{Gr}(3,\Lambda^2V^*)$) $\{S:\dim H_S\ge2\}$ contains a dense subset, so it is everything. The second sentence follows from §1. ∎

**Remark 4.5.** The same construction with $V=V_1\oplus V_2$, $\dim V_1=a$, $\dim V_2=b$, $a+b=n$, gives an incidence variety of dimension $2ab+m(ab-m)$ over $\mathrm{Gr}(m,N)$, which can dominate only if $2ab\ge m\big(\binom a2+\binom b2\big)$. For $n\ge 4$ this holds only when $(n,m)=(6,3)$ with $a=b=3$, or in cases already excluded by Theorem 3.1. So among block-diagonal mechanisms, $(6,3)$ is the only new case.

## 5. The main theorem

**Theorem 5.1.** For every prime power $q\ge3$, no $3$-dimensional and no $12$-dimensional subspace of $\Lambda(6,q)$ is rigid.

*Proof.* Let $S\le\Lambda(6,q)$ have dimension $3$. Applying Corollary 4.4 over $K=\overline{\mathbb F}_q$ gives $\dim H_S\ge2$, and Theorem 2.3 gives a non-scalar $P\in GL_6(q)$ with $P^{\mathsf T}SP=S$. For dimension $12$, apply this to $S^\perp$ and use §1. ∎

**Remark 5.2.** Theorem 5.1 does not cover $q=2$. In that case the torus of Lemma 4.2 has only the identity as rational point, and the argument gives nothing.
