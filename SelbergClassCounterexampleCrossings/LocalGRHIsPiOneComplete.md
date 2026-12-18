# Local GRH in the Selberg class is Π⁰₁-complete

## Headline

Fix the functional equation $\Lambda(s)=(N^4/\pi)^{25s/2}\Gamma(25s/2)F(s)=\Lambda(1-s)$ for one large integer $N$. Among computably presented members of the Selberg class $\mathcal S$ with this functional equation, real coefficients and unit-circle Euler factors, the set of those having a zero in the box $U_h=\{\operatorname{Re}s>9/16,\ |\operatorname{Im}s|<h\}$ is $\Sigma^0_1$-complete (Theorem 4.1). Multiplying by powers of $L(s,\chi_{-4})$ gives the same for every degree $d\ge25$ (Corollary 4.3). The nonexistence of zeros in such a box, a local form of GRH, is therefore $\Pi^0_1$-complete. GRH itself is $\Pi^0_1$ for every computable member of $\mathcal S$ (Proposition 2.1). Whether it is $\Pi^0_1$-complete remains open. Any proof that it is would have to exhibit a member of $\mathcal S$ of positive degree that satisfies GRH (Remark 5.2).

## Results

| No. | Statement | Status |
|---|---|---|
| 1.2 | A computable presentation (coefficients, functional-equation data, explicit coefficient bound, polar data) computes $F$ on compact subsets of the open critical strip, uniformly. | PROVED |
| 2.1 | "Has a zero in a given open set $U\subset\{0<\sigma<1\}$" is $\Sigma^0_1$, and GRH is $\Pi^0_1$, uniformly on presentations. | PROVED |
| 2.2 | Selberg's diagonal and mixed orthogonality estimates are $\Sigma^0_2$ properties of presentations. | PROVED |
| 3.1 | Henriksson's family, made into a one-parameter family $t\mapsto F_t$ ($\lvert t\rvert\le1$) with one fixed functional equation. The family is holomorphic in $t$, satisfies $F_t(s)=\zeta(25s)(1-2tN^{9-16s})+O(N^{-5/2})$ uniformly, and is computable in $(t,n)$. | PROVED (relies on 2612.03876) |
| 4.1 | For $0<h\le\pi/(16\log N)$: "$F$ has a zero in $U_h$" is $\Sigma^0_1$-complete on degree-25 presentations with the fixed functional equation. | PROVED (relies on 2612.03876) |
| 4.3 | The same in every degree $d\ge25$. | PROVED |
| 4.4 | No algorithm decides local GRH in $U_h$; "no zero in $U_h$" is $\Pi^0_1$-complete. | PROVED |
| 5.1 | Stability: with the functional equation fixed and the coefficient bound uniform, coefficientwise convergence implies locally uniform convergence in the strip. Hence zero-freeness on a compact set is an open condition. | PROVED |
| 5.2 | GRH is $\Pi^0_1$-complete for some fixed functional equation of positive degree. | OPEN; obstruction stated |
| 6.1 | Selberg's diagonal property "$\exists n\in\mathbb Z:\ \langle F,F\rangle_x=n\log\log x+O(1)$" is $\Pi^0_1$-hard, and $\Sigma^0_2$-complete, on primitive degree-$d$ members for each $d\ge7$. | PARTIAL (missing: a computable choice of signs in Gu's sign lemma; §6) |
| 7.1 | Exact arithmetical or analytical level of primitivity and of automorphy for computable members. | OPEN |

Sources: Q. Gu, "Counterexamples to Selberg's orthogonality conjectures" (Zenodo record 25302608, also Hexagon 2612.02573; unrefereed December 2026 preprint), below **[Gu]**. A. Henriksson, "A counterexample to the generalized Riemann hypothesis for the full Selberg class" (Hexagon 2612.03876; unrefereed December 2026 preprint), below **[H]**. Theorem numbers for [H] follow its section counter: Theorem 1.1 is the theorem on $F_N$, and the paper has Lemma 2.1 (the operator $K$), Lemma 2.2 (the estimates for $T$), §3 (the Euler product and the contraction), §4 (the axioms), Lemma 5.1 (truncation) and Proposition 5.2 (the approximation $\zeta(25s)(1-N^{9-16s})$). [H] uses the short-interval prime estimate $\pi(x+x^{4/5})-\pi(x)\gg x^{4/5}/\log x$, which follows from Guth–Maynard, Ann. of Math. 203 (2026), Corollary 1.3. That estimate is unconditional and is used here in the same way.

---

## 1. Computable presentations

Write $s=\sigma+i\tau$. $\mathcal S$ is the Selberg class with the axioms of [H, §1.1]: coefficients, analytic continuation with a pole of order $m$ at most at $s=1$, functional equation $\Lambda(s)=\omega\overline{\Lambda(1-\bar s)}$ with $\Lambda(s)=Q^s\prod_{j=1}^r\Gamma(\lambda_js+\mu_j)F(s)$, and the Euler product. Put $\gamma(s)=Q^s\prod_j\Gamma(\lambda_js+\mu_j)$. Call $\Phi=(Q,(\lambda_j,\mu_j)_j,\omega)$ a *functional-equation datum*.

**Definition 1.1.** A *computable presentation* of $F\in\mathcal S$ is a finite object $e$ consisting of:

1. a program computing $n\mapsto a(n)$ as a uniformly computable sequence of complex numbers, meaning rational approximations to any requested precision;
2. rationals $C,A>0$ with $|a(n)|\le Cn^A$ for all $n$;
3. the integer $m$, and computable reals $Q,\lambda_j,\mu_j,\omega$ for which the functional equation holds;
4. computable values of the principal parts of $\Lambda$ at $s=1$ and $s=0$. These are vacuous when $m=0$.

$\mathcal S^{\rm c}_d$ is the promise class of correct presentations of members of degree $d$. $\mathcal S^{\rm c}_\Phi$ is the subclass with datum $\Phi$. A set $P$ of presentations is *$\Sigma^0_n$ on the promise* if some $\Sigma^0_n$ set $W$ satisfies $W\cap\mathcal S^{\rm c}=P$. It is *$\Sigma^0_n$-complete* if in addition every $\Sigma^0_n$ set many-one reduces to it by a computable map whose values lie in the promise class. The same conventions apply to $\Pi^0_n$.

Item 2 costs nothing: $a(n)\ll_\varepsilon n^\varepsilon$ gives such $C,A$ (for example $A=1$), and a presentation simply records one pair. Item 3 is part of the data because the theorems below hold with $\Phi$ fixed and known, which makes the hardness results stronger.

**Lemma 1.2 (evaluation). PROVED.** From $e\in\mathcal S^{\rm c}$ one can compute $F$ uniformly on every compact $K\subset\{0<\sigma<1\}$. Concretely, given $e$, a rational point $s\in K$ and a precision $2^{-k}$, one computes $F(s)$ to within $2^{-k}$. One also computes an explicit bound for $\sup_K|F|$ on any slightly larger compact set, which by Cauchy's estimate gives a modulus of continuity on $K$.

*Proof.* Let $\varphi(x)=\frac1{2\pi i}\int_{(c)}\gamma(w)x^{-w}\,dw$ for $x>0$ and any $c>0$. The integral is independent of $c>0$ because $\gamma$ is holomorphic in $\operatorname{Re}w>0$ (all poles of $\Gamma(\lambda_jw+\mu_j)$ have $\operatorname{Re}w\le0$, since $\operatorname{Re}\mu_j\ge0$) and decays exponentially in vertical strips by Stirling. Let $\tilde\varphi$ be the same with $\gamma$ replaced by $\bar\gamma(w)=\overline{\gamma(\bar w)}$. Put
$$
\Theta(x)=\sum_n a(n)\varphi(nx),\qquad \tilde\Theta(x)=\sum_n\overline{a(n)}\,\tilde\varphi(nx).
$$
The classical Hecke–Riemann argument gives, for all $s\ne0,1$,
$$
\Lambda(s)=\int_1^\infty\Theta(x)x^{s}\frac{dx}x+\omega\int_1^\infty\tilde\Theta(x)x^{1-s}\frac{dx}x+P(s).\tag{1.1}
$$
The ingredients are Mellin inversion for $\operatorname{Re}s>1$, the functional equation, and a contour shift justified by finite order and Phragmén–Lindelöf in vertical strips. Here $P(s)$ is the rational function made of the principal parts of $\Lambda$ at $0$ and $1$, which is item 4 of the presentation. A reference is M. Rubinstein, *Computational methods and experiments in analytic number theory*, LMS Lecture Notes 322 (2005), §3. For the family of §3 no general reference is needed: (1.1) with $P=0$ is [H, (theta) in §4].

Effectivity. For every $c>0$ and $x>0$,
$$
|\varphi(x)|,\ |\tilde\varphi(x)|\le G(c)x^{-c},\qquad G(c)=\frac1{2\pi}\int_{\mathbb R}|\gamma(c+iy)|\,dy .
$$
$G(c)$ is a computable real for rational $c$, since its integrand is computable with an explicit exponentially decaying majorant from Stirling's formula with explicit error. Take $c>A+2+\sup_K|s|$. Then for $x\ge1$:

- the tail of the series for $\Theta(x)$ beyond $n=M$ is at most $CG(c)x^{-c}\sum_{n>M}n^{A-c}$;
- the tail of the integral beyond $x=X$ is at most $CG(c)\zeta(c-A)\int_X^\infty x^{\sigma-c-1}dx$.

Both bounds are explicit. The finitely many remaining terms are integrals of computable functions over compact intervals. $\varphi$ itself is computable from its defining integral with the same tail bounds. This computes $\Lambda$ on $K$, and $F=\Lambda/\gamma$ with $\gamma$ computable and zero-free on $K$. The bound for $\sup|F|$ on a larger compact set comes from the same estimates. $\square$

## 2. Upper bounds

**Proposition 2.1. PROVED.** Let $U$ be an open subset of $\{0<\sigma<1\}$ that is a computable union of rational open rectangles.

- (a) $\{e\in\mathcal S^{\rm c}: F_e \text{ has a zero in } U\}$ is $\Sigma^0_1$ on the promise, uniformly in $U$.
- (b) GRH, meaning "$F_e(s)\ne0$ for $1/2<\sigma<1$", is $\Pi^0_1$ on the promise.

*Proof.* (b) is (a) with $U=\{1/2<\sigma<1\}$ followed by complementation. For (a), search over all closed rational rectangles $B\subset U$ and all precisions $k$ for a certificate of the following form.

- Using Lemma 1.2 and the modulus of continuity, the computation certifies $\min_{\partial B}|F|>2^{-k}$.
- On a partition of $\partial B$ fine enough that $F$ moves by less than $2^{-k}$ between consecutive points, the winding number of $F$ along $\partial B$ is at least $1$.

Every certificate is correct: if $|F|>2^{-k}$ on $\partial B$, the computed winding number equals the number of zeros in $B$ (argument principle).

Conversely, suppose $F$ has a zero $\rho\in U$. $F\not\equiv0$, because $F(\sigma)\to a(1)=1$ as $\sigma\to+\infty$. So zeros are isolated, and some small rational square $B\ni\rho$ inside $U$ has no zero on $\partial B$. Some $k$ then certifies it. $\square$

For a computable real $\alpha$ and rational $q$, "$\alpha\le q$" is $\Pi^0_1$. Put $\langle F,G\rangle_x=\sum_{p\le x}a_F(p)\overline{a_G(p)}/p$.

**Proposition 2.2. PROVED.** On presentations, each of the following is $\Sigma^0_2$ on the promise:

- $O_n(F)$: $\langle F,F\rangle_x=n\log\log x+O(1)$, for fixed $n$;
- $\exists n\in\mathbb Z\ O_n(F)$;
- $\langle F,G\rangle_x=O(1)$.

*Proof.* $O_n(F)$ is $\exists C\in\mathbb Q\ \forall x\in\mathbb N_{\ge3}\ \bigl[\,|\langle F,F\rangle_x-n\log\log x|\le C\,\bigr]$. The bracket is a $\Pi^0_1$ statement about a real computable uniformly in $(x,n)$, so $O_n(F)$ is $\Sigma^0_2$. A further existential number quantifier keeps $\Sigma^0_2$, and the mixed case is identical. $\square$

## 3. A one-parameter family with a fixed functional equation

Use the notation of [H, §2–§3]. $N$ is a large integer, $R=N^{-1}$, $Y=N^{25}$ and $r_n=n^{1/25}/N^2$. The weighted sequence norm is $\|z\|=\sum|z_n|n^{-3/5}$, the measure norm is $\|\mu\|_w=\int r^{-15}d|\mu|$, and $V(z)=\sum z_n\delta_{r_n}$. $D$ is the prime-averaging operator, $K=\mathcal F(I-D)$, and $V(Tz)=-D(I+K)^{-1}V(z)$. For $\|c\|\le1/8$ supported on primes, $B_p(c)=c_pe_p-c_pe_{p^{24}}+e_{p^{25}}$, $a(c)=\prod_p\sum_{j\ge0}B_p(c)^j$ and $U(c)=a(c)-e_1-c$.

All of this is used for **complex** sequences and complex measures. The proof of [H, Lemma 2.1] bounds the kernel $|k(r,t)|$ pointwise, so $\|K\|=O(N^{-5})$ holds for complex measures with the total-variation norm. $D$ is a positive averaging operator, so $\|D\mu\|_w\le\|\mu\|_w$ also holds. The estimates of [H, Lemma 2.2] and the bounds on $U$ in [H, §3.1] are norm estimates in the Banach algebra and hold verbatim for complex entries.

Fix $N$ so large that every "for large $N$" statement of [H] holds and the error constants below are less than $1/4$. Let $\mathcal P$ be the first $2N^9$ primes in $(N^{16},N^{16}+N^{64/5}]$. There are enough of them by the prime estimate, and $\mathcal P\subset(N^{16},Y)$. For $t\in\mathbb C$ with $|t|\le1$ put
$$
v_t=-t\sum_{p\in\mathcal P}e_p,\qquad \|v_t\|\le2N^9N^{-48/5}|t|=2N^{-3/5}|t|\le\tfrac1{40}.
$$

**Proposition 3.1. PROVED (on the basis of [H]).**

**(a)** For $|t|\le1$ the map $\mathcal M_t(u)=T\bigl(e_1+v_t+U(v_t+u)\bigr)$ is a contraction with constant $64/189$ of the closed ball $\{\|u\|\le1/10\}$ of complex sequences supported on primes $>Y$. Its fixed point $u(t)$ gives
$$
a(t)=a\bigl(v_t+u(t)\bigr)=e_1+c(t)+U(c(t)),\qquad c(t)=v_t+u(t).
$$
The map $t\mapsto a(t)$ is holomorphic on $|t|<1$ with values in the weighted sequence space, and it is real for real $t$.

**(b)** For real $t\in[-1,1]$, $F_t(s)=\sum_na(n;t)n^{-s}$ is an entire member of $\mathcal S$ of degree $25$ with real coefficients and Euler factors $1/P_{c_p}(p^{-s})$, all of whose roots lie on the unit circle. Here $P_c(X)=1-cX+cX^{24}-X^{25}$. Its functional equation is the fixed datum
$$
\Phi_N:\qquad \Lambda_t(s)=(N^4/\pi)^{25s/2}\Gamma(25s/2)F_t(s)=\Lambda_t(1-s).
$$
Moreover $|a(n;t)|\le d_{25}(n)\le n^{\log_225}$.

**(c)** Let $\mathcal B'=[11/20,3/5]\times[-3,3]$ and $A_N(s)=(N^4/\pi)^{25s/2}\Gamma(25s/2)$. Put
$$
\Phi(t,s)=A_N(s)^{-1}\sum_na(n;t)\,g_s(r_n),\qquad g_s(r)=\int_1^\infty e^{-\pi xr^2}\bigl(x^{25s/2}+x^{25(1-s)/2}\bigr)\frac{dx}x .
$$
Then $\Phi(t,s)=F_t(s)$ for real $t$, $\Phi(\cdot,s)$ is holomorphic on $|t|<1$, and uniformly for $|t|\le1$ and $s\in\mathcal B'$
$$
\Phi(t,s)=\zeta(25s)\bigl(1-2tN^{9-16s}\bigr)+E(t,s),\qquad |E(t,s)|\le C_0N^{-5/2}.\tag{3.1}
$$

**(d)** For real $|t|\le1$ and $\sigma\ge3/5$ one has $|F_t(s)-1|<1$. In particular $F_t$ has no zeros there, at any height.

**(e)** The maps $(t,n)\mapsto a(n;t)$ on $[-1,1]\times\mathbb N$ and $(t,s)\mapsto F_t(s)$ on $[-1,1]\times\mathcal B'$ are computable. They are also Lipschitz in $t$ with explicit constants.

*Proof.*

**(a) The contraction.** [H, §3.2] proves the ball and contraction bounds for $v$ with $\|v\|\le1/40$, using only that norm bound. Its bounds read $\|\mathcal M(u)\|\le\frac1{63}+\frac{64}{63}\bigl(\frac1{40}+\frac{21}{1000}\bigr)<\frac1{10}$ and $\operatorname{Lip}\le\frac{64}{189}$. The support of $v$ plays no role there, and the bounds are norm bounds valid for complex entries.

**(a) Holomorphy.** Each factor $\sum_jB_p(c)^j$ is a norm-convergent power series in the single coordinate $c_p$. By the estimates of [H, §3.1], with $b$ slightly enlarged, the product over $p$ converges uniformly on the open ball $\|c\|<1/7$, which contains the closed ball of radius $1/8$. A locally uniform limit of holomorphic maps between complex Banach spaces is holomorphic, so $U$ is holomorphic there. $T$ is bounded and complex-linear. Hence $(t,u)\mapsto\mathcal M_t(u)$ is jointly holomorphic, and so is each iterate $u_k(t)=\mathcal M_t(u_{k-1}(t))$ with $u_0=0$. The $u_k$ converge uniformly with ratio $64/189$, so $u(t)$ is holomorphic. For real $t$ every operation preserves real sequences.

**(b).** This is [H, §3.2 and §4] verbatim, with one point to check: $|c_p|\le1$ at every prime. For $p\in\mathcal P$ we have $c_p=-t$, because $u$ is supported on primes $>Y$ and $\mathcal P\subset(N^{16},Y)$. Elsewhere $|c_p|=|u_p|\le\frac12\|z\|\le\frac12\bigl(1+\frac1{40}+\frac{21}{1000}\bigr)<1$ by [H, Lemma 2.2]. The identity $\mathcal F V(a)=V(a)$ follows from [H, (fixed)] exactly as there, and [H, §4] then gives the Selberg axioms with the stated datum and root number $1$. The roots lie on the unit circle by [H, §3], since $|c_p|\le1$ and $c_p$ is real.

**(c).** For real $t$, $\Phi=F_t$ is [H, (theta) and §5]: $\Lambda_N(s)=\int g_s\,dV(a)$. The map $a\mapsto\sum_na(n)g_s(r_n)$ is a bounded linear functional, because $\sup_rr^{15}|g_s(r)|\ll1$ on $\mathcal B'$ (proof of [H, Lemma 5.1]) and hence $\bigl|\sum_n a(n)g_s(r_n)\bigr|\ll N^{30}\|a\|$. Composed with the holomorphic $a(t)$, this gives holomorphy in $t$.

For (3.1), repeat [H, Lemma 5.1 and Proposition 5.2] with three changes.

- **Complex $t$.** The proofs use only the identity $V(a)=(I-D)V(z)+DK(I+K)^{-1}V(z)$, which is algebra; the bound $\|z\|\ll1$; [H, Lemma 2.1]; and the explicit coefficients below $Y$. All of these hold for $|t|\le1$.
- **Coefficients below $Y$.** They are now $a(k^{25})=1$ for $k<N$ and $a(pk^{25})=-t$ for $p\in\mathcal P$ and $k<(Y/p)^{1/25}$. The coefficient of $X$ in $1/P_{-t}$ is $-t$, and $p^2>Y$. With $|\mathcal P|=2N^9$ and $p/N^{16}=1+O(N^{-16/5})$, the main term becomes $\zeta(25s)\bigl(1-t\sum_{p\in\mathcal P}p^{-s}\bigr)$ with $\sum_{p\in\mathcal P}p^{-s}=2N^{9-16s}+O(N^{9-16\sigma-16/5})$.
- **Range of $\sigma$ extended from $[11/20,23/40]$ to $[11/20,3/5]$.** Every exponent in [H, §5] still has the right sign:
  - in Lemma 5.1, for $r<1$, $r^{15}r^{-25\sigma}\le1$ needs only $25\sigma\le15$;
  - $r^{10-25\sigma}\le R^{10-25\sigma}$ for $r\ge R$ needs $\sigma\ge2/5$;
  - the total error is $O(N^{25-50\sigma}+N^{10-25\sigma})\le O(N^{-5/2})$ for $\sigma\ge11/20$;
  - in Proposition 5.2, $25(1-\sigma)>1$ holds for $\sigma\le3/5$;
  - the exponent $43-84\sigma\le-16/5$ holds for $\sigma\ge11/20$;
  - the tails $N^{1-25\sigma}$ and $N^{9-16\sigma+(9/25)(1-25\sigma)}$ decrease in $\sigma$.

  The factor $2$ in $|\mathcal P|$ changes only constants.

**(d).** For $\sigma\ge3/5$, $|F_t(s)-1|\le\sum_{n\ge2}|a(n)|n^{-3/5}=\|a-e_1\|\le\|c\|+\|U(c)\|\le\frac1{40}+\frac1{10}+\frac{21}{1000}<1$.

**(e).** The weighted sequence space, with finitely supported rational sequences as dense set, is a computable Banach space. So is the closed subspace of measures generated by atoms at the radii $r_n$ together with $L^1(r^{-15}dr)$. Both $K$ and $D$ map that subspace into itself: $K$ maps atoms and $L^1$ functions to $L^1$ functions, and $D$ maps everything to atoms at prime radii.

- $K\delta_r$ has the density $A\,t^{24}\bigl(J(rt)-\int J(ut)\,dD_r(u)\bigr)$. Here $J$ is the computable entire function of [H, Lemma 2.1], and $D_r$ is a finite average over the primes in an explicit window, found by search; one exists by the prime estimate. The explicit majorant in the proof of [H, Lemma 2.1] gives computable tail bounds.
- On $L^1$ functions, $K$ and $D$ act by integrals against computable kernels and window indicators.
- $\|D\|\le1$ and $\|K\|\le1/64$, so $(I+K)^{-1}=\sum_j(-K)^j$ is computable with explicit truncation error. Hence $T$ is a computable bounded operator.
- $U$ is computable on finitely supported $c$: finitely many geometric series in $B_p$, each with $\|B_p\|<b<1$, so the tail is at most $b^J/(1-b)$. $U$ extends to the ball by its Lipschitz bound $1/3$ [H, (Uestimate)].
- The fixed point is the limit of $\mathcal M_t^k(0)$ with error at most $(64/189)^k\cdot\frac{189}{125}\cdot\frac1{10}$. The parameter enters through $v_t$, which is Lipschitz in $t$, so $\|a(t)-a(t')\|\le L_0|t-t'|$ with $L_0$ explicit.
- Coordinates satisfy $|a(n)-a'(n)|\le n^{3/5}\|a-a'\|$.
- $F_t(s)$ is the bounded functional of (c) applied to $a(t)$. The function $g_s$ is computable with the explicit bound $\sup r^{15}|g_s|$, and $A_N$ is computable and zero-free on $\mathcal B'$.

$\square$

## 4. Main theorem

Let $h_0=\pi/(16\log N)$, and for $0<h\le h_0$ let $U_h=\{s:\sigma>9/16,\ |\tau|<h\}$.

**Lemma 4.2. PROVED.** Let $t\in[1/4,3/4]$ and $\mathcal R=(11/20,3/5)\times(-h_0,h_0)$. Then:

1. $F_t$ has exactly one zero $x(t)$ in $\mathcal R$, counted with multiplicity. It is real and simple.
2. $F_t<0$ on $[11/20,x(t))$ and $F_t>0$ on $(x(t),3/5]$.
3. The zeros of $F_t$ in $U_h$ are $\{x(t)\}$ if $x(t)>9/16$, and there are none otherwise.

*Proof.* Let $m_t(s)=\zeta(25s)(1-2tN^{9-16s})$. For $\sigma\ge11/20$ we have $|\zeta(25s)|\ge1-\sum_{n\ge2}n^{-13.75}>\frac12$. Bound $|1-2tN^{9-16s}|$ on $\partial\mathcal R$ side by side:

- **On $\tau=\pm h_0$:** $N^{-16i\tau}=e^{\mp i\pi}=-1$, so the factor equals $1+2tN^{9-16\sigma}\ge1$.
- **On $\sigma=11/20$:** the factor is at least $2tN^{1/5}-1\ge N^{1/5}/2-1\ge1$.
- **On $\sigma=3/5$:** the factor is at least $1-2tN^{-3/5}\ge\frac12$.

So $|m_t|\ge\frac14>C_0N^{-5/2}\ge|F_t-m_t|$ on $\partial\mathcal R$ by (3.1). By Rouché, $F_t$ and $m_t$ have equally many zeros in $\mathcal R$.

$\zeta(25s)\ne0$ there. The equation $1-2tN^{9-16s}=0$ means $s=x_0(t)+2\pi ik/(16\log N)$ with $x_0(t)=\frac9{16}+\frac{\log 2t}{16\log N}$. Only $k=0$ satisfies $|\tau|<h_0$. Since $|\log2t|\le\log2$, the point $x_0(t)$ lies in $(11/20,3/5)$ for large $N$, and the zero is simple. So $F_t$ has exactly one zero in $\mathcal R$. Real coefficients give $F_t(\bar s)=\overline{F_t(s)}$, so this zero is real.

At the endpoints, $F_t(11/20)\le\zeta(13.75)(1-N^{1/5}/2)+\frac14<0$ and $F_t(3/5)\ge\frac14>0$. Together with uniqueness and simplicity of the zero this gives the sign pattern.

Finally $U_h\subset(\mathcal R\cap\{\sigma>9/16\})\cup\{\sigma\ge3/5\}$, and the second set is zero-free by Proposition 3.1(d). $\square$

Define $\phi(t)=F_t(9/16)$ for real $t$ near $[1/4,3/4]$. By Lemma 4.2, for $t\in[1/4,3/4]$:
$$
F_t\text{ has a zero in }U_h\iff x(t)>9/16\iff\phi(t)<0 .\tag{4.1}
$$
By (3.1), $\phi(1/4)=\zeta(225/16)\cdot\frac12+O(N^{-5/2})>0$ and $\phi(3/4)=-\zeta(225/16)\cdot\frac12+O(N^{-5/2})<0$.

**Theorem 4.1. PROVED (on the basis of [H] and Guth–Maynard).** For every $0<h\le h_0$, the set
$$
Z_h=\{e\in\mathcal S^{\rm c}_{\Phi_N}: F_e \text{ has a zero in } U_h\}
$$
is $\Sigma^0_1$-complete. More precisely:

- (i) $Z_h$ is $\Sigma^0_1$ on the whole promise class $\mathcal S^{\rm c}$.
- (ii) There is a computable map $M\mapsto e_M$ from Turing machines to presentations such that each $e_M$ presents some $F_{t_M}$ of Proposition 3.1(b), with $t_M\in[1/4,3/4]$, and $M$ halts on empty input iff $F_{t_M}$ has a zero in $U_h$.

*Proof.* (i) is Proposition 2.1(a). Note that $U_h$ is a rational box if $h$ is rational, and in general a computable union of rational rectangles.

(ii) The steps are as follows.

1. **The last crossing $t^*$.** Let $t^*=\max\{t\in[1/4,3/4]:\phi(t)\ge0\}$. This is the maximum of a nonempty closed set. Since $\phi(3/4)<0$, continuity gives $t^*<3/4$, $\phi(t^*)=0$ and $\phi<0$ on $(t^*,3/4]$.
2. **$t^*$ is isolated.** $\phi(t)=\Phi(t,9/16)$ is the restriction to real $t$ of a holomorphic function on $|t|<1$ (Proposition 3.1(c)). It is not identically zero, since $\phi(1/4)>0$. Hence its zeros in $[1/4,3/4]$ are isolated.
3. **$t^*$ is computable.** Choose rationals $\alpha<t^*<\beta$ such that $t^*$ is the only zero of $\phi$ on $[\alpha,\beta]$. $\phi$ is computable by Proposition 3.1(e). A unique zero of a computable continuous function on a rational interval is computable: to locate it within $2^{-k}$, search for a rational interval $I$ of length $<2^{-k}$ for which $\min_{[\alpha,\beta]\setminus I^\circ}|\phi|>0$ is certified. This search is a $\Sigma^0_1$ search and succeeds. The choice of $\alpha$ and $\beta$ is non-uniform, but the reduction only needs $t^*$ to be one fixed computable real.
4. **The reduction.** Fix a rational $\eta>0$ with $t^*+\eta<3/4$. Let $t_M=t^*+\eta2^{-k}$ if $M$ halts at step $k$, and $t_M=t^*$ if it never halts. $t_M$ is computable uniformly in $M$: to approximate it within $2^{-j}$, run $M$ for $j$ steps; if $M$ has not halted, $t_M\in[t^*,t^*+\eta2^{-j}]$. By Proposition 3.1(e), $e_M$ consists of the program $n\mapsto a(n;t_M)$, the bound $|a(n)|\le n^{\log_225}$, $m=0$ and the datum $\Phi_N$. This is computable in $M$ and lies in $\mathcal S^{\rm c}_{\Phi_N}$ by Proposition 3.1(b).
5. **Correctness.** If $M$ halts, then $t_M\in(t^*,3/4]$, so $\phi(t_M)<0$ and by (4.1) there is a zero in $U_h$. If $M$ never halts, then $\phi(t^*)=0$, so $x(t^*)=9/16\notin U_h$ and $F_{t^*}$ has no zero in $U_h$.

$\square$

**Corollary 4.3 (every degree $d\ge25$). PROVED.** Fix $d\ge25$. There is $h_1>0$ such that for $0<h\le\min(h_0,h_1)$ the analogue of Theorem 4.1 holds in $\mathcal S^{\rm c}_{\Phi}$ with
$$
\Phi=\Phi_N\cdot\bigl((4/\pi)^{s/2}\Gamma(\tfrac{s+1}2)\bigr)^{d-25},
$$
using the functions $G_t=F_t\,L(s,\chi_{-4})^{d-25}$. Here $\chi_{-4}$ is the nontrivial character modulo $4$.

*Proof.* $\mathcal S$ is closed under products, and degrees and data multiply, so $G_t\in\mathcal S$ has degree $d$, real coefficients and the fixed datum $\Phi$. It suffices to see that $L=L(s,\chi_{-4})$ has no zeros in $\overline{U_{h_1}}$. For $\sigma\ge2$, $|L(s)-1|\le\sum_{n\ge3}n^{-2}<1$. For real $\sigma>0$, $L(\sigma)=\sum_{k\ge0}\bigl((4k+1)^{-\sigma}-(4k+3)^{-\sigma}\bigr)>0$. So $L$ has no zero on $[9/16,2]$, and by continuity and compactness none on $[9/16,2]\times[-h_1,h_1]$ for some $h_1>0$. Then $G_t$ has a zero in $U_h$ iff $F_t$ does. Presentations of $G_t$ are computable from those of $F_t$ by Dirichlet convolution, with coefficient bound $n^{\log_2 d}$. $\square$

**Corollary 4.4. PROVED.** For each $d\ge25$ there is a box $U_h$, at distance $1/16$ to the right of the critical line and touching the real axis, with the following properties:

- No algorithm decides, for a computable presentation of $F\in\mathcal S$ of degree $d$, even with the functional equation fixed and given, whether $F$ satisfies GRH inside $U_h$.
- "No zero in $U_h$" is $\Pi^0_1$-complete.
- The real number $\beta_h(F)=\sup\{\operatorname{Re}\rho:F(\rho)=0,\ |\operatorname{Im}\rho|<h,\ \operatorname{Re}\rho>1/2\}$ is lower semicomputable from a presentation, but not computable from it uniformly.

*Proof.* The first two statements are immediate from Theorem 4.1 and Corollary 4.3. For the third: zeros are found by Proposition 2.1, which gives lower semicomputability. Within the family, $\beta_h=9/16$ when $M$ never halts and $\beta_h>9/16$ when it halts. $\square$

## 5. Stability, and why GRH itself is not reached

**Proposition 5.1. PROVED.** Fix a datum $\Phi$. Let $F_k,F\in\mathcal S$ be entire with datum $\Phi$, with $|a_k(n)|\le Cn^A$ for all $k,n$ and $a_k(n)\to a(n)$ for every $n$. Then $F_k\to F$ uniformly on compact subsets of $\{0<\sigma<1\}$.

Consequently, if $F$ has no zero on a compact set $K$ in the strip, then $F_k$ has no zero on $K$ for all large $k$ (Hurwitz). Zero-freeness on compact sets is an open condition.

*Proof.* In (1.1) with $P=0$, the integrands $\Theta_k(x)x^s$ converge pointwise. They are dominated by $CG(c)\zeta(c-A)x^{\sigma-c-1}$ uniformly in $k$ and in $s\in K$, by the estimates in the proof of Lemma 1.2. Dominated convergence gives $\Lambda_k\to\Lambda$ uniformly on $K$, and $\gamma$ does not depend on $k$. $\square$

**Remark 5.2 (status of GRH-completeness: OPEN).**

1. If GRH were undecidable on $\mathcal S^{\rm c}_\Phi$, then some member with datum $\Phi$ would satisfy GRH. Otherwise "no" would be a correct decision procedure. No member of $\mathcal S$ of positive degree is currently known to satisfy GRH: for $\zeta^d$ this is RH, and the constructions of [Gu] and [H] give no control near $\sigma=1/2$. So any unconditional proof that GRH is $\Pi^0_1$-complete must in passing prove GRH for some function of positive degree.
2. By Proposition 5.1, a reduction of the kind used in Theorem 4.1 for GRH needs a GRH member $F_\infty$ that is an effective coefficientwise limit of violators $F_k$, with fixed datum. The off-line zeros of the $F_k$ must then accumulate only at the boundary of the strip or escape to infinity. In the family of §3 the zeros stay at bounded height and at distance about $1/16$ from the line. The approximation (3.1) degenerates as $\sigma\to1/2$ (error $N^{25-50\sigma}$) and gives no control for large $|\tau|$. This is why only local statements are obtained.

## 6. Orthogonality (PARTIAL)

**Proposition 6.1. PARTIAL.** Fix $d\ge7$. Assume (S) below. Then:

- (i) Among computable presentations of primitive entire members of $\mathcal S$ of degree $d$ with one fixed datum, the property $\exists n\in\mathbb Z:\ \langle F,F\rangle_x=n\log\log x+O(1)$ is $\Pi^0_1$-hard.
- (ii) If (S) holds uniformly in $v$, the property is $\Sigma^0_2$-complete, and so is $\langle F,F\rangle_x=\log\log x+O(1)$.

(S): Gu's construction in the proof of [Gu, Theorem 2.1 ("prescription")] can be carried out with a computable sign sequence $(\epsilon_p)$ satisfying the conclusions of Gu's sign lemma ([Gu, §4, "Choosing the signs"]). The rest of the construction must also be computable with explicit tails: the prime set $\mathcal B_0$, the function $V$ of [Gu, §3] and the operators $E,U,K_{p,\lambda}$ of [Gu, §5–§6]. For (ii), all of this must be uniform in the prescribed function $v$ with values in $\{0,1\}$.

*Proof under (S).* [Gu, (constant) in §2.2] gives, uniformly for real $t\in[0,d]$,
$$
\langle F_{1,t},F_{1,t}\rangle_x=t^2\log\log x+O_d(1).
$$
The functions are primitive [Gu, §7], and one sign sequence serves all $t$ [Gu, §4].

For (i), use $t_M=1+2^{-k}$ if $M$ halts at step $k$ and $t_M=1$ otherwise. The property then holds iff $t_M^2\in\mathbb Z$ iff $M$ never halts.

For (ii), reduce FIN $=\{e:W_e\text{ finite}\}$, which is $\Sigma^0_2$-complete. Choose consecutive intervals of primes $I_n$ with $\sum_{p\in I_n}1/p\in[1,2]$, separated so that the number of blocks below $x$ is $O(\sqrt{\log\log x})$. Let $v_e=0$ on $I_n$ if a new element enters $W_e$ at stage $n$, and $v_e=1$ elsewhere. By [Gu, Theorem 2.1], with $t=1$,
$$
\langle F,F\rangle_x=\log\log x-R_e(x)+O(1),\qquad R_e(x)=\sum_{p\le x,\ v_e(p)=0}\frac1p .
$$
If $W_e$ is finite, $R_e$ is bounded and $n_F=1$. If $W_e$ is infinite, $R_e\to\infty$ while $R_e=O(\sqrt{\log\log x})$, so no integer $n$ works. The upper bound is Proposition 2.2. $\square$

*What is missing.* The sign lemma is proved probabilistically. The good sign sequences form a $\Pi^0_1$ class of positive measure, and such a class need not contain a computable member. A derandomisation by conditional expectations, with explicit conditional moment bounds for the blocks not yet fixed, appears feasible but has not been written out. For (ii) it is also needed uniformly in $v$. This step, and an audit of the computability of Gu's operators with explicit tails, are the missing steps.

A side observation. Every member produced by the contraction of [H] satisfies $\sum_p|a(p)|^2/p<\infty$, because $|c_p|\le1$ and $\sum_p|c_p|p^{-3/5}<\infty$. So $n_F=0$ for these functions. Thus the family of §3 violates Selberg's diagonal conjecture as well, but contains no orthogonality information that could be used for a reduction.

## 7. Primitivity and automorphy (OPEN)

"$F$ is not primitive" says there exist $G,H\in\mathcal S\setminus\{1\}$ with $F=GH$, which is $\Sigma^1_1$ at face value. We found no argument that such a factor of a computable $F$ is computable, or even arithmetical, in $F$. Compactness fails because the factors need not satisfy a uniform Ramanujan bound.

Gu's oscillatory criterion ([Gu, §3, "An oscillatory sum detecting primitivity"]) gives an arithmetical sufficient condition for primitivity. That condition is $\operatorname{Re}\sum a(n)\phi_X(n)\ge cX^{1-\tau}$ for all large $X$, which is $\Sigma^0_2$. It is not a characterisation.

"$F$ is automorphic" quantifies over cuspidal automorphic representations, a countable set that is not effectively enumerable. The exact levels of both properties are OPEN.

The analogy with the repository notes HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete (an analytical-hierarchy completeness) and ManinGanzOrdinaryIsomorphism (a c.e.-universal equivalence relation) suggests asking whether isomorphism of computable members of $\mathcal S$ is c.e.-universal. Isomorphism here means equality up to a shift $s\mapsto s+i\theta$. Equality of two presentations is $\Pi^0_1$ and existence of a shift is $\Sigma^1_1$ at face value. We have no result here, and the two notes are not used as inputs in any proof above.

---

## What is new relative to the sources

- **1.2 and 2.1–2.2:** the computability model and the arithmetical upper bounds. These are standard in flavour, but neither [Gu], [H] nor the paper of Hexagon 2612.03803 discusses decidability.
- **3.1:** the parametrisation $t\mapsto F_t$ with a fixed functional equation, holomorphy in $t$ via the holomorphic contraction, the extension of [H]'s approximation to complex $t$ and to $\sigma\le3/5$, zero-freeness in $\sigma\ge3/5$, and computability. [H] treats only $t=1$, with $N$ varying and therefore a varying conductor.
- **4.1, 4.3, 4.4:** new. The sources contain no undecidability or completeness statements. The use of the last crossing $t^*$ of an analytic family, to put the limit instance exactly on the boundary of the box, is the new idea.
- **5.1 and 5.2:** a new explanation of why the counterexample constructions cannot by themselves give $\Pi^0_1$-completeness of GRH.
- **6.1:** a new reduction scheme from Gu's prescription theorem to $\Sigma^0_2$-completeness of Selberg's orthogonality. It is partial.

No step of [H] used here looked wrong on checking. One minor comment: the numerical constants of [H, §3] are norm bounds and remain valid for complex parameters, which [H] does not need but this report does.

## Enumeration-only data

The program `sanity.cpp` (C++17, `g++ -O2`) was run in under one second. It is a sanity check only, not a proof.

- $\sum_{n\ge2}n^{-13.75}=7.29\cdot10^{-5}$, consistent with $|\zeta(25s)|>\frac12$ for $\sigma\ge11/20$.
- $\min|L(s,\chi_{-4})|$ on $[9/16,2]\times[-0.2,0.2]$ is about $0.6849$, attained at $s=9/16$. So $h_1=0.2$ is numerically plausible in Corollary 4.3; the proof only uses $h_1>0$. As a check of the evaluator, $L(1,\chi_{-4})$ was recovered as $\pi/4$ to $8$ digits.

## Open questions

1. **GRH completeness.** Is there a datum $\Phi$ of positive degree for which GRH on $\mathcal S^{\rm c}_\Phi$ is $\Pi^0_1$-complete? By Remark 5.2 this requires a member satisfying GRH that is an effective limit of violators. Is it implied by RH, through some family accumulating at $\zeta^d$?
2. **Global boxes.** Can $U_h$ be replaced by the half-strip $\{\sigma>c\}$ at all heights, for some $c\in(1/2,9/16)$?
   - Heuristic: for the base functions of §3 the corrections satisfy $u_p\asymp p^{-1/2+1/(2d)}$ up to $N$-dependent factors. This would make the Euler product absolutely convergent and zero-free for $\sigma>1/2+1/(2d)=13/25$ at every height.
   - Precise question: is $|u_p|\ll_N p^{-12/25+\varepsilon}$ for the contraction of [H]? An affirmative answer would make "a zero with $\operatorname{Re}s>c$" $\Sigma^0_1$-complete for $13/25<c<9/16$ along the lines of Theorem 4.1, provided zero-freeness for $\sigma>\max(13/25,x(t))$ is also shown.
3. **Degrees below 25.** Does Theorem 4.1 hold in degrees $7\le d<25$, using Gu's constructions, or for the real degrees $d>60/13$ of Hexagon 2612.03803?
4. **Orthogonality.** Is Gu's sign lemma effective, uniformly in $v$? If so, diagonal orthogonality "$\exists n$" is $\Sigma^0_2$-complete on primitive members (Proposition 6.1). What is the level of mixed orthogonality for pairs that are known to be distinct primitives?
5. **Primitivity and automorphy.** What are the exact levels of "primitive" and "automorphic" for computable members of $\mathcal S$? Is either one non-arithmetical?
