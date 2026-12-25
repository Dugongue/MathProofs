# Smooth images of two sequences: the curved two-summand theorem

We prove that one compact set of measure close to $1$ contains no nondegenerate $C^2$ image $G(X\times Y)$ of two convergent sequences whose depth sets satisfy the nested-window condition (Theorem 2.2). Consequences include the non-universality of product sets such as $\{1+2^{-2^n}\}\cdot\{1+e^{-m^2}\}$ and $\{1+2^{-2^{2^n}}\}\cdot\{1+1/m!\}$, although neither factor is known to be non-universal. We also determine exactly when the window condition holds if one depth set is lacunary (Proposition 3.4).

Notation and the window condition $W(U,V)$ are as in [The configuration lemma](ConfigurationLemma.md). A set $A\subset\mathbb R$ is *(measure) universal* if every measurable set of positive measure contains an affine copy $b+sA$, $s\ne0$. Note that $E$ contains no affine copy of a set $B$ as soon as it contains no affine copy of some subset of $B$; so every superset of a non-universal set is non-universal.

## 1. The radial theorem

**Theorem 2.1.** Let $(u_n)$ and $(v_n)$ be positive sequences tending to $0$, with value sets $U$ and $V$, and let $\eta>0$. There is a compact $E\subset[0,1]$ with $|E|>1-\eta$ with the following properties. Let $x\in\mathbb R$, $n_0\in\mathbb N$, $K\ge1$, and let $(r_n)$, $(\zeta_n)$ be real sequences with
$$\frac{|r_n|}{u_n}\in[1/K,K],\qquad\frac{|\zeta_n|}{v_n}\in[1/K,K]\qquad(n\ge n_0).$$

1. There are $i,j\ge n_0$ with $x+r_i+\zeta_j\notin E$.
2. If $W(U,V)$ holds, then also: for every array $(\varepsilon_{n,n'})$ with $|\varepsilon_{n,n'}|\le Ku_nv_{n'}$ for $n,n'\ge n_0$, there are $i,j\ge n_0$ with $x+r_i+\zeta_j+\varepsilon_{i,j}\notin E$.

Statement 1 is the radial two-summand theorem of [H, Theorem 7.1], in tail form; [H] is *The two-summand case of the Erdős similarity conjecture with independent dilations* (Hexagon 2612.05234). Statement 2 is new.

*Proof.* For $M\in\mathbb N$ put $p_M=\eta2^{-M}/8$, $L_M=M^3$, $U_M=\{u_n/M:n\ge M\}$ and $V_M=\{v_n/M:n\ge M\}$; these accumulate at $0$. Apply Lemma 1.3 of [The configuration lemma](ConfigurationLemma.md) to $U_M,V_M,L_M,p_M$: part (B) if $W(U,V)$ holds (its window hypothesis holds by Lemma 1.4), and part (A) otherwise. Call the resulting set $H_M$, with its scales $e^M_{h,i}\in U_M$ and $d^M_{h,j}\in V_M$. Then $[0,1]\setminus\bigcup_MH_M$ has measure $>1-\sum_M4p_M=1-\eta/2$, and by inner regularity it contains a compact $E$ with $|E|>1-\eta$.

Suppose that $x+r_i+\zeta_j+\varepsilon_{i,j}\in E$ for all $i,j\ge n_0$, where in case 1 we put $\varepsilon\equiv0$. The ratio bounds give $r_n,\zeta_n\to0$, and $|\varepsilon_{i,j}|\le Ku_iv_j\to0$ as $j\to\infty$. Since $E$ is closed, letting $j\to\infty$ gives $x+r_i\in E$, and then $x\in E$.

Choose an integer $M\ge\max(n_0,K)$ and indices $a(h,i),b(h,j)\ge M$ with $e^M_{h,i}=u_{a(h,i)}/M$ and $d^M_{h,j}=v_{b(h,j)}/M$. Put
$$w_{h,i}=x+r_{a(h,i)},\qquad\zeta_{h,j}=\zeta_{b(h,j)},\qquad\varepsilon_{h,i,j}=\varepsilon_{a(h,i),b(h,j)}.$$
With $e=e^M_{h,i}$ and $d=d^M_{h,j}$ we have $|w_{h,i}-x|\in[u_{a}/K,Ku_{a}]\subset[e,M^2e]$, $|\zeta_{h,j}|\in[d,M^2d]$ and $|\varepsilon_{h,i,j}|\le K(Me)(Md)\le M^3ed$. Since $L_M=M^3$, this is a curved configuration for index $M$ (an affine one in case 1). All its points lie in $E\subset[0,1]$, which is disjoint from $H_M$. This contradicts Lemma 1.3. ∎

**Corollary 2.1′ (finite-order contact).** Let $x_n\to x^*$ and $y_n\to y^*$ be real sequences with $x_n\ne x^*$, $y_n\ne y^*$, and let $\eta>0$. There is one compact $E\subset[0,1]$ with $|E|>1-\eta$ such that
$$a+\{f(x_i)+g(y_j):i,j\ge n_0\}\not\subset E$$
for all $a\in\mathbb R$, $n_0\in\mathbb N$, and all $f,g$ that are $C^\infty$ near $x^*$, respectively $y^*$, with some nonzero derivative of finite order at $x^*$, respectively $y^*$.

*Proof.* For $k,l\ge1$ let $E_{k,l}$ be the set of Theorem 2.1(1) for the sequences $(|x_n-x^*|^k)$ and $(|y_n-y^*|^l)$ with $\eta2^{-k-l}$ in place of $\eta$, and let $E=\bigcap_{k,l}E_{k,l}$; it is compact with $|E|>1-\eta$. If $f^{(k)}(x^*)$ is the first nonzero derivative, Taylor's formula gives $|f(x_n)-f(x^*)|/|x_n-x^*|^k\to|f^{(k)}(x^*)|/k!\in(0,\infty)$; likewise for $g$ with order $l$. Apply Theorem 2.1(1) for $E_{k,l}$ with $x=a+f(x^*)+g(y^*)$, $r_n=f(x_n)-f(x^*)$ and $\zeta_n=g(y_n)-g(y^*)$. ∎

This covers, for example, $f(x)=(x-x^*)^2$, which is not bi-Lipschitz near $x^*$. Functions all of whose derivatives vanish at $x^*$ are not covered.

## 2. The curved two-summand theorem

**Theorem 2.2.** Let $x_n\to x^*$ and $y_n\to y^*$ be real sequences with $x_n\ne x^*$ and $y_n\ne y^*$, and put $U=\{|x_n-x^*|\}$, $V=\{|y_n-y^*|\}$. Suppose $W(U,V)$ or $W(V,U)$ holds. Then for every $\eta>0$ there is a compact $E\subset[0,1]$ with $|E|>1-\eta$ such that the following holds. Let $G$ be a real function on a neighbourhood $\Omega$ of $(x^*,y^*)$ such that

- $G(\cdot,y^*)$ is differentiable at $x^*$ and $G(x^*,\cdot)$ at $y^*$, with $\partial_xG(x^*,y^*)\ne0\ne\partial_yG(x^*,y^*)$;
- for some $K_0$ and all $(x,y)$ near $(x^*,y^*)$: $|G(x,y)-G(x,y^*)-G(x^*,y)+G(x^*,y^*)|\le K_0|x-x^*||y-y^*|$.

Then for every $n_0$ there are $i,j\ge n_0$ with $(x_i,y_j)\in\Omega$ and $G(x_i,y_j)\notin E$. Both conditions hold if $G$ is $C^2$ near $(x^*,y^*)$ with nonzero first partial derivatives there.

*Proof.* Exchanging the roles of the two variables if necessary, assume $W(U,V)$. Let $E$ be the set of Theorem 2.1 for $u_n=|x_n-x^*|$ and $v_n=|y_n-y^*|$. Given $G$, put
$$x'=G(x^*,y^*),\quad r_n=G(x_n,y^*)-x',\quad\zeta_n=G(x^*,y_n)-x',\quad\varepsilon_{n,n'}=G(x_n,y_{n'})-G(x_n,y^*)-G(x^*,y_{n'})+x'.$$
Then $G(x_i,y_j)=x'+r_i+\zeta_j+\varepsilon_{i,j}$. By differentiability, $|r_n|/u_n\to|\partial_xG(x^*,y^*)|>0$ and $|\zeta_n|/v_n\to|\partial_yG(x^*,y^*)|>0$, and $|\varepsilon_{n,n'}|\le K_0u_nv_{n'}$ for large $n,n'$. So for some $K$ and $n_1\ge n_0$ the hypotheses of Theorem 2.1(2) hold for $n,n'\ge n_1$, and it gives $i,j\ge n_1$ with $G(x_i,y_j)\notin E$. For $C^2$ maps the mixed bound follows from the mean value theorem applied twice on a small square around $(x^*,y^*)$, with $K_0=\sup|\partial_{xy}G|$ there. ∎

**Corollary 2.3 (products, images of sums, mixed forms).** Under the hypotheses of Theorem 2.2, with $E$ as there, $E$ contains none of the following sets, for any $a\in\mathbb R$, $s\ne0$, $n_0\in\mathbb N$:

1. $a+s\{x_iy_j:i,j\ge n_0\}$, provided $x^*\ne0\ne y^*$;
2. $a+s\{\varphi(x_i+y_j):i,j\ge n_0\}$, for $\varphi$ of class $C^2$ near $x^*+y^*$ with $\varphi'(x^*+y^*)\ne0$;
3. $a+\{\alpha x_i+\beta y_j+\lambda x_iy_j:i,j\ge n_0\}$, provided $\alpha+\lambda y^*\ne0\ne\beta+\lambda x^*$.

In particular, any set containing one of these sets (for fixed parameters) is not universal: an affine copy of such a set is again of the same form.

*Proof.* Each set is $G(x_i,y_j)$ for a $C^2$ map $G$ whose partial derivatives at $(x^*,y^*)$ are $sy^*$ and $sx^*$; $s\varphi'(x^*+y^*)$ twice; and $\alpha+\lambda y^*$ and $\beta+\lambda x^*$. Apply Theorem 2.2. ∎

**Corollary 2.4 (three-fold sums, every degree).** Under the hypotheses of Theorem 2.2, let $X\supseteq\{x_n:n\ge n_0\}$, $Y\supseteq\{y_n:n\ge n_0\}$ and let $Z\subset\mathbb R$ be any infinite set. Then for every nonconstant real polynomial $P$, of any degree, the set $P(X+Y+Z)$ is not universal. The same holds for every real-analytic $\varphi$ that is nonconstant on an interval containing $x^*+y^*+\overline Z$, when $Z$ is bounded.

*Proof.* $P'$ has finitely many zeros, so some $z\in Z$ has $P'(x^*+y^*+z)\ne0$; in the analytic case $\varphi'$ has finitely many zeros on the compact interval, so again some $z$ qualifies. Apply Corollary 2.3(2) to $\varphi(\cdot+z)$, noting that $P(X+Y+Z)\supseteq P(X+Y+z)$ and that affine images of $P$ are polynomials of the same degree. ∎

The role of $Z$ is only to avoid the degenerate case $\varphi'(x^*+y^*)=0$.

## 3. When the window condition holds

Let $U\subset(0,\infty)$ accumulate at $0$. We say that $U$ is

- *log-syndetic* if there are $\Lambda>1$ and $T'$ with $\lambda(U)\cap[T,\Lambda T]\ne\emptyset$ for all $T\ge T'$ (example: $\{2^{-2^n}\}$ with $\Lambda=2$);
- *log-thick* if for every $\epsilon>0$ there is $T_\epsilon$ with $\lambda(U)\cap[T,(1+\epsilon)T]\ne\emptyset$ for all $T\ge T_\epsilon$ (examples: $\{e^{-n^2}\}$, $\{1/n!\}$; not $\{2^{-2^n}\}$);
- *log-clustered* if for every $K$ there is $W_K<\infty$ such that for every $T$ some $\Lambda\ge T$ has $K$ points of $\lambda(U)$ in $[\Lambda,\Lambda+W_K]$ with consecutive gaps at least $1$ (examples: $\{2^{-n}\}$, $\{1/n\}$, and any set containing arbitrarily long blocks of bounded logarithmic width).

**Proposition 3.1.** Let $U,V\subset(0,\infty)$ accumulate at $0$.

1. If $V$ is log-clustered, then $W(U,V)$ holds for every $U$.
2. If $V$ is log-thick and $U$ is log-syndetic, then $W(U,V)$ holds.
3. Suppose that every interval $[T,T+\Gamma(T)]$ with $T\ge T_0$ meets $\lambda(V)$, where $\Gamma\ge1$ is nondecreasing, and that for every $K$ and $g$ there are points $r_1<\dots<r_K$ of $\lambda(U)$ with gaps at least $g$, $r_1\ge T_0$ and
$$r_1\ge2K\big(g+\Gamma(4r_K)\big)+g. \tag{C}$$
Then $W(U,V)$ holds.

*Proof.* (1) Given $K$ and $g$, put $K'=K\lceil g\rceil$ and $W=W_{K'}$. Choose $\rho_1\in\lambda(U)$ with $\rho_1\ge W+g$ and then $\rho_{s+1}\in\lambda(U)$ with $\rho_{s+1}\ge\rho_s+g$ for $s<K$. Pick $\Lambda\ge\rho_K+g$ and $K'$ points of $\lambda(V)$ in $[\Lambda,\Lambda+W]$ with gaps at least $1$, and keep every $\lceil g\rceil$-th one, starting with the first. This gives $c_1<\dots<c_K$ with gaps at least $g$ and $c_K-c_1\le W$. Then $\rho_1\ge(c_K-c_1)+g$ and $\rho_K\le\Lambda-g\le c_1-g$.

(2) Given $K$ and $g\ge1$, let $\Lambda,T'$ come from log-syndeticity, put $\epsilon=1/(8K(2\Lambda)^K)$ and choose $T_1\ge\max(T',T_\epsilon,8Kg)$. *Rows:* put $T_{s+1}=\Lambda T_s+g\le2\Lambda T_s$ and pick $\rho_s\in\lambda(U)\cap[T_s,\Lambda T_s]$. Then $\rho_{s+1}-\rho_s\ge g$, $\rho_1\ge T_1$ and $\rho_K\le\Lambda T_K\le(2\Lambda)^KT_1$. *Columns:* put $S_1=(2\Lambda)^KT_1+g$, $S_{s+1}=(1+\epsilon)S_s+g$, and pick $c_s\in\lambda(V)\cap[S_s,(1+\epsilon)S_s]$, possible as $S_s\ge T_\epsilon$; the gaps are at least $g$. *Width:* from $S_s+g/\epsilon=(1+\epsilon)^{s-1}(S_1+g/\epsilon)$ and $(1+\epsilon)^K-1\le2K\epsilon$,
$$c_K-c_1\le(1+\epsilon)S_K-S_1=\big((1+\epsilon)^K-1\big)(S_1+g/\epsilon)-g\le2K\epsilon S_1+2Kg\le\frac{T_1}4+\frac g4+2Kg .$$
Hence $(c_K-c_1)+g\le T_1/4+4Kg\le T_1\le\rho_1$, and $\rho_K\le(2\Lambda)^KT_1=S_1-g\le c_1-g$.

(3) Take $r_1,\dots,r_K$ as in the hypothesis; (C) gives $r_K\ge r_1\ge2g$. Let $c_1\in\lambda(V)\cap[r_K+g,\,r_K+g+\Gamma(r_K+g)]$ and inductively $c_{s+1}\in\lambda(V)\cap[c_s+g,\,c_s+g+\Gamma(c_s+g)]$. By induction $c_s\le r_K+g+s(g+\Gamma(4r_K))$ as long as all arguments of $\Gamma$ are at most $4r_K$; this holds because $s(g+\Gamma(4r_K))\le r_1/2$ by (C), so $c_s+g\le r_K+2g+r_1/2\le4r_K$. The gaps are at least $g$, $c_K-c_1\le(K-1)(g+\Gamma(4r_K))\le r_1-g$ by (C), and $r_K\le c_1-g$. ∎

**Proposition 3.2 (a necessary condition).** If $W(U,V)$ holds, then for every $K$ the set $\lambda(V)$ contains $K$ points with gaps at least $1$ inside one interval $[\Lambda,2\Lambda]$. Consequently, if $\lambda(U)$ and $\lambda(V)$ are both lacunary in the sense $\lambda_{n+1}\ge\rho\lambda_n$ for some $\rho>1$ and all large $n$, then neither $W(U,V)$ nor $W(V,U)$ holds.

*Proof.* With $g\ge1$, (NW) gives $c_K-c_1+g\le r_1\le r_K\le c_1-g$, so $c_K\le2c_1$; take $\Lambda=c_1$. A lacunary set has at most $1+\log2/\log\rho$ points in each $[\Lambda,2\Lambda]$ with $\Lambda$ large. ∎

So the simplest case not reached by Theorem 2.2 is $X=Y=\{1+2^{-2^n}\}$; whether $X\cdot X$ is universal is open, as is the universality of the single sequence $\{2^{-2^n}\}$.

**Definitions.** A set $\mathcal D\subset(0,\infty)$ is *lacunary* if there are $\rho>1$ and $T_\rho$ such that consecutive elements $r<r'$ of $\mathcal D$ with $r\ge T_\rho$ satisfy $r'\ge\rho r$. It is *weakly log-thick* if for every $K\in\mathbb N$ and $\epsilon,g,T>0$ there are $c_1<\dots<c_K$ in $\mathcal D$ with $c_1\ge T$, gaps at least $g$ and $c_K\le(1+\epsilon)c_1$.

Every log-thick and every log-clustered depth set is weakly log-thick. A weakly log-thick set can be neither: for example $\bigcup_k\{T_k+j\sqrt{T_k}:0\le j\le k\}$ with $T_k=2^{2^k}$.

**Proposition 3.3.** Let $U,V\subset(0,\infty)$ accumulate at $0$.

1. If $U$ is log-syndetic and $\lambda(V)$ is weakly log-thick, then $W(U,V)$ holds.
2. If $\lambda(U)$ is lacunary and $W(U,V)$ holds, then $\lambda(V)$ is weakly log-thick.
3. If $\lambda(U)$ is lacunary, then $W(V,U)$ fails.


*Proof.* (1) Let $\lambda(U)$ meet $[T,\Lambda_UT]$ for all $T\ge T_U$, with $\Lambda_U\ge2$. Fix $K,g$ and put $\epsilon=(2\Lambda_U)^{-K}/2$. Take $K$ points of $\lambda(V)$ with gaps at least $g$ in $[c_1,(1+\epsilon)c_1]$, with $c_1\ge2(2\Lambda_U)^K(g+T_U)+2g$, and put $w=c_K-c_1\le\epsilon c_1$. Choose rows greedily: $r_1\in\lambda(U)\cap[T_1,\Lambda_UT_1]$ with $T_1=\max(w+g,T_U,g)$, and $r_{s+1}\in\lambda(U)\cap[r_s+g,\Lambda_U(r_s+g)]$. The gaps are at least $g$, $r_1\ge w+g$, and $r_{s+1}\le2\Lambda_Ur_s$ because $r_s\ge g$. So
$$r_K\le(2\Lambda_U)^KT_1\le(2\Lambda_U)^K(\epsilon c_1+g+T_U)\le\frac{c_1}2+(2\Lambda_U)^K(g+T_U)\le c_1-g .$$

(2) Given $K,\epsilon,g_0,T$, take $K'\ge K$ with $\rho^{1-K'}\le\epsilon$ and apply (NW) with $K'$ and $g=\max(T_\rho,T,g_0)$. Since $r_1\ge g\ge T_\rho$ and the successor in $\lambda(U)$ of any $r_s\ge T_\rho$ is at least $\rho r_s$, we get $r_{K'}\ge\rho^{K'-1}r_1$. Hence $c_{K'}-c_1<r_1\le\rho^{1-K'}r_{K'}<\rho^{1-K'}c_1\le\epsilon c_1$, and $c_1>r_{K'}\ge T$. The first $K$ columns are as required.

(3) In $W(V,U)$ the columns come from $\lambda(U)$; by the proof of Proposition 3.2 they lie in $[c_1,2c_1]$ with $c_1\ge2g$. Taking $g\ge T_\rho$, this interval contains at most $1+\log2/\log\rho$ points of $\lambda(U)$, so (NW) fails once $K>1+\log2/\log\rho$. ∎

**Proposition 3.4 (exact frontier).** If $\lambda(U)$ is lacunary and $U$ is log-syndetic (for example $U=\{2^{-2^n}\}$), then $W(U,V)$ or $W(V,U)$ holds if and only if $\lambda(V)$ is weakly log-thick.

This is immediate from Proposition 3.3. For $U=\{2^{-2^n}\}$ it covers $\lambda(V)=\{n^A\}$ $(A>1)$, $\{e^{n^\vartheta}\}$ $(\vartheta<1)$ and $\{e^{n/\log n}\}$, whose consecutive ratios tend to $1$, but not $\lambda(V)=\{c^n\}$ $(c>1)$ or $V=U$.

## 4. Examples

In each example $x^*=y^*=1$, so Corollary 2.3(1) applies to the product set $X\cdot Y=\{xy:x\in X,y\in Y\}$.

1. **$X=\{1+2^{-2^n}\}$, $Y=\{1+e^{-m^2}\}$.** Here $\lambda(U)=\{2^n\log2\}$ is log-syndetic with $\Lambda=2$, and $\lambda(V)=\{m^2\}$ is log-thick since its gaps $2m+1$ are $o(m^2)$. By Proposition 3.1(2), $W(U,V)$ holds. Hence $X\cdot Y$ is not universal, and neither is any nondegenerate $C^2$ image $G(X\times Y)$, for instance $(X+Y)^2$, $e^{X+Y}$ or $\{xy+x\}$. Any two points of $\lambda(U)$ have ratio at least $2$, so $X$ contains no clusters at all.
2. **$X=\{1+2^{-2^{2^n}}\}$, $Y=\{1+1/m!\}$.** Here $\lambda(V)=\{\log m!\}$ has consecutive gaps $\log(m+1)$, so for large $T$ every interval $[T,T+\Gamma(T)]$ with $\Gamma(T)=\log(T+1)+1$ meets $\lambda(V)$ (if $T\ge\log m!$ then $T\ge m$ for large $m$, so $\log(m+1)\le\Gamma(T)$). For $\lambda(U)$ take $r_s=2^{2^{n+s}}\log2$, $s=1,\dots,K$. Then $\Gamma(4r_K)\le2^{n+K}$ once $n+K\ge3$, while $r_1=2^{2^{n+1}}\log2$ is doubly exponential in $n$; so for fixed $K,g$ and large $n$ the gaps exceed $g$ and (C) holds. By Proposition 3.1(3), $W(U,V)$ holds and $X\cdot Y$ is not universal. Here $\lambda(U)$ is not log-syndetic, since $r_{s+1}=r_s^2/\log2$.
3. **Arbitrary $X$, log-clustered $Y$.** Let $X$ be any infinite set with a nonzero accumulation point and let $Y\supseteq\{1+v:v\in V\}$ with $V$ log-clustered, for example $V=\bigcup_r\{2^{-T_r-j}:0\le j<r\}$ with $T_r\uparrow\infty$ arbitrarily fast. Then $X\cdot Y$ is not universal, by Proposition 3.1(1) and Corollary 2.3(1). (If $X$ is unbounded, $X\cdot Y$ is trivially not universal.) For $V=\{2^{-n}\}$ this is weaker than known results, since $X\cdot Y$ then contains an affine image of a geometric sequence; for sparse geometric blocks as above we do not know a direct argument.

In Examples 1 and 2 the non-universality of the individual factors $\{e^{-m^2}\}$, $\{1/m!\}$, $\{2^{-2^n}\}$ is, to our knowledge, not known; the product sets are handled because the two factors are combined through a nondegenerate map.
