# A random compact set that avoids every ratio-bounded null sequence

We construct one random compact set $\mathbf E\subset[0,1]$, of measure close to $1$ for every realisation, whose law does not depend on any sequence, such that for each null sequence $a$ with $\liminf a_{n+1}/a_n>0$, almost surely $\mathbf E$ contains no affine copy of any tail of $a$ (Theorem 2.5). No fixed set can avoid all these sequences, since every set of positive measure contains slow sequences. The theorem is the input for the lower bounds $\kappa_1\ge\operatorname{cov}(\mathcal N)$ and $\kappa_1\ge\operatorname{non}(\mathcal{SN})$ proved in [Exact copies and the cofinality of the null ideal](ExactCopies.md).

The construction uses the tree of the proof that geometric sequences are not universal, as presented by Iosevich and Yavicoli (arXiv:2611.02454) and extended by Jiang and Xi (arXiv:2610.11449). In those proofs the final set depends on the sequence, because a neighbourhood of a sequence-dependent exceptional set of centres is removed at the end. We replace random tables on cells by random frequencies, and test membership of the single phase $zR+\gamma$ in a fixed small open set, a device also used in *The two-summand case of the Erdős similarity conjecture with independent dilations* (Hexagon 2612.05234). This makes every estimate uniform in the centre.

Notation is as in [Near-affine copies](NearAffineCopies.md); in particular $\mathcal L$ is the set of null sequences with $\liminf a_{n+1}/a_n>0$. We write $\mathbb T=\mathbb R/\mathbb Z$, $\|\theta\|$ for the distance from $\theta$ to $0$ in $\mathbb T$, and identify $\mathbb T$ with $[0,1)$. For a finite set $\Omega$, $\mathbb T^\Omega$ carries its Haar probability measure $|\cdot|$; for $\xi\in\mathbb T^\Omega$, $R\in(0,\infty)^\Omega$ and $t\in\mathbb R$, $\xi+tR$ is computed coordinatewise modulo $1$.

## 1. A lacunary integral

**Lemma 2.1.** Let $w:\mathbb T\to[0,1]$ equal a constant $\omega$ on an arc of length $\lambda_0$ and $1$ elsewhere. Put $\kappa=(1-\omega)\lambda_0$ and assume $0<\kappa\le4/9$. Let $\Lambda\ge4/\kappa$, $n\ge1$, let $q_1,\dots,q_n$ be nonzero reals with $|q_{i+1}|\ge\Lambda|q_i|$, and let $\xi_1,\dots,\xi_n\in\mathbb T$. Then for every bounded interval $J$
$$\int_J\prod_{i=1}^nw(\xi_i+q_i\rho)\,d\rho\le\Big(1-\frac\kappa2\Big)^n\Big(|J|+\frac1{|q_1|}\Big).$$

*Proof.* Induction on $n$. The substitution $\rho\mapsto\rho/|q_1|$ multiplies both sides by $1/|q_1|$, so we may assume $|q_1|=1$; let $\ell=|J|$. The function $w-(1-\kappa)$ has mean $\omega\lambda_0+(1-\lambda_0)-(1-\kappa)=0$ over a period, it is $\le0$ on the arc (as $\kappa\le1-\omega$) and equals $\kappa$ off the arc. Since $\rho\mapsto w(\xi_1+q_1\rho)$ is $1$-periodic, splitting $J$ into whole periods and a remainder of length $<1$ gives
$$\int_Jw(\xi_1+q_1\rho)\,d\rho\le(1-\kappa)\ell+\kappa .$$
For $n=1$ this proves the claim, since $(1-\kappa)\ell+\kappa\le(1-\kappa/2)(\ell+1)$ when $\kappa\le2/3$.

Let $n\ge2$. The $\rho\in J$ for which $\xi_1+q_1\rho$ is an endpoint of the arc form two progressions of step $1$, each with at most $\ell+1$ points in $J$. They cut $J$ into $s\le2\ell+3$ intervals $J_1,\dots,J_s$, on each of which $w(\xi_1+q_1\rho)$ equals a constant $w_r\le1$ except at endpoints. The induction hypothesis on $J_r$, with frequencies $q_2,\dots,q_n$ and $1/|q_2|\le1/\Lambda$, bounds the integral by
$$\Big(1-\frac\kappa2\Big)^{n-1}\sum_rw_r\Big(|J_r|+\frac1\Lambda\Big)\le\Big(1-\frac\kappa2\Big)^{n-1}\Big[(1-\kappa)\ell+\kappa+\frac{2\ell+3}{\Lambda}\Big].$$
As $1/\Lambda\le\kappa/4$, the coefficient of $\ell$ is at most $1-\kappa/2$, and the constant term is at most $7\kappa/4\le1-\kappa/2$ because $\kappa\le4/9$. ∎

## 2. Random frequencies

For an integer $\Lambda\ge2$ put $I_k=[\Lambda^{-2k-1},\Lambda^{-2k}]$ for $k\in\mathbb N$. If $p_k\in I_k$ for all $k$, then $p_k/p_{k'}\ge\Lambda^{k'-k}$ for $k<k'$.

**Proposition 2.2.** Let $0<\tau\le1/4$, let $\Lambda\ge16/\tau$ be an integer and $\theta>0$. There are a finite set $\Omega$ and an open set $\mathcal U\subset\mathbb T^\Omega$ with $|\mathcal U|\le3\tau$ such that for every $k_0\in\mathbb N$ there are $k_1\ge k_0$ and numbers $Q_c>0$ $(c\in\Omega)$ with the following property. Let $R=(R(c))_{c\in\Omega}$ have independent coordinates, $R(c)$ uniform on $(0,Q_c)$. Then for every choice of $p_k\in I_k$ $(k_0\le k\le k_1)$, with probability at least $1-\theta$:
$$\text{for all }\xi\in\mathbb T^\Omega\setminus\mathcal U\text{ and all real }t\text{ with }1\le|t|\le\Lambda\text{ there is }k\in[k_0,k_1]\text{ with }\xi+tp_kR\in\mathcal U. \tag{2.2}$$
For fixed $(p_k)$ the set of $R$ for which (2.2) fails is closed; for fixed $R$ the set of $(p_k)\in\prod_kI_k$ for which (2.2) holds is open.

The law of $R$ does not depend on $(p_k)$.

### 2.1 The tree and the set $\mathcal U$

The constants are chosen in the order $m,D,K,\delta,g,r$; each depends only on the earlier ones and on $\tau,\Lambda,\theta$:

- $m$ is an integer with $\tau m/8\ge4\ln\Lambda+1$;
- $D$ is an integer with $(1-2^{-m})^D\le\tau$;
- $\mathcal E$ is the set of nonempty words over $\{1,\dots,m\}$ of length at most $D$, and $K=|\mathcal E|$; we write $Vi$ for the word $V$ followed by the letter $i$; "$V'$ extends $V$" includes $V'=V$;
- the *preorder* on $\mathcal E$ is the lexicographic order in which a proper prefix comes first; the words extending $V$ form an interval of the preorder that begins with $V$;
- $\Omega$ consists of a *selector* coordinate $s_V$ for each $V\in\mathcal E$ and a *final* coordinate $q_V$ for each $V\in\mathcal E$ with $|V|<D$; so $|\Omega|\le2K$;
- $\delta=\tau/(16K)$;
- $g\ge1$ is an integer with $\Lambda^{2g}\ge K/\delta$;
- $r\ge1$ is an integer, chosen at the end of the proof.

*Route.* For $\vartheta\in\mathbb T^\Omega$ start at the empty word. At a word $V$ of length $<D$, move to $Vi$ for the least $i$ with $\vartheta(s_{Vi})\in[0,\tfrac12)$; if there is no such $i$, stop. Stop also on reaching length $D$. Let $V(\vartheta)$ be the word where the route stops, and put
$$\mathcal G=\{|V(\vartheta)|=D\}\cup\{1\le|V(\vartheta)|<D,\ \vartheta(q_{V(\vartheta)})\in[0,\tau)\},$$
$$\mathcal V=\{\text{some }\|\vartheta(s_V)-\beta\|<2\delta\text{ with }\beta\in\{0,\tfrac12\},\text{ or some }\|\vartheta(q_V)-\beta\|<2\delta\text{ with }\beta\in\{0,\tau\}\},$$
and $\mathcal U=\mathcal G\cup\mathcal V$.

*$\mathcal U$ is open.* $\mathcal V$ is open. Membership in $\mathcal G$ depends only on which of the arcs $[0,\frac12),[\frac12,1)$ contains each selector coordinate and whether each final coordinate lies in $[0,\tau)$. A point outside $\mathcal V$ has every coordinate at distance $\ge2\delta$ from the relevant endpoints, so a small perturbation does not change these arcs. Hence every point of $\mathcal G\setminus\mathcal V$ is interior to $\mathcal G$.

*$|\mathcal U|\le3\tau$.* For uniform $\vartheta$, at each visited word of length $<D$ the route stops with probability $2^{-m}$, independently of the selectors consulted before. So it reaches length $D$ with probability $(1-2^{-m})^D\le\tau$. The stopping word depends only on selectors, and $q_{V(\vartheta)}$ is independent of them, so the second part of $\mathcal G$ has measure $\le\tau$. Finally $|\mathcal V|\le2K\cdot2\cdot4\delta=\tau$.

*Success.* For $u\in\mathcal E$ let $\Omega_u\subset\Omega$ be the set of coordinates $s_V,q_V$ with $V$ extending $u$. For $\vartheta\in\mathbb T^{\Omega_u}$ let $V_u(\vartheta)$ be the word where the route stops when it is started at $u$ (it consults only coordinates in $\Omega_u$). Call $\vartheta\in\mathbb T^{\Omega_u}$ *successful* if $\vartheta(s_u)\in[0,\frac12)$ and either $|V_u(\vartheta)|=D$ or $\vartheta(q_{V_u(\vartheta)})\in[0,\tau)$.

### 2.2 Windows and frequencies

Give each $V\in\mathcal E$ a window $W_V$, an interval of consecutive integers. The windows are placed in preorder, starting at $k_0$, with exactly $g$ unused integers between consecutive windows. The length of $W_V$ is $r^{(j)}$ with $j=D-|V|+1$, where
$$r^{(1)}=r,\quad\sigma^{(1)}=mr+(m-1)g,\qquad r^{(j)}=g+\sigma^{(j-1)},\quad\sigma^{(j)}=2mr^{(j)}+(m-1)g\quad(j\ge2).$$
By induction on $j$, $\sigma^{(j)}$ is the number of integers from the first to the last window of the proper extensions of a word of length $D-j$: these extensions consist of $m$ blocks, one for each child, separated by gaps of $g$, and the block of a child $V$ (from the start of $W_V$ to the end of the last window of an extension of $V$) has length $r^{(j)}+g+\sigma^{(j-1)}=2r^{(j)}$ if $j\ge2$ and $r$ if $j=1$. Hence
$$\text{the block of $V$ has length at most }2|W_V|,\qquad|W_V|\ge r. \tag{2.3}$$
Let $k_1$ be the last integer of the last window.

For $V\in\mathcal E$ put $Q_V=K\Lambda^{2\max W_V+1}$ and $Q_{s_V}=Q_{q_V}=Q_V$. Let $u,V\in\mathcal E$, $k\in W_u$ and $p\in I_k$.

- **(F1)** If $V$ extends $u$, then $pQ_V\ge K$, since $\max W_V\ge k$.
- **(F2)** If $V\ne u$ precedes $u$ in the preorder, then $k\ge\max W_V+g+1$, so $\Lambda pQ_V\le K\Lambda^{2+2\max W_V-2k}\le K\Lambda^{-2g}\le\delta$.
- **(F3)** If $V$ extends $u$, then $W_V$ lies in the block of $u$, so by (2.3) $\max W_V\le k+2|W_u|-1$ and $pQ_V\le K\Lambda^{4|W_u|-1}$.

### 2.3 The deterministic step

**Lemma 2.3.** Fix $(p_k)$ and a value of $R$. Suppose (2.2) fails for $(\xi,t)$, that is, $\xi\notin\mathcal U$, $1\le|t|\le\Lambda$, and $y_k:=\xi+tp_kR\notin\mathcal U$ for all $k\in[k_0,k_1]$. Let $U=V(\xi)$; then $|U|<D$. Let $1\le i\le m$, $u=Ui$, and let $\xi'\in\mathbb T^\Omega$ and $t'$ satisfy $\|\xi'(c)-\xi(c)\|\le\delta/2$ for all $c$, $1\le|t'|\le\Lambda$ and $|t'-t|\le\delta/(2K\Lambda^{4|W_u|})$. Then for every $k\in W_u$ the restriction of $y'_k:=\xi'+t'p_kR$ to $\Omega_u$ is not successful.

*Proof.* $|U|<D$ because $\xi\notin\mathcal G$. Let $k\in W_u$. By (F3), for $c\in\Omega_u$ we have $\|y'_k(c)-y_k(c)\|\le\delta/2+|t'-t|\,p_kQ_c\le\delta$. Since $y_k\notin\mathcal V$, its coordinates are at distance $\ge2\delta$ from the endpoints $0,\frac12$ (selectors) and $0,\tau$ (finals). So $y'_k$ and $y_k$ lie in the same arcs in all coordinates of $\Omega_u$, and if $y'_k|_{\Omega_u}$ is successful, so is $y_k|_{\Omega_u}$. Assume this.

By (F2), for each $V\ne u$ preceding $u$, the coordinates $s_V$ of $\xi$ and of $y_k=\xi+tp_kR$ differ by at most $\Lambda p_kQ_V\le\delta$. Since $\xi\notin\mathcal V$, they lie in the same half $[0,\frac12)$ or $[\frac12,1)$. The route of $\xi$ from the empty word to $U$ consults only selectors of words that are either proper prefixes of $U$ or lexicographically smaller siblings of such prefixes, and at $U$ it rejects all of $U1,\dots,Um$. All words $U1,\dots,U(i-1)$, the proper prefixes of $u$ and their smaller siblings precede $u$ and differ from $u$. So the route of $y_k$ also reaches $U$ and rejects $U1,\dots,U(i-1)$. Since $y_k(s_u)\in[0,\frac12)$, it moves to $u$, and from there it follows the route started at $u$. By success, $y_k\in\mathcal G\subset\mathcal U$, a contradiction. ∎

### 2.4 The probability estimate

**Lemma 2.4.** Fix $(p_k)$, a word $U$ of length $<D$ (possibly empty), $\xi'\in\mathbb T^\Omega$ and $t'$ with $1\le|t'|\le\Lambda$. Put $y'_k=\xi'+t'p_kR$ and $r_U=|W_{U1}|$ (all children of $U$ have windows of the same length). Then
$$\Pr\big(\text{for all }i\le m\text{ and }k\in W_{Ui},\ y'_k|_{\Omega_{Ui}}\text{ is not successful}\big)\le\big[2e\,(1-\tau/8)^{r_U}\big]^m,$$
where $e$ is Euler's number.

*Proof.* The sets $\Omega_{Ui}$, $i\le m$, are disjoint, so the events for different $i$ are independent. Fix $i$ and write $u=Ui$. Condition on all $R(s_V)$ with $V$ a proper extension of $u$. Then for each $k\in W_u$ the word $V_k:=V_u(y'_k|_{\Omega_u})$ is determined. Condition also on $R(s_u)$, which determines $A=\{k\in W_u:y'_k(s_u)\in[0,\frac12)\}$. If $|V_k|=D$ for some $k\in A$, there is a success. Otherwise there is no success if and only if, for every $V$, $y'_k(q_V)\notin[0,\tau)$ for all $k\in A_V:=\{k\in A:V_k=V\}$. These events concern the distinct independent coordinates $R(q_V)$. The numbers $t'p_k$, $k\in A_V$, listed by decreasing $k$, satisfy $|t'p_{k'}|\ge\Lambda|t'p_k|$ for consecutive members $k'<k$. Lemma 2.1 with $\omega=0$, $\lambda_0=\kappa=\tau$, $J=(0,Q_V)$, together with (F1), gives
$$\Pr(\text{no success for }V)\le\frac1{Q_V}\Big(1-\frac\tau2\Big)^{|A_V|}\Big(Q_V+\frac1{\min_{k\in A_V}|t'p_k|}\Big)\le\Big(1-\frac\tau2\Big)^{|A_V|}\Big(1+\frac1K\Big)$$
(for $A_V=\emptyset$ the bound is trivial).
There are at most $K$ words $V$, so the conditional probability of no success is at most $(1+1/K)^K(1-\tau/2)^{|A|}\le e(1-\tau/2)^{|A|}$. Now
$$\Big(1-\frac\tau2\Big)^{|A|}=\prod_{k\in W_u}w\big(y'_k(s_u)\big),$$
with $w=1-\tau/2$ on $[0,\frac12)$ and $w=1$ on $[\frac12,1)$. Lemma 2.1 with $\omega=1-\tau/2$, $\lambda_0=\frac12$, $\kappa=\tau/4$ (this needs $\Lambda\ge16/\tau$) and (F1) bound its expectation over $R(s_u)$ by $(1-\tau/8)^{|W_u|}(1+1/K)\le2(1-\tau/8)^{r_U}$. ∎

### 2.5 End of the proof of Proposition 2.2

Let $\Xi\subset\mathbb T^\Omega$ be a finite set such that every point of $\mathbb T^\Omega$ is within $\delta/2$ of a point of $\Xi$ in every coordinate, with $|\Xi|\le\lceil1/\delta\rceil^{2K}$. For each word $U$ of length $<D$ let $T_U\subset[-\Lambda,-1]\cup[1,\Lambda]$ be a finite set such that every $t$ with $1\le|t|\le\Lambda$ is within $\delta/(2K\Lambda^{4r_U})$ of $T_U$, with $|T_U|\le4K\Lambda^{4r_U+1}/\delta$.

If (2.2) fails for some $(\xi,t)$, let $U=V(\xi)$ and choose $\xi'\in\Xi$ and $t'\in T_U$ close to $\xi$ and $t$. By Lemma 2.3 the event of Lemma 2.4 occurs for $(U,\xi',t')$. There are at most $K$ words of length $<D$. By the choice of $m$, $(1-\tau/8)^{mr_U}\le e^{-(4\ln\Lambda+1)r_U}=\Lambda^{-4r_U}e^{-r_U}$. Hence
$$\Pr\big((2.2)\text{ fails}\big)\le\sum_U\lceil1/\delta\rceil^{2K}\cdot\frac{4K\Lambda^{4r_U+1}}{\delta}\cdot(2e)^m\Lambda^{-4r_U}e^{-r_U}\le K\lceil1/\delta\rceil^{2K}\frac{4K\Lambda}{\delta}(2e)^me^{-r},$$
using $r_U\ge r$. The factor in front of $e^{-r}$ does not depend on $r$, so choosing $r$ large makes this at most $\theta$. The numbers $\Omega$, $\mathcal U$ depend only on $\tau$ and $\Lambda$; $k_1$ and $Q_c$ depend also on $\theta$ and $k_0$.

*Closedness.* The set of $(R,\xi,t)$ with $\xi\in\mathbb T^\Omega\setminus\mathcal U$, $1\le|t|\le\Lambda$ and $\xi+tp_kR\notin\mathcal U$ for all $k\in[k_0,k_1]$ is closed, since $\mathcal U$ is open and there are finitely many $k$. As $(\xi,t)$ ranges over a compact set, its projection to the $R$-space, which is the failure set, is closed. The same argument with $(p_k)$ in place of $R$ shows that for fixed $R$ the set of $(p_k)\in\prod_kI_k$ for which (2.2) fails is closed. ∎

## 3. The random avoiding set

**Theorem 2.5.** For every $\eta\in(0,1)$ there is a random compact set $\mathbf E\subset[0,1]$ with $|\mathbf E|>1-\eta$ for every realisation, such that for every $a\in\mathcal L$, almost surely, $\mathbf E$ contains no affine copy of any tail of $a$.

*Construction.* Let $\tau_j=\eta2^{-j-4}$ for $j\ge1$, and let $\Lambda_j\ge\max(16/\tau_j,2^j)$ be an integer. For each $j\ge1$ and $l\in\{0,-1\}$ take $\Omega_j,\mathcal U_j$ from Proposition 2.2 with $\tau_j,\Lambda_j$ and $\theta_j=2^{-j}$, and a random vector $R^{(j,l)}$ given by it for $k_0=j+1$, with all $R^{(j,l)}$ independent. Write $I_k^{(j)}=[\Lambda_j^{-2k-1},\Lambda_j^{-2k}]$.

*Phases.* For $R=R^{(j,l)}$ and $\gamma\in\mathbb T^{\Omega_j}$ let $\Phi_R(\gamma)=|\{z\in[0,1]:zR+\gamma\in\mathcal U_j\}|$. By Fubini, $\int\Phi_R(\gamma)\,d\gamma=|\mathcal U_j|\le3\tau_j$. The boundary of $\mathcal U_j$ is contained in finitely many sets $\{\vartheta:\vartheta(c)=\beta\}$, and all coordinates of $R$ are positive, so for each $\gamma$ only finitely many $z\in[0,1]$ have $zR+\gamma\in\partial\mathcal U_j$. By dominated convergence $\Phi_R$ is continuous, so $\{\gamma:\Phi_R(\gamma)<4\tau_j\}$ is open, and it is nonempty because the average of $\Phi_R$ is at most $3\tau_j$. Let $\gamma^{(j,l)}$ be the first point of a fixed enumeration of $(\mathbb Q/\mathbb Z)^{\Omega_j}$ lying in it; it is a Borel function of $R$. Put
$$\Delta_{j,l}=\{z\in[0,1]:zR^{(j,l)}+\gamma^{(j,l)}\in\mathcal U_j\},\qquad\mathbf E=[0,1]\setminus\bigcup_{j\ge1,\ l\in\{0,-1\}}\Delta_{j,l}.$$
Each $\Delta_{j,l}$ is relatively open in $[0,1]$ with $|\Delta_{j,l}|<4\tau_j$, so $\mathbf E$ is compact and $|\mathbf E|>1-\sum_j8\tau_j=1-\eta/2$.

*Proof of Theorem 2.5.* Let $a\in\mathcal L$. Every tail of $a$ lies in $\mathcal L$, and $a$ has countably many tails, so it suffices to show that almost surely $\mathbf E$ contains no affine copy of $a$ itself. Choose $c\in(0,1)$ and $n_0$ with $a_{n+1}\ge ca_n$ for $n\ge n_0$.

If $0<u<\min_{n\le n_0}a_n$, then $a$ has a term in $(cu,u]$: the set $\{n:a_n>u\}$ is finite and contains $n_0$; for its largest element $n$ we have $n\ge n_0$ and $u\ge a_{n+1}\ge ca_n>cu$.

Let $j$ be so large that $1/\Lambda_j\le c$ and $\Lambda_j^{-2j-1}<\min_{n\le n_0}a_n$. For $l\in\{0,-1\}$ and $k\ge j+1$, apply this to $u=\Lambda_j^{-2k-l}$: some term $a_n$ lies in $(u/\Lambda_j,u]$, so $p:=\Lambda_j^{\,l}a_n\in I_k^{(j)}$. Fix such terms $p^{(j,l)}_k$; they depend only on $a$. By Proposition 2.2, (2.2) holds for $R^{(j,l)}$ and $(p^{(j,l)}_k)_k$ except with probability at most $2^{-j}$. By the Borel–Cantelli lemma, almost surely (2.2) holds for both values of $l$ and all large $j$.

On this event, suppose $x+sa\subset\mathbf E$ with $s\ne0$. Since $\mathbf E$ is closed, $x\in\mathbf E$. Take $j$ large with $1/\Lambda_j\le|s|\le\Lambda_j$. If $|s|\ge1$ put $l=0$, $t=s$; if $|s|<1$ put $l=-1$, $t=\Lambda_js$. Then $s=t\Lambda_j^{\,l}$ and $1\le|t|\le\Lambda_j$. Put $R=R^{(j,l)}$ and $\xi=xR+\gamma^{(j,l)}$. As $x\notin\Delta_{j,l}$, $\xi\notin\mathcal U_j$. By (2.2) there is $k$ with $\xi+tp_k^{(j,l)}R\in\mathcal U_j$. If $p^{(j,l)}_k=\Lambda_j^{\,l}a_n$, then $tp^{(j,l)}_k=sa_n$, and this says $(x+sa_n)R+\gamma^{(j,l)}\in\mathcal U_j$. Since $x+sa_n\in\mathbf E\subset[0,1]$, it follows that $x+sa_n\in\Delta_{j,l}$, contradicting $x+sa_n\in\mathbf E$. ∎

**Corollary 2.6.** Every $a\in\mathcal L$ is not universal: some compact set of positive measure contains no affine copy of $a$.

This is the theorem of Jiang and Xi (arXiv:2610.11449); Theorem 2.5 strengthens it to one law that serves every $a\in\mathcal L$ at once, almost surely.

**Corollary 2.7.** For every Borel probability measure $\mu$ on $\mathcal L$ (with the topology of $\mathbb R^{\mathbb N}$) and every $\eta>0$ there is a compact $E\subset[0,1]$ with $|E|>1-\eta$ that contains no affine copy of any tail of $a$, for $\mu$-almost every $a$.

*Proof.* Let $(X,P)$ be the product probability space carrying all $R^{(j,l)}$. The relation $z\in\mathbf E(\omega)$ is Borel in $(\omega,z)$, because $\gamma^{(j,l)}$ is Borel in $R^{(j,l)}$ and $\mathcal U_j$ is open. Hence the set of $(\omega,a,x,s,n_0)$ with $s\ne0$ and $x+sa_n\in\mathbf E(\omega)$ for all $n\ge n_0$ is Borel, and its projection $W\subset X\times\mathcal L$ is analytic, hence measurable for the completion of $P\otimes\mu$. By Theorem 2.5 every section $W^a=\{\omega:(\omega,a)\in W\}$ is $P$-null, so by Fubini, for $P$-almost every $\omega$ the section $\{a:(\omega,a)\in W\}$ is $\mu$-null. Any such $\omega$ gives the required set. ∎
