# The dual certificate at η = 1/4 and the table-summation exponent: proofs

Source: Paper 3 of [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/03-nof-polynomially-many-players) (Hexagon 2612.07901), "P3" below, and Uznański, *Rectangular matrix multiplication from polynomial products*, [arXiv 2610.10494](https://arxiv.org/abs/2610.10494), "U" below. Both are AI-generated. Section and equation names follow P3's LaTeX source.

Every statement is labelled with one of four tags:
- **unconditional**: uses only elementary arguments, or P3's inequalities as stated, with no appeal to P3's correctness;
- **corollary**: a direct consequence of a P3 or U theorem, conditional on that theorem;
- **meta**: a statement about what a proof method can and cannot yield;
- **open**.

---

## Part I. P3's dual linear system

### I.0 The system

Lemma 3.2 of P3 says that a balanced finite list of rules (1)–(4) with ratio $g_0/c_0>\eta$ exists when the countable dual system has no real solution. The system is

$$\textstyle\sum_T w_T\,v(T)+g\le\eta c\qquad\text{(one inequality per rule).}$$

Here $v(D_X)=v(D_Y)=0$ and $v(D_Z(q))=\ln q$, and $v$ is defined on the intermediate tensors. P3 proves infeasibility for every $\eta<1/4$. The open question is whether the system is feasible for some $\eta\ge 1/4$. If it is, rules (1)–(4) cannot certify any inner exponent above $2\eta$.

We write $\mathrm{Dual}(\eta)$ for "the system at $\eta$ has a solution". The set of $\eta$ for which $\mathrm{Dual}(\eta)$ holds is upward closed, because raising $\eta$ relaxes every inequality.

Notation follows P3:
- $\mathcal A(n,y)=(n+y+1)\,v(A(n,y))$, $\mathcal B(n,s)=s\,v(B(n,s))$ and $F(n,s)=e^{\mathcal B(n,s)/s}$;
- $a(n)$ is the common limiting slope of $\mathcal A(n,\cdot)$ and $\mathcal B(n,\cdot)$, and $D_n=\sup_s(\mathcal B(n,s)-s\,a(n))$;
- $a_n=\mathcal A(n,n)/(2n+1)$ and $b_n=\mathcal B(n,2n)/(2n)$.

P3's proof derives the following from feasibility alone. None of these steps uses $\eta<1/4$:
- (rect-Dn): $\mathcal A(n,y)\le(n+y+1)a(n)-D_n$ and $\mathcal B(n,s)\le s\,a(n)+D_n$;
- (rect-an-diff) for $n\ge0$;
- (rect-bn-diff) for $n\ge1$.

$\eta<1/4$ is used only at the very end.

### I.1 Theorem 1 (unconditional): the slope lower bound

**Theorem 1.** Fix any $\eta$ for which a solution $v$ exists. Then there is a constant $C_v$ with

$$a(N)\ \ge\ \tfrac14\ln N-C_v\qquad\text{for every }N\ge1.$$

*Proof.* Sum (rect-an-diff) and (rect-bn-diff) over $n=1,\dots,N-1$. Then $D_m$ has total coefficient:
- $\frac{1}{(2m+1)(2m+2)}+\frac{1}{2m(2m+1)}-\frac{1}{2m(m+1)}=0$ for $2\le m\le N-1$, since the first two terms sum to $\frac{4m+2}{2m(2m+1)(2m+2)}=\frac1{2m(m+1)}$;
- $\frac{1}{(2N)(2N+1)}$ for $m=N$, coming only from the last (rect-an-diff) term;
- a fixed constant for $m=1$.

The sign of $D_m$ never enters. So

$$a_N+b_N\ \ge\ \sum_{n=1}^{N-1}\ln\!\Big(1+\frac{1}{2n+3/2}\Big)+\frac{D_N}{2N(2N+1)}-C'_v. \tag{1}$$

On the other side, (rect-Dn) at $y=N$ and at $s=2N$ gives

$$a_N\le a(N)-\frac{D_N}{2N+1},\qquad b_N\le a(N)+\frac{D_N}{2N}.$$

Adding these, $a_N+b_N\le 2a(N)+\frac{D_N}{2N(2N+1)}$. The $D_N$ terms cancel exactly against (1). Since $\sum_{n<N}\ln(1+\frac1{2n+3/2})=\frac12\ln N-O(1)$, we get $2a(N)\ge\frac12\ln N-C''_v$. $\square$

**Corollary 1.1 (a shorter ending for P3's Lemma 3.2).** The supply bound with $y=\lceil n\ln n\rceil$ gives $a(n)\le\eta\ln n+o(\ln n)$, as in P3. Theorem 1 then contradicts it directly when $\eta<1/4$. This replaces P3's last paragraph, which chose a subsequence along which $D_N/N$ stays bounded and compared with the harmonic series. The conclusion is the same, and the argument no longer needs $D_n>0$.

**Corollary 1.2 (what a certificate at exactly 1/4 must look like).** The supply rule and $\mathcal A(n,y)\ge y\,a(n)$ give
$a(n)\le\eta\inf_{y\ge1}\frac{(n+y+1)\ln(n+y+1)}{y}=\eta\,(\ln n+\ln\ln n+O(1))$, with $y\approx n\ln n$. So every solution at $\eta=1/4$ satisfies

$$\tfrac14\ln N-O(1)\ \le\ a(N)\ \le\ \tfrac14\ln N+\tfrac14\ln\ln N+O(1).$$

The two arguments above therefore cannot settle $\eta=1/4$. The $\ln\ln N$ gap between the bounds is the only room left. Deciding $\mathrm{Dual}(1/4)$ requires an inequality that is not a consequence of supply plus linear lower bounds. One example would be a lower bound on $\mathcal A(n,y)$ near the diagonal $y\asymp n$ that exceeds $y\,a(n)$ by $\omega(n)$.

### I.2 Theorem 2 (unconditional): dual solutions are pseudo-characters

Call $\psi$ a **P3 pseudo-character with parameters $(p,p,q)$**, where $0\le p<1$ and $q>0$, if the following hold:
- $\psi$ is a real function on intermediate and terminal tensors, with $\psi(D_X(s))=\psi(D_Y(s))=p\ln s$ and $\psi(D_Z(s))=q\ln s$;
- for each rule of P3's list (1)–(4):
  - supply: $\psi(A)\le\ln z(A)$;
  - restriction and disposal: $\psi(\text{output})\le\psi(\text{input})$;
  - split sharing $X$ or $Y$, at P3's frequencies $p_j=z(T_j)/z(P)$: $\sum_j p_j\psi(T_j)+p\,H(p_\cdot)\le\psi(P)$;
  - split sharing $Z$, at every frequency vector: $\sum_j p_j\psi(T_j)+q\,H(p_\cdot)\le\psi(P)$;
- $\psi$ is additive on the tensor products that appear in rule (2).

**Theorem 2.** For every $\eta>0$ and every $p\in[0,1)$, $\mathrm{Dual}(\eta)$ holds if and only if there is a P3 pseudo-character with parameters $(p,p,(1-p)/\eta)$.

*Proof.* Put $q=(1-p)/\eta$.

Given $\psi$, set $v(T)=(\psi(T)-p\ln z(T))/q$. Here $z(T)$ is the $Z$-leg dimension, so $z(D_X(s))=z(D_Y(s))=s$ and $z(D_Z(s))=1$. This gives $v(D_X)=v(D_Y)=0$ and $v(D_Z(s))=\ln s$, as P3 requires. The rule inequalities transfer as follows:
- *Supply:* $v(A)\le\frac{1-p}{q}\ln z=\eta\ln z$.
- *Split sharing $X$ or $Y$:* use $\ln z(T_j)=\ln z(P)+\ln p_j$. Then $\sum p_jv(T_j)\le v(P)$ becomes $\sum p_j\psi(T_j)+pH\le\psi(P)$.
- *Split sharing $Z$:* all $z(T_j)=z(P)$. The inequality becomes $\sum p_jv(T_j)+H\le v(P)$, which is P3's inequality with gain $H$ to $g$. If $P$ contains $D_Z(2)$, the factor contributes $\ln2$ on both sides.
- *Disposal:* the $z$-terms are equal on both sides, or the outputs are $D_X$ or $D_Y$ with value $0$.

Conversely, set $\psi=qv+p\ln z$ and run the same computation backwards. $\square$

**Corollary 2.1 (unconditional).** A genuine tensor character with $p_X=p_Y=p<1$ and $p_Z=q>0$ satisfies every P3 pseudo-character inequality. This is Lemmas 3.1 and 3.3 of U: characters are monotone under degenerations, satisfy the power-sum inequality for matched sectors (and hence the inequality at every frequency), and are bounded by rank. So such a character gives $\mathrm{Dual}((1-p)/q)$.

Combined with P3's Lemma 3.2, every such character satisfies $(1-p)/q\ge1/4$, that is, $p_X+p_Y+\tfrac12p_Z\le2$. This is exactly the character form of $\omega(1,\tfrac12,1)=2$, so P3's LP and U's spectral argument agree at the endpoint. This is a consistency check, not a new bound.

**Remark (P3's LP is weaker than U's).** For splits sharing $X$ or $Y$, P3 allows only the frequencies $p_j=z(T_j)/z(P)$, while U's power-sum inequality uses every frequency. So P3's dual system contains fewer constraints than U's, and its pseudo-characters form a larger class. That P3 still reaches $1/4$ shows the proportional frequencies are enough for the inner exponent $1/2$.

### I.3 Theorem 3 (meta, unconditional): the angular constraint cannot pass 1/2

U's only constraint on character parameters is Proposition 5.2: $\sum_i\arccos\sqrt{p_i}\ge\pi/2$ with $p\in[0,1]^3$.

**Theorem 3.** Fix $k\in(1/2,1]$. Over the set $\Omega=\{p\in[0,1]^3:\sum\arccos\sqrt{p_i}\ge\pi/2\}$, the maximum of $p_1+p_2+k\,p_3$ is exactly $1+k+\frac1{4k}>2$. It is attained at

$$p^\star(k)=\Big(\frac{2k+1}{4k},\ \frac{2k+1}{4k},\ 1-\frac1{4k^2}\Big).$$

For $k\le 1/2$ the maximum is $2$, attained only at $(1,1,0)$.

*Proof.* U's proof of Theorem 1.1 shows that the maximum is at most $1+k+\frac1{4k}$. Write $p_i=\cos^2\theta_i=(1+\cos\phi_i)/2$ with $\phi_i=2\theta_i$. U applies Wolstenholme's inequality with weights $u=v=\sqrt k$ and $w=1/\sqrt k$, so that $vw=wu=1$ and $uv=k$. Wolstenholme's inequality is an equality exactly when $(\phi_1,\phi_2,\phi_3)$ are the angles opposite the sides $u,v,w$ of a triangle with those side lengths. That triangle exists if and only if $w<u+v$, that is, $1/\sqrt k<2\sqrt k$, that is, $k>1/2$.

Its angles have $\cos\phi_1=\cos\phi_2=\frac{w^2}{2vw}=\frac1{2k}$ and $\cos\phi_3=\frac{u^2+v^2-w^2}{2uv}=1-\frac1{2k^2}$. These give $p^\star(k)$, with $\sum\theta_i=\pi/2$. Direct substitution gives $2\cdot\frac{2k+1}{4k}+k-\frac1{4k}=1+k+\frac1{4k}$.

For $k\le1/2$ the triangle degenerates to angles $(0,0,\pi)$, which is the point $(1,1,0)$. $\square$

**Consequence (meta).** Any proof built from Proposition 5.2 of U plus Strassen's spectral theorem gives exactly U's curve, and in particular gives no inner exponent above $1/2$. Going above $1/2$ requires constraints on characters that are not consequences of Proposition 5.2.

The points $p^\star(k)$ are symmetric in the two outer legs. Theorem 2 maps each of them to the dual value $\eta=(1-p)/q=\frac{k}{2k+1}$, which decreases to $1/4$ as $k\downarrow1/2$. So the following conditional statement holds.

**Corollary 3.1 (conditional).** Suppose that for every $k\in(1/2,1]$ the point $p^\star(k)$ is the parameter vector of some P3 pseudo-character. This is a hypothesis about P3's rule list, not about real tensors. Then $\mathrm{Dual}(\eta)$ holds for every $\eta>1/4$, and rules (1)–(4) cannot certify any inner exponent above $1/2$.

Whether such pseudo-characters exist is **open**. This is the precise form of the $\eta=1/4$ question.

### I.4 Corollary 4 (corollary of U, characteristic 0): a flat tangent at 1/2

U's Corollary 1.2 gives $\omega(1,k,1)\le1+k+\frac1{4k}=2+\frac{(2k-1)^2}{4k}$. With $\omega\ge2$ this gives:
- $\omega(1,\tfrac12+\varepsilon,1)=2+O(\varepsilon^2)$;
- the right derivative of $k\mapsto\omega(1,k,1)$ at $k=1/2$ exists and is $0$.

Lotti–Romani convexity of $\omega(1,\cdot,1)$ then gives $\omega(1,k,1)\ge2$ on the whole tangent line, which is no new information. So the bound is quadratically tangent at $1/2$, and no first-order argument at $1/2$ can separate "$\alpha=1/2$" from "$\alpha>1/2$".

In positive characteristic, only $\alpha_F\ge1/2$ (from the all-fields package) and the linear interpolation are available, and a second-order bound is **open**. Over $F$ of characteristic $p$, U's argument does not apply, because it uses Strassen's spectral theorem over $\mathbb C$.

---

## Part II. P3 §4: the table-summation exponent as a function of the rectangular exponent

### II.1 Corollary 5 (corollary of P3 §4, parametric)

Let $\mathrm{Rect}(\theta)$ be the statement of P3's Theorem 3.1 at the fixed inner exponent $\theta$. That is, a uniform RAM multiplies $N\times N^\theta$ by $N^\theta\times N$ in time $N^2\,\mathrm{poly}_\theta(\log N,w)$ over the same rings. Let $\alpha^*=\sup\{\theta:\mathrm{Rect}(\theta)\}$.

**Corollary 5.** For every $\gamma>\gamma(\alpha^*):=\log_2\!\big(2(1+2/\alpha^*)\big)$, P3's Theorem 4.1 holds with $L\ge2^{O(1)}k^{\gamma}b$.

*Proof.* Rerun P3's proof with $u_i=\lceil h_i/\theta\rceil$ for a fixed $\theta<\alpha^*$. Then $h_{i+1}=h_i+2u_i\le(1+2/\theta)h_i+2$, the swap-code halving contributes a factor $2$ per level, and there are $J_0=\lceil\log_2k\rceil$ levels. So the needed ratio $L/b$ is $(2(1+2/\theta))^{J_0}\le O(1)\cdot k^{\log_2(2(1+2/\theta))}$. All other estimates in P3's proof (Hoeffding margins, volumes, storage) are unchanged up to constants depending on $\theta$. $\square$

At $\alpha^*=1/2$ this gives P3's $\log_2 10$.

**Consequences for the player threshold.** P3 Theorem 1.1 needs $(1+\gamma)\delta<1$, and Theorem 1.3 needs $(2+\gamma)\delta<1$ (P3, after Theorems 1.1 and 1.3). So, conditional on $\mathrm{Rect}(\theta)$ for all $\theta<\alpha^*$:

| $\alpha^*$ | $\gamma(\alpha^*)$ | NOF: $\delta<1/\log_2(4(1+2/\alpha^*))$ | oblivious BP: $\delta<1/\log_2(8(1+2/\alpha^*))$ |
|---|---|---|---|
| $1/2$ (P3) | $\log_2 10\approx3.322$ | $1/\log_2 20\approx0.2314$ | $1/\log_2 40\approx0.1879$ |
| $0.6$ | $\log_2(26/3)\approx3.115$ | $\approx0.2430$ | $\approx0.1955$ |
| $1$ | $\log_2 6\approx2.585$ | $1/\log_2 12\approx0.2789$ | $1/\log_2 24\approx0.2181$ |

The arithmetic for P3's own fallback variants (P3 Remark 4.2), which do not use Theorem 3.1:
- the box-convolution variant: $\gamma\approx3.8147$, so NOF $\delta<0.2077$;
- the batched variant: $\gamma>3.5248$, so NOF $\delta<0.2210$.

**Caveat.** U's theorem gives only $N^{2+o(1)}$ time, not $N^2\,\mathrm{polylog}$, so it does not yield $\mathrm{Rect}(\theta)$. Plugging an $N^{2+\varepsilon}$ product into the recursion costs a factor $2^{\varepsilon d_i}$ per entry at depth $i$. Since $d_i=O(h_i)$ and $h_{J_0}=O(L/k)$, this totals $2^{kL+O(\varepsilon L/k)}$. We do not check whether P3's diagonalisation clock tolerates that overhead.

### II.2 Theorem 6 (meta, unconditional): the floor of the §4 recursion is log₂ 6

Consider the §4 recursion with any split of the $d$-bit selector into $(u_1,u_2)$ and the local product $2^{u_1}\times2^h$ by $2^h\times2^{u_2}$. Its two factors have $2^{u_1+h}$ and $2^{h+u_2}$ entries. Each is produced by recursive calls whose output volume must fit in the per-node budget $2^{d}=2^{u_1+u_2}$ (P3's volume count $2^{(K-1)d}\cdot2^d\cdot2^{K(l-d)}=2^{Kl}$). Reading the factors alone therefore forces $h\le\min(u_1,u_2)$. Then $h'=h+u_1+u_2\ge3h$, and with the factor $2$ per level from arity halving the ratio is at least $6^{J_0}$.

**Theorem 6.** No choice of rectangular algorithm, even $\omega(1,1,1)=2$ with polylog overhead, makes P3's §4 recursion work with $\gamma<\log_2 6$. Improving below $\log_2 6$ needs a different recursion, for example one that keeps $h'<3h$ or avoids halving the omission sets.

**Remark (balanced selectors are optimal for the known shape region; conditional on U).** U's Theorem 1.1 gives an output-optimal product, $\omega(u_1,h,u_2)=u_1+u_2$, when $h\le\frac{u_1u_2}{u_1+u_2}$. By AM–HM, $\frac{u_1u_2}{u_1+u_2}\le\frac{u_1+u_2}4$, with equality if and only if $u_1=u_2$. So within that region $d=u_1+u_2\ge4h$, and $d=4h$ only with balanced selectors. Unbalanced selectors do not improve $\gamma$ unless the region of known output-optimal shapes grows.

---

## Open questions

1. Is $\mathrm{Dual}(1/4)$ true? Equivalently (Corollary 3.1), do P3 pseudo-characters exist at the points $p^\star(k)$? Corollary 1.2 says that any solution must have $a(N)=\frac14\ln N+O(\ln\ln N)$.
2. Is there a second-order version of U's curve in positive characteristic?
3. Is there a table-summation recursion with exponent below $\log_2 6$?
