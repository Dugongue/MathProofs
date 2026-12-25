# Random cell hosts carry copy measures with square-integrable projections

We consider compact sets obtained from $[0,1]$ by deleting, independently, cells of a sequence of grids with summable deletion weights. For every sequence $A$ with $a_{n+1}\le a_n/16$ eventually (in particular every sequence with $a_{n+1}/a_n\to0$) we show that, almost surely when the set has positive measure, its family of affine copies of $A$ carries a measure of dimension $2$ whose projections in any prescribed countable set of directions are square integrable (Theorem 2.1). By the obstruction of [Null-projection repair](NullProjectionRepair.md) no such host can be turned into an avoiding set by deleting a null set. We also show that the scale set of such a host has positive measure (Proposition 2.6), and that independent thinning never destroys all copies inside a host whose scale set has positive dimension (Theorem 2.7).

Notation is that of [Null-projection repair](NullProjectionRepair.md): $\pi_s(x,t)=x+st$, $D_E=\{(x,t):t\ne0,\ x+tA\subset E\}$, $X_t(E)$ the fixed-scale fibre and $T(E)$ the scale set. For a finite Borel measure $\mu$ on $\mathbb R^2$, $I_\alpha(\mu)=\iint|g-g'|^{-\alpha}\,d\mu(g)\,d\mu(g')$.

## 1. Model and statement

**Cells.** Fix lengths $\delta_j>0$, probabilities $p_j\in[0,1)$ and offsets $\theta_j\in\mathbb R$ ($j\ge1$). The level-$j$ cells are the open intervals $I_{j,k}=\theta_j+(k\delta_j,(k+1)\delta_j)$, $k\in\mathbb Z$. Mark each cell independently, cell $(j,k)$ with probability $p_j$, and put
$$E_J=[0,1]\setminus\bigcup\{I_{j,k}:j\le J,\ (j,k)\text{ marked}\},\qquad E_\infty=\bigcap_JE_J .$$
Both are compact. Write $\tilde p_j=-\log(1-p_j)$ and assume $\tilde\eta=\sum_j\tilde p_j<\infty$. A point of $[0,1]$ outside all cell boundaries survives with probability $e^{-\tilde\eta}$, so $\mathbb E|E_\infty|=e^{-\tilde\eta}$ and $\Pr(|E_\infty|>0)\ge e^{-\tilde\eta}$. No monotonicity of $(\delta_j)$ and no relation between the offsets is used anywhere.

**Pattern.** $A=\{a_n\}$ decreases strictly to $0$, and there are $n_0\ge1$ and $r\le\frac1{16}$ with $a_{n+1}\le ra_n$ for all $n\ge n_0$. If $a_{n+1}/a_n\to0$ this holds for every $r>0$, with $n_0=n_0(r)$; examples are $1/n!$, $2^{-2^n}$ and $e^{-n^q}$, $q>1$. Geometric sequences $q^n$ with $q\le\frac1{16}$ are also included. Put $\beta=\tilde\eta/\log(1/r)$. Replacing $A$ by $\lambda A$ only reparametrises the copies $x+tA$, so for statements about copies we may assume $a_1\le\frac18$; we do so in §§2–5.

**Box.** $B=[0,\frac12]\times[1,2]$. For $g=(x,t)\in B$ the points of $g(\overline A)=x+t\overline A$ lie in $[0,\frac34]$.

**Theorem 2.1.** Let $S\subset\mathbb R$ be countable.

1. *(Quantitative.)* If $\beta<1$, then with probability at least
$$p_*=\frac{(1-\beta)(2-\beta)}{2\,e^{(3+3n_0)\tilde\eta}\,8^{\beta}}$$
there is a nonzero finite Borel measure $\mu$ supported on $D_{E_\infty}\cap B$ such that $(\pi_s)_*\mu$ has a density in $L^2(\mathbb R)$ for every $s\in S$, and $I_\alpha(\mu)<\infty$ for every $\alpha<2-\beta$. For fixed $r$ and $n_0$, $p_*\to1$ as $\tilde\eta\to0$.
2. *(Almost sure.)* Almost surely on $\{|E_\infty|>0\}$: for every $\alpha<2$ there is a nonzero finite measure $\mu$ on $D_{E_\infty}$ with $I_\alpha(\mu)<\infty$ and $(\pi_s)_*\mu\in L^2$ for all $s\in S$. In particular $\dim_HD_{E_\infty}=2$ and $|\pi_s(D_{E_\infty})|>0$ for every $s\in S$.
3. *(No repair.)* Almost surely on $\{|E_\infty|>0\}$, $E_\infty$ is not extended null-repairable, and for every null set $N\subset\mathbb R$ the set $E_\infty\setminus N$ contains copies $x+tA$ whose base $x$ is also outside $N$.

Statement 3 follows from statement 2 with $S\supseteq\overline A$ and Proposition 1.3 of [Null-projection repair](NullProjectionRepair.md).

The method, an $L^2$-bounded survival martingale, is that of spatially independent martingales (P. Shmerkin and V. Suomala, *Spatially independent martingales, intersections, and applications*, Mem. Amer. Math. Soc. 251 (2018)). What is specific here is the pair-correlation bound of Proposition 2.5, which depends only on the difference of the scales and therefore gives square-integrable projections in every direction at once, the base direction included.

## 2. The survival martingale

For $g=(x,t)$ with $t\ne0$ let $C_j(g)$ be the set of level-$j$ cells meeting $g(\overline A)$; it is finite because $g(\overline A)$ is bounded. If $g(\overline A)\subset[0,1]$, then $g(\overline A)\subset E_J$ if and only if no cell of $\bigcup_{j\le J}C_j(g)$ is marked. Put
$$P_J(g)=\prod_{j\le J}(1-p_j)^{|C_j(g)|}>0,\qquad f_J(g)=\frac{\mathbf 1\{\text{no cell of }C_j(g),\ j\le J,\text{ is marked}\}}{P_J(g)} .$$
$f_J$ is jointly measurable in $g$ and the marks, since only finitely many cells per level meet a bounded set. Let $\mathcal F_J$ be the $\sigma$-field of marks at levels $\le J$. Since level $J+1$ is independent of $\mathcal F_J$, $\mathbb E[f_{J+1}(g)\mid\mathcal F_J]=f_J(g)$ for every $g$. By independence of the cells,
$$\mathbb E[f_J(g)f_J(g')]=\prod_{j\le J}(1-p_j)^{-|C_j(g)\cap C_j(g')|}\le R(g,g'):=\exp\Big(\sum_j\tilde p_j\,|C_j(g)\cap C_j(g')|\Big). \tag{2.1}$$

## 3. The pair-correlation bound

Write $g=(x,t)$, $g'=(x',t')$ with $t,t'>0$, $y_n=x+ta_n$, $y'_m=x'+t'a_m$, and $y_\infty=x$, $y'_\infty=x'$ (so $a_\infty=0$). Let $d_n=\min_{m\in\mathbb N\cup\{\infty\}}|y_n-y'_m|$.

**Lemma 2.2 (shared cells).** $|C_j(g)\cap C_j(g')|\le2+M_j$, where $M_j=\#\{n\in\mathbb N:ta_n\ge\delta_j,\ d_n<\delta_j\}$.

*Proof.* The points $x$ and $y_n$ with $ta_n<\delta_j$ lie in $[x,x+\delta_j)$, which meets at most two open cells of length $\delta_j$. Any other shared cell contains some $y_n$ with $ta_n\ge\delta_j$ and some $y'_m$, so $|y_n-y'_m|<\delta_j$. A point lies in at most one cell, so distinct such cells give distinct $n$. ∎

For a set $J\subset(0,\infty)$ put $\tilde P(J)=\sum_{j:\delta_j\in J}\tilde p_j$. Summing Lemma 2.2 over $j$,
$$\log R(g,g')\le2\tilde\eta+\sum_n\tilde P\big((d_n,ta_n]\big). \tag{2.2}$$

Repeatedly we use: *an interval $(u,\lambda u)$ with $\lambda<16$ contains $a_n$ for at most one $n\ge n_0$*, since $a_{n'}\le ra_n\le a_n/16$ for $n'>n\ge n_0$.

**Lemma 2.3 (few coincidences).** Let $t,t'\in[1,2]$, $t\ne t'$, $x,x'\in\mathbb R$, and $\sigma=|t-t'|/4\le\frac14$. Then $\#\{n:d_n<\sigma a_n\}\le2n_0+1$.

*Proof.* Indices $n<n_0$ contribute at most $n_0-1$. For each $n\ge n_0$ with $d_n<\sigma a_n$ fix one $m=m(n)$ attaining $d_n$, and write $\Delta x=x-x'$, $\Delta t=t-t'$.

*Case $m=n$.* Then $|\Delta x+\Delta t\,a_n|<|\Delta t|a_n/4$, so with $c=-\Delta x/\Delta t$ we get $|a_n-c|<a_n/4$ and $a_n\in(4c/5,4c/3)$. This interval has ratio $5/3$, so there is at most one such $n$.

*Case $m>n$ or $m=\infty$.* Then $t'a_m\le2ra_n\le a_n/8$, so $|\Delta x+ta_n|<(\sigma+\frac18)a_n\le\frac38a_n$, and $a_n\in\big(\frac{-\Delta x}{t+3/8},\frac{-\Delta x}{t-3/8}\big)$, an interval of ratio at most $\frac{11}5$ not depending on $n$. At most one such $n$.

*Case $m<n$.* Put $u_m=x'-x+t'a_m$, strictly decreasing in $m$. The condition is $|ta_n-u_m|<\sigma a_n$, so $u_m\in\big((t-\sigma)a_n,(t+\sigma)a_n\big)$ and $a_n\in\big(\frac{u_m}{t+\sigma},\frac{u_m}{t-\sigma}\big)$, of ratio at most $\frac53$. Hence $n\mapsto m(n)$ is injective on this case. Let $n_1<n_2$ be in this case, $m_i=m(n_i)$. Then $u_{m_2}<\frac94a_{n_2}\le\frac9{64}a_{n_1}<\frac34a_{n_1}<u_{m_1}$, so $m_2>m_1$. If $m_1\ge n_0$, then $a_{m_2}\le ra_{m_1}$ and $a_{n_1}\le ra_{m_1}$, and since $u_{m_2}>0$,
$$\tfrac{15}{16}a_{m_1}\le t'(a_{m_1}-a_{m_2})=u_{m_1}-u_{m_2}<u_{m_1}<\tfrac94a_{n_1}\le\tfrac9{64}a_{m_1},$$
a contradiction. So every index of this case except the largest has $m(n)\le n_0-1$, and by injectivity the case contributes at most $n_0$ indices.

The total is at most $(n_0-1)+1+1+n_0=2n_0+1$. ∎

**Lemma 2.4 (windows).** For $0<\sigma\le\frac14$,
$$\sum_n\tilde P\big((\sigma a_n,2a_n]\big)\le\tilde\eta\Big(n_0+\frac{\log(2/\sigma)}{\log(1/r)}\Big).$$

*Proof.* The left side equals $\sum_j\tilde p_j\,\#\{n:a_n\in[\delta_j/2,\delta_j/\sigma)\}$. An interval of ratio $2/\sigma$ contains at most $1+\log(2/\sigma)/\log(1/r)$ terms $a_n$ with $n\ge n_0$, since their consecutive ratios are at most $r$; add at most $n_0-1$ terms with $n<n_0$. ∎

**Proposition 2.5.** For $g=(x,t)$, $g'=(x',t')$ with $t,t'\in[1,2]$, $t\ne t'$, and arbitrary $x,x'$,
$$R(g,g')\le c_0\,|t-t'|^{-\beta},\qquad c_0=e^{(3+3n_0)\tilde\eta}\,8^\beta .$$

*Proof.* In (2.2) use $ta_n\le2a_n$. The at most $2n_0+1$ indices with $d_n<\sigma a_n$, $\sigma=|t-t'|/4$, contribute at most $\tilde\eta$ each. For the others $(d_n,ta_n]\subset(\sigma a_n,2a_n]$, and Lemma 2.4 applies with $2/\sigma=8/|t-t'|$. Altogether $\log R\le(3+3n_0)\tilde\eta+\beta\log(8/|t-t'|)$. ∎

Neither Lemma 2.3 nor Proposition 2.5 uses the normalisation $a_1\le\frac18$, the offsets $\theta_j$ or any relation between the lengths $\delta_j$.

## 4. Proof of Theorem 2.1

**Proof of statement 1.** Put $\mu_J=f_J\,dg$ on $B$ and $K_\beta=\int_1^2\!\int_1^2|t-t'|^{-\beta}dt\,dt'=\frac2{(1-\beta)(2-\beta)}$.

*Convergence.* For $\varphi\in C(B)$, $\mu_J(\varphi)$ is a martingale (Fubini), and by (2.1) and Proposition 2.5,
$$\mathbb E[\mu_J(\varphi)^2]\le\|\varphi\|_\infty^2\iint_{B\times B}R\le\|\varphi\|_\infty^2\,\tfrac14c_0K_\beta .$$
Fix a countable dense family in $C(B)$ containing $1$. Almost surely all $\mu_J(\varphi_i)$ converge, also in $L^2$. As the masses $\mu_J(B)$ converge, $\mu_J$ converges weakly to a finite measure $\mu$, with $\mathbb E\mu(\varphi)=\int_B\varphi$ and $\mathbb E\mu(B)^2\le\frac14c_0K_\beta$.

*Support.* For $J'\ge J$, $\mu_{J'}$ is supported on $F_J=\{g\in B:g(\overline A)\subset E_J\}$, which is closed because $E_J$ is closed and $\overline A$ is compact. Weak limits of measures supported on a closed set are supported on it, so $\mu$ is supported on $\bigcap_JF_J\subset D_{E_\infty}\cap B$.

*Non-triviality.* By the Cauchy–Schwarz inequality, $\Pr(\mu\ne0)\ge(\mathbb E\mu(B))^2/\mathbb E\mu(B)^2\ge\frac{1/4}{c_0K_\beta/4}=p_*$. As $\tilde\eta\to0$, $\beta\to0$, $c_0\to1$ and $K_\beta\to1$.

*Projections.* Fix $s\in\mathbb R$. The density of $(\pi_s)_*\mu_J$ is $h_J(y)=\int_1^2f_J(y-st,t)\mathbf 1_{[0,1/2]}(y-st)\,dt$, so
$$\mathbb E\|h_J\|_2^2\le\int_1^2\!\!\int_1^2\Big(\int\mathbf 1_{[0,1/2]}(y-st)\,dy\Big)c_0|t-t'|^{-\beta}\,dt\,dt'=\tfrac12c_0K_\beta ,$$
uniformly in $s$. By Fatou's lemma $\liminf_J\|h_J\|_2<\infty$ almost surely. On this event choose $J_k\to\infty$ with $\|h_{J_k}\|_2\le L$. For $\phi\in C_c(\mathbb R)$, $\int\phi\,d(\pi_s)_*\mu=\lim_k\int\phi h_{J_k}\le L\|\phi\|_2$, so by the Riesz representation theorem $(\pi_s)_*\mu=h\,dy$ with $\|h\|_2\le L$. Intersect over $s\in S$.

*Energy.* For $1<\alpha<2-\beta$ and $\tau\in(0,1]$,
$$\iint_{[0,1/2]^2}\big((x-x')^2+\tau^2\big)^{-\alpha/2}dx\,dx'\le\int_{-1/2}^{1/2}\max(|u|,\tau)^{-\alpha}du\le C_\alpha\tau^{1-\alpha},$$
so $\mathbb EI_\alpha(\mu_J)\le c_0C_\alpha\iint|t-t'|^{1-\alpha-\beta}dt\,dt'<\infty$ because $\alpha+\beta-1<1$. With the bounded continuous kernels $k_M=\min(|g-g'|^{-\alpha},M)$, $\iint k_M\,d\mu_J^{\otimes2}\to\iint k_M\,d\mu^{\otimes2}$ almost surely; Fatou's lemma and monotone convergence in $M$ give $\mathbb EI_\alpha(\mu)<\infty$. For $\alpha\le1$, $I_\alpha(\mu)\le C(\mu(B)^2+I_{\alpha'}(\mu))$ for any $\alpha'\in(1,2-\beta)$, as $B$ is bounded. Take a countable set of exponents increasing to $2-\beta$. ∎

**Proof of statement 2 (localisation).** $E_J$ is $[0,1]$ minus finitely many open intervals. On $\{|E_\infty|>0\}$ we have $|E_J|>0$, so $\operatorname{int}E_J$ has a component; choose, $\mathcal F_J$-measurably, a longest one $(u,u+\lambda)$ (leftmost if tied). The affine map $\Phi(\tilde x,\tilde t)=(u+\lambda\tilde x,\lambda\tilde t)$ sends copies $\tilde x+\tilde tA$ with $(\tilde x,\tilde t)\in B$ to copies lying in $[u,u+\frac34\lambda]\subset E_J$. Pulling back by $y\mapsto u+\lambda y$, the levels $j>J$ form a cell model with lengths $\delta_j/\lambda$, new offsets and total weight $\tilde\eta_{>J}=\sum_{j>J}\tilde p_j\to0$, independent of $\mathcal F_J$. Apply statement 1 conditionally on $\mathcal F_J$, with $\beta_{>J}=\tilde\eta_{>J}/\log(1/r)$, and push the resulting measure forward by $\Phi$; this gives a measure $\mu^{(J)}$ on copies inside $E_J\cap[u,u+\lambda]$ that survive all levels $>J$, hence on $D_{E_\infty}$. The linear map $\Phi$ changes energies and $L^2$ norms of projections by finite factors and maps the projection in direction $s$ to the projection in direction $s$, up to an affine change of variable.

Fix $k$, and for $J$ with $\beta_{>J}<1/k$ let $G_{k,J}$ be the event that $|E_J|>0$ and $\mu^{(J)}\ne0$ has finite $(2-\frac1k)$-energy and $L^2$ projections in all directions $s\in S$. Then $\Pr(G_{k,J}\mid\mathcal F_J)\ge p_*(\tilde\eta_{>J})$ on $\{|E_J|>0\}$. Moreover $G_{k,J}\subset\{|E_\infty|>0\}$: the base projection $(\pi_0)_*\mu^{(J)}$ is a nonzero absolutely continuous measure carried by the bases, which lie in $E_\infty$. Hence
$$\Pr\big(\{|E_\infty|>0\}\setminus G_{k,J}\big)\le\Pr\big(\{|E_J|>0\}\setminus G_{k,J}\big)\le1-p_*(\tilde\eta_{>J})\to0 ,$$
so $\bigcup_JG_{k,J}=\{|E_\infty|>0\}$ up to a null event. Intersecting over $k$ proves the first statement. Finally $\dim_HD_{E_\infty}\ge\alpha$ whenever a nonzero measure on it has finite $\alpha$-energy, and if $(\pi_s)_*\mu=h\,dy$ with $\mu\ne0$, the Cauchy–Schwarz inequality gives $|\pi_s(\operatorname{supp}\mu)|\ge\mu(\mathbb R^2)^2/\|h\|_2^2>0$. ∎

## 5. The scale set is large

**Proposition 2.6.** In the model of §1 assume moreover $\sum_ka_ke^{\tilde\eta k}<\infty$, which holds automatically if $a_{n+1}/a_n\to0$.

1. There is $q_*(\tilde\eta)>0$, depending on $\tilde\eta$, $n_0$ and $A$ but not on $t$, with $q_*(\tilde\eta)\to1$ as $\tilde\eta\to0$, such that $\Pr\big(X_t(E_\infty)\cap[0,\frac12]\ne\emptyset\big)\ge q_*(\tilde\eta)$ for every $t\in[1,2]$.
2. Almost surely on $\{|E_\infty|>0\}$ the scale set $T(E_\infty)$ has positive Lebesgue measure.

*Proof.* Fix $t\in[1,2]$, let $g=(x,t)$, $g'=(x',t)$ with $h=|x-x'|>0$, and let $N(v)=\#\{n:a_n\ge v\}$. We bound $M_j$ of Lemma 2.2.

*If $\delta_j>h$:* $M_j\le\#\{n:ta_n\ge\delta_j\}\le N(\delta_j/2)\le N(h/2)$.

*If $\delta_j\le h$:* we count $n\ge n_0$ with $ta_n\ge\delta_j$ and $|y_n-y'_m|<\delta_j$ for some $m\ne n$; for $m=n$ the distance is $h\ge\delta_j$. Put $c=x'-x$, so $|c|=h$ and $y_n-y'_m=ta_n-ta_m-c$.

- $m>n$ or $m=\infty$: then $ta_m\le rta_n$, so $|ta_n-c|<\delta_j+rta_n$. If $c=-h$ this gives $(1-r)ta_n<\delta_j-h\le0$, impossible. If $c=h$ and $ta_n\ge4h$, then $ta_n-h\ge\frac34ta_n>\frac5{16}ta_n\ge\delta_j+rta_n$, impossible. Otherwise $ta_n<4h$ and $ta_n>\max\big(\delta_j,\frac{h-\delta_j}{1+r}\big)\ge\frac h{2+r}$, an interval of ratio less than $16$: at most one $n$.
- $m<n$: put $u=ta_m+c$; then $|ta_n-u|<\delta_j$, so $u\in(0,2ta_n)$. If $m\ge n_0$ then $a_n\le ra_m$; for $c=h$ this gives $ta_m<u<2rta_m$, impossible, and for $c=-h$ it gives $h\in\big((1-2r)ta_m,ta_m\big)$, which holds for at most one $m\ge n_0$. So at most $n_0$ values of $m$ are admissible. For each, $ta_n$ lies in $[\delta_j,3\delta_j)$ if $u\le2\delta_j$, or in $(u-\delta_j,u+\delta_j)$, of ratio less than $3$, if $u>2\delta_j$; so at most one $n$ per $m$.

Adding the indices $n<n_0$, $M_j\le1+n_0+(n_0-1)=2n_0$. Hence $R(g,g')\le e^{(2+2n_0)\tilde\eta}e^{\tilde\eta N(h/2)}$, and
$$\int_0^{1/2}e^{\tilde\eta N(h/2)}\,dh=2\int_0^{1/4}e^{\tilde\eta N(v)}\,dv\le2\Big(\frac14+\sum_{k\ge1}a_ke^{\tilde\eta k}\Big)<\infty ,$$
since $N(v)=k$ on $[a_{k+1},a_k)$ and $N=0$ on $[a_1,\frac14]$. So the martingale $\nu_{t,J}=f_J(\cdot,t)\,dx$ on $[0,\frac12]$ is bounded in $L^2$, with $\mathbb E\nu_{t,J}([0,\frac12])=\frac12$ and $\mathbb E\nu_{t,J}([0,\frac12])^2\le V(\tilde\eta):=\iint_{[0,1/2]^2}e^{(2+2n_0)\tilde\eta}e^{\tilde\eta N(|x-x'|/2)}dx\,dx'$. As in §4 it converges weakly to a measure $\nu_t$ supported on $X_t(E_\infty)\cap[0,\frac12]$, and $\Pr(\nu_t\ne0)\ge\frac14/V(\tilde\eta)=:q_*(\tilde\eta)$. By dominated convergence $V(\tilde\eta)\to\frac14$ as $\tilde\eta\to0$. This proves (1).

For (2) localise as in §4. With $u,\lambda,\Phi$ as there, let $T^{\rm box}\subset[1,2]$ be the set of $\tilde t$ for which some $\tilde x\in[0,\frac12]$ has $\Phi(\tilde x,\tilde t)\in D_{E_\infty}$. It is the projection of a compact set, hence Borel, and $\lambda T^{\rm box}\subset T(E_\infty)$. By (1) applied to the levels $>J$ and Fubini's theorem, $\mathbb E\big[|T^{\rm box}|\,\big|\,\mathcal F_J\big]\ge q_*(\tilde\eta_{>J})$ on $\{|E_J|>0\}$; since $|T^{\rm box}|\le1$, $\Pr(|T^{\rm box}|>0\mid\mathcal F_J)\ge q_*(\tilde\eta_{>J})$ there. Therefore
$$\Pr\big(|E_\infty|>0,\ |T(E_\infty)|=0\big)\le\Pr\big(|E_J|>0,\ |T^{\rm box}|=0\big)\le1-q_*(\tilde\eta_{>J})\to0 .\qquad ∎$$

**Remark 2.6′ (fixed-scale fibres are usually null).** For fixed $t\in[1,2]$ and almost every $x$, no point of $x+t\overline A$ is a cell endpoint. The points $y_n$ with $n\ge n_0$ and $a_n\ge2\delta_j$ are more than $\delta_j$ apart, since $t(a_n-a_{n+1})\ge(1-r)ta_n>\delta_j$, so they lie in distinct level-$j$ cells, and $|C_j(x,t)|\ge N(2\delta_j)-n_0$. Hence $\Pr(x\in X_t(E_\infty))\le\exp\big(-\sum_j\tilde p_j(N(2\delta_j)-n_0)\big)=0$ whenever $\sum_jp_jN(2\delta_j)=\infty$, and then $\mathbb E|X_t(E_\infty)|=0$. So the obstruction of Theorem 2.1 is not the trivial one of Corollary 1.4 of [Null-projection repair](NullProjectionRepair.md).

## 6. Independent thinning of an arbitrary host

**Theorem 2.7.** Keep the cell model and the hypothesis $a_{n+1}\le ra_n$ ($n\ge n_0$, $r\le\frac1{16}$), without normalising $a_1$. Let $c>0$ and let $\rho$ be a finite Borel measure with compact support in $\{(x,t):t\in[c,2c],\ x+t\overline A\subset[0,1]\}$ such that
$$I_\beta(\rho_T):=\iint|t-t'|^{-\beta}\,d\rho(x,t)\,d\rho(x',t')<\infty .$$
Then $\mu_J=f_J\rho$ converges weakly almost surely to a measure $\mu$ with $\mathbb E\mu=\rho$, supported on $\{g\in\operatorname{supp}\rho:g(\overline A)\subset E_\infty\}$, and
$$\Pr(\mu\ne0)\ge\frac{\rho(\mathbb R^2)^2}{e^{(3+3n_0)\tilde\eta}(8c)^\beta\,I_\beta(\rho_T)} .$$

*Proof.* Rescaling the line by $1/c$ turns copies with scale in $[c,2c]$ into copies with scale in $[1,2]$ and the cell model into one with lengths $\delta_j/c$. Shared cells are preserved, so Proposition 2.5 gives $R(g,g')\le e^{(3+3n_0)\tilde\eta}(8c/|t-t'|)^\beta$ for $t\ne t'$. If $\beta=0$ then $\tilde\eta=0$, nothing is deleted and $\mu=\rho$. If $\beta>0$, finiteness of $I_\beta(\rho_T)$ forces $\rho\otimes\rho\{t=t'\}=0$. The argument of §4 (convergence, support, non-triviality) then goes through with $dg$ replaced by $\rho$. ∎

**Corollary 2.8.** Let $a_{n+1}/a_n\to0$ and let $E_0\subset[0,1]$ be compact with $\dim_HT(E_0)>0$. Then for every independent cell model with $\tilde\eta<\infty$, with positive probability $E_0\cap E_\infty$ contains an affine copy of $A$.

*Proof.* For $k\in\mathbb Z$ let $K_k=\{(x,t):2^k\le|t|\le2^{k+1},\ x+t\overline A\subset E_0\}$; it is compact, and $T(E_0)$ is the union of the projections $\pi_T(K_k)$, $\pi_T(x,t)=t$. By countable stability of Hausdorff dimension some $\pi_T(K_k)$ has positive dimension, and so does its part with $t>0$ or its part with $t<0$. The reflection $y\mapsto1-y$ maps $[0,1]$ to itself, an independent cell model to another one, and copies with negative scale to copies with positive scale; so we may assume the part with $t>0$, call it $T'\subset[c,2c]$ with $c=2^k$, has dimension $\tau>0$. Choose $r\le\frac1{16}$ with $\beta=\tilde\eta/\log(1/r)<\tau$, and $n_0=n_0(r)$. By Frostman's lemma $T'$ carries a nonzero finite measure $\nu$ with $I_\beta(\nu)<\infty$. Let $K=K_k\cap\{t>0\}$, a compact set. For $t\in T'$ let $\xi(t)$ be the least $x$ with $(x,t)\in K$; since $K$ is compact, $\xi$ is lower semicontinuous on the compact set $T'$, hence Borel. Put $\varsigma(t)=(\xi(t),t)$, so that $\pi_T\circ\varsigma=\mathrm{id}$, and $\rho=\varsigma_*\nu$. Then $I_\beta(\rho_T)=I_\beta(\nu)<\infty$, and Theorem 2.7 gives, with positive probability, a nonzero measure supported on copies $g\in K$ with $g(\overline A)\subset E_\infty$, that is, on copies of $A$ inside $E_0\cap E_\infty$. ∎

So independent deletions with summable weights cannot remove all copies of a superexponential sequence from a host unless its scale set is already of Hausdorff dimension $0$.

*Remark.* The proofs show what a host built by independent random deletions must avoid. The ratio $\Pr(g,g'\text{ both survive})/\big(\Pr(g\text{ survives})\Pr(g'\text{ survives})\big)$ depends only on shared cells, and this gives the bound $R\lesssim|t-t'|^{-\beta}$, which is integrable as soon as $\beta<1$. A host for which null repair works must make the survival of copies with nearby scales and different bases strongly positively correlated. Adaptive constructions, in which the deletions at one level depend on the surviving scales at the previous level, are of this kind.
