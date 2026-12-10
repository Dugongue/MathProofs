# Rigidity of intersecting brane spectra on the torus

Status: written proof, not independently audited. Every statement carries a label PROVED / OPEN.

## 1. Setting and the decision problems

### 1.1 Lattice data

For each torus $i\in\{1,2,3\}$ let $\omega(v,w)=\det(v,w)$ on $\mathbb Z^2$, wrapping vectors $v=(n,m)$. The orientifold reflection acts by an involution $r_i\in GL_2(\mathbb Z)$ with $\det r_i=-1$:

- untilted torus: $r(n,m)=(n,-m)$;
- tilted torus: $r(n,m)=(n,-n-m)$ (equivalently $\tilde m\mapsto-\tilde m$ with $\tilde m=m+n/2$).

Put $\Lambda=\mathbb Z^2\otimes\mathbb Z^2\otimes\mathbb Z^2\cong\mathbb Z^8$, $\Omega=\omega\otimes\omega\otimes\omega$ (alternating, unimodular) and $R=r_1\otimes r_2\otimes r_3$. Then $R^2=1$ and $\Omega(Rx,Ry)=-\Omega(x,y)$, and $S(x,y):=\Omega(x,Ry)$ is symmetric: $\Omega(y,Rx)=\Omega(R^2y,Rx)=-\Omega(Ry,x)=\Omega(x,Ry)$.

A *factorizable brane* is $x=v^1\otimes v^2\otimes v^3$ with every $v^i\in\mathbb Z^2$ primitive. Anti-branes are the classes $-x$, again factorizable (replace $v^1$ by $-v^1$). The O6 class is a fixed vector $O\in\Lambda\otimes\mathbb Q$ with $RO=O$; on $T^6/\Omega R$ it is a rational multiple of $o_1\otimes o_2\otimes o_3$, $o_i$ the primitive $r_i$-fixed vector ($o=(1,0)$ untilted, $o=(2,-1)$ tilted); on $T^6/(\mathbb Z_2\times\mathbb Z_2)$ (bulk branes) it is a sum of four decomposable classes, one per O6 kind. K-theory probes are finitely many fixed classes $p_1,\dots,p_t$.

All conventions are those of [BKL], [AFIRU], [IMR], [CSU], [BCLS], [GBHLW].

### 1.2 Physics dictionary

A stack $a$ is a pair $(N_a,x_a)$, $N_a\ge1$, $x_a$ factorizable. Intersection numbers: $I_{ab}=\Omega(x_a,x_b)=\prod_i\omega(v_a^i,v_b^i)$, $I_{ab'}=\Omega(x_a,Rx_b)$, $I_{aa'}=\Omega(x_a,Rx_a)$, $I_{aO}=\Omega(x_a,O)$. The chiral spectrum of $\prod_a U(N_a)$ (left-handed positive) is

| representation | multiplicity |
|---|---|
| $(N_a,\bar N_b)$ | $I_{ab}$ |
| $(N_a,N_b)$ | $I_{ab'}$ |
| $\mathrm{Sym}_a$ | $\tfrac12(I_{aa'}-I_{aO})$ |
| $\mathrm{Anti}_a$ | $\tfrac12(I_{aa'}+I_{aO})$ |

RR tadpole: $\sum_aN_a(x_a+Rx_a)=4O$. K-theory: $\sum_aN_a\Omega(x_a,p_j)\in2\mathbb Z$ for all $j$.

### 1.3 The problems

**UV$(\mathfrak G)$** (the perturbative chiral spectrum). Fixed: the geometry $\mathfrak G=(r_1,r_2,r_3,O,p_1,\dots,p_t)$. Input: $k$, ranks $N_1,\dots,N_k$, and the multiplicities of every representation in the table (for $N_a=1$ only $\mathrm{Sym}_a$ exists). Question: do factorizable $x_1,\dots,x_k$ exist with exactly this spectrum, the tadpole and the K-theory conditions?

This is the standard datum of intersecting-brane model building: the published tables of such models list exactly these multiplicities with all $U(1)$ charges. Anti-branes are allowed (non-supersymmetric setting); tachyons and NSNS tadpoles are not part of the problem.

**HY$(\mathfrak G)$** (low-energy spectrum with observed hypercharge). Same geometry. Input: ranks $N_a$ and rational hypercharge coefficients $y_a$; the observed group is $G_{\rm obs}=\prod_{N_a\ge2}SU(N_a)\times U(1)_Y$ with $Y=\sum_ay_aQ_a$. Data: for each irreducible complex representation $\rho$ of $G_{\rm obs}$, its net chirality $\chi(\rho)$, obtained by restricting every UV sector to $G_{\rm obs}$. Constraints: tadpole, K-theory, masslessness of $Y$, i.e. $\sum_ay_aN_a(x_a-Rx_a)=0$ ([IMR], [GBHLW]). Variants: HY$_{\rm fact}$ (all stacks factorizable) and HY$_{\rm mix}$ (stacks with $N_a\ge2$ factorizable, $U(1)$ stacks arbitrary classes in $\Lambda$).

Both problems are in $\Sigma^0_1$ (search over wrapping numbers).

## 2. UV data are a complete Gram matrix

**Lemma 2.1 (PROVED).** Let $\mathcal F=(x_1,Rx_1,\dots,x_k,Rx_k,O)$. From a UV input and the tadpole, the full $\Omega$-Gram matrix $G$ of $\mathcal F$ is computable, and a configuration has the prescribed spectrum and satisfies the tadpole iff its Gram matrix is $G$ and it satisfies the tadpole.

*Proof.* $\Omega(x_a,x_b)=I_{ab}$, $\Omega(x_a,Rx_b)=I_{ab'}$, $\Omega(Rx_a,Rx_b)=-I_{ab}$, $\Omega(Rx_a,x_b)=-\Omega(x_b,Rx_a)=-I_{ab'}$ (symmetry of $S$), $\Omega(x_a,O)=I_{aO}$, $\Omega(Rx_a,O)=\Omega(Rx_a,RO)=-I_{aO}$, $\Omega(O,O)=0$. For $N_a\ge2$ both $\mathrm{Sym}_a$ and $\mathrm{Anti}_a$ are given, hence $I_{aa'}$ and $I_{aO}$. For $N_a=1$ pair the tadpole with $x_a$:
$$4I_{aO}=\sum_{b\ne a}N_b(I_{ab}+I_{ab'})+N_aI_{aa'},$$
and with $I_{aa'}-I_{aO}=2\,\mathrm{Sym}_a$ this gives $(4-N_a)I_{aa'}=\sum_{b\ne a}N_b(I_{ab}+I_{ab'})+8\,\mathrm{Sym}_a$, which determines $I_{aa'}$ as $N_a=1\ne4$. Conversely the spectrum is a function of $G$. ∎

Consequence. Every pair of stacks is prescribed, twice. The equations are single pairings equal to constants: no linear combinations of pairings occur and no pair is free. This is the reverse of the input format of Manin's Conjecture 7.2 (proved in [Hex]), which needs sums of pairings and unprescribed pairs, so that theorem has no direct use for UV data. For arbitrary integral classes the complete pattern makes the problem decidable (Theorem D1 in [PriorArtAndRulesForBraneLandscapeDecidability](../PriorArtAndRulesForBraneLandscapeDecidability/)). For factorizable branes the rank-one constraint is the only non-linear ingredient. The rest of this note analyses it.

## 3. Rigidity of complete Gram data

**Lemma 3.1 (rigidity; PROVED).** Let $V$ be a finite-dimensional $\mathbb Q$-space with a non-degenerate alternating form $\Omega$, and $y_1,\dots,y_n\in V$ with Gram matrix $G$. Let $\rho=\operatorname{rank}G$ and choose $I\subseteq[n]$, $|I|=\rho$, with $\det G_{II}\ne0$. (A principal minor of order $\rho$ that does not vanish exists for every skew-symmetric matrix.) Put $N=\operatorname{span}(y_i)_{i\in I}$ and $c_j=G_{jI}G_{II}^{-1}$. Then:

1. $V=N\oplus N^\perp$;
2. $y_j=\sum_{i\in I}c_{ji}y_i+\kappa_j$ with $\kappa_j\in N^\perp$;
3. $\Omega(\kappa_j,\kappa_l)=0$ for all $j,l$, so $K:=\operatorname{span}(\kappa_j)$ is totally isotropic and $\dim K\le(\dim V-\rho)/2$.

Conversely, if $z_1,\dots,z_n$ satisfy $\operatorname{Gram}(z_I)=G_{II}$ and $z_j-\sum_ic_{ji}z_i$ lies in a totally isotropic subspace of $\operatorname{span}(z_I)^\perp$ for all $j$, then $\operatorname{Gram}(z)=G$.

*Proof.* $\Omega|_N$ has Gram matrix $G_{II}$, which is invertible, so (1) holds. Let $\pi_j=\sum_ic_{ji}y_i$. For $l\in I$, $\Omega(\pi_j,y_l)=\sum_ic_{ji}G_{il}=(c_jG_{II})_l=G_{jl}=\Omega(y_j,y_l)$, so $\kappa_j=y_j-\pi_j\in N^\perp$, which gives (2). Since $\kappa_j\perp N$, $\Omega(y_j,y_l)=\Omega(\pi_j,\pi_l)+\Omega(\kappa_j,\kappa_l)$ and $\Omega(\pi_j,\pi_l)=c_jG_{II}c_l^{T}=G_{jI}G_{II}^{-1}G_{Il}$. So $\Omega(\kappa_j,\kappa_l)$ is the $(j,l)$ entry of the Schur complement $G/G_{II}$. It vanishes because $\operatorname{rank}G=\operatorname{rank}G_{II}$. A totally isotropic subspace of the non-degenerate space $N^\perp$ has dimension at most $\frac12\dim N^\perp$. The converse is the same computation read backwards. ∎

**Theorem 3.2 (star normal form of UV; PROVED).** Fix $\mathfrak G$. From a UV input compute $G$ (Lemma 2.1), $\rho$, an index set $I\subseteq\mathcal F$ as in Lemma 3.1, and an integer $D\ne0$ with $D\,c_j\in\mathbb Z^{\rho}$ for all $j$ and $DO\in\Lambda$. Let $A^*$ be the set of stacks $a$ with $x_a$ or $Rx_a$ in $I$ ($|A^*|\le\rho\le8$). The instance is solvable iff for some $s\le(8-\rho)/2$ the following system has an integer solution.

*Hub unknowns:* wrapping numbers $w_a\in\mathbb Z^6$ and Bezout witnesses for $a\in A^*$; vectors $k_1,\dots,k_s\in\Lambda$; coefficient vectors $\lambda(y)\in\mathbb Z^s$ for the members $y$ of $\mathcal F$ belonging to $A^*$ or equal to $O$; aggregates $\Gamma^{+},\Gamma^{x}\in\mathbb Z^s$; one parity witness per probe.

*Private unknowns of a stack $a\notin A^*$:* $w_a\in\mathbb Z^6$, Bezout witnesses, $\lambda(x_a),\lambda(Rx_a)\in\mathbb Z^s$.

Write $x(w)=\bigotimes_i(n^i,m^i)$, $y_i(H)$ for the hub value of $y_i$ ($i\in I$), and $\pi(y)=\sum_{i\in I}c_i(y)\,y_i(H)$. The equations are:

- (H1) $\operatorname{Gram}(y_I(H))=G_{II}$;
- (H2) $\Omega(k_t,k_u)=0$ and $\Omega(k_t,y_i(H))=0$ for all $t,u,i$;
- (H3) $D\,y=D\,\pi(y)+\sum_t\lambda_t(y)k_t$ for every member $y$ of $\mathcal F$ of a hub stack, and for $y=O$;
- (H4) tadpole: $\sum_{a\in A^*}N_a(x(w_a)+Rx(w_a))+\sum_{a\notin A^*}N_a(\pi(x_a)+\pi(Rx_a))+D^{-1}\sum_t\Gamma^+_tk_t=4O$;
- (H5) K-theory: $\sum_{a\in A^*}N_a\Omega(x(w_a),p_j)+\sum_{a\notin A^*}N_a\Omega(\pi(x_a),p_j)+D^{-1}\sum_t\Gamma^x_t\Omega(k_t,p_j)\in2\mathbb Z$;
- (S$_a$) for $a\notin A^*$: $D\,x(w_a)=D\,\pi(x_a)+\sum_t\lambda_t(x_a)k_t$ and $D\,Rx(w_a)=D\,\pi(Rx_a)+\sum_t\lambda_t(Rx_a)k_t$, together with primitivity of each $(n_a^i,m_a^i)$;
- (G) $\sum_{a\notin A^*}N_a(\lambda(x_a)+\lambda(Rx_a))=\Gamma^+$ and $\sum_{a\notin A^*}N_a\lambda(x_a)=\Gamma^x$.

The hub has at most $99$ integers. Each private block has at most $20$. All equations have degree at most $6$. The private blocks of different stacks interact only through the single aggregate linear condition (G), which has at most $8$ scalar components.

*Proof.* ($\Rightarrow$) Given a solution, apply Lemma 3.1 to $\mathcal F$ in $V=\Lambda\otimes\mathbb Q$. Let $K$ be the span of all $\kappa(y)$, $s=\dim K$, and $k_1,\dots,k_s$ a basis of the lattice $K\cap\Lambda$. Since $D\pi(y)\in\Lambda$ and $Dy\in\Lambda$, we get $D\kappa(y)\in K\cap\Lambda$, so $D\kappa(y)=\sum_t\lambda_t(y)k_t$ with integer $\lambda$. (H1)–(H3) and (S$_a$) are then Lemma 3.1. (H4), (H5) and (G) come from substituting $y=\pi(y)+D^{-1}\sum_t\lambda_t(y)k_t$ into the tadpole and K-theory conditions. Note that $\sum_{a\notin A^*}N_a\pi(x_a)$ is a fixed rational combination of hub vectors.
($\Leftarrow$) Set $x_a=x(w_a)$. By (H2) the vectors $\kappa(y):=y-\pi(y)=D^{-1}\sum\lambda_t(y)k_t$ lie in the totally isotropic space $\operatorname{span}(k_t)\subseteq\operatorname{span}(y_I)^\perp$. By (H1) and the converse half of Lemma 3.1 the Gram matrix of $\mathcal F$ is $G$, so the spectrum is right (Lemma 2.1). (H4) with (G) is the tadpole, (H5) with (G) is K-theory, and primitivity is imposed.
Count: with $\rho+2s\le8$, a hub stack needs at most $6+6+2s$ integers, the $k_t$ need $8s$, plus $s$ for $\lambda(O)$, $2s$ aggregates and $3$ parity witnesses; the maximum over $\rho$ is $99$, at $\rho=8$. A private block needs $6+6+2s\le20$. The Gram equations (H1) are products of three $2\times2$ determinants of products of wrapping numbers, so their degree is at most $6$. ∎

**Remark 3.3 (what rigidity does and does not exclude).** Theorem 3.2 shows that all unknowns shared between stacks form a hub of bounded size, independent of $k$. Everything else is private and isotropic. A reduction from Hilbert's tenth problem therefore cannot use the usual gadget style, where an unbounded number of shared unknowns is wired through bounded-arity relations. It would have to place a universal-polynomial instance in the bounded hub. This does **not** prove decidability. By Jones' universal pair $(58,4)$, cubic systems in $116$ unknowns are already undecidable as their coefficients vary (write a quartic $P=\sum_ix_iR_i+P_{\le3}$ and introduce $v_i=R_i(x)$). So a bounded hub can in principle carry universality. What the theorem gives is the location of all unbounded freedom, which the next section makes explicit.

## 4. Decoupling and finiteness

**Lemma 4.1 (eigencoordinates; PROVED).** On each torus put $(p,q)=(n,m)$ if untilted and $(p,q)=(n,n+2m)$ if tilted. Then $r$ acts as $(p,q)\mapsto(p,-q)$, and with $\kappa=1$ (untilted) or $\kappa=\tfrac12$ (tilted):
$$\omega(v,w)=\kappa(p_vq_w-q_vp_w),\quad \omega(v,rw)=-\kappa(p_vq_w+q_vp_w),\quad \omega(v,rv)=-2\kappa p_vq_v,\quad \omega(v,o)=-q_v .$$
All four quantities are integers.

*Proof.* Tilted case: $r(n,m)=(n,-n-m)$ gives $q'=n+2(-n-m)=-q$. Also $p_vq_w-q_vp_w=n_v(n_w+2m_w)-(n_v+2m_v)n_w=2(n_vm_w-m_vn_w)$. The rest is direct, with $o=(2,-1)$, $(p_o,q_o)=(2,0)$. ∎

**Theorem 4.2 (decoupling; PROVED).** On $T^6/\Omega R$ (any tilts) a UV instance is solvable iff one of finitely many computable systems of the following shape is solvable. There are three *independent* single-torus systems, each consisting of single-term equations $\omega(v_a,v_b)=c$, $\omega(v_a,rv_b)=c$, $\omega(v_a,rv_a)=c$, $\omega(v_a,o)=c$ for prescribed pairs and stacks, with $|c|$ bounded by the input. They are coupled only by
- four trilinear tadpole equations $\sum_aN_ap_a^1p_a^2p_a^3=\tau_0$ and $\sum_aN_ap_a^iq_a^jq_a^k=\tau_i$ ($\{i,j,k\}=\{1,2,3\}$), and
- the trilinear parity conditions from K-theory (each probe is decomposable).

On $T^6/(\mathbb Z_2\times\mathbb Z_2)$ the same holds with one extra equation per stack, $\sum_{\ell=1}^4\prod_i\omega(v_a^i,o_{\ell,i})=c_a$, because $O$ is a sum of four decomposable classes.

*Proof.* Each of $I_{ab},I_{ab'},I_{aa'}$, and on $T^6/\Omega R$ also $I_{aO}$, is a product over $i$ of an integer single-torus quantity (Lemma 4.1). A prescribed value $c\ne0$ admits finitely many factorizations $c=f_1f_2f_3$ in integers; a prescribed $0$ means that some factor vanishes. Choosing one alternative for every datum gives the disjunction. The tadpole and the probe pairings are linear in $x_a$. In the $(p,q)$-eigenbasis of $\Lambda$ the even part of $x_a$ has the coordinates $p^1p^2p^3$ and $p^iq^jq^k$. ∎

**Theorem 4.3 (pair bound; PROVED).** If $I_{ab}\ne0$ and $I_{ab'}\ne0$, then on every torus $(p_aq_b,\;q_ap_b)\ne(0,0)$ and $|p_aq_b|,|q_ap_b|\le C_{ab}:=|I_{ab}|+|I_{ab'}|$.

*Proof.* Every factor of a nonzero product of integers has absolute value at most the absolute value of the product. So $d=\omega(v_a,v_b)$ and $s=\omega(v_a,rv_b)$ satisfy $0<|d|\le|I_{ab}|$ and $0<|s|\le|I_{ab'}|$. By Lemma 4.1, $p_aq_b=(d-s)/2\kappa$ and $q_ap_b=-(d+s)/2\kappa$, and $\kappa\ge\frac12$. If both vanished then $d=0$. ∎

**Theorem 4.4 (triangle finiteness; PROVED).** Let $H$ be the graph on stacks with an edge $ab$ iff $I_{ab}I_{ab'}\ne0$. If stack $a$ lies in a triangle $abc$ of $H$, then $|n_a^i|,|m_a^i|\le C:=\max(C_{ab},C_{ac},C_{bc})$ on every torus. If every stack lies in a triangle of $H$, the instance has finitely many solutions, all with windings at most $\max_{a\ne b}C_{ab}$, and solvability is decidable by search.

*Proof.* Fix a torus. Suppose $p_a\ne0$. If $q_b=q_c=0$, then $\omega(v_b,v_c)=\kappa(p_bq_c-q_bp_c)=0$, contradicting $I_{bc}\ne0$. So $p_aq_b\ne0$ or $p_aq_c\ne0$, and $|p_a|\le C$ by Theorem 4.3. Symmetrically, $q_a\ne0$ forces $p_b\ne0$ or $p_c\ne0$, hence $|q_a|\le C$. Finally $n=p$, and $m=q$ or $m=(q-p)/2$. ∎

**Theorem 4.5 (self bound; PROVED).** If $I_{aa'}\ne0$ then $|p_a^iq_a^i|\le|I_{aa'}|$ with $p_a^iq_a^i\ne0$ on every torus, so stack $a$ has finitely many possible wrappings. If $I_{aa'}=0$, then on some torus $v_a^i$ is $\pm$ the $r_i$-fixed or $\pm$ the $r_i$-anti-fixed primitive vector.

*Proof.* $I_{aa'}=\prod_i(-2\kappa_ip_a^iq_a^i)$ by Lemma 4.1. ∎

**Corollary 4.6 (where infinity lives; PROVED).** In any infinite set of solutions of a UV instance, some stack has $I_{aa'}=0$, lies on no triangle of $H$, and on some torus lies along a fixed or anti-fixed direction of $r_i$. Infinite solution sets do occur. The one-stack instance $N=16$ on untilted $T^6/\Omega R$ with all multiplicities $0$ is solved by $x=(1,t)\otimes(1,0)\otimes(1,0)$ for every $t\in\mathbb Z$: the tadpole components are $n^1n^2n^3=1$, the mixed components vanish since $m^2=m^3=0$, and $I_{aa'}=I_{aO}=0$. Pairs alone do not bound: $v_a=(0,1)$, $v_b=(1,t)$ give $p_aq_b=0$ and $q_ap_b=1$ for all $t$.

## 5. Low-energy data

**Proposition 5.1 (PROVED; standard).** At most four $U(1)$ combinations become massive. The masslessness condition for $\sum_ah_aQ_a$, namely $\sum_ah_aN_a(x_a-Rx_a)=0$ ([IMR], [GBHLW]), takes values in the odd part of $\Lambda$, which has rank $4$. So with more than four $U(1)$ stacks the assumption "all $U(1)$s massive" is inconsistent. Two UV sectors merge at low energy only if their charges agree under every massless $U(1)$, which is a non-generic condition on the configuration.

**Proposition 5.2 (coarse non-abelian spectrum is still complete; PROVED).** Suppose the data are the net chiralities under $\prod_{N_a\ge2}SU(N_a)$ alone, with all $U(1)$ charges forgotten, and every non-abelian stack has $N_a=2$ or $N_a\ge5$. Then the data are equivalent to the Gram matrix of $\mathcal F'=\{x_a,Rx_a:N_a\ge5\}\cup\{x_b+Rx_b:N_b=2\}\cup\{O\}$ together with the tadpole. Hence Lemma 3.1 and the star normal form apply verbatim.

*Proof.* $(N_a,2_b)$ collects $I_{ab}+I_{ab'}=\Omega(x_a,x_b+Rx_b)$. $(2_b,2_{b'})$ and $(2_b)$ are real or pseudo-real and carry no chiral index. The fundamental of $SU(N_a)$ collects $\sum_{N_c=1}(I_{ac}+I_{ac'})=\Omega\big(x_a,4O-\sum_{N_b\ge2}N_b(x_b+Rx_b)\big)$ by the tadpole. For $N_a\ge5$, $\mathrm{Sym}_a$ and $\mathrm{Anti}_a$ are distinct complex representations, which gives $I_{aa'}$ and $I_{aO}$. Even vectors pair to zero: $\Omega(u,u')=-\Omega(u,u')$ for $u,u'$ in the $+1$ eigenspace of $R$. So every entry of $\operatorname{Gram}(\mathcal F')$ is determined. ∎

For $N_a\in\{3,4\}$ one scalar per stack is lost: $\Lambda^2\mathbf3=\bar{\mathbf3}$ merges with antifundamentals, and $\Lambda^2\mathbf4$ is real.

## 6. Transfer theorem for the hypercharge model

**Lemma 6.1 (class sums; PROVED).** In HY, for $y\in\mathbb Q$ let $C_y=\{c:N_c=1,\ y_c=y\}$ and $P_y=\sum_{c\in C_y}x_c$. All net chiralities $\chi(\rho)$, the tadpole, the K-theory conditions and the masslessness of $Y$ depend on the $U(1)$ stacks only through the vectors $P_y$.

*Proof.* Take $c\in C_y$.
(i) With $N_a\ge2$: $I_{ac}$ copies of $(N_a)_{y_a-y}$ and $I_{ac'}$ copies of $(N_a)_{y_a+y}$. Summed over $C_y$ this gives $\Omega(x_a,P_y)$ and $\Omega(x_a,RP_y)$.
(ii) $c\in C_y$, $d\in C_z$, $y\ne z$: $(1)_{y-z}$ and $(1)_{y+z}$ with totals $\Omega(P_y,P_z)$ and $\Omega(P_y,RP_z)$.
(iii) $c\ne d\in C_y$: $I_{cd}$ copies of $(1)_0$, which is real and carries no index, and $I_{cd'}$ copies of $(1)_{2y}$.
(iv) $\mathrm{Sym}_c$ gives $(1)_{2y}$; $\mathrm{Anti}_c$ does not exist.
The total of (iii) and (iv) in $(1)_{2y}$ is
$$\sum_{c<d}\Omega(x_c,Rx_d)+\tfrac12\sum_c(\Omega(x_c,Rx_c)-\Omega(x_c,O))=\tfrac12\big(\Omega(P_y,RP_y)-\Omega(P_y,O)\big)$$
by the symmetry of $S$. (For $y=0$, (iii) and (iv) lie in the trivial representation.) Each $\chi(\rho)$ is a sum of such terms. The tadpole, the probe pairings and $\sum y_aN_a(x_a-Rx_a)$ are linear in the $x_c$. ∎

**Lemma 6.2 (PROVED).** For every $m\ge16$, every $P\in\Lambda$ is a sum of exactly $m$ factorizable classes with primitive factors.

*Proof.* With $e_1=(1,0)$, $e_2=(0,1)$ and $\{i,i'\}=\{1,2\}$:
$$x\,e_i\otimes e_j\otimes e_k=(xe_i+e_{i'})\otimes e_j\otimes e_k+(-e_{i'})\otimes e_j\otimes e_k,$$
and both first factors are primitive. This writes $P=\sum P_{ijk}\,e_i\otimes e_j\otimes e_k$ with $16$ terms. Pairs $\pm e_1\otimes e_1\otimes e_1$ add $2$. Replacing $(-e_2)\otimes e_1\otimes e_1$ by $(-e_1-e_2)\otimes e_1\otimes e_1+e_1\otimes e_1\otimes e_1$ adds $1$. ∎

**Theorem 6.3 (transfer; PROVED).** For HY instances in which every class $C_y$ has at least $16$ members, HY$_{\rm fact}$ and HY$_{\rm mix}$ have the same answer. HY$_{\rm mix}$ does not depend on the sizes $|C_y|\ge2$. Hence enlarging every $U(1)$ class to $\max(16,|C_y|)$ stacks of the same hypercharge is a computable many-one reduction HY$_{\rm mix}\le$ HY$_{\rm fact}$, and HY$_{\rm fact}$ (restricted to classes of size $\ge16$) $\le$ HY$_{\rm mix}$ trivially. In particular HY$_{\rm mix}$ is $\Sigma^0_1$-hard iff HY$_{\rm fact}$ is.

*Proof.* By Lemma 6.1 a configuration's status depends on the $U(1)$ stacks only through $(P_y)$. In HY$_{\rm mix}$ every family $(P_y)$ is attainable once $|C_y|\ge2$: take one arbitrary class and complete with differences and $\pm$ pairs. In HY$_{\rm fact}$ every family is attainable once $|C_y|\ge16$, by Lemma 6.2. Adding stacks of hypercharge $y$ changes neither $G_{\rm obs}$ nor the list of data. ∎

So in the hypercharge model, factorizability costs nothing: the question becomes the arbitrary-class question on the $8$-dimensional bulk lattice with the pairing $\Omega$ between the $R$-even and $R$-odd parts (the dot product on $\mathbb Z^4$). That is precisely the setting of Manin's Conjecture 7.2 [Hex]. Whether the hypercharge label structure realises enough Manin systems is OPEN. The difficulty is that every pair of distinct hypercharge classes is visible in some label, so unprescribed pairs must be manufactured from merging.

## 7. Summary of status

| Statement | Status |
|---|---|
| UV data = complete Gram matrix of $\{x_a,Rx_a\}\cup\{O\}$ (Lemma 2.1) | PROVED |
| Rigidity lemma and star normal form, hub $\le99$, private blocks $\le20$, one aggregate condition (3.1, 3.2) | PROVED |
| Decoupling into three single-torus single-term systems plus trilinear tadpole and parity (4.2) | PROVED |
| Pair bound, triangle finiteness, self bound; infinite families need zero multiplicities (4.3–4.6) | PROVED |
| At most 4 massive $U(1)$s; coarse $SU(N)$ spectrum still a complete pattern (5.1, 5.2) | PROVED |
| Hypercharge model: factorizable $\equiv$ arbitrary bulk classes (6.3) | PROVED |
| UV realisability with factorizable branes is $\Sigma^0_1$-complete | OPEN |
| UV realisability with factorizable branes is decidable | OPEN |
| Hypercharge model (factorizable or bulk classes) is $\Sigma^0_1$-complete | OPEN |
| Manin 7.2 for $\det$ on $\mathbb Z^2$ as the engine for UV data | KILLED (no sums, no free pairs) |

## References

- [AFIRU] G. Aldazabal, S. Franco, L. E. Ibáñez, R. Rabadán, A. M. Uranga, hep-th/0011073.
- [BGKL] R. Blumenhagen, L. Görlich, B. Körs, D. Lüst, hep-th/0007024.
- [BKL] R. Blumenhagen, B. Körs, D. Lüst, hep-th/0012156.
- [BCLS] R. Blumenhagen, M. Cvetič, P. Langacker, G. Shiu, hep-th/0502005.
- [CSU] M. Cvetič, G. Shiu, A. M. Uranga, hep-th/0107143, hep-th/0107166.
- [GBHLW] F. Gmeiner, R. Blumenhagen, G. Honecker, D. Lüst, T. Weigand, hep-th/0510170.
- [IMR] L. E. Ibáñez, F. Marchesano, R. Rabadán, hep-th/0105155.
- [U] A. M. Uranga, hep-th/0011048 (K-theory probes).
- [DT] M. R. Douglas, W. Taylor, hep-th/0606109.
- [Man] F. Manin, Rational homotopy type and computability, arXiv:2007.10632 (Conjecture 7.2).
- [Hex] Proof of Manin's Conjecture 7.2, arXiv:2612.00484.
- [J] J. P. Jones, Universal Diophantine equation, J. Symbolic Logic 47 (1982).
