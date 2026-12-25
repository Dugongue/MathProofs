# Near-affine copies of slow sequences: the threshold is the dominating number

We prove that the least number of slow sequences that cannot be avoided simultaneously by one set of positive measure is exactly the dominating number $\mathfrak d$, as soon as the copies are allowed an arbitrarily small distortion (Theorem A). We also determine which families of gauge classes can be avoided together (Theorem A′), and record that for arbitrary null sequences $\mathfrak d$ sequences always suffice even for exact copies (Proposition 4.1).

## 1. Setting, thresholds and two elementary lemmas

$|\cdot|$ denotes Lebesgue (outer) measure on $\mathbb R$.

**Sequences.** A *null sequence* is a sequence $a=(a_n)_{n\ge1}$ of positive reals tending to $0$. We write $\mathcal S$ for the set of *slow* sequences: strictly decreasing null sequences with $a_{n+1}/a_n\to1$. We write $\mathcal L$ for the set of null sequences with $\liminf_n a_{n+1}/a_n>0$; thus $\mathcal S\subset\mathcal L$. A *tail* of $a$ is a sequence $(a_n)_{n\ge n_0}$. We also write $a$ for the set $\{a_n\}$.

**Copies.** An *affine copy* of a set $A\subset\mathbb R$ is a set $x+sA$ with $x\in\mathbb R$, $s\neq0$. A *bi-Lipschitz copy* of $A$ is a set $f(A)$, where $f:A\to\mathbb R$ satisfies
$$c\,|u-v|\le|f(u)-f(v)|\le c'\,|u-v|\qquad(u,v\in A)$$
for some $0<c\le c'<\infty$. If one can take $c'/c\le C$, then $f(A)$ is a *copy of distortion at most $C$*.

A copy of distortion at most $1$ is an affine copy. Indeed, $g=f/c$ is then an isometric embedding of $A$ into $\mathbb R$. Fix $u_0\in A$. Then $g(u)-g(u_0)=\epsilon(u)(u-u_0)$ with $\epsilon(u)\in\{\pm1\}$. If $\epsilon(u)\ne\epsilon(v)$ for some $u,v\ne u_0$, then $|(u-u_0)+(v-u_0)|=|u-v|$, which forces $u=u_0$ or $v=u_0$. So $\epsilon$ is constant on $A\setminus\{u_0\}$, and $g$ is the restriction of $u\mapsto\pm u+b$.

**Lemma 1.1 (slow sequences at density points).** Let $E\subset\mathbb R$ be measurable and let $x$ be a point with $|(x,x+\rho]\setminus E|/\rho\to0$ as $\rho\downarrow0$ (for instance a Lebesgue density point of $E$). Then there is $e\in\mathcal S$ with $x+e\subset E$.

*Proof.* Put $L_k=(2^{-k-1},2^{-k}]$ and $\epsilon_k=|(x+L_k)\setminus E|/|L_k|$. Then $\epsilon_k\le 2|(x,x+2^{-k}]\setminus E|/2^{-k}\to0$. Choose nondecreasing integers $N_k\ge1$ with $N_k\to\infty$ and $N_k\epsilon_k<1$ for all $k\ge k_0$. For $k\ge k_0$ divide $L_k$ into $N_k$ half-open intervals of length $\ell_k=2^{-k-1}/N_k$ (cells). If $x+Z$ missed $E$ for a cell $Z$, then $|(x+L_k)\setminus E|\ge\ell_k>\epsilon_k|L_k|$, which is false. So we may choose one point $e$ in each cell with $x+e\in E$. List all chosen points in decreasing order. They are distinct and lie in distinct cells, so the list is strictly decreasing, and it tends to $0$. Two consecutive points lie in the same or in adjacent cells, so if $e_n\in L_k$, then $e_n-e_{n+1}<2\ell_k$ (cells of $L_{k+1}$ are shorter than those of $L_k$). Hence $(e_n-e_{n+1})/e_n<2\ell_k/2^{-k-1}=2/N_k\to0$. ∎

**Thresholds.** For $C\in[1,\infty]$ let $\kappa_C$ be the least cardinality of a family $F\subset\mathcal S$ such that every measurable set of positive measure contains a copy of distortion at most $C$ (for $C=\infty$: a bi-Lipschitz copy) of some member of $F$. By Lemma 1.1 the family $F=\mathcal S$ has this property, so $\kappa_C\le2^{\aleph_0}$. Clearly $\kappa_C\ge\kappa_{C'}$ for $C\le C'$.

**Lemma 1.2 (normalisation).** Let $F$ be a family of null sequences, $C\in[1,\infty]$, and suppose that some measurable $E$ with $|E|>0$ contains no copy of distortion at most $C$ of any tail of any member of $F$. Then for every $\eta>0$ there is a compact $K\subset[0,1]$ with $|K|>1-\eta$ with the same property.

*Proof.* Let $I$ be a short interval around a density point of $E$ with $|E\cap I|>(1-\eta)|I|$, let $K'\subset E\cap I$ be compact with $|K'|>(1-\eta)|I|$, and let $\varphi:I\to[0,1]$ be the increasing affine bijection. Put $K=\varphi(K')$. If $f$ maps a tail into $K$ with constants $c\le c'$, then $\varphi^{-1}\circ f$ maps it into $E$ with constants $c|I|\le c'|I|$, of the same ratio. ∎

All avoidance results below are proved in the strong form "no copy of any tail", and all containment results for whole sequences. So it does not matter whether one works with measurable sets, closed sets, or compact subsets of $[0,1]$ of measure close to $1$, or whether copies are taken modulo finitely many terms.

**The dominating number.** For $f,g\in\mathbb N^{\mathbb N}$ write $f\le^*g$ if $f(n)\le g(n)$ for all but finitely many $n$. The dominating number $\mathfrak d$ is the least size of a family $\mathcal D\subset\mathbb N^{\mathbb N}$ such that every $f$ satisfies $f\le^*g$ for some $g\in\mathcal D$. Classically $\aleph_1\le\mathfrak d\le2^{\aleph_0}$. If a family $\mathcal G$ has $|\mathcal G|<\mathfrak d$, then some $f$ is not $\le^*$-below any member of $\mathcal G$, that is, $f(n)>g(n)$ for infinitely many $n$, for every $g\in\mathcal G$.

We fix a dominating family $\widehat{\mathcal D}$ of size $\mathfrak d$ all of whose members are strictly increasing with $g(0)=0$. (Replace each $f$ of a dominating family by $g(0)=0$, $g(N)=N+\sum_{i\le N}f(i)$ for $N\ge1$.) For $g\in\widehat{\mathcal D}$ and $k\ge0$ let $N_g(k)$ be the unique $N\ge1$ with $g(N-1)\le k<g(N)$. Then $N_g$ is nondecreasing and tends to $\infty$.

## 2. Theorem A

**Theorem A.** $\kappa_C=\mathfrak d$ for every $C\in(1,\infty]$, and $\kappa_1\ge\mathfrak d$. More precisely:

1. If $F\subset\mathcal S$ and $|F|<\mathfrak d$, then for every $\eta>0$ there is a compact $E\subset[0,1]$ with $|E|>1-\eta$ that contains no bi-Lipschitz copy of any tail of any member of $F$.
2. There is $F\subset\mathcal S$ with $|F|\le\mathfrak d$ such that for every measurable $E$ with $|E|>0$ there is one $a\in F$ with the following property: for every $\delta>0$, $E$ contains a copy of $a$ of distortion at most $1+\delta$.

By (1), $\kappa_\infty\ge\mathfrak d$; by (2), $\kappa_{1+\delta}\le\mathfrak d$ for every $\delta>0$. Monotonicity in $C$ then gives $\kappa_C=\mathfrak d$ for all $C\in(1,\infty]$ and $\kappa_1\ge\kappa_\infty=\mathfrak d$.

### 2.1 The gap function of a slow sequence

For $a\in\mathcal S$ and $i\ge1$ let $g_a(i)$ be the least integer $k\ge i$ such that
$$\frac{a_n-a_{n+1}}{a_n}<4^{-i}\quad\text{for every $n$ with }a_n\le2^{i-k}.$$
It exists: since $a$ is slow there is $n_1$ with $(a_n-a_{n+1})/a_n<4^{-i}$ for $n\ge n_1$, and since $a$ is strictly decreasing, any $k$ with $2^{i-k}<a_{n_1-1}$ (any $k\ge i$ if $n_1=1$) works.

### 2.2 Proof of Theorem A(1)

Since $|F|<\mathfrak d$, there is $m'\in\mathbb N^{\mathbb N}$ with $m'(i)>g_a(i)$ for infinitely many $i$, for every $a\in F$. Put $m(i)=i+\max_{l\le i}m'(l)$. Then $m(i)\ge g_a(i)$ for infinitely many $i$, for every $a\in F$. Let
$$p_i=2^{-m(i)},\qquad \delta_i=2^{-i},\qquad G_i=p_i\mathbb Z+(0,\delta_ip_i),$$
and $E=[0,1]\setminus\bigcup_{i\ge i_0}G_i$, where $2^{1-i_0}<\eta$. Since $1/p_i$ is an integer, $|G_i\cap[0,1]|=\delta_i$. So $E$ is compact and $|E|\ge1-\sum_{i\ge i_0}2^{-i}>1-\eta$.

Suppose that $f$ maps a tail of some $a\in F$ into $E$, with constants $0<c\le c'$. Since $f$ is Lipschitz, $(f(a_n))$ is Cauchy; let $x$ be its limit, so $x\in E$, and put $b_n=f(a_n)-x$. Letting $m\to\infty$ in $c|a_n-a_m|\le|f(a_n)-f(a_m)|\le c'|a_n-a_m|$ gives
$$c\,a_n\le|b_n|\le c'\,a_n .$$
If $b_n$ and $b_{n+1}$ had opposite signs, then $c'(a_n-a_{n+1})\ge|b_n-b_{n+1}|\ge|b_n|\ge ca_n$, which fails for large $n$ because $a$ is slow. Dropping finitely many terms, we may assume that all $b_n$ have the same sign.

Take $i\ge i_0$ with $m(i)\ge g_a(i)$ and write $p=p_i$, $\delta=\delta_i$. Such $i$ can be taken arbitrarily large, and we take $i$ so large that the first remaining $b_n$ has $|b_n|>2p$.

*Case $b_n>0$.* Let $y$ be the least element of $p\mathbb Z$ with $y\ge x$, so $0\le y-x<p$. The interval $(y,y+\delta p)$ lies in $G_i$, so it contains no point $x+b_n$. Since $x+b_n>y+\delta p$ for the first $n$ and $b_n\to0$, there is a last $n$ with $x+b_n\ge y+\delta p$. Then $x+b_{n+1}\le y$, so
$$0<b_{n+1}\le y-x<p,\qquad b_n-b_{n+1}\ge\delta p .$$

*Case $b_n<0$.* Let $y$ be the largest element of $p\mathbb Z$ with $y+\delta p\le x$, so $0\le x-y-\delta p<p$. Since $x-2p<y$, the first $n$ satisfies $x+b_n<y$, and as before there is a last $n$ with $x+b_n\le y$; then $x+b_{n+1}\ge y+\delta p$, so $0<|b_{n+1}|<p$ and $|b_n|-|b_{n+1}|\ge\delta p$.

In both cases $a_{n+1}\le|b_{n+1}|/c<p/c$. As $i\to\infty$ this forces $n\to\infty$, so for $i$ large $a_n\le2a_{n+1}<2p/c$ (because $a$ is slow). Therefore
$$\frac{a_n-a_{n+1}}{a_n}\ge\frac{|b_n-b_{n+1}|/c'}{2p/c}\ge\frac{\delta p/c'}{2p/c}=2^{-i}\frac{c}{2c'}\ge4^{-i}\quad\text{for $i$ large.}$$
On the other hand, for $i$ large also $a_n<2p/c\le2^ip_i=2^{i-m(i)}\le2^{i-g_a(i)}$, so $(a_n-a_{n+1})/a_n<4^{-i}$ by the definition of $g_a(i)$. This contradiction proves (1). ∎

### 2.3 Proof of Theorem A(2)

For $g\in\widehat{\mathcal D}$ define the sequence $a^g$ by listing, for $k=0,1,2,\dots$ in turn, the points
$$2^{-k}-j\,w_k\quad(0\le j<2^{N_g(k)}),\qquad w_k=2^{-k-1-N_g(k)} .$$
These *block $k$ points* lie in $(2^{-k-1},2^{-k}]$: the smallest is $2^{-k-1}+w_k$. The step from any point of block $k$ to the next point of the sequence is exactly $w_k$ (the next point after the last point of block $k$ is $2^{-k-1}$, the first point of block $k+1$). Hence $a^g$ is strictly decreasing, null, and $(a_n-a_{n+1})/a_n\le w_k/2^{-k-1}=2^{-N_g(k)}\to0$, so $a^g\in\mathcal S$. Moreover $w_k$ is nonincreasing in $k$. Let $F=\{a^g:g\in\widehat{\mathcal D}\}$.

Let $E$ be measurable with $|E|>0$, let $x$ be a density point of $E$, and put
$$\epsilon(r)=\sup_{0<\rho\le r}\frac{|(x,x+\rho]\setminus E|}{\rho},$$
a nondecreasing function with $\epsilon(r)\to0$ as $r\to0$. Choose $G:\mathbb N\to\mathbb N$ strictly increasing with $\epsilon(2^{-G(N)})<4^{-N-4}$ for all $N\ge1$, and $g\in\widehat{\mathcal D}$ and $N_0$ with $g(N)\ge G(N+1)$ for all $N\ge N_0$. Write $N(k)=N_g(k)$ and $a=a^g$. The sequence $a$ depends only on $E$ (and $x$).

Now let $0<\delta\le1$ (larger $\delta$ follow). Let $N_1\ge N_0+1$ with $2^{-N_1}\le\delta$, choose $q\in\mathbb N$ with $\epsilon(2^{-q})<\delta2^{-N_1-4}$, and put $s=2^{-q}$. We claim
$$\epsilon(s2^{-k})<\delta\,2^{-N(k)-4}\qquad\text{for every }k\ge0. \tag{2.1}$$
If $N(k)=N\ge N_1$, then $k\ge g(N-1)\ge G(N)$ because $N-1\ge N_0$, so $\epsilon(s2^{-k})\le\epsilon(2^{-G(N)})<4^{-N-4}\le\delta2^{-N-4}$, since $2^{-N}\le2^{-N_1}\le\delta$. If $N(k)<N_1$, then $\epsilon(s2^{-k})\le\epsilon(2^{-q})<\delta2^{-N_1-4}<\delta2^{-N(k)-4}$.

Let $a_n$ be a point of block $k$. The closed interval $x+[sa_n-\tfrac{\delta}{8}sw_k,\ sa_n]$ lies in $(x,x+s2^{-k}]$, because $sa_n-\tfrac\delta8sw_k>s2^{-k-1}$. Its length is $\tfrac\delta8sw_k=\delta2^{-N(k)-4}\cdot s2^{-k}$, which by (2.1) exceeds $\epsilon(s2^{-k})\,s2^{-k}\ge|(x,x+s2^{-k}]\setminus E|$. So the interval contains a point $f(a_n)=x+e_n\in E$, and $|e_n-sa_n|\le\tfrac\delta8sw_k$.

For $n<n'$ with $a_n$ in block $k$ and $a_{n'}$ in block $k'\ge k$ we have $w_{k'}\le w_k\le a_n-a_{n+1}\le a_n-a_{n'}$, hence
$$\big|(e_n-e_{n'})-s(a_n-a_{n'})\big|\le\tfrac\delta8s(w_k+w_{k'})\le\tfrac\delta4\,s\,(a_n-a_{n'}).$$
Thus $f$ satisfies the bi-Lipschitz inequalities with $c=s(1-\delta/4)$ and $c'=s(1+\delta/4)$, and its distortion is at most $(1+\delta/4)/(1-\delta/4)\le1+\delta$ for $0<\delta\le1$. Since $|F|\le|\widehat{\mathcal D}|=\mathfrak d$, this proves (2). ∎

## 3. Gauge classes

A *gauge* is a nondecreasing $\varphi:(0,1]\to(0,1]$ with $\varphi(r)\to0$ as $r\to0$. Let $\mathcal S_\varphi$ be the set of strictly decreasing null sequences $a$ with $(a_n-a_{n+1})/a_n\le\varphi(a_n)$ for all large $n$. Every member of $\mathcal S_\varphi$ is slow.

**Theorem A′.** Let $\Phi$ be a set of gauges. The following are equivalent.

1. Some compact set of positive measure contains no affine copy of any member of $\bigcup_{\varphi\in\Phi}\mathcal S_\varphi$.
2. Some gauge $\psi$ satisfies, for each $\varphi\in\Phi$, $\psi(r)>\varphi(r)$ for arbitrarily small $r>0$.

If these hold, the compact set in (1) can be chosen inside $[0,1]$ with measure $>1-\eta$ for any $\eta>0$, and it contains no bi-Lipschitz copy of any tail of any member of $\bigcup_{\varphi\in\Phi}\mathcal S_\varphi$. Moreover, (1) holds whenever $|\Phi|<\mathfrak d$, and there is a set $\Phi$ of $\mathfrak d$ gauges for which (1) fails.

*Proof.* *(2) ⇒ (1).* Choose $u_1>u_2>\dots\to0$ in $(0,1]$ with $\psi(u_i)<4^{-i}$, and $m$ strictly increasing with $m(i)\ge i$ and $2^{i-m(i)}\le u_{i+1}$. Build $E$ from $m$ exactly as in §2.2. Let $\varphi\in\Phi$ and $a\in\mathcal S_\varphi$. Since $\psi>\varphi$ at arbitrarily small $r$ and the intervals $(u_{i+1},u_i]$ partition $(0,u_1]$, for infinitely many $i$ there is $r\in(u_{i+1},u_i]$ with $\varphi(r)<\psi(r)\le\psi(u_i)<4^{-i}$, and then $\varphi(2^{i-m(i)})\le\varphi(r)<4^{-i}$. For such $i$, large, every $n$ with $a_n\le2^{i-m(i)}$ is large, so $(a_n-a_{n+1})/a_n\le\varphi(a_n)\le\varphi(2^{i-m(i)})<4^{-i}$. This is the only property of $m$ and $g_a$ used in §2.2 (together with the slowness of $a$), so the argument there shows that $E$ contains no bi-Lipschitz copy of any tail of $a$.

*(1) ⇒ (2), by contraposition.* Suppose that for every gauge $\psi$ there are $\varphi\in\Phi$ and $r_0>0$ with $\psi\le\varphi$ on $(0,r_0)$. Let $E$ have positive measure and let $x$ be a density point. Lemma 1.1 gives $e\in\mathcal S$ with $x+e\subset E$. Put $\psi(r)=\sup\{(e_n-e_{n+1})/e_n:\ e_n\le r\}$ for $r\in(0,1]$; this is a gauge because $e$ is slow. Choose $\varphi\in\Phi$ with $\psi\le\varphi$ near $0$. Then $(e_n-e_{n+1})/e_n\le\psi(e_n)\le\varphi(e_n)$ for large $n$, so $e\in\mathcal S_\varphi$ and $E$ contains the affine copy $x+e$.

*Fewer than $\mathfrak d$ gauges.* For $\varphi\in\Phi$ let $g_\varphi(i)=\min\{k\ge i:\varphi(2^{i-k})<4^{-i}\}$. If $|\Phi|<\mathfrak d$, some $m'$ exceeds each $g_\varphi$ infinitely often; put $m(i)=i+\max_{l\le i}m'(l)$. For $a\in\mathcal S_\varphi$ and the infinitely many $i$ with $m(i)\ge g_\varphi(i)$, every large $n$ with $a_n\le2^{i-m(i)}$ has $(a_n-a_{n+1})/a_n\le\varphi(2^{i-g_\varphi(i)})<4^{-i}$, and §2.2 applies again.

*$\mathfrak d$ gauges that cannot be avoided together.* For $g\in\widehat{\mathcal D}$ let $\varphi_g(r)=2^{-N+1}$ for $r\in(2^{-g(N)},2^{-g(N-1)}]$, $N\ge1$; this is a gauge. Given any gauge $\psi$, choose $G$ strictly increasing with $\psi(2^{-G(N)})\le2^{-N}$, and $g\in\widehat{\mathcal D}$ with $g(N)\ge G(N+1)$ for $N\ge N_0$. For $r\in(2^{-g(N)},2^{-g(N-1)}]$ with $N>N_0$ we get $\psi(r)\le\psi(2^{-G(N)})\le2^{-N}<\varphi_g(r)$. So (2) fails for $\Phi=\{\varphi_g\}$, and therefore (1) fails. ∎

So the least number of gauge classes $\mathcal S_\varphi$ that cannot be avoided by one set is $\mathfrak d$, although each class has the cardinality of the continuum.

## 4. Arbitrary null sequences

For slow sequences the threshold of Theorem A is $\mathfrak d$ even when bi-Lipschitz copies are allowed. If arbitrary null sequences are admitted, $\mathfrak d$ of them already form an unavoidable family for exact affine copies.

**Proposition 4.1.** For $g\in\widehat{\mathcal D}$ let $a^{(g)}_k=2^{-g(k)}$ $(k\ge1)$. Every measurable set of positive measure contains a dilate $x+sa^{(g)}$ $(s>0)$ for some $g\in\widehat{\mathcal D}$.

*Proof.* We may assume $E$ is compact with $|E|>0$. Put $\omega(h)=\sup_{|t|\le h}|E\setminus(E-t)|$; by continuity of translation in $L^1$, $\omega(h)\to0$ as $h\to0$. Choose $G$ with $\omega(2^{-G(k)})<4^{-k}|E|$ for all $k$, then $g\in\widehat{\mathcal D}$ and $k_2\ge2$ with $g(k)\ge G(k)$ for $k\ge k_2$, and $s=2^{-q}$ with $\omega(s)<|E|/(4k_2)$. For $k\ge k_2$ we have $sa_k^{(g)}\le2^{-G(k)}$, and for $k<k_2$ we have $sa_k^{(g)}\le s$. Hence
$$\sum_{k\ge1}\big|E\setminus(E-sa^{(g)}_k)\big|<\frac{|E|}{4}+\sum_{k\ge2}4^{-k}|E|<|E| ,$$
so $E\cap\bigcap_k(E-sa_k^{(g)})$ has positive measure. Any $x$ in it satisfies $x+sa^{(g)}\subset E$. ∎

Thus slow sequences are individually the easiest to avoid, but, by Theorem A and the bounds for exact copies proved in [Exact copies and the cofinality of the null ideal](ExactCopies.md), in models where $\mathfrak d<\operatorname{cov}(\mathcal N)$ one needs more slow sequences than fast ones to form an unavoidable family.
