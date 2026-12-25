# Fourier lower bounds and weighted embeddings for flat tori

This file collects the general tools used in [Permutohedral tori](PermutohedralTori.md) and [Root lattice tori](RootLatticeTori.md).

## 1. Setting

**Distortion.** For an injective map $f$ from a metric space $(X,d)$ into a real Hilbert space, $\operatorname{dist}(f)=\operatorname{Lip}(f)\operatorname{Lip}(f^{-1})$ (and $\infty$ if $f$ is not bi-Lipschitz onto its image). Equivalently $\operatorname{dist}(f)\le D$ if and only if, after multiplying $f$ by a positive constant, $d(x,y)\le\|f(x)-f(y)\|\le D\,d(x,y)$ for all $x,y$. The Hilbert distortion $c_2(X)$ is the infimum of $\operatorname{dist}(f)$ over all real Hilbert spaces and all maps. Maps into $\mathbb C^m$ are maps into $\mathbb R^{2m}$. The number $c_2$ is unchanged when the metric is multiplied by a constant.

**Flat tori.** Let $L$ be a lattice in an $n$-dimensional Euclidean space $E$ (for us $E=\mathbb R^n$ or a linear subspace of $\mathbb R^N$ with the induced inner product). Put $L^*=\{u\in E:\langle u,\ell\rangle\in\mathbb Z\ \forall\ell\in L\}$, $T=E/L$, and $d(x)=\operatorname{dist}(x,L)=\min_{\ell\in L}|x-\ell|$, so that the metric of $T$ is $d(x-y)$. We write $c_2(E/L)$ for $c_2(T)$; it depends only on $L$ up to similarity. The Voronoi cell is $V(L)=\{x\in E:|x|\le|x-\ell|\ \forall\ell\in L\}$; every point of $E$ is congruent modulo $L$ to a point of $V(L)$, and $d(x)=|x|$ on $V(L)$.

**Elementary inequalities.** (J) Jordan: $\sin(\pi x)\ge2x$ on $[0,\tfrac12]$ (concavity and the chord), so $\sin^2(\pi x)\ge4x^2$ for $|x|\le\tfrac12$, with equality only at $x\in\{0,\pm\frac12\}$. (S) $|\sin x|\le|x|$.

## 2. The Fourier identity and the test-point bound

**Lemma 2.1.** Let $f:T\to H$ satisfy $d(x-y)\le\|f(x)-f(y)\|\le D\,d(x-y)$. Then there are numbers $a_u\ge0$, $u\in L^*$, with $\sum_ua_u<\infty$, such that

(a) $I(y):=\int_T\|f(x+y)-f(x)\|^2\,dx=\sum_{u\in L^*}a_u\,4\sin^2(\pi\langle u,y\rangle)$ for all $y\in E$ (normalised Haar measure);

(b) $I(y)\ge d(y)^2$ for all $y$;

(c) $\sum_ua_u\,4\pi^2\langle u,v\rangle^2\le D^2|v|^2$ for all $v\in E$, and hence $\sum_ua_u\,4\pi^2|u|^2\le nD^2$.

*Proof.* Since $f$ is Lipschitz, $f(T)$ is compact and its closed linear span is separable; let $(h_k)$ be a countable orthonormal basis of it and $f_k=\langle f,h_k\rangle$, continuous real functions on $T$ with Fourier coefficients $\hat f_k(u)$, $u\in L^*$. Put $a_u=\sum_k|\hat f_k(u)|^2$; by Parseval and Tonelli $\sum_ua_u=\int_T\|f\|^2<\infty$.
(a) $\|f(x+y)-f(x)\|^2=\sum_k|f_k(x+y)-f_k(x)|^2$, the $k$-th function has coefficients $(e^{2\pi i\langle u,y\rangle}-1)\hat f_k(u)$, and $|e^{i\alpha}-1|^2=4\sin^2(\alpha/2)$; apply Parseval for each $k$ and Tonelli.
(b) $\|f(x+y)-f(x)\|\ge d(y)$ for every $x$.
(c) $d(\varepsilon v)\le\varepsilon|v|$, so $I(\varepsilon v)\le D^2\varepsilon^2|v|^2$, that is $\sum_ua_u4\sin^2(\pi\varepsilon\langle u,v\rangle)\varepsilon^{-2}\le D^2|v|^2$. Let $\varepsilon\to0$ and use Fatou's lemma for series. Sum over an orthonormal basis of $E$ for the second statement. ∎

**Proposition 2.2 (test-point bound).** Let $\mu$ be a positive measure on $E$ with finite support such that
$$g_\mu(u):=\int4\sin^2(\pi\langle u,y\rangle)\,d\mu(y)\le|u|^2\qquad\text{for every }u\in L^*.$$
Then $c_2(E/L)^2\ge\dfrac{4\pi^2}{n}\displaystyle\int d(y)^2\,d\mu(y)$.

*Proof.* Let $D>c_2(E/L)$ and choose $f$ as in Lemma 2.1. Then $\int d^2\,d\mu\le\int I\,d\mu=\sum_ua_ug_\mu(u)\le\sum_ua_u|u|^2\le nD^2/(4\pi^2)$. Let $D$ decrease to $c_2$. ∎

**Lemma 2.3 (glue classes).** Let $L$ be integral, that is $L\subset L^*$. For $u,g\in L^*$ the number $\langle u,g\rangle$ modulo $1$ depends only on the cosets $[u],[g]\in L^*/L$; denote it $b([u],[g])$. For a coset $a\ne0$ let $N_a$ be the minimum of $|\cdot|^2$ on $a$ and let $g_a\in a$ attain it. Then $d(g_a)^2=N_a$.

*Proof.* For $\ell,\ell'\in L\subset L^*$, $\langle u+\ell,g+\ell'\rangle-\langle u,g\rangle=\langle u,\ell'\rangle+\langle\ell,g\rangle+\langle\ell,\ell'\rangle\in\mathbb Z$. And $d(g_a)^2=\min_{\ell\in L}|g_a-\ell|^2$ is the minimum of $|\cdot|^2$ over the coset $a$. ∎

**Corollary 2.4 (finite linear program on the discriminant group).** Let $L$ be integral and let $\beta_b\ge0$ for the non-zero cosets $b\in L^*/L$ satisfy
$$4\sum_{b\ne0}\beta_b\sin^2(\pi\,b(a,b))\le N_a\qquad\text{for every coset }a\ne0 .$$
Then $c_2(E/L)^2\ge\dfrac{4\pi^2}{n}\displaystyle\sum_{b\ne0}\beta_bN_b$.

*Proof.* Take $\mu=\sum_b\beta_b\delta_{g_b}$. For $u\in L^*$ in a coset $a\ne0$, $g_\mu(u)=4\sum_b\beta_b\sin^2(\pi b(a,b))\le N_a\le|u|^2$; for $u\in L$, $\langle u,g_b\rangle\in\mathbb Z$ and $g_\mu(u)=0$. Apply Proposition 2.2 and Lemma 2.3. ∎

## 3. Upper bounds from weights

**Proposition 3.1.** Let $z:L^*\to[0,\infty)$ be finitely supported with $z(u)=z(-u)$, and put
$$F_z(x)=4\sum_uz(u)\sin^2(\pi\langle u,x\rangle).$$
If $F_z(x)\ge|x|^2$ for all $x\in V(L)$ and $4\pi^2\sum_uz(u)\,uu^{\mathsf T}\preceq C\cdot\mathrm{Id}$, then the map $\varphi(x)=\big(\sqrt{z(u)}\,e^{2\pi i\langle u,x\rangle}\big)_u$ has distortion at most $\sqrt C$ on $T$, so $c_2(E/L)^2\le C$.

*Proof.* $\|\varphi(x)-\varphi(y)\|^2=F_z(x-y)$, and $F_z$ is $L$-periodic. Every point is congruent to a point of $V(L)$, where $d=|\cdot|$, so $F_z\ge d^2$ everywhere; in particular $\varphi$ is injective on $T$. For every $\ell\in L$, by (S), $F_z(w)=F_z(w-\ell)\le4\pi^2\sum_uz(u)\langle u,w-\ell\rangle^2\le C|w-\ell|^2$; minimise over $\ell$. ∎

## 4. Rigidity

**Proposition 4.1.** Let $\mu$ be as in Proposition 2.2 and let $G$ be a finite group of orthogonal maps of $E$ with $G(L)=L$. Suppose $c_2(E/L)^2=\frac{4\pi^2}{n}\int d^2\,d\mu$. Then there are numbers $a_u\ge0$ ($u\in L^*$), with $a_{\gamma u}=a_u$ for $\gamma\in G$ and $a_0=0$, such that $I(y):=\sum_ua_u4\sin^2(\pi\langle u,y\rangle)$ satisfies:

(i) $I(y)\ge d(y)^2$ for all $y$, and $I(y)=d(y)^2$ for $y$ in the support of $\mu$;

(ii) $\sum_ua_u\,4\pi^2\langle u,v\rangle^2\le c_2(E/L)^2|v|^2$ for all $v$;

(iii) $a_u=0$ for every $u\ne0$ with $g_\mu(u)<|u|^2$.

*Proof.* Take maps $f_k$ satisfying the hypothesis of Lemma 2.1 with constants $D_k$ decreasing to $c_2$, and let $a^{(k)}$ be the numbers given by that lemma. Since $G$ preserves $L$, it preserves $L^*$ and $d$. Put $\bar a^{(k)}_u=|G|^{-1}\sum_{\gamma\in G}a^{(k)}_{\gamma u}$ for $u\ne0$ and $\bar a^{(k)}_0=0$ (the term $u=0$ contributes nothing to (a) or (c)). Then $\sum_u\bar a^{(k)}_u4\sin^2(\pi\langle u,y\rangle)=|G|^{-1}\sum_\gamma I_k(\gamma y)\ge|G|^{-1}\sum_\gamma d(\gamma y)^2=d(y)^2$, and in the same way (c) of Lemma 2.1 holds for $\bar a^{(k)}$ with $D_k$. In particular $\sum_u\bar a^{(k)}_u|u|^2\le nD_1^2/(4\pi^2)$, so each $\bar a^{(k)}_u$ is bounded in $k$. Since $L^*$ is countable, a diagonal subsequence converges pointwise to some $a_u\ge0$, which is $G$-invariant. The tails are uniformly small: $\sum_{|u|>R}\bar a^{(k)}_u4\sin^2(\cdot)\le4R^{-2}\sum_u\bar a^{(k)}_u|u|^2\le nD_1^2/(\pi^2R^2)$, and only finitely many $u$ have $|u|\le R$. Hence the sums converge for every $y$, and (i, first claim) follows. Fatou's lemma gives (ii) and $\sum_ua_u4\pi^2|u|^2\le nc_2^2$. Now
$$\int d^2\,d\mu\le\int I\,d\mu=\sum_ua_ug_\mu(u)\le\sum_ua_u|u|^2\le\frac{nc_2^2}{4\pi^2}=\int d^2\,d\mu ,$$
so all are equalities. As $I\ge d^2$ and $\mu$ has finite support with positive masses, the first equality gives $I=d^2$ on the support. The second gives $\sum_ua_u(|u|^2-g_\mu(u))=0$ with non-negative terms, which is (iii). ∎

## 5. Orthogonal sums

**Lemma 5.1.** If $L=L_1\oplus L_2$ is an orthogonal sum of lattices, then $c_2(E/L)=\max\big(c_2(E_1/L_1),c_2(E_2/L_2)\big)$.

*Proof.* For $x=(x_1,x_2)$ we have $d_L(x)^2=d_{L_1}(x_1)^2+d_{L_2}(x_2)^2$, because $|x-\ell|^2=|x_1-\ell_1|^2+|x_2-\ell_2|^2$ and the two minimisations are independent. Hence $x_1\mapsto(x_1,0)$ is an isometric embedding of $E_1/L_1$ into $E/L$, and similarly for $L_2$, which gives "$\ge$". Conversely, if $f_i$ satisfy $d_{L_i}\le\|\Delta f_i\|\le D_id_{L_i}$, then $f=f_1\oplus f_2$ satisfies $d_L^2\le\|\Delta f\|^2\le D_1^2d_{L_1}^2+D_2^2d_{L_2}^2\le\max(D_1,D_2)^2d_L^2$. ∎
