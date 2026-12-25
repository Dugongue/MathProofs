# Two variables, and two generator degrees

Notation is that of [The descent inequality, and negative derivations in characteristic p](DescentAndPositiveCharacteristic.md), cited below as [D]. Throughout this file $\operatorname{char} k = 0$. Section 1 shows that in two variables a negative derivation forces the ideal to be monomial in the given coordinates, and gives the complete classification. Section 2 shows that in any number of variables two generator degrees never allow a negative derivation.

## 1. Two variables

Let $P = k[x,y]$ with $\operatorname{wt} x = W \ge w = \operatorname{wt} y$.

### Lemma 1.1 (the shape of a negative derivation)

Let $I \subseteq \mathfrak m$ be homogeneous and $\mathfrak m$-primary, and let $0 \ne \delta \in \operatorname{Der}_k(P/I)_{-s}$ with $s \ge 1$. Then $W > w$, and $\delta$ is induced by $\kappa\, y^e \partial_x$, where $\kappa \in k^\times$, $e \ge 1$ and $ew = W - s$.

*Proof.* Let $D$ be a lift ([D], Lemma 1.1). By [D], Theorem 1.6(b), $D(x), D(y) \in \mathfrak m$. The only monomials of weight less than $w$ are constants. So $D(y) \in P_{w - s} \cap \mathfrak m = 0$. A monomial of weight less than $W$ involving $x$ would have weight at least $W$, so every monomial of weight $W - s$ is a power of $y$. Hence $D(x) = \kappa y^e$ with $ew = W - s$, and $e \ge 1$ because $D(x) \in \mathfrak m$. Since $\delta \ne 0$ we have $\kappa \ne 0$, and $ew < W$ forces $w < W$. ∎

### Theorem 1.2 (stable ideals are monomial)

Let $W > w$, let $I \subseteq P$ be a homogeneous ideal, and suppose $y^e\partial_x(I) \subseteq I$ for some integer $e \ge 1$ with $ew < W$. Then $I$ is a monomial ideal. Consequently, if $I$ is $\mathfrak m$-primary and $\operatorname{Der}_k(P/I)_{<0} \ne 0$, then $I$ is a monomial ideal in the given coordinates.

*Proof.* Let $c = \gcd(W, w)$, $W' = W/c$ and $w' = w/c$.

*Step 1: monomials of one weight.* If $x^a y^b$ and $x^{a'}y^{b'}$ have the same weight, then $(a - a')W' = (b' - b)w'$. Since $\gcd(W', w') = 1$, $w'$ divides $a - a'$. So distinct monomials of $P_q$ have distinct $x$-exponents, and listed by decreasing $x$-exponent the monomials of $P_q$ are $x^{a - jw'}y^{b + jW'}$, $j = 0, 1, 2, \dots$, as long as $a - jw' \ge 0$.

*Step 2: the initial ideal.* For $0 \ne u \in P_q$ let $\operatorname{in}(u)$ be the monomial of $u$ with the largest $x$-exponent, and let $M$ be the span of all $\operatorname{in}(u)$, $u \in I$ homogeneous. By Gaussian elimination in each $P_q$, $M_q$ is spanned by a set of monomials and $\dim M_q = \dim I_q$. Multiplying by $x$ or $y$ shifts all $x$-exponents of $u$ by the same amount, so $\operatorname{in}(xu) = x\operatorname{in}(u)$ and $\operatorname{in}(yu) = y\operatorname{in}(u)$. Hence $M$ is a monomial ideal. A monomial lies in $M_q$ iff it equals $\operatorname{in}(u)$ for some $u \in I_q$.

*Step 3: $y^e\partial_x$ lowers initial monomials.* Let $u \in I_q$ with $\operatorname{in}(u) = x^a y^b$, $a \ge 1$, appearing with coefficient $c_0 \ne 0$. The operator $y^e\partial_x$ sends $x^{a'}y^{b'}$ to $a' x^{a'-1}y^{b'+e}$. It lowers every $x$-exponent by one, so it preserves the order of the monomials, and the leading term becomes $a c_0\, x^{a-1}y^{b+e} \ne 0$ (characteristic $0$). Since $y^e\partial_x u \in I$, we get $x^{a-1}y^{b+e} \in M$.

*Step 4: $M_q$ is closed downwards.* Let $x^a y^b \in M_q$ with $a \ge w'$. Applying Step 3 $w'$ times gives $x^{a-w'}y^{b+w'e} \in M$. From $ew < W$ we get $w'e < W'$. Multiplying by $y^{W' - w'e}$ gives $x^{a-w'}y^{b+W'} \in M_q$, which by Step 1 is the next monomial of $P_q$ in order of decreasing $x$-exponent. By induction, $M_q$ contains every monomial of $P_q$ whose $x$-exponent is at most the largest $x$-exponent occurring in $M_q$.

*Step 5: $I = M$.* Let $0 \ne u \in I_q$. Then $\operatorname{in}(u) \in M_q$, and every monomial of $u$ has $x$-exponent at most that of $\operatorname{in}(u)$. By Step 4 all of them lie in $M_q$, so $u \in M_q$. Thus $I_q \subseteq M_q$, and since the dimensions agree, $I_q = M_q$.

*The last assertion.* By Lemma 1.1, $W > w$ and a nonzero negative derivation is induced by $\kappa y^e\partial_x$ with $\kappa \ne 0$, $e \ge 1$ and $ew < W$. This derivation preserves $I$, hence so does $y^e\partial_x$. ∎

So no graded change of coordinates is needed to make $I$ monomial.

Let $I \subseteq k[x,y]$ be an $\mathfrak m$-primary monomial ideal. Its minimal generators form a staircase
$$x^{a_0},\ x^{a_1}y^{b_1},\ \dots,\ x^{a_{r-1}}y^{b_{r-1}},\ y^{b_r}, \qquad a_0 > a_1 > \dots > a_r = 0,\quad 0 = b_0 < b_1 < \dots < b_r,$$
with $r \ge 1$. Its *gap* is $\operatorname{gap}(I) = \max_{0 \le i < r}(b_{i+1} - b_i) \ge 1$.

### Corollary 1.3 (classification in two variables)

Let $W \ge w$ and let $I \subseteq k[x,y]$ be homogeneous and $\mathfrak m$-primary. Then $\operatorname{Der}_k(P/I)_{<0} \ne 0$ iff $I$ is a monomial ideal with
$$\operatorname{gap}(I) < b_r \quad\text{and}\quad \operatorname{gap}(I)\cdot w < W.$$
More precisely, for $s \ge 1$ we have $\operatorname{Der}_k(P/I)_{-s} \ne 0$ iff $I$ is monomial, $e := (W - s)/w$ is a positive integer, and $\operatorname{gap}(I) \le e < b_r$. In that case $\operatorname{Der}_k(P/I)_{-s}$ is spanned by the class of $y^e\partial_x$. Moreover:
- $\mu(I) = \tau(I) = r + 1$ whenever $\operatorname{Der}_k(P/I)_{<0} \ne 0$;
- $\dim_k \operatorname{Der}_k(P/I)_{<0} = \max\{0,\ \min\{b_r - 1, \lfloor (W-1)/w \rfloor\} - \operatorname{gap}(I) + 1\}$.

*Proof.* By Lemma 1.1 and Theorem 1.2, a nonzero element of $\operatorname{Der}_{-s}$ forces $I$ to be monomial and is induced by $\kappa y^e\partial_x$ with $e = (W-s)/w$ a positive integer. So $\operatorname{Der}_{-s}$ is at most one-dimensional and is spanned by the class of $y^e\partial_x$ whenever it is nonzero. For a monomial $I$, $D = y^e\partial_x$ kills $y$ and $y^{b_r}$ and sends $x^{a_i}y^{b_i}$, $i < r$, to $a_i x^{a_i - 1}y^{b_i + e}$. That monomial lies in $I$ iff some generator $x^{a_j}y^{b_j}$ divides it. The condition $a_j \le a_i - 1$ means $j \ge i+1$, and the smallest $b_j$ with $j \ge i+1$ is $b_{i+1}$. So $D(I) \subseteq I$ iff $b_{i+1} - b_i \le e$ for all $i$, that is $\operatorname{gap}(I) \le e$. The induced derivation is nonzero iff $D(x) = y^e \notin I$, that is $e < b_r$. This proves the criterion for each $s$. The weights $-s$ with $s \ge 1$ correspond to the integers $e \ge 1$ with $ew \le W - 1$; collecting over $s$ gives the first criterion and the dimension formula.

If $\operatorname{Der}_{<0} \ne 0$, take $e$ as above. Then
$$d_{i+1} - d_i = -(a_i - a_{i+1})W + (b_{i+1} - b_i)w \le -W + ew < 0,$$
so the $r+1$ generator degrees are distinct. ∎

### Corollary 1.4 (equality cases in two variables)

Let $s \ge 1$. The $\mathfrak m$-primary homogeneous ideals $I \subseteq k[x,y]$ with $\operatorname{Der}_k(P/I)_{-s} \ne 0$ and $\alpha(I) = (\tau(I) - 1)(W - s)$ are exactly the ideals
$$I = (x^{a_0},\ x^{a_1}y^{e},\ x^{a_2}y^{2e},\ \dots,\ x^{a_{r-1}}y^{(r-1)e},\ y^{re}),\qquad a_0 > a_1 > \dots > a_{r-1} > 0,\quad r \ge 2,$$
where $e = (W - s)/w$ is a positive integer.

*Proof.* By Corollary 1.3, $I$ is monomial, $\operatorname{gap}(I) \le e < b_r$, the degrees are distinct, and the smallest degree is $\alpha = d_r = b_r w$. Also $\tau - 1 = r$ and $W - s = ew$. Equality $\alpha = (\tau - 1)(W - s)$ reads $b_r = re$. Since $b_r = \sum_{i<r}(b_{i+1} - b_i) \le r\operatorname{gap}(I) \le re$, every step $b_{i+1} - b_i$ equals $e$, so $b_i = ie$. From $e < b_r = re$ we get $r \ge 2$. Conversely, such an ideal has gap $e < re = b_r$, so Corollary 1.3 applies, and $\alpha = rew = (\tau - 1)(W - s)$. ∎

In two variables, then, the ideal itself contains $(x^{a_0}, x^{a_1}u, \dots, u^r)$ with $u = y^e$ of weight $W - s$, without any change of coordinates.

## 2. Two generator degrees in any number of variables

### Lemma 2.1 (an orbit-limit lemma)

Let $R = k[y_1,\dots,y_m]$ be graded by positive weights $v_i$, with $\operatorname{char} k = 0$. Let $X \ne 0$ be a homogeneous derivation of $R$ of weight $-c < 0$. Then there is a point $0 \ne z \in k^m$ such that $e(z) = 0$ for every homogeneous $e \in R$ of positive weight with $X(e) = 0$.

*Proof.* $X$ lowers weight, so it is locally nilpotent, and $\exp(tX) : R \to R[t]$ is a $k$-algebra homomorphism. Choose $h$ with $X(y_h) \ne 0$, and (as $k$ is infinite) a point $v \in k^m$ with $X(y_h)(v) \ne 0$. Put $u_i(t) = (\exp(tX)y_i)(v) \in k[t]$, the coefficients being evaluated at $v$. Evaluation at $v$ is a ring homomorphism $R[t] \to k[t]$, so $(\exp(tX)e)(v) = e(u_1(t),\dots,u_m(t))$ for all $e \in R$. The coefficient of $t$ in $u_h$ is $X(y_h)(v) \ne 0$, so $\nu := \max_i \deg u_i / v_i$ is positive. Choose an integer $L \ge 1$ with $L\nu \in \mathbb Z$, and put
$$\gamma_i(\zeta) = \zeta^{L\nu v_i}\, u_i(\zeta^{-L}).$$
Since $\deg u_i \le \nu v_i$, each $\gamma_i$ is a polynomial in $\zeta$, and $\gamma_i(0)$ is the coefficient of $t^{\nu v_i}$ in $u_i$. For an index attaining $\nu$ this is the leading coefficient of $u_i$. So $z := \gamma(0) \ne 0$.

Let $e$ be homogeneous of weight $q > 0$ with $Xe = 0$. Then $\exp(tX)e = e$, so $e(u(t)) = e(v)$. By weighted homogeneity, in $k[\zeta, \zeta^{-1}]$,
$$e(\gamma(\zeta)) = \zeta^{L\nu q}\, e(u(\zeta^{-L})) = \zeta^{L\nu q}\, e(v).$$
Both sides are polynomials in $\zeta$, and the right side vanishes at $\zeta = 0$ because $L\nu q > 0$. Hence $e(z) = 0$. ∎

### Theorem 2.2 (a vanishing criterion)

Let $I \subseteq \mathfrak m$ be homogeneous and $\mathfrak m$-primary, and let $D$ be a homogeneous derivation of $P$ of weight $-s < 0$. Let $U \subseteq \{1,\dots,n\}$ be a set of indices with $D(x_u) = 0$ for $u \in U$, and let $H$ be its complement. Suppose $I = (G) + (F)$, where
- $G$ is a set of homogeneous elements of $\mathfrak m \cap k[x_U]$, and
- $F$ is a set of homogeneous elements with $D(F) \subseteq J := GP$.

Then $D(x_j) \in J$ for every $j$. Hence $D(P) \subseteq J \subseteq I$, and $D$ induces the zero derivation of $P/I$.

*Proof.* $D$ kills $k[x_U]$, so $D(G) = 0$ and $D(J) \subseteq J$. Suppose that $D(x_{h_0}) \notin J$ for some $h_0$; then $h_0 \in H$.

*Step 1: tensor decompositions.* Let $Q = (x_u : u \in U)P$ and $\mathfrak m_U = (x_U)k[x_U]$. Write $P = k[x_H] \otimes_k k[x_U]$. Then $J = k[x_H] \otimes \mathfrak g$ with $\mathfrak g = G\,k[x_U] \subseteq \mathfrak m_U$, and $Q^p = k[x_H] \otimes \mathfrak m_U^p$.

*Step 2: a filtration.* Let $p \ge 0$ be maximal with $D(x_h) \in Q^p + J$ for all $h \in H$. Such a $p$ exists. Indeed $p = 0$ qualifies, and $Q^p$ has no nonzero elements of weight less than $p$. So for $p > w_{h_0} - s$ the homogeneous ideal $Q^p + J$ agrees with $J$ in weight $w_{h_0} - s$, and $D(x_{h_0}) \notin Q^p + J$. By the Leibniz rule, $D(P) \subseteq Q^p + J$. Since $D$ kills the monomial generators of $Q^\ell$ and $D(J) \subseteq J$, we get $D(Q^\ell + J) \subseteq Q^{\ell + p} + J$ for all $\ell$.

*Step 3: the leading derivation.* Let $\mathrm{gr} = (Q^p + J)/(Q^{p+1} + J)$. It is annihilated by $Q$, so it is a graded $k[x_H]$-module. By Step 1 and exactness of $k[x_H] \otimes_k -$,
$$\mathrm{gr} \cong k[x_H] \otimes_k V, \qquad V = (\mathfrak m_U^p + \mathfrak g)/(\mathfrak m_U^{p+1} + \mathfrak g),$$
with $k[x_H]$ acting on the first factor. Here $V$ is a finite-dimensional graded vector space, a quotient of $\mathfrak m_U^p/\mathfrak m_U^{p+1}$. Define $D_p : P \to \mathrm{gr}$ by $D_p(f) = D(f) \bmod (Q^{p+1} + J)$. It is a derivation, and it kills $Q$: for $u \in U$, $D_p(x_u f) = x_u D(f) + f D(x_u) = x_u D(f) \in Q(Q^p + J) \subseteq Q^{p+1} + J$. So $D_p$ factors through a derivation $k[x_H] = P/Q \to \mathrm{gr}$. By the maximality of $p$, some $D(x_h) \notin Q^{p+1} + J$, so $D_p \ne 0$.

Choose a homogeneous basis $v_1,\dots,v_N$ of $V$, of weights $\omega_i \ge 0$, and write $D_p(f) = \sum_i X_i(f) \otimes v_i$ for $f \in k[x_H]$. Each $X_i$ is a derivation of $k[x_H]$, homogeneous of weight $-(s + \omega_i) < 0$, and some $X := X_i$ is nonzero.

*Step 4: invariance.* Let $f \in F$ and $f_0 = f(x_H, 0)$, the image of $f$ in $P/Q = k[x_H]$. Since $I \subseteq \mathfrak m$, $f_0$ is zero or homogeneous of positive weight. Because $Df \in J$ and $D_p$ kills $Q$, we get $0 = D_p(f) = D_p(f_0)$, hence $X(f_0) = 0$.

*Step 5: a common zero.* Lemma 2.1, applied to $X$ on $k[x_H]$, gives $0 \ne z \in k^H$ with $f_0(z) = 0$ for all $f \in F$. Let $\xi = (z, 0_U) \ne 0$. Then $f(\xi) = f_0(z) = 0$ for $f \in F$, and $g(\xi) = g(0_U) = 0$ for $g \in G \subseteq \mathfrak m_U$. So every element of $I$ vanishes at $\xi$. But $x_j^N \in I$ for all $j$ and suitable $N$, which forces $\xi = 0$. This contradiction proves $D(x_j) \in J$ for all $j$. The Leibniz rule then gives $D(P) \subseteq J$, and $J \subseteq I$. ∎

### Lemma 2.3 (unmoved light variables)

Let $I$ be $\mathfrak m$-primary and let $D \ne 0$ be a homogeneous derivation of weight $-s < 0$. Suppose $I = (G) + (F)$, where $G \subseteq P_d$ consists of homogeneous elements of one degree $d \ge 1$, $D(G) = 0$, and $D(F) \subseteq (G)$. Then:
- $\lambda(d + s) \le 1$, in the notation of [D], Lemma 1.3;
- every moved variable has weight at least $d + s$;
- $G \subseteq k[x_U]$, where $U = \{ j : D(x_j) = 0\}$.

*Proof.* Apply [D], Lemma 1.4 to the generating set $G \cup F$ (in characteristic $0$, $N_s = \infty$). It gives a generator $f^*$ with $a^* := \deg_t\Phi(f^*) = \lambda \deg f^*$. Since $\lambda > 0$ and $\deg f^* \ge 1$, the integer $a^*$ is at least $1$. Then $Df^* \ne 0$ ([D], Lemma 1.2(4)), so $f^* \notin G$. Hence $f^* \in F$ and $Df^* = \sum_k c_k g_k$ with $g_k \in G$ and $c_k \in P_{\deg f^* - s - d}$. Since $\Phi(g_k) = g_k$,
$$\partial_t\Phi(f^*) = \Phi(Df^*) = \sum_k \Phi(c_k)\, g_k .$$
The left side has $t$-degree exactly $a^* - 1$, and the right side has $t$-degree at most $\lambda(\deg f^* - s - d)$ by [D], Lemma 1.3. So $\lambda\deg f^* - 1 \le \lambda(\deg f^* - s - d)$, that is $\lambda(d + s) \le 1$. If $D(x_j) \ne 0$, then $b_j \ge 1$ and $w_j \ge b_j/\lambda \ge 1/\lambda \ge d + s$. Finally, a monomial of weight $d$ involves only variables of weight at most $d < d + s$, and these are unmoved. ∎

### Theorem 2.4 (two generator degrees)

Let $n \ge 1$, let the weights be arbitrary, and let $I \subseteq \mathfrak m$ be homogeneous and $\mathfrak m$-primary with $\tau(I) \le 2$. Then $\operatorname{Der}_k(P/I)_{<0} = 0$. More precisely, if $\tau(I) = 2$ with generator degrees $d_1 < d_2$, then every homogeneous derivation $D$ of weight $-s < 0$ with $D(I) \subseteq I$ satisfies $D(P) \subseteq (I_{d_1})$.

*Proof.* The case $\tau = 1$ is [D], Corollary 1.8(2). Let $\tau = 2$, and let $D$ be as stated with $D \ne 0$. Let $G$ be a basis of $I_{d_1}$ and $F$ a basis of $I_{d_2}$. Then $I = (G) + (F)$, and:
- $D(G) \subseteq I_{d_1 - s} = 0$;
- $D(F) \subseteq I_{d_2 - s}$, and $I_q = (G)_q$ for $q < d_2$, so $D(F) \subseteq (G)$.

By Lemma 2.3, $G \subseteq k[x_U] \cap \mathfrak m$ with $U$ the set of unmoved variables. Theorem 2.2 gives $D(P) \subseteq (G) = (I_{d_1})$. Every $\delta \in \operatorname{Der}_k(P/I)_{-s}$ has such a lift, and its lift maps every $x_j$ into $I$, so $\delta = 0$ ([D], Lemma 1.1). ∎

The same argument, with $G$ a basis of $I_\alpha$ and $F$ the remaining minimal generators, gives the following general form.

### Theorem 2.5

Let $D$ be a homogeneous derivation of weight $-s < 0$ with $D(I) \subseteq I$, and suppose $D(f) \in (I_\alpha)$ for every minimal generator $f$. Then $D(P) \subseteq (I_\alpha)$. Equivalently: every lift of a nonzero negative derivation maps some minimal generator outside $(I_\alpha)$.

*Proof.* $D(I_\alpha) \subseteq I_{\alpha - s} = 0$. If $D \ne 0$, apply Lemma 2.3 and then Theorem 2.2 with $G$ a basis of $I_\alpha$ and $F$ the other minimal generators. If $D = 0$ there is nothing to prove. ∎

### Corollary 2.6

If $\operatorname{Der}_k(P/I)_{<0} \ne 0$, then $\tau(I) \ge 3$. This is sharp in every number of variables $n \ge 2$: for $1 \le s < W$, the ideal $(x, y^{W-s})^2 + (z_3^{N}, \dots, z_n^{N})$ with weights $(W, 1, 1, \dots, 1)$ and $N \ge 2W$ is preserved by $y^{W-s}\partial_x$, which induces a nonzero derivation of weight $-s$. Its minimal generators have the three degrees $2W - 2s$, $2W - s$, $2W$, together with $N$.

*Proof.* The first claim is Theorem 2.4. For the example, the generators are $x^2$, $xy^{W-s}$, $y^{2(W-s)}$ and $z_i^{N}$. Then $D = y^{W-s}\partial_x$ sends $x^2 \mapsto 2xy^{W-s}$ and $xy^{W-s} \mapsto y^{2(W-s)}$, and kills the others. Moreover $D(x) = y^{W-s} \notin I$. Taking $N = 2W$ gives exactly three degrees. ∎

### Corollary 2.7 (a necessary condition on the top degree)

Let $I$ have minimal generator degrees $d_1 < d_2 < \dots < d_\tau$ with $\tau \ge 2$, and suppose $\operatorname{Der}_k(P/I)_{-s} \ne 0$. Then
$$\beta(I) = d_\tau \ge d_2 + s .$$
This is sharp: $k[x,y]/(x, y^{W-s})^2$ with weights $(W,1)$ and $1 \le s < W$ has degrees $2W - 2s < 2W - s < 2W$, so $\beta = d_2 + s$, and $\operatorname{Der}_{-s} \ne 0$ (Corollary 2.6, or Corollary 1.3).

*Proof.* Suppose $\beta < d_2 + s$, and let $D$ be a lift of a nonzero element of $\operatorname{Der}_{-s}$. Let $G$ be a basis of $I_{d_1}$ and $F$ the minimal generators of degree at least $d_2$. Then:
- $D(G) = 0$;
- for $f \in F$, $Df \in I_{\deg f - s}$ with $\deg f - s \le \beta - s < d_2$, so $Df \in (G)$.

Lemma 2.3 and Theorem 2.2 then give $D(x_j) \in I$ for all $j$, a contradiction. ∎

Corollary 2.7 improves the bound $\beta \ge \alpha + s$ of [S] by replacing $\alpha = d_1$ with $d_2$.

*Remarks.*
1. [S] reduces the two-degree question to the statement that, for a lift $D$ and $J = (I_{d_1})$, one has $D(x_j) \in \sqrt J$; this settles the case where $J$ is radical. Theorem 2.2 handles the non-reduced case. Lemma 2.3 shows that $J$ involves only unmoved variables. The $Q$-adic leading derivation of Step 3, together with Lemma 2.1, then rules out a nonzero derivation.
2. Characteristic $0$ is used in Lemma 2.1 (the exponential on all of $k[x_H]$, and $k$ infinite) and in Lemma 2.3. Positive characteristic is open for Theorem 2.4.

## References

- [S] *Sharp degree bounds for negative-weight derivations of graded Artinian algebras: a proof of the optimal generalized Halperin conjecture* (Hexagon 2612.04004). Unrefereed preprint; only its definitions and the reduction quoted in Remark 1 are referred to.
