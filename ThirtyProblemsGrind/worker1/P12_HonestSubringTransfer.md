# P12 Partial Advance: Honest Subring Transfer and Localization Equivalence for NP = D

## 1. Main Results

Recall from `ShortSolutionsPolynomialRings/README.md` that a language $L \subseteq R$ (over a ring $R$ with bit length $\ell$, such as $\mathbb{Z}$, $\mathbb{Q}$, $\mathcal{O}_K$, or $K$) is **honestly Diophantine over $R$** if there exist a fixed polynomial $F(x, \mathbf{w})$ over $R$ and a polynomial $p$ such that:
- if $x \in L$, then $F(x, \mathbf{w}) = 0$ has a solution $\mathbf{w}$ in $R$ with $\ell(\mathbf{w}) \le p(\ell(x))$;
- if $x \notin L$, then $F(x, \mathbf{w}) = 0$ has no solution in $R$ of any length.

"$\mathrm{NP} = D$ over $R$" means every $L \in \mathrm{NP}$ is honestly Diophantine over $R$.

**Theorem 1 (Unconditional Honest Subring Transfer).**
Let $K$ be a number field of degree $N$, and let $R \subseteq K$ be any unital subring with fraction field $K$ (e.g., $R = \mathcal{O}_K$, $R = \mathcal{O}_K[1/M]$, or $R = \mathbb{Z}[1/M]$ when $K = \mathbb{Q}$). If a set $L \subseteq R^m$ is honestly Diophantine over $K$ (with integer coefficients), then $L$ is honestly Diophantine over $R$.

In particular, for every number field $K$:
$$\mathrm{NP} = D \text{ over } K \;\Longrightarrow\; \mathrm{NP} = D \text{ over } \mathcal{O}_K \text{ (and over every } \mathcal{O}_K[1/M]\text{)}.$$

**Theorem 2 (Localization Equivalence for $\mathrm{NP} = D$ over $\mathbb{Q}$, given Yu).**
Assume Yu's theorem ($\mathrm{NP} = D$ over $\mathbb{Z}$). The following are equivalent:
1. $\mathrm{NP} = D$ over $\mathbb{Q}$;
2. $\mathbb{Z}$ is honestly Diophantine in $\mathbb{Q}$;
3. There exist an integer $N \ge 1$ and an honestly Diophantine set $S \subseteq \mathbb{Q}$ over $\mathbb{Q}$ such that $\mathbb{Z} \subseteq S \subseteq \mathbb{Z}[1/N]$.

---

## 2. Proof of Theorem 1

By `BilinearArithmeticAndTopology/Arithmetic.md` (§1, "An exact transfer from the fraction field"), let $r = \lfloor \log_2 N \rfloor + 1$ and fix disjoint pairs of rational primes $(a_i, b_i)$ ($1 \le i \le r$) with $a_i, b_i \equiv 1 \pmod 8$ and $b_i \equiv 1 \pmod{a_i}$. Set
$$G_i(X) := (X^2 - a_i)(X^2 - b_i)(X^2 - a_i b_i) \in \mathbb{Z}[X].$$
Given a system $\Sigma(u, y) = 0$ over $K$ defining $L$ honestly (with integer coefficients), form $\Sigma^\#(u, v, t, \mathbf{x}, \mathbf{z})$ over $R$ by replacing $y = v/t$ (homogenizing each equation of degree $e$ in $y$ to $t^e F(u, v/t) = 0$) and adjoining the $r$ sextic guard equations
$$t z_i = G_i(x_i) \qquad (1 \le i \le r).$$
As proved in `Arithmetic.md`:
- *(Soundness)* No solution over $K$ can have $t = 0$ (since $G_i(x_i) = 0$ for all $1 \le i \le r$ generates a multiquadratic extension of degree $2^r > N = [K:\mathbb{Q}]$). Hence every solution of $\Sigma^\#$ in $R$ yields a solution $y = v/t \in K^n$ of $\Sigma(u, y) = 0$.
- *(Completeness & polynomial bit length)* Suppose $u \in L$ has a witness $y \in K^n$ of total bit length $\le p(\ell(u))$. Write $y = v/t$ with $v \in R^n$ and $t \in \mathbb{Z}_{>0}$ a common integer denominator of the coordinates of $y$ in a fixed $\mathbb{Q}$-basis of $K$ contained in $R$. Then $\ell(t), \ell(v) = O(p(\ell(u)))$.
  By `Arithmetic.md`, for every $i \in \{1, \dots, r\}$, the congruence $G_i(x) \equiv 0 \pmod{t}$ has an integer solution (via quadratic reciprocity, Hensel lifting, and CRT). Reducing that solution modulo $t$ yields an integer $x_i \in \{0, 1, \dots, t - 1\}$ with $t \mid G_i(x_i)$. Setting $z_i := G_i(x_i) / t \in \mathbb{Z} \subseteq R$, we have
  $$0 \le x_i < t \implies \ell(x_i) \le \ell(t), \qquad |z_i| \le \frac{|G_i(x_i)|}{t} = O_i(t^5) \implies \ell(z_i) \le 5 \ell(t) + O_i(1).$$
  Thus all witnesses $(v, t, \mathbf{x}, \mathbf{z}) \in R^{n+1+2r}$ have bit length $O(p(\ell(u)))$, proving that $L$ is honestly Diophantine over $R$. (Collapsing $\Sigma^\#$ to a single polynomial via $A^\ell - 2 B^\ell$ for a fixed prime $\ell > N$ preserves bit length.) $\blacksquare$

---

## 3. Proof of Theorem 2

$(1) \iff (2)$ is `ShortSolutionsPolynomialRings/README.md` Theorem 5(a).
$(2) \implies (3)$ is immediate with $N = 1$ and $S = \mathbb{Z}$.
For $(3) \implies (2)$: suppose $S \subseteq \mathbb{Q}$ is honestly Diophantine over $\mathbb{Q}$ with $\mathbb{Z} \subseteq S \subseteq \mathbb{Z}[1/N]$. For each prime $\ell \mid N$, `ShortSolutionsPolynomialRings/README.md` (proof of Theorem 5(b)) constructs an honestly Diophantine set $S_\ell \subseteq \mathbb{Q}$ over $\mathbb{Q}$ (as a finite union of integer shifts of traces of norm-1 elements of a rational quaternion algebra ramified at $\ell$ and one auxiliary prime $\ell'$, with polynomial-bit witnesses via Cassels' bound) satisfying
$$\mathbb{Z} \subseteq S_\ell \subseteq \mathbb{Z}_{(\ell)} \cap \mathbb{Q}.$$
Form the finite intersection $T := S \cap \bigcap_{\ell \mid N} S_\ell$ (combining defining equations over $\mathbb{Q}$ as a sum of squares). Then:
- Since $\mathbb{Z} \subseteq S$ and $\mathbb{Z} \subseteq S_\ell$ for every $\ell \mid N$, every $x \in \mathbb{Z}$ lies in $T$ with polynomial-bit witnesses.
- Conversely, every $x \in T$ lies in $\mathbb{Z}[1/N] \cap \bigcap_{\ell \mid N} \mathbb{Z}_{(\ell)} = \mathbb{Z}$.

Hence $T = \mathbb{Z}$ is honestly Diophantine in $\mathbb{Q}$. $\blacksquare$
