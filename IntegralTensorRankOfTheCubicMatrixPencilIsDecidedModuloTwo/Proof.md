# The integral tensor rank of the pencil $sI+tM$

Let $M\in M_n(\mathbb{Z})$ have irreducible characteristic polynomial $f$, and let $T_M\in\mathbb{Z}^2\otimes\mathbb{Z}^n\otimes\mathbb{Z}^n$ be the tensor with slices $I$ and $M$, i.e. the matrix pencil $sI+tM$. Over $\mathbb{Q}$ its rank is $n+1$. We show that for $n=3$ its rank over $\mathbb{Z}$ is $4$ or $5$ according as $f$ has a root modulo $2$ or not (under mild hypotheses for the value $4$), independently of the ideal class of $M$; that every optimal rational decomposition is a twisted interpolation decomposition; and that over $\mathbb{Z}[1/(n-1)!]$ the rank is $n+1$ for every $n$ when the associated ideal is invertible.

## 1. Notation and statements

Throughout $n\ge2$, $M\in M_n(\mathbb{Z})$ has irreducible (monic) characteristic polynomial $f$, $\theta$ is a root of $f$, $K=\mathbb{Q}(\theta)$, $\mathcal O_K$ its ring of integers and $\mathcal O=\mathbb{Z}[\theta]$. $\Lambda$ denotes $\mathbb{Z}^n$ as an $\mathcal O$-module with $\theta$ acting as $M$. For a commutative ring $R$, ${\rm rank}_R$ is tensor rank over $R$. $\bar M$ is the reduction of $M$ modulo a prime $\ell$. $\mathbb{Z}_{(\ell)}$ is the localisation of $\mathbb{Z}$ at $\ell$, and for a $\mathbb{Z}$-module $X$ we write $X_{(\ell)}=X\otimes\mathbb{Z}_{(\ell)}$.

**Theorem A ($n=3$).** Let $M\in M_3(\mathbb{Z})$ have irreducible characteristic polynomial $f$.
1. $4\le{\rm rank}_\mathbb{Z}(T_M)\le5$.
2. If $f$ has no root modulo $2$, then ${\rm rank}_\mathbb{Z}(T_M)={\rm rank}_{\mathbb{F}_2}(T_{\bar M})=5$.
3. If ${\rm rank}_\mathbb{Z}(T_M)=4$, then $f$ has a root modulo $2$.
4. If $f$ has a root modulo $2$, the index $[\mathcal O_K:\mathbb{Z}[\theta]]$ is odd, and $\Lambda$ is an invertible $\mathcal O$-module, then ${\rm rank}_\mathbb{Z}(T_M)=4$.

The hypotheses of (4) hold, for example, when $M$ is a companion matrix ($\Lambda\cong\mathcal O$) and the index is odd, or when $\mathbb{Z}[\theta]=\mathcal O_K$.

**Corollary A′.** Assume $[\mathcal O_K:\mathbb{Z}[\theta]]$ is odd and $\Lambda$ is invertible. Then
$${\rm rank}_\mathbb{Z}(T_M)={\rm rank}_{\mathbb{Z}_{(2)}}(T_M)={\rm rank}_{\mathbb{F}_2}(T_{\bar M})=\begin{cases}4,&f\bmod2\text{ has a root},\\5,&\text{otherwise}.\end{cases}$$
Hence ${\rm rank}_\mathbb{Z}(T_M)=\max_\ell{\rm rank}_{\mathbb{Z}_{(\ell)}}(T_M)$; and if $\mathbb{Z}[\theta]=\mathcal O_K$, all $h(K)$ conjugacy classes of integer matrices with characteristic polynomial $f$ have the same integral rank.

**Theorem B (general $n$).**
1. ${\rm rank}_\mathbb{Q}(T_M)=n+1$.
2. ${\rm rank}_\mathbb{Z}(T_N)\le2n-1$ for every $N\in M_n(\mathbb{Z})$, $n\ge1$. In particular ${\rm rank}_\mathbb{Z}(T_M)=3$ for $n=2$.
3. If $\ell$ is a prime such that $\bar M$ is cyclic (minimal polynomial equal to characteristic polynomial) and $f\bmod\ell$ has fewer than $n-\ell$ distinct roots in $\mathbb{F}_\ell$, then ${\rm rank}_\mathbb{Z}(T_M)\ge{\rm rank}_{\mathbb{F}_\ell}(T_{\bar M})\ge n+2$. In particular, if $n\ge5$ and $M\bmod2$ is cyclic (e.g. $\Lambda$ invertible), then ${\rm rank}_\mathbb{Z}(T_M)\ge n+2>{\rm rank}_\mathbb{Q}(T_M)$.

**Theorem C (rigidity and integral criterion).**
(a) Let $(s+t\theta)\xi=\sum_{i=0}^n\lambda_i(s,t)R_i(\xi)$ for all $\xi\in K$, with linear forms $\lambda_i\in\mathbb{Q}s+\mathbb{Q}t$ and $\mathbb{Q}$-linear maps $R_i:K\to K$ of rank at most $1$. Write $\lambda_i=q_is+p_it$. Then the $\lambda_i$ are nonzero and pairwise non-proportional, and there is $c\in K^\times$ with $R_i(\xi)=c^{-1}R_i^{\rm int}(c\xi)$ for all $i$, where $R^{\rm int}$ is the interpolation decomposition at the nodes $(p_i,q_i)$ (Proposition 2).
(b) ${\rm rank}_\mathbb{Z}(T_M)=n+1$ if and only if there are primitive, pairwise non-proportional $(p_i,q_i)\in\mathbb{Z}^2$ ($0\le i\le n$) and a lattice $\mathfrak b\subset K$ homothetic to $\Lambda$ (Section 2) with $R_i^{\rm int}(\mathfrak b)\subseteq\mathfrak b$ for all $i$.

**Theorem D (inverting small primes).** Let $n\ge2$, suppose $\Lambda$ is an invertible $\mathcal O$-module, and let $N$ be a positive integer divisible by every prime $<n$. Then ${\rm rank}_{\mathbb{Z}[1/N]}(T_M)=n+1$. Consequently ${\rm rank}_{\mathbb{Z}_{(\ell)}}(T_M)=n+1$ for every prime $\ell\ge n$.

By Theorem B(3) some inversion is necessary in general. Conversely, the counting argument of Proposition 4 below gives no lower bound beyond $n+1$ at primes $\ell\ge n$, since its inequality $n-\ell\le\sum_rg_r$ is then automatic.

## 2. Set-up

**Rank over a ring.** For a commutative ring $R$ and $T\in R^a\otimes R^b\otimes R^c$, ${\rm rank}_R(T)$ is the least $r$ with $T=\sum_{i=1}^rx_i\otimes y_i\otimes z_i$. A ring homomorphism can only lower rank, so ${\rm rank}_\mathbb{Z}\ge{\rm rank}_{\mathbb{Z}[1/N]}\ge{\rm rank}_{\mathbb{Z}_{(\ell)}}\ge{\rm rank}_\mathbb{Q}$ (for $\ell\nmid N$) and ${\rm rank}_{\mathbb{Z}_{(\ell)}}\ge{\rm rank}_{\mathbb{F}_\ell}$.

With $T_M=e_1\otimes I+e_2\otimes M$, a decomposition $T_M=\sum x_i\otimes u_i\otimes v_i$ with $x_i=(q_i,p_i)$ is the same as an identity $sI+tM=\sum_i\lambda_i(s,t)\,u_iv_i^{\rm T}$ with $\lambda_i=q_is+p_it$. Conjugation by $P\in GL_n(R)$ preserves rank. Over a principal ideal domain $R$, a matrix of rank at most $1$ with entries in $R$ is $uv^{\rm T}$ with $u,v\in R^n$ (write it as $u'v'^{\rm T}$ with $u'$ primitive, choose $\alpha$ with $\sum\alpha_ku'_k=1$, and note $v'_j=\sum_k\alpha_k(u'_kv'_j)\in R$). So ${\rm rank}_R(T_M)\le r$ iff $s\,{\rm id}+t\,M=\sum_{i=1}^r\lambda_iR_i$ with $\lambda_i\in Rs+Rt$ and $R$-linear $R_i:R^n\to R^n$ of rank at most $1$.

**Lattice model (Latimer–MacDuffee).** Since $f$ is irreducible, $\mathbb{Q}[M]\cong K$ is a field acting faithfully on $\mathbb{Q}^n$, which is therefore a $1$-dimensional $K$-vector space. Fix $w\ne0$ and let $\iota:K\to\mathbb{Q}^n$, $\xi\mapsto\xi(M)w$. Then $\mathfrak a:=\iota^{-1}(\mathbb{Z}^n)$ is a full lattice in $K$ with $\theta\mathfrak a\subseteq\mathfrak a$, i.e. a fractional $\mathcal O$-ideal, and multiplication by $\theta$ on $\mathfrak a$ is $M$ on $\mathbb{Z}^n$. Changing $w$ multiplies $\mathfrak a$ by an element of $K^\times$. We write $\Lambda\cong\mathfrak a$ and call $\mathfrak b$ *homothetic to $\Lambda$* if $\mathfrak b=c\mathfrak a$ with $c\in K^\times$; then $(\mathfrak b,\theta)\cong(\mathbb{Z}^n,M)$. So, for a subring $R\subseteq\mathbb{Q}$, ${\rm rank}_R(T_M)\le r$ iff $s+t\theta=\sum_i\lambda_iR_i$ on $\mathfrak a\otimes R$ with $\lambda_i\in Rs+Rt$ and $R_i$ $R$-linear of rank at most $1$. $\Lambda$ is *invertible* if $\mathfrak a$ is an invertible fractional $\mathcal O$-ideal. (It is classical that for the monogenic order $\mathbb{Z}[\theta]$ this is equivalent to $\{x\in K:x\mathfrak a\subseteq\mathfrak a\}=\mathcal O$, i.e. to every integer matrix commuting with $M$ being an integer polynomial in $M$; we do not use this.)

**Nodes.** A node is $(p,q)\in\mathbb{Q}^2\setminus0$, with linear form $\lambda=qs+pt$ and element $\hat e=p-q\theta\in K^\times$ (nonzero as $\theta\notin\mathbb{Q}$); $\lambda$ vanishes at $(s,t)=(p,-q)$, where $s+t\theta=\hat e$. For nodes $(p_i,q_i)$, $0\le i\le n$, put $D_{il}=p_iq_l-p_lq_i$ (nonzero iff the nodes are non-proportional), $\hat E=\prod_l\hat e_l$, and $F(X,Y)=Y^nf(X/Y)$, so that $N_{K/\mathbb{Q}}(p-q\theta)=F(p,q)$. ${\rm Tr}$ and $N$ denote trace and norm from $K$ to $\mathbb{Q}$.

## 3. The interpolation decomposition

**Lemma 1.** Let $A\in\mathbb{Q}[X]$, $\deg A\le n-1$, with coefficient $a_{n-1}$ of $X^{n-1}$, and $A^h(X,Y)=Y^{n-1}A(X/Y)$.
1. For $x\in\mathbb{Q}$: ${\rm Tr}\big(A(\theta)/((x-\theta)f'(\theta))\big)=A(x)/f(x)$.
2. ${\rm Tr}(A(\theta)/f'(\theta))=a_{n-1}$. Consequently ${\rm Tr}(f'(\theta)^{-1}\mathcal O)\subseteq\mathbb{Z}$, and ${\rm Tr}(f'(\theta)^{-1}\mathcal O[1/N])\subseteq\mathbb{Z}[1/N]$.
3. For every node $(p,q)$: ${\rm Tr}\big(A(\theta)/((p-q\theta)f'(\theta))\big)=A^h(p,q)/F(p,q)$.

*Proof.* Let $\theta_1,\dots,\theta_n$ be the (distinct) conjugates. Lagrange interpolation gives $A(X)/f(X)=\sum_\sigma A(\theta_\sigma)/(f'(\theta_\sigma)(X-\theta_\sigma))$; evaluating at $x$ gives (1). Comparing coefficients of $X^{-1}$ at $X=\infty$ gives (2), and $\mathcal O=\bigoplus_{k<n}\mathbb{Z}\theta^k$. For (3): if $q\ne0$, then $p-q\theta=q(p/q-\theta)$ and (1) gives $A(p/q)/(qf(p/q))=A^h(p,q)/F(p,q)$; if $q=0$, (2) gives $a_{n-1}/p=A^h(p,0)/F(p,0)$. ∎

**Proposition 2 (interpolation decomposition).** For pairwise non-proportional nodes $(p_i,q_i)$, $0\le i\le n$, put
$$\kappa_i=\frac{(-1)^nN(\hat e_i)}{\prod_{l\ne i}D_{il}},\qquad R_i^{\rm int}(\xi)=\kappa_i\,{\rm Tr}\Big(\frac{\xi}{\hat e_if'(\theta)}\Big)\,\frac{\hat E}{\hat e_i}.$$
Then $(s+t\theta)\xi=\sum_{i=0}^n\lambda_i(s,t)R_i^{\rm int}(\xi)$ for all $\xi\in K$, and each $R_i^{\rm int}$ has rank exactly $1$ with image $\mathbb{Q}\hat E/\hat e_i$. For $c\in K^\times$ the maps $\xi\mapsto c^{-1}R_i^{\rm int}(c\xi)$ satisfy the same identity, with images $\mathbb{Q}c^{-1}\hat E/\hat e_i$.

*Proof.* Write $\xi=A(\theta)$ with $\deg A\le n-1$ and put $G(X,Y)=(sY+tX)A^h(X,Y)$, a binary form of degree $n$. A binary form of degree $n$ is determined by its values at $n+1$ pairwise non-proportional points, so
$$G(X,Y)=\sum_iG(p_i,q_i)\prod_{l\ne i}\frac{q_lX-p_lY}{D_{il}};$$
the $i$-th product is $1$ at $(p_i,q_i)$ and $0$ at the other nodes. At $(X,Y)=(\theta,1)$ we have $q_l\theta-p_l=-\hat e_l$, so the $i$-th product is $(-1)^n(\hat E/\hat e_i)/\prod_{l\ne i}D_{il}$; also $G(\theta,1)=(s+t\theta)\xi$ and, by Lemma 1(3), $G(p_i,q_i)=\lambda_i(s,t)A^h(p_i,q_i)=\lambda_i(s,t)N(\hat e_i){\rm Tr}(\xi/(\hat e_if'))$. This is the identity. The functional $\xi\mapsto{\rm Tr}(\xi/(\hat e_if'))$ is nonzero since the trace form is nondegenerate, and $\kappa_i\ne0$. The twisted identity follows by applying the identity to $c\xi$ and multiplying by $c^{-1}$. ∎

## 4. Lower bounds over fields

**Lemma 3.** Let $F$ be a field and $N\in M_n(F)$. If ${\rm rank}_F(T_N)\le n$, then $N$ is diagonalizable over $F$.

*Proof.* Write $sI+tN=\sum_{i=1}^r\lambda_iu_iv_i^{\rm T}$, $r\le n$, $U=[u_i]$, $V=[v_i]$. At $(s,t)=(1,0)$: $I=U\,{\rm diag}(q)V^{\rm T}$, so $r=n$ and $U,V,{\rm diag}(q)$ are invertible; then $N=U\,{\rm diag}(p)V^{\rm T}=U\,{\rm diag}(p/q)U^{-1}$. ∎

As $M$ has no rational eigenvalue, ${\rm rank}_\mathbb{Q}(T_M)\ge n+1$; with Proposition 2 this proves **Theorem B(1)**.

**Proposition 4 (not enough points).** Let $N\in M_n(\mathbb{F}_\ell)$ and $g_r=\dim\ker(N-r)$ for $r\in\mathbb{F}_\ell$. If ${\rm rank}_{\mathbb{F}_\ell}(T_N)\le n+1$, then $n-\ell\le\sum_rg_r$. If $N$ is cyclic, $g_r\in\{0,1\}$, with $g_r=1$ iff $r$ is a root of the characteristic polynomial.

*Proof.* Take a decomposition of length $r'\le n+1$ with all $\lambda_i\ne0$. Each nonzero linear form vanishes at exactly one of the $\ell+1$ points of $\mathbb{P}^1(\mathbb{F}_\ell)$; let $m_P$ be the number of $\lambda_i$ vanishing at $P$, so $\sum_Pm_P=r'$. Evaluating at $P$ leaves $r'-m_P$ rank-one terms. At $P=(1:0)$ the value is $I$, so $m_P\le r'-n$; at $P=(-r:1)$ it is $N-r$, of rank $n-g_r$, so $m_P\le r'-n+g_r$. Summing, $r'\le(\ell+1)(r'-n)+\sum_rg_r$. For $r'=n+1$ this is the claim; for $r'\le n$, Lemma 3 gives $\sum_rg_r=n$. For cyclic $N$, $\mathbb{F}_\ell^n\cong\mathbb{F}_\ell[x]/(\chi_N)$, on which $\ker(x-r)$ has dimension $1$ or $0$ according as $\chi_N(r)=0$ or not. ∎

*Proof of Theorem B(3).* Proposition 4 gives ${\rm rank}_{\mathbb{F}_\ell}(T_{\bar M})\ge n+2$, and reduction modulo $\ell$ does not increase rank. For $n\ge5$ and $\ell=2$ there are at most $2<n-2$ roots. If $\Lambda$ is invertible, Lemma 7(a) below gives $\Lambda_{(2)}\cong\mathcal O_{(2)}$, so $\Lambda/2\Lambda\cong\mathbb{F}_2[x]/(\bar f)$ and $\bar M$ is cyclic. ∎

## 5. Upper bounds by elimination

**Lemma 5.** For $A=\begin{pmatrix}a&b\\c&e\end{pmatrix}\in M_2(\mathbb{Z})$:
$$sI+tA=(s+at)\begin{pmatrix}1&-b\\0&0\end{pmatrix}+(s+(a+1)t)\begin{pmatrix}0&b\\0&1\end{pmatrix}+t\begin{pmatrix}0&0\\c&e-a-1\end{pmatrix}.$$

*Proof.* The three matrices have rank at most $1$. The coefficient of $s$ is $I$; the coefficient of $t$ is $\begin{pmatrix}a&-ab+(a+1)b\\c&(a+1)+(e-a-1)\end{pmatrix}=A$. ∎

**Proposition 6.** Write $N=\begin{pmatrix}\alpha&\beta^{\rm T}\\\gamma&B\end{pmatrix}\in M_n(\mathbb{Z})$ with $B\in M_{n-1}(\mathbb{Z})$ and put $A=B-\gamma\beta^{\rm T}$. Then
$$sI_n+tN=(s+(\alpha-1)t)\,e_1e_1^{\rm T}+\big(0\oplus(sI_{n-1}+tA)\big)+t\begin{pmatrix}1\\\gamma\end{pmatrix}\begin{pmatrix}1&\beta^{\rm T}\end{pmatrix},$$
so ${\rm rank}_\mathbb{Z}(T_N)\le{\rm rank}_\mathbb{Z}(T_A)+2$ and ${\rm rank}_\mathbb{Z}(T_N)\le2n-1$.

*Proof.* The coefficient of $s$ is $e_1e_1^{\rm T}+(0\oplus I)=I$; that of $t$ is $\begin{pmatrix}\alpha&\beta^{\rm T}\\\gamma&A+\gamma\beta^{\rm T}\end{pmatrix}=N$. Induct from ${\rm rank}_\mathbb{Z}(T_{(m)})=1$ for $1\times1$ matrices. ∎

*Proof of Theorem B(2)* is Proposition 6; for $n=2$ combine with Theorem B(1). *Proof of Theorem A(1)–(3).* (1) is Lemma 3 and Proposition 6. (3): a $\mathbb{Z}$-decomposition of length $4$ reduces to an $\mathbb{F}_2$-decomposition of length at most $4$, and Proposition 4 with $n=3$, $\ell=2$ gives $\sum_rg_r\ge1$, so $\bar M$ has an eigenvalue in $\mathbb{F}_2$, a root of $f\bmod2$. (2): by (1) and (3), ${\rm rank}_\mathbb{Z}=5$; the same argument gives ${\rm rank}_{\mathbb{F}_2}\ge5$, and ${\rm rank}_{\mathbb{F}_2}\le{\rm rank}_\mathbb{Z}$. ∎

## 6. Rigidity and the integral criterion (proof of Theorem C)

Let $(s+t\theta)\xi=\sum_{i=0}^n\lambda_iR_i(\xi)$ on $K$ with ${\rm rank}\,R_i\le1$.

**Step 0.** No $\lambda_j$ vanishes: otherwise a decomposition of length $n$ remains, contradicting Lemma 3. Let $z_i$ be the zero of $\lambda_i$; evaluating at $z_i$ gives multiplication by $\hat e_i$, of rank $n$, as a sum of $n+1-\#\{j:\lambda_j(z_i)=0\}$ rank-one maps. Hence $\lambda_j(z_i)\ne0$ for $j\ne i$: the $\lambda_i$ are pairwise non-proportional. Write $R_j=\varphi_j(\cdot)w_j$ with $\varphi_j\in{\rm Hom}_\mathbb{Q}(K,\mathbb{Q})$, $w_j\in K$. For each $i$,
$$\hat e_ix=\sum_{j\ne i}\lambda_j(z_i)\varphi_j(x)w_j\qquad(x\in K).\tag{6.1}$$
As $\hat e_i$ is bijective, $\{w_j\}_{j\ne i}$ is a basis of $K$ and $\{\varphi_j\}_{j\ne i}$ a basis of the dual space. In particular every $R_j$ has rank exactly $1$, and any $n$ of the $w$'s, or of the $\varphi$'s, form a basis.

**Step 1.** For $k\ne i$ put $x=\hat e_i^{-1}w_k$ in (6.1): $w_k=\sum_{j\ne i}\lambda_j(z_i)\varphi_j(\hat e_i^{-1}w_k)w_j$. Comparing coefficients in the basis $\{w_j\}_{j\ne i}$,
$$\varphi_j(\hat e_i^{-1}w_k)=0\quad\text{whenever }i,j,k\text{ are pairwise distinct}.\tag{6.2}$$

**Step 2.** Fix distinct $i,k$. The $n-1$ functionals $\varphi_j$, $j\notin\{i,k\}$, are independent, so their common kernel is a line. By (6.2) it contains the nonzero vectors $\hat e_i^{-1}w_k$ and $\hat e_k^{-1}w_i$. Hence $\hat e_i^{-1}w_k=\mu\hat e_k^{-1}w_i$ with $\mu\in\mathbb{Q}^\times$, i.e. $\hat e_kw_k=\mu\,\hat e_iw_i$. So all $\hat e_iw_i$ are rational multiples of $E:=\hat e_0w_0$, and after rescaling $\varphi_i$ we may take $w_i=E/\hat e_i$.

**Step 3.** Let $c=\hat E/E$. By Proposition 2, $R_i^{(c)}:=c^{-1}R_i^{\rm int}(c\,\cdot)$ is a decomposition with the same $\lambda_i$ and images $\mathbb{Q}E/\hat e_i$; write $R_i^{(c)}=\varphi'_i(\cdot)E/\hat e_i$. Subtracting, $\sum_i\lambda_i(s,t)(\varphi_i-\varphi'_i)(x)E/\hat e_i=0$. Evaluating at $z_k$ and using that $\{E/\hat e_i\}_{i\ne k}$ is a basis and $\lambda_i(z_k)\ne0$ gives $\varphi_i=\varphi'_i$ for $i\ne k$; two choices of $k$ give it for all $i$. This proves (a).

**(b), "if".** Let $\mathfrak b=c\mathfrak a$. The maps $R_i^{\rm int}$ restrict to $\mathbb{Z}$-linear rank-one maps $\mathfrak b\to\mathfrak b$ with $s+t\theta=\sum\lambda_iR_i^{\rm int}$ and $\lambda_i\in\mathbb{Z}s+\mathbb{Z}t$; transport them along the $\mathcal O$-isomorphism $\mathfrak a\to\mathfrak b$, $\xi\mapsto c\xi$, and $\mathfrak a\cong\mathbb{Z}^n$. So ${\rm rank}_\mathbb{Z}\le n+1$, with equality by Theorem B(1). The same argument works over any subring $R\subseteq\mathbb{Q}$, with $\mathfrak b\otimes R$ in place of $\mathfrak b$.

**(b), "only if".** Take an integral decomposition of length $n+1$ on $\mathfrak a$. By (a) each $\lambda_i\ne0$; write $\lambda_i=g_i\lambda'_i$ with $\lambda'_i$ primitive and replace $R_i$ by $g_iR_i$. By (a), over $\mathbb{Q}$, $R_i=c^{-1}R_i^{\rm int}(c\,\cdot)$, and $R_i(\mathfrak a)\subseteq\mathfrak a$ is equivalent to $R_i^{\rm int}(c\mathfrak a)\subseteq c\mathfrak a$. Take $\mathfrak b=c\mathfrak a$. ∎

## 7. Local tools

**Lemma 7.**
(a) In a domain $A$ with finitely many maximal ideals, every invertible ideal is principal, generated by an element of the ideal.
(b) For $\gamma\in\mathcal O_{(\ell)}\setminus0$, $|\mathcal O_{(\ell)}/\gamma\mathcal O_{(\ell)}|=\ell^{v_\ell(N\gamma)}$.
(c) For $\eta\in\mathcal O_{(\ell)}\setminus0$, $\eta^\#:=N(\eta)/\eta\in\mathcal O_{(\ell)}$; likewise for $\mathcal O$ and for $\mathcal O_K$.
(d) A fractional $\mathcal O$-ideal $\mathfrak a$ is invertible if $\mathfrak a_{(\ell)}$ is an invertible $\mathcal O_{(\ell)}$-ideal for every prime $\ell$. Inclusions between lattices in $K$, and membership of an element, can be checked after localising at every prime.

*Proof.* (a) Let $\mathfrak m_1,\dots,\mathfrak m_r$ be the maximal ideals. As $\mathfrak a$ is invertible, $\mathfrak a\mathfrak m_j\ne\mathfrak a$; pick $x_j\in\mathfrak a\setminus\mathfrak a\mathfrak m_j$ and, by the Chinese remainder theorem, $y_j\equiv1\bmod\mathfrak m_j$ with $y_j\in\mathfrak m_k$ for $k\ne j$. Then $x=\sum_kx_ky_k\in\mathfrak a$ and $x-x_j\in\mathfrak a\mathfrak m_j$, so $x\notin\mathfrak a\mathfrak m_j$ for all $j$. The integral ideal $x\mathfrak a^{-1}$ lies in no $\mathfrak m_j$ (otherwise $x\in\mathfrak a\mathfrak m_j$), so $x\mathfrak a^{-1}=A$ and $\mathfrak a=xA$. (b) $\mathcal O_{(\ell)}$ is free of rank $n$ over the discrete valuation ring $\mathbb{Z}_{(\ell)}$, and multiplication by $\gamma$ has determinant $N\gamma$; use the Smith normal form. (c) By Cayley–Hamilton for multiplication by $\eta$ on the free module, $\eta(\eta^{n-1}+c_{n-1}\eta^{n-2}+\dots+c_1)=\pm N(\eta)$ with $c_k$ in the base ring. (d) Let $\mathfrak a'=(\mathcal O:\mathfrak a)$. For finitely generated modules colon ideals commute with localisation (M. F. Atiyah and I. G. Macdonald, *Introduction to Commutative Algebra*, Cor. 3.15), so $(\mathfrak a\mathfrak a')_{(\ell)}=\mathfrak a_{(\ell)}(\mathcal O_{(\ell)}:\mathfrak a_{(\ell)})=\mathcal O_{(\ell)}$ for all $\ell$, hence $\mathfrak a\mathfrak a'=\mathcal O$. If $X\not\subseteq Y$ for lattices, the finite group $(X+Y)/Y$ has a nonzero $\ell$-part for some $\ell$, so $X_{(\ell)}\not\subseteq Y_{(\ell)}$. ∎

**Lemma 8 (a sufficient local criterion).** Let $N\ge1$ and $R=\mathbb{Z}[1/N]$. Let $(p_i,q_i)$, $0\le i\le n$, be pairwise non-proportional integer nodes and $\mathfrak b$ a fractional $\mathcal O$-ideal. Suppose that for each $i$ and each prime $\ell\nmid N$ there is $m=m_{i,\ell}\in\mathbb{Z}$, zero for almost all $\ell$, with
$$(1_\ell)\ \ \ell^{-m}\hat e_i^{-1}\mathfrak b_{(\ell)}\subseteq\mathcal O_{(\ell)},\qquad(2_\ell)\ \ \ell^{m}\kappa_i\hat E/\hat e_i\in\mathfrak b_{(\ell)}.$$
Then $R_i^{\rm int}(\mathfrak b\otimes R)\subseteq\mathfrak b\otimes R$ for all $i$.

*Proof.* Let $a_i=\prod_{\ell\nmid N}\ell^{m_{i,\ell}}$. By Lemma 7(d) over $R$ (whose localisations are the $\mathbb{Z}_{(\ell)}$, $\ell\nmid N$), the hypotheses give $a_i^{-1}\hat e_i^{-1}\mathfrak b_R\subseteq\mathcal O_R$ and $\kappa_ia_i\hat E/\hat e_i\in\mathfrak b_R$, where $X_R=X\otimes R$. For $\xi\in\mathfrak b_R$, $\xi/(\hat e_if')\in a_if'^{-1}\mathcal O_R$, so ${\rm Tr}(\xi/(\hat e_if'))\in a_iR$ by Lemma 1(2), and $R_i^{\rm int}(\xi)\in\kappa_ia_iR\,\hat E/\hat e_i\subseteq\mathfrak b_R$. ∎

For a prime $\ell$ write $k_i=v_\ell(N\hat e_i)$ and $\delta_i=v_\ell(\prod_{l\ne i}D_{il})$, so $v_\ell(\kappa_i)=k_i-\delta_i$. Say $\ell$ has *no collisions* if $\ell\nmid D_{il}$ for all $i\ne l$.

**Lemma 9 (generic primes).** If $\ell$ has no collisions and $\mathfrak b_{(\ell)}=\mathcal O_{(\ell)}$, then $(1_\ell),(2_\ell)$ hold for every $i$ with $m=-k_i$.

*Proof.* $\ell^{k_i}\hat e_i^{-1}=(\ell^{k_i}/N\hat e_i)\,\hat e_i^\#\in\mathcal O_{(\ell)}$ by Lemma 7(c); and $\ell^{-k_i}\kappa_i$ is an $\ell$-unit while $\hat E/\hat e_i=\prod_{l\ne i}\hat e_l\in\mathcal O$. ∎

**Lemma 10 (the auxiliary prime).** Let $\ell$ have no collisions, and let $\mathfrak b_{(\ell)}=\mathfrak c_{(\ell)}$, where $\mathfrak c\subseteq\mathcal O$ is an invertible prime ideal with $\mathcal O/\mathfrak c\cong\mathbb{F}_\ell$ and $\hat e_j\in\mathfrak c$ for some index $j$. Then $(1_\ell),(2_\ell)$ hold for every $i$, with $m=-k_i$ for $i\ne j$ and $m=-(k_j-1)$ for $i=j$.

*Proof.* By Lemma 7(a), $\mathfrak c_{(\ell)}=\gamma\mathcal O_{(\ell)}$, and by Lemma 7(b), $v_\ell(N\gamma)=1$ since $\mathcal O_{(\ell)}/\mathfrak c_{(\ell)}\cong\mathbb{F}_\ell$. For $i\ne j$: $(1_\ell)$ follows from Lemma 9 as $\mathfrak c_{(\ell)}\subseteq\mathcal O_{(\ell)}$, and $(2_\ell)$ because $\hat E/\hat e_i$ has the factor $\hat e_j\in\mathfrak c$. For $i=j$ write $\hat e_j=\gamma\eta$ with $\eta\in\mathcal O_{(\ell)}$, $v_\ell(N\eta)=k_j-1$. Then $\ell^{k_j-1}\hat e_j^{-1}\gamma\mathcal O_{(\ell)}=(\ell^{k_j-1}/N\eta)\eta^\#\mathcal O_{(\ell)}\subseteq\mathcal O_{(\ell)}$, and $\ell^{-(k_j-1)}\kappa_j$ has $\ell$-valuation $1$, so $\ell^{-(k_j-1)}\kappa_j\hat E/\hat e_j\in\ell\mathcal O_{(\ell)}\subseteq\mathfrak c_{(\ell)}$ ($\ell\in\mathfrak c$). ∎

**Lemma 11 (a degree-one prime in every class).** Let ${\rm Pic}(\mathcal O)$ be the group of invertible fractional $\mathcal O$-ideals modulo principal ones, $X\in{\rm Pic}(\mathcal O)$, and $N\ge1$. Then $X$ contains an invertible prime ideal $\mathfrak c$ of $\mathcal O$ with $\mathcal O/\mathfrak c\cong\mathbb{F}_{\ell_0}$ for a prime $\ell_0\nmid N$.

*Proof.* Let $\mathfrak f=\{x\in\mathcal O_K:x\mathcal O_K\subseteq\mathcal O\}$ be the conductor and $d=[\mathcal O_K:\mathcal O]$; then $d\mathcal O_K\subseteq\mathfrak f$. Put $m=dN$. We use the standard correspondence (J. Neukirch, *Algebraic Number Theory*, Ch. I, §12): $\mathfrak d\mapsto\mathfrak d\mathcal O_K$ and $\mathfrak D\mapsto\mathfrak D\cap\mathcal O$ are mutually inverse, multiplicative bijections between the $\mathcal O$-ideals coprime to $\mathfrak f$ and the $\mathcal O_K$-ideals coprime to $\mathfrak f$; they preserve residue rings, and $\mathcal O$-ideals coprime to $\mathfrak f$ are invertible.

*An integral representative coprime to $m$.* Let $\mathfrak a'\in X$. The maximal ideals of $\mathcal O$ containing $m$ are finitely many; let $A$ be the localisation of $\mathcal O$ at the complement of their union, a semilocal domain. By Lemma 7(a) applied to $\mathfrak a'^{-1}A$ (and clearing a unit denominator), $\mathfrak a'^{-1}A=xA$ with $x\in\mathfrak a'^{-1}$. Then $\mathfrak d=x\mathfrak a'\subseteq\mathcal O$ lies in $X$, and $\mathfrak dA=A$, so $\mathfrak d$ lies in no maximal ideal containing $m$: $\mathfrak d+m\mathcal O=\mathcal O$, hence $\mathfrak d+\mathfrak f=\mathcal O$. Put $\mathfrak D=\mathfrak d\mathcal O_K$, an $\mathcal O_K$-ideal coprime to $m$ with $\mathfrak D\cap\mathcal O=\mathfrak d$.

*A prime in the ray class.* By the generalised Dirichlet density theorem (Neukirch, Ch. VII, Thm. (13.2)), the ray class of $\mathfrak D$ modulo $m\mathcal O_K$ contains a set of prime ideals of positive Dirichlet density; primes of degree at least $2$ have density $0$, so it contains a prime $\mathfrak P$ of degree one, over $\ell_0$ say, coprime to $m$; in particular $\ell_0\nmid N$. So $\mathfrak P=\alpha\mathfrak D$ with $\alpha=\beta/\gamma$, $\beta,\gamma\in\mathcal O_K$ coprime to $m$, $\beta\equiv\gamma\bmod m\mathcal O_K$. Put $n_\gamma=N(\gamma)\in\mathbb{Z}$ and $\beta'=\beta\gamma^\#\in\mathcal O_K$; then $\alpha=\beta'/n_\gamma$, $\gcd(n_\gamma,m)=1$ (as $|n_\gamma|=|\mathcal O_K/\gamma\mathcal O_K|$ and $\gamma$ is coprime to $m$), and $\beta'\equiv\gamma\gamma^\#=n_\gamma\bmod m\mathcal O_K$. Since $m\mathcal O_K\subseteq\mathfrak f\subseteq\mathcal O$, we get $\beta'\in\mathcal O$; and $n_\gamma\mathcal O+\mathfrak f=\mathcal O$ (as $d\in\mathfrak f$ and $\gcd(n_\gamma,d)=1$), whence $\beta'\mathcal O+\mathfrak f=\mathcal O$. Intersecting $n_\gamma\mathfrak P=\beta'\mathfrak D$ with $\mathcal O$ and using multiplicativity of the correspondence gives $n_\gamma(\mathfrak P\cap\mathcal O)=\beta'\mathfrak d$. So $\mathfrak c:=\mathfrak P\cap\mathcal O=\alpha\mathfrak d\in X$, it is invertible, and $\mathcal O/\mathfrak c\cong\mathcal O_K/\mathfrak P\cong\mathbb{F}_{\ell_0}$. ∎

## 8. Proof of Theorem D

Let $\mathfrak a\cong\Lambda$ be invertible and $N$ divisible by all primes $<n$. By Lemma 11 choose an invertible prime $\mathfrak c\in[\mathfrak a]$ with $\mathcal O/\mathfrak c\cong\mathbb{F}_{\ell_0}$ and $\ell_0\nmid N$; let $a\in\mathbb{Z}$ with $\theta\equiv a\bmod\mathfrak c$. Take the $n+1$ nodes
$$P_0=(1,0),\qquad P_k=(a+k-1,\,1)\quad(1\le k\le n).$$
Then $D_{0k}=1$ and $D_{kl}=k-l$ with $0<|k-l|\le n-1$, so every prime $\ell\nmid N$ (hence $\ell\ge n$) has no collisions; and $\hat e_1=a-\theta\in\mathfrak c$. Put $\mathfrak b=\mathfrak c$, homothetic to $\Lambda$. For $\ell=\ell_0$, $\mathfrak b_{(\ell_0)}=\mathfrak c_{(\ell_0)}$ and Lemma 10 applies with $j=1$. For $\ell\nmid N\ell_0$, $\mathfrak c_{(\ell)}=\mathcal O_{(\ell)}$ (as $\ell_0\in\mathfrak c$ is an $\ell$-unit), and Lemma 9 applies, with $m_{i,\ell}=-v_\ell(N\hat e_i)$, which is $0$ for almost all $\ell$. By Lemma 8, $R_i^{\rm int}(\mathfrak b_R)\subseteq\mathfrak b_R$ for $R=\mathbb{Z}[1/N]$, and by Theorem C(b) ("if", over $R$), ${\rm rank}_R(T_M)\le n+1$. The lower bound is Theorem B(1). For a prime $\ell\ge n$, take $N=(n-1)!$; then $\mathbb{Z}[1/N]\subseteq\mathbb{Z}_{(\ell)}$, and ${\rm rank}_{\mathbb{Z}_{(\ell)}}(T_M)$ lies between ${\rm rank}_\mathbb{Q}=n+1$ and ${\rm rank}_{\mathbb{Z}[1/N]}=n+1$. ∎

## 9. Proof of Theorem A(4)

Assume $n=3$, $f$ has a root modulo $2$, $2\nmid[\mathcal O_K:\mathbb{Z}[\theta]]$, and $\mathfrak a\cong\Lambda$ is invertible.

**The prime $2$.** Since the index is odd, $\mathcal O_{(2)}=(\mathcal O_K)_{(2)}$, a semilocal Dedekind domain; its fractional ideals are described by the valuations $v_{\mathfrak p}$ at the primes $\mathfrak p\mid2$, with ramification index $e_\mathfrak p$ and residue degree $f_\mathfrak p$, and $v_2(Nx)=\sum_\mathfrak pf_\mathfrak pv_\mathfrak p(x)$. By the Dedekind–Kummer theorem (Neukirch, Ch. I, Prop. (8.3)), if $\bar f=\prod\bar g_j^{e_j}$ over $\mathbb{F}_2$, then $2\mathcal O_K=\prod\mathfrak P_j^{e_j}$ with $\mathfrak P_j=(2,g_j(\theta))$ and $f_{\mathfrak P_j}=\deg\bar g_j$. For a prime $\mathfrak P\mid2$ of $\mathcal O_K$, the ideal $\mathfrak p=\mathfrak P\cap\mathcal O$ satisfies $\mathfrak p_{(2)}=\mathfrak P_{(2)}$ and $\mathfrak p_{(\ell)}=\mathcal O_{(\ell)}$ for odd $\ell$; by Lemma 7(d) it is invertible. We identify the primes of $\mathcal O_{(2)}$ with these.

The monic cubics over $\mathbb{F}_2$ with a root are $x^3$, $x^3+1=(x+1)(x^2+x+1)$, $x^3+x=x(x+1)^2$, $x^3+x^2=x^2(x+1)$, $x^3+x^2+x=x(x^2+x+1)$ and $x^3+x^2+x+1=(x+1)^3$ (the remaining two, $x^3+x+1$ and $x^3+x^2+1$, have no root). So, with $\rho\in\{0,1\}$ and $\rho'=1-\rho$, exactly one of the following holds:
* **Case I.** $\bar f=(x-\rho)(x^2+x+1)$: $2=\mathfrak p\mathfrak p'$, $f_\mathfrak p=1$, $f_{\mathfrak p'}=2$, $\theta\equiv\rho\bmod\mathfrak p$.
* **Case II.** $\bar f=(x-\rho)(x-\rho')^2$: $2=\mathfrak p_1\mathfrak p_2^2$, $\theta\equiv\rho\bmod\mathfrak p_1$, $\theta\equiv\rho'\bmod\mathfrak p_2$.
* **Case III.** $\bar f=(x-\rho)^3$: $2=\mathfrak p^3$, $\theta\equiv\rho\bmod\mathfrak p$.
Define $\mathfrak q=\mathfrak p'^{-1}$ in Case I, $\mathfrak q=\mathfrak p_2^{-1}$ in Case II, $\mathfrak q=\mathfrak p$ in Case III; it is invertible, and $\mathfrak q_{(\ell)}=\mathcal O_{(\ell)}$ for odd $\ell$.

**Lemma 12.** Let $a\in\mathbb{Z}$ with $a\equiv\rho'\pmod2$ and take the nodes $P_0=(1,0)$, $P_1=(a-1,1)$, $P_2=(a,1)$, $P_3=(a+1,1)$. Then $(1_2)$ and $(2_2)$ hold for every $i$ whenever $\mathfrak b_{(2)}=\mathfrak q_{(2)}$.

*Proof.* Here $\hat e_0=1$, $\hat e_1=a-1-\theta$, $\hat e_2=a-\theta$, $\hat e_3=a+1-\theta$. The $D_{il}$ with $i<l$ are $D_{0l}=1$, $D_{12}=-1$, $D_{13}=-2$, $D_{23}=-1$, and $D_{li}=-D_{il}$. So at $\ell=2$, $\delta=(0,1,0,1)$, and odd primes have no collisions. Explicitly $\kappa_0=-1$, $\kappa_1=f(a-1)/2$, $\kappa_2=-f(a)$, $\kappa_3=f(a+1)/2$.

Write $u^{(i)}_\mathfrak p=v_\mathfrak p(\hat e_i)$, $\beta_\mathfrak p=v_\mathfrak p(\mathfrak q)$, $S_\mathfrak p=\sum_lu^{(l)}_\mathfrak p$. Since $\kappa_i\in\mathbb{Q}$, $v_\mathfrak p(\kappa_i)=e_\mathfrak p(k_i-\delta_i)$, and the conditions read, for all $\mathfrak p\mid2$,
$$(1_2):\ -me_\mathfrak p-u^{(i)}_\mathfrak p+\beta_\mathfrak p\ge0,\qquad(2_2):\ e_\mathfrak p(m+k_i-\delta_i)+S_\mathfrak p-u^{(i)}_\mathfrak p\ge\beta_\mathfrak p.$$
Three facts. ($\alpha$) If $f_\mathfrak p=1$ and $\theta\equiv r\bmod\mathfrak p$, then for $x\in\mathbb{Z}$: $x-\theta\in\mathfrak p$ iff $x\equiv r\pmod2$. ($\beta$) If $f_\mathfrak p=2$, then $x-\theta\notin\mathfrak p$ for all $x\in\mathbb{Z}$, since $\mathcal O/\mathfrak p=\mathbb{F}_4$ is generated by $\bar\theta$, so $\bar\theta\notin\mathbb{F}_2$. ($\gamma$) In Case III, $v_\mathfrak p(\theta-\rho)=1$: if $\theta-\rho\in\mathfrak p^2$, every element of $\mathcal O_{(2)}=\mathbb{Z}_{(2)}[\theta-\rho]$ would be congruent modulo $\mathfrak p^2$ to an element of $\mathbb{Z}_{(2)}$, whose image in $\mathcal O_{(2)}/\mathfrak p^2$ has $2$ elements (as $2\in\mathfrak p^2$), while $|\mathcal O_{(2)}/\mathfrak p^2|=4$. Hence for $x\equiv\rho\pmod2$, $v_\mathfrak p(x-\rho)\ge3$ and $v_\mathfrak p(x-\theta)=1$. Note $a\pm1\equiv\rho$ and $a\equiv\rho'$.

*Case I* ($e=1$ at both primes, $\beta=(\beta_\mathfrak p,\beta_{\mathfrak p'})=(0,-1)$). By ($\alpha$), ($\beta$) the pairs $(u_\mathfrak p,u_{\mathfrak p'})$ for $i=0,1,2,3$ are $(0,0),(k_1,0),(0,0),(k_3,0)$ with $k_1,k_3\ge1$; so $k=(0,k_1,0,k_3)$ and $S=(k_1+k_3,0)$. Take $m=(-1,-k_1,-1,-k_3)$. $(1_2)$ at $\mathfrak p$: $1,0,1,0\ge0$. At $\mathfrak p'$: $-m-1\ge0$, true as $m\le-1$. Next $m+k-\delta=(-1,-1,-1,-1)$. $(2_2)$ at $\mathfrak p$: $k_1+k_3-1,\ k_3-1,\ k_1+k_3-1,\ k_1-1\ge0$. At $\mathfrak p'$: $-1\ge-1$.

*Case II* ($\mathfrak p_1$: $e=1$, $\beta=0$; $\mathfrak p_2$: $e=2$, $\beta=-1$). By ($\alpha$) the pairs $(u_{\mathfrak p_1},u_{\mathfrak p_2})$ are $(0,0),(k_1,0),(0,\mu),(k_3,0)$ with $k_1,k_3,\mu\ge1$; so $k=(0,k_1,\mu,k_3)$ and $S=(k_1+k_3,\mu)$. Take $m=(-1,-k_1,-\lceil(\mu+1)/2\rceil,-k_3)$. $(1_2)$ at $\mathfrak p_1$: $1,0,\lceil(\mu+1)/2\rceil,0\ge0$. At $\mathfrak p_2$, i.e. $-2m-u_{\mathfrak p_2}-1\ge0$: $1,\ 2k_1-1,\ 2\lceil(\mu+1)/2\rceil-\mu-1,\ 2k_3-1\ge0$. Next $m+k-\delta=(-1,-1,\lfloor(\mu-1)/2\rfloor,-1)$. $(2_2)$ at $\mathfrak p_1$: $k_1+k_3-1,\ k_3-1,\ \lfloor(\mu-1)/2\rfloor+k_1+k_3,\ k_1-1\ge0$. At $\mathfrak p_2$ (need $\ge-1$): $\mu-2,\ \mu-2,\ 2\lfloor(\mu-1)/2\rfloor,\ \mu-2$, all $\ge-1$.

*Case III* ($e=3$, $f=1$, $\beta=1$). By ($\alpha$), ($\gamma$), $u=(0,1,0,1)$, so $k=u$ and $S=2$. Take $m=0$. $(1_2)$: $1-u\ge0$. $(2_2)$: $3(k-\delta)+2-u\ge1$ reads $2,1,2,1\ge1$. ∎

**Assembly.** By Lemma 11 applied to $X=[\mathfrak a][\mathfrak q]^{-1}$ with $N=2$, there is an invertible prime $\mathfrak c\in X$ with $\mathcal O/\mathfrak c\cong\mathbb{F}_{\ell_0}$, $\ell_0$ odd; let $r_0\in\mathbb{Z}$ with $\theta\equiv r_0\bmod\mathfrak c$. Choose $a\in\mathbb{Z}$ with $a\equiv r_0\pmod{\ell_0}$ and $a\equiv\rho'\pmod2$, take the nodes of Lemma 12, and put $\mathfrak b=\mathfrak q\mathfrak c$, so $[\mathfrak b]=[\mathfrak a]$ and $\mathfrak b$ is homothetic to $\Lambda$. We check Lemma 8 with $N=1$:
* $\ell=2$: $\mathfrak c_{(2)}=\mathcal O_{(2)}$ ($\ell_0\in\mathfrak c$ is a $2$-unit), so $\mathfrak b_{(2)}=\mathfrak q_{(2)}$ and Lemma 12 applies.
* $\ell=\ell_0$: $\mathfrak b_{(\ell_0)}=\mathfrak c_{(\ell_0)}$; all $D_{il}\in\{\pm1,\pm2\}$, so there are no collisions; and $\hat e_2=a-\theta=(a-r_0)+(r_0-\theta)\in\mathfrak c$. Lemma 10 applies with $j=2$.
* Other $\ell$: $\mathfrak b_{(\ell)}=\mathcal O_{(\ell)}$ and there are no collisions; Lemma 9 applies, with $m_{i,\ell}=-v_\ell(N\hat e_i)$, zero for almost all $\ell$.
By Lemma 8, $R_i^{\rm int}(\mathfrak b)\subseteq\mathfrak b$, and Theorem C(b) gives ${\rm rank}_\mathbb{Z}(T_M)\le4$; equality holds by Theorem A(1). Explicitly, on $\mathfrak b$,
$$(s+t\theta)\xi=t\,R_0(\xi)+(s+(a-1)t)R_1(\xi)+(s+at)R_2(\xi)+(s+(a+1)t)R_3(\xi),$$
with $R_0(\xi)=-{\rm Tr}(\xi/f')\hat E$, $R_1(\xi)=\frac{f(a-1)}2{\rm Tr}\big(\frac{\xi}{(a-1-\theta)f'}\big)(a-\theta)(a+1-\theta)$, $R_2(\xi)=-f(a){\rm Tr}\big(\frac{\xi}{(a-\theta)f'}\big)(a-1-\theta)(a+1-\theta)$, $R_3(\xi)=\frac{f(a+1)}2{\rm Tr}\big(\frac{\xi}{(a+1-\theta)f'}\big)(a-1-\theta)(a-\theta)$. ∎

*Proof of Corollary A′.* By Lemma 7(a), $\Lambda_{(2)}\cong\mathcal O_{(2)}$, so $\bar M$ is cyclic. If $f\bmod2$ has a root: $4={\rm rank}_\mathbb{Z}\ge{\rm rank}_{\mathbb{Z}_{(2)}}\ge{\rm rank}_{\mathbb{F}_2}\ge4$, the last by Lemma 3, since a cyclic $3\times3$ matrix is diagonalizable only if it has $3$ distinct eigenvalues, impossible over $\mathbb{F}_2$. Otherwise use Theorem A(2). For every $\ell$, ${\rm rank}_{\mathbb{Z}_{(\ell)}}\le{\rm rank}_\mathbb{Z}={\rm rank}_{\mathbb{F}_2}\le{\rm rank}_{\mathbb{Z}_{(2)}}$. If $\mathbb{Z}[\theta]=\mathcal O_K$, every fractional ideal is invertible and the index is $1$; by Latimer–MacDuffee the conjugacy classes correspond to the ideal classes. ∎
