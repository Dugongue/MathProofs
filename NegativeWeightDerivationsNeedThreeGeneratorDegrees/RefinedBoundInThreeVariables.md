# A refined bound in three variables

Notation is that of [The descent inequality, and negative derivations in characteristic p](DescentAndPositiveCharacteristic.md), cited as [D].

The source preprint [S] asks whether, in characteristic $0$, $\alpha(I) > (\mu(I) - n + 1)(W - g)$ implies $\operatorname{Der}_k(A)_{<0} = 0$. For monomial ideals and for $n = 2$ this follows from [S], and [S] shows the threshold would be sharp for every $n$. We prove the following stronger statement for $n = 3$, and also in characteristic $p$ under $(\mathrm H_s)$.

### Theorem 1 (three variables)

Let $n = 3$, let $I \subseteq \mathfrak m$ be homogeneous and $\mathfrak m$-primary, and let $s \ge 1$. Assume $(\mathrm H_s)$: $\operatorname{char} k = 0$, or $\operatorname{char} k = p$ with $\beta(I) < ps$. If $\operatorname{Der}_k(P/I)_{-s} \ne 0$, then
$$\alpha(I) \le (\mu(I) - 2)(W - s).$$

### Corollary 2

Let $n = 3$, and let $\operatorname{char} k = 0$ or $\operatorname{char} k = p > \beta(I)$. If $\alpha(I) > (\mu(I) - 2)(W - g)$, then $\operatorname{Der}_k(P/I)_{<0} = 0$. So the question of [S] has a positive answer for $n = 3$.

*Proof.* If $\operatorname{Der}_{-s} \ne 0$ then $g \mid s$ by [D], Theorem 1.6(d), so $W - s \le W - g$. Now apply Theorem 1. ∎

### Proposition 3 (sharpness)

For every $W \ge 2$, every $1 \le s < W$ and every $\mu \ge 4$, the bound of Theorem 1 is attained in characteristic $0$. Put $e = W - s$, $r = \mu - 2 \ge 2$ and $N > re$, and take weights $(W, 1, 1)$ on $k[x,y,z]$. Then
$$I = (x^r,\ x^{r-1}y^e,\ \dots,\ xy^{(r-1)e},\ y^{re},\ z^N)$$
has $\mu(I) = r + 2$, $\alpha(I) = re = (\mu - 2)(W - s)$, and $0 \ne y^e\partial_x \in \operatorname{Der}_k(P/I)_{-s}$.

*Proof.* The $r + 2$ monomials are pairwise non-divisible, and the ideal is $\mathfrak m$-primary. The degrees $(r - \ell)W + \ell e$ decrease in $\ell$ because $W > e$, and $N > re$, so $\alpha = re$. $D = y^e\partial_x$ has weight $-s$. It sends $x^{r - \ell}y^{\ell e}$ to $(r - \ell)x^{r - \ell - 1}y^{(\ell + 1)e} \in I$ and kills $z^N$. Finally $D(x) = y^e \notin I$ because $r \ge 2$. ∎

### Theorem 4 (one moved direction, any $n \ge 3$)

Let $n \ge 3$, assume $(\mathrm H_s)$, and let $D$ be a lift of a nonzero element of $\operatorname{Der}_k(P/I)_{-s}$. Suppose that in suitable graded coordinates $D = u\,\partial_{x_1}$ with $u \in k[x_2,\dots,x_n]$. Then $\alpha(I) \le (\mu(I) - 2)(W - s)$.

For $n \ge 4$ not every negative derivation has this form; see Theorem 3.1 of [Equality cases of the descent bound](EqualityCases.md).

## Proof of Theorems 1 and 4

Let $D$ be a lift of $0 \ne \delta \in \operatorname{Der}_{-s}$. By [D], Theorem 1.6(b), $D(\mathfrak m) \subseteq \mathfrak m$. Suppose that $\alpha > (\mu - 2)(W - s)$; we derive a contradiction. We use the notation $\Phi$, $b_j$, $\lambda$, $a(f)$ and the defect from [D], Lemmas 1.2 and 1.3. By [D], Lemma 0.1(c), $\mu \ge n \ge 3$.

**Step 1 (the chain is long).** By [D], Theorem 1.6(a), there is a chain with $r \le \tau - 1 \le \mu - 1$ steps and $\alpha \le r(1/\lambda - s) \le r(W - s)$, using $1/\lambda \le W$. Our assumption therefore forces $r = \mu - 1$. Hence $\tau = \mu$, so all generator degrees are distinct, and $(\mu - 1)(1/\lambda - s) > (\mu - 2)(W - s)$, that is
$$\frac1\lambda > \frac{(\mu - 2)W + s}{\mu - 1}.$$

**Step 2 (one moved variable; needed only for Theorem 1).** For every $j$,
$$b_j \le \lambda w_j \le \lambda W < \frac{(\mu - 1)W}{(\mu - 2)W + s} \le 2,$$
where the last inequality is equivalent to $0 \le (\mu - 3)W + 2s$. So $b_j \le 1$, that is $D^2x_j = 0$, for all $j$. A variable $z$ of least weight is unmoved, since $D(z) \in \mathfrak m \cap P_{w_z - s} = 0$. So at most two variables are moved.

Suppose two variables $x, y$ are moved, with $w_x \ge w_y$. $D(y)$ is a nonzero element of $\mathfrak m$ of weight less than $w_y \le w_x$, so $D(y) = c' z^b$ with $c' \ne 0$ and $b \ge 1$; in particular $w_y > s$. $D(x)$ has weight less than $w_x$, so $D(x) = \sum_m p_m(z)\,y^m$. Then
$$0 = D^2x = \sum_m m\,p_m(z)\,y^{m-1}c'z^b .$$
Each $m$ occurring here satisfies $m < p$ in characteristic $p$: indeed $m w_y \le w_x - s < ps - s$ and $w_y > s$ give $m < p - 1$. Hence $p_m = 0$ for $m \ge 1$, and $D(x) = cz^a$ with $c \ne 0$. Comparing weights, $a w_z = w_x - s \ge w_y - s = b w_z$, so $a \ge b$. Put $x' = x - (c/c')z^{a-b}y$. It is homogeneous of weight $w_x$, and $D(x') = 0$. In the coordinates $(x', y, z)$ exactly one variable is moved.

So after a graded change of coordinates, which changes none of $\mu$, $\tau$, $\alpha$, $W$ or $s$, we have $D = u\,\partial_x$ for one variable $x$. Here $u = D(x) \ne 0$ lies in $\mathfrak m$, has weight $e := w_x - s \ge 1$, and does not involve $x$. This is the hypothesis of Theorem 4. From now on $n \ge 3$ is arbitrary, $x = x_1$, and $R = k[x_2,\dots,x_n]$.

**Step 3 (the shape of $\Phi$).** Since $D$ kills $R$ and $D(x) = u \in R$, $D^\ell f/\ell! = u^\ell\,\partial_x^{(\ell)}f$, where $\partial_x^{(\ell)}$ is the divided derivative. For a homogeneous $f$ of degree $d < N_s$ we have $\deg_x f \le d/w_x < ps/s = p$ in characteristic $p$. So in every case $\Phi(f) = f(x + tu, x_2, \dots, x_n)$, and $a(f) = \deg_x f$. Also $b_x = 1$, so $\lambda = 1/w_x$ and $1/\lambda - s = e \le W - s$. Writing $c(f) \in R$ for the $x$-leading coefficient, the defect is $\varepsilon(f) = \deg f - w_x\deg_x f = \deg c(f)$. Moreover $Df = 0$ iff $f \in R$ (for $f$ of degree $< N_s$), because $Df = u\,\partial_xf$ and $\deg_x f < p$ in characteristic $p$.

Order the minimal generators by degree, $d_0 > d_1 > \dots > d_{\mu - 1} = \alpha$. Write $f_i$, $a_i = \deg_x f_i$, $c_i = c(f_i)$ and $\varepsilon_i = \deg c_i$. Fix representations $Df_i = \sum_j h_{ij}f_j$ with $h_{ij} \in P_{d_i - s - d_j}$; thus $h_{ij} = 0$ unless $j > i$. Note $\deg_t\Phi(h) = \deg_x h$ for every $h$.

(a) Let $h_{ij} \ne 0$ have $x$-degree $\eta$ and $x$-leading coefficient $\gamma'$. Then
$$\varepsilon_j = \varepsilon_i + e - \deg\gamma' - w_x(\eta + a_j - a_i + 1),$$
by comparing $\deg h_{ij} = \deg\gamma' + \eta w_x$ with $d_j = d_i - s - \deg h_{ij}$.

(b) If $a_i \ge 1$, then by [D], Lemma 1.5(b), some $j$ has $h_{ij} \ne 0$ and $\eta + a_j \ge a_i - 1$. By (a) this gives $\varepsilon_j \le \varepsilon_i + e$.

(c) For every $j$, $\varepsilon_j > (j - 1)e$. Indeed, repeating (b) from $f_j$ reaches a generator $f_t \in R$ in at most $\mu - 1 - j$ steps, since the indices increase. Then $\alpha \le d_t = \varepsilon_t \le \varepsilon_j + (\mu - 1 - j)e$. Combined with $\alpha > (\mu - 2)(W - s) \ge (\mu - 2)e$, this gives the claim.

(d) Some generator has defect $0$ ([D], Lemma 1.4; here the homomorphism $\varsigma$ sends $x \mapsto u$ and $R$ to $0$). By (c) it is $f_0$, so $c_0 \in k^\times$. The chain from $f_0$ built by (b) ends at a generator of degree at most $re$ after $r$ steps. Since $\alpha > (\mu - 2)e$, it has $\mu - 1$ steps and is therefore $f_0 \to f_1 \to \dots \to f_{\mu - 1}$. Consequently:
- $\varepsilon_i \le ie$ for all $i$;
- $a_i \ge 1$ for $i \le \mu - 2$;
- $F := f_{\mu - 1} \in R$ has degree $\alpha$, and $c_{\mu - 1} = F$.

(e) Let $0 \le i \le \mu - 2$ and $h_{ij} \ne 0$. If $j \ge i + 2$, then $\eta + a_j \le a_i - 2$: otherwise (a) gives $\varepsilon_j \le \varepsilon_i + e \le (i+1)e \le (j - 1)e$, against (c). If $j = i + 1$, then $\eta + a_{i+1} \le a_i - 1$: otherwise (a) gives $\varepsilon_{i+1} \le (i + 1)e - w_x < ie$, as $w_x = e + s > e$, again against (c).

(f) For $0 \le i \le \mu - 2$, compare the coefficients of $x^{a_i - 1}$ in $u\,\partial_x f_i = \sum_j h_{ij}f_j$. On the left the coefficient is $a_i u c_i$, which is nonzero because $1 \le a_i \le \beta/w_x < p$ in characteristic $p$. By (e), on the right only $j = i + 1$ contributes. Let $\gamma_i \in R$ be the coefficient of $x^{a_i - 1 - a_{i+1}}$ in $h_{i,i+1}$. Then
$$\gamma_i\, c_{i+1} = a_i\, u\, c_i, \qquad\text{so } \gamma_i \ne 0 .$$
Multiplying over $i$ and cancelling $c_1 \cdots c_{\mu - 2} \ne 0$ in the domain $R$:
$$F \cdot \prod_{i=0}^{\mu - 2}\gamma_i = \Bigl(\prod_i a_i\Bigr) c_0\, u^{\mu - 1}.$$
Thus $F$ divides $u^{\mu - 1}$ in the factorial ring $R$, and for every prime element $q$ of $R$, with $v_q$ the $q$-adic valuation,
$$v_q(F) = (\mu - 1)v_q(u) - \sum_i v_q(\gamma_i). \tag{2}$$

**Step 4 (the generic point of $V(q)$).** Fix a prime element $q$ of $R$, and define the Gauss valuation on $R[x] = P$ by $v_G\bigl(\sum_l r_l x^l\bigr) = \min_l v_q(r_l)$. It is additive on products: write $f = q^a f'$ and $h = q^b h'$ with $f'$, $h'$ nonzero modulo $q$; then $f'h'$ is nonzero modulo $q$, because $(R/q)[x]$ is a domain. Also $v_G(f + h) \ge \min(v_G f, v_G h)$ and $v_G(\partial_x f) \ge v_G(f) \ge 0$.

Since $R/(I \cap R)$ embeds in $P/I$, the ideal $I \cap R$ contains a power of every variable of $R$. As $\dim R = n - 1 \ge 2$, $I \cap R \not\subseteq (q)$: otherwise the prime $(q)$ would contain all variables of $R$, which is impossible for a principal prime in at least two variables. Let $\kappa$ be the fraction field of $R/(q)$, and let $\varphi_j \in \kappa[x]$ be the image of $f_j$. An element of $(I \cap R) \setminus (q)$ is a combination $\sum_j g_j f_j$, and its image is a nonzero constant. So $\varphi_0, \dots, \varphi_{\mu - 1}$ generate the unit ideal of $\kappa[x]$. But $\varphi_0$ has degree $a_0 \ge 1$, with leading coefficient the image of $c_0 \in k^\times$, so it is not a unit. Hence $\varphi_{j^*} \ne 0$, that is $v_G(f_{j^*}) = 0$, for some $j^* \ge 1$.

**Lemma 5.** Put $m = v_q(u)$, $\ell_j = v_G(f_j)$ and $\rho_i = v_G(h_{i,i+1})$. Then $\sum_{i=0}^{\mu - 2}\rho_i \ge m$.

*Proof.* For $i \le \mu - 2$ we have $h_{i,i+1}f_{i+1} = u\,\partial_x f_i - \sum_{j \ge i+2}h_{ij}f_j$. With $M_k := \min_{j \ge k}\ell_j$ (and $M_\mu = \infty$) this gives
$$\rho_i + \ell_{i+1} \ge \min(m, M_{i+2}). \tag{3}$$
Put $k_0 = j^*$, so $\ell_{k_0} = 0$. While $M_{k_t + 1} < m$, choose $k_{t+1} > k_t$ with $\ell_{k_{t+1}} = M_{k_t + 1}$. This stops at some $t = T$ with $M_{k_T + 1} \ge m$, at the latest when $k_T = \mu - 1$. The rows $i = k_t - 1$ ($0 \le t \le T$) are distinct and lie in $[0, \mu - 2]$. By (3):
- for $t = 0$: $\rho_{k_0 - 1} \ge \min(m, M_{k_0 + 1})$;
- for $t \ge 1$: $\rho_{k_t - 1} \ge \min(m, M_{k_t + 1}) - M_{k_{t-1} + 1}$.

For $t < T$ the minimum equals $M_{k_t + 1}$, and for $t = T$ it equals $m$. So the sum of these lower bounds telescopes to $m$. All other $\rho_i$ are $\ge 0$. ∎

**Step 5 (conclusion).** $\gamma_i$ is a coefficient of $h_{i,i+1}$, so $v_q(\gamma_i) \ge \rho_i$. By (2) and Lemma 5,
$$v_q(F) \le (\mu - 1)v_q(u) - v_q(u) = (\mu - 2)v_q(u)$$
for every prime element $q$ of $R$. Hence $F$ divides $u^{\mu - 2}$, and
$$\alpha = \deg F \le (\mu - 2)\deg u = (\mu - 2)e \le (\mu - 2)(W - s),$$
contradicting the assumption. This proves Theorems 1 and 4. ∎

*Remarks.*
1. The obstruction is the one [S] anticipates. Along $V(q)$, for a prime factor $q$ of $u$, the flow $x \mapsto x + tu$ stops, and being $\mathfrak m$-primary there costs one factor of $u$ along the chain. In two variables $V(q)$ is just the origin, Step 4 fails, and indeed $(\mu - 1)(W - s)$ is attained ([Two variables, and two generator degrees](TwoVariablesAndTwoGeneratorDegrees.md), Corollary 1.4).
2. For $\mu = 3 = n$ (complete intersections), Theorem 1 gives $\alpha \le W - s$.
3. The proof needs the chain to pass through every generator, and it needs a single moved direction. Both are forced when $n = 3$ by Step 2. For $n \ge 4$ the general case remains open.

## References

- [S] *Sharp degree bounds for negative-weight derivations of graded Artinian algebras: a proof of the optimal generalized Halperin conjecture* (Hexagon 2612.04004). Unrefereed preprint; it poses the question answered here.
