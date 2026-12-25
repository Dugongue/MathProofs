# Determinant-character weights of functions and covariants of three-tensors over finite fields

## 0. Setting

Let $q$ be a power of the prime $p$, $\mathbb F=\mathbb F_q$, and $n_1,n_2,n_3\ge1$. Let $\mathcal T=\mathbb F^{n_1\times n_2\times n_3}$ and $G=GL_{n_1}(\mathbb F)\times GL_{n_2}(\mathbb F)\times GL_{n_3}(\mathbb F)$, acting by
$$(gT)_{ijl}=\sum_{a,b,c}(g_1)_{ia}(g_2)_{jb}(g_3)_{lc}T_{abc}.$$
Write $d_t=\det g_t$ and, when $n_1=n_2=n_3=n$,
$$\pi(g)=d_1d_2d_3,\qquad \gamma=\gcd(n,q-1).$$
A **determinantal character** is $\chi_{\mathbf k}(g)=d_1^{k_1}d_2^{k_2}d_3^{k_3}$ with $\mathbf k=(k_1,k_2,k_3)\in(\mathbb Z/(q-1))^3$. It is **diagonal** if $k_1\equiv k_2\equiv k_3$; in the cube case a diagonal character is a function of $\pi(g)$ alone.

**Canonical form.** Every function $f:\mathbb F^N\to\mathbb F$ is the restriction of a unique polynomial in which every variable has degree $\le q-1$ (the monomials of this kind are linearly independent as functions on $\mathbb F^N$, and there are $q^N$ of them). We call it the canonical form of $f$, and $\deg f$ denotes its total degree. For a monomial $m=\prod T_{ijl}^{e_{ijl}}$ write
$$a_i(m)=\sum_{j,l}e_{ijl},\qquad b_j(m)=\sum_{i,l}e_{ijl},\qquad c_l(m)=\sum_{i,j}e_{ijl}$$
for its degrees in the mode-1, mode-2, mode-3 slices; then $\deg m=\sum_ia_i=\sum_jb_j=\sum_lc_l$.

**Motivation.** Let $H=\{(aI,bI,cI):abc=1\}\le G$ (cube case); $H$ acts trivially on $\mathcal T$ and $\pi(H)=\{(abc)^n\}=\{1\}$.

**Lemma 0.1.** Let $n_1=n_2=n_3=n$ and let $T$ have stabiliser exactly $H$ in $G$. If $T'=g_0T$, then $\pi(g)=\pi(g_0)$ for every $g$ with $gT=T'$. If moreover $\gamma=1$, then $T'\in SL_n(\mathbb F)^3\cdot T$ if and only if $\pi(g_0)=1$.

*Proof.* Two such $g$ differ by an element of $H$, on which $\pi$ is trivial. If $T'=sT$ with $s\in SL^3$ then $\pi(g_0)=\pi(s)=1$. Conversely, if $\pi(g_0)=1$ and $\gamma=1$, the map $t\mapsto t^n$ is a bijection of $\mathbb F^\times$; let $a,b,c$ be the $n$-th roots of $d_1^{-1},d_2^{-1},d_3^{-1}$. Then $(abc)^n=\pi(g_0)^{-1}=1$, so $abc=1$, and $(aI,bI,cI)g_0\in SL^3$ maps $T$ to $T'$. ∎

So for such tensors and $\gamma=1$, $SL$-isomorphism is $GL$-isomorphism plus the single value $\pi(g_0)\in\mathbb F^\times$. The results below describe which functions of $T$ can, or cannot, carry information about $\pi$ or about the individual classes of $d_1,d_2,d_3$.

## 1. Weight congruences for semi-invariant functions

**Lemma 1.1 (torus lemma).** Let $f:\mathcal T\to\mathbb F$ and integers $\kappa_i,\lambda_j,\mu_l$ be such that for all diagonal $t=(\mathrm{diag}(\alpha),\mathrm{diag}(\beta),\mathrm{diag}(\nu))$ with entries in $\mathbb F^\times$,
$$f(tT)=\prod_i\alpha_i^{\kappa_i}\prod_j\beta_j^{\lambda_j}\prod_l\nu_l^{\mu_l}\,f(T)\qquad(T\in\mathcal T).$$
Then every monomial $m$ of the canonical form of $f$ satisfies $a_i(m)\equiv\kappa_i$, $b_j(m)\equiv\lambda_j$, $c_l(m)\equiv\mu_l\pmod{q-1}$ for all $i,j,l$.

*Proof.* $(tT)_{ijl}=\alpha_i\beta_j\nu_lT_{ijl}$, so substituting $tT$ into a monomial $m$ multiplies it by $\prod\alpha_i^{a_i(m)}\prod\beta_j^{b_j(m)}\prod\nu_l^{c_l(m)}$ and does not change the per-variable degrees. Hence $T\mapsto f(tT)$ has canonical form $\sum_mf_m\prod\alpha_i^{a_i(m)}\cdots\,m$. By uniqueness of canonical forms, for every $m$ with $f_m\ne0$ and every choice of $\alpha,\beta,\nu$,
$$\prod_i\alpha_i^{a_i(m)-\kappa_i}\prod_j\beta_j^{b_j(m)-\lambda_j}\prod_l\nu_l^{c_l(m)-\mu_l}=1 .$$
Taking all variables equal to $1$ except one, which runs over the cyclic group $\mathbb F^\times$ of order $q-1$, gives the congruences. ∎

> **Theorem 1.2.** Let $\chi=\chi_{\mathbf k}$ and let $f:\mathcal T\to\mathbb F$ be **any** function with $f(gT)=\chi(g)f(T)$ for all $g\in G$, $T\in\mathcal T$. Let $A,B,C\in\{0,\dots,q-2\}$ be the residues of $k_1,k_2,k_3$. Then:
> 1. every monomial $m$ of $f$ has $a_i(m)\equiv k_1$, $b_j(m)\equiv k_2$, $c_l(m)\equiv k_3\pmod{q-1}$; hence if $f\ne0$, $n_1k_1\equiv n_2k_2\equiv n_3k_3\equiv\deg m\pmod{q-1}$ for every monomial $m$ of $f$;
> 2. $\deg f\ge\max(n_1A,n_2B,n_3C)$, and if $A=B=C=0$ and $f$ is not constant then $\deg f\ge q-1$;
> 3. (cube case) if $\chi$ is not diagonal and $f\ne0$, then $\deg f\ge n(q-1)/\gamma$. In particular, if $\gamma=1$, every semi-invariant function for a non-diagonal determinantal character is identically zero.

*Proof.* (1) Restrict to the diagonal torus, where $\chi(t)=\prod\alpha_i^{k_1}\prod\beta_j^{k_2}\prod\nu_l^{k_3}$, and apply Lemma 1.1; then sum the congruences over $i$, over $j$, over $l$.

(2) $a_i(m)\ge0$ and $a_i(m)\equiv A$ with $0\le A\le q-2$ force $a_i(m)\ge A$, so $\deg m=\sum_ia_i(m)\ge n_1A$; likewise for $B$, $C$. If $A=B=C=0$ and $f$ is not constant, some monomial $m\ne1$ occurs, some $a_i(m)>0$, and $a_i(m)\equiv0$ forces $a_i(m)\ge q-1$.

(3) After renaming the modes we may assume $k_1\not\equiv k_2$. Put $\delta=k_1-k_2$ and $e=\gcd(\delta,q-1)$, a proper divisor of $q-1$. By (1), $(q-1)\mid n\delta$, so $\frac{q-1}e\mid n\frac\delta e$ with $\gcd(\frac\delta e,\frac{q-1}e)=1$; hence $\frac{q-1}e\mid\gcd(n,q-1)=\gamma$, i.e. $e\ge\frac{q-1}\gamma$. Now $A\ne B$, $A-B\equiv\delta$, and $0<|A-B|<q-1$, so $|A-B|$ is a positive multiple of $e$; thus $\max(A,B)\ge|A-B|\ge(q-1)/\gamma$, and (2) gives $\deg f\ge n(q-1)/\gamma$. If $\gamma=1$ this would require $e\ge q-1$, which is impossible, so $f=0$. ∎

**Remarks.** (a) No hypothesis on $f$ is needed: it may be any function, of any degree, defined by any construction (for instance involving the Frobenius $T\mapsto T^{(p)}$, which on $\mathbb F$-points is just a function). A $G$-stable subset of $\mathcal T$ can be used as domain by extending $f$ by zero.
(b) The most natural candidate of the extremal degree vanishes ($\gamma>1$): $\Sigma(T)=\sum_{x\in\mathbb F^n}D_T(x)^s$ (notation of §3) has character $(d_1d_2)^s$ and degree $\le ns$, and for $s=(q-1)/\gamma$ it vanishes identically, since $\sum_{x\in\mathbb F^n}x^{u}=0$ for every monomial $x^u$ of degree $<n(q-1)$ (some exponent is then $<q-1$, and $\sum_{x\in\mathbb F}x^e=0$ for $0\le e<q-1$, with $0^0=1$). Whether $n(q-1)/\gamma$ is sharp is open.

## 2. Vector-valued covariants

Let $W$ be a finite-dimensional representation $\rho_W$ of $G$ over $\mathbb F$. The diagonal torus has exponent dividing $q-1$ and $X^{q-1}-1$ splits into distinct linear factors over $\mathbb F$, so $W=\bigoplus_wW_w$ is a sum of weight spaces, where a weight is $w=(u,v,s)\in\mathbb Z^{n_1}\times\mathbb Z^{n_2}\times\mathbb Z^{n_3}$ (modulo $q-1$) and $t$ acts on $W_w$ by $\prod\alpha_i^{u_i}\prod\beta_j^{v_j}\prod\nu_l^{s_l}$.

> **Theorem 2.1.** Let $\Phi:\mathcal T\to W$ be any function with $\Phi(gT)=\chi_{\mathbf k}(g)\rho_W(g)\Phi(T)$ for all $g,T$. Then every coordinate (in a weight basis) of the $W_w$-component of $\Phi$ has monomials with $a_i\equiv k_1+u_i$, $b_j\equiv k_2+v_j$, $c_l\equiv k_3+s_l$. In particular the $W_w$-component vanishes identically unless
> $$n_1k_1+\textstyle\sum_iu_i\equiv n_2k_2+\sum_jv_j\equiv n_3k_3+\sum_ls_l\pmod{q-1}.$$

*Proof.* Each such coordinate $\varphi$ satisfies $\varphi(tT)=\chi_{\mathbf k}(t)\,w(t)\,\varphi(T)$ on the torus; apply Lemma 1.1 and sum. ∎

> **Corollary 2.2 (no covariant vectors when $\gamma>1$).** Cube case. Let $W=V_3=\mathbb F^n$ with $\rho_W(g)=g_3$ (or $W=V_3^*$ with $\rho_W(g)=g_3^{-\mathsf T}$). If $\gamma>1$, there is no nonzero function $\Phi:\mathcal T\to W$ with $\Phi(gT)=\chi(g)\rho_W(g)\Phi(T)$ for a determinantal character $\chi$. For $W=\wedge^jV_3$ a nonzero such $\Phi$ forces $\gamma\mid j$. The same holds in modes $1$ and $2$.

*Proof.* The weights of $V_3$ are $(0,0,e_l)$, so Theorem 2.1 requires $nk_1\equiv nk_3+1$, i.e. $n(k_1-k_3)\equiv1\pmod{q-1}$, which is solvable only if $\gamma=1$. For $V_3^*$ the right side is $-1$; for $\wedge^jV_3$ every weight has $\sum s_l=j$, so we need $n(k_1-k_3)\equiv j$, solvable iff $\gamma\mid j$. ∎

> **Corollary 2.3.** Cube case. For $W=S^dV_3\otimes(\det V_1)^{a}\otimes(\det V_2)^{b}\otimes(\det V_3)^{c}$, a nonzero $\Phi$ as in Theorem 2.1 forces $\gamma\mid d$.

*Proof.* Here $\sum u_i=na$, $\sum v_j=nb$, $\sum s_l=d+nc$, so $d\equiv n(k_1+a-k_3-c)\pmod{q-1}$, and $n\mathbb Z+(q-1)\mathbb Z=\gamma\mathbb Z$. ∎

Corollary 2.2 says that when $\gamma>1$ no construction whatsoever produces a single covariant vector (a "canonical point" with a character-valued scaling law) from a tensor over $\mathbb F_q$. It says nothing about covariant *sets* of points, or about points of $\mathbb P(V_3)$, where the scaling factor is not a character.

## 3. The slice determinant

From now on $n_1=n_2=n_3=n$. For $x\in\bar{\mathbb F}^n$ put $M_T(x)=\sum_lx_lT_{\cdot\cdot l}$ and $D_T(x)=\det M_T(x)$, a form of degree $n$ in $n$ variables. Expanding the definitions,
$$M_{gT}(x)=g_1M_T(g_3^{\mathsf T}x)g_2^{\mathsf T},\qquad D_{gT}(x)=d_1d_2\,D_T(g_3^{\mathsf T}x).\tag{3.1}$$
Let $\mathcal F_n$ be the set of forms of degree $n$ in $n$ variables over $\mathbb F$; $GL_n(\mathbb F)$ acts on it by $F\mapsto F\circ h$.

**Lemma 3.1 (absorption of the scalar).** If $\gamma=1$, let $c\in\mathbb F^\times$ be the unique element with $c^n=d_1d_2$ and $h=c\,g_3^{\mathsf T}$. Then $D_{gT}=D_T\circ h$ exactly, and $\det h=\pi(g)$.

*Proof.* $D_T(hx)=c^nD_T(g_3^{\mathsf T}x)=D_{gT}(x)$ and $\det h=c^nd_3=\pi(g)$. ∎

> **Theorem 3.2 (substitution-invariant functionals are blind when $\gamma=1$).** Let $\gamma=1$ and let $\Psi$ be any map from $\mathcal F_n$ to any set with $\Psi(F\circ h)=\Psi(F)$ for all $h\in GL_n(\mathbb F)$. Then $\Psi(D_{gT})=\Psi(D_T)$ for all $g\in G$.

*Proof.* Lemma 3.1. ∎

This covers, for instance, additive Weil sums $\sum_x\psi(aD_T(x))$, mixed sums $\sum_x\psi(aD_T(x))\chi(D_T(x))$, the whole value distribution $t\mapsto\#\{x:D_T(x)=t\}$, and point counts of $\{D_T=0\}$ and of the loci $\{\operatorname{rk}M_T(x)\le r\}$.

**Corollary 3.3.** If $\gamma=1$ then for $t\in\mathbb F^\times$ and $c\in\mathbb F^\times$, $\{x:D_T(x)=c^nt\}=c\cdot\{x:D_T(x)=t\}$; as $c^n$ runs over $\mathbb F^\times$, all nonzero fibres of $D_T$ on $\mathbb F^n$ are scalar multiples of one another. ∎

Next, a general transformation law for summed statistics. Let $K$ be a field, $\rho,\sigma,\tau:\mathbb F^\times\to K^\times$ homomorphisms, $\Omega\subseteq(\mathbb F^n)^k$ a subset stable under $x=(x_1,\dots,x_k)\mapsto hx:=(hx_1,\dots,hx_k)$ for all $h\in GL_n(\mathbb F)$, and $w:\mathcal F_n\times\Omega\to K$ a function with

* (S1) $w(\lambda\cdot F\circ h,\,x)=\rho(\lambda)\,\sigma(\det h)\,w(F,hx)$ for $\lambda\in\mathbb F^\times$, $h\in GL_n(\mathbb F)$;
* (S2) $w(F,cx)=\tau(c)\,w(F,x)$ for $c\in\mathbb F^\times$.

Put $\Phi_w(T)=\sum_{x\in\Omega}w(D_T,x)$.

> **Theorem 3.4.** (a) $\Phi_w(gT)=\rho(d_1d_2)\,\sigma(d_3)\,\Phi_w(T)$.
> (b) If $\tau\ne1$ then $\Phi_w\equiv0$.
> (c) If $\Phi_w\not\equiv0$, then $\varepsilon:=\rho\sigma^{-1}$ is trivial on $(\mathbb F^\times)^n$, so $\varepsilon^\gamma=1$, and $\Phi_w(gT)=\sigma(\pi(g))\,\varepsilon(d_1d_2)\,\Phi_w(T)$. In particular, if $\gamma=1$, then $\Phi_w(gT)=\sigma(\pi(g))\Phi_w(T)$: $\Phi_w$ depends on $\pi$ only through $\sigma$, and is unchanged by every $g$ when $\sigma=1$.

*Proof.* (a) By (3.1) and (S1), $w(D_{gT},x)=\rho(d_1d_2)\sigma(d_3)w(D_T,g_3^{\mathsf T}x)$; sum over $x\in\Omega$ and substitute $x\mapsto g_3^{\mathsf T}x$, a bijection of $\Omega$. (b) Substituting $x\mapsto cx$ in the sum gives $\Phi_w=\tau(c)\Phi_w$. (c) By (b), $\tau=1$. Taking $h=cI$, $\lambda=1$ in (S1) and using (S2), $w(F\circ cI,x)=\sigma(c^n)w(F,x)$; taking $h=I$, $\lambda=c^n$, and using $F\circ cI=c^nF$, $w(F\circ cI,x)=\rho(c^n)w(F,x)$. Choosing $F=D_T$ and $x$ with $w(D_T,x)\ne0$ gives $\rho(c^n)=\sigma(c^n)$ for all $c$. Since $(\mathbb F^\times)^n$ has index $\gamma$, $\varepsilon^\gamma=1$. Then (a) reads $\sigma(d_1d_2d_3)\varepsilon(d_1d_2)$. ∎

**Examples 3.5.** (i) *Multiplicative statistics.* $w(F,x)=c(x)\prod_{i\le k}\chi_i(F(x_i))$ with multiplicative characters $\chi_i$ ($\chi_i(0)=0$) and $c$ a $GL_n(\mathbb F)$-invariant function on $\Omega$. Then $\rho=\psi:=\prod\chi_i$, $\sigma=1$, $\tau(c)=\psi(c)^n$. So $\Phi_w\equiv0$ unless $\psi^n=1$, and $\Phi_w(gT)=\psi(d_1d_2)\Phi_w(T)$; if $\gamma=1$, then $\psi^n=1$ forces $\psi=1$ and $\Phi_w$ is $G$-invariant. (It is essential here that $\Omega$ and $c$ are invariant under all of $GL_n(\mathbb F)$, not only under scalars: with $\Omega$ a single line $\mathbb F^\times x_0$ the statistic $\sum_c\chi(D_T(cx_0))$ is not related to the same statistic of $gT$, because $g_3^{\mathsf T}$ moves the line.)
(ii) *Quadratic character of the Hessian.* $q$ odd, $w(F,x)=\eta(\det\operatorname{Hess}F(x))$ with $\eta$ the quadratic character, $\Omega=\mathbb F^n\smallsetminus0$. Since $\operatorname{Hess}(\lambda F\circ h)(x)=\lambda h^{\mathsf T}\operatorname{Hess}F(hx)h$ and $\det\operatorname{Hess}F$ has degree $n(n-2)$, we get $\rho=\eta^n$, $\sigma=\eta^2=1$, $\tau=\eta^{n(n-2)}$. For $n$ odd, $\tau=\eta\ne1$ and $\Phi_w\equiv0$.
(iii) *The Hessian ratio* of §5: $w(F,x)=\chi(R_F(x))$ has $\rho=\sigma=\chi^2$, $\tau=1$, so $\Phi_w(gT)=\chi(\pi(g))^2\Phi_w(T)$.

**Proposition 3.6 (reading at matched points).** Let $x\in\mathbb F_{q^m}^n$ with $D_T(x)\ne0$, let $T'=gT$, and let $x'=a\,g_3^{-\mathsf T}x$ for some $a\in\mathbb F_{q^m}^\times$. Then $D_{T'}(x')=d_1d_2\,a^n\,D_T(x)$, so the class of $D_{T'}(x')/D_T(x)$ in $\mathbb F_{q^m}^\times/(\mathbb F_{q^m}^\times)^n$ is the image of $d_1d_2$, independently of $a$. The kernel of $\mathbb F_q^\times/(\mathbb F_q^\times)^n\to\mathbb F_{q^m}^\times/(\mathbb F_{q^m}^\times)^n$ has order
$$\gcd\Bigl(q-1,\frac{q^m-1}{\gamma_m}\Bigr)\cdot\frac{\gamma}{q-1},\qquad\gamma_m=\gcd(n,q^m-1).$$

*Proof.* The first part is (3.1). In the cyclic group $\mathbb F_{q^m}^\times$ of order $q^m-1$, $(\mathbb F_{q^m}^\times)^n$ is the subgroup of order $(q^m-1)/\gamma_m$, so its intersection with the subgroup $\mathbb F_q^\times$ of order $q-1$ has order $\gcd(q-1,(q^m-1)/\gamma_m)$; the kernel is this intersection modulo $(\mathbb F_q^\times)^n$, which has order $(q-1)/\gamma$. ∎

For example $(n,q,m)=(3,7,3)$ gives kernel order $3=\gamma$: a matched point of degree $3$ over $\mathbb F_7$ loses the whole class of $d_1d_2$ modulo cubes. For $m=1$ the kernel is trivial.

## 4. Algebraic covariants

In this section $K$ is an infinite field (for instance $\bar{\mathbb F}_q$). A **covariant of $x$-degree $d$ and weights $(a,b,c)\in\mathbb Z^3$** is a polynomial $C(T,x)$ in the entries of $T\in K^{n\times n\times n}$ and in $x=(x_1,\dots,x_n)$, homogeneous of degree $d$ in $x$, such that
$$C(gT,x)=d_1^{a}d_2^{b}d_3^{c}\,C(T,g_3^{\mathsf T}x)\qquad\text{for all }g\in GL_n(K)^3 .$$
Example: $D_T$, with $d=n$ and $(a,b,c)=(1,1,0)$.

**Proposition 4.1.** If $C\ne0$ is such a covariant, then $a=b$ and $d=n(a-c)$; in particular $n\mid d$, and there is no nonzero covariant of $x$-degree $d$ with $0<d<n$. More generally, if $\Phi$ is a nonzero polynomial map $K^{n\times n\times n}\to\wedge^jK^n\otimes(\text{powers of }\det V_1,\det V_2,\det V_3)$, equivariant for $GL_n(K)^3$, then $n\mid j$.

*Proof.* The action is linear in $T$, so each homogeneous component of $C$ in $T$ is again a covariant; take a nonzero component, of $T$-degree $e$. Since $(cI,I,I)T=(I,cI,I)T=(I,I,cI)T=cT$, we get for all $c\in K^\times$
$$c^eC(T,x)=c^{na}C(T,x)=c^{nb}C(T,x)=c^{nc}C(T,cx)=c^{nc+d}C(T,x).$$
As $K^\times$ contains elements of arbitrarily large (or infinite) order and $C\ne0$, the exponents agree: $e=na=nb=nc+d$. For $\wedge^jK^n$ the scalar $cI\in GL(V_3)$ acts by $c^j$, giving $e=nc+j$ and $n\mid j$. ∎

This holds in every characteristic and for every degree. It shows that the *algebraic* analogue of Corollary 2.3 has $n\mid d$ instead of $\gamma\mid d$.

**Corollary 4.2.** Let $C_1,\dots,C_{n-1}$ be covariants and $T$ a tensor such that the forms $C_i(T,\cdot)$ define a zero-dimensional complete intersection $Z\subset\mathbb P^{n-1}$. Then $\deg Z=\prod_id_i\ge n^{n-1}$, with equality iff all $d_i=n$.

*Proof.* Each $d_i\ge1$ (a nonzero constant has empty zero set, and the zero form is excluded by dimension), hence $d_i\ge n$ by Proposition 4.1; apply Bézout's theorem. ∎

For $n=3$ equality occurs for the nine flexes of the plane cubic $D_T=0$, cut out by $D_T$ and its Hessian determinant, both of $x$-degree $3$.

## 5. Hessian covariants

For a form $F$ let $\operatorname{Hess}F=(\partial_i\partial_jF)$ (formal derivatives) and $H_T=\det\operatorname{Hess}D_T$. Write $C=g_3^{\mathsf T}$ and $\lambda=d_1d_2$. From $D_{gT}=\lambda\,D_T\circ C$ and the chain rule,
$$\operatorname{Hess}D_{gT}(x)=\lambda\,C^{\mathsf T}\,(\operatorname{Hess}D_T)(Cx)\,C .\tag{5.1}$$
(For computation: $\partial_i\partial_jD_T=D_T\bigl(\operatorname{tr}U_i\operatorname{tr}U_j-\operatorname{tr}(U_iU_j)\bigr)$ with $U_i=M_T(x)^{-1}T_{\cdot\cdot i}$, wherever $D_T(x)\ne0$; this follows from $\partial_i\log\det M=\operatorname{tr}(M^{-1}\partial_iM)$ and $\partial_jM^{-1}=-M^{-1}(\partial_jM)M^{-1}$.)

> **Theorem 5.1.** Put $R_T(x)=H_T(x)/D_T(x)^{n-2}$ where $D_T(x)\ne0$, a homogeneous rational function of degree $0$. Then
> $$R_{gT}(x)=\pi(g)^2\,R_T(g_3^{\mathsf T}x).$$

*Proof.* By (5.1), $H_{gT}(x)=\lambda^nd_3^2H_T(Cx)$, and $D_{gT}(x)^{n-2}=\lambda^{n-2}D_T(Cx)^{n-2}$; the quotient is $\lambda^2d_3^2R_T(Cx)$. ∎

So for any $x$ with $D_T(x)H_T(x)\ne0$ and any $x'$ proportional to $g_3^{-\mathsf T}x$, $\pi(g)^2=R_{gT}(x')/R_T(x)$. Theorem 5.1 is only useful if $H_T\not\equiv0$:

**Proposition 5.2.** Let $T^\Delta$ be the diagonal tensor, $T^\Delta_{ijl}=1$ if $i=j=l$ and $0$ otherwise, so $D_{T^\Delta}=x_1\cdots x_n=:P$. Then $H_{T^\Delta}=(-1)^{n-1}(n-1)P^{n-2}$ and $R_{T^\Delta}\equiv(-1)^{n-1}(n-1)$. Hence if $p\nmid n-1$, the set of $T$ with $H_T\not\equiv0$ is a nonempty Zariski-open subset of $\bar{\mathbb F}_p^{n\times n\times n}$, containing $T^\Delta$.

*Proof.* $\partial_i\partial_jP=P/(x_ix_j)$ for $i\ne j$ and $\partial_i^2P=0$, so $\operatorname{Hess}P=P\cdot\Delta(J-I)\Delta$ with $\Delta=\mathrm{diag}(x_i^{-1})$ and $J$ the all-ones matrix. The eigenvalues of $J-I$ are $n-1$ and $-1$ ($n-1$ times), so $\det\operatorname{Hess}P=P^n\cdot P^{-2}\cdot(-1)^{n-1}(n-1)$. The coefficients of $H_T(x)$ as a polynomial in $x$ are polynomials in $T$, not all zero, which gives the open set. ∎

(For the diagonal tensor $R$ is constant, in accordance with Theorem 5.1 and the large stabiliser of $T^\Delta$.)

**Characteristic two.** If $p=2$, then $\partial_i^2x^u=u_i(u_i-1)x^{u-2e_i}=0$, so $\operatorname{Hess}F$ is alternating. For alternating matrices we use the Pfaffian, with $\operatorname{Pf}(X^{\mathsf T}BX)=\det X\operatorname{Pf}B$ and $\operatorname{Pf}(cB)=c^{s/2}\operatorname{Pf}B$ for size $s$ even. Since $q-1$ is odd, $t\mapsto t^2$ is a bijection of $\mathbb F_q^\times$, so $\pi^2$ already determines $\pi$; but $H_T\equiv0$ when $n$ is odd, and the following give covariants of determinant weight exactly one.

> **Proposition 5.3 ($p=2$, $n$ even).** $\Xi_T(x):=\operatorname{Pf}(\operatorname{Hess}D_T(x))/D_T(x)^{(n-2)/2}$ satisfies $\Xi_{gT}(x)=\pi(g)\,\Xi_T(g_3^{\mathsf T}x)$, $\Xi_T^2=R_T$, and $\Xi_{T^\Delta}\equiv1$.

*Proof.* By (5.1), $\operatorname{Pf}\operatorname{Hess}D_{gT}(x)=\lambda^{n/2}d_3\operatorname{Pf}\operatorname{Hess}D_T(Cx)$; divide by $\lambda^{(n-2)/2}D_T(Cx)^{(n-2)/2}$. $\Xi^2=R$ since $\operatorname{Pf}^2=\det$. For $T^\Delta$, $\operatorname{Pf}(P\Delta(J-I)\Delta)=P^{n/2}\det\Delta\operatorname{Pf}(J-I)=P^{(n-2)/2}\operatorname{Pf}(J-I)$, and in characteristic two $\operatorname{Pf}(J-I)$ is the number of perfect matchings of $n$ points, $(n-1)!!$, which is odd. ∎

For odd $n$ we use the vector of sub-Pfaffians. For an alternating $s\times s$ matrix $B$ with $s$ odd and a vector $v$, let $N(B,v)=\begin{pmatrix}B&v\\-v^{\mathsf T}&0\end{pmatrix}$; $\operatorname{Pf}N(B,v)$ is linear in $v$, so $\operatorname{Pf}N(B,v)=v^{\mathsf T}p(B)$ for a unique vector $p(B)$, whose entries are $\pm$ the Pfaffians of the principal $(s-1)\times(s-1)$ submatrices (expansion along the last row).

**Lemma 5.4.** (a) $p(X^{\mathsf T}BX)=\det X\cdot X^{-1}p(B)$ for $X$ invertible; $p(cB)=c^{(s-1)/2}p(B)$. (b) $Bp(B)=0$. (c) If $\operatorname{rk}B<s-1$ then $p(B)=0$.

*Proof.* (a) $N(X^{\mathsf T}BX,v)=\mathrm{diag}(X,1)^{\mathsf T}N(B,X^{-\mathsf T}v)\,\mathrm{diag}(X,1)$, so $v^{\mathsf T}p(X^{\mathsf T}BX)=\det X\,(X^{-\mathsf T}v)^{\mathsf T}p(B)$ for all $v$. The scaling rule is clear. (b) With $E=\begin{pmatrix}I&w\\0&1\end{pmatrix}$ one checks $E^{\mathsf T}\mathrm{diag}(B,0)E=N(B,Bw)$, using $w^{\mathsf T}B=-(Bw)^{\mathsf T}$ and $w^{\mathsf T}Bw=0$. As $\mathrm{diag}(B,0)$ has a zero row, its Pfaffian is $0$, so $(Bw)^{\mathsf T}p(B)=0$ for all $w$, i.e. $Bp(B)=0$. (c) The principal $(s-1)$-submatrices then have zero determinant, hence zero Pfaffian. ∎

> **Proposition 5.5 ($p=2$, $n\ge3$ odd).** There is a polynomial $c_T(x)$, homogeneous of degree $n(n-3)/2$ in $x$, with $p(\operatorname{Hess}D_T(x))=c_T(x)\,x$. It satisfies $c_{gT}(x)=(d_1d_2)^{(n-1)/2}d_3\,c_T(g_3^{\mathsf T}x)$, so $\Theta_T:=c_T/D_T^{(n-3)/2}$ satisfies $\Theta_{gT}(x)=\pi(g)\,\Theta_T(g_3^{\mathsf T}x)$. For the diagonal tensor $c_{T^\Delta}=P^{(n-3)/2}$ and $\Theta_{T^\Delta}\equiv1$; hence $c_T\not\equiv0$ for $T$ in a nonempty Zariski-open set.

*Proof.* Euler's relation $\sum_jx_j\partial_i\partial_jD_T=(n-1)\partial_iD_T$ and $n-1$ even give $\operatorname{Hess}D_T(x)\,x=0$. At each point $x$ (over $\bar{\mathbb F}$), either the rank of $\operatorname{Hess}D_T(x)$ is $<n-1$ and $p=0$ by Lemma 5.4(c), or the kernel is one-dimensional and contains both $x$ and $p$ (Lemma 5.4(b)). So $p_ix_j-p_jx_i$ vanishes at every point, hence as a polynomial; since $x_i,x_j$ are coprime, $x_i\mid p_i$ and $c_T:=p_i/x_i$ is a polynomial independent of $i$. Its degree is $\frac{n-1}2(n-2)-1=\frac{n(n-3)}2$. By (5.1) and Lemma 5.4(a),
$$p(\operatorname{Hess}D_{gT}(x))=\lambda^{(n-1)/2}\det C\;C^{-1}\,c_T(Cx)\,Cx=\lambda^{(n-1)/2}d_3\,c_T(Cx)\,x ,$$
which is the transformation law; dividing by $D_{gT}^{(n-3)/2}=\lambda^{(n-3)/2}D_T(Cx)^{(n-3)/2}$ gives the law for $\Theta$. For $T^\Delta$: $p(P\Delta B\Delta)=P^{(n-1)/2}\det\Delta\,\Delta^{-1}p(B)$ with $B=J-I$; every principal $(n-1)$-submatrix of $B$ is again of the form $J-I$ of even size, with Pfaffian $1$ in characteristic two, so $p(B)=(1,\dots,1)$ and $p=P^{(n-1)/2}P^{-1}x$. ∎

For $n=3$, $c_T$ has $x$-degree $0$: it is a polynomial in $T$ alone with $c_{gT}=\pi(g)c_T$, a semi-invariant of weight $(1,1,1)$ in characteristic two. This is consistent with Proposition 4.1 ($d=0=n(a-c)$). We make no novelty claim for the case $n=3$.
