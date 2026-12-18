# Degree growth, rigid codegree and functorial semi-norms for simply connected targets

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Rigid codegree bound.** For a simply connected closed Riemannian $n$-manifold $T$, define $\kappa(T)$ as the least $k$ such that $[\nu]=\sum_j a_jr_j$ with every $r_j$ infinitesimally rigid and every $\lvert a_j\rvert\le k$. Then for every closed oriented Riemannian $n$-manifold $M$, $\mathrm{Deg}_L(M,T)\le C_{M,T}\,L^{\kappa(T)}$ for $L\ge1$. | PROVED |
| 2 | **Properties of $\kappa$.** (a) $\kappa(T)=0$ iff $T$ is rationally inflexible, and otherwise $2\le\kappa(T)\le n$. (b) If the model has a positive weight then $\kappa(T)=n$. (c) If a weight $E$ gives $[\nu]$ weight $w\ne0$, then $\kappa(T)\ge\min\{k\ge1: H^k(R)_w\ne0\}$. (d) $\kappa$ does not increase under maps of nonzero degree. (e) $\kappa(T_1\times T_2)\le\kappa(T_1)+\kappa(T_2)$. | PROVED |
| 3 | **Sphere families.** If $F\colon S^k\times N\to T$ has nonzero degree, then $k\le\kappa(T)$ and $\mathrm{Deg}_L(S^k\times N,T)\ge cL^k$. | PROVED |
| 4 | **Gap theorem.** Exactly one of two cases holds. Either $\kappa(T)=0$ and $\mathrm{Deg}_L(M,T)\le p_T([M])$ for all $M$ and $L$. Or $\kappa(T)\ge2$, some $M=S^1\times N$ has $\mathrm{Deg}_L(M,T)\ge cL$, and every $M$ has $\mathrm{Deg}_L(M,T)=O_M(L^{\kappa(T)})$. | PROVED (lower bound uses the companion note on the free loop space) |
| 5 | **The 729-manifold.** $\nu=t\,q$ exactly, where the weight-zero class $[q]\in H^{623}$ is infinitesimally rigid (explicit certificate). Hence $\kappa(T_{729})=106$. Every map satisfies $\deg f=c\langle f^*[t]\cup f^*[q],[M]\rangle$ with $f^*[q]$ in a finite set, and $cL\le\mathrm{Deg}_L(S^1\times N,T_{729})$ while $\mathrm{Deg}_L(M,T_{729})\le C_ML^{106}$ for every $M$. Also $D(S^k\times N,T_{729})=\{0\}$ for all $k>106$. | PROVED |
| 6 | **Intermediate exponents.** For $T=T_1\times S^k$, with $T_1$ rationally inflexible and $k\ge2$, $\kappa(T)=k$ and $\mathrm{Deg}_L(T,T)\asymp L^k$. So every integer $2\le\alpha\le n-36$ is the exact growth exponent of some simply connected closed $n$-manifold. | PROVED |
| 7 | **Formal sources are invisible.** Rigid functionals vanish on every class pushed forward from a space whose real cochains are formal, or more generally have a positive weight (products of surfaces, compact Kähler manifolds, tori, positively graded nilmanifolds). Hence a rationally inflexible $T$ is not dominated by any real combination of such manifolds; the surface semi-norm of $[T]$ is $\infty$; and the inequality $p_T\le C\lVert\cdot\rVert_S$ of Question 12.10 holds for every $C\ge0$ but cannot answer Crowley–Löh Question 2.5. | PROVED |
| 8 | **$p_T$ equals the domination semi-norm on wedges.** For $T$ of type $\mathcal A_1,\mathcal A_2,\mathcal A_3$ and $\xi=\sum a_i[T_i]\in H_n(\bigvee_kT;\mathbb R)$: $p_T(\xi)=\lVert\xi\rVert_T=\max(\sum a_i^+,\sum a_i^-)$. This is a norm, and not the $\ell^1$-norm. | PROVED |
| 9 | **No universal finite functorial semi-norm.** In every degree $n\ge4$ in which a simply connected strongly inflexible manifold exists, take any finite functorial semi-norm $N$. Then there is another finite functorial semi-norm $\lvert\cdot\rvert$ with $\sup\lvert\xi\rvert/N(\xi)=\infty$, the supremum over fundamental classes of simply connected manifolds. | PROVED |
| 10 | **Question 12.9 (size of degrees) via triangulations.** For fixed rationally inflexible $T$ there is a computable $F$ with $\max\lvert D(M,T)\rvert\le F(N)$ for every closed oriented $n$-manifold $M$ with a triangulation by $N$ simplices, and $F(N)\ge\lfloor N/N_T\rfloor$. | PROVED |

Throughout, "the paper" means the paper *Simply connected strongly inflexible manifolds*. Its results are cited by number:

- Section 2: Lemma 2.5, Theorem 2.6, Definition 2.12 (weights).
- Section 3: Definition 3.6 (infinitesimally rigid), Proposition 3.7 (rigid classes form a subalgebra, functoriality, products), Lemma 3.9.
- Section 4: Theorem 4.1 (finiteness), Corollary 4.2, Proposition 4.3 (normal form), Theorem 4.7 (finitely many pullbacks).
- Section 5: Theorem 5.7 (Theorem A), Theorem 5.10, Corollary 5.11.
- Section 6: Theorem 6.1, Proposition 6.3, Corollary 6.5.
- Sections 7 and 8: Theorem 7.10 ($R_{36}$), Theorem 8.4.
- Section 10: Theorem 10.5 and Corollary 10.6 (the semi-norms $p_u$, $p_T$).
- Section 11: Proposition 11.4, Proposition 11.5, Proposition 11.7.
- Section 12: Theorem 12.3 (the 729-manifold), Remark 12.4, Questions 12.6, 12.9, 12.10.

"The companion note on the free loop space" is the repository note StrongInflexibilityIsRationalInflexibility (file LoopSpaceCriterion.md), *Infinitesimal rigidity seen from the free loop space, and the converse to strong inflexibility*. Its main results are cited, not reproved:

- Theorem 2: rigid = infinitesimally rigid. If a class $u$ is not rigid, there are maps $F\colon S^1\times N\to Y$ with $\langle u,F_*[S^1\times N]\rangle\ne0$.
- Theorem 4: for simply connected closed $T$, rationally inflexible ⇔ strongly inflexible.

CL means D. Crowley and C. Löh, *Functorial semi-norms on singular homology and (in)flexible manifolds*, Algebr. Geom. Topol. 15 (2015). BGM means A. Berdnikov, L. Guth and F. Manin, *Degrees of maps and multiscale geometry*, arXiv:2207.12347, Forum Math. Pi 12 (2024).

---

## 0. Definitions and conventions

Manifolds are closed, connected and oriented. $D(M,T)$ is the set of degrees of maps $M\to T$.

$T$ always denotes a simply connected closed $n$-manifold. Its minimal model is $R=(\Lambda V,d)$, with fundamental cocycle $\nu$. We fix $c_T\in\mathbb Q^\times$ so that $[\nu]$ corresponds to $c_T^{-1}\omega_T$ under $H(R)\cong H^*(T;\mathbb Q)$, where $\omega_T$ is the integral orientation class. We identify $H(R)$ with $H^*(T;\mathbb Q)$.

$\mathcal R(R)\subseteq H(R)$ is the subalgebra of infinitesimally rigid classes (Definition 3.6, Proposition 3.7(1)). By the companion note, Theorem 2, these are exactly the rigid classes of $T$.

**Lipschitz degree.** Let $M,T$ carry Riemannian metrics and let $L\ge1$. Define
$$\mathrm{Deg}_L(M,T)=\sup\{\lvert\deg f\rvert : f\colon M\to T\ \text{smooth},\ \lvert df_x\rvert\le L\ \text{for all }x\}.$$
Here $\lvert df_x\rvert$ is the operator norm, so these are the smooth $L$-Lipschitz maps. A merely Lipschitz map is homotopic to a smooth map with Lipschitz constant at most $C(M,T)\cdot L$. To see this, embed $T$ in Euclidean space, mollify in charts of $M$, and project back by the nearest-point retraction. So the growth exponents below are the same for Lipschitz maps. For any metrics, $\mathrm{Deg}_L(M,T)\le\mathrm{vol}(M)L^n/\mathrm{vol}(T)$.

**Comass.** For a $k$-form $\alpha$ write $\lvert\alpha\rvert_\infty$ for the supremum over points of its comass. Two facts are used:

- $\lvert f^*\alpha\rvert_\infty\le\sup_x\lvert df_x\rvert^k\cdot\lvert\alpha\rvert_\infty$;
- $\lvert\alpha\wedge\beta\rvert_\infty\le C_{k,l}\lvert\alpha\rvert_\infty\lvert\beta\rvert_\infty$.

---

## 1. The rigid codegree and the upper bound

**Definition 1.1.** The *rigid codegree* $\kappa(T)=\kappa(R)$ is the least integer $k\ge0$ for which there are finitely many homogeneous classes $a_j\in H(R)$ and $r_j\in\mathcal R(R)$ with
$$[\nu]=\sum_ja_jr_j,\qquad\lvert a_j\rvert\le k\ \text{for all }j.$$
Taking $a=[\nu]$ and $r=1\in\mathcal R$ shows $\kappa(T)\le n$. By Proposition 3.7(3), $\kappa$ depends only on the rational homotopy type.

**Theorem 1.** Let $T$ be a simply connected closed Riemannian $n$-manifold and $M$ a closed oriented Riemannian $n$-manifold. There is a constant $C=C(M,T)$ such that
$$\mathrm{Deg}_L(M,T)\le C\,L^{\kappa(T)}\qquad(L\ge1).$$

*Proof.* Fix a decomposition $[\nu]=\sum_{j=1}^Ja_jr_j$ with $\lvert a_j\rvert=k_j\le\kappa(T)$ and $r_j\in\mathcal R(R)$ of degree $n-k_j$. Fix closed smooth forms $\alpha_j$ on $T$ representing $a_j$ in de Rham cohomology.

Let $f\colon M\to T$ be smooth with $\lvert df\rvert\le L$. Then
$$\deg f=\langle f^*\omega_T,[M]\rangle=c_T\sum_j\langle f^*a_j\cup f^*r_j,[M]\rangle .$$
By Theorem 4.7 of the paper, applied with $X=M$, whose Betti numbers are finite, $f^*r_j$ lies in a finite set $S_j\subseteq H^{n-k_j}(M;\mathbb Q)$ that does not depend on $f$. For each $s\in S_j$ fix a closed form $\sigma_s$ on $M$ representing $s$. Then
$$\lvert\langle f^*a_j\cup s,[M]\rangle\rvert=\Bigl\lvert\int_Mf^*\alpha_j\wedge\sigma_s\Bigr\rvert\le C_{k_j,n-k_j}\,\mathrm{vol}(M)\,L^{k_j}\lvert\alpha_j\rvert_\infty\lvert\sigma_s\rvert_\infty .$$
Summing over $j$ and maximising over the finitely many $s$ gives $\lvert\deg f\rvert\le C\max_jL^{k_j}\le CL^{\kappa(T)}$. ∎

*Remark 1.2.* The constant must depend on $M$. For $T$ of type $\mathcal A_1$, $\mathcal A_2$ or $\mathcal A_3$ one has $\kappa(T)=0$, yet $\max D(\#_kT,T)=k$ (Proposition 11.7). Also, Theorem 1 holds with $L^{\kappa}$ replaced by the explicit expression $\sum_jL^{k_j}$ for any one decomposition.

---

## 2. Properties of $\kappa$

**Proposition 2.**

- (a) $\kappa(T)=0$ if and only if $R$ is rationally inflexible, and then $\mathrm{Deg}_L(M,T)\le p_T([M])$. If $\kappa(T)\ne0$ then $2\le\kappa(T)\le n$.
- (b) If $R$ carries a positive weight (Definition 2.12), then $\mathcal R(R)^{>0}=0$ and $\kappa(T)=n$.
- (c) Let $E$ be a weight on $R$ in which $[\nu]$ has weight $w\ne0$. Put $\mu_E:=\min\{k\ge1: H^k(R)_w\ne0\}$. Then $\kappa(T)\ge\mu_E$.
- (d) If $g\colon T'\to T$ is a map of nonzero degree between simply connected closed $n$-manifolds, then $\kappa(T')\le\kappa(T)$.
- (e) $\kappa(T_1\times T_2)\le\kappa(T_1)+\kappa(T_2)$.

*Proof.*

(a) If $\kappa=0$, every $a_j$ lies in $H^0=\mathbb Q$, so $[\nu]\in\mathcal R(R)$. By Theorem 5.7, (d)⇔(a), $R$ is then rationally inflexible. Conversely, rational inflexibility gives $[\nu]\in\mathcal R$, so $\kappa=0$. The bound by $p_T([M])$ is Corollary 10.6(2). If $\kappa>0$, the $a_j$ of positive degree have degree at least $2$, because $H^1(R)=0$.

(b) Let $z$ be a cocycle representing a class of $\mathcal R(R)$ of positive degree. Apply Corollary 5.11 to $f=\mathrm{id}_R$ with the positive weight. Then $[z]=[c_0]$ with $c_0\in R_0=R^0$, so $[z]=0$. Hence $\mathcal R=\mathbb Q$, every decomposition has $r_j\in\mathbb Q$, and $[\nu]=\sum c_ja_j$ forces some $a_j$ of degree $n$.

(c) The weight induces $H(R)=\bigoplus_vH(R)_v$, and products add weights. By Corollary 5.11 applied to $\mathrm{id}_R$, each $r\in\mathcal R(R)$ equals its weight-$0$ component $r_0$, since the components of nonzero weight are exact. Given $[\nu]=\sum a_jr_j$, project to weight $w$: this gives $[\nu]=\sum_j(a_j)_w(r_j)_0$. If every $a_j$ had degree $<\mu_E$, then all $(a_j)_w=0$ and $[\nu]=0$, which is absurd.

(d) Choose a dga map $\gamma\colon R\to R'$ modelling $g$ (the model of a map in Section 2.4 of the paper, and Theorem 2.6). Then $H(\gamma)[\nu]=e[\nu']$ with $e=\pm\deg g\cdot c_{T}/c_{T'}\ne0$. By Proposition 3.7(2), $H(\gamma)$ maps $\mathcal R(R)$ into $\mathcal R(R')$. So $[\nu']=e^{-1}\sum H(\gamma)(a_j)H(\gamma)(r_j)$ is a decomposition with the same degrees.

(e) The model of $T_1\times T_2$ is $R_1\otimes R_2$, with fundamental cocycle $\nu_1\otimes\nu_2$. Given decompositions $[\nu_i]=\sum a^{(i)}_jr^{(i)}_j$, we get
$$[\nu_1\otimes\nu_2]=\sum_{j,l}\pm(a^{(1)}_j\otimes a^{(2)}_l)(r^{(1)}_j\otimes r^{(2)}_l).$$
Here $r^{(1)}_j\otimes r^{(2)}_l\in\mathcal R(R_1\otimes R_2)$ by Proposition 3.7(4), and $\lvert a^{(1)}_j\otimes a^{(2)}_l\rvert\le\kappa_1+\kappa_2$. ∎

On the four cases listed in Section 12.1 of the paper:

- Case (i), no weight detects $[\nu]$: this is $\kappa=0$.
- Case (ii), a positive weight detects $[\nu]$: here $\kappa=n$. BGM, theorem on lower bounds in their Section 7 ("Non-formal spaces"), shows that self-maps then reach degree $\gtrsim L^{\beta}/(\log L)^{c}$ with an explicit $\beta\le n$ computed from the weights of homology classes. That result is KNOWN, and it can be strictly below $n$.
- Cases (iii) and (iv): here $2\le\kappa\le n$, with the lower bound (c) for every detecting weight.

---

## 3. Sphere families

**Corollary 3.** Let $N$ be a closed oriented $(n-k)$-manifold, $k\ge1$, and let $F\colon S^k\times N\to T$ have degree $d\ne0$. Then:

1. $\mathrm{Deg}_L(S^k\times N,T)\ge c\,L^k$ for $L\ge1$, with the product of a round metric and any metric on $N$, and some $c>0$;
2. $k\le\kappa(T)$. Equivalently, $D(S^k\times N^{n-k},T)=\{0\}$ for every $k>\kappa(T)$ and every $N$.

*Proof.*

(1) For $L\ge L_0$ choose $m\ge c_kL^k$ disjoint geodesic balls $B(p_i,1/L)$ in the round $S^k$. Define $g_L\colon S^k\to S^k$ on each ball by sending the point at distance $r$ from $p_i$ in direction $v$ to the point at distance $\pi Lr$ from the north pole in direction $v$, after a fixed isometric identification of tangent spaces. Send the complement of the balls to the south pole. After smoothing near the boundary spheres, $g_L$ has $\lvert dg_L\rvert\le4L$ and degree $m$, since every ball is mapped with degree $+1$.

Let $\Lambda=\sup\lvert dF\rvert$. Then $F\circ(g_L\times\mathrm{id})$ has $\lvert d\cdot\rvert\le4\Lambda L$ and degree $dm\ge dc_kL^k$. Rescale $L$.

(2) This follows from (1) and Theorem 1. There is also a direct algebraic proof. Write $\varepsilon_k\in H^k(S^k)$ for the generator. For $r\in\mathcal R(R)$, the class $F^*r$ has no component in $\varepsilon_k\times H(N)$. Otherwise precomposing with $\mu_m\times\mathrm{id}$, where $\mu_m$ has degree $m$, multiplies that component by $m$, and $r$ would have infinitely many pullbacks to the finite complex $S^k\times N$. For $\lvert a_j\rvert<k$, $F^*a_j\in1\times H(N)$ for degree reasons. Hence $F^*[\nu]\in1\times H^n(N)=0$. ∎

---

## 4. The gap theorem

**Theorem 4.** Let $T$ be a simply connected closed Riemannian $n$-manifold, $n\ge2$. Exactly one of the following holds.

- (R) $\kappa(T)=0$. Then $\mathrm{Deg}_L(M,T)\le p_T([M])<\infty$ for every $M$ and every $L$.
- (F) $\kappa(T)\ge2$. Then there is a connected closed oriented $(n-1)$-manifold $N$ with $\mathrm{Deg}_L(S^1\times N,T)\ge c\,L$ for $L\ge1$, with the product metric and $S^1=\mathbb R/\mathbb Z$. Moreover $\mathrm{Deg}_L(M,T)\le C_ML^{\kappa(T)}$ for every $M$.

In particular, $\mathrm{Deg}_L(M,T)$ is either bounded for every $M$, or grows at least linearly for some $M$. Nothing in between occurs: there is no target for which every $\mathrm{Deg}_L(M,T)$ is unbounded but $o(L)$.

*Proof.* Case (R) is Proposition 2(a).

In case (F), $[\nu]$ is not infinitesimally rigid, by Theorem 5.7. The companion note on the free loop space (Theorem 2 and Theorem 4) gives a connected $N^{n-1}$ and a map $F\colon S^1\times N\to T$ of degree $d_0\ne0$. We may take $F$ smooth; let $\Lambda=\sup\lvert dF\rvert$.

For an integer $t\ge1$ the map $F_t=F\circ(\mu_t\times\mathrm{id})$, $\mu_t(\theta)=t\theta$, has degree $td_0$. In the product metric $\lvert d(\mu_t\times\mathrm{id})\rvert=t$, so $\lvert dF_t\rvert\le\Lambda t$. Hence $\mathrm{Deg}_L\ge\lvert d_0\rvert\lfloor L/\Lambda\rfloor\ge cL$ for $L\ge\Lambda$, and trivially $\ge c$ for smaller $L$ after decreasing $c$. The upper bound is Theorem 1. ∎

---

## 5. The 729-manifold

Notation of Theorem 12.3:

- $\mathcal A=\mathcal A_3$ has generators $x,y,a,b,c,z$ of degrees $8,10,33,35,37,119$, and $X:=x^{26}$ is its fundamental cocycle.
- $\mathcal N=\mathcal A\otimes\Lambda(s,t,\sigma,\tau,\zeta)$ has degrees $102,106,203,317,207$, with $d\sigma=s^2$, $d\tau=t^3$, $d\zeta=st-X$.
- $\alpha'\in\mathcal A^{415}$ satisfies $d\alpha'=X^2$.
- $\nu=\zeta Xst^2-X\sigma t^3+\alpha'st^2$.
- The weight $E$ is $0$ on $\mathcal A$ and on $\zeta$, and takes the values $1,-1,2,-3$ on $s,t,\sigma,\tau$.

**Lemma 5.1.** Put
$$q:=\zeta Xst-X\sigma t^2+\alpha'st\in\mathcal N^{623}.$$
Then $dq=0$, $\nu=t\,q$ exactly, and $q$ is homogeneous of weight $0$.

*Proof.* We have
$$dq=(st-X)Xst-Xs^2t^2+X^2st=0.$$
The product $tq$ equals $\nu$ term by term, because $t$ is even. The weights of the three terms are $0$, $0+2-2$ and $0+1-1$. ∎

**Proposition 5.2 (certificate).** $[q]$ is infinitesimally rigid in $\mathcal N$.

*Proof.* We work in $\Omega_{\mathcal N}$, viewed as the part of $\Lambda(V\oplus\dot V)$ that is linear in $\dot V$. Here $\partial$ is the degree-$0$ derivation $v\mapsto\dot v$, $d$ commutes with $\partial$, and $d$ satisfies the Koszul rule. The degrees of $\zeta,\sigma,\tau,\alpha'$ are odd; those of $X,s,t$ are even.

*Step 1: the certificate of $X$.* $\mathcal A$ is rationally inflexible (Theorem 7.1), so by Theorem 5.7, (a)⇒(d), there is $P_X\in\Omega_{\mathcal A}^{207}\subseteq\Omega_{\mathcal N}^{207}$ with $dP_X=\partial X$.

*Step 2: the element $\alpha'$.* We have $d(\partial\alpha')=\partial(X^2)=2X\,\partial X=d(2XP_X)$. So $\partial\alpha'-2XP_X$ is a cocycle in $\Omega_{\mathcal A}^{415}$.

Filter $\Omega_{\mathcal A}$ by the generators: $F_i=\bigoplus_{j\le i}\mathcal A\,\dot v_j$. Each quotient $F_i/F_{i-1}$ is $\mathcal A$ shifted up by $\lvert v_i\rvert\le119$. Its cohomology vanishes in degree $415$, because $415-119>208$. By induction $H^{415}(\Omega_{\mathcal A})=0$. Hence
$$\partial\alpha'=2XP_X+dK\qquad\text{for some }K\in\Omega_{\mathcal A}^{414}.$$

*Step 3: notation.* Put $u=\zeta st-\sigma t^2$, so that $du=-Xst$ and $q=Xu+\alpha'st$. Put $\Pi:=\dot\zeta+P_X$. Then
$$d\Pi=\partial(st-X)+\partial X=\partial(st)=\dot st+s\dot t .$$
Also put
$$G:=2st\,\Pi-\dot\sigma t^2-2\sigma t\dot t,\qquad H:=2\sigma\dot s-s\dot\sigma .$$
Using $d\dot\sigma=2s\dot s$ and $d\dot s=d\dot t=0$, one gets $dG=0$ and $dH=0$.

*Step 4: the identity.* Define
$$P_q:=P_Xu+Kst-X\zeta\Pi-\alpha'\Pi-\zeta G+2\sigma t^2\Pi+\tau H\in\Omega_{\mathcal N}^{622}.$$
We claim $dP_q=\partial q$. The computation runs as follows.

- $d(P_Xu)=\partial X\cdot u+XstP_X$, since $\lvert P_X\rvert$ is odd and $du=-Xst$.
- $d(Kst)=dK\,st=(\partial\alpha'-2XP_X)st$.
- $d(X\zeta\Pi)=X(st-X)\Pi-X\zeta\,\partial(st)$.
- $d(\alpha'\Pi)=X^2\Pi-\alpha'\partial(st)$.
- $d(\zeta G)=(st-X)G$.
- $d(\sigma t^2\Pi)=s^2t^2\Pi-\sigma t^2\partial(st)$.
- $d(\tau H)=t^3H$.

Add these with the signs in $P_q$. Expand $G$, $H$ and $\Pi$, and compare with
$$\partial q=\partial X\,u+X(\dot\zeta st+\zeta\partial(st)-\dot\sigma t^2-2\sigma t\dot t)+\partial\alpha'\,st+\alpha'\partial(st).$$
All terms cancel except $\partial q$. The bookkeeping in words:

1. The terms $XstP_X$ and $Xst\dot\zeta$ combine to $Xst\Pi$.
2. The terms in $X^2\Pi$ cancel.
3. In $(st-X)G$, the part $-XG$ reproduces $-X(\dot\sigma t^2+2\sigma t\dot t)$ together with $-2Xst\Pi$.
4. The part $stG$ equals $2s^2t^2\Pi-st^3\dot\sigma-2st^2\sigma\dot t$. It is cancelled by $2d(\sigma t^2\Pi)$ and $d(\tau H)=t^3(2\sigma\dot s-s\dot\sigma)$.

A computer check of this identity is recorded under Enumeration-only data. ∎

**Theorem 5.** Let $T_{729}$ be any simply connected closed manifold with minimal model $\mathcal N$, with any Riemannian metric.

1. $\kappa(T_{729})=106$.
2. There is a finite set $S_q(M)\subseteq H^{623}(M;\mathbb Q)$ such that every map $f\colon M\to T_{729}$ satisfies $f^*[q]\in S_q(M)$ and $\deg f=c\,\langle f^*[t]\cup f^*[q],[M]\rangle$ for a constant $c$.
3. For every $M$, $\mathrm{Deg}_L(M,T_{729})\le C_ML^{106}$. For a suitable $N^{728}$, $\mathrm{Deg}_L(S^1\times N,T_{729})\ge cL$.
4. $D(S^k\times N^{729-k},T_{729})=\{0\}$ for every $k>106$ and every $N$.

*Proof.*

(1) By Lemma 5.1 and Proposition 5.2, $[\nu]=[t][q]$ with $[q]\in\mathcal R$, so $\kappa\le106$. For the lower bound, take the weight $E$ (Theorem 12.3(2)), with $w(\nu)=-1$. Every monomial of negative weight contains $t$ or $\tau$, whose degrees are $106$ and $317$. So $H^k(\mathcal N)_{-1}=0$ for $k<106$, and Proposition 2(c) gives $\kappa\ge106$.

(2) Theorem 4.7 applied to $[q]$, together with $f^*\omega_T=c_Tf^*[t]f^*[q]$.

(3) Theorems 1 and 4. Theorem 12.3(2) shows that $\mathcal N$ is not rationally inflexible.

(4) Corollary 3(2). ∎

*Remark 5.3.* Formula (2) makes the source of infinitely many degrees visible, since by the companion note $D(S^1\times N,T_{729})$ is infinite. The pullback $f^*[q]$ is locked to a finite set, and all variation of the degree comes from the single class $f^*[t]\in H^{106}(M)$. Its size is controlled by $L^{106}$ through comass.

Heuristically, the weight scaling $u^{E}$ with $u^{-1}=\lambda$ costs Lipschitz constant $\gtrsim\lambda^{3/317}$, because it multiplies $\tau$ by $\lambda^3$. That would suggest an exponent near $317/3\approx105.7$ if realised by weight scaling. A family over $S^{106}$ would give exactly $106$. Whether the true exponent is $1$, $106$ or something in between is Open question 1.

---

## 6. Every intermediate integer exponent occurs

**Proposition 6.** Let $T_1$ be a simply connected closed rationally inflexible $n_1$-manifold; for instance $n_1=36$ by Theorem 7.10. Let $k\ge2$ and $T=T_1\times S^k$ with a product metric. Then $\kappa(T)=k$. Moreover $c\,L^k\le\mathrm{Deg}_L(T,T)\le CL^k$, and $\mathrm{Deg}_L(M,T)=O_M(L^k)$ for every $M$.

*Proof.* $\kappa(T_1)=0$ by Proposition 2(a), and $\kappa(S^k)\le k$, so Proposition 2(e) gives $\kappa(T)\le k$. For the lower bound, $\mathrm{id}\times g_L$, with $g_L$ from the proof of Corollary 3, has $\lvert d\cdot\rvert\le4L$ and degree $\ge c_kL^k$. Theorem 1 then forces $\kappa(T)\ge k$. ∎

So for every $n\ge38$ and every $2\le\alpha\le n-36$, there is a simply connected closed $n$-manifold whose maximal Lipschitz degree grows exactly like $L^\alpha$, with uniform $O(L^\alpha)$ bounds from every source. Products of formal manifolds would only produce the exponent $n$ or smaller exponents caused by non-scalability. Here the exponent drop is forced by the rigid factor.

---

## 7. Formal and positively weighted sources; the surface semi-norm

**Definition 7.1.** A space $S$ is *positively weighted over $\mathbb R$* if $A_{PL}(S)\otimes\mathbb R$ is connected by a zigzag of quasi-isomorphisms to a real cdga $B$ carrying a positive weight. Examples:

- every formal space, with $B=H^*(S;\mathbb R)$ and weight equal to degree; this includes spheres, tori, all products of closed surfaces and compact Kähler manifolds (Deligne–Griffiths–Morgan–Sullivan);
- nilmanifolds $\Gamma\backslash G$ whose Lie algebra $\mathfrak g$ has a positive grading, with $B=\Lambda\mathfrak g^*$ (Nomizu) and the induced weight;
- products of the above.

**Theorem 7.** Let $Y$ be a simply connected space with rational cohomology of finite type, and $u\in H^m(Y;\mathbb Q)$, $m\ge1$, a rigid class. Let $S$ be positively weighted over $\mathbb R$ and $g\colon S\to X$, $f\colon X\to Y$ maps. Then $\langle f^*u,g_*\eta\rangle=0$ for every $\eta\in H_m(S;\mathbb R)$. Consequently:

1. The semi-norm $p_u$ of Theorem 10.5 vanishes on every class that is a finite real combination of images of homology classes of positively weighted spaces.
2. Let $T$ be simply connected, closed and rationally inflexible. Then $[T]_{\mathbb R}$ is not a real combination $\sum_ja_jg_{j*}[S_j]$ of images of fundamental classes of positively weighted closed $n$-manifolds. In particular $T$ is dominated by no formal manifold: no product of surfaces, no compact Kähler manifold, and none of their combinations.
3. Let $n=2e$ be even and $T$ as in (2); for instance $n$ is any even number $\ge36$. Then the surface semi-norm of CL, Example 2.3, satisfies $\lVert[T]\rVert_S=\infty$. Hence $\lVert\cdot\rVert_S$ does not vanish on the class $[T]$ of the simply connected space $T$.
4. For every finite functorial semi-norm of the form $p_u$, and every $C\ge0$, one has $p_u\le C\lVert\cdot\rVert_S$, with the convention $C\cdot\infty=\infty$. Indeed $p_u$ vanishes wherever $\lVert\cdot\rVert_S$ is finite. Therefore the inequality asked for in Question 12.10 holds, but it says nothing about $\lVert[T]\rVert_S$. It cannot answer CL Question 2.5 in the intended sense (a finite nonzero value).

*Proof.* Let $m_Y\colon R\to A_{PL}(Y)$ be the minimal model and $z$ a cocycle representing $u$. By the companion note, Theorem 2 (or by definition, if $u$ is assumed infinitesimally rigid), $z$ has a certificate $P$.

The composite $\varphi=A_{PL}(fg)\circ m_Y\colon R\to A_{PL}(S)\otimes\mathbb R$ is a dga map. Let $A_{PL}(S)\otimes\mathbb R=C_0\leftarrow C_1\to C_2\leftarrow\cdots\to C_r=B$ be the zigzag of quasi-isomorphisms. For a Sullivan algebra $R$ and a quasi-isomorphism $\eta\colon C\to C'$, the map $\eta_\#\colon[R,C]\to[R,C']$ on homotopy classes is a bijection (Félix–Halperin–Thomas, *Rational Homotopy Theory*, Proposition 12.9). Homotopic maps induce the same map in cohomology (Lemma 2.5). Following the zigzag, $\varphi$ corresponds to a dga map $\psi\colon R\to B$ such that $H(\psi)(u)$ corresponds to $H(\varphi)(u)$ under the induced isomorphism $H(B)\cong H^*(S;\mathbb R)$.

By Corollary 5.11 (whose proof via Theorem 5.10 works over $\mathbb R$ with the rational certificate $P$), $H(\psi)(u)=0$, since the weight on $B$ is positive and $m>0$. So $(fg)^*u=0$ in $H^m(S;\mathbb R)$ and $\langle f^*u,g_*\eta\rangle=\langle(fg)^*u,\eta\rangle=0$.

(1) $p_u$ is a supremum of absolute values of the functionals $\xi\mapsto\langle f^*u,\xi\rangle$, each of which vanishes on such combinations.

(2) Here $\omega_T$ is rigid (Theorem 6.1(1)). If $[T]=\sum a_jg_{j*}[S_j]$, then $1=\langle\omega_T,[T]\rangle=0$ by (1), which is absurd.

(3) Every $d$-fold product of closed oriented surfaces is formal, so (2) shows that $[T]$ has no representation as in CL Example 2.3. Hence the infimum is over the empty set and equals $\infty$.

(4) If $\lVert\xi\rVert_S<\infty$, then $\xi$ is such a combination and $p_u(\xi)=0$. ∎

*Remark 7.2.* For $T_{729}$ the same conclusions hold for maps from positively weighted sources: by Remark 12.4 every map into a positively weighted cdga kills $[\nu]$. So $T_{729}$, although dominated by $S^1\times N$ (companion note), is not dominated by any product of surfaces. The companion note shows that formal *simply connected* spaces carry no rigid classes. Theorem 7 is the dual statement, for formal *sources* with arbitrary fundamental group mapping into a space with rigid classes. Since products of hyperbolic surfaces are formal and inflexible, Theorem 7(2) is not covered by the fact that flexible manifolds cannot dominate strongly inflexible ones.

---

## 8. $p_T$ and the domination semi-norm on wedges

**Proposition 8.** Let $T$ be a manifold of type $\mathcal A_1$, $\mathcal A_2$ or $\mathcal A_3$, of dimension $n$. Let $X=\bigvee_{i=1}^kT_i$ with $T_i=T$, and $\xi=\sum a_i[T_i]\in H_n(X;\mathbb R)$. Then
$$p_T(\xi)=\lVert\xi\rVert_T=\max\Bigl(\sum_ia_i^+,\ \sum_ia_i^-\Bigr),\qquad a^\pm=\max(\pm a,0).$$
In particular, on $H_n(X;\mathbb R)\cong\mathbb R^k$ both are the same norm, and it is strictly smaller than the $\ell^1$-norm when the $a_i$ have mixed signs.

*Proof.* A map $f\colon X\to T$ is a $k$-tuple of based maps $f_i\colon T\to T$. Every map $T\to T$ is homotopic to a based one, since $T$ is simply connected. Then $\langle f^*\omega_T,\xi\rangle=\sum a_i\deg f_i$ with $\deg f_i\in D(T,T)=\{0,1\}$ (Proposition 11.5), and every $0/1$ pattern occurs, using constant maps and identities. Hence
$$p_T(\xi)=\max_{\delta\in\{0,1\}^k}\Bigl\lvert\sum a_i\delta_i\Bigr\rvert=\max\Bigl(\sum a_i^+,\sum a_i^-\Bigr).$$

Corollary 10.6(4) gives $p_T\le\lVert\cdot\rVert_T$. For the reverse inequality, first take $a_i\in\mathbb Z$. Put $K=\sum a_i^+$ and $L=\sum a_i^-$, and let $M=\#_KT\,\#_L\overline T$. Pinch $M$ onto the wedge of its $K+L$ summands. Send the $a_i^+$ copies of $T$, and the $a_i^-$ copies of $\overline T$, belonging to the index $i$ onto $T_i$ by the identity. The image of $[M]$ is $\xi$. By Proposition 11.7, $v_T(M)=\max\lvert D(M,T)\rvert=\max(K,L)$. Definition 4.1 of CL then gives $\lVert\xi\rVert_T\le\max(K,L)=p_T(\xi)$.

By homogeneity this extends to rational $a$. Both sides are finite semi-norms on $\mathbb R^k$, hence continuous, so it extends to real $a$. ∎

This settles the first part of Question 12.10 on the subspaces $H_n(\bigvee T)$. By CL Theorem 4.2(1) it also holds on all fundamental classes of manifolds. The general case remains open (Open question 3).

---

## 9. No universal finite functorial semi-norm

**Theorem 9.** Let $n\ge4$, and suppose a simply connected closed strongly inflexible $n$-manifold $T$ exists; by the paper and the companion note this holds exactly for $n$ in the set of Corollary 6.7, which contains every even $n\ge36$. Let $\mathcal N$ be any finite functorial semi-norm in degree $n$. Then there is a finite functorial semi-norm $\lvert\cdot\rvert$ in degree $n$, and a sequence $T_k$ of simply connected closed $n$-manifolds, with
$$\lvert[T_k]\rvert\ge k\,\mathcal N([T_k])\quad\text{for all }k\qquad\text{and}\qquad\lvert[T_k]\rvert\ge1 .$$
Hence no finite functorial semi-norm dominates all finite functorial semi-norms up to a constant, even on fundamental classes of simply connected manifolds.

*Proof.* Fix $2\le p\le n-2$ and put $T_k=T\#_k(S^p\times S^{n-p})$. It is simply connected. It is strongly inflexible by Proposition 6.3, using the degree-one collapse $T_k\to T$. Its Betti number satisfies $b_p(T_k)\ge k$.

A map $M\to T_k$ of nonzero degree is injective on $H^*(-;\mathbb Q)$. Indeed, if $f^*a=0$ with $a\ne0$, choose $b$ with $ab=\omega_{T_k}$; then $\deg f\cdot\omega_M=f^*(ab)=0$. Hence $v_{T_k}(M):=\max\lvert D(M,T_k)\rvert=0$ whenever $b_p(M)<k$.

If $\mathcal N([T_{k_0}])=0$ for some $k_0$, take $\lvert\cdot\rvert=\lVert\cdot\rVert_{T_{k_0}}$, which is finite (CL Remark 7.5) and equals $1$ on $[T_{k_0}]$. Otherwise put $a_k=k\,\mathcal N([T_k])+1$ and
$$\lvert\xi\rvert:=\sum_{k\ge1}a_k\lVert\xi\rVert_{T_k}.$$

*Finiteness.* By CL Corollary 3.2 and the universal coefficient theorem, $\xi=\sum_{i=1}^rb_ig_{i*}[M_i]$ for finitely many manifolds $M_i$. Then $\lVert\xi\rVert_{T_k}\le\sum_i\lvert b_i\rvert v_{T_k}(M_i)$. Each term is finite by strong inflexibility, and it vanishes for $k>\max_ib_p(M_i)$. So the sum defining $\lvert\xi\rvert$ has finitely many nonzero terms.

*Semi-norm and functoriality.* Both hold termwise.

*The bound.* Finally $\lvert[T_k]\rvert\ge a_k\lVert[T_k]\rVert_{T_k}=a_k$ by CL Theorem 4.2(1), since $v_{T_k}(T_k)=1$. ∎

*Remark 9.1.* Without the restriction to simply connected classes, the same argument works with hyperbolic manifolds of growing Betti numbers, which are strongly inflexible by simplicial volume. What is new is that it works inside the class of simply connected spaces, where before the paper every finite functorial semi-norm could have vanished.

---

## 10. Question 12.9: the size of degrees in terms of triangulations

**Theorem 10.** Let $T$ be simply connected, closed and rationally inflexible of dimension $n$. There is a computable function $F\colon\mathbb N\to\mathbb N$ such that $\max\lvert D(M,T)\rvert\le F(N)$ for every closed oriented $n$-manifold $M$ admitting a triangulation with at most $N$ simplices. Moreover $F(N)\ge\lfloor N/N_T\rfloor$, where $N_T$ is the number of simplices of a fixed triangulation of $T$. So the size of the degrees grows at least linearly in triangulation complexity, and at most computably.

*Proof.* Let $R'=R(n)=\Lambda(v_1,\dots,v_r)$ be the truncated model, with fundamental cocycle $\nu$ and constant $c_T$.

*The cdga of a complex.* For a finite ordered simplicial complex $K$, let $A(K)$ be the cdga of polynomial forms with rational coefficients on its simplices, compatible under faces. This is $A_{PL}$ of the associated simplicial set. Let $A_{\le\rho}(K)$ be the finite-dimensional subspace of families whose components have total degree $\le\rho$ in the barycentric coordinates and their differentials. A basis of $A_{\le\rho}(K)$ is computable from $K$ and $\rho$ by linear algebra.

Integration $I\colon A(K)\to C^*(K;\mathbb Q)$ is a natural quasi-isomorphism of complexes (Félix–Halperin–Thomas, Theorem 10.15). Restriction from singular simplices of $\lvert K\rvert$ gives a quasi-isomorphism $A_{PL}(\lvert K\rvert)\to A(K)$, compatible with integration and with $H^*(\lvert K\rvert;\mathbb Q)\cong H^*(K;\mathbb Q)$. Consequently:

- (i) a form $x$ is exact iff $dx=0$ and $I(x)$ is a simplicial coboundary, which is decidable;
- (ii) an exact $x$ has a primitive in some $A_{\le\rho}(K)$; trying $\rho=0,1,2,\dots$ and solving linear systems finds one;
- (iii) cocycle forms representing a basis of $H^k(K;\mathbb Q)$ are found the same way, or directly as Whitney forms of cocycles.

*Effective normal form.* Run the construction of Section 4.2 of the paper (before Proposition 4.3) with $B=A(K)$. The spaces $E_i$ are spanned by explicit products. $E_i\cap dB$ is computed by (i). The section $s_i$ is computed on a basis by (ii). $H_i$ comes from (iii). All $W_i$ are explicit finite-dimensional subspaces of some $A_{\le\rho}(K)$.

By Proposition 4.3 every dga map $R'\to A(K)\otimes\mathbb R$ is homotopic to one in $\mathcal V\subseteq W\otimes\mathbb R$. Here $\mathcal V$ is the real algebraic set cut out by the explicit rational polynomial equations of Section 4.3 of the paper.

*Values.* Fix an integral $n$-cycle $\zeta$ of $K$ with coefficients in $\{-1,0,1\}$. The function
$$\Psi_\zeta(w)=c_T\,\langle I(g_w(\nu)),\zeta\rangle$$
is a polynomial with rational coefficients. On $\mathcal V$ it factors through the map $\Phi$ of Section 4.3, so by the proof of Theorem 4.1 it takes finitely many values on $\mathcal V(\mathbb R)$. That finite set of real algebraic numbers is computable by Tarski's decision procedure, through quantifier elimination for the formula $\exists w\,(w\in\mathcal V\wedge\Psi_\zeta(w)=y)$ in the free variable $y$.

Define $G(K,\zeta)=\max\lvert\Psi_\zeta(\mathcal V(\mathbb R))\rvert$, and let $F(N)$ be the maximum of $\lceil G(K,\zeta)\rceil$ over all ordered simplicial complexes $K$ with at most $N$ simplices and all such cycles $\zeta$. This is a finite, computable list.

*Bound.* If $M\cong\lvert K\rvert$ with $K$ having at most $N$ simplices, take $\zeta$ the fundamental cycle. A map $f\colon M\to T$ gives $A_{PL}(f)\circ m_T$ restricted to $R'$, followed by restriction to $A(K)$, and
$$\deg f=\langle f^*\omega_T,[M]\rangle=c_T\langle I(\psi(\nu)),\zeta\rangle$$
for the normal-form representative $\psi=g_w$, $w\in\mathcal V(\mathbb R)$. So $\lvert\deg f\rvert\le G(K,\zeta)\le F(N)$.

*Linear lower bound.* $\#_kT$ has a triangulation with at most $kN_T$ simplices: remove one top simplex from each copy and identify boundaries. Also $\max D(\#_kT,T)\ge k$ by Corollary 10.6(5). ∎

*Remark 10.1.* Since rational inflexibility and strong inflexibility agree (companion note, Theorem 4), Theorem 10 covers every simply connected strongly inflexible $T$. In contrast with Proposition 11.4, triangulation complexity *does* control the size of the degrees, while Betti numbers outside the middle dimension do not.

The bound obtained is presumably of tower type. Effective real algebraic geometry (Basu–Roy, radii of balls meeting all components) would make $F$ explicit, once the heights and dimensions of the normal-form data have been bounded in terms of $N$. That bookkeeping was not done; see Open question 4.

---

## Enumeration-only data

- A C++ program, running in well under a second, works in the free graded-commutative dga on the 16 symbols $X,s,t,\sigma,\tau,\zeta,\alpha',\dot X,\dot s,\dot t,\dot\sigma,\dot\tau,\dot\zeta,\dot\alpha',P_X,K$. Its differentials are exactly those used in the proof of Proposition 5.2:
  - $dP_X=\dot X$, $dK=\dot\alpha'-2XP_X$, $d\dot\zeta=\dot st+s\dot t-\dot X$, $d\dot\sigma=2s\dot s$, $d\dot\tau=3t^2\dot t$, $d\dot\alpha'=2X\dot X$;
  - the given differentials on $\sigma,\tau,\zeta,\alpha'$, and zero on the remaining symbols.

  It checks that $d^2=0$ on the symbols, that $d\partial=\partial d$ on them, that $dq=0$ and $\nu=tq$, and that $\partial q-dP_q=0$ for the 13-term element $P_q$ of Step 4. All checks passed. Because $P_X$ and $K$ enter only through these relations, the check confirms every sign of the hand computation. The dga map to $\Lambda(V\oplus\dot V)$ sending the symbols to the actual elements then gives the identity in $\Omega_{\mathcal N}$.

---

## Open questions

1. **True exponent for $T_{729}$.** Is $\limsup\log\mathrm{Deg}_L(M,T_{729})/\log L$, maximised over $M$, equal to $1$, to $106$, or strictly between?

   It equals $106$ if some $F\colon S^{106}\times N^{623}\to T_{729}$ has nonzero degree (Corollary 3). In the Haefliger–Brown–Szczarba model of the component of $\mathrm{Map}(S^{106},T_{729})$ with $\theta(t)=1$, this amounts to a non-vanishing class in degree $623$, namely $[\theta\nu]$ with
   $$\theta\nu=2\zeta Xst-3X\sigma t^2+2\alpha'st+\theta(\zeta)Xst^2-X\theta(\sigma)t^3+\theta(\alpha')st^2 .$$
   This was not decided.

2. **Is $\kappa(T)$ the exact exponent** whenever $T$ is not positively weighted? Positive weights show it is not in general (BGM's 7-manifold: $\kappa=7$, exponent $20/3$). A refined invariant would weight each $a_j$ by its "Lipschitz degree", for instance $5/3$ for degree-$2$ classes that generate Massey products, as in BGM.

3. **Question 12.10, first part.** Is $p_T=\lVert\cdot\rVert_T$ on all of $H_n(X;\mathbb R)$? Proposition 8 gives equality on wedges of $T$. Equality in general is equivalent to the following: every rational class $\xi$ is, up to $\varepsilon$, a combination of manifold images whose total domination value is at most $p_T(\xi)$.

4. **Explicit $F$ in Theorem 10.** Is $F(N)$ polynomial in $N$? Is $\max\lvert D(M,T)\rvert$, or the whole set $D(M,T)$, computable from a triangulation, rather than just an upper bound?

5. **Question 12.9 with Betti numbers.** The second half of Question 12.9 remains open. It would be answered negatively by simply connected manifolds $M_b$ with $H^*(M_b;\mathbb Q)\cong H^*(T;\mathbb Q)$ and maps $M_b\to T$ of degree divisible by $b$. Such $M_b$ would be lattices in $H(R)$ closed under cup product, unimodular, and realised by manifolds.

6. **Products.** Is $p_{T\times T'}([M\times M'])=p_T([M])\,p_{T'}([M'])$? The inequality $\ge$ is clear.

---

## Relation to earlier work

**Known.**

- The Lipschitz degree trichotomy for self-maps (scalable $\sim L^n$; formal non-scalable $L^n(\log L)^{-\theta}$; non-formal flexible $\le L^\alpha$ with $\alpha<n$) is BGM, Theorems A and D (scalable case: Berdnikov–Manin, *Scalable spaces*).
- The lower bounds for positively weighted targets are BGM, Section 7 ("Non-formal spaces"), using Manin, *Positive weights and self-maps*, Theorem A.
- The equivalence rationally inflexible ⇔ strongly inflexible, and the circle families $S^1\times N\to T$, are the companion note.
- The bound $\mathrm{Deg}_L\le p_T([M])$ in the rigid case is the paper (end of Section 11).

**New here.**

- The rigid codegree $\kappa$ and the uniform-in-$L$ bound $O_M(L^{\kappa})$ for *all* sources (Theorem 1). BGM treat self-maps, and their non-formal bound is not explicit.
- The gap theorem (Theorem 4), bounded versus at least linear.
- The exact computation $\kappa(T_{729})=106$, through the explicit rigid class $q$ with $\nu=tq$ and its certificate (Section 5).
- The vanishing of $D(S^k\times N,T_{729})$ for $k>106$.
- Manifolds with every intermediate integer exponent (Proposition 6).
- The invisibility of rigid classes to formal and positively weighted sources, with $\lVert[T]\rVert_S=\infty$ and the resolution of the surface-semi-norm comparison in Question 12.10 (Theorem 7).
- The equality $p_T=\lVert\cdot\rVert_T$ on wedges (Proposition 8).
- The non-existence of a universal finite functorial semi-norm on simply connected classes (Theorem 9).
- The computable triangulation bound for Question 12.9 (Theorem 10).

None of these statements was found in CL, BGM or the paper.
