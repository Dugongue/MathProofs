# Rigidity of forward rules on free-group Bernoulli shifts for every non-dictatorial rule; Shannon capacity as entropy

## Headline

**Weak-closure rigidity for forward rules.** Let $F:A^d\to A$ be a finite-alphabet rule. If no sub-alphabet $B$ with $|B|\ge2$, $F(B^d)=B$ carries a nonconstant function $v$ with $v(F(b))$ depending on a single coordinate $b_i$, then every weak limit of factor-of-IID processes on the free group $F_d$ that obeys $z(h)=F(z(s_1h),\dots,z(s_dh))$ is a constant configuration. Consequently every measurable labelling of any Bernoulli shift of $F_d$ violates such a rule with probability bounded below, uniformly, unless it is close to a constant fixed state. For a permutation dictator $F(b)=\sigma(b_i)$ on some sub-alphabet the conclusion fails. On the binary alphabet the two cases meet: rigidity holds exactly for the rules other than $b_i$ and $\neg b_i$.

This strictly contains the current #20 theorem, the free-group forward-rule theorem in FrontierTheoremsThirdRound, and turns its NOR-specific error gap into a gap for every non-dictatorial rule. Examples are NAND, XOR, majority-type rules and measurable Sprague–Grundy (mex) labellings. The proof is the sofic first-moment entropy argument, run in the weak closure. Honest ranking: about **#17–#22**, level with or just above the theorem it generalises. The new content is a robust generalisation with an exact Boolean classification, not a new phenomenon of top-10 scope. On the Shannon-capacity questions (A) and (B), the transcendence question and the computability question remain open. What is proved is a clean dictionary: a capacity is the exponential of a $\mathbb Z^2$ SFT entropy if and only if it is a computable real, and capacities are not 1-dimensional SFT entropies in general.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Weak-closure rigidity: if $F$ is dictatorial on no sub-alphabet, every measure in the weak closure of factor-of-IID processes supported on $X_F$ is a point mass at a constant fixed configuration | PROVED |
| 2 | Robust rigidity: under the hypothesis of 1, for every $\varepsilon>0$ there is $\delta>0$ such that every measurable labelling on any Bernoulli shift of $F_d$ with violation probability $\le\delta$ has root law $\varepsilon$-close to a constant fixed state. In particular there is a uniform error gap when $F$ has no constant fixed point (NOR, NAND, mex/Grundy, ...) | PROVED |
| 3 | Converse: if $F$ restricted to some $B^d$ ($|B|\ge2$) is $\sigma(b_i)$ with $\sigma$ a permutation of $B$, or more generally if $X_F$ contains a nonconstant sliding-block image of such a system, then there are factor-of-IID labellings with violation $\to0$ and root law uniform on $B$. The weak closure then contains nonconstant exact solutions | PROVED |
| 4 | Boolean dichotomy: for $A=\{0,1\}$ and any $d\ge1$, weak-closure (and robust) rigidity holds if and only if $F\notin\{b_i,\neg b_i\}$ | PROVED |
| 5 | Capacity–entropy dictionary. (a) $\log\Theta(G)$ is left-c.e. uniformly in $G$. (b) $\Theta(G)=e^{h(X)}$ for some $\mathbb Z^d$ SFT $X$ ($d\ge2$) if and only if $\Theta(G)$ is a computable real. Uniformly: $\Theta$ is a computable function of $G$ if and only if some algorithm maps $G$ to a $\mathbb Z^2$ SFT of entropy $\log\Theta(G)$. (c) Some capacities (13/2, and $n-\sqrt2$ for large $n$) are not exponentials of entropies of any 1-dimensional SFT or sofic shift | PROVED |
| 6 | Asymptotic density: every interval of length $1/\lfloor (y-8)/63\rfloor$ inside $[y,\infty)$, $y\ge134$, contains a Shannon capacity. By contrast the capacities of the perfect-substitution class are discrete | PROVED (from repository notes) |
| 7 | Exact classification of weak-closure rigidity for $\lvert A\rvert\ge3$. Realisation of left-c.e. reals or of a transcendental number as a capacity. Decidability of $\Theta(G)<r$ | OPEN |

---

## Conventions and inputs

$\Gamma=F_d=\langle s_1,\dots,s_d\rangle$, $d\ge1$. A Bernoulli shift is $(\Omega^\Gamma,m^\Gamma)$ for a standard probability space $(\Omega,m)$, with the action $(g\cdot\omega)(h)=\omega(hg)$. This is a left action: $h\cdot(g\cdot\omega)=(hg)\cdot\omega$. For a finite alphabet $A$ we let $\Gamma$ act on $A^\Gamma$ by $(g\cdot z)(h)=z(hg)$. A measurable $Z:\Omega^\Gamma\to A$ gives the equivariant map $\omega\mapsto(Z(h\cdot\omega))_{h\in\Gamma}$. Its image law is a **factor-of-IID (FIID) process**. Let $\mathfrak F_A$ be the closure of the set of FIID laws in the weak topology on invariant probability measures on $A^\Gamma$. All base spaces are allowed.

For $F:A^d\to A$ put

$$
X_F=\{z\in A^\Gamma:\ z(h)=F(z(s_1h),\dots,z(s_dh))\ \text{for all }h\}.
$$

$X_F$ is closed and invariant. A measurable $Z$ satisfies $Z(\omega)=F(Z(s_1\cdot\omega),\dots,Z(s_d\cdot\omega))$ a.s. exactly when its law lies in $X_F$. The **violation probability** of $Z$ is $\delta(Z)=\Pr[Z(\omega)\ne F(Z(s_1\cdot\omega),\dots,Z(s_d\cdot\omega))]$. A **constant fixed state** is $a\in A$ with $F(a,\dots,a)=a$.

**Definition (dictatorial sub-alphabet).** $F$ is *dictatorial on* $B\subseteq A$ if $|B|\ge2$, $F(B^d)=B$, and there are a nonconstant $v:B\to\mathbb R$, an index $i$ and $v':B\to\mathbb R$ with $v(F(b))=v'(b_i)$ for all $b\in B^d$. Equivalently, some nontrivial partition of $B$ has the class of $F(b)$ determined by $b_i$ alone. It is a *permutation dictator on* $B$ if $|B|\ge2$, $F(B^d)\subseteq B$ and $F(b)=\sigma(b_i)$ on $B^d$ for a permutation $\sigma$ of $B$. A permutation dictator is dictatorial (take $v$ injective). Both conditions are finite checks.

**Inputs from the repository note FrontierTheoremsThirdRound (FreeGroupForwardRules.md).**

* **(S) Star inequality**, the note's inequality (2). For every finite-valued FIID label $Y$ on a Bernoulli shift of $F_d$, with $Y_g(\omega)=Y(g\cdot\omega)$, root law $\rho$ and star law $\nu$ of $(Y_e,Y_{s_1},\dots,Y_{s_d})$, we have $H(\nu)\ge d\,H(\rho)$. The proof there is a first-moment count on $d$ uniformly random permutations, the random sofic approximation. We checked it and use it as stated.
* **(N) Noise positivity**, from the note's formula (4). Fix $t\in[0,1]$. Couple $\omega,\omega'$ by keeping each coordinate with probability $t$ independently and refreshing it otherwise. Then $\operatorname{Cov}(g(\omega),g(\omega'))\ge0$ for every $g\in L^2$. The coupled pair $(\omega,\omega')$ is itself a Bernoulli shift of $F_d$ over the base $(\Omega\times\Omega\times\{0,1\})$, so a pair of factors of it is again FIID.

We checked the note's conventions. With $Y_g(\omega)=Y(g\cdot\omega)$ the rule at $h$ reads $Z_h=F(Z_{s_1h},\dots,Z_{s_dh})$. The block $V_k(\omega)=(Z_w(\omega))_{|w|\le k}$ over positive words satisfies $V_k(s_i\cdot\omega)=(Z_{ws_i}(\omega))_w$, and the note's depth-independence argument is consistent with this. We found no error in the steps we use.

---

## 1. Weak-closure rigidity

**Theorem 1.** Suppose $F$ is dictatorial on no sub-alphabet of $A$. Then every $\mu\in\mathfrak F_A$ with $\mu(X_F)=1$ equals $\delta_{a^\Gamma}$ for a constant fixed state $a$.

We prove a slightly stronger statement, which also yields Theorem 2.

**Theorem 1′.** Let $Z_k$ be measurable $A$-valued labellings on Bernoulli shifts of $F_d$, with laws $\mu_k\to\mu$ weakly and $\delta(Z_k)\to0$. If the root law $\rho$ of $\mu$ is not a point mass, then $F$ is dictatorial on $A_0=\operatorname{supp}\rho$. Indeed there are a nonconstant $v$ on $A_0$ and an index $i$ with $v(F(b))=v'(b_i)$ on $A_0^d$.

Theorem 1 follows. If $\mu\in\mathfrak F_A$ and $\mu(X_F)=1$, choose FIID laws $\mu_k\to\mu$. The violation event at the root is a clopen cylinder $C$, so $\delta(Z_k)=\mu_k(C)\to\mu(C)=0$. If $\rho$ is not a point mass, Theorem 1′ contradicts the hypothesis. So $\rho=\delta_a$, invariance gives $\mu=\delta_{a^\Gamma}$, and $\mu(X_F)=1$ forces $F(a,\dots,a)=a$.

**Proof of Theorem 1′.**

*Step 0: the limit lies on $X_F$.* For each $g$ the violation event at $g$ is a clopen cylinder of $\mu_k$-measure $\delta(Z_k)$, by invariance. In the limit it has $\mu$-measure $0$, so $\mu(X_F)=1$. Below, $z$ denotes a $\mu$-random configuration, $\rho$ its root law and $A_0=\operatorname{supp}\rho$, with $|A_0|\ge2$.

*Step 1: independence at every depth under $\mu$.* Fix $k$ and the block $V_k(z)=(z(w))_{w\in P_{\le k}}$ over positive words of length at most $k$. Then $V_k(z)$ is a function of the $d$ child blocks $V_k(s_i\cdot z)=(z(ws_i))_w$. Indeed $z(e)=F(z(s_1),\dots,z(s_d))$, where $z(s_i)$ is the $e$-component of the $i$-th child block. Also every nonempty $w=us_j$ with $|u|\le k-1$ is the $u$-component of the $j$-th child block. This holds $\mu$-a.s. by Step 0.

The star law of the block process under $\mu_k$ satisfies (S), because the block process of $Z_k$ is a finite-valued FIID label. The star laws converge to the star law under $\mu$, and entropy is continuous on a fixed finite alphabet, so (S) holds under $\mu$. Determinism gives $H(\text{star})=H(\text{children})\le\sum_iH(\text{child}_i)=dH(\text{root block})$. Hence there is equality, and the child blocks are independent.

As in the note, induction on $k$ shows that $\{z(w):|w|=k\}$ are jointly independent with law $\rho$. To see this, group the words by their last letter: the $j$-th group consists of components of the $j$-th child block, and its law equals the law at length $k-1$ by invariance. In particular $(z(s_1),\dots,z(s_d))\sim\rho^{\otimes d}$, whose support is $A_0^d$. Since $z(e)=F(\cdot)$ of these, $F(A_0^d)=A_0$.

*Step 2: a limiting noise coupling with top correlation $1/2$.* Pass to a subsequence with root laws $\rho_k\to\rho$, so that $\rho_k(a)\ge c>0$ on $A_0$ for large $k$. Let $W_k$ be the functions $h:A\to\mathbb R$ vanishing off $A_0$ with $\mathbb E_{\rho_k}h=0$. For the noise coupling at parameter $t$, put

$$
R_k(t)=\max_{0\ne h\in W_k}\frac{\operatorname{Cov}(h(Z_k(\omega)),h(Z_k(\omega')))}{\operatorname{Var}_{\rho_k}h}.
$$

The pair law of $(Z_k(\omega),Z_k(\omega'))$ is continuous in $t$. To see this, approximate $Z_k$ in probability by a cylinder function: its pair law is polynomial in $t$, with error uniform in $t$. Hence $R_k$ is continuous. Also $R_k(0)=0$ (independent copies) and $R_k(1)=1$ (identical copies). Choose $t_k$ with $R_k(t_k)=\tfrac12$.

Let $\nu_k$ be the law of the pair process $(Z_k(h\cdot\omega),Z_k(h\cdot\omega'))_h$ on $(A\times A)^\Gamma$ at $t=t_k$. Each $\nu_k$ is an invariant, exchangeable FIID law (input (N)). Pass to a further subsequence with $\nu_k\to\nu$. Then $\nu$ is invariant and exchangeable, and both marginals equal $\mu$. Write $(z,z')$ for a $\nu$-random pair and define $T$ on $L^2(\rho)$ by $\langle h,Tf\rangle_\rho=\mathbb E_\nu[h(z(e))f(z'(e))]$. Exchangeability makes $T$ self-adjoint, $T1=1$, and $T$ preserves the centred subspace $L^2_0(\rho)$.

* $T\ge0$ on $L^2_0(\rho)$, because each $\nu_k$ has nonnegative covariances by (N) and covariances pass to the limit.
* The top eigenvalue $r$ of $T$ on $L^2_0(\rho)$ equals $\tfrac12$. For centred $h$ on $A_0$ let $h_k\in W_k$ be its recentring with respect to $\rho_k$. Covariances and variances of $h_k$ converge to those of $h$, so every Rayleigh quotient of $T$ is at most $\tfrac12$. Maximisers $h_k^\ast$ of $R_k(t_k)$, normalised by $\operatorname{Var}_{\rho_k}=1$, are bounded on $A_0$. A limit point $h^\ast$ is centred, has variance $1$ and has quotient $\tfrac12$.

Let $E\subset L^2_0(\rho)$ be the eigenspace of $r=\tfrac12$. All other eigenvalues on $L^2_0(\rho)$ lie in $[0,\tfrac12)$.

*Step 3: child pairs are independent.* Under $\nu$ both coordinates lie in $X_F$ a.s., so the root pair $(z(e),z'(e))$ is a function of the child pairs $(z(s_i),z'(s_i))$. The pair process under $\nu_k$ is a finite-valued FIID label, so (S) holds for it and, as in Step 1, for $\nu$. By invariance each child pair has the root-pair law, and the equality case gives mutual independence of the $d$ child pairs.

*Step 4: additivity.* Let $h\in E$ and $H(b)=h(F(b))$ on $A_0^d$. Under $\rho^{\otimes d}$, $H$ is centred with $\|H\|=\|h\|$. By Step 3,

$$
\langle H,T^{\otimes d}H\rangle=\mathbb E_\nu[h(z(e))h(z'(e))]=r\|h\|^2 .
$$

Take an orthonormal eigenbasis of $T$ on $L^2(\rho)$: the constant $1$ with eigenvalue $1$ and the rest with eigenvalues in $[0,r]$. Product vectors with exactly one nonconstant factor have eigenvalue at most $r$. Those with at least two have eigenvalue at most $r^2<r$. Hence $r$ is the top eigenvalue of $T^{\otimes d}$ on the centred subspace, its eigenspace is $\bigoplus_i 1\otimes\cdots\otimes E\otimes\cdots\otimes1$, and equality forces

$$
h(F(b))=\sum_{i=1}^d (L_ih)(b_i)\qquad\text{for all }b\in A_0^d,\qquad L_ih\in E. \tag{1.1}
$$

The identity holds $\rho^{\otimes d}$-a.e., hence everywhere on $A_0^d$. The one-coordinate centred decomposition is unique, so each $L_i:E\to E$ is linear. Independence gives $\|h\|^2=\sum_i\|L_ih\|^2$.

*Step 5: finite supports force a dictator.* Fix $0\ne h\in E$. For a positive word $w=s_{i_1}\cdots s_{i_k}$ put $L_w=L_{i_k}\circ\cdots\circ L_{i_1}$. Apply (1.1) at every vertex: $z(x)=F(z(s_1x),\dots,z(s_dx))$, and the children of $x$ take values in $A_0^d$ a.s. This gives

$$
h(z(e))=\sum_{|w|=k}(L_wh)(z(w))\qquad\mu\text{-a.s.}
$$

By Step 1 the summands are independent and centred. The support of $h(z(e))$ is $h(A_0)$. For independent finitely supported real variables the support of the sum is the sumset, and $|X+Y|\ge|X|+|Y|-1$. Every nonzero centred summand has at least two support points. Hence at most $m=|A_0|-1$ of the $L_wh$ are nonzero at each depth.

Call $w$ *alive* if $L_wh\ne0$. A nonzero $v\in E$ is nonconstant, so $v\circ F$ is nonconstant on $A_0^d$ because $F$ maps $A_0^d$ onto $A_0$. By (1.1) some $L_jv\ne0$, so every alive node has an alive child. Children of distinct nodes are distinct words, so the number of alive nodes per depth is nondecreasing. It is also bounded by $m$, hence eventually constant. Beyond that depth every alive node $w$ has exactly one alive child $s_iw$. The children of $w$ in the expansion are the words $s_jw$, because the rule at $x$ refers to $s_jx$. For $v=L_wh$ this gives

$$
v(F(b))=(L_iv)(b_i)\qquad (b\in A_0^d),
$$

with $v$ nonconstant. This is a dictatorial structure on $A_0$, where $F(A_0^d)=A_0$ by Step 1. $\square$

**Remark (relation to the exact theorem).** For an exact solution $Z$ on a Bernoulli shift, apply Theorem 1′ to the constant sequence $Z_k=Z$. This produces the alive path $v_j(z(x_j))=v_{j+1}(z(x_{j+1}))$ with $\|v_j\|=\|v_{j+1}\|\ne0$ along words $x_j$ of unbounded length. That contradicts Bernoulli mixing, which recovers the forward-rule theorem of the repository note for **all** $F$. In the weak closure mixing is unavailable, and Theorem 3 shows the dictator obstruction is then real.

## 2. Robust rigidity and uniform error gaps

**Theorem 2.** Suppose $F$ is dictatorial on no sub-alphabet. For every $\varepsilon>0$ there is $\delta=\delta(F,d,\varepsilon)>0$ with the following property. If $Z$ is a measurable $A$-valued labelling of any Bernoulli shift of $F_d$ with $\delta(Z)\le\delta$, then the root law of $Z$ is within total variation $\varepsilon$ of $\delta_a$ for some constant fixed state $a$. If $F$ has no constant fixed state, then $\delta(Z)\ge\delta_F>0$ for every measurable $Z$.

*Proof.* Otherwise take $Z_k$ with $\delta(Z_k)\to0$ and root laws at distance at least $\varepsilon$ from every $\delta_a$ with $a$ fixed. By compactness pass to $\mu_k\to\mu$. If $\rho$ is not a point mass, Theorem 1′ gives a dictatorial sub-alphabet, which is excluded. If $\rho=\delta_a$, then $a$ is a fixed state as in Theorem 1 and $\rho_k\to\delta_a$, a contradiction. Without fixed states the first case is the only one, and it is excluded. $\square$

**Corollaries (all $d\ge2$).**

* *NOR (kernels).* On $\{0,1\}$, a nonconstant $v$ is injective, and NOR depends on every coordinate. Hence NOR is not dictatorial and has no fixed state, which gives a uniform gap. This is the qualitative form of the note's NOR gap and of the negative answer to Wang's Question 5.2 (arXiv 2509.01948). The same holds for **NAND**, and for every Boolean rule with $F(0^d)=1$, $F(1^d)=0$ other than $\neg b_i$ (Theorem 4).
* *Sprague–Grundy labellings.* Let $A=\{0,\dots,d\}$ and $F=\operatorname{mex}$. Every $B$ with $F(B^d)=B$ is all of $A$. Constant tuples force $0,1\in B$, then $(0,1,\dots)$ forces $2$, and so on. Suppose $v(\operatorname{mex}b)=v'(b_i)$. With $b_i=0$ the other $d-1$ coordinates realise every mex in $\{1,\dots,d\}$, so $v$ is constant there. With $b_i=1$ they realise mex $0$ (all others $1$) and mex $2$ (some other coordinate $0$, none equal to $2$), so $v(0)=v(2)$. Hence $v$ is constant, and mex is non-dictatorial. Since $\operatorname{mex}(a,\dots,a)\ne a$ for all $a$, **every measurable Grundy labelling of the positive-generator Schreier digraph of a Bernoulli shift of $F_d$ fails at the root with probability at least $\delta_d>0$.**
* *Rules with fixed states* (AND, OR, XOR, threshold rules). Approximate solutions are close to a constant fixed state. For example, approximate XOR solutions are close to $0$ when $d$ is even.

## 3. The dictator obstruction is real

**Theorem 3.** Suppose $F$ is a permutation dictator on $B$: $F(b)=\sigma(b_i)$ on $B^d$, with $F(B^d)\subseteq B$. On the Bernoulli shift with base $[0,1]$, for every $p\in(0,1)$ there is an FIID labelling $Z_p$ with $\delta(Z_p)\le p$ and root law uniform on $B$. Any weak limit of their laws as $p\to0$ is a nonconstant measure in $\mathfrak F_A$ supported on $X_F$. The same conclusions hold whenever $X_F$ contains a nonconstant image, under an equivariant finite-window block map, of such a system.

*Proof.* Identify $B$ with $\{0,\dots,|B|-1\}$. Use the line $j\mapsto\omega(s_i^j)$. Note $(s_i\cdot\omega)(s_i^j)=\omega(s_i^{j+1})$. Let $M(\omega)=\{j\in\mathbb Z:\omega(s_i^j)<p\}$ and $m(\omega)=\max(M(\omega)\cap(-\infty,0])$, which is finite a.s. Put $D=-m\ge0$, $\beta=\lfloor|B|\,\omega(s_i^{m})/p\rfloor\in B$ and

$$
Z_p(\omega)=\sigma^{-D(\omega)}(\beta(\omega)).
$$

For $\omega'=s_i\cdot\omega$ we have $M(\omega')=M(\omega)-1$. If $1\notin M(\omega)$, then $m(\omega')=m(\omega)-1$, $D(\omega')=D(\omega)+1$ and $\beta(\omega')=\beta(\omega)$. Then $\sigma(Z_p(s_i\cdot\omega))=Z_p(\omega)$. All values lie in $B$, where $F=\sigma\circ\pi_i$, so the rule holds except on $\{\omega(s_i)<p\}$, of probability $p$. Given the marker positions, $\beta$ is uniform and independent of $D$, so $Z_p(e)$ is uniform on $B$. A weak limit lies on $X_F$, because the violation cylinders have measure at most $p\to0$, and its root law is uniform on $B$.

For a block image $\Phi$ with window $W$ from a permutation-dictator rule $G$ to $F$: compose. The violation probability is at most $|W|$ times that of the $G$-solution, and nonconstancy of the image is a cylinder condition that survives the limit. $\square$

*Example in the gap between Theorems 1 and 3.* Take $A=\{0,1,2\}$, $d=2$, $F(b_1,b_2)=0$ if $b_2\ne0$, $F(b_1,0)=2$ if $b_1=0$ and $1$ otherwise. This is not a permutation dictator on any sub-alphabet, but the quotient $[z\ne0]$ obeys $y(h)=\neg y(s_2h)$. The block map $z(h)=0$ if $y(h)=0$, else $2$ if $y(s_1h)=0$, else $1$, sends exact solutions of $y(h)=\neg y(s_2h)$ into $X_F$. So Theorem 3 applies and rigidity fails. By contrast, $F((x_1,y_1),(x_2,y_2))=(x_1,\mathrm{NOR}(y_1,y_2))$ is dictatorial via $x$, yet robustly rigid with a uniform gap, because its $y$-coordinate obeys NOR. Thus "dictatorial on no sub-alphabet" is sufficient but not necessary when $|A|\ge4$.

## 4. The Boolean dichotomy

**Theorem 4.** Let $A=\{0,1\}$ and $d\ge1$. The following are equivalent:
(i) $\mathfrak F_A\cap\mathcal P(X_F)$ consists of point masses at constant fixed configurations;
(ii) robust rigidity (the conclusion of Theorem 2) holds;
(iii) $F\notin\{b\mapsto b_i,\ b\mapsto1-b_i: 1\le i\le d\}$.

*Proof.* The only sub-alphabet with at least two letters is $\{0,1\}$. A nonconstant $v$ on it is injective, so $F$ is dictatorial on it exactly when $F(b)=\varphi(b_i)$ with $\varphi$ onto $\{0,1\}$, that is, $\varphi$ a permutation. Hence (iii) is equivalent to non-dictatorial, which is equivalent to not being a permutation dictator. Theorems 1 and 2 give (iii)⇒(i),(ii). Theorem 3 gives the failure of both (i) and (ii) when (iii) fails. Its root law is uniform on $\{0,1\}$, hence far from point masses. $\square$

---

## 5. Shannon capacity against SFT entropy (targets A and B)

For a finite graph $G$ let $\Theta(G)=\sup_n\alpha(G^{\boxtimes n})^{1/n}$, and let $\mathrm{Cap}$ be the set of all capacities. Recall Lind's theorem (D. Lind, *The entropies of topological Markov shifts and a related class of algebraic integers*, ETDS 1984): entropies of 1-dimensional SFTs, and hence of sofic shifts, are logarithms of weak Perron numbers, in particular of algebraic integers. Recall also the Hochman–Meyerovitch theorem (M. Hochman, T. Meyerovitch, *A characterization of the entropies of multidimensional shifts of finite type*, Ann. of Math. 171 (2010)): for $d\ge2$ the entropies of $\mathbb Z^d$ SFTs are exactly the nonnegative right-c.e. reals, effectively, from a right-c.e. presentation to an SFT.

**Proposition 5.**
(a) $\log\Theta(G)$ is a left-c.e. real, uniformly in $G$. The set $\{(G,r):\Theta(G)>r\}$, $r\in\mathbb Q$, is computably enumerable.
(b) For a finite graph $G$ and $d\ge2$: $\Theta(G)=e^{h(X)}$ for some $\mathbb Z^d$ SFT $X$ if and only if $\Theta(G)$ is a computable real. Moreover, $G\mapsto\Theta(G)$ is a computable function if and only if there is an algorithm sending $G$ to a $\mathbb Z^2$ SFT $X_G$ with $h(X_G)=\log\Theta(G)$.
(c) $\mathrm{Cap}\not\subseteq\{e^{h(X)}:X\text{ a 1-dimensional SFT or sofic shift}\}$. Examples are $13/2$, and $n-\sqrt2$ for all large $n$, which is an algebraic integer that is not weak Perron.

*Proof.* (a) $\alpha(G^{\boxtimes n})$ is computable, and $\Theta=\sup_n\alpha(G^{\boxtimes n})^{1/n}$ is a supremum of a computable sequence of algebraic numbers. Rational lower approximations to their logarithms are computable, uniformly. Then $\Theta(G)>r$ if and only if some $n$ has $\alpha(G^{\boxtimes n})>r^n$.

(b) $\Theta\ge1$, so $\log\Theta\ge0$. By Hochman–Meyerovitch, $\log\Theta(G)$ is a $\mathbb Z^d$ SFT entropy if and only if it is right-c.e. Together with (a) this means left- and right-c.e., that is, computable. For the uniform version: if $\Theta$ is computable as a function, its right-c.e. presentations are uniform, and the effective Hochman–Meyerovitch construction gives $X_G$. Conversely, the entropy of a $\mathbb Z^2$ SFT is right-c.e. uniformly in its forbidden patterns (Hochman–Meyerovitch, upper approximation by patterns extendable to locally admissible patterns on larger boxes). An algorithm $G\mapsto X_G$ therefore makes $\log\Theta$ uniformly right-c.e., and with (a), uniformly computable.

(c) $13/2$ is a capacity (Petersen graph plus its complement, repository note ShannonTensorBudgets, Arith.md) and is not an algebraic integer. By the realisation theorem in the repository note CapacityArithmetic (Algebraic.md, Theorem 1) with $\xi=-\sqrt2$, $n-\sqrt2$ is a capacity for all large $n$. Its conjugate $n+\sqrt2$ is larger. Hence for every $k$, $(n-\sqrt2)^k$ has the larger conjugate $(n+\sqrt2)^k$, so $n-\sqrt2$ is not weak Perron. Lind's theorem then excludes both values. $\square$

So, unlike the 1-dimensional world, capacities are not entropies of 1-dimensional systems. Whether they are all entropies of 2-dimensional SFTs is **exactly** the question of whether every capacity is a computable real. A transcendental capacity that is a $\mathbb Z^2$ entropy is not excluded. A capacity outside the Hochman–Meyerovitch class would have to be a non-computable left-c.e. real.

**Proposition 6.** Let $y\ge134$ and $K=\lfloor(y-8)/63\rfloor$. Every interval of length $1/K$ contained in $[y,\infty)$ contains a Shannon capacity. The capacities of the class $\mathcal C$ generated by the 63-vertex symplectic pair under strong products and perfect-graph substitutions meet every bounded interval in a finite set.

*Proof.* Integers are capacities (edgeless graphs). By the repository note CapacityArithmetic (Crossings.md, Theorem 1), every reduced rational with denominator $k\ge2$ and value at least $63k+8$ is a capacity. In $[y,\infty)$ every reduced rational with denominator $k\le K$ satisfies $r\ge y\ge63K+8\ge63k+8$. Consecutive Farey fractions of order $K$ differ by at most $1/K$. The second statement is Theorem 2 of the repository note CapacityArithmetic (Closure.md). $\square$

Lind's set and the Hochman–Meyerovitch set are dense in $[1,\infty)$. $\mathrm{Cap}$ is asymptotically dense, but every capacity computed exactly so far lies in a discrete set.

---

## What is new relative to the sources

1. Theorem 1 (weak-closure rigidity). The closest is the exact Bernoulli-shift theorem of the repository note FreeGroupForwardRules, which needs exact solutions and Bernoulli mixing. New: weak limits and approximate solutions, the dictator criterion replacing mixing, and the alive-tree argument. Related background: Backhausz–Szegedy–Virág (correlation decay for FIID on trees), Backhausz–Gerencsér–Harangi (entropy inequalities for FIID), and the classification of local problems on trees by Brandt, Chang, Grebík, Grunau, Rozhoň and Vidnyánszky (arXiv 2106.02066). None of these, to our knowledge, treats forward rules in the weak closure. Literature check is preliminary.
2. Theorem 2. The closest is the note's uniform NOR gap, which is quantitative but NOR-only. New: a qualitative gap for every non-dictatorial rule, including the Grundy/mex corollary.
3. Theorem 3. Closest: the standard marker constructions for approximately invariant FIID labellings. New only as the matching obstruction.
4. Theorem 4. No Boolean classification of this kind is known to us.
5. Proposition 5. A direct combination of Lind and Hochman–Meyerovitch with elementary facts and the repository realisation theorems. The equivalence in (b) is a reformulation, recorded because it names the precise symbolic-dynamics meaning of the computability question for $\Theta$.
6. Proposition 6. An immediate consequence of the repository notes Crossings and Closure, recorded for the contrast with Lind and Hochman–Meyerovitch.

## Enumeration-only data

`classify.cpp` (beside this report, C++, under one second) enumerates all rules for $(|A|,d)=(2,2),(2,3),(3,2)$:

| $\lvert A\rvert$, $d$ | rules | non-dictatorial (Thm 1 applies) | of these without fixed state (uniform gap) | permutation dictator (Thm 3 applies) | neither |
|---|---|---|---|---|---|
| 2, 2 | 16 | 12 | 2 | 4 | 0 |
| 2, 3 | 256 | 250 | 61 | 6 | 0 |
| 3, 2 | 19683 | 16071 | 4556 | 2820 | 792 (300 without fixed state) |

The binary rows agree with Theorem 4. The gap rule of §3 is among the 792.

## Open questions

1. **Classification for $|A|\ge3$.** Is weak-closure rigidity for $F$ equivalent to the following: $X_F$ contains no nonconstant image, under a finite-window equivariant block map, of a permutation-dictator system along some cyclic subgroup $\langle w\rangle$, $w$ a positive word? Theorem 1′ produces an alive path with $v_j(F(b))=v_{j+1}(b_{i_j})$. The missing step is to lift this quotient path to a full near-solution.
2. **Quantitative gaps.** Give explicit $\delta_F$ in Theorem 2, for example for mex, comparable to the note's explicit NOR bound.
3. **(A) Lind / Hochman–Meyerovitch for capacities.** Does $\mathrm{Cap}$ have an accumulation point? Is it dense in some interval? Is every left-c.e. real $\ge R$ a capacity, for some $R$? Is every Perron number $\ge 2$ a capacity? By Proposition 5(b), a positive answer to the left-c.e. question would give non-computable capacities, hence capacities that are not $\mathbb Z^2$ SFT entropies. No capacity is known to be transcendental.
4. **(B) Decidability.** $\Theta(G)>r$ is $\Sigma^0_1$. Is $\Theta(G)<r$ also c.e.? This is equivalent to uniform computability of $\Theta$, and by Proposition 5(b) to an effective map from $G$ to a $\mathbb Z^2$ SFT with entropy $\log\Theta(G)$.

## Credits

D. Lind (entropies of SFTs, 1984). M. Hochman and T. Meyerovitch (entropies of multidimensional SFTs, Annals 2010). Wang (Borel kernels, arXiv 2509.01948, Question 5.2). Backhausz–Szegedy, Backhausz–Gerencsér–Harangi and Backhausz–Szegedy–Virág (factors of IID on trees). Brandt–Chang–Grebík–Grunau–Rozhoň–Vidnyánszky (local problems on trees). L. Bowen (sofic entropy and random sofic approximations, the source of the first-moment method used in (S)). Repository notes: FrontierTheoremsThirdRound (forward-rule theorem, star inequality, noise formula), CapacityArithmetic (algebraic realisation, Crossings, Closure), ShannonTensorBudgets (capacity $13/2$). Alon (unions and the diagonal code). Mergen (the 63-vertex symplectic pair). Lovász (theta function).
