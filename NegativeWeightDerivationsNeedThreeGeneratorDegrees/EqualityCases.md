# Equality cases of the descent bound

Notation is that of [The descent inequality, and negative derivations in characteristic p](DescentAndPositiveCharacteristic.md), cited as [D]. Throughout, $\operatorname{char} k = 0$, $s \ge 1$, $I$ is homogeneous and $\mathfrak m$-primary, $0 \ne \delta \in \operatorname{Der}_k(P/I)_{-s}$, and $D$ is a lift of $\delta$. By [D], Theorem 1.6(b), $D(\mathfrak m) \subseteq \mathfrak m$. A variable $x_j$ is *heavy* if $w_j = W$ and *light* otherwise.

By [D], Corollary 1.8, $\alpha(I) \le (\tau(I) - 1)(W - s)$. The source preprint [S] asks for a description of the equality cases. More specifically, it asks whether $I$ must contain, after a graded change of coordinates, an ideal $(x_1^{a_0}, x_1^{a_1}u, \dots, u^r)$ with $u$ of weight $W - s$ killed by $D$.

Read literally, with $r$ and the $a_i$ free, this containment is automatic, because $I$ contains every form of degree above $\sigma(A)$. The question has content when $r = \tau - 1$, so that $u^r$ has degree $\alpha$, as in the two-variable classification ([Two variables, and two generator degrees](TwoVariablesAndTwoGeneratorDegrees.md), Corollary 1.4). In that form it asks: **is there $0 \ne u \in P_{W-s}$ with $Du = 0$ and $u^{\tau - 1} \in I$?** We show that the answer is yes when $D$ moves the heavy variables in a single direction, which always happens for $n \le 3$, and no in general for every $n \ge 4$.

## 1. Structure

### Theorem 1.1

Suppose $\alpha(I) = (\tau(I) - 1)(W - s)$. Then:

1. $\lambda = 1/W$ and $W_D = W$, in the notation of [D], Lemma 1.3.
2. $D(x_j) = 0$ for every light $x_j$. For every heavy $x_j$, $u_j := D(x_j)$ is a polynomial in the light variables of weight $W - s$. Hence $D = \sum_{\text{heavy } j} u_j\partial_j$, $D(u_j) = 0$, and $\exp(tD)$ is the substitution $x_j \mapsto x_j + t u_j$ (heavy $j$).
3. (Tightness) Every chain of [D], Theorem 1.6(a) has exactly $\tau - 1$ steps. Each step raises the defect by exactly $W - s$, and the chain ends in a generator of degree $\alpha$.

The same holds with $\tau - 1$ replaced by $L_s(I)$ if $\alpha(I) = L_s(I)(W - s)$.

*Proof.* If $s \ge W$, then $D(x_j) \in P_{w_j - s} \cap \mathfrak m = 0$ for all $j$, so $D = 0$; hence $W - s > 0$. By [D], Theorem 1.6,
$$\alpha \le d_{i_r} \le r(1/\lambda - s) \le (\tau - 1)(1/\lambda - s) \le (\tau - 1)(W_D - s) \le (\tau - 1)(W - s) = \alpha,$$
using $1/\lambda \le W_D \le W$. So every inequality is an equality. This gives $r = \tau - 1$, $1/\lambda = W_D = W$, and $d_{i_r} = \alpha$.

For light $x_j$, $b_j \le \lambda w_j < 1$, so $b_j = 0$ and $D(x_j) = 0$. For heavy $x_j$, $b_j \le 1$, so $D^2 x_j = 0$. Moreover $D(x_j)$ has weight $W - s < W$, so it involves only light variables. Since $D$ kills the light variables, $D(u_j) = 0$, and the formula for $\exp(tD)$ follows.

(3) The argument above applies to every chain produced by [D], Theorem 1.6(a). Each of its $r$ steps raises the defect by at most $1/\lambda - s = W - s$. Since $r(W - s) \ge d_{i_r} \ge \alpha = (\tau - 1)(W - s)$ and $r \le \tau - 1$, each step raises it by exactly $W - s$. The variant with $L_s$ is identical. ∎

## 2. One direction: the answer is yes

### Theorem 2.1

Suppose $\alpha(I) = (\tau(I) - 1)(W - s)$ and that the polynomials $u_j$ ($j$ heavy) of Theorem 1.1 span a $k$-space of dimension $1$. Then, after a $k$-linear change of the heavy variables, $D = u\partial_{x_1}$ with $0 \ne u = D(x_1)$ of weight $W - s$ and $Du = 0$. Moreover
$$u^{\tau - 1} \in I_\alpha \qquad\text{and}\qquad I_\alpha \subseteq \ker D.$$
Consequently, with $r = \tau - 1$ and $N$ such that $x_1^N \in I$,
$$I \supseteq (x_1^{N+r},\ x_1^{N+r-1}u,\ \dots,\ x_1^{N+1}u^{r-1},\ u^r).$$
The hypothesis holds automatically if $n \le 3$, or if there is only one heavy variable, or only one light variable.

*Why the hypothesis is automatic in these cases.* If there is no light variable, then $P_{W - s} = 0$ and $D = 0$. With one light variable $y$, every $u_j$ lies in $k\cdot y^{(W-s)/w_y}$. With $n = 3$ and two light variables there is a single heavy variable.

*Proof.* Write $u_j = c_j u$ with $c = (c_j) \ne 0$. Choose an invertible matrix $A$ with $Ac = e_1$ and replace the heavy variables $x$ by $Ax$. All heavy variables have weight $W$, so this is a graded change of coordinates, and it does not change $\mu$, $\tau$, $\alpha$ or $W$. Now $D(x_1) = u$, and $D$ kills every other variable.

Let $R = k[x_2,\dots,x_n]$. Since $u \ne 0$ and $\operatorname{char} k = 0$, $\ker D = R$. Every $f \in P$ can be written $f = \sum_{l \le a} c_l x_1^l$ with $c_l \in R$ and $c_a \ne 0$. Then $\Phi(f) = f(x_1 + tu, x_2, \dots)$ has $t$-degree $a$ and top coefficient $u^a c_a$. So $a(f) = \deg_{x_1} f$, and since $\lambda = 1/W$ the defect is $\varepsilon(f) := \deg f - Wa(f) = \deg c_a$, the degree of the $x_1$-leading coefficient.

Fix minimal generators $f_1,\dots,f_\mu$ with $x_1$-leading coefficients $c_i \in R$, write $a_i = a(f_i)$ and $\varepsilon(i) = \varepsilon(f_i)$, and fix representations $Df_i = \sum_j h_{ij} f_j$ with $h_{ij} \in P_{d_i - s - d_j}$. Let $r = \tau - 1$, so that $\alpha = r(W - s)$.

*Claim 1 (tight steps).* Let $i_0 \to \dots \to i_k = i$ be a path in $\Gamma_s$ along which every $h_{i_l i_{l+1}} \ne 0$. Assume $\varepsilon(i_0) = 0$, $\varepsilon(i) = k(W - s)$ and $a_i \ge 1$. Then every $j$ with $h_{ij} \ne 0$ satisfies
$$\deg_{x_1} h_{ij} + a_j \le a_i - 1 .$$
If equality holds, then $\varepsilon(j) = (k+1)(W - s)$, and the $x_1$-leading coefficient $\gamma_{ij}$ of $h_{ij}$ is a nonzero constant.

*Proof of Claim 1.* Put $\eta = \deg_{x_1} h_{ij}$. Then $\deg h_{ij} = \deg\gamma_{ij} + \eta W$ and $d_j = d_i - s - \deg h_{ij}$. Hence
$$\varepsilon(j) = d_j - Wa_j = \varepsilon(i) + (W - s) - \deg\gamma_{ij} - W(\eta + a_j - a_i + 1). \tag{1}$$
Suppose $\eta + a_j \ge a_i - 1$. Then (1) gives $\varepsilon(j) \le (k+1)(W - s)$. Continue from $j$ by steps of [D], Lemma 1.5(b) until a generator $f_{j_m}$ with $Df_{j_m} = 0$ is reached. Each step raises the defect by at most $1/\lambda - s = W - s$. The whole path $i_0 \to \dots \to i \to j \to \dots \to j_m$ has strictly decreasing degrees, so $k + 1 + m \le \tau - 1 = r$. Therefore
$$r(W - s) = \alpha \le d_{j_m} = \varepsilon(j_m) \le \varepsilon(j) + m(W - s) \le \varepsilon(j) + (r - k - 1)(W - s),$$
so $\varepsilon(j) \ge (k+1)(W - s)$. Comparing with (1), $\deg\gamma_{ij} = 0$ and $\eta + a_j = a_i - 1$. So $\eta + a_j \ge a_i$ is impossible, and equality has the stated consequences. ∎

*Claim 2.* Let $C_0 = \{ i : \varepsilon(i) = 0\}$, which is nonempty by [D], Lemma 1.4. For $k \ge 0$ let $C_{k+1}$ be the set of $j$ such that $h_{ij} \ne 0$ and $\deg_{x_1}h_{ij} + a_j = a_i - 1$ for some $i \in C_k$ with $a_i \ge 1$. Then:
- every $j \in C_k$ has $\varepsilon(j) = k(W - s)$ and is the end of a path as in Claim 1 of length $k$;
- for $k < r$ and $j \in C_k$ we have $a_j \ge 1$;
- for $j \in C_r$ we have $a_j = 0$, so $f_j = c_j \in R$ and $d_j = \alpha$.

*Proof of Claim 2.* The first statement follows from Claim 1 by induction on $k$. If $k < r$ and $a_j = 0$, then $d_j = \varepsilon(j) = k(W - s) < \alpha$, which is impossible. If $j \in C_r$ and $a_j \ge 1$, then a step of [D], Lemma 1.5(b) from $j$ would produce a path of $r + 1 > \tau - 1$ edges with strictly decreasing degrees, which is impossible. So $a_j = 0$, $f_j \in R$ equals its leading coefficient, and $d_j = \varepsilon(j) = r(W - s) = \alpha$. ∎

*Claim 3.* For $0 \le k < r$ let $V_k = \operatorname{span}_k\{c_j : j \in C_k\}$. Then $u V_k \subseteq V_{k+1}$.

*Proof of Claim 3.* Let $i \in C_k$; then $a_i \ge 1$. Compare the coefficients of $x_1^{a_i - 1}$ in $Df_i = \sum_j h_{ij}f_j$. On the left, $D(c_i x_1^{a_i} + \dots) = a_i u c_i x_1^{a_i - 1} + (\text{lower})$. On the right, by Claim 1 every term $h_{ij}f_j$ has $x_1$-degree at most $a_i - 1$. The terms of $x_1$-degree exactly $a_i - 1$ come from $j \in C_{k+1}$ and contribute $\gamma_{ij}c_j$ with $\gamma_{ij} \in k$. Hence $a_i u c_i = \sum_{j \in C_{k+1}} \gamma_{ij}c_j$, and $a_i \ne 0$ in $k$. ∎

Now $V_0$ contains a nonzero constant, because $\varepsilon(i) = \deg c_i = 0$ for $i \in C_0$. By Claim 3, $u^r \in V_r$, and $V_r = \operatorname{span}\{f_j : j \in C_r\} \subseteq I_\alpha$ by Claim 2. Also $D(I_\alpha) \subseteq I_{\alpha - s} = 0$. For the displayed containment, $x_1^{N + r - k}u^k \in x_1^N P \subseteq I$ for $k < r$. ∎

## 3. Two directions: the answer is no

### Theorem 3.1

Let $W > e \ge 1$ be integers with $3 \nmid e$, put $s = W - e$, and let $P = k[x_1, x_2, y, z]$ with weights $(W, W, 1, 1)$. Let
$$D = y^e\partial_{x_1} + z^e\partial_{x_2}, \qquad Q = \operatorname{span}_k(x_1^3 + x_2^3,\ x_1^2x_2), \qquad I = \bigl(D^\ell F : F \in Q,\ 0 \le \ell \le 3\bigr).$$
Then:
- $I$ is $\mathfrak m$-primary, $D(I) \subseteq I$ and $D(x_1) \notin I$, so $\operatorname{Der}_k(P/I)_{-s} \ne 0$;
- the minimal generators are the $8$ elements $D^\ell F$ ($0 \le \ell \le 3$, $F$ in the given basis of $Q$), of degrees $3W$, $2W + e$, $W + 2e$, $3e$;
- hence $\tau = 4$, $\mu = 8$, and $\alpha = 3e = (\tau - 1)(W - s)$, an equality case;
- yet no nonzero $u \in P_{W - s}$ satisfies $u^{\tau - 1} = u^3 \in I$. Every element of $P_{W-s} = k[y,z]_e$ is killed by $D$.

For $n \ge 5$, adjoin variables $v_5, \dots, v_n$ of weight $W$, extend $D$ by $D(v_i) = 0$, and add the generators $v_i^3$. All the statements remain true, with $\mu = n + 4$.

The smallest instance is $W = 2$, $e = s = 1$:
$$I = (x_1^3 + x_2^3,\ x_1^2x_2,\ x_1^2y + x_2^2z,\ 2x_1x_2y + x_1^2z,\ x_1y^2 + x_2z^2,\ x_2y^2 + 2x_1yz,\ y^3 + z^3,\ y^2z),$$
with $D = y\partial_{x_1} + z\partial_{x_2}$, $\alpha = 3$ and $\tau = 4$. Here $I_3 = \operatorname{span}(y^3 + z^3, y^2z)$ contains no nonzero cube $(ay + bz)^3$. (The listed generators are the $D^\ell F$ up to nonzero scalars.)

*Proof.* $D$ has weight $-s$, since $D(x_1) = y^e$ has weight $e = W - s$.

*Bigrading.* Grade $P$ by (degree in $x_1, x_2$; degree in $y, z$). $D$ maps bidegree $(a, b)$ to $(a - 1, b + e)$, so $D^\ell F$ has bidegree $(3 - \ell, \ell e)$ and $D^4 Q = 0$. Hence $D(D^\ell F) = D^{\ell+1}F \in I$ for all $\ell \le 3$, and by the Leibniz rule $D(I) \subseteq I$.

*The formula for $D^3$.* The substitution $\exp(tD)$ is $x_1 \mapsto x_1 + ty^e$, $x_2 \mapsto x_2 + tz^e$, and $F(x_1 + ty^e, x_2 + tz^e) = \sum_\ell t^\ell D^\ell F/\ell!$. The $t^3$-coefficients give $D^3(x_1^3 + x_2^3) = 6(y^{3e} + z^{3e})$ and $D^3(x_1^2x_2) = 6y^{2e}z^e$. These are linearly independent, so $D^3$ is injective on $Q$, and hence so is every $D^\ell$, $\ell \le 3$.

*$\mathfrak m$-primary.* Let $(a_1, a_2, b, c)$ be a common zero of $I$ over an algebraic closure. For each $F \in Q$ the polynomial $t \mapsto F(a_1 + tb^e, a_2 + tc^e)$ vanishes identically, because its coefficients are the values of the $D^\ell F/\ell!$. Its $t^3$-coefficient is $F(b^e, c^e)$. The forms in $Q$ have no common zero in $\mathbb P^1$: $x_1^2x_2 = 0$ forces $x_1 = 0$ or $x_2 = 0$, and then $x_1^3 + x_2^3 = 0$ forces the other coordinate to vanish. So $b^e = c^e = 0$, hence $b = c = 0$. Then $F(a_1, a_2) = 0$ for all $F \in Q$ gives $a_1 = a_2 = 0$.

*Minimal generators.* Since $W > e$, the degrees $(3 - \ell)W + \ell e$ ($0 \le \ell \le 3$) are distinct, and the smallest is $3e$. Every element of $\mathfrak m I$ is a sum of products $m\, D^{\ell'}F'$ with $m \in \mathfrak m$ bihomogeneous of bidegree $(a, b) \ne (0,0)$. Such a product has bidegree $(a + 3 - \ell', b + \ell' e)$. This equals $(3 - \ell, \ell e)$ only if $a = \ell' - \ell \ge 0$ and $b = (\ell - \ell')e \ge 0$, that is $\ell' = \ell$ and $a = b = 0$, which is excluded. So $\mathfrak m I$ has no component in bidegree $(3 - \ell, \ell e)$. The two-dimensional spaces $D^\ell Q$ therefore map injectively to $I/\mathfrak m I$, and since they generate $I$ they give its minimal generators. Thus $\mu = 8$, $\tau = 4$ and $\alpha = 3e$.

*$D(x_1) \notin I$.* $D(x_1) = y^e$ has degree $e < 3e = \alpha$.

*$I_{3e}$.* An element of $I$ of degree $3e$ is a combination of products $m\,D^\ell F$ with $\deg m + (3 - \ell)W + \ell e = 3e$. Since $(3 - \ell)W + \ell e \ge 3e$ with equality only for $\ell = 3$, we get $I_{3e} = D^3 Q = \operatorname{span}(y^{3e} + z^{3e}, y^{2e}z^e)$. Elements of this space have $y$-exponents in $\{0, 2e, 3e\}$, with equal coefficients at $y$-exponents $0$ and $3e$.

*No cube.* $P_e = k[y,z]_e$, because $x_1, x_2$ have weight $W > e$. Let $0 \ne u = \sum_i c_i y^i z^{e - i}$ with $u^3 \in I_{3e}$.

If $u$ is a monomial $c\,y^i z^{e-i}$, then $u^3$ has $y$-exponent $3i \in \{0, 2e, 3e\}$. Here $3i = 2e$ is impossible since $3 \nmid e$, and $c^3y^{3e}$ or $c^3z^{3e}$ alone is not in $I_{3e}$, because the coefficients at $0$ and $3e$ would differ.

Otherwise let $i_1 > i_2$ be the two largest exponents in the support of $u$. In $u^3$ the coefficient of $y^{3i_1}$ is $c_{i_1}^3 \ne 0$. The coefficient of $y^{2i_1 + i_2}$ is $3c_{i_1}^2c_{i_2} \ne 0$: three exponents from the support summing to $2i_1 + i_2$ must be $i_1, i_1, i_2$. So $3i_1 \in \{0, 2e, 3e\}$, which forces $i_1 = e$ (as $i_1 > 0$ and $3 \nmid e$). Then $2e + i_2 \in \{0, 2e\}$ forces $i_2 = 0$. So $u = c_e y^e + c_0 z^e$ with $c_e c_0 \ne 0$. But then $u^3$ has the nonzero coefficient $3c_e c_0^2$ at $y^e z^{2e}$, and $e \notin \{0, 2e, 3e\}$. This is a contradiction.

*Padding.* Grade also by the total degree in the $v_i$. The old generators have $v$-degree $0$, and $v_i^3$ has $v$-degree $3$ and $x$-degree $0$, so the same bidegree argument shows that all $8 + (n - 4)$ generators are minimal. $D$ kills $v_i^3$, and the ideal stays $\mathfrak m$-primary. The generator degrees are unchanged as a set, since $3W$ already occurs. The new generators have degree $3W > 3e$, so $I_{3e}$ is unchanged. Every monomial containing some $v_i$ has weight at least $W > e$, so $P_e$ is unchanged. ∎

For $3 \mid e$ the conclusion fails, since $y^{2e}z^e = (y^{2e/3}z^{e/3})^3$.

*Remark.* In Theorem 3.1, $I_\alpha$ contains $y^{3e} + z^{3e} = u_1^3 + u_2^3$, a nonzero form of degree $\tau - 1$ in the polynomials $u_1 = D(x_1)$ and $u_2 = D(x_2)$. In Theorem 2.1, $u^{\tau-1}$ has the same shape. Whether $I_\alpha$ always contains a nonzero element of $k[u_j : j \text{ heavy}]$ that is homogeneous of degree $\tau - 1$ in the $u_j$ is open.

## References

- [S] *Sharp degree bounds for negative-weight derivations of graded Artinian algebras: a proof of the optimal generalized Halperin conjecture* (Hexagon 2612.04004). Unrefereed preprint; it poses the question answered here.
