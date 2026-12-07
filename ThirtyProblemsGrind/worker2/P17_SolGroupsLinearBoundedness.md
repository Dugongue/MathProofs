# P17: Linear Boundedness for Two-Exponent Divisibility Atoms in Sol Groups

**Problem P17.** *Equations in Sol groups (e.g. $G = \mathbb{Z}[\varphi] \rtimes \langle t \rangle$ with $t v t^{-1} = u v$, $u = \varphi^2$) are undecidable (Gray–Levine, arXiv:2512.07690, §6.1).*

---

## Relation to `MathProofs/SolGroupExponentWindows/Proof.md`

In `SolGroupExponentWindows/Proof.md`, it is proved that:
- Multiplication on exponents is definable $\iff$ an **exponential window** exists (Theorem W), which implies undecidability of equations in $G$.
- **Conjecture LB** asserts that every definable relation $R \subseteq \mathbb{Z}^2$ with finite fibers ($\sup\{|b| : (a, b) \in R\} < \infty$ for all $a \in \mathbb{Z}$) is linearly bounded ($|b| \le C(|a| + 1)$). Conjecture LB would rule out definable multiplication on exponents.
- Section 4 of `SolGroupExponentWindows/Proof.md` proved a linear bound $|z_j| \le C''(1 + M)$ from a single divisibility atom $F(u^z) \mid G(u^z)$ **only under the restrictive assumption that $G$ does not involve $X_j$**.

Here we **remove that restriction completely** for two-exponent divisibility atoms (and finite conjunctions of them, which by Cramer's rule capture every square nonsingular module-elimination system $A(u^a, u^b)\mathbf{v} = \mathbf{b}(u^a, u^b)$ with no auxiliary exponent variables!).

---

## Theorem: Conjecture LB Holds for Every Two-Exponent Divisibility Atom

**Theorem.** *Let $\mathcal{O} = \mathbb{Z}[\varphi]$, $u = \varphi^2$, and let $F, G \in \mathcal{O}[X^{\pm 1}, Y^{\pm 1}]$ be Laurent polynomials. Consider the relation*
$$R := \bigl\{(a, b) \in \mathbb{Z}^2 : F(u^a, u^b) \mid G(u^a, u^b) \text{ in } \mathcal{O}\bigr\}.$$
*Then there exists a constant $C = C(F, G) > 0$ such that for **every** $a \in \mathbb{Z}$ whose fiber $R_a := \{b \in \mathbb{Z} : (a, b) \in R\}$ is **finite**, every $b \in R_a$ satisfies*
$$|b| \le C(|a| + 1).$$

*In particular, no finite conjunction of two-exponent divisibility atoms (and hence no square nonsingular module system $A(u^a, u^b)\mathbf{v} = \mathbf{b}(u^a, u^b)$ without auxiliary exponent variables) can define an exponential window or a superlinearly growing finite-fiber relation.*

---

## Proof

Let $\sigma_1, \sigma_2 \colon \mathbb{Q}(\varphi) \hookrightarrow \mathbb{R}$ be the two real embeddings, with $\sigma_1(u) = u > 1$ and $\sigma_2(u) = u^{-1} \in (0, 1)$. For any nonzero Laurent polynomial $H(X, Y) = \sum_{j = d_{\min}}^{d_{\max}} h_j(X) Y^j \in \mathcal{O}[X^{\pm 1}, Y^{\pm 1}]$ (with $h_{d_{\max}}, h_{d_{\min}} \neq 0$), define its **$Y$-span**
$$\Delta_Y(H) := d_{\max} - d_{\min} \in \mathbb{Z}_{\ge 0}.$$

If $F \equiv 0$, then $R_a$ is either empty or $\{b : G(u^a, u^b) = 0\}$; for any $a$ with $G(u^a, Y) \not\equiv 0$, the Cauchy root bound on the nonzero Laurent polynomial $G(u^a, Y)$ immediately gives $|b| \le C_0(|a| + 1)$ (while $G(u^a, Y) \equiv 0$ gives an infinite fiber $R_a = \mathbb{Z}$). Thus we may assume $F \not\equiv 0$ and $G \not\equiv 0$.

### Step 1: Reduction to $\Delta_Y(G) < \Delta_Y(F)$ via Euclidean Division in $Y$

Perform Euclidean division of $G(X, Y)$ by $F(X, Y)$ as Laurent polynomials in $Y$ over the fraction field $\mathbb{Q}(\varphi)(X)$: clearing denominators in $\mathcal{O}[X^{\pm 1}]$ yields a nonzero $c(X) \in \mathcal{O}[X^{\pm 1}]$ and $Q, \widetilde{R} \in \mathcal{O}[X^{\pm 1}, Y^{\pm 1}]$ such that
$$c(X) G(X, Y) = Q(X, Y) F(X, Y) + \widetilde{R}(X, Y),$$
where either $\widetilde{R} \equiv 0$ or $\Delta_Y(\widetilde{R}) < \Delta_Y(F)$. (Specifically, shift both $F, G$ by powers of $Y$ so their minimum $Y$-exponents are $0$, divide as ordinary polynomials in $Y$ over $\mathbb{Q}(\varphi)(X)$, and clear the denominators by multiplying by a power of the leading $Y$-coefficient of $F$.)

Note that $c(u^a) = 0$ for only finitely many $a \in \mathbb{Z}$; increasing $C$ handles those finitely many $a$ (since we only consider $a$ with finite fiber $R_a$). Thus assume $c(u^a) \neq 0$.

### Step 2: The Exact-Divisibility Case $\widetilde{R}(u^a, Y) \equiv 0$ Always Yields an Infinite (or Empty) Fiber

Suppose $\widetilde{R}(u^a, Y) \equiv 0$ (which includes the case $\widetilde{R} \equiv 0$). Then for every $b \in \mathbb{Z}$,
$$c(u^a) G(u^a, u^b) = Q(u^a, u^b) F(u^a, u^b).$$
If $R_a$ is nonempty, pick $b_0 \in R_a$. If $F(u^a, u^{b_0}) = 0$, then $G(u^a, u^{b_0}) = 0$, and $F(u^a, Y)$ has only finitely many roots; wait — if $F(u^a, u^{b_0}) \neq 0$, then $c(u^a) \mid Q(u^a, u^{b_0})$ in $\mathcal{O}$. Since $u$ is a unit in $\mathcal{O}$ and $\mathcal{O} / c(u^a)\mathcal{O}$ is a **finite** ring, $u$ has finite multiplicative order $M_a \ge 1$ modulo $c(u^a)\mathcal{O}$. Then for every $k \in \mathbb{Z}$,
$$Q(u^a, u^{b_0 + k M_a}) \equiv Q(u^a, u^{b_0}) \equiv 0 \pmod{c(u^a)\mathcal{O}},$$
which implies $F(u^a, u^{b_0 + k M_a}) \mid G(u^a, u^{b_0 + k M_a})$ for **all** $k \in \mathbb{Z}$! Thus $R_a$ is **infinite**, contradicting the hypothesis that $R_a$ is finite!

(If every $b_0 \in R_a$ had $F(u^a, u^{b_0}) = 0$, then $b_0$ is a root of the nonzero polynomial $F(u^a, Y)$, so $|b_0| \le C_1(|a| + 1)$ by the Cauchy root bound!)

### Step 3: Norm Asymptotics When $\widetilde{R}(u^a, Y) \not\equiv 0$ and $\Delta_Y(\widetilde{R}) < \Delta_Y(F)$

For every $b \in R_a$, we have $F(u^a, u^b) \mid \widetilde{R}(u^a, u^b)$ in $\mathcal{O}$.
- If $\widetilde{R}(u^a, u^b) = 0$, then $u^b$ is a root of the nonzero Laurent polynomial $\widetilde{R}(u^a, Y)$, so $|b| \le C_2(|a| + 1)$ by the Cauchy root bound (uniformly for all $a$ outside the finite set where the leading/trailing $Y$-coefficients of $\widetilde{R}$ vanish).
- Otherwise $\widetilde{R}(u^a, u^b) \neq 0$, so $F(u^a, u^b) \neq 0$ and
  $$|N(F(u^a, u^b))| \le |N(\widetilde{R}(u^a, u^b))|.$$

Write $F(X, Y) = \sum_{j = d_{\min}}^{d_{\max}} p_j(X) Y^j$ with $p_{d_{\max}}, p_{d_{\min}} \not\equiv 0$. Exclude the finite set of $a \in \mathbb{Z}$ where $p_{d_{\max}}(u^a) = 0$ or $p_{d_{\min}}(u^a) = 0$ (absorbed into $C$). There exist constants $D_0, K_0 > 0$ depending only on $F$ such that for all $j$ and both embeddings $\sigma \in \{\sigma_1, \sigma_2\}$,
$$|\sigma(p_j(u^a))| \le K_0 u^{D_0 |a|}.$$
Since $p_{d_{\max}}(u^a) \in \mathcal{O} \setminus \{0\}$ has $|N(p_{d_{\max}}(u^a))| \ge 1$, Liouville's inequality gives
$$|\sigma_1(p_{d_{\max}}(u^a))| \ge \frac{1}{|\sigma_2(p_{d_{\max}}(u^a))|} \ge K_0^{-1} u^{-D_0 |a|},$$
and symmetrically $|\sigma_2(p_{d_{\min}}(u^a))| \ge K_0^{-1} u^{-D_0 |a|}$.

Now suppose $b \ge (2 D_0 + 1)|a| + C_3$ (with $C_3$ sufficiently large depending only on $F$). Then in $\sigma_1$, every lower-degree term $j < d_{\max}$ satisfies
$$|\sigma_1(p_j(u^a))| u^{j b} \le K_0 u^{D_0 |a|} u^{(d_{\max} - 1) b} \le \frac{1}{2 \Delta_Y(F) + 2} |\sigma_1(p_{d_{\max}}(u^a))| u^{d_{\max} b},$$
so by the triangle inequality,
$$|\sigma_1(F(u^a, u^b))| \ge \frac{1}{2} |\sigma_1(p_{d_{\max}}(u^a))| u^{d_{\max} b} \ge \frac{1}{2 K_0} u^{-D_0 |a| + d_{\max} b}.$$
Symmetrically, in $\sigma_2$ (where $\sigma_2(u) = u^{-1}$), the $j = d_{\min}$ term dominates for $b \ge (2 D_0 + 1)|a| + C_3$:
$$|\sigma_2(F(u^a, u^b))| \ge \frac{1}{2 K_0} u^{-D_0 |a| - d_{\min} b}.$$
Multiplying the two real embeddings gives
$$|N(F(u^a, u^b))| \ge \frac{1}{4 K_0^2} u^{-2 D_0 |a| + \Delta_Y(F) b}.$$
On the other hand, writing $\widetilde{R}(X, Y) = \sum_{j = e_{\min}}^{e_{\max}} r_j(X) Y^j$ with $\Delta_Y(\widetilde{R}) = e_{\max} - e_{\min} \le \Delta_Y(F) - 1$, trivial triangle-inequality bounds in $\sigma_1$ and $\sigma_2$ give
$$|N(\widetilde{R}(u^a, u^b))| \le K_1 u^{2 D_1 |a| + \Delta_Y(\widetilde{R}) b}$$
for all $b \ge 0$. Comparing the lower bound on $|N(F)|$ with the upper bound on $|N(\widetilde{R})|$ yields
$$\bigl(\Delta_Y(F) - \Delta_Y(\widetilde{R})\bigr) b \le 2(D_0 + D_1)|a| + \log_u(4 K_0^2 K_1).$$
Since $\Delta_Y(F) - \Delta_Y(\widetilde{R}) \ge 1$, this forces $b \le C(|a| + 1)$. Replacing $Y$ by $Y^{-1}$ gives the identical bound $-b \le C(|a| + 1)$ for $b < 0$. $\blacksquare$

---

## Structural Consequence for P17

This proves that **any** construction of an exponential window in $G_{\mathrm{Sol}}$ (needed for the exponent-multiplication route via Theorem W of `SolGroupExponentWindows/Proof.md`) **must** use either:
1. Auxiliary existential **exponent** variables $c_1, \dots, c_s \in \mathbb{Z}$ (beyond $(a, b)$), OR
2. Non-square / non-full-rank module systems whose Smith normal form involves a **nontrivial GCD** $\gcd(D_1(u^a, u^b), \dots, D_s(u^a, u^b)) \mid E_j(u^a, u^b)$ (where $\gcd$ can drop the norm below the Newton-span lower bound of each individual minor $D_i$).
