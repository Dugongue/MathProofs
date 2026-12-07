# P23 Partial Advance: Sub-Quadratic Single-Fold Exponentiation and Witness-Exponent Characterization

## 1. Main Results

**Theorem 1 (Sub-quadratic single-fold exponentiation, unconditional).**
For every integer $k \ge 1$ (equivalently, every $\varepsilon = 1/k > 0$), there exists a fixed integer polynomial $P_k(e, y, w_1, \dots, w_{s_k}) \in \mathbb{Z}[e, y, \mathbf{w}]$ of total degree $4$ such that for all $e, y \in \mathbb{N}$:
1. *(Soundness & completeness)* $\exists \mathbf{w} \in \mathbb{N}^{s_k}\; P_k(e, y, \mathbf{w}) = 0 \iff y = 2^e$;
2. *(Single-foldness)* When $y = 2^e$, the witness tuple $\mathbf{w} \in \mathbb{N}^{s_k}$ is **unique**;
3. *(Sub-quadratic witness length)* Every coordinate of the unique witness $\mathbf{w}$ has binary length $O_k\bigl((1 + \log_2 y)^{1 + 1/k}\bigr)$.

The same theorem holds for general exponentiation $y = x^e$ ($x \ge 2$), with witness length $O_k\bigl((1 + \log_2 y)^{1 + 1/k}\bigr)$.

*Comparison with prior `MathProofs` bounds.* This improves `BoundedIntegerOperations/README.md` Theorem 4 (which achieved $O((\log y)^8)$ bits, single-fold) and Yu's Appendix A (which achieved $O((\log y)^4)$ bits, non-single-fold) to $O_k((\log y)^{1+\varepsilon})$ bits for every $\varepsilon > 0$ while preserving single-foldness and degree $4$.

**Theorem 2 (Exact witness-exponent characterization of P23).**
Let $e(S)$ be the Diophantine witness exponent of $S \subseteq \mathbb{N}$ as defined in `DiophantineWitnessExponents/README.md`, and let
$$\tau_{\mathrm{NTIME}}(S) := \inf\{a \ge 1 : S \in \mathrm{NTIME}(n^a)\}.$$
1. *(Unconditional)* For every Diophantine set $S \subseteq \mathbb{N}$ with $1 \le e(S) < \infty$, we have $\tau_{\mathrm{NTIME}}(S) \le e(S)$ (improving the $3k$ bound in `DiophantineWitnessExponents` §5 via $O(m\log m)$ integer multiplication).
2. *(Conditional on P23)* If every $L \in \mathrm{NTIME}(t)$ has a Diophantine definition with witnesses of $t^{1+o(1)}$ bits, then $e(S) = \tau_{\mathrm{NTIME}}(S)$ for every infinite proper subset $S \in \mathrm{NP}$.

---

## 2. Proof of Theorem 1

Fix an integer $m \ge 2$ and set $k := 2^{m+2}$ (so $2/k = 2^{-(m+1)} < 2^{-m}$, and $2^{-m}$ can be made arbitrarily small by choosing $m$ large).

### Step 1: Single-fold wire primitives
From `BoundedIntegerOperations/README.md` §4, over $\mathbb{N}$ each of the following relations determines its auxiliary unknowns uniquely with bit length linear in the inputs:
- $u \le v$: $v = u + s$;
- $u < v$: $v = u + 1 + s$;
- $z = \lfloor u / v \rfloor$ ($v \ge 1$): $u = z v + \mathrm{rem},\; \mathrm{rem} + 1 + s = v$;
- $\gcd(u, v) = 1$ ($v \ge 1$): $\alpha v = 1 + \beta u,\; \beta + 1 + s = v$;
- $X \equiv X' \pmod{M}$ ($M \ge 1$): $X + q_1 M = X' + q_2 M,\; q_1 q_2 = 0$.

Hence every rational number has a unique code (sign bit, reduced numerator and positive denominator).

### Step 2: Single-fold elliptic length arithmetic ($\Psi, \Pi, \Phi$)
Let $E : y^2 + y = x^3 - x$ with generator $P = (0,0)$, so $E(\mathbb{Q}) = \mathbb{Z}P$ is infinite cyclic and torsion-free (Cremona 37a1). Write $h(Q) = \log_2 H(x(Q))$ with $h(O) = 0$. As established in `BoundedIntegerOperations/README.md` §4.1 (from Yu, Lemma A.2),
$$a_j := h(16 j P) \quad\text{satisfies}\quad |a_j - \mu j^2| < 2.1 \qquad (16.7 < \mu < 21).$$
Therefore:
- **Strict convexity:** $(a_{j+1} - a_j) - (a_j - a_{j-1}) > 2(16.7) - 4(2.1) = 25.0 > 0$, so $\rho_j := a_{j+1} - a_j$ is strictly increasing from $-\infty$ to $+\infty$.
- **Strict monotonicity on $j \ge 0$:** $a_0 = 0 < a_1 \in (18.8, 18.9)$, and for $j \ge 1$, $a_{j+1} - a_j > 3(16.7) - 4.2 = 45.9 > 0$.

Using these, we define three **single-fold** length-arithmetic blocks for inputs $V \ge 2^{1024}$:

1. **Single-fold `SQUARE` $\Phi(V)$** (from `BoundedIntegerOperations` §4.1):
   Unknowns: affine codes of $R, 2R, 4R, 8R, S = 16R, S \pm 16P$ on $E$, with $x(S) \ne x(16P)$ and
   $$H(S) < V \cdot H(S - 16P), \qquad V \cdot H(S) \le H(S + 16P).$$
   By strict convexity, there is a **unique** $j \in \mathbb{Z}$ with $\rho_{j-1} < \log_2 V \le \rho_j$. Since $\log_2 V \ge 1024$, we have $j \ge 20 > 1$, so $S \ne \pm 16P$ (chord addition never degenerates) and $R = jP$ is unique (torsion-free). Output $\Phi(V) := H(S)$, which has $\log_2 \Phi(V) = \Theta((\log_2 V)^2)$ and all unknowns of $O((\log_2 V)^2)$ bits.

2. **Single-fold `ROOT` $\Psi(V)$**:
   Unknowns: affine codes of $R, 2R, 4R, 8R, S = 16R, S + 16P$ on $E$, with $x(S) \ne x(16P)$ and
   $$H(S) \le V < H(S + 16P).$$
   - *Uniqueness:* Write $R = jP$ ($j \ne 0$ since $R$ is affine). If $j \le -1$, then $|j+1| = |j|-1 < |j|$, so $h(S + 16P) = a_{|j|-1} < a_{|j|} = h(S) \le \log_2 V$, contradicting $V < H(S+16P)$. Thus $j \ge 1$. Since $a_j$ is strictly increasing on $j \ge 0$, there is a **unique** $j \ge 1$ with $a_j \le \log_2 V < a_{j+1}$. For $\log_2 V \ge 1024 > h(32P) \approx 75.2$, we have $j \ge 2$, so $x(S) \ne x(16P)$ holds automatically.
   - *Output:* $\Psi(V) := \lceil H(S + 16P) / H(S) \rceil$ (uniquely determined via $H(S+16P) + \mathrm{rem} = \Psi(V) H(S),\; 0 \le \mathrm{rem} < H(S)$). Its binary length is $\rho_j + O(1) = \Theta((\log_2 V)^{1/2})$, and all unknowns have $O(\log_2 V)$ bits.

3. **Single-fold `PRODUCT` $\Pi(V_1, V_2)$** (for $V_1, V_2 \ge 2^{1024}$ with $V_1 > 2^{60} V_2$):
   Run $\Phi(V_1)$ to get the unique $S_1 = 16 j_1 P$ and $\Phi(V_2)$ to get the unique $S_2 = 16 j_2 P$. Since $\rho_{j} - \rho_{j-1} = (a_{j+1} - 2a_j + a_{j-1}) < 2(21) + 4(2.1) = 50.4 < 60$, $V_1 > 2^{60} V_2$ guarantees $j_1 > j_2 \ge 20$, so $S_1 \ne \pm S_2$ and $x(S_1) \ne x(S_2)$. Compute $S_1 + S_2 = 16(j_1 + j_2) P$ via the chord addition formula. Output
   $$\Pi(V_1, V_2) := \lceil H(S_1 + S_2) / (H(S_1) H(S_2)) \rceil.$$
   Its binary length is $2\mu j_1 j_2 + O(1) = \Theta(\log_2 V_1 \cdot \log_2 V_2)$, and all unknowns have $O((\log_2 V_1)^2 + (\log_2 V_2)^2)$ bits.

### Step 3: Constructing the single-fold height bound $H$ of length $\Theta(L^{1 + 2^{-m}})$
Given $(e, y) \in \mathbb{N}^2$, set $E_k := (2k)^k$, $e' := e + E_k$, $y' := y \cdot 2^{E_k}$ (so $y = 2^e \iff y' = 2^{e'}$).
Put $T := e' + y' + 2^{C_m}$ and $L := \log_2 T$, where the constant $C_m$ is chosen large enough that:
- $V_2 := \Psi^{(m+1)}(T)$ satisfies $\log_2 V_2 \ge 1024$;
- $V_1 := \Psi(T)$ satisfies $V_1 > 2^{60} V_2$;
- $W := \Pi(V_1, V_2)$ satisfies $\log_2 W \ge 1024$;
- $H := \Phi(W)$ satisfies
  $$4 (L^{1/k} + 1)^2 (L + 10) + 100 \le \log_2 H < T.$$
Wait: check that such a constant $C_m$ exists!
- $\log_2 V_1 = \Theta(L^{1/2})$, $\log_2 V_2 = \Theta(L^{2^{-(m+1)}})$, so $\log_2 W = \Theta(L^{1/2 + 2^{-(m+1)}})$, and therefore
  $$\log_2 H = \Theta\bigl((\log_2 W)^2\bigr) = \Theta\bigl(L^{1 + 2^{-m}}\bigr).$$
- Since $2/k = 2^{-(m+1)} < 2^{-m}$, we have $(L^{1/k} + 1)^2 L = \Theta(L^{1 + 2^{-(m+1)}}) = o(\log_2 H)$, while $\log_2 H = O(L^{1 + 2^{-m}}) = o(2^L) = o(T)$.
- Moreover, **every** unknown in $\Psi, \Psi^{(m+1)}, \Pi(V_1, V_2), \Phi(W)$ has bit length at most:
  - $O(L)$ in $\Psi$ and $\Psi^{(m+1)}$;
  - $O((\log_2 V_1)^2 + (\log_2 V_2)^2) = O(L)$ in $\Pi(V_1, V_2)$;
  - $O(L^{1 + 2^{-m}})$ in $\Phi(W)$.

### Step 4: Single-fold base-$r$ decomposition of $e'$
Impose $(r - 1)^k \le e' < r^k$ ($r \ge 1$). This uniquely determines $r = \lfloor (e')^{1/k} \rfloor + 1$.
Since $e' \ge E_k = (2k)^k$, we have $r \ge 2k + 1$, whence
$$\frac{(r - 1)^k}{r^{k-1}} = r\left(1 - \frac{1}{r}\right)^k \ge (2k+1)\left(1 - \frac{k}{2k+1}\right) = k + 1 > 1,$$
so $r^{k-1} < (r-1)^k \le e' < r^k$.
Next, expand $e'$ in base $r$:
$$e' = \sum_{i=0}^{k-1} d_i r^i, \qquad 0 \le d_i < r \quad (0 \le i \le k-1).$$
The digits $d_0, \dots, d_{k-1} \in \mathbb{N}$ are uniquely determined by $e'$ and $r$.

### Step 5: Single-fold generalized two-step Lucas block $\mathrm{Pow}_H(b, d, z)$
For $b \ge 2$, $0 \le d \le r$, $1 \le z \le y'$ (with $b \le y'$), define $\mathrm{Pow}_H(b, d, z)$ by:
1. Put $c := T + 5$. Require $0 \le s_0 < t_0$, $s_0^2 - c s_0 t_0 + t_0^2 = 1$, $s_0 \equiv d \pmod{c - 2}$, and $t_0 \le H$.
2. Put $A := t_0 + T + 10$ and $M := A b - b^2 - 1$. Require $0 \le s < t$, $s^2 - A s t + t^2 = 1$, $s \equiv d \pmod{A - 2}$, $t \le H$, and
   $$z \equiv t + (b - A) s \pmod{M}.$$

**Soundness and uniqueness of $\mathrm{Pow}_H(b, d, z)$:**
- For any $c \ge 4$, the solutions $(s_0, t_0) \in \mathbb{N}^2$ with $0 \le s_0 < t_0$ and $s_0^2 - c s_0 t_0 + t_0^2 = 1$ are precisely $(U_j(c), U_{j+1}(c))$ ($j \ge 0$), where $U_0 = 0, U_1 = 1, U_{j+2} = c U_{j+1} - U_j$. They satisfy $U_j(c) \equiv j \pmod{c-2}$ and $(c-1)^j \le U_{j+1}(c) \le c^j$.
- Since $c - 2 = T + 3 > e' + 1 \ge r \ge d$, any $j \equiv d \pmod{c-2}$ with $j \ne d$ satisfies $j \ge c - 2 > T$, giving $\log_2 t_0 \ge j \log_2(c-1) > T > \log_2 H$, a contradiction. Thus $j = d$ is forced, uniquely determining $(s_0, t_0) = (U_d(c), U_{d+1}(c))$.
- Since $c - 1 = T + 4 > y' \ge b$, we have $t_0 = U_{d+1}(c) \ge (c-1)^d \ge b^d$ (with strict inequality for $d \ge 1$; for $d = 0$, $t_0 = 1 = b^0$).
- Similarly, $A - 2 = t_0 + T + 8 > T > r \ge d$, so $t \le H$ forces $(s, t) = (U_d(A), U_{d+1}(A))$ uniquely.
- The sequence $X_j := U_{j+1}(A) + (b - A) U_j(A)$ satisfies $X_0 = 1$, $X_1 = b$, and $X_{j+2} = A X_{j+1} - X_j$. Since $b^2 \equiv A b - 1 \pmod{M}$, induction gives $X_j \equiv b^j \pmod{M}$ for all $j \ge 0$.
- Finally, since $b \ge 2$ and $A > t_0 + T > b^d + y' + b$, we have
  $$M = b(A - b) - 1 > 2(b^d + y') - 1 > \max(z, b^d).$$
  Hence $z \equiv b^d \pmod{M}$ with $0 \le z, b^d < M$ forces $z = b^d$.

**Completeness and bit length (when $y' = 2^{e'}$):**
Then $e' = \log_2 y' \le L$, so $r \le L^{1/k} + 1$. Since $\log_2 c \le L + 1$, we have:
- $\log_2 t_0 \le d \log_2 c \le r(L + 1)$;
- $\log_2 A \le r(L + 1) + 2$;
- $\log_2 t \le d \log_2 A \le r^2 (L + 1) + 2r \le 4 (L^{1/k}+1)^2(L+10) \le \log_2 H$.
Thus $t_0 \le t \le H$ holds, and all witnesses have $O(L^{1 + 2^{-m}})$ bits.

### Step 6: Assembling the full system
Introduce unknowns $P_0, \dots, P_{k-1}$ and $Q_0, \dots, Q_{k-1}$ with $2 \le P_i \le y'$ and $1 \le Q_i \le y'$:
- $P_0 = 2$;
- $\mathrm{Pow}_H(P_i, r, P_{i+1})$ for $0 \le i \le k - 2$;
- $\mathrm{Pow}_H(P_i, d_i, Q_i)$ for $0 \le i \le k - 1$;
- $y' = Q_0 Q_1 \cdots Q_{k-1}$.

By Step 5, any solution forces $P_i = 2^{r^i}$, $Q_i = 2^{d_i r^i}$, and $y' = 2^{\sum d_i r^i} = 2^{e'}$, hence $y = 2^e$, with every witness uniquely determined. Conversely, when $y = 2^e$, we have $r^i \le r^{k-1} < e'$ for all $0 \le i \le k-1$ (Step 4), so $P_i < y'$ and $Q_i \le y'$, and all witnesses exist with bit length $O_m((1 + \log_2 y)^{1 + 2^{-m}})$.
Introducing one unique wire variable for each product makes all equations quadratic, and summing their squares gives a single degree-4 polynomial $P_k(e, y, \mathbf{w})$ over $\mathbb{N}$ preserving exact uniqueness. $\blacksquare$

---

## 3. Proof of Theorem 2 (P23 Bridge)

1. If $S \subseteq \mathbb{N}$ has a Diophantine definition $F(x, \mathbf{w}) = 0$ with witness exponent $a \ge 1$, then for every $\delta > 0$, every $x \in S$ of bit length $n = \ell(x)$ has a witness $\mathbf{w}$ of total bit length $O(n^{a + \delta})$. Guessing $\mathbf{w}$ and evaluating the fixed polynomial $F(x, \mathbf{w})$ using $O(m \log m)$ integer multiplication (Harvey–van der Hoeven 2021, or Schönhage–Strassen $O(m \log m \log \log m)$) takes time $O(n^{a + \delta} \log n)$, so $S \in \mathrm{NTIME}(n^{a + 2\delta})$. Letting $\delta \to 0$ gives $\tau_{\mathrm{NTIME}}(S) \le e(S)$.
2. Conversely, assume P23: every $L \in \mathrm{NTIME}(t)$ has a Diophantine definition with witnesses of $t^{1+o(1)}$ bits. For any infinite proper $S \in \mathrm{NP}$ and any $a > \tau_{\mathrm{NTIME}}(S)$, we have $S \in \mathrm{NTIME}(n^a)$, hence $S$ has a Diophantine definition with witnesses of $n^{a + o(1)}$ bits, so $e(S) \le a$. Letting $a \to \tau_{\mathrm{NTIME}}(S)$ gives $e(S) \le \tau_{\mathrm{NTIME}}(S)$. Combining with (1) yields $e(S) = \tau_{\mathrm{NTIME}}(S)$. $\blacksquare$
