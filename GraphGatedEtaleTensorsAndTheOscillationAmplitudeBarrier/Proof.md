# Graph-gated étale tensors: zero counts, oscillation patterns and an amplitude barrier

Throughout, $q$ is a prime power, $\overline{\mathbb{F}}$ is an algebraic closure of $\mathbb{F}_q$, and $\mathbb{F}_{e}\subset\overline{\mathbb{F}}$ denotes the field with $e$ elements.

## 1. Analytic and geometric rank; oscillation patterns

A $3$-tensor $T$ over $\mathbb{F}_q$ of format $a\times b\times c$ is the same as a bilinear map $B_T:\mathbb{F}_q^a\times\mathbb{F}_q^b\to\mathbb{F}_q^c$. Let $Z_T=\{(x,y):B_T(x,y)=0\}\subseteq\mathbb{A}^{a+b}$. For $m\ge1$,

$$\mathrm{AR}_{\mathbb{F}_{q^m}}(T)=(a+b)-\log_{q^m}\#Z_T(\mathbb{F}_{q^m}),\qquad \mathrm{GR}(T)=(a+b)-\dim Z_T(\overline{\mathbb{F}}).$$

The first is the analytic rank over $\mathbb{F}_{q^m}$: $q^{-m(a+b)}\#Z_T(\mathbb{F}_{q^m})$ is the bias of the trilinear form of $T$. The second is the geometric rank of Kopparty, Moshkovitz and Zuiddam. Both are invariant under changes of bases. For the block-diagonal direct sum, $Z_{T\oplus T'}=Z_T\times Z_{T'}$, so AR and GR are additive.

We say that $T$ *realises* a function $\delta:\mathbb{Z}_{\ge1}\to\mathbb{Z}$ if
$$\mathrm{AR}_{\mathbb{F}_{q^m}}(T)-\mathrm{GR}(T)-\delta(m)\to0\qquad(m\to\infty).$$
If $\delta$ is periodic, it is then determined by $T$. If $T$ realises $\delta$ and $T'$ realises $\delta'$, then $T\oplus T'$ realises $\delta+\delta'$. In *Analytic rank of bilinear maps along finite-field extensions: oscillation in order three, asymptotic periodicity, and the constant $C_3$* (Hexagon 2612.04006), every tensor is shown to realise such a periodic $\delta$ (its Theorem 5.2). Its Question 17.5 asks which $\delta$ occur, and its Question 17.4 asks whether the amplitude $\limsup_m\mathrm{AR}-\liminf_m\mathrm{AR}$ is always at most $\mathrm{GR}/3$. We do not use any result of that paper: for the tensors below everything is computed directly.

## 2. Twisted coordinates

Let $Y$ be a finite set, $\psi$ a permutation of $Y$, $m\ge1$ and $e=q^m$. Put
$$\Omega_m(Y,\psi)=\{w\in\overline{\mathbb{F}}^{\,Y}:\ w_{\psi(y)}=w_y^{\,e}\ \text{for all }y\in Y\}.$$

**Lemma 2.1.** $\Omega_m(Y,\psi)$ is an $\mathbb{F}_e$-vector space. For each $\psi$-orbit $O$ of size $s$ and each $y\in O$, the map $w\mapsto w_y$ identifies the $O$-components of elements of $\Omega_m(Y,\psi)$ with $\mathbb{F}_{e^s}$, and the components on different orbits are independent. Hence $\dim_{\mathbb{F}_e}\Omega_m(Y,\psi)=|Y|$.

*Proof.* For $c\in\mathbb{F}_e$ we have $(cw)_{\psi y}=c\,w_y^e=(cw_y)^e$, so $\Omega_m$ is an $\mathbb{F}_e$-space. On an orbit $O=\{y,\psi y,\dots,\psi^{s-1}y\}$ the conditions say $w_{\psi^jy}=w_y^{e^j}$ and, for $j=s$, $w_y=w_y^{e^s}$, that is $w_y\in\mathbb{F}_{e^s}$. Conversely every $c\in\mathbb{F}_{e^s}$ defines a consistent $O$-component by $w_{\psi^jy}=c^{e^j}$. Finally $\dim_{\mathbb{F}_e}\mathbb{F}_{e^s}=s$. ∎

**Lemma 2.2.** Let $V=\Omega_1(Y,\psi)$, an $\mathbb{F}_q$-space of dimension $|Y|$. For every $m\ge1$ the $\mathbb{F}_{q^m}$-linear map $\iota_m:V\otimes_{\mathbb{F}_q}\mathbb{F}_{q^m}\to\overline{\mathbb{F}}^{\,Y}$, $w\otimes c\mapsto cw$, is an isomorphism onto $\Omega_m(Y,\psi^m)$. The analogous map $V\otimes_{\mathbb{F}_q}\overline{\mathbb{F}}\to\overline{\mathbb{F}}^{\,Y}$ is an isomorphism.

*Proof.* For $c\in\mathbb{F}_{q^m}$ and $w\in V$ we have $(cw)_{\psi^my}=c\,w_y^{q^m}=(cw_y)^{q^m}$, so the image lies in $\Omega_m(Y,\psi^m)$. It suffices to show that an $\mathbb{F}_q$-basis $w^1,\dots,w^k$ of $V$ is linearly independent over $\overline{\mathbb{F}}$; then both maps are injective, and they are surjective by comparing dimensions (Lemma 2.1). Suppose not, and take a nontrivial relation $\sum_jc_jw^j=0$ with the fewest nonzero coefficients, normalised so that some $c_{j_0}=1$. Evaluating at $\psi y$ gives $\sum_jc_j(w^j_y)^q=0$; raising the relation at $y$ to the $q$-th power gives $\sum_jc_j^q(w^j_y)^q=0$. Subtracting and taking $q$-th roots (Frobenius is bijective on $\overline{\mathbb{F}}$) yields $\sum_j(c_j-c_j^q)^{1/q}w^j=0$, a relation with fewer nonzero coefficients, as the $j_0$ coefficient vanishes. So it is trivial: all $c_j\in\mathbb{F}_q$, contradicting the independence of the $w^j$ over $\mathbb{F}_q$. ∎

## 3. Graph-gated tensors

A *$\varphi$-set* is a finite set $X$, $|X|=n$, with a permutation $\varphi$. Let $E\subseteq X\times X$ be stable under $\varphi\times\varphi$ (a *$\varphi$-invariant digraph*, loops allowed). Let $G$ be the underlying graph: $x\sim y$ if $(x,y)\in E$ or $(y,x)\in E$, with a loop at $x$ if $(x,x)\in E$. An independent set of $G$ contains no looped vertex. Write $\alpha(G)$ for the independence number and, for a permutation $\psi$ preserving $E$, $\alpha_\psi(G)$ for the largest size of a $\psi$-invariant independent set. For $x\in X$ let $\mathrm{Out}(x)=\{y:(x,y)\in E\}$.

Put $V_X=\Omega_1(X,\varphi)$ and $V_E=\Omega_1(E,\varphi\times\varphi)$. Define, for $(\lambda,\gamma)\in V_X\oplus V_E$ and $(u,v)\in V_X\oplus V_X$,

$$B\big((\lambda,\gamma),(u,v)\big)=\Big(\big(\lambda_xv_x\big)_{x\in X},\ \Big(\lambda_xu_x+\sum_{y\in\mathrm{Out}(x)}\gamma_{(x,y)}v_y\Big)_{x\in X}\Big). \tag{3.1}$$

The output lies in $V_X\oplus V_X$. The first component is clear. For the second, its value at $\varphi x$ is $\lambda_x^qu_x^q+\sum_{y'\in\mathrm{Out}(\varphi x)}\gamma_{(\varphi x,y')}v_{y'}$; substituting $y'=\varphi y$, which is a bijection $\mathrm{Out}(x)\to\mathrm{Out}(\varphi x)$ by invariance of $E$, this is the $q$-th power of its value at $x$. So $B$ is an $\mathbb{F}_q$-bilinear map. After choosing bases it is a tensor $T_G$ of format $(n+|E|)\times 2n\times 2n$, the *graph-gated tensor* of $(X,\varphi,E)$.

By Lemma 2.2, applied to $X$ and $E$, and because the $\mathbb{F}_{q^m}$-bilinear extension of $B$ is given by the same formula (3.1) in the coordinates $\iota_m$, the set $Z_{T_G}(\mathbb{F}_{q^m})$ is in bijection with the set $\mathcal{Z}_m$ of tuples $(\lambda,\gamma,u,v)\in\Omega_m(X,\varphi^m)\times\Omega_m(E,(\varphi\times\varphi)^m)\times\Omega_m(X,\varphi^m)^2$ at which (3.1) vanishes. Likewise $Z_{T_G}(\overline{\mathbb{F}})$ is isomorphic, by a linear change of coordinates, to the variety $\mathcal{Z}\subseteq\overline{\mathbb{F}}^{\,X}\times\overline{\mathbb{F}}^{\,E}\times\overline{\mathbb{F}}^{\,X}\times\overline{\mathbb{F}}^{\,X}$ defined by

$$\lambda_xv_x=0,\qquad \lambda_xu_x+\sum_{y\in\mathrm{Out}(x)}\gamma_{(x,y)}v_y=0\qquad(x\in X). \tag{3.2}$$

Examples. If $X=\mathbb{Z}/k$ with $\varphi(i)=i+1$ and $E=\{(i,i+1)\}$ is the directed cycle, $T_G$ has format $2k\times2k\times2k$; this is the case of gated chains treated in Hexagon 2612.04006. If $E$ consists of all pairs of distinct sites, the gate algebra has all off-diagonal coordinates, which is the shape of the tensors used in Hexagon 2612.04554 (section "Étale-Algebra Tensors and Finite-Field Oscillation Patterns").

## 4. The zero count

For $\sigma\subseteq S\subseteq X$ let $N_S(\sigma)=\{x\in S:\mathrm{Out}(x)\cap\sigma\ne\emptyset\}$.

**Lemma 4.1.** $\max_{\sigma\subseteq S\subseteq X}\big(|\sigma|-|N_S(\sigma)|\big)=\alpha(G)$. If $\psi$ is a permutation preserving $E$, the maximum over $\psi$-invariant pairs $\sigma\subseteq S$ is $\alpha_\psi(G)$.

*Proof.* Call $x\in\sigma$ a *sink* of $\sigma$ if $\mathrm{Out}(x)\cap\sigma=\emptyset$. Every non-sink of $\sigma$ lies in $N_S(\sigma)$, because $\sigma\subseteq S$; so $|\sigma|-|N_S(\sigma)|$ is at most the number of sinks. Two sinks $x,y$ are not adjacent in $G$, since neither $(x,y)$ nor $(y,x)$ is in $E$, and a looped vertex is never a sink. So the sinks form an independent set. If $\sigma$ is $\psi$-invariant, so is its set of sinks. Conversely, for an independent ($\psi$-invariant) set $U$ the pair $S=\sigma=U$ has $N_U(U)=\emptyset$. ∎

**Theorem A.** Let $e=q^m$.

1. (Exact count.) $\displaystyle\#Z_{T_G}(\mathbb{F}_{e})=\sum_{(S,\sigma)}\ \prod_{O\in(X\setminus S)/\varphi^m}\!\!(e^{|O|}-1)\prod_{O\in\sigma/\varphi^m}\!(e^{|O|}-1)\cdot e^{\,|S|+|E|-|N_S(\sigma)|}$, the sum over $\varphi^m$-invariant pairs $\sigma\subseteq S\subseteq X$; here $O$ runs over $\varphi^m$-orbits.
2. (Geometric rank.) $\dim Z_{T_G}(\overline{\mathbb{F}})=n+|E|+\alpha(G)$, so $\mathrm{GR}(T_G)=2n-\alpha(G)$.
3. (Analytic rank.) Let $\kappa_m\in[1,3^n]$ be the number of $\varphi^m$-invariant pairs $\sigma\subseteq S$ with $|\sigma|-|N_S(\sigma)|=\alpha_{\varphi^m}(G)$. If $e\ge2n$, then
$$\mathrm{AR}_{\mathbb{F}_e}(T_G)=\mathrm{GR}(T_G)+\alpha(G)-\alpha_{\varphi^m}(G)-\log_e\kappa_m+\varepsilon_m,\qquad|\varepsilon_m|\le 3^{n+1}/e.$$
4. (Pattern.) $T_G$ realises $\delta_G(m)=\alpha(G)-\alpha_{\varphi^m}(G)$. This function depends only on $\gcd(m,N)$, where $N$ is the order of $\varphi$; it satisfies $\delta_G(N)=0$, and $\delta_G(g)\ge\delta_G(g')$ whenever $g\mid g'$.

*Proof of 2.* For a point of $\mathcal{Z}$ put $S=\{x:\lambda_x=0\}$ and $\sigma=\{x:v_x\ne0\}$; then $\sigma\subseteq S$ by $\lambda_xv_x=0$. This partitions $\mathcal{Z}$ into locally closed pieces $\mathcal{Z}_{S,\sigma}$. On $\mathcal{Z}_{S,\sigma}$ the coordinates $\lambda_x$ ($x\notin S$) and $v_x$ ($x\in\sigma$) are arbitrary nonzero; $u_x$ for $x\in S$ is arbitrary; for $x\notin S$ the second equation determines $u_x$; for $x\in S$ it becomes $\sum_{y\in\mathrm{Out}(x)\cap\sigma}\gamma_{(x,y)}v_y=0$, which is vacuous if $x\notin N_S(\sigma)$, and otherwise can be solved for $\gamma_{(x,y_x)}$, for a chosen $y_x\in\mathrm{Out}(x)\cap\sigma$. Equations with different $x$ involve disjoint sets of gates. Hence
$$\mathcal{Z}_{S,\sigma}\cong\mathbb{G}_m^{\,(n-|S|)+|\sigma|}\times\mathbb{A}^{|S|+|E|-|N_S(\sigma)|},$$
which is irreducible of dimension $n+|E|+|\sigma|-|N_S(\sigma)|$. As $\mathcal{Z}$ is the finite union of these pieces, Lemma 4.1 gives $\dim\mathcal{Z}=n+|E|+\alpha(G)$. Since $a+b=3n+|E|$, we get $\mathrm{GR}=2n-\alpha(G)$.

*Proof of 1.* Count $\mathcal{Z}_m$. For a point of $\mathcal{Z}_m$ define $S,\sigma$ as above. They are $\varphi^m$-invariant, because $\lambda_{\varphi^mx}=\lambda_x^e$ and $v_{\varphi^m x}=v_x^e$. Fix such a pair. By Lemma 2.1, the number of $\lambda\in\Omega_m(X,\varphi^m)$ vanishing exactly on $S$ is $\prod_{O\subseteq X\setminus S}(e^{|O|}-1)$, and the number of $v$ with support exactly $\sigma$ is $\prod_{O\subseteq\sigma}(e^{|O|}-1)$. Fix $\lambda,v$.

The $u$-coordinates on $S$ are free in $\Omega_m(S,\varphi^m)$, which gives $e^{|S|}$ choices. On $X\setminus S$, $u_x=-\lambda_x^{-1}\sum_y\gamma_{(x,y)}v_y$ is determined; the same substitution as after (3.1) shows that it satisfies the twisting condition.

It remains to count the $\gamma\in\Omega_m(E,(\varphi\times\varphi)^m)$ with $\ell_x(\gamma):=\sum_{y\in\mathrm{Out}(x)}\gamma_{(x,y)}v_y=0$ for all $x\in S$. For $x\in S\setminus N_S(\sigma)$ this is automatic. The set $N_S(\sigma)$ is $\varphi^m$-invariant. Group the edges by the $\varphi^m$-orbit $O$ of their tail; the twisted space is the product of the spaces for these groups $E_O$, and the conditions for $x\in O$ involve only $\gamma|_{E_O}$. Fix an orbit $O\subseteq N_S(\sigma)$, $x\in O$, $s=|O|$, $e'=e^s$, $\psi=\varphi^{ms}$. Every edge with tail in $O$ is uniquely $(\varphi^{mj}x,\varphi^{mj}y)$ with $0\le j<s$ and $y\in\mathrm{Out}(x)$. Hence restriction to $\{x\}\times\mathrm{Out}(x)$ identifies the twisted $\gamma|_{E_O}$ with $\Omega'=\{g\in\overline{\mathbb{F}}^{\,\mathrm{Out}(x)}:g_{\psi y}=g_y^{e'}\}$, an $\mathbb{F}_{e'}$-space of dimension $|\mathrm{Out}(x)|$ by Lemma 2.1. The condition at $\varphi^{mj}x$ is the $e^j$-th power of the condition at $x$, so only $\ell_x=0$ matters. Moreover $\ell_x(g)^{e'}=\sum_yg_{\psi y}v_{\psi y}=\ell_x(g)$, so $\ell_x:\Omega'\to\mathbb{F}_{e'}$ is $\mathbb{F}_{e'}$-linear. It is nonzero: pick $y_0\in\mathrm{Out}(x)\cap\sigma$, let $r$ be the size of its $\psi$-orbit, and let $g$ be supported on that orbit with $g_{\psi^iy_0}=c^{e'^i}$, $c\in\mathbb{F}_{e'^r}$. Then $\ell_x(g)=\mathrm{Tr}_{\mathbb{F}_{e'^r}/\mathbb{F}_{e'}}(c\,v_{y_0})$ with $v_{y_0}\in\mathbb{F}_{e'^r}^\times$, which is nonzero for suitable $c$ because the trace is surjective. So the kernel has $\mathbb{F}_{e'}$-codimension $1$, that is, $\mathbb{F}_e$-codimension $s=|O|$. Multiplying over orbits, the number of admissible $\gamma$ is $e^{|E|-|N_S(\sigma)|}$. This proves 1.

*Proof of 3.* Write $\mu=\alpha_{\varphi^m}(G)$. Each term of 1 equals $e^{\,n+|E|+|\sigma|-|N_S(\sigma)|}\prod_O(1-e^{-|O|})$, the product over the $\varphi^m$-orbits in $X\setminus S$ and in $\sigma$. Hence $\#Z=e^{\,n+|E|+\mu}\,Y$, where the $\kappa_m$ maximising pairs contribute between $\kappa_m(1-n/e)$ and $\kappa_m$ (use $\prod(1-t_i)\ge1-\sum t_i$), and the other at most $3^n$ pairs contribute between $0$ and $3^n/e$, by Lemma 4.1. Thus $Y/\kappa_m\in[1-n/e,\,1+3^n/e]$; for $e\ge2n$ this gives $|\ln(Y/\kappa_m)|\le 2\cdot3^n/e$, and $|\log_e(Y/\kappa_m)|\le 2\cdot 3^n/(e\ln 2)\le 3^{n+1}/e$. Finally $\mathrm{AR}=(3n+|E|)-(n+|E|+\mu)-\log_e\kappa_m-\log_e(Y/\kappa_m)$, and $2n-\mu=\mathrm{GR}+\alpha(G)-\mu$.

*Proof of 4.* As $1\le\kappa_m\le3^n$, $\log_{q^m}\kappa_m\to0$, so 3 gives the realisation. The group $\langle\varphi^m\rangle$ equals $\langle\varphi^{\gcd(m,N)}\rangle$, so $\alpha_{\varphi^m}$ depends only on $\gcd(m,N)$. For $m=N$ every set is invariant, so $\delta_G(N)=0$. If $g\mid g'$, every $\varphi^g$-invariant set is $\varphi^{g'}$-invariant, so $\alpha_{\varphi^g}\le\alpha_{\varphi^{g'}}$. ∎

The disjoint union of two $\varphi$-sets with invariant digraphs gives the direct sum of the graph-gated tensors (the spaces in (3.1) split), so direct sums of graph-gated tensors are graph-gated.

## 5. Realising patterns, with explicit formats

**Proposition B (one divisibility condition).** Let $D$ be a finite nonempty set of integers $\ge2$. Let $X=\bigsqcup_{d\in D}\mathbb{Z}/d$ with $\varphi=+1$ on each cycle. Let $E$ consist of the pairs $((d,i),(d,i+t))$ for $d\in D$ and $1\le t\le\lfloor d/2\rfloor$, and all pairs $((d,i),(d',j))$ for $d<d'$ in $D$. Then $T_G$ realises
$$\delta(m)=[\,\text{no }d\in D\text{ divides }m\,],$$
it has format $(n+|E|)\times2n\times2n$ with $n=\sum_{d\in D}d$ and $|E|=\sum_{d}d\lfloor d/2\rfloor+\sum_{d<d'}dd'$, and $\mathrm{GR}=2n-1$.

*Proof.* $E$ is $\varphi$-invariant. $G$ is complete without loops: inside a cycle, every nonzero residue $r$ or its negative lies in $[1,\lfloor d/2\rfloor]$, and two different cycles are completely joined. So $\alpha(G)=1$, and a nonempty $\varphi^m$-invariant independent set is a single point fixed by $\varphi^m$. A point of $\mathbb{Z}/d$ is fixed by $\varphi^m$ iff $d\mid m$. Apply Theorem A. ∎

In particular, for any $k\ge2$, $X=\mathbb{Z}/k$ with offsets $1,\dots,\lfloor k/2\rfloor$ realises $[k\nmid m]$ in format $(k+k\lfloor k/2\rfloor)\times2k\times2k$. For an odd prime $p$ this is $\tfrac{p(p+1)}2\times2p\times2p$.

**Corollary C (all admissible patterns).** Let $N\ge1$ and let $\delta:\mathbb{Z}_{\ge1}\to\mathbb{Z}_{\ge0}$ depend only on $\gcd(m,N)$, with $\delta(N)=0$ and $\delta(g)\ge\delta(g')$ whenever $g\mid g'\mid N$. Then $\delta$ is realised by a graph-gated tensor.

That every such $\delta$ is realisable was first proved in Hexagon 2612.04554, section "Étale-Algebra Tensors and Finite-Field Oscillation Patterns". The proof below reproves it within the graph-gated family and gives smaller formats.

*Proof.* For $j\ge1$ let $D_j=\{g\mid N:\delta(g)\ge j\}$. Each $D_j$ is closed under taking divisors, does not contain $N$, and $\delta(m)=\sum_{j\ge1}[\gcd(m,N)\in D_j]$. Fix $j$ with $D_j\neq\emptyset$; then $1\in D_j$. Let $A_j$ be the set of minimal elements, under divisibility, of the set of divisors of $N$ not in $D_j$; this set is closed under multiples inside the divisors of $N$ and contains $N$. Every element of $A_j$ is $>1$, and $\gcd(m,N)\notin D_j$ iff some $d\in A_j$ divides $\gcd(m,N)$, iff some $d\in A_j$ divides $m$. So $[\gcd(m,N)\in D_j]=[\text{no }d\in A_j\text{ divides }m]$, which is realised by Proposition B. Take the direct sum over the finitely many $j$ with $D_j\ne\emptyset$. ∎

**Proposition D (format of order $p^{3/2}$ for $[p\nmid m]$).** Let $p$ be an odd prime, $1\le s\le(p-1)/2$, and $f=\lfloor p/(s+1)\rfloor-1\ge0$. Let $X=\mathbb{Z}/p\sqcup F$ with $\varphi=+1$ on $\mathbb{Z}/p$ and the identity on a set $F$ of $f$ points. Let $E$ consist of the pairs $(i,i+t)$, $i\in\mathbb{Z}/p$, $1\le t\le s$, and all pairs $(y,i)$ with $y\in F$, $i\in\mathbb{Z}/p$. Then $T_G$ realises $[p\nmid m]$ and has format
$$\big(p+f+p(s+f)\big)\times2(p+f)\times2(p+f),\qquad \mathrm{GR}=2p+f-1.$$
With $s=\lceil\sqrt p\,\rceil-1$ the first dimension is at most $2p^{3/2}+\sqrt p$.

*Proof.* $E$ is invariant. In $G$, two points of $\mathbb{Z}/p$ are adjacent iff their cyclic distance is in $[1,s]$ (as $2s<p$); every point of $F$ is adjacent to every point of $\mathbb{Z}/p$; $F$ is independent; there are no loops. An independent set meeting $F$ lies in $F$. An independent set in $\mathbb{Z}/p$ consists of points at pairwise cyclic distance $\ge s+1$; listing $k$ such points around the cycle, the $k$ gaps are each $\ge s+1$ and sum to $p$, so $k\le\lfloor p/(s+1)\rfloor$, and $0,s+1,\dots,(k-1)(s+1)$ with $k=\lfloor p/(s+1)\rfloor$ attains this. Hence $\alpha(G)=\max(f,\lfloor p/(s+1)\rfloor)=f+1$. If $p\mid m$, then $\varphi^m=\mathrm{id}$ and $\alpha_{\varphi^m}=\alpha$. If $p\nmid m$, then $\varphi^m$ is transitive on $\mathbb{Z}/p$, so an invariant set meeting $\mathbb{Z}/p$ contains all of it and is not independent ($s\ge1$); thus $\alpha_{\varphi^m}=f$. So $\delta_G=[p\nmid m]$ by Theorem A. Here $n=p+f$ and $|E|=ps+fp$. For $s+1=\lceil\sqrt p\,\rceil$ (which satisfies $s\le(p-1)/2$ for $p\ge3$) we have $s\le\sqrt p$ and $f\le\sqrt p-1$, so $p+f+p(s+f)\le p+\sqrt p-1+p(2\sqrt p-1)\le2p^{3/2}+\sqrt p$. ∎

For comparison: the construction of Hexagon 2612.04554 for $[p\nmid m]$ has format $p^2\times2p\times2p$; Proposition B gives $\tfrac{p(p+1)}2\times2p\times2p$; Proposition D gives first dimension $O(p^{3/2})$ at the price of slightly larger second and third dimensions.

## 6. The amplitude barrier

**Theorem E.** Let $G$ be a finite graph (loops allowed) on a set of $n$ vertices and $\psi$ an automorphism of $G$. Then
$$2\alpha(G)-\alpha_\psi(G)\le n.$$

*Proof.* Let $U$ be a maximum independent set, and for a $\langle\psi\rangle$-orbit $O$ put $f_O=|U\cap O|/|O|$.

(i) If $O$ contains a loop, then every vertex of $O$ is looped and $U\cap O=\emptyset$. If $O$ contains an edge $\{x,\psi^dx\}$ with $0<d<|O|$, then all $\{\psi^ix,\psi^{i+d}x\}$ are edges; identifying $O$ with $\mathbb{Z}/\ell$ ($\ell=|O|$), these edges contain a disjoint union of cycles of length $\ell/\gcd(\ell,d)\ge2$ (single edges when this length is $2$) covering $O$, so $f_O\le1/2$.

(ii) Let $\mathcal{W}$ be the set of orbits containing no edge or loop. Let $O,O'\in\mathcal{W}$ be joined by at least one edge. Since $\langle\psi\rangle$ acts transitively on $O$ and on $O'$ and preserves edges, each vertex of $O$ has the same number $k\ge1$ of neighbours in $O'$, and each vertex of $O'$ has the same number $k'\ge1$ in $O$, with $|O|k=|O'|k'$. The $|U\cap O|\,k$ edges leaving $U\cap O$ end in $O'\setminus U$, and each vertex there receives at most $k'$ of them. So $|U\cap O|k\le(|O'|-|U\cap O'|)k'$; dividing by $|O|k=|O'|k'$ gives $f_O+f_{O'}\le1$.

(iii) Let $\mathcal{I}=\{O\in\mathcal{W}:f_O>1/2\}$. By (ii) no two orbits of $\mathcal{I}$ are joined, so $\bigcup\mathcal{I}$ is a $\psi$-invariant independent set and $|\bigcup\mathcal{I}|\le\alpha_\psi(G)$. By (i) and the definition of $\mathcal{I}$,
$$\alpha(G)=\sum_O|U\cap O|\le\tfrac12\Big(n-\big|\textstyle\bigcup\mathcal{I}\big|\Big)+\big|\textstyle\bigcup\mathcal{I}\big|\le\tfrac12\big(n+\alpha_\psi(G)\big).\qquad∎$$

**Corollary F.** Let $T$ be a graph-gated tensor, or a direct sum of graph-gated tensors (which is again graph-gated). Then
$$\limsup_m\mathrm{AR}_{\mathbb{F}_{q^m}}(T)-\liminf_m\mathrm{AR}_{\mathbb{F}_{q^m}}(T)\le\tfrac13\,\mathrm{GR}(T),\qquad\limsup_m\frac{\mathrm{AR}_{\mathbb{F}_{q^m}}(T)}{\mathrm{GR}(T)}\le\frac43.$$
Both bounds are attained by the directed cycle on $\mathbb{Z}/k$ for every even $k$.

*Proof.* Write $T=T_G$ with $n=|X|$, $\alpha=\alpha(G)$, $\alpha_\varphi=\alpha_\varphi(G)$. By Theorem A, $\mathrm{AR}_{\mathbb{F}_{q^m}}-\mathrm{GR}-\delta_G(m)\to0$. Since $\alpha_{\varphi^m}\ge\alpha_\varphi$ with equality for $m\equiv1\pmod N$, and $\delta_G(m)=0$ for $N\mid m$, the limsup of AR is $\mathrm{GR}+\alpha-\alpha_\varphi$ and the liminf is $\mathrm{GR}$. So the amplitude is $\alpha-\alpha_\varphi$, while $\mathrm{GR}=2n-\alpha$. If $\alpha\ge n/2$, Theorem E gives $\alpha-\alpha_\varphi\le n-\alpha\le(2n-\alpha)/3$. If $\alpha<n/2$, then $\alpha-\alpha_\varphi\le\alpha<(2n-\alpha)/3$. The second bound follows: $\limsup\mathrm{AR}=\mathrm{GR}+(\alpha-\alpha_\varphi)\le\frac43\mathrm{GR}$. For the directed cycle on $\mathbb{Z}/k$, $k$ even, $G$ is a $k$-cycle (an edge if $k=2$), so $\alpha=k/2$; the only invariant independent set is $\emptyset$, so $\alpha_\varphi=0$. The amplitude is $k/2$ and $\mathrm{GR}=3k/2$. ∎

So the answer to Question 17.4 of Hexagon 2612.04006 is positive on the whole graph-gated class. Hexagon 2612.04554 reports tensors that exceed this bound, built from couplings of higher arity; Corollary F shows that some coupling beyond graphs is unavoidable for that purpose.

## References

- S. Kopparty, G. Moshkovitz and J. Zuiddam, Geometric rank of tensors and subrank of matrix multiplication, arXiv:2002.09472.
- *Analytic rank of bilinear maps along finite-field extensions: oscillation in order three, asymptotic periodicity, and the constant $C_3$*, Hexagon 2612.04006.
- T. S. Tomar, Hexagon 2612.04554, section "Étale-Algebra Tensors and Finite-Field Oscillation Patterns".
