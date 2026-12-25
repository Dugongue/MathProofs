# The configuration lemma: digits, masks and one phase test

This file contains the finite lemma behind all results of the package. Part (A) of Lemma 1.3 is the affine configuration lemma of the preprint *The two-summand case of the Erdős similarity conjecture with independent dilations* (Hexagon 2612.05234), cited below as [H]; we reprove it because [H] is not refereed. Part (B) is new: it allows a row-dependent curvature correction, at the price of the nested-window hypothesis on the scales. The mechanism (masks that give labels, labels that select frequencies built from reciprocal column offsets, and one random phase test) is that of [H].

## 0. Conventions

$|\cdot|$ is Lebesgue measure and $\|t\|$ the distance from $t\in\mathbb R$ to the nearest integer. For $u>0$ the *depth* is $\lambda(u)=\log(1/u)$, and $\lambda(U)=\{\lambda(u):u\in U\}$ for $U\subset(0,\infty)$; $U$ accumulates at $0$ exactly when $\lambda(U)$ is unbounded above.

**Definition (nested windows).** Let $U,V\subset(0,\infty)$ accumulate at $0$. We say that $W(U,V)$ holds if for every $K\in\mathbb N$ and every $g>0$ there are
$$c_1<c_2<\dots<c_K\ \text{in}\ \lambda(V)\quad\text{and}\quad r_1<r_2<\dots<r_K\ \text{in}\ \lambda(U)$$
with all consecutive gaps $c_{i+1}-c_i\ge g$, $r_{i+1}-r_i\ge g$, and
$$r_1\ge(c_K-c_1)+g,\qquad r_K\le c_1-g. \tag{NW}$$
In words: $K$ column depths from $V$ sit in a window whose width is smaller than every one of $K$ row depths from $U$, and all row depths are shallower than every column depth.

## 1. Two digit lemmas

**Lemma 1.1 (digit lemma with variable multipliers; [H, Lemma 7.3]).** Let $L\ge1$ be real, let $C>L$ and $k\ge1$ be integers and $0<q<1$. Let $d_1>d_2>\dots>d_k>0$ with $d_{j+1}\le qd_j$, and for $b\in\{0,\dots,C-1\}^k$ put $F(b)=\sum_{\ell=1}^kb_\ell/(Cd_\ell)$. If $1\le|t_j|\le L$ and $\theta_j\in\mathbb R$ for $1\le j\le k$, then for every $A\in\mathbb R$ there is $b$ with
$$\|t_jd_j(A+F(b))-\theta_j\|\le\frac L{2C}+\frac{Lq}{1-q}\qquad(1\le j\le k).$$

*Proof.* Fix $j$, put $\alpha=|t_j|/C\in[1/C,1)$ and $M=\lceil1/\alpha\rceil$, so $2\le M\le C$. The points $0,\alpha,\dots,(M-1)\alpha$ modulo $1$ have consecutive gaps $\alpha$ and a closing gap in $(0,\alpha]$, so every point of $\mathbb R/\mathbb Z$ is within $\alpha/2$ of one of them; the same holds for the points $bt_j/C$, $0\le b\le M-1$, which are the same configuration or its reflection.

Choose $b_k,b_{k-1},\dots,b_1$ in this order. When $b_j$ is chosen, $T_j=t_jd_jA+\sum_{\ell>j}t_jd_jb_\ell/(Cd_\ell)$ is already fixed; pick $b_j\in\{0,\dots,M-1\}$ with $\|T_j+t_jb_j/C-\theta_j\|\le|t_j|/(2C)\le L/(2C)$. The digits chosen later, $\ell<j$, contribute at most $|t_j|\sum_{\ell<j}\frac{C-1}{C}\frac{d_j}{d_\ell}\le L\sum_{r\ge1}q^r=\frac{Lq}{1-q}$ to coordinate $j$. ∎

**Lemma 1.2 (row selection with slack).** Keep the hypotheses of Lemma 1.1, enumerate $\{0,\dots,C-1\}^k$ as $b_1,\dots,b_{C^k}$, write $F_i=F(b_i)$ and $\Delta=L/(2C)+Lq/(1-q)$. Fix $A\in\mathbb R$ and $t_1,\dots,t_k$ with $1\le|t_j|\le L$. There is an index $i$ such that for every $\beta\in\mathbb R$, every $R\in\mathbb R$ with $Ld_1|R|\le\delta$, and all $\kappa_1,\dots,\kappa_k\in[-\kappa,\kappa]$, some $j$ satisfies
$$\|\beta+t_jd_j(A+F_i+R)+\kappa_j\|\le\frac1{2k}+\Delta+\delta+\kappa .$$
The index $i$ depends only on $A$ and $(t_j)$.

*Proof.* Lemma 1.1 with $\theta_j=j/k$ gives $i$ with $\|t_jd_j(A+F_i)-j/k\|\le\Delta$ for all $j$. Given $\beta$, the $k$ points $-j/k$ are $1/k$-spaced on the circle, so some $j$ has $\|\beta+j/k\|\le1/(2k)$. Finally $|t_jd_jR|\le Ld_1|R|\le\delta$ and $|\kappa_j|\le\kappa$. ∎

## 2. The configuration lemma

Let $U,V\subset(0,\infty)$ accumulate at $0$. Fix $L\ge1$ and $0<p<1/8$, and put
$$k=\lceil4/p\rceil,\quad C=\lceil8L/p\rceil,\quad q=\frac p{32L},\quad m=C^k,\quad P=L+2,\quad\varrho=\frac1{2P},$$
let $D\in\mathbb N$ satisfy $(1-\varrho^m)^D<p$, and put $N=Dm$ and $g^*=\log(1000LDN/p)$. Indices range over $1\le h\le D$ (stages), $1\le i\le m$ (rows) and $1\le j\le k$ (columns).

A *curved configuration* for numbers $e_{h,i},d_{h,j}>0$ is a set
$$\Sigma=\{x\}\cup\{w_{h,i}\}\cup\{w_{h,i}+\zeta_{h,j}+\varepsilon_{h,i,j}\}\subset[0,1]$$
with
$$e_{h,i}\le|w_{h,i}-x|\le Le_{h,i},\qquad d_{h,j}\le|\zeta_{h,j}|\le Ld_{h,j},\qquad|\varepsilon_{h,i,j}|\le Le_{h,i}d_{h,j}.$$
The column shift $\zeta_{h,j}$ does not depend on the row $i$; only the small correction $\varepsilon$ does. Configurations with all $\varepsilon_{h,i,j}=0$ are *affine*.

**Lemma 1.3.**

**(A)** ([H, Lemma 7.5].) There are $e_{h,i}\in U$, $d_{h,j}\in V$ and a measurable $H\subset[0,1]$ with $|H|<4p$ that meets every affine configuration for these numbers.

**(B)** Suppose there are $c_1<\dots<c_{Dk}$ in $\lambda(V)$ and $r_1<\dots<r_N$ in $\lambda(U)$ with all consecutive gaps at least $g^*$, $r_1\ge c_{Dk}-c_1+g^*$ and $r_N\le c_1-g^*$. (By (NW) with $K=N\ge Dk$ and $g=g^*$, using the first $Dk$ column depths, this holds whenever $W(U,V)$ holds.) Then there are $e_{h,i}\in U$, $d_{h,j}\in V$ and a measurable $H\subset[0,1]$ with $|H|<4p$ that meets every curved configuration for these numbers.

*Proof.* Rows are indexed linearly by $n=(h-1)m+i$, and we write $e_n=e_{h,i}$.

**Step 1: scales.** *In case (B)* put $d_{h,j}=e^{-c_{(D-h)k+j}}$ and $e_n=e^{-r_n}$. So stage $D$ gets the $k$ shallowest column depths and stage $1$ the $k$ deepest, and $d_{h,1}>\dots>d_{h,k}$. Since every gap is at least $g^*$, and $g^*$ exceeds $\log(32L/p)$, $\log(24LD/p)$ and $\log(100(2L+1)N/p)$:

- (1a) $d_{h,j+1}\le qd_{h,j}$;
- (1b) $d_{h,1}\le p\,d_{h+1,k}/(24LD)$ for $h<D$ (the depths of $d_{h,1}$ and $d_{h+1,k}$ are consecutive);
- (1c) $e_1<1$ and $e_{n+1}<p\,e_n/(100(2L+1)N)$.

Also $c_1\ge r_N+g^*$, so $d_{D,1}\le e^{-g^*}e_N<p\,e_N/(100(2L+1)N)$. Fix $e_{N+1}$ with $d_{D,1}<e_{N+1}<p\,e_N/(100(2L+1)N)$; it need not lie in $U$. Finally $r_1-(c_{Dk}-c_1)\ge g^*$ gives
$$2DL\,e_1\,\frac{d_{D,1}}{d_{1,k}}\le2DLe^{-g^*}\le\frac p{500}. \tag{$\star$}$$

*In case (A)* choose $e_1>\dots>e_N$ in $U$ satisfying (1c), fix any $0<e_{N+1}<pe_N/(100(2L+1)N)$, and then choose the column blocks in the order $h=D,D-1,\dots,1$ from $V$, all below $e_{N+1}$, satisfying (1a) and (1b). This is possible because $U$ and $V$ accumulate at $0$.

In both cases all $d\le d_{D,1}<e_{N+1}$, and $d_{\ell,k}\ge d_{h+1,k}$ for $\ell>h$, $d_{\ell,k}\ge d_{1,k}$ for all $\ell$.

**Step 2: frequencies.** Enumerate $\{0,\dots,C-1\}^k$ as $b_1,\dots,b_m$, in the same order in every stage, and put $F_{h,i}=\sum_jb_{i,j}/(Cd_{h,j})$ and $F_{h,0}=0$. Since $q\le\frac12$, $0\le F_{h,i}\le\sum_j1/d_{h,j}\le2/d_{h,k}$. Let $S_h=\sum_{\ell>h}\max_iF_{\ell,i}$; then $S_D=0$ and $S_h\le2(D-h)/d_{h+1,k}$, so by (1b)
$$Ld_{h,1}S_h\le\frac p{12}\quad(\text{all }h),\qquad\sum_{\ell=1}^D\max_iF_{\ell,i}\le\frac{2D}{d_{1,k}}. \tag{2.1}$$

**Step 3: masks and labels.** For each $n\le N$ let $M_n$ be a uniformly random translate (over one period) of $[0,e_n/2)+Pe_n\mathbb Z$, independently. Each point lies in $M_n$ with probability $\varrho$. Let $I_h(y)$ be the least $i\in\{1,\dots,m\}$ with $y\notin M_{(h-1)m+i}$, or $0$ if there is none, and let $H_0=\{y\in[0,1]:I_h(y)\ne0\text{ for all }h\}$. By Tonelli, $\mathbb E|H_0|=(1-\varrho^m)^D<p$; fix translates with $|H_0|<p$.

Put $a_n=(2L+1)e_{n+1}$ (so $a_n<p/100$) and $H_1=\{y\in[0,1]:\operatorname{dist}(y,\partial M_n)\le a_n\text{ for some }n\le N\}$. The boundary $\partial M_n$ consists of two progressions of step $Pe_n$, each with at most $1+(1+2a_n)/(Pe_n)\le2/e_n$ points within $a_n$ of $[0,1]$. Hence
$$|H_1|\le\sum_n\frac4{e_n}\cdot2a_n=8(2L+1)\sum_n\frac{e_{n+1}}{e_n}<\frac p{10}.$$

**Step 4: one phase test.** $B(y)=\sum_{h=1}^DF_{h,I_h(y)}$ is Borel with finitely many values. For each $y$ the set of $\gamma\in[0,1)$ with $\|B(y)y+\gamma\|<p$ has measure $2p$, so by Tonelli some $\gamma$ gives $|H_2|\le2p$, where $H_2=\{y\in[0,1]:\|B(y)y+\gamma\|<p\}$. Put $H=H_0\cup H_1\cup H_2$; then $|H|<4p$.

**Step 5: every configuration meets $H$.** Suppose a configuration $\Sigma\subset[0,1]$ avoids $H$.

(5a) *A good stage.* Since $x\notin H_0$, some stage $h$ has $I_h(x)=0$, that is, $x\in M_{(h-1)m+i}$ for all $i$.

(5b) *Row labels.* Fix $i$, put $n=(h-1)m+i$ and $w=w_{h,i}$. For $r<n$ we have $|w-x|\le Le_n\le Le_{r+1}<a_r$; since $x\notin H_1$, the segment between $x$ and $w$ does not meet $\partial M_r$, so $w\in M_r$ if and only if $x\in M_r$. At position $n$: $x\in M_n$; two points of the same component of $M_n$ are less than $e_n/2$ apart, and two points of different components are more than $(P-\frac12)e_n>Le_n$ apart. Since $e_n\le|w-x|\le Le_n$, we get $w\notin M_n$. Hence $I_\ell(w)=I_\ell(x)$ for $\ell<h$ and $I_h(w)=i$.

(5c) *Label stability.* Let $y=w+\zeta_{h,j}+\varepsilon_{h,i,j}$. Then $|y-w|\le Ld_{h,j}+Le_{h,i}d_{h,j}\le2Ld_{D,1}<2Le_{N+1}<a_r$ for every $r\le N$. Since $w\notin H_1$, $y$ lies in exactly the same masks as $w$, so $B(y)=B(w)$.

(5d) *Choice of row.* Put $A=\sum_{\ell<h}F_{\ell,I_\ell(x)}$ and $t_j=\zeta_{h,j}/d_{h,j}\in\pm[1,L]$. Both are determined before any row is chosen. Apply Lemma 1.2 to the offsets $d_{h,1},\dots,d_{h,k}$ with $\delta=\kappa=p/8$; it gives a row $i$. Put $w=w_{h,i}$. By (5b), $B(w)=A+F_{h,i}+R$ with $R=\sum_{\ell>h}F_{\ell,I_\ell(w)}\in[0,S_h]$, and by (2.1) $Ld_{h,1}|R|\le p/12\le\delta$. Put $\beta=B(w)w+\gamma$ and $\kappa_j=B(w)\varepsilon_{h,i,j}$. In case (A), $\kappa_j=0$. In case (B), by (2.1) and ($\star$),
$$|\kappa_j|\le\frac{2D}{d_{1,k}}\,Le_{h,i}d_{h,j}\le2DL\,e_1\frac{d_{D,1}}{d_{1,k}}\le\frac p8 .$$

(5e) *The phase.* By (5c), for $y=w+\zeta_{h,j}+\varepsilon_{h,i,j}$,
$$B(y)y+\gamma=\beta+B(w)\zeta_{h,j}+B(w)\varepsilon_{h,i,j}=\beta+t_jd_{h,j}(A+F_{h,i}+R)+\kappa_j .$$
By Lemma 1.2 some $j$ gives $\|B(y)y+\gamma\|\le\frac1{2k}+\Delta+\delta+\kappa$. Here $\frac1{2k}\le\frac p8$ and $\Delta\le\frac p{16}+2Lq=\frac p8$, so $\|B(y)y+\gamma\|\le\frac p2<p$ and $y\in H_2$. But $y\in\Sigma$, which avoids $H$. ∎

*Why the window.* The only estimate beyond [H] is $|\kappa_j|\le p/8$. The common offset $A$ can be as large as $1/d_{1,k}$, set by the deepest column, and it multiplies the curvature correction, of size (row) times (column). So one needs $e_1d_{D,1}\ll d_{1,k}$. Label stability, on the other hand, forces every row to be larger than every column ($e_N\gg d_{D,1}$). Together these give (NW).

## 3. Stability of the window condition

**Lemma 1.4.** Let $(u_n)$ and $(v_n)$ be sequences of positive numbers (repetitions allowed) with value sets $U$ and $V$, and suppose $W(U,V)$ holds. Then for every integer $M\ge1$ the sets $U_M=\{u_n/M:n\ge M\}$ and $V_M=\{v_n/M:n\ge M\}$ also satisfy $W(U_M,V_M)$.

*Proof.* Given $K$ and $g$, let $g_0>\max\{\lambda(u_n),\lambda(v_n):n<M\}$ and apply $W(U,V)$ with $K$ and $g'=\max(g,g_0)$. Every chosen row depth is at least $r_1\ge g'\ge g_0$, and every column depth is at least $c_1\ge r_K+g'\ge2g'$. So a chosen depth $\lambda(u)$, $u\in U$, differs from $\lambda(u_n)$ for all $n<M$, hence $u=u_n$ for some $n\ge M$; likewise for columns. Dividing by $M$ adds $\log M$ to every depth, leaves gaps and the width $c_K-c_1$ unchanged, and gives $r_1+\log M\ge(c_K-c_1)+g$ and $r_K+\log M\le(c_1+\log M)-g$. ∎
