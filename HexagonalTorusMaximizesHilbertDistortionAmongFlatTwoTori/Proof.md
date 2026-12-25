# The hexagonal torus maximises the Hilbert distortion among flat 2-tori

## 1. Definitions and statement

**Distortion.** Let $(X,d)$ be a metric space. For an injective map $f$ from $X$ into a real Hilbert space $H$, the distortion is $\operatorname{dist}(f)=\operatorname{Lip}(f)\operatorname{Lip}(f^{-1})$, where $f^{-1}$ is defined on $f(X)$; it is $\infty$ if $f$ is not injective or not bi-Lipschitz. Equivalently, $\operatorname{dist}(f)\le D$ if and only if, after multiplying $f$ by a positive constant, $d(x,y)\le\|f(x)-f(y)\|\le D\,d(x,y)$ for all $x,y$. The Hilbert distortion $c_2(X)$ is the infimum of $\operatorname{dist}(f)$ over all real Hilbert spaces $H$ and all maps $f$. A map into $\mathbb C^m$ is regarded as a map into $\mathbb R^{2m}$. The number $c_2(X)$ does not change if the metric is multiplied by a positive constant.

**Flat tori.** For a lattice $\Lambda\subset\mathbb R^n$ (a discrete subgroup of rank $n$) let $T_\Lambda=\mathbb R^n/\Lambda$ with the metric $d_\Lambda(x,y)=\min_{\lambda\in\Lambda}|x-y-\lambda|$. We write $d_\Lambda(x)=d_\Lambda(x,0)$. A lattice in $\mathbb R^2$ is *hexagonal* if it is the image of
$$A_2=\mathbb Z(1,0)+\mathbb Z\big(\tfrac12,\tfrac{\sqrt3}{2}\big)$$
under a similarity (a rotation or reflection followed by a scaling), and *rectangular* if it has an orthogonal basis. Similar lattices give tori with the same $c_2$.

**Theorem 1.** For every lattice $\Lambda\subset\mathbb R^2$,
$$\frac{\pi}{2}\;\le\;c_2(T_\Lambda)\;\le\;\pi\sqrt{\frac{8}{27}}=\frac{2\sqrt2\,\pi}{3\sqrt3}\approx1.7101,$$
and $c_2(T_\Lambda)=\pi\sqrt{8/27}$ if and only if $\Lambda$ is hexagonal. More precisely, if $(v_0,v_1,v_2)$ is an obtuse superbase of $\Lambda$ with Selling parameters $q_0,q_1,q_2$ and Selling coordinates $\theta_0,\theta_1,\theta_2$ (Section 4), then the map
$$F_\Lambda(x)=\frac{1}{2\pi}\Big(\sqrt{q_0}\,e^{2\pi i\theta_0(x)},\ \sqrt{q_1}\,e^{2\pi i\theta_1(x)},\ \sqrt{q_2}\,e^{2\pi i\theta_2(x)}\Big)\in\mathbb C^3$$
is well defined on $T_\Lambda$ and has distortion at most $\pi\sqrt{8/27}$, with equality if and only if $\Lambda$ is hexagonal.

The lower bound $\pi/2$ holds in every dimension (Proposition 3.1); it is attained by rectangular lattices (Remark 3.2). The value $c_2(T_{A_2})=\pi\sqrt{8/27}$ is due to Moustrou and Vallentin [MV]; Section 7 gives a short proof of the lower half.

## 2. A Fourier identity

Let $V$ be an $n$-dimensional real inner product space with norm $\|\cdot\|_V$, let $\Gamma\subset V$ be a lattice, $T=V/\Gamma$ with metric $d(x)=\min_{\gamma\in\Gamma}\|x-\gamma\|_V$ and normalised Haar measure $dx$. Let $\Gamma^*=\{\xi\in V^*:\xi(\Gamma)\subset\mathbb Z\}$. The characters $x\mapsto e^{2\pi i\xi(x)}$, $\xi\in\Gamma^*$, form an orthonormal basis of $L^2(T)$. For $\xi\in V^*$ let $|\xi|_*^2=\sum_{l}\xi(e_l)^2$ for any $\|\cdot\|_V$-orthonormal basis $(e_l)$ of $V$; this is the squared dual norm.

**Lemma 2.1.** Let $f:T\to H$ satisfy $d(x-y)\le\|f(x)-f(y)\|\le D\,d(x-y)$ for all $x,y\in T$. Then there are numbers $a_\xi\in[0,\infty)$, $\xi\in\Gamma^*$, such that

(a) for every $y\in V$, $\displaystyle I(y):=\int_T\|f(x+y)-f(x)\|^2\,dx=\sum_{\xi\in\Gamma^*}a_\xi\,4\sin^2(\pi\xi(y))$;

(b) for every $v\in V$, $\displaystyle\sum_\xi a_\xi\,4\pi^2\xi(v)^2\le D^2\|v\|_V^2$, and consequently $\displaystyle\sum_\xi a_\xi\,4\pi^2|\xi|_*^2\le nD^2$;

(c) for every $y\in V$, $I(y)\ge d(y)^2$.

*Proof.* The map $f$ is Lipschitz, hence continuous, so $f(T)$ is compact and its closed linear span $H_0$ is separable. Let $(h_j)$ be a countable orthonormal basis of $H_0$ and $f_j(x)=\langle f(x),h_j\rangle$; these are continuous real functions on $T$ with Fourier coefficients $\hat f_j(\xi)$. Put $a_\xi=\sum_j|\hat f_j(\xi)|^2$. By Parseval and Tonelli, $\sum_\xi a_\xi=\sum_j\|f_j\|_2^2=\int_T\|f\|^2<\infty$, so every $a_\xi$ is finite.

(a) For fixed $y$, $\|f(x+y)-f(x)\|^2=\sum_j|f_j(x+y)-f_j(x)|^2$. The function $x\mapsto f_j(x+y)-f_j(x)$ has Fourier coefficients $(e^{2\pi i\xi(y)}-1)\hat f_j(\xi)$, and $|e^{i\alpha}-1|^2=4\sin^2(\alpha/2)$. Integrating over $T$ and using Parseval for each $j$ and Tonelli gives (a).

(c) For every $x$, $\|f(x+y)-f(x)\|\ge d\big((x+y)-x\big)=d(y)$; integrate.

(b) For $\varepsilon>0$ we have $d(\varepsilon v)\le\varepsilon\|v\|_V$, so $I(\varepsilon v)\le D^2\varepsilon^2\|v\|_V^2$. By (a),
$\sum_\xi a_\xi\,4\sin^2(\pi\varepsilon\xi(v))\,\varepsilon^{-2}\le D^2\|v\|_V^2$. Each term tends to $a_\xi\,4\pi^2\xi(v)^2$ as $\varepsilon\to0$, and Fatou's lemma for series gives the first inequality. Summing it over an orthonormal basis $v=e_1,\dots,e_n$ gives the second. ∎

We shall also use three elementary facts.

(J) *Jordan's inequality:* $\sin(\pi x)\ge 2x$ for $x\in[0,\tfrac12]$, because $\sin(\pi x)$ is concave on $[0,\tfrac12]$ and $2x$ is its chord. Hence $\sin^2(\pi x)\ge4x^2$ for $|x|\le\tfrac12$, with equality only for $x\in\{0,\pm\tfrac12\}$.

(S) $|\sin x|\le|x|$ for all real $x$.

(K) $\operatorname{sinc}(x)=\sin(x)/x$ is strictly decreasing on $(0,\pi)$: its derivative is $(x\cos x-\sin x)/x^2$, and $x\cos x-\sin x$ vanishes at $0$ and has derivative $-x\sin x<0$ on $(0,\pi)$.

## 3. The lower bound $\pi/2$

**Proposition 3.1.** For every lattice $\Lambda\subset\mathbb R^n$, $n\ge1$, we have $c_2(T_\Lambda)\ge\pi/2$.

*Proof.* Let $f$ satisfy $d_\Lambda(x-y)\le\|f(x)-f(y)\|\le D\,d_\Lambda(x-y)$ and take $a_\xi$ as in Lemma 2.1 with $V=\mathbb R^n$, $\Gamma=\Lambda$. Let $v_1$ be a shortest non-zero vector of $\Lambda$. Then $d_\Lambda(v_1/2)=|v_1|/2$: for $\lambda\in\Lambda$ the vector $v_1-2\lambda$ is a non-zero lattice vector (otherwise $\lambda$ would be a non-zero lattice vector shorter than $v_1$), so $|v_1/2-\lambda|=|v_1-2\lambda|/2\ge|v_1|/2$. For $\xi\in\Lambda^*$ the number $m=\xi(v_1)$ is an integer, and $\sin^2(\pi m/2)\le m^2$, since the left side is $0$ for even $m$ and $1$ for odd $m$. By Lemma 2.1 (c), (a), (b),
$$\frac{|v_1|^2}{4}\le I(v_1/2)=\sum_\xi a_\xi\,4\sin^2\!\big(\tfrac{\pi}{2}\xi(v_1)\big)\le 4\sum_\xi a_\xi\,\xi(v_1)^2\le\frac{D^2|v_1|^2}{\pi^2}.$$
Hence $D^2\ge\pi^2/4$, and taking the infimum over $f$ gives the claim. ∎

**Remark 3.2.** If $\Lambda\subset\mathbb R^2$ has an orthogonal basis $b_1,b_2$, write $x=t_1b_1+t_2b_2$ and let $\|t\|$ denote the distance from $t\in\mathbb R$ to $\mathbb Z$. Then $d_\Lambda(x)^2=|b_1|^2\|t_1\|^2+|b_2|^2\|t_2\|^2$, and the map $x\mapsto(2\pi)^{-1}\big(|b_1|e^{2\pi it_1},|b_2|e^{2\pi it_2}\big)$ satisfies $\|f(x)-f(0)\|^2=\pi^{-2}\sum_k|b_k|^2\sin^2(\pi t_k)$, which lies between $(4/\pi^2)d_\Lambda(x)^2$ (by (J)) and $d_\Lambda(x)^2$ (by (S)); the same holds for differences. So $c_2(T_\Lambda)=\pi/2$ for rectangular $\Lambda$. This is standard.

## 4. Obtuse superbases and Selling coordinates

**Lemma 4.1.** Every lattice $\Lambda\subset\mathbb R^2$ has an *obtuse superbase*: vectors $v_0,v_1,v_2\in\Lambda$ with $v_0+v_1+v_2=0$, $\{v_1,v_2\}$ a basis of $\Lambda$, and $p_{ij}:=-\langle v_i,v_j\rangle\ge0$ for $i\ne j$. For such a superbase put $q_0=p_{12}$, $q_1=p_{02}$, $q_2=p_{01}$. Then:

1. Every $x\in\mathbb R^2$ can be written $x=c_0v_0+c_1v_1+c_2v_2$, with $(c_0,c_1,c_2)$ unique up to adding a multiple of $(1,1,1)$. Hence $\theta_0=c_1-c_2$, $\theta_1=c_2-c_0$, $\theta_2=c_0-c_1$ are well-defined linear functions of $x$, and $\theta_0+\theta_1+\theta_2=0$.
2. (Selling's formula) $|x|^2=\sum_kq_k\,\theta_k(x)^2$.
3. The map $x\mapsto\theta(x)$ is a linear isomorphism of $\mathbb R^2$ onto $P=\{\theta\in\mathbb R^3:\theta_0+\theta_1+\theta_2=0\}$ that maps $\Lambda$ onto $P\cap\mathbb Z^3$.
4. At most one $q_k$ is zero.
5. If $q_0=q_1=q_2$, then $\Lambda$ is hexagonal. Conversely, every hexagonal lattice has an obtuse superbase with $q_0=q_1=q_2$.

Consequently $T_\Lambda$ is isometric to $P/(P\cap\mathbb Z^3)$ with the metric
$$d_q(\theta)^2=\min_{n\in P\cap\mathbb Z^3}\sum_kq_k(\theta_k-n_k)^2 .$$

*Proof.* *Existence.* Let $v_1$ be a shortest non-zero vector of $\Lambda$. It is primitive (if $v_1=kw$ with $w\in\Lambda$ and $k\ge2$, then $w$ is shorter), so it extends to a basis $\{v_1,b\}$ of $\Lambda$. Replacing $b$ by $b+kv_1$ for a suitable integer $k$ gives $|\langle v_1,b\rangle|\le|v_1|^2/2$, and replacing $b$ by $-b$ if necessary gives $v_2:=b$ with $-|v_1|^2/2\le\langle v_1,v_2\rangle\le0$. Put $v_0=-v_1-v_2$. Then $p_{12}=-\langle v_1,v_2\rangle\ge0$, $p_{01}=|v_1|^2+\langle v_1,v_2\rangle\ge|v_1|^2/2\ge0$, and $p_{02}=|v_2|^2+\langle v_1,v_2\rangle\ge|v_2|^2-|v_1|^2/2\ge0$, because $|v_2|\ge|v_1|$.

(1) The kernel of $(c_0,c_1,c_2)\mapsto\sum_kc_kv_k$ is $\mathbb R(1,1,1)$, because $v_1,v_2$ are independent and $v_0=-v_1-v_2$.

(2) Since $\sum_jv_j=0$, we have $|v_i|^2=-\sum_{j\ne i}\langle v_i,v_j\rangle=\sum_{j\ne i}p_{ij}$. Hence
$$|x|^2=\sum_ic_i^2\sum_{j\ne i}p_{ij}-\sum_{i\ne j}p_{ij}c_ic_j=\sum_{i<j}p_{ij}(c_i-c_j)^2=p_{12}\theta_0^2+p_{02}\theta_1^2+p_{01}\theta_2^2 .$$

(3) If $x=av_1+bv_2$ with $a,b\in\mathbb Z$, take $c=(0,a,b)$; then $\theta=(a-b,b,-a)\in\mathbb Z^3$. Conversely, if $\theta(x)\in\mathbb Z^3$, take the representative with $c_0=0$; then $c_2=\theta_1$ and $c_1=-\theta_2$ are integers, so $x\in\Lambda$. The map is injective ($\theta=0$ forces $c$ to be constant, so $x=0$), and both spaces have dimension $2$.

(4) Suppose $q_i=q_j=0$ for two distinct indices $i,j$, and let $k$ be the third index. By (3) there is $x\ne0$ with $\theta_i(x)=1$, $\theta_j(x)=-1$, $\theta_k(x)=0$, and by (2) $|x|^2=q_i+q_j=0$, a contradiction.

(5) If $q_k=q$ for all $k$, the lattice $P\cap\mathbb Z^3$ with the form $q\sum_k\theta_k^2$ has the basis $(1,-1,0)$, $(0,1,-1)$ (indeed $(a,b,-a-b)=a(1,-1,0)+(a+b)(0,1,-1)$), whose vectors have equal norm $2q$ and inner product $-q$, so they make an angle of $120^\circ$; such a lattice is hexagonal. Conversely, $A_2$ has the obtuse superbase $v_1=(1,0)$, $v_2=(-\tfrac12,\tfrac{\sqrt3}2)$, $v_0=(-\tfrac12,-\tfrac{\sqrt3}2)$, with $p_{ij}=\tfrac12$ for all $i\ne j$, and a similarity carries an obtuse superbase to an obtuse superbase, multiplying all $p_{ij}$ by the same factor.

The final statement follows from (2) and (3). ∎

## 5. The Selling embedding is 1-Lipschitz

Fix an obtuse superbase and write $F=F_\Lambda$. For $x,y\in\mathbb R^2$,
$$\|F(x)-F(y)\|^2=\sum_k\frac{q_k}{4\pi^2}\big|e^{2\pi i\theta_k(x)}-e^{2\pi i\theta_k(y)}\big|^2=\psi\big(\theta(x-y)\big),\qquad\psi(\theta):=\frac1{\pi^2}\sum_kq_k\sin^2(\pi\theta_k).$$
The function $\psi$ is $\mathbb Z^3$-periodic, so $F$ is well defined on $T_\Lambda$. Choosing $n\in P\cap\mathbb Z^3$ that attains $d_q(\theta)$, (S) gives $\psi(\theta)=\psi(\theta-n)\le\sum_kq_k(\theta_k-n_k)^2=d_q(\theta)^2$. So $\operatorname{Lip}(F)\le1$ and
$$\operatorname{dist}(F)^2\le\sup_{\theta\in P\setminus\mathbb Z^3}\frac{d_q(\theta)^2}{\psi(\theta)} .\tag{5.1}$$
Moreover $\psi(\theta)>0$ for $\theta\in P\setminus\mathbb Z^3$: if $\psi(\theta)=0$, then $\theta_k\in\mathbb Z$ for the (at least two, by Lemma 4.1(4)) indices with $q_k>0$, and then for the third as well, since $\sum_k\theta_k=0$. Hence $F$ is injective on $T_\Lambda$.

## 6. The main inequality

**Lemma 6.1 (tangent line).** Let
$$g(r)=\frac{\tfrac{8}{27}\sin^2(\pi r)-r^2}{1-2r}\quad(0\le r<\tfrac12),\qquad m=\frac{4\sqrt3\,\pi}{9}.$$
Then $g(r)\ge\tfrac13+m(r-\tfrac13)$ for all $r\in[0,\tfrac12)$, with equality only at $r=\tfrac13$. Moreover $g(0)=0$ and $g(r)>0$ for $0<r<\tfrac12$.

*Proof.* Multiplying by $1-2r>0$, it suffices to show that
$$h(r)=\tfrac{8}{27}\sin^2(\pi r)-r^2-(1-2r)\big(\tfrac13+m(r-\tfrac13)\big)$$
satisfies $h(r)>0$ for $r\in[0,\tfrac12)\setminus\{\tfrac13\}$. Since $\sin^2(\pi/3)=\tfrac34$, $h(\tfrac13)=\tfrac29-\tfrac19-\tfrac19=0$. Next
$$h'(r)=\tfrac{8\pi}{27}\sin(2\pi r)-2r+2\big(\tfrac13+m(r-\tfrac13)\big)-m(1-2r),$$
so $h'(\tfrac13)=\tfrac{8\pi}{27}\cdot\tfrac{\sqrt3}{2}-\tfrac m3=\tfrac{4\sqrt3\pi}{27}-\tfrac m3=0$. Finally
$$h''(r)=\tfrac{16\pi^2}{27}\cos(2\pi r)-2+4m\ge\tfrac{16\sqrt3\,\pi}{9}-\tfrac{16\pi^2}{27}-2 .$$
With $3.14<\pi<3.15$ and $\sqrt3>1.73$ we get $\tfrac{16\sqrt3\pi}{9}>\tfrac{16\cdot1.73\cdot3.14}{9}>9.65$ and $\tfrac{16\pi^2}{27}<\tfrac{16\cdot9.93}{27}<5.89$, so $h''>9.65-5.89-2>0$. Thus $h$ is strictly convex with $h(\tfrac13)=h'(\tfrac13)=0$, which proves the first claim. For the second, $g(0)=0$, and for $0<r<\tfrac12$, (J) gives $\tfrac8{27}\sin^2(\pi r)\ge\tfrac{32}{27}r^2>r^2$. ∎

**Lemma 6.2 (main lemma).** For all $q\in[0,\infty)^3$ and all $\theta\in P$,
$$d_q(\theta)^2\le\frac{8}{27}\sum_kq_k\sin^2(\pi\theta_k).$$

*Proof.* Let $m_k$ be an integer nearest to $\theta_k$ (ties broken arbitrarily) and $r_k=\theta_k-m_k\in[-\tfrac12,\tfrac12]$. Then $\sin^2(\pi\theta_k)=\sin^2(\pi r_k)$. Since $\sum_k\theta_k=0$, $\sum_kr_k=-\sum_km_k\in\mathbb Z$, and $|\sum_kr_k|\le\tfrac32$, so $\sum_kr_k\in\{-1,0,1\}$. Both sides of the claim are even in $\theta$, and replacing $\theta$ by $-\theta$ (with nearest integers $-m_k$) replaces $r$ by $-r$; so we may assume $\sum_kr_k\in\{0,1\}$. Write $R=\tfrac8{27}\sum_kq_k\sin^2(\pi r_k)$.

*Case $\sum_kr_k=0$.* Then $n=m$ lies in $P\cap\mathbb Z^3$, and by (J),
$d_q(\theta)^2\le\sum_kq_kr_k^2\le\tfrac14\sum_kq_k\sin^2(\pi r_k)\le R$.

*Case $\sum_kr_k=1$.* Then each $r_k\ge0$, since $r_k=1-r_i-r_j\ge0$ for $\{i,j,k\}=\{0,1,2\}$. For $j\in\{0,1,2\}$ the vector $n^{(j)}=m+e_j$ has coordinate sum $0$, so $n^{(j)}\in P\cap\mathbb Z^3$, and $\theta-n^{(j)}=r-e_j$. Hence for every probability vector $\lambda=(\lambda_0,\lambda_1,\lambda_2)$,
$$d_q(\theta)^2\le\sum_j\lambda_j\sum_kq_k\big(r-e_j\big)_k^2=\sum_kq_k\big[r_k^2+\lambda_k(1-2r_k)\big].\tag{6.1}$$
We choose a nearby lattice point at random, with probabilities $\lambda$, and it suffices to find $\lambda$ with
$$r_k^2+\lambda_k(1-2r_k)\le\tfrac8{27}\sin^2(\pi r_k)\quad\text{for each }k.\tag{6.2}$$
If some $r_{k_0}=\tfrac12$, take $\lambda=e_{k_0}$: for $k_0$ the condition reads $\tfrac14\le\tfrac8{27}$, and for $k\ne k_0$ it reads $r_k^2\le\tfrac8{27}\sin^2(\pi r_k)$, which holds by (J). Otherwise all $r_k\in[0,\tfrac12)$ and (6.2) reads $\lambda_k\le g(r_k)$. By Lemma 6.1 and $\sum_kr_k=1$,
$$\sum_kg(r_k)\ge\sum_k\big[\tfrac13+m(r_k-\tfrac13)\big]=1,$$
so $\lambda_k:=g(r_k)\big/\sum_jg(r_j)$ satisfies $0\le\lambda_k\le g(r_k)$. ∎

**Lemma 6.3 (equality analysis).** Assume that at most one $q_k$ is zero, and let $\theta\in P\setminus\mathbb Z^3$.

(a) If $\theta\notin\pm(\tfrac13,\tfrac13,\tfrac13)+\mathbb Z^3$, the inequality of Lemma 6.2 is strict.

(b) If $\theta\in\pm(\tfrac13,\tfrac13,\tfrac13)+\mathbb Z^3$, then $d_q(\theta)^2=\tfrac{Q}{9}+\tfrac13\min_kq_k$, where $Q=q_0+q_1+q_2$, and
$$\frac{d_q(\theta)^2}{\psi(\theta)}=\frac{4\pi^2}{27}\Big(1+\frac{3\min_kq_k}{Q}\Big)\le\frac{8\pi^2}{27},$$
with equality if and only if $q_0=q_1=q_2$.

*Proof.* By Section 5, $\psi(\theta)>0$, so there is an index $k$ with $q_k>0$ and $r_k\ne0$. We use the notation and the normalisation $\sum_kr_k\in\{0,1\}$ of the proof of Lemma 6.2; under it, $\theta\in\pm(\tfrac13,\tfrac13,\tfrac13)+\mathbb Z^3$ means exactly $r=(\tfrac13,\tfrac13,\tfrac13)$ (the nearest integers are then unique, and $r=(-\tfrac13,-\tfrac13,-\tfrac13)$ has been reflected).

(a) In the case $\sum_kr_k=0$, the last inequality in the proof is strict, because $\tfrac14<\tfrac8{27}$ and $\sum_kq_k\sin^2(\pi r_k)=\pi^2\psi(\theta)>0$. In the case $\sum_kr_k=1$ with some $r_{k_0}=\tfrac12$, the inequality (6.2) is strict for every $k$ with $r_k\ne0$ ($\tfrac14<\tfrac8{27}$ for $k_0$, and $r_k^2\le\tfrac14\sin^2(\pi r_k)<\tfrac8{27}\sin^2(\pi r_k)$ for the others); summing with the weights $q_k$, and using an index with $q_k>0$, $r_k\ne0$, gives strict inequality. In the case $\sum_kr_k=1$ with all $r_k<\tfrac12$ and $r\ne(\tfrac13,\tfrac13,\tfrac13)$, some $r_k\ne\tfrac13$, so Lemma 6.1 gives $\sum_jg(r_j)>1$; hence $\lambda_k<g(r_k)$ whenever $g(r_k)>0$, that is whenever $r_k>0$, and (6.2) is strict for those $k$, while for $r_k=0$ both sides of (6.2) vanish. Strictness follows as before.

(b) By symmetry take $\theta\in(\tfrac13,\tfrac13,\tfrac13)+\mathbb Z^3$. The residuals $\theta-n$, $n\in P\cap\mathbb Z^3$, are exactly the vectors $\rho=(\tfrac13,\tfrac13,\tfrac13)+w$ with $w\in\mathbb Z^3$ and $\sum_kw_k=-1$. Now $(\tfrac13+w_k)^2=\tfrac19$ if $w_k=0$ and $\ge\tfrac49$ otherwise, and some $w_k\ne0$. Hence $\sum_kq_k\rho_k^2\ge\tfrac Q9+\tfrac13\min_kq_k$, with equality for $w=-e_k$ at an index $k$ minimising $q_k$. Also $\psi(\theta)=\tfrac{3}{4\pi^2}Q$. The ratio is as stated, and $\min_kq_k\le Q/3$ with equality if and only if all $q_k$ are equal. ∎

## 7. The lower bound for hexagonal lattices

**Proposition 7.1.** If $\Lambda$ is hexagonal, then $c_2(T_\Lambda)\ge\pi\sqrt{8/27}$.

*Proof.* By Lemma 4.1(5) and scaling, $T_\Lambda$ is isometric, up to a constant factor in the metric, to $T=V/\Gamma$ with $V=P$, the norm $\|\theta\|_V^2=\sum_k\theta_k^2$, and $\Gamma=P\cap\mathbb Z^3$. Let $f:T\to H$ satisfy $d\le\|\Delta f\|\le D\,d$ and take $a_\xi$ from Lemma 2.1 (here $n=2$).

*The dual lattice.* $\Gamma$ has the basis $f_1=(1,-1,0)$, $f_2=(0,1,-1)$. If $\xi\in\Gamma^*$ with $\xi(f_1)=a$, $\xi(f_2)=b$, then $k=(a+b,b,0)\in\mathbb Z^3$ satisfies $\langle k,f_1\rangle=a$, $\langle k,f_2\rangle=b$. Hence every $\xi\in\Gamma^*$ has the form $\xi(\theta)=\langle k,\theta\rangle$ with $k\in\mathbb Z^3$. Its dual norm is the length of the orthogonal projection of $k$ to $P$:
$$|\xi|_*^2=|k|^2-\tfrac13\Big(\sum_ik_i\Big)^2=\tfrac13\sum_{i<j}(k_i-k_j)^2 .$$

*The test point.* Let $h=(\tfrac13,\tfrac13,-\tfrac23)\in P$. By Lemma 6.3(b) with $q\equiv1$, $d(h)^2=\tfrac39+\tfrac13=\tfrac23$. For $\xi=\langle k,\cdot\rangle$ we have $\xi(h)=(k_1+k_2-2k_3)/3\equiv(k_1+k_2+k_3)/3\pmod 1$. If $3$ divides $\sum_ik_i$, then $\sin^2(\pi\xi(h))=0$. Otherwise $\sin^2(\pi\xi(h))=\sin^2(\pi/3)=\tfrac34$, and $k$ is not a constant vector, so at least two of the three differences $k_i-k_j$ are non-zero and $|\xi|_*^2\ge\tfrac23$. In both cases $4\sin^2(\pi\xi(h))\le\tfrac92|\xi|_*^2$.

By Lemma 2.1 (c), (a), (b),
$$\tfrac23=d(h)^2\le I(h)=\sum_\xi a_\xi\,4\sin^2(\pi\xi(h))\le\tfrac92\sum_\xi a_\xi|\xi|_*^2\le\tfrac92\cdot\frac{2D^2}{4\pi^2}=\frac{9D^2}{4\pi^2}.$$
Hence $D^2\ge 8\pi^2/27$. ∎

## 8. Proof of Theorem 1

*Upper bound.* By Lemma 4.1 we may compute in the coordinates $\theta$. Lemma 6.2 says $d_q(\theta)^2\le\tfrac{8\pi^2}{27}\psi(\theta)$, so by (5.1) $\operatorname{dist}(F_\Lambda)^2\le 8\pi^2/27$, and hence $c_2(T_\Lambda)\le\pi\sqrt{8/27}$ for every $\Lambda$.

*Strict inequality for non-hexagonal $\Lambda$.* If $\Lambda$ is not hexagonal, then by Lemma 4.1(5) the $q_k$ are not all equal, and by Lemma 4.1(4) at most one of them is zero. Let $\rho(\theta)=d_q(\theta)^2/\psi(\theta)$, a continuous function on $T\setminus\{0\}$, where $T=P/(P\cap\mathbb Z^3)$.

Near $0$: if $\theta\in P$ is a representative with $d_q(\theta)^2=\sum_kq_k\theta_k^2$, then, since two of the $q_k$ are positive and $\theta_k=-\theta_i-\theta_j$, the number $\varepsilon=\max_k|\theta_k|$ tends to $0$ as $d_q(\theta)\to0$. For $\varepsilon<1$, (K) gives $\sin^2(\pi\theta_k)\ge\operatorname{sinc}^2(\pi\varepsilon)\,(\pi\theta_k)^2$ for each $k$, so $\psi(\theta)\ge\operatorname{sinc}^2(\pi\varepsilon)\,d_q(\theta)^2$ and $\rho(\theta)\le\operatorname{sinc}^{-2}(\pi\varepsilon)$. Hence $\limsup_{\theta\to0}\rho(\theta)\le1$, and $\rho<2$ on a punctured neighbourhood $U$ of $0$.

On the compact set $T\setminus U$, $\rho$ attains its maximum, and by Lemma 6.3 every value of $\rho$ there is $<8\pi^2/27$: at points outside $\pm(\tfrac13,\tfrac13,\tfrac13)+\mathbb Z^3$ by item (a) of that lemma (note $d_q^2<\tfrac8{27}\pi^2\psi$ is the same as $\rho<\tfrac{8\pi^2}{27}$), and at the two remaining points by item (b), since the $q_k$ are not all equal. As $2<8\pi^2/27$, we get $\sup\rho<8\pi^2/27$, so $c_2(T_\Lambda)\le\operatorname{dist}(F_\Lambda)<\pi\sqrt{8/27}$.

*Hexagonal lattices.* Proposition 7.1 and the upper bound give $c_2(T_\Lambda)=\operatorname{dist}(F_\Lambda)=\pi\sqrt{8/27}$.

*Lower bound.* Proposition 3.1. ∎

## References

- [BDMQV] B. Blum-Smith, H. Derksen, D. G. Mixon, Y. Qaddura, B. Vose, *Estimating the Euclidean distortion of an orbit space*, arXiv:2506.04425 (2025).
- [HLVZ] A. Heimendahl, M. Lücke, F. Vallentin, M. C. Zimmermann, *A semidefinite program for least distortion embeddings of flat tori into Hilbert spaces*, Math. Programming Ser. B, to appear; arXiv:2210.11952.
- [MV] P. Moustrou, F. Vallentin, *Least distortion Euclidean embeddings of flat tori*, Proceedings of ISSAC 2023.
