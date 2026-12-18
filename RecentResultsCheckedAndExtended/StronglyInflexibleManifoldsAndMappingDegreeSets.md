# Mapping degrees: simply connected strongly inflexible manifolds, and universal targets for degree sets

Two clusters are examined.

- **(A)** The repository note SimplyConnectedStronglyInflexibleManifolds: the Crowley–Löh manifolds of dimension 64 and the Arkowitz–Lupton manifolds of dimension 208 are *strongly inflexible*. That is, for every closed oriented source $M$ the set $D(M,T)$ of degrees of maps $M\to T$ is finite. Hence a finite functorial seminorm is nonzero on a simply connected manifold. This contradicts Costoya, Muñoz and Viruel, "On strongly inflexible manifolds", arXiv:2101.01961 (cited below as CMV), Theorems 5.2 and 5.4 and Conjecture 1.1. [Update 2026-12-17: superseded by the paper "Simply connected strongly inflexible manifolds" (D. Ganz), which locates the CMV error (a Leibniz sign in ∂(αβ) for α, β odd, made while checking hypothesis (3) of CMV Theorem 4.7) and gives one 21-term certificate for the whole family.] The full list of false CMV results is Theorem B, Theorems 5.2, 5.4, 6.4, Conjecture 1.1 and Corollaries 7.2, 7.4, 7.7.
- **(B)** The repository notes EveryComputablyEnumerableSetContainingZeroIsAMappingDegreeSet (dimension 10) and OneAsphericalNineManifoldRealizesAllMappingDegreeSets (dimension 9): a single closed aspherical manifold $N$ such that every computably enumerable (c.e.) set $A\subseteq\mathbb Z$ with $0\in A$ equals $D(X,N)$ for a suitable $X$.

Other sources used: D. Crowley and C. Löh, "Functorial semi-norms on singular homology and (in)flexible manifolds" (cited as CL), and D. Ganz, "The decidability frontier of Diophantine problems", Hexagon 2612.00860 (cited as Ganz).

---

## Audit verdict

**(A) SimplyConnectedStronglyInflexibleManifolds: CONFIRMED.** Every step is correct as written; one remark below is cosmetic. Both differential identities were verified by hand, component by component, and again by exact rational computation. CMV are wrong. Their Theorem 5.2 asserts that $H(\psi)[\nu]\neq0$ for their universal algebra $\mathcal B_{\mathcal M}$. In fact $\psi(\nu)$ is exact there, and we give an explicit primitive (New result 2). The sign slip located by the note is real. It sits in CMV's verification of hypothesis (3) of their Theorem 4.7, and that hypothesis is false for the Arkowitz–Lupton algebra.

**(B1) EveryComputablyEnumerableSetContainingZeroIsAMappingDegreeSet (dimension 10): CONFIRMED.** No error was found. The integer identity (3) was checked exactly, and the cohomological and group-theoretic steps were re-derived.

**(B2) OneAsphericalNineManifoldRealizesAllMappingDegreeSets (dimension 9): CONFIRMED.** No error was found. The matrix argument for the sign, the Lie-cycle and invariance claims and the degree formula $kn$ were re-derived. The "surface relation" step was re-derived along the lines indicated in the note.

Prior art: neither main statement appears in the supplied sources. CL (Remark 7.5) and CMV (Introduction and Conjecture 1.1) both state that no simply connected strongly inflexible manifold is known. [Update 2026-12-17: this was the status when the audit was written; it is now settled positively, and a downstream literature check found no earlier resolution and no erratum.] Ganz (Question 10.21 and the remark preceding it) lists "is every c.e. set containing 0 a mapping degree set?" as open, together with the special case $\mathbb Z_{\le1}$. No literature search beyond the supplied sources was made.

### (A) Step table

| Step | Verdict | Reason |
|---|---|---|
| §1 Lemma, reduction to generator images in fixed finite-dimensional spaces, via homotopies in $B[t,dt]$ | correct | Standard lifting: evaluation at $0$, $B[t,dt]\to B$, is a surjective quasi-isomorphism, so closed elements of its kernel are exact. Homotopic maps agree on cohomology. |
| §1 real-algebraic constancy | correct | The maps form a real algebraic set $V$. The class $[f(\nu)]$ is polynomial on $V$, with derivative $L_t(\partial\nu)=dL_t(P)$. $V$ has finitely many components, each joined by piecewise smooth semialgebraic paths. |
| §1 application to $A_{PL}(X)$ with no condition on $\pi_1 X$ | correct | Only $R\to A_{PL}(T)\to A_{PL}(X)$ and the natural isomorphism $H(A_{PL}(X))\cong H^*(X;\mathbb Q)$ are used. $T$ must be simply connected (true); $X$ is arbitrary with finite Betti numbers in the relevant degrees. |
| §2 criterion: $[\partial\nu]=0$ iff every degree-0 derivation commuting with $d$ kills $[\nu]$ | correct | $\Omega_R$ is semifree, so $\mathrm{Hom}_R(\Omega_R,-)$ preserves quasi-isomorphisms. Poincaré duality gives $R\simeq\mathrm{Hom}_{\mathbb Q}(R,\mathbb Q[-n])$. |
| §3 identity in dimension 64: $dP=y^{15}Y$ | correct | Hand check below (all six components); exact computation. |
| §3 identity in dimension 208: $dP=x^{25}X$ | correct | Hand check below (all six components); exact computation. |
| §3 models and manifolds exist | correct as cited | CL Examples 8.1 and 8.3, Proposition 8.6 (nonzero top classes $[y]^{16}$ and $[x]^{26}$) and Theorem 6.8 (simply connected closed smooth manifolds exist). |
| §4 sign slip in CMV | correct | See "The error in CMV" below. |
| §5 finite functorial seminorm with $p_T([T])=1$ | correct | Classes come from finite complexes; functoriality is by composition. A self-map of degree $\lvert k\rvert\ge2$ would make $D(T,T)$ infinite. |
| README: "answers the finite version of Gromov's question" | correct | CL Question 1.1(2) is answered negatively in degrees 64 and 208 (and in more degrees, New result 3). |

### Definitions used throughout (A)

Work over $\mathbb Q$ with cohomological grading. A *Sullivan algebra* $R=(\Lambda V,d)$ is a free graded-commutative algebra on finitely many homogeneous generators $v_1,\dots,v_r$ of positive degree, with each $dv_i$ in the subalgebra generated by $v_1,\dots,v_{i-1}$.

$\Omega_R$ is the free graded $R$-module on symbols $\dot v_i$ with $|\dot v_i|=|v_i|$. Equivalently, it is the part of $\Lambda(V\oplus\dot V)$ that is linear in the dotted generators. The map $\partial:R\to\Omega_R$ is the degree-0 derivation with $v_i\mapsto\dot v_i$, and $d\dot v_i:=\partial(dv_i)$. Then $d\partial=\partial d$, since the commutator $[d,\partial]$ is a derivation that vanishes on generators.

A closed oriented $n$-manifold $T$ is *strongly inflexible* if $D(M,T)$ is finite for every closed oriented $n$-manifold $M$.

### The two models (from CL §8; CMV Definition 5.1 and the table in CMV Example 5.3)

The generators are $x,y$ (even) and $a,b,c,z$ (odd), with
$$da=x^3y,\quad db=x^2y^2,\quad dc=xy^3,\qquad w=y^2ab-xyac+x^2bc\ \ (=\alpha\beta,\ \alpha=xb-ya,\ \beta=xc-yb),\qquad dw=0 .$$

- CL A1: degrees $(2,4,9,11,13,35)$, $dz=y^2w+x^{18}+y^9$, $\nu=y^{16}$, $n=64$.
- AL/CL A3: degrees $(8,10,33,35,37,119)$, $dz=x^4w+x^{15}+y^{12}$, $\nu=x^{26}$, $n=208$.

The note's coefficients $P_X,\dots,P_Z$ were used verbatim.

### Hand verification of the dimension-64 identity

**Rules.** With dots written on the right, the six coefficients of $dP$ are the note's expressions. They follow from $d(P_V\dot V)=dP_V\,\dot V+(-1)^{|P_V|}P_V\,d\dot V$, where $|P_V|$ is even for odd $V$, together with
$$dA=3x^2yX+x^3Y,\qquad dB=2xy^2X+2x^2yY,\qquad dC=y^3X+3xy^2Y,\qquad dZ=F_xX+F_yY+F_aA+F_bB+F_cC .$$
Here
- $F_a=h(-y^2b+xyc)$, $F_b=h(y^2a-x^2c)$ and $F_c=h(-xya+x^2b)$, with $h$ the coefficient of $w$ in $dz$; these were rederived by moving $\dot a$ past odd letters, for example $\dot a\,b=-b\,\dot a$.
- $F_x=18x^{17}+y^2(-yac+2xbc)$ and $F_y=9y^8+2yw+y^2(2yab-xac)$.

**Products used.**
- $aw=x^2abc$, $bw=xy\,abc$, $cw=y^2abc$.
- $w^2=0$, $w\cdot ab=w\cdot ac=w\cdot bc=0$, since every pair of the monomials $ab,ac,bc$ shares a letter.
- Consequently $w\cdot F_a/h=w\cdot F_b/h=w\cdot F_c/h=0$.

**$Z$-component.** $dP_Z=d(-2y^7-\tfrac59w)=0$.

**$A$-component.**
$$dP_A=2x^{18}y^2b-2x^{19}yc+(-2y^2b+2xyc)F=-2y^{11}b+2xy^{10}c .$$
Here the $y^2w$ part of $F$ contributes $-2y^4\cdot xy\,abc+2xy^3\cdot y^2abc=0$. Also $P_ZF_a=-2y^9(-y^2b+xyc)=2y^{11}b-2xy^{10}c$. The sum is $0$.

**$B$-component.** $dP_B=-2x^2y^9c+2y^{11}a$ and $P_ZF_b=-2y^{11}a+2x^2y^9c$. The sum is $0$.

**$C$-component.** $dP_C=-2xy^{10}a+2x^2y^9b$ and $P_ZF_c=2xy^{10}a-2x^2y^9b$. The sum is $0$.

**$X$-component.** We have
- $dP_X=36x^{17}y^7+6x^3y^2cz+4xy^4az-10x^2y^3bz-4x^{18}y\,ac-4y^{10}ac+10x^{19}bc+10xy^9bc$, using $ac\,w=bc\,w=0$;
- $3x^2yP_A=6x^{17}y^2ab-6x^{18}y\,ac+6x^2y^3bz-6x^3y^2cz$;
- $2xy^2P_B=4x^{17}y^2ab-4xy^9bc-4xy^4az+4x^2y^3bz$;
- $y^3P_C=2y^{10}ac-2xy^9bc$;
- $P_ZF_x=-36x^{17}y^7+2y^{10}ac-4xy^9bc-10x^{17}y^2ab+10x^{18}y\,ac-10x^{19}bc$.

The coefficient sums of the nine monomials are:

| monomial | sum |
|---|---|
| $x^{17}y^7$ | $36-36=0$ |
| $cz$ | $6-6=0$ |
| $az$ | $4-4=0$ |
| $bz$ | $-10+6+4=0$ |
| $x^{18}y\,ac$ | $-4-6+10=0$ |
| $y^{10}ac$ | $-4+2+2=0$ |
| $x^{19}bc$ | $10-10=0$ |
| $xy^9bc$ | $10-4-2-4=0$ |
| $x^{17}y^2ab$ | $6+4-10=0$ |

**$Y$-component.** We have
- $dP_Y=19y^8w+19y^{15}-6x^3y^2bz+4x^2y^3az+2x^4y\,cz-6x^{18}y\,ab-6y^{10}ab+2x^{19}ac+2xy^9ac$;
- $x^3P_A=2x^{18}y\,ab-2x^{19}ac+2x^3y^2bz-2x^4y\,cz$;
- $2x^2yP_B=4x^{18}y\,ab-4x^2y^8bc-4x^2y^3az+4x^3y^2bz$;
- $3xy^2P_C=6xy^9ac-6x^2y^8bc$;
- $P_ZF_y=-18y^{15}-9y^8w-4y^{10}ab+2xy^9ac$.

The $y^8w$ terms leave $10y^8w=10y^{10}ab-10xy^9ac+10x^2y^8bc$. The coefficient sums are:

| monomial | sum |
|---|---|
| $y^{15}$ | $19-18=1$ |
| $bz$, $az$, $cz$ | $0$ each |
| $x^{18}y\,ab$ | $-6+2+4=0$ |
| $x^{19}ac$ | $2-2=0$ |
| $y^{10}ab$ | $-6-4+10=0$ |
| $xy^9ac$ | $2+6+2-10=0$ |
| $x^2y^8bc$ | $-4-6+10=0$ |

**Conclusion.** $dP=y^{15}Y$ and $\partial\nu=16y^{15}Y=d(16P)$.

### Hand verification of the dimension-208 identity

The same rules apply with $h=x^4$:
- $F_x=15x^{14}+4x^3w+x^4(-yac+2xbc)$;
- $F_y=12y^{11}+x^4(2yab-xac)$;
- $P_Z=-4x^{11}-\tfrac53w$.

| component | values | sum |
|---|---|---|
| $A$ | $dP_A=-4x^{15}y^2b+4x^{16}yc$; $P_ZF_a=4x^{15}y^2b-4x^{16}yc$ | $0$ |
| $B$ | $dP_B=4x^{15}y^2a-4x^{17}c$; $P_ZF_b=-4x^{15}y^2a+4x^{17}c$ | $0$ |
| $C$ | $dP_C=-4x^{16}ya+4x^{17}b$; $P_ZF_c=4x^{16}ya-4x^{17}b$ | $0$ |
| $Z$ | $dP_Z=0$ | $0$ |

**$X$-component.** We have
- $dP_X=61x^{14}w+61x^{25}-8x^3y^2cz-4xy^4az+12x^2y^3bz+4x^{15}y\,ac+4y^{13}ac-12x^{16}bc-12xy^{12}bc$;
- $3x^2yP_A=-12x^{14}y^2ab+12x^{15}y\,ac$;
- $2xy^2P_B=-8x^{14}y^2ab+8xy^{12}bc-8x^2y^3bz+8x^3y^2cz$;
- $y^3P_C=-4y^{13}ac+4xy^{12}bc+4xy^4az-4x^2y^3bz$;
- $P_ZF_x=-60x^{25}-41x^{14}w+4x^{15}y\,ac-8x^{16}bc$.

Then $x^{25}$ has coefficient $61-60=1$, and $x^{14}w$ has coefficient $20$. Expanding $20x^{14}w$, every remaining monomial cancels:

| monomial | sum |
|---|---|
| $x^{15}y\,ac$ | $4+12+4-20=0$ |
| $x^{16}bc$ | $-12-8+20=0$ |
| $xy^{12}bc$ | $-12+8+4=0$ |
| $x^{14}y^2ab$ | $-12-8+20=0$ |
| $cz$, $az$, $bz$, $y^{13}ac$ | $0$ |

**$Y$-component.** We have
- $dP_Y=48x^{11}y^{11}+20x^3y^2bz-20x^2y^3az+20x^{15}y\,ab+20y^{13}ab-8x^4y\,cz+8x^2y^3az-8x^{16}ac-8xy^{12}ac$;
- $P_ZF_y=-48x^{11}y^{11}-20y^{11}w-8x^{15}y\,ab+4x^{16}ac$;
- with $x^3P_A$, $2x^2yP_B$ and $3xy^2P_C$, every monomial cancels: $x^{15}y\,ab$ gives $20-4-8-8$, $y^{13}ab$ gives $20-20$, $x^{16}ac$ gives $-8+4+4$, $xy^{12}ac$ gives $-8-12+20$ and $x^2y^{11}bc$ gives $8+12-20$.

**Conclusion.** $dP=x^{25}X$ and $\partial\nu=26x^{25}X=d(26P)$.

### The error in CMV

1. **The sign slip.** Write $\gamma=\alpha\beta$, $\alpha=x_1y_2-x_2y_1$, $\beta=x_1y_3-x_2y_2$, as in CMV §5. Then
   - the $\dot x_1$-coefficient of $\dot\gamma$ is $y_2\beta+\alpha y_3=2x_1y_2y_3-x_2y_1y_3$, in agreement with CMV equation (eq:dotgamma);
   - CMV's later display (the line after "$X=Y+d\eta$ becomes") writes it as $\beta y_2+\alpha y_3$, which equals $-x_2y_1y_3$, because $\beta y_2=-y_2\beta$;
   - likewise the $\dot x_2$-coefficient is $-(y_1\beta+\alpha y_2)$, not $-(\beta y_1+\alpha y_2)$.

   These expressions feed equation (nodoty), CMV Lemma 5.8 and the final contradiction (CMV Lemma 5.9). The note's §4 is therefore accurate.

2. **Hypothesis (3) of CMV Theorem 4.7 is false for the Arkowitz–Lupton algebra.** Exact linear algebra modulo $2^{61}-1$ over the whole degree-208 part of the dot algebra shows that $x_1^{15}\dot\gamma$ lies in $(P_0,\dot P_0,P_1)+\operatorname{im}d$ (Enumeration-only data, item 3). The over-$\mathbb Q$ statement that settles the matter is New result 2: $\psi(\nu)$ is exact. That contradicts the conclusion $H(\psi)[\nu]\ne0$ of CMV Theorem 5.2, whatever happens to hypothesis (3).

3. **A further problem for CL A1 (degrees $2,4,\dots$).** CMV Proposition 2.11 gives the weights $\omega(x)=2$, $\omega(y)=4$. Then $\omega(P_1)-\omega(P_0)=2$, so $\omega(\dot x)=0$ in $\mathcal B_{\mathcal M}$. The weight is not positive, and hypothesis (1) of Theorem 4.7 fails, because the algebra is only 1-connected. CMV Theorem 5.4 ("analogously treated") is therefore unsupported for this entry even before the sign issue arises.

### (B1) Step table (dimension 10)

| Step | Verdict | Reason |
|---|---|---|
| §1 relations (1) on $B$ | correct | The $S_j$ are commuting unipotents with $(S_i-I)(S_j-I)=0$, so $S^t=I+\sum t_j(S_j-I)$. The coboundaries of coordinate functions 2, 3, 4 are $Y_1a-Y_2b$, $Y_2a-Y_3b$ and $Y_3a$. |
| §1 identity (3) and the displayed $D_j$ | correct | Checked exactly (Enumeration-only data, item 5): the displayed $D_j$ match and $\sum_jD_j=0$. |
| §1 evaluations (2) | correct | Only the $\{0,1\}$-digit terms of the $C_j$ pair with $a,b$ characters, and those have exactly $j$ ones and coefficient $1$. |
| §1 realisation by a 4-manifold with $\pi_1\cong\Pi$ | correct | Atiyah–Hirzebruch: $\Omega^{SO}_q=0$ for $q=1,2,3$, so $\Omega_4(B)\to H_4(B)$ is onto. Surgery on circles in dimension 4 does not change $\pi_1$ of the complement. |
| §2 square formula | correct | Re-derived: $A(x_i)=n_ie_i$, $n_i=n_j$, value $n^2$. The converse $y=Y_1-nY_2+n^2Y_3$, $x_i=na_i+b_i$ checks. |
| §3 existence of $P$ with $\mathrm{Isom}(P)=1$ and $b_1\ge3$ | correct | Ganz's lemma (Belolipetsky–Lubotzky) gives $A/M$ of index $[\Delta:A]=[D:B]$ in $F_r$, and these indices are unbounded. So the rank $1+[D:B](r-1)$ is unbounded. |
| §3 centraliser, fibre preservation, $u=v_i=0$, $K=I$, $yx_i=\theta_i$ | correct | Künneth components of $g^*(\beta_i+st_i)$; $\deg g=\deg\sigma\cdot\langle yx_1x_2x_3,[X]\rangle$ because $\sigma^*\mathrm{vol}_P$ kills the $P$-components. |
| §3 $D(N,N)=\{0,1\}$ | correct | $y=ks$ with $k=\pm1$, and the degree is $1$. |
| §4 compatibility of several copies, including zero-degree copies | correct | The shared $B_P$ fixes the base projection and fibre matrix, and $B_Y$ centralises $B_P$. |
| §5 arithmetic gadget | correct | Formula (4) forces $s(B_i)=0$, $s(Z)=\delta=\pm1$, $E_r=c_1^{m_r}$, $[U_s,V_t]=c_1^{m_sm_t}$ and $m_{k_\ell}=\delta n_\ell$. Extra constraints on $t_2,t_3$ of $L_\ell$ only restrict homomorphisms; the realisations satisfy them. |
| §6 surgery and total degree | correct | Dimension 10 allows surgery on circles. $N$ is aspherical, so maps correspond to conjugacy classes of homomorphisms. The pinch to the wedge gives the signed sum of degrees. |

### (B2) Step table (dimension 9)

| Step | Verdict | Reason |
|---|---|---|
| §1 lattices, monodromies, clutching | correct | $T_1,T_2$ are commuting integral unipotents. The boundary monodromy is trivial, so clutching by the central circle is legitimate, even though $c_3$ itself is not monodromy-fixed; only the boundary matters. |
| §2 $D$ is a Lie cycle and is invariant | correct | The brackets $[U_1,A_i]$ and $[U_2,B_i]$ cancel in matching positions. The mixed term is the linear coefficient of $\bigwedge(B_i+zA_i)$, and $\det T=1$. |
| §2 class $b$, Thom realisation, surgery to $\pi_1M_0\cong\Lambda$ | correct | Standard. $B$ has dimension 19; $\alpha$ is a closed 10-form and $b$ its Poincaré dual in degree 9. |
| §3 cases 1 and 2, $\chi\sigma(r)=\chi\sigma(s_0)=0$, $c=0$, $\epsilon=ad'$ | correct | Re-derived, including the nilpotency-index argument ($(T_1^cT_2^{d'}-I)^2=9c^2J^2$). |
| §3 surface relation: third coordinate of $\phi(d_3)$ is $\epsilon$ | correct | Re-derived: $[h,\phi(u)]$ has third central coordinate $-\lambda t_3(h)$, so $t_3(h)=0$. The quotient by $\langle X_1,X_2,c_1,c_2\rangle$ is a Heisenberg group times a central extension with Euler number 1. |
| §3 sign: $d'=a^2=1$, $a\equiv1\pmod 3$ | correct | $T_1^aT_2^{b'}-I=3aJ+(a+\tfrac92a(a-1)+3b')J^2$. Its square is $9a^2J^2$; reduction mod 3 gives $I+J^2\equiv I+aJ^2$. |
| §4 degrees: $D(N,N)=\{0,1\}$ and $D(M_0,N)=k\mathbb Z$ | correct | The fibre determinant is $\lambda^4(\det B_0)^2=1$. The image of $D$ is $(3n-n)\cdot\lambda^4(\det B_0)^2=2n$, so the degree is $2nk_0\epsilon=kn$. |
| §5 and §6 bits and circuit | correct | $t=t^2$; a zero bit gives degree 0 and a one bit gives degree 1. If any summand has nonzero degree, the main frame is full. Every $a\in A$ is realised as $kn+r$ with $0\le r<k$. |

Dimension count: (B2) is 9-dimensional ($L_H$ of dimension 7 over a surface). (B1) is 10-dimensional ($P^3\times T^4$ base with $T^3$ fibre). Both counts are right. Ganz's 8-dimensional theorem covers only symmetric or one-signed sets, and its target depends on the set.

---

## New results

| # | Statement | Status |
|---|---|---|
| 1 | Derivation annihilation. If $\partial\nu$ is exact in $\Omega_R$, then $\theta(f(\nu))$ is exact for every CDGA $B$, every map $f:R\to B$ and every degree-0 derivation $\theta$ of $B$ commuting with $d$. In particular, a weight grading on $B$ sees only the weight-0 part of $[f(\nu)]$. | PROVED |
| 2 | CMV Theorem 5.2 is false: $\psi(\nu)=d\chi$ in CMV's $\mathcal B_{\mathcal M}$ with an explicit $\chi$. The same holds for CL A1, so CMV Theorem 5.4 fails for CL Examples I.1 and I.3, and CMV Conjecture 1.1 is false. [Update 2026-12-17: Theorem B, Theorem 6.4 and Corollaries 7.2, 7.4, 7.7 are false as well.] | PROVED |
| 3 | Products. For every $d=64i+208j$ with $i+j\ge1$ there is a simply connected closed smooth strongly inflexible $d$-manifold. Hence CL Question 1.1(2) (Gromov's finite question) has a negative answer in all these degrees, including every multiple of 16 that is at least 576. [Update 2026-12-17: superseded; every even d ≥ 36 and every d ≥ 106.] | PROVED |
| 4 | CL A2 (dimension 108) and A4 (dimension 228) also satisfy $[\partial\nu]=0$. Conditionally on this, item 3 extends to all multiples of 4 that are at least 572. | PROVED (update 2026-12-17: a uniform 21-term hand-checkable certificate now covers A1–A4) |
| 5 | Degree sets into $T$ are finite but not uniformly bounded: $D(\#_kT,T)\supseteq\{0,1,\dots,k\}$. | PROVED |
| 6 | Corollary of (B1): $\mathbb Z_{\le1}$, listed as open in Ganz and in Costoya–Muñoz–Valverde-Morales–Viruel, is a mapping degree set, with a fixed aspherical 10-dimensional target. | PROVED (given (B1)) |

### 1. Derivation annihilation

**Setting.** Let $R=(\Lambda V,d)$ be a Sullivan algebra and $\nu\in R^n$ a cocycle with $\partial\nu=dQ$ for some $Q\in\Omega_R^{n-1}$. Let $B$ be a commutative differential graded algebra over $\mathbb Q$, $f:R\to B$ a dga map and $\theta:B\to B$ a degree-0 derivation with $d\theta=\theta d$.

**Theorem.** $\theta(f(\nu))=d\,L(Q)$, where $L:\Omega_R\to B$ is the $R$-linear map with $L(r\,\dot v_i)=f(r)\,\theta(f(v_i))$.

**Proof.** $L$ is well defined because $\Omega_R$ is free on the $\dot v_i$.

The maps $L\circ\partial$ and $\theta\circ f$ are both degree-0 $f$-derivations $R\to B$, that is, $D(rs)=D(r)f(s)+f(r)D(s)$. They agree on generators, so they are equal.

$L$ is a chain map. Indeed,
$$L(d(r\dot v_i))=f(dr)\,\theta f(v_i)+(-1)^{|r|}f(r)\,L(\partial dv_i),$$
and $L(\partial dv_i)=\theta f(dv_i)=\theta d f(v_i)=d\theta f(v_i)$. So the right-hand side is $d\big(f(r)\theta f(v_i)\big)$.

Hence $\theta f(\nu)=L(\partial\nu)=L(dQ)=dL(Q)$. ∎

**Corollary (weights).** Suppose $B=\bigoplus_{w\in\mathbb Z}B_w$ with $B_wB_{w'}\subseteq B_{w+w'}$ and $dB_w\subseteq B_w$. Write $f(\nu)=\sum_wc_w$ with $c_w\in B_w$; each $c_w$ is a cocycle. Then $c_w=d\big(L(Q)_w/w\big)$ for every $w\neq0$, so $[f(\nu)]=[c_0]$. If the weight is positive in CMV's sense ($B_0=B^0$) and $n>0$, then $[f(\nu)]=0$.

*Proof.* Apply the Theorem to the Euler derivation $E(b)=wb$ for $b\in B_w$, and compare weight components, which $d$ preserves. ∎

Consequently, CMV's sufficient condition for non-strong-inflexibility (CMV Theorem A, which is their Theorem 3.6) can never be met by a Sullivan model with $[\partial\nu]=0$. By the note's §2 these are exactly the Poincaré duality models on which no degree-0 derivation acts nontrivially on the top class.

### 2. Explicit refutation of CMV Theorems 5.2 and 5.4

Let $\mathcal B_{\mathcal M}=\dot{\mathcal M}_{[2]}\otimes\Lambda(u_1,u_2,u_3)$ with $du_1=P_0+\dot P_1$, $du_2=P_1$, $du_3=\dot P_0$, and let $\psi(m)=m+\dot m$, $\psi(z)=u_1+u_2+u_3$ (CMV §4).

**Arkowitz–Lupton algebra.** Take $P_0=x_1^{15}+x_2^{12}$ and $P_1=x_1^4\gamma$. CMV's weight (their Proposition 2.11, extended to $\mathcal B_{\mathcal M}$) is:
- $\omega(x_1)=8$, $\omega(x_2)=10$, $\omega(y_1)=34$, $\omega(y_2)=36$, $\omega(y_3)=38$;
- every dotted generator has weight $2$ less than its undotted one;
- $\omega(u_1)=120$, $\omega(u_2)=122$, $\omega(u_3)=118$.

The differential preserves this weight. By the identity of the note's §3 (verified above), $\partial\nu=d(26P)$. Corollary 1 applied to $f=\psi$ gives
$$\chi=\tfrac1{208}\,L(26P)_{208}+\tfrac1{206}\,L(26P)_{206},\qquad d\chi=\psi(\nu)=x_1^{26}+26x_1^{25}\dot x_1 .$$
Here $\psi(\nu)$ has weight components $208$ and $206$ only. Hence $H^{208}(\psi)[\nu]=0$, contrary to the statement of CMV Theorem 5.2.

**CL A1.** The same argument with weights $2,4,10,12,14$, dotted generators shifted by $-2$, and $\omega(u_1)=36$, $\omega(u_2)=38$, $\omega(u_3)=34$ gives $\psi(\nu)=d\chi$ with $\chi=\tfrac1{64}L(16P)_{64}+\tfrac1{62}L(16P)_{62}$.

The explicit $\chi$ (51 terms each) was expanded and $d\chi=\psi(\nu)$ was checked exactly over $\mathbb Q$ (Enumeration-only data, item 1). That check is confirmation only; the proof is the Corollary combined with the hand-verified identities.

**The manifold statement.** The strong inflexibility of the manifolds (note §1) contradicts the manifold part of CMV Theorems 5.2 and 5.4 and CMV Conjecture 1.1 directly.

### 3. Products and the degrees in which Gromov's finite question fails

**Theorem.** Let $T_1,T_2$ be simply connected closed oriented manifolds with minimal models $R_1,R_2$ and top cocycles $\nu_1,\nu_2$ of even degree, such that $\partial\nu_k=dQ_k$ in $\Omega_{R_k}$. Then $T_1\times T_2$ has the same property. Hence it is strongly inflexible, with finitely many pullbacks of its top class to every finite complex.

**Proof.** $R_1\otimes R_2$ is a minimal model of $T_1\times T_2$, and $\nu_1\nu_2$ represents its top class. As dg modules, $\Omega_{R_1\otimes R_2}=\Omega_{R_1}\otimes R_2\oplus R_1\otimes\Omega_{R_2}$, and $\partial=\partial_1\otimes1+1\otimes\partial_2$. Then
$$\partial(\nu_1\nu_2)=dQ_1\cdot\nu_2+\nu_1\cdot dQ_2=d(Q_1\nu_2+\nu_1Q_2),$$
because $d\nu_k=0$ and $|\nu_1|$ is even. The Lemma of the note's §1 (audited correct above) applies. ∎

**Corollary.** By CL Theorem 6.8, simply connected closed smooth manifolds $T_{64}$ and $T_{208}$ with models A1 and A3 exist. Both satisfy the hypothesis, by the hand-verified identities. So for every $d=64i+208j$ with $i+j\ge1$, the manifold $T_{64}^{\,i}\times T_{208}^{\,j}$ is a simply connected closed smooth strongly inflexible $d$-manifold.

The note's §5 then gives a finite functorial seminorm on $H_d(-;\mathbb R)$ that equals $1$ on its fundamental class. This answers CL Question 1.1(2) negatively in degree $d$. Since $d=16(4i+13j)$ and the Frobenius number of $\{4,13\}$ is $35$, this covers every multiple of $16$ from $576$ on, together with $64,128,192,208,256,272,\dots$.

### 4. The other two Crowley–Löh examples (PARTIAL)

For CL A2 (degrees $4,6,17,19,21,59$, $dz=y^2w+x^{15}+y^{10}$, $\nu=y^{18}$) and CL A4 (degrees $10,12,41,43,45,119$, $dz=yw+x^{12}+y^{10}$, $\nu=y^{19}$), $\partial\nu$ is exact in $\Omega_R$. This was established only by exact linear algebra modulo $2^{61}-1$ over the full degree-$(n-1)$ part of $\Omega_R$ (Enumeration-only data, item 2).

**Missing step:** a rational certificate $P$, checkable by hand like those above. If it is supplied, the semigroup generated by $64,108,208,228$, which is $4\cdot\langle16,27,52,57\rangle$ with Frobenius number $142$, gives strongly inflexible simply connected manifolds in every dimension $4m$ with $m\ge143$, and Gromov's finite question fails in all those degrees.

### 5. No uniform bound

**Statement.** For $T$ as in the note and $k\ge1$, $D(\#_kT,T)\supseteq\{0,1,\dots,k\}$. Hence $\sup_MD(M,T)=\infty$, and the seminorm of the note's §5 satisfies $p([\#_kT])\ge k$.

**Proof.** Pinch $\#_kT\to\bigvee_kT$. Then map $j$ of the wedge summands by the identity and the other $k-j$ to the base point. The composite has degree $j$. ∎

So "finite for every source" is the strongest form available; the finiteness is necessarily source-dependent, as CMV already remark in their Introduction.

### 6. $\mathbb Z_{\le1}$ is a mapping degree set

$\mathbb Z_{\le1}$ is decidable, hence c.e., and contains $0$. By (B1), $\mathbb Z_{\le1}=D(X,N)$ for the fixed aspherical 10-manifold $N$ and a suitable closed oriented 10-manifold $X$. This answers the second part of Ganz Question 10.21 and the open case recorded in Ganz's Remark (attributed there to Costoya, Muñoz, Valverde-Morales and Viruel). The first part of that question is (B1) itself.

**Remarks on the requested (B) extensions.**
- Sets not containing $0$ never occur, because constant maps have degree $0$.
- C.e. cannot be replaced by anything narrower or wider: Löh–Uschold (cited in Ganz) show every $D(M,N)$ is c.e. Together with (B1), the degree sets $D(X,N)$ for this one fixed $N$ are exactly the c.e. sets containing $0$. By the DPRM theorem these are exactly the sets $\{0\}\cup\{t:\exists\,\bar y\ F(t,\bar y)=0\}$ with $F\in\mathbb Z[t,\bar y]$.
- A smaller dimension than 9 for an arbitrary c.e. set is not achieved here.

---

## Enumeration-only data

All programs are C++ and each runs in under one second. They use a common graded-commutative polynomial engine with exact 128-bit rational arithmetic.

1. **Identities.** For both models it checks, exactly over $\mathbb Q$:
   - $d^2=0$ on all twelve generators of $\Omega_R$, and $dw=0$;
   - $dP=y^{15}Y$ (A1) and $dP=x^{25}X$ (A3), using the note's $P$ verbatim, together with $\partial\nu=16\,y^{15}Y$ and $\partial\nu=26\,x^{25}X$;
   - in CMV's $\mathcal B_{\mathcal M}$: $d^2=0$, the weight homogeneity of $d$, and that $\psi$ is a chain map;
   - $d\chi=\psi(\nu)$ for the explicit 51-term $\chi$ of New result 2 (listed in the companion files ExplicitPrimitiveDimension208.txt and ExplicitPrimitiveDimension64.txt).

   Result: all TRUE, 0 failures.
2. **Exactness modulo a prime.** Linear algebra modulo $2^{61}-1$ over the full degree-$(n-1)$ parts, without using the note's $P$:
   - for A1, A2, A3 and A4, $\nu$ is not exact in $R$, while $\partial\nu$ is exact in $\Omega_R$;
   - control: for the $\mathbb{CP}^2$ model $\Lambda(x,y)$ with $dy=x^3$, $\partial(x^2)$ is not exact, as Euler-weight flexibility predicts.
3. **Hypothesis (3) of CMV.** The element $x_1^{15}\dot\gamma$ (A3) lies in $(P_0,\dot P_0,P_1)+\operatorname{im}d$, and so does the analogous $x_2^{9}\dot\gamma$ (A1). So CMV's hypothesis (3) fails.
4. **Rigid classes.** For each degree $d$, the dimension of the kernel of $[\partial]:H^d(R)\to H^d(\Omega_R)$. In A1–A4 the only nonzero kernel is in the top degree, of dimension 1. No lower-degree class of these models yields a finite functorial seminorm by this method. Total Betti sums: A1 119, A2 111, A3 119, A4 99.
5. **The torus cycle.** Identity (3) of (B1): the computed $D_1,D_2,D_3$ coincide with the displayed ones (with $U_0$ expanded), and $\sum_jD_j=0$.
6. **Frobenius numbers.** Frobenius numbers: 35 for $\{4,13\}$ and 142 for $\{16,27,52,57\}$.

---

## Open questions

1. **Smallest degree.** What is the least $d$ for which some finite functorial seminorm on $H_d(-;\mathbb R)$ is nonzero on a class of a simply connected space? CL show $d\ge7$; the work above gives $d\le64$. [Update 2026-12-17: now $8\le d\le36$.] A cocycle $u$ of degree $d<64$ with $0\ne[u]$ and $[\partial u]=0$, in any simply connected Sullivan algebra, would lower the bound: the note's Lemma applies to any such $u$, and the realisation of $R$ is a simply connected space. Item 4 shows that A1–A4 have none.
2. **Converse of the criterion.** [Partly answered 2026-12-17: rational inflexibility is equivalent to $[\partial\nu]=0$; a 729-dimensional example is inflexible but its model is not rationally inflexible, and whether it is strongly inflexible is open.] Let $R$ be a simply connected Poincaré duality minimal model with $[\partial\nu]\ne0$. Equivalently, some rational degree-0 derivation $\theta$ has $\theta[\nu]=c[\nu]$ with $c\neq0$. Must every manifold with model $R$ fail to be strongly inflexible?
   - The degree character of the algebraic group $\mathrm{Aut}(R)$ is then nontrivial on the identity component. Since $\mathrm{Aut}(R)(\mathbb Q)$ is dense, it gives rational self-equivalences of infinitely many degrees, and a $\mathbb Q$-split one-parameter subgroup with $\chi(\lambda(t))=t^k$, $k\ne0$.
   - The missing step is to produce integral maps of unbounded degree from a fixed closed source when the induced grading is not positive.
3. Hand-checkable certificates $P$ for CL A2 and A4 (New result 4). [Answered 2026-12-17: one uniform 21-term certificate.]
4. **Further CMV examples.** Is the Costoya–Viruel example (CMV §6, built on A3) strongly inflexible? Is Amann's example (CMV Remark 5.5)? Both have explicit models, and the test $[\partial\nu]=0$ is a finite computation. [Answered 2026-12-17: yes, both are strongly inflexible, as is every simply connected manifold with rationally inflexible model.]
5. **Explicit bounds.** For $T$ as in the note and a closed $M$, bound $\max\lvert D(M,T)\rvert$ explicitly in terms of the Betti numbers of $M$ in degrees $2,4,9,11,13,35,64$. The proof given is by real algebraic geometry and yields no explicit bound. [Answered 2026-12-17: an explicit bound in terms of Betti numbers is now proved.]
6. **Dimension in (B).** Is there a fixed aspherical target realising all c.e. sets containing $0$ in dimension 8 or less? Ganz achieves 8 only for symmetric or one-signed sets and with a set-dependent target. Do symmetric c.e. sets occur in dimension below 8 (Ganz Question 10.21, third part)?
