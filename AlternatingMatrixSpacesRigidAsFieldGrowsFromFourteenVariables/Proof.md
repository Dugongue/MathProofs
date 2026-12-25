# Rigidity of random alternating matrix spaces for $n\ge 14$ as $q\to\infty$

## 1. Setting and main result

Let $q$ be a prime power, $V=\mathbb F_q^n$, and let $\Lambda=\Lambda(n,q)$ be the space of alternating $n\times n$ matrices over $\mathbb F_q$; put $N=\binom n2=\dim\Lambda$. The group $GL_n(q)$ acts on $\Lambda$ by $X\mapsto gXg^{\mathsf T}$; as a representation this is $\Lambda^2V$, the basis vector $e_i\wedge e_j$ corresponding to $E_{ij}-E_{ji}$. For a subspace $S\le\Lambda$ put
$$\operatorname{Aut}(S)=\{g\in GL_n(q): gSg^{\mathsf T}=S\}.$$
It contains the scalars $\mathbb F_q^\times I$. We call $S$ *rigid* if $\operatorname{Aut}(S)=\mathbb F_q^\times I$. (Replacing $g$ by $g^{\mathsf T}$ shows that this is the same notion as $P^{\mathsf T}SP=S$ only for scalar $P$.)

Write $\operatorname{Gr}=\operatorname{Gr}(m,\Lambda)$ for the Grassmannian of $m$-dimensional subspaces, a smooth projective variety of dimension $G:=m(N-m)$, defined over $\mathbb Z$. "A random $S$" means a uniformly random point of $\operatorname{Gr}(\mathbb F_q)$.

**Theorem 1.1.** Let $n\ge 14$ and $3\le m\le N-3$. There is a constant $C=C(n,m)$ such that for every prime power $q$
$$\#\{S\in\operatorname{Gr}(\mathbb F_q): S \text{ not rigid}\}\le C\,q^{m(N-m)-1}.$$
Consequently $\Pr[S\text{ rigid}]\ge 1-C/q$, and $\Pr[S \text{ rigid}]\to1$ as $q\to\infty$.

The proof has two independent halves. Section 2 shows that Theorem 1.1 follows from a purely geometric dimension inequality for elements of prime order of $PGL_n$ (Proposition 2.4 and Proposition 2.5). Sections 3 to 5 prove that inequality for $n\ge14$ by explicit estimates.

Throughout, for an algebraically closed field $K$ the group $PGL_n(K)$ acts on $\operatorname{Gr}(K)$ (scalars fix every subspace). For $S\in\operatorname{Gr}(K)$ let $\Gamma_S=\{g\in PGL_n(K): gS=S\}$, and for $g\in PGL_n(K)$ let $\operatorname{Fix}(g)=\{S\in\operatorname{Gr}: gS=S\}$, a closed subvariety. Let $C_g$ denote the conjugacy class of $g$ in $PGL_n$ and $D(g)=\dim C_g$.

## 2. From a dimension inequality to the probability bound

**Lemma 2.1.** If $S\in\operatorname{Gr}(\mathbb F_q)$ is not rigid, then $\Gamma_S\neq1$ in $PGL_n(\overline{\mathbb F}_q)$.

*Proof.* A non-scalar $g\in\operatorname{Aut}(S)$ has non-trivial image in $PGL_n(\overline{\mathbb F}_q)$, and this image stabilises $S$. ∎

**Lemma 2.2 (elements of prime order).** Let $K$ be algebraically closed of characteristic $p>0$ and $S\in\operatorname{Gr}(K)$.

1. If $\Gamma_S\ne1$, then $\Gamma_S$ contains an element of prime order.
2. Every element $g\in PGL_n(K)$ of prime order $\ell$ is the image of some $\tilde g\in GL_n(K)$ with $\tilde g^\ell=1$. If $\ell\ne p$, then $\tilde g$ is diagonalisable with eigenvalues in the group $\mu_\ell$ of $\ell$-th roots of unity, not all equal. If $\ell=p$, then $\tilde g$ is unipotent, $\tilde g\ne1$, and all its Jordan blocks have size at most $p$.
3. Consequently $g$ is conjugate in $PGL_n(K)$ to an element $g_0$ with entries in $\overline{\mathbb F}_p$ (a diagonal matrix of roots of unity, or a unipotent Jordan matrix).

*Proof.* (2) Lift $g$ to $\tilde g$; then $\tilde g^\ell=cI$ for a scalar $c$, and replacing $\tilde g$ by $c^{-1/\ell}\tilde g$ we get $\tilde g^\ell=1$. If $\ell\ne p$, the polynomial $x^\ell-1$ is separable, so $\tilde g$ is diagonalisable with eigenvalues in $\mu_\ell$; they are not all equal because $g\ne1$. If $\ell=p$, then $(\tilde g-1)^p=\tilde g^p-1=0$. (3) follows from (2) and the Jordan normal form, since $\mu_\ell\subset\overline{\mathbb F}_p$.

(1) $\Gamma_S$ is the stabiliser of a point for an algebraic action, hence a closed subgroup of $PGL_n(K)$. Let $1\ne h\in\Gamma_S$ with Jordan decomposition $h=h_sh_u$; both factors lie in $\Gamma_S$ (A. Borel, *Linear Algebraic Groups*, 2nd ed., Theorem 4.4). If $h_u\ne1$, a lift of $h_u$ is unipotent, so $h_u$ has order a power of $p$ and a suitable power of $h_u$ has order $p$. If $h_u=1$ then $h=h_s$ is semisimple and the Zariski closure $A$ of $\langle h\rangle$ is a diagonalisable closed subgroup of $\Gamma_S$ (Borel, §8.4). If $A$ is finite, $h$ has finite order $>1$ and a power of $h$ has prime order. If $A$ is infinite, its identity component is a torus of positive dimension (Borel, §8.5), which contains elements of every prime order $\ell\ne p$. ∎

**Definition.** Fix $n,m$. We say that the *dimension inequality holds in characteristic $p$* if for every $g\in PGL_n(\overline{\mathbb F}_p)$ of prime order
$$D(g)+\dim\operatorname{Fix}(g)<m(N-m). \tag{2.1}$$

**Proposition 2.3.** Suppose the dimension inequality holds in characteristic $p$. Let $Z_p\subset\operatorname{Gr}_{\overline{\mathbb F}_p}$ be the image of
$$\mathcal W_p=\{(g,S)\in (PGL_n\smallsetminus\{1\})\times\operatorname{Gr}: gS=S\}$$
under the second projection. Then $Z_p$ is constructible and $\dim Z_p<\dim\operatorname{Gr}$. For every algebraically closed $K\supseteq\mathbb F_p$, $Z_p(K)=\{S\in\operatorname{Gr}(K):\Gamma_S\ne1\}$.

*Proof.* $\mathcal W_p$ is locally closed, so $Z_p$ is constructible by Chevalley's theorem; the stated form of $Z_p(K)$ holds because the fibres of $\mathcal W_p\to\operatorname{Gr}$ are varieties over $K$, which are non-empty if and only if they have a $K$-point.

For a prime-order element $g_0\in PGL_n(\overline{\mathbb F}_p)$ consider $\mathcal W_{g_0}=\{(g,S): g\in C_{g_0},\ gS=S\}$. The first projection $\mathcal W_{g_0}\to C_{g_0}$ is surjective, and the fibre over $xg_0x^{-1}$ is $x\operatorname{Fix}(g_0)\cong\operatorname{Fix}(g_0)$. Hence $\dim\mathcal W_{g_0}=D(g_0)+\dim\operatorname{Fix}(g_0)<\dim\operatorname{Gr}$, and the image $Y_{g_0}=PGL_n\cdot\operatorname{Fix}(g_0)$ of $\mathcal W_{g_0}$ in $\operatorname{Gr}$ is a constructible set, defined over $\overline{\mathbb F}_p$, of dimension $<\dim\operatorname{Gr}$.

Suppose $\dim Z_p=\dim\operatorname{Gr}$. Then $Z_p$ contains a dense open subset of $\operatorname{Gr}$. Let $K$ be an algebraic closure of the function field of $\operatorname{Gr}_{\overline{\mathbb F}_p}$ and $\eta\in\operatorname{Gr}(K)$ the geometric generic point. Then $\eta\in Z_p(K)$, so $\Gamma_\eta\ne1$. By Lemma 2.2, $\Gamma_\eta$ contains an element $g$ of prime order, and $g=xg_0x^{-1}$ with $x\in PGL_n(K)$ and $g_0$ defined over $\overline{\mathbb F}_p$. Then $x^{-1}\eta\in\operatorname{Fix}(g_0)(K)$, so $\eta$ lies in $Y_{g_0}(K)$, hence in the closure of $Y_{g_0}$, a proper closed subset of $\operatorname{Gr}_{\overline{\mathbb F}_p}$. A geometric generic point lies in no proper closed subset defined over $\overline{\mathbb F}_p$. This contradiction proves $\dim Z_p<\dim\operatorname{Gr}$. ∎

**Proposition 2.4 (uniform count).** Suppose the dimension inequality holds in every characteristic $p$. Then there is $C=C(n,m)$ such that for every prime power $q$ at most $C\,q^{m(N-m)-1}$ points of $\operatorname{Gr}(\mathbb F_q)$ are non-rigid subspaces.

*Proof.* Let $\mathcal W\subset (PGL_{n}\smallsetminus\{1\})\times\operatorname{Gr}$ be the locally closed subscheme over $\operatorname{Spec}\mathbb Z$ defined by $gS=S$, and $\mathcal Z\subset\operatorname{Gr}_{\mathbb Z}$ its image, which is constructible (EGA IV, Théorème 1.8.4). Its fibre over $p$ is the set $Z_p$ of Proposition 2.3 (images of maps are formed fibrewise on points). Write $\mathcal Z=\bigcup_{i=1}^k (Y_i\cap U_i)$ with $Y_i$ closed and $U_i$ open in $\operatorname{Gr}_{\mathbb Z}$. Embed $\operatorname{Gr}_{\mathbb Z}\subset\mathbb P^M_{\mathbb Z}$ by Plücker coordinates and choose, for each $i$, homogeneous integer polynomials $f_{i,1},\dots,f_{i,s}$ of degree $\le\delta$ (including the Plücker relations) that generate the ideal of $Y_i$. Here $k,M,s,\delta$ depend only on $n,m$.

Fix $p$. The fibre $(Y_i)_{\overline{\mathbb F}_p}$ is the common zero set of the reductions of the $f_{i,j}$. Let $W_{i,p}$ be the union of those irreducible components of $(Y_i)_{\overline{\mathbb F}_p}$ that meet $U_i$. Every such component $Y'$ satisfies $\varnothing\ne Y'\cap U_i\subseteq Z_p$ with $Y'\cap U_i$ dense in $Y'$, so $\dim Y'\le\dim Z_p\le G-1$ by Proposition 2.3. The set of these components is stable under Frobenius, since $Y_i$ and $U_i$ are defined over $\mathbb Z$; hence $W_{i,p}$ is a closed algebraic set defined over $\mathbb F_p$, of dimension $\le G-1$. By the refined Bézout inequality (W. Fulton, *Intersection Theory*, Example 8.4.6) the sum of the degrees of the irreducible components of $(Y_i)_{\overline{\mathbb F}_p}$ is at most $\delta^{s}$, so $\deg W_{i,p}\le\delta^s$. By S. Lang and A. Weil, *Number of points of varieties in finite fields*, Amer. J. Math. 76 (1954), Lemma 1, there is $A=A(M,G,\delta^s)$ with $\#W_{i,p}(\mathbb F_q)\le A\,q^{G-1}$ for every power $q$ of $p$.

If $S\in\operatorname{Gr}(\mathbb F_q)$ is not rigid, then $S\in Z_p$ by Lemma 2.1 and Proposition 2.3, so $S\in\bigcup_i W_{i,p}(\mathbb F_q)$. Hence the number of such $S$ is at most $kA\,q^{G-1}$, and $C=kA$ works. ∎

Since $\#\operatorname{Gr}(\mathbb F_q)=\binom{N}{m}_q\ge q^{m(N-m)}$, Theorem 1.1 follows from Proposition 2.4 once we prove:

**Proposition 2.5.** For $n\ge14$ and $3\le m\le N-3$ the dimension inequality (2.1) holds in every characteristic.

The rest of the text proves Proposition 2.5.

## 3. Fixed loci and the function $f$

For a vector $e=(e_c)_c$ of non-negative integers with $\sum_ce_c=N$ and an integer $0\le m\le N$ put
$$f(e,m)=\max\Big\{\sum_c m_c(e_c-m_c)\ :\ m_c\in\mathbb Z,\ 0\le m_c\le e_c,\ \sum_c m_c=m\Big\},\qquad \kappa(e,m)=m(N-m)-f(e,m).$$
Replacing $m_c$ by $e_c-m_c$ shows $f(e,m)=f(e,N-m)$ and $\kappa(e,m)=\kappa(e,N-m)$.

**Lemma 3.1 (semisimple elements).** Let $g$ have prime order $\ell\ne p$ and let $e=(e_c)$ be the dimensions of the eigenspaces of $\Lambda^2\tilde g$ on $\Lambda^2K^n$. Then $\dim\operatorname{Fix}(g)=f(e,m)$.

*Proof.* $\Lambda^2\tilde g$ is diagonalisable with eigenspaces $E_c$, and a subspace is $\Lambda^2\tilde g$-stable if and only if it is the direct sum of its intersections with the $E_c$. Hence $\operatorname{Fix}(g)$ is the disjoint union, over $(m_c)$ with $\sum m_c=m$, of $\prod_c\operatorname{Gr}(m_c,E_c)$, which has dimension $\sum_c m_c(e_c-m_c)$. ∎

**Lemma 3.2 (unipotent elements).** Let $g$ have order $p$, let $T=\Lambda^2\tilde g-1$ (nilpotent), let $\mu$ be the Jordan type of $T$ (a partition of $N$) and $\mu'$ the conjugate partition, so $\mu'_i=\dim\ker T^i-\dim\ker T^{i-1}$. Then $\dim\operatorname{Fix}(g)\le f(\mu',m)$.

*Proof.* We may take $\tilde g$ in Jordan form; then $T$ has integer entries in the basis $e_i\wedge e_j$, and $X=\operatorname{Fix}(g)$, the variety of $T$-stable $m$-dimensional subspaces, is defined over $\mathbb F_p$. Over $\mathbb F_{p^k}$, the space $\Lambda^2\mathbb F_{p^k}^n$ with the action of $t$ by $T$ is a finite $\mathbb F_{p^k}[t]$-module of type $\mu$, and $T$-stable subspaces are its submodules. By Birkhoff's formula (G. Birkhoff, *Subgroups of abelian groups*, Proc. London Math. Soc. (2) 38 (1935); see L. M. Butler, *Subgroup Lattices and Symmetric Functions*, Mem. Amer. Math. Soc. 112 (1994), no. 539, Lemma 1.4.1, and I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Chapter II, where the formula is stated for finite modules over any discrete valuation ring with finite residue field), the number of submodules of type $\nu\subseteq\mu$ equals
$$\prod_{i\ge1}Q^{\nu'_{i+1}(\mu'_i-\nu'_i)}\binom{\mu'_i-\nu'_{i+1}}{\nu'_i-\nu'_{i+1}}_{Q},\qquad Q=p^k,$$
a polynomial in $Q$ of degree $\sum_i\nu'_i(\mu'_i-\nu'_i)$ with leading coefficient $1$. Summing over $\nu\subseteq\mu$ with $|\nu|=m$, $\#X(\mathbb F_{p^k})=P(p^k)$ for a polynomial $P$ of degree $d^*=\max_\nu\sum_i\nu'_i(\mu'_i-\nu'_i)$. If $\dim X>d^*$, an irreducible component of $X$ of dimension $\dim X$ is defined and geometrically irreducible over some $\mathbb F_{p^{k_0}}$, and the Lang–Weil estimate gives $\#X(\mathbb F_{p^{k}})\ge\tfrac12p^{k\dim X}$ for all large $k$ divisible by $k_0$, a contradiction. So $\dim X\le d^*$. Finally $\nu\subseteq\mu$ means $0\le\nu'_i\le\mu'_i$, and $\sum_i\nu'_i=|\nu|=m$, so $d^*\le f(\mu',m)$. ∎

In both cases we attach to $g$ the vector $e=e(g)$: the eigenspace dimensions of $\Lambda^2\tilde g$ in the semisimple case, and $\mu'$ in the unipotent case. Then $\sum_ce_c=N$ and $\dim\operatorname{Fix}(g)\le f(e,m)$, so (2.1) follows from
$$\kappa(e,m)>D(g). \tag{3.1}$$
We order $e$ so that $e_1=\max_ce_c$ and put $\delta=N-e_1$.

**Lemma 3.3 (three lower bounds for $\kappa$).**

- (B1) $\kappa(e,m)\ge m(N-m-e_1)$.
- (B2) If $e_1\ge\delta$ and $m\le N/2$, then $\kappa(e,m)\ge\delta\cdot\min\big(m,\tfrac{e_1-\delta}2\big)$.
- (B3) If $e_1\ge N/2-5$ and $\delta\ge N/2-5$, then $\kappa(e,m)\ge\tfrac m2\,(N-10-m)$.

*Proof.* (B1) $\sum_cm_c(e_c-m_c)\le\sum_cm_ce_c\le e_1\sum_cm_c=me_1$.

For (B2) and (B3) we first merge all parts except $e_1$. If $M=\sum_{c\ge2}m_c$ then
$$M(\delta-M)-\sum_{c\ge2}m_c(e_c-m_c)=\sum_{c\ne c',\ c,c'\ge2}m_c(e_{c'}-m_{c'})\ge0,$$
so $f(e,m)\le\max\{m_1(e_1-m_1)+m_2(\delta-m_2)\}$ over $m_1+m_2=m$, $0\le m_1\le e_1$, $0\le m_2\le\delta$. For such $(m_1,m_2)$, using $N=e_1+\delta$,
$$m(N-m)-m_1(e_1-m_1)-m_2(\delta-m_2)=m_1\delta+m_2e_1-2m_1m_2. \tag{3.2}$$

(B3) By (3.2), $\kappa\ge\min\,(m_1\delta+m_2e_1-2m_1m_2)\ge m(N/2-5)-2m_1m_2\ge m(N/2-5)-m^2/2$.

(B2) Bounding $m_2(\delta-m_2)\le m_2\delta$ and writing $x=m_1\in[0,m]$, we get $\kappa\ge\min_{0\le x\le m}\varphi(x)$ with
$$\varphi(x)=m(N-m)-x(e_1-x)-(m-x)\delta=x^2-x(e_1-\delta)+m(e_1-m).$$
This is a convex quadratic with minimum at $u=(e_1-\delta)/2\ge0$, and $\varphi(m)=m\delta$. If $u\ge m$, the minimum on $[0,m]$ is $\varphi(m)=m\delta$. If $u<m$, the minimum is $\varphi(u)=m(\delta+2u-m)-u^2=m\delta-(m-u)^2$, and
$$\varphi(u)-u\delta=(m-u)(\delta+u-m)\ge0,$$
because $\delta+u=(e_1+\delta)/2=N/2\ge m$. In both cases $\kappa\ge\delta\min(m,u)$. ∎

## 4. The key inequality $e_1\le (n^2-D)/2$

**Lemma 4.1.** Let $J_a$ denote a unipotent Jordan block of size $a$ over $K$.

1. $\dim (J_a\otimes J_b)^{u}=\min(a,b)$ in every characteristic (here $u$ acts diagonally).
2. If $\operatorname{char}K\ne2$, then $\dim(\Lambda^2J_a)^u=\lfloor a/2\rfloor$ for every $a\ge1$.
3. If $\operatorname{char}K=2$ and $a\le2$, then $\dim(\Lambda^2J_a)^u=\lfloor a/2\rfloor$.

*Proof.* (1) $J_a\otimes J_b\cong\operatorname{Hom}_K(J_a^*,J_b)$ equivariantly, and $J_a^*$ (with the contragredient action) is again a single unipotent Jordan block of size $a$. Fixed vectors are module maps $K[t]/(t^a)\to K[t]/(t^b)$, a space of dimension $\min(a,b)$.

(3) $\Lambda^2J_1=0$, and $\Lambda^2J_2$ is one-dimensional with $u$ acting by $\det u=1$.

(2) Let $W$ be a $K$-vector space with a unipotent $u$ forming a single Jordan block of size $a$, $L=u-1$ and $A=K[L]\cong K[x]/(x^a)$. We have $(\Lambda^2W)^u\cong$ the space of $u$-invariant alternating bilinear forms on $W^*$, and $W^*\cong W$ as $K[u]$-modules; so it suffices to show that the $u$-invariant alternating forms on $W$ form a space of dimension $\lfloor a/2\rfloor$.

An isomorphism of $K[u]$-modules $W\to W^*$ (contragredient action) is the same as a non-degenerate $u$-invariant bilinear form $\beta$; fix one. Every $u$-invariant bilinear form is $B(v,w)=\beta(\phi v,w)$ with $\phi$ in the centraliser of $u$, which is $A$ because $W$ is a cyclic $K[u]$-module. So the space $\mathcal B$ of invariant forms is $\{\beta(f(L)\cdot,\cdot): f\in A\}$, of dimension $a$.

Invariance gives $\beta(Lv,w)=\beta(uv,w)-\beta(v,w)=\beta(v,u^{-1}w)-\beta(v,w)=\beta(v,\sigma(L)w)$ with $\sigma(L)=u^{-1}-1=-L+L^2-\cdots$. The substitution $f\mapsto f\circ\sigma$ is a ring automorphism of $A$ with $\sigma\circ\sigma=\mathrm{id}$. The transpose $\beta^{\mathsf T}(v,w)=\beta(w,v)$ is again invariant and non-degenerate, so $\beta^{\mathsf T}=\beta(h(L)\cdot,\cdot)$ for a unit $h\in A$. For $B=\beta(f(L)\cdot,\cdot)$,
$$B^{\mathsf T}(v,w)=\beta(f(L)w,v)=\beta^{\mathsf T}(v,f(L)w)=\beta(h(L)v,f(L)w)=\beta\big(f(\sigma(L))h(L)v,w\big).$$
So transposition corresponds to the linear map $\tau(f)=h\cdot(f\circ\sigma)$ of $A$, with $\tau^2=1$. Since $\sigma(L)\in LA$, $\tau$ preserves each $L^iA$, and on $L^iA/L^{i+1}A$ it acts by $(-1)^ih(0)$. In particular $h(0)^2=1$, and
$$\operatorname{tr}\tau=h(0)\sum_{i=0}^{a-1}(-1)^i=h(0)\,[a\text{ odd}].$$
As $\operatorname{char}K\ne2$ and $\tau^2=1$, $A=A_+\oplus A_-$ (eigenvalues $\pm1$), alternating forms are exactly the skew ones, i.e. correspond to $A_-$, and $\dim A_-=(a-\operatorname{tr}\tau)/2$. For $a$ even this is $a/2$. Let $a$ be odd. If $h(0)=-1$, then $\tau$ acts by $-1$ on $A/LA$, so the $\tau$-equivariant surjection $A\to A/LA$ kills $A_+$ and maps $A_-$ onto $A/LA$; hence some $f\in A_-$ is a unit, and $\beta(f(L)\cdot,\cdot)$ is a non-degenerate alternating form on the odd-dimensional space $W$, which is impossible. So $h(0)=1$ and $\dim A_-=(a-1)/2=\lfloor a/2\rfloor$. ∎

**Proposition 4.2.** Let $g\in PGL_n(K)$ have prime order, $D=D(g)$, and $e=e(g)$ as in Section 3. Then
$$D\le n^2-n\qquad\text{and}\qquad e_1\le\frac{n^2-D}{2}.$$

*Proof.* The class of $g$ in $PGL_n$ has the same dimension as the class of $\tilde g$ in $GL_n$, namely $n^2-\dim Z_{GL_n}(\tilde g)$ (the elements $x$ with $x\tilde gx^{-1}\in K^\times\tilde g$ form a finite union of cosets of the centraliser).

*Semisimple case.* Let $\tilde g$ have distinct eigenvalues $\lambda_1,\dots,\lambda_t$ with multiplicities $n_1,\dots,n_t$. Then $D=n^2-\sum_rn_r^2\le n^2-n$. The eigenvalues of $\Lambda^2\tilde g$ are $\lambda_r\lambda_s$ ($r<s$, multiplicity $n_rn_s$) and $\lambda_r^2$ (multiplicity $\binom{n_r}2$). Fix an eigenvalue $c$. For each $r$ there is at most one $s$ with $\lambda_r\lambda_s=c$ (possibly $s=r$), so the pairs $\{r,s\}$, $r\ne s$, with $\lambda_r\lambda_s=c$ together with the indices $r$ with $\lambda_r^2=c$ use every index at most once. Hence
$$\dim E_c\le\sum_{\{r,s\}}n_rn_s+\sum_r\binom{n_r}2\le\sum_{\{r,s\}}\frac{n_r^2+n_s^2}2+\sum_r\frac{n_r^2}2\le\frac12\sum_rn_r^2=\frac{n^2-D}2.$$

*Unipotent case.* Let $\tilde g$ have Jordan type $\lambda=(\lambda_1,\lambda_2,\dots)$ with conjugate $\lambda'$. The centraliser algebra $\operatorname{End}_{K[\tilde g]}(K^n)$ has dimension $\sum_{j,k}\min(\lambda_j,\lambda_k)=\sum_i(\lambda'_i)^2$, and the centraliser in $GL_n$ is open in it, so $D=n^2-\sum_i(\lambda'_i)^2\le n^2-\sum_i\lambda'_i=n^2-n$. Here $e_1=\mu'_1=\dim\ker T=\dim(\Lambda^2K^n)^{\tilde g}$. Writing $K^n=\bigoplus_jV_j$ with $V_j\cong J_{\lambda_j}$, we have equivariantly $\Lambda^2K^n=\bigoplus_j\Lambda^2V_j\oplus\bigoplus_{j<k}V_j\otimes V_k$. All $\lambda_j\le p$ (Lemma 2.2), so for $p=2$ all $\lambda_j\le2$. By Lemma 4.1,
$$e_1=\sum_j\Big\lfloor\frac{\lambda_j}2\Big\rfloor+\sum_{j<k}\min(\lambda_j,\lambda_k)\le\frac n2+\frac12\Big(\sum_i(\lambda'_i)^2-n\Big)=\frac{n^2-D}2.\qquad ∎$$

**Lemma 4.3 (elements with small class).** Let $n\ge9$ and let $g\in PGL_n(K)$ have prime order with $D(g)\le3n$. Then either $g$ is semisimple with eigenvalue multiplicities $(n-1,1)$, and then $D=2n-2$ and $\delta=n-1$; or $g$ is unipotent of Jordan type $(2,1^{n-2})$ (a transvection), and then $D=2n-2$ and $\delta=n-2$.

*Proof.* Semisimple case: let $a=\max_rn_r$, $b=n-a\ge1$. Since $\sum_{r\ne r_0}n_r^2\le b^2$, $D\ge n^2-a^2-b^2=2ab$. If $a=1$ then $D=n^2-n>3n$. If $a,b\ge2$ then $ab\ge2(n-2)$ and $D\ge4n-8>3n$. So $b=1$, the multiplicities are $(n-1,1)$, and $D=n^2-(n-1)^2-1=2n-2$. If the eigenvalues are $\lambda$ (multiplicity $n-1$) and $\lambda'\ne\lambda$, then $\Lambda^2\tilde g$ has eigenvalues $\lambda^2$ (multiplicity $\binom{n-1}2$) and $\lambda\lambda'$ (multiplicity $n-1$), which are distinct; as $\binom{n-1}2>n-1$, $\delta=n-1$.

Unipotent case: let $r=n-\lambda'_1=\operatorname{rank}(\tilde g-1)\ge1$. Then $\sum_{i\ge2}\lambda'_i=r$, so $D\ge n^2-(n-r)^2-r^2=2r(n-r)$. If $2\le r\le n-2$ this is $\ge4n-8>3n$; if $r=n-1$ there is one block and $D=n^2-n>3n$. So $r=1$, $\lambda=(2,1^{n-2})$ and $D=n^2-(n-1)^2-1=2n-2$. Then $\Lambda^2K^n\cong\Lambda^2J_2\oplus(J_2\otimes J_1)^{\oplus(n-2)}\oplus\Lambda^2(J_1^{\oplus(n-2)})\cong J_2^{\oplus(n-2)}\oplus J_1^{\oplus(1+\binom{n-2}2)}$, so $\mu'=(N-n+2,\,n-2)$ and $\delta=n-2$. ∎

## 5. Proof of Proposition 2.5

Let $n\ge14$, $3\le m\le N-3$, and let $g$ have prime order. By the symmetry $\kappa(e,m)=\kappa(e,N-m)$ we may assume $3\le m\le N/2$. We prove (3.1), $\kappa(e,m)>D$, where by Proposition 4.2
$$D\le n^2-2e_1. \tag{5.1}$$
Recall $n^2=2N+n$. The lower bounds (B1) and (B3) are concave functions of the real variable $m$; hence if such a bound exceeds $D$ at $m=3$ and at $m=N/2$, it exceeds $D$ for all $m\in[3,N/2]$.

**Case IIa: $e_1\le N/2-5$.** Use (B1). At $m=3$: $3(N-3-e_1)-(n^2-2e_1)=3N-9-n^2-e_1$, which decreases in $e_1$; at $e_1=N/2-5$ it equals $\tfrac52N-n^2-4=\tfrac14(n^2-5n-16)>0$ for $n\ge8$. So $3(N-3-e_1)>n^2-2e_1\ge D$. At $m=N/2$: $\tfrac N2(\tfrac N2-e_1)\ge\tfrac52N=\tfrac54(n^2-n)>n^2-n\ge D$.

**Case IIb: $N/2-5<e_1<N/2+3$.** Then $\delta=N-e_1>N/2-3$, so (B3) applies, and (5.1) gives $D<n^2-N+10=N+n+10$. At $m=3$, (B3) gives $\kappa\ge\tfrac32(N-13)$, and
$$\tfrac32(N-13)-(N+n+10)=\tfrac12N-n-\tfrac{59}2=\tfrac14\big(n^2-5n-118\big)\ge\tfrac14(196-70-118)>0$$
for $n\ge14$ (the left side increases with $n$). At $m=N/2$: $\tfrac N4(\tfrac N2-10)\ge\tfrac N4\cdot\tfrac{71}2>N+n+10$, since $N\ge91$ and $n+10<N$.

**Case I: $e_1\ge N/2+3$.** Then $e_1-\delta=2e_1-N\ge6$, so (B2) and $m\ge3$ give $\kappa\ge3\delta$, while (5.1) gives $D\le n^2-2(N-\delta)=n+2\delta$. If $\delta>n$, then $3\delta>n+2\delta\ge D$. If $\delta\le n$, then $D\le3n$, and by Lemma 4.3 $D=2n-2$ and $\delta\ge n-2$, so $\kappa\ge3\delta\ge3n-6>2n-2=D$.

In all cases (3.1) holds, hence (2.1) holds. This proves Proposition 2.5, and with Proposition 2.4, Theorem 1.1. ∎

**Remark 5.1.** The only place where $n\ge14$ is used is Case IIb at $m=3$; Cases IIa and I work for $n\ge9$. The constant $C(n,m)$ of Theorem 1.1 is not explicit, because it comes from the constructibility argument of Proposition 2.4.
