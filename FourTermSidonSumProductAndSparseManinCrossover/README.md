# Four-Term Eventual-Sidon Rigidity, Sum-Product Expansion, and Sparse Quadratic-Sum Systems: Crossover with the Manin Programme

**Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00882` or `hexagon:2612.00884`.

This package crosses two recent unaudited AI-written works on the arithmetic consequences of announced uniform Diophantine bounds with three pillars of the Manin programme: the **sparse four-term Diophantine hierarchy and abc-inert cores** (`InfMultiplicityInertnessOfAffineHypersurfaces` `4447df6`, `AbcCoreLawForDiophantineDecision` `ad51da3`, `RankTwoShaBombieriLangAndFourCubeInertCrossover`), the **Two-Keys Law** (`LengthThreeClosingRelationLaw` `8d55ded`, `BilinearReadOutIgnitionLaw` `2eb5f05`), and the **finite-box complexity of bilinear and quadratic-sum Manin systems** (`FeasibleManinBilinearSystems` `0eaa0f3`, `ArchimedeanCompactnessLaw` `0732197`, `CompactnessIsCertificateLength` `1949efd`).

The two external inputs are:
1. **`hexagon:2612.00882`** (AI-written, unaudited, marked `withdrawn` on Hexagon; conditional on the 7 December 2026 announced Lean statements of L. Alpöge and an anonymous collaborator, whose proof bodies end in `sorry`): for every integer $r \ge k_0 := 2\operatorname{ack}(13, 30) + 9$, the four-term equal-power equation $x^r + y^r = z^r + w^r$ has only trivial positive integer solutions ($\{x, y\} = \{z, w\}$), proving Conjecture 6.3 of Croot, Mao, and Yip (2026) and answering Erdős and Graham (1980, Problem #324).
2. **`hexagon:2612.00884`** (AI-written, unaudited, marked `withdrawn` on Hexagon; conditional on the same 7 December 2026 announced Lean statements): (i) for every $d \ge 1$ and $\varepsilon > 0$ there exists $N_0(d, \varepsilon)$ such that every finite set $A \subset F^\times$ in a number field $F$ with $[F : \mathbb{Q}] \le d$ and $|A| \ge N_0(d, \varepsilon)$ satisfies $|A + AA| > |A|^{2-\varepsilon}$ and $|A(A+A)| > |A|^{2-\varepsilon}$; and (ii) the square-sum translate conjecture of Alon, Angel, Benjamini, and Lubetzky (2012) holds with $k = \operatorname{ack}(11, 8) + 1$, lowering the bipartite square-sum graph exponent from $4/5$ to $3/4$.

We separate all **unconditional** theorems from results **conditional** on `hexagon:2612.00882` or `hexagon:2612.00884`.

---

## Results

| # | Statement | Hypotheses | Status |
|---|---|---|---|
| Thm 1 | Exact geometric and arithmetic phase transition of the four-term power cone $S_r: x^r + y^r = z^r + w^r$: $r=1$ hyperplane; $r=2$ Fano quadric $\mathbb{P}^1 \times \mathbb{P}^1$ ($\kappa=-\infty$, inf-inert); $r=3$ del Pezzo cubic ($\kappa=-\infty$, $\mathbb{Q}$-rational via skew Galois-conjugate lines $M, \overline{M}$ over $\mathbb{Q}(\omega)$, Zariski-dense positive solutions, inf-inert); $r=4$ K3 quartic ($\kappa=0$, abc-inert, elliptic fibration with Zariski-dense $\mathbb{Q}$-points); $r \ge 5$ smooth surface of general type ($\kappa=2$, $K_{\overline{S}_r} = \mathcal{O}(r-4)$ very ample) | none | proved |
| Thm 2 | First-order decidability collapse vs. $\Sigma^0_1$-complete ignition for four-term power relations: (a) unconditionally, $\mathrm{Th}_\exists(\mathbb{Z}_{>0}; +, 1, P_4^{(2)})$ is $\Sigma^0_1$-complete via $P_4^{(2)}(x, 2u, x+1, 1) \iff 4u^2 = 2x + 2$; (b) conditionally, the full first-order theory $\mathrm{Th}(\mathbb{Z}_{>0}; +, 1, <, \{\equiv_m\}, P_4^{(\ge k_0)})$ with $r \ge k_0$ as a quantified variable collapses effectively to Presburger arithmetic and is decidable; (c) conditionally, for all $r \ge k_0$, $E_r(A) = 2|A|^2 - |A|$, $|A^r + A^r| = \binom{|A|+1}{2}$, and 4-set power-sum collision detection reduces to set intersection in time $O(\sum_i |A_i| \log |A_i|)$ independent of $r$ | (a) none; (b)–(c) conditional on `hexagon:2612.00882` (unaudited) | (a) proved; (b)–(c) proved conditionally |
| Thm 3 | Quantitative Two-Keys separation for 3-term Manin read-outs: single-key read-outs $x+y+z$ and $xyz$ admit arbitrarily large $A \subset \mathbb{Z}_{>0}$ with $|f(A^3)| = 3|A|-2$, average fiber size $\Theta(|A|^2)$, and fiber energy $\Theta(|A|^5)$; by contrast, for the coupled two-key affine-bilinear Manin read-outs $\Phi_+(x,y,z) = x+yz$ and $\Phi_\times(x,y,z) = x(y+z)$ over any number field $F$, $|A+AA|, |A(A+A)| \gg |A|^{3/2}$ and average fiber size $\bar{\mu} \ll |A|^{3/2}$ | none (Szemerédi–Trotter over $\mathbb{R}/\mathbb{C}$) | proved |
| Thm 4 | Over bounded-degree number fields $[F : \mathbb{Q}] \le d$, for every $\varepsilon > 0$ and finite $A \subset F^\times$ with $|A| \ge N_0(d, \varepsilon)$: (a) every affine-bilinear read-out $f(x,y,z) = \alpha x + \beta yz + \gamma$ ($\alpha,\beta \in F^\times$) and $g(x,y,z) = \alpha x(y+z) + \gamma$ ($\alpha \in F^\times$) satisfies $|f(A^3)|, |g(A^3)| > |A|^{2-\varepsilon}$; (b) average fiber sizes drop to $\bar{\mu} < |A|^{1+\varepsilon}$ (asymptotically optimal, matched by $\{1,\dots,N\}$); (c) any target set $T \subset F$ absorbing $f(A^3)$ satisfies $|T| > |A|^{2-\varepsilon}$ (anti-compression) | conditional on `hexagon:2612.00884` (unaudited) | proved conditionally |
| Thm 5 | Quadratic-sum translate systems $\mathcal{Q}_m(a_1,\dots,a_m): b + a_i = x_i^2$ ($i=1,\dots,m$): (a) unconditionally, $m = 3 \mid 4$ is an exact phase transition from genus $1$ (unbounded integer solutions via denominator clearing, inside `G1`) to a smooth complete intersection of three quadrics in $\mathbb{P}^4$ of genus $5$ (finite $\mathbb{Q}$-points by Faltings); (b) conditionally, $\#\mathcal{Q}_4(\mathbb{Q}) \le k = \operatorname{ack}(11,8)+1$ uniformly, $\#\{(a,b,z) \in A \times B \times \mathbb{Z}_{\ge 0} : a+b=z^2\} \le (k-1)^{1/4}\min(|A||B|^{3/4}+3|B|, |B||A|^{3/4}+3|A|)$ independent of height, and for $m \ge 4$ distinct shifts in $A$, total integer solutions over all $b \in \mathbb{Z}$ are at most $(k-1)\binom{|A|}{m}$; (c) places uniform single-clause sparsity against NP-completeness of coupled finite-box bilinear systems (`0eaa0f3`, `1949efd`) | (a) none; (b)–(c) conditional on `hexagon:2612.00884` (unaudited) | (a) proved; (b)–(c) proved conditionally |

---

## 1. Exponent Phase Transition of the Four-Term Power Cone $S_r$ (Theorem 1)

For every integer $r \ge 1$, let
$$S_r := \{(x, y, z, w) \in \mathbb{A}^4 : x^r + y^r = z^r + w^r\}$$
be the affine four-term equal-power cone, and let $\overline{S}_r \subset \mathbb{P}^3$ be the projective hypersurface $X^r + Y^r - Z^r - W^r = 0$. Every $\overline{S}_r$ contains the two trivial rational lines
$$L_1 := \{X = Z,\; Y = W\}, \qquad L_2 := \{X = W,\; Y = Z\},$$
whose affine preimages correspond to the trivial solutions $\{x, y\} = \{z, w\}$.

**Theorem 1 (unconditional).** For every $r \ge 1$, $\overline{S}_r \subset \mathbb{P}^3$ is a smooth projective surface of degree $r$, and the family $\{S_r\}_{r \ge 1}$ undergoes the following exact geometric and arithmetic phase transition:
1. **$r = 1$ (linear):** $S_1 \cong \mathbb{A}^3$ is a hyperplane; $S_1(\mathbb{Z}_{>0})$ is a rational polyhedral cone.
2. **$r = 2$ (Fano quadric, $\kappa = -\infty$):** $\overline{S}_2 \cong_{\mathbb{Q}} \mathbb{P}^1 \times \mathbb{P}^1$ is a smooth del Pezzo surface of degree $8$ ($K_{\overline{S}_2} \cong \mathcal{O}(-2)$), $S_2$ is inf-inert, and $S_2(\mathbb{Z}_{>0})$ has Zariski-dense nontrivial solutions.
3. **$r = 3$ (del Pezzo cubic, $\kappa = -\infty$, abc-inert core):** $\overline{S}_3$ is a smooth cubic surface ($K_{\overline{S}_3} \cong \mathcal{O}(-1)$) that is $\mathbb{Q}$-rational, $S_3$ is inf-inert, and the nontrivial positive integer solutions $S_3(\mathbb{Z}_{>0}) \setminus (L_1 \cup L_2)$ are Zariski-dense in $S_3$.
4. **$r = 4$ (K3 quartic, $\kappa = 0$, abc-inert core):** $\overline{S}_4$ is a smooth K3 surface ($K_{\overline{S}_4} \cong \mathcal{O}_{\overline{S}_4}$, $q = 0$, $p_g = 1$), $S_4$ is inf-inert, and $\overline{S}_4$ is non-rational yet admits an elliptic fibration with Zariski-dense $\mathbb{Q}$-points and nontrivial positive integer solutions (starting with $133^4 + 134^4 = 59^4 + 158^4$).
5. **$r \ge 5$ (general type, $\kappa = 2$):** $K_{\overline{S}_r} \cong \mathcal{O}_{\overline{S}_r}(r - 4)$ is very ample, so $\overline{S}_r$ is a smooth projective surface of general type, and $S_r$ exits the degree-$\le 4$ affine-cone inf-inertness regime of `RankTwoShaBombieriLangAndFourCubeInertCrossover` (Theorem 4).

*Proof.*
Smoothness of $\overline{S}_r$ in characteristic $0$: the partial derivatives of $F_r(X,Y,Z,W) = X^r + Y^r - Z^r - W^r$ are $(rX^{r-1}, rY^{r-1}, -rZ^{r-1}, -rW^{r-1})$, which vanish simultaneously only at $(0,0,0,0) \notin \mathbb{P}^3$. By the adjunction formula for a smooth hypersurface of degree $r$ in $\mathbb{P}^3$,
$$K_{\overline{S}_r} \cong \mathcal{O}_{\overline{S}_r}(r - 4).$$
This immediately gives the Kodaira dimension trichotomy: $\kappa(\overline{S}_r) = -\infty$ for $r \in \{1, 2, 3\}$, $\kappa(\overline{S}_4) = 0$ (and $h^1(\overline{S}_4, \mathcal{O}) = 0$ by the Lefschetz hyperplane theorem, so $\overline{S}_4$ is a K3 surface), and $K_{\overline{S}_r}$ very ample with $\kappa(\overline{S}_r) = 2$ for all $r \ge 5$. Inf-inertness of $S_r$ for $r \in \{2, 3, 4\}$ is Theorem 4(a) of `RankTwoShaBombieriLangAndFourCubeInertCrossover` (every affine cone over a smooth projective hypersurface of degree $\le 4$ in $\mathbb{P}^3$ is inf-inert).

For $r = 2$, the factorization $(X - Z)(X + Z) = (W - Y)(W + Y)$ exhibits $\overline{S}_2 \cong_{\mathbb{Q}} \mathbb{P}^1 \times \mathbb{P}^1$ explicitly via $([u:v], [s:t]) \mapsto [us+vt : ut-vs : us-vt : ut+vs]$.

For $r = 3$, let $\omega = e^{2\pi i / 3} \in \mathbb{Q}(\sqrt{-3})$ be a primitive cube root of unity, and consider the two projective lines on $\overline{S}_3$ defined over $\mathbb{Q}(\omega)$:
$$M := \{X = \omega Z,\; Y = \omega^2 W\}, \qquad \overline{M} := \{X = \omega^2 Z,\; Y = \omega W\}.$$
Both lines lie on $\overline{S}_3$ because $(\omega Z)^3 + (\omega^2 W)^3 - Z^3 - W^3 = Z^3 + W^3 - Z^3 - W^3 = 0$. They are Galois-conjugate under $\operatorname{Gal}(\mathbb{Q}(\omega)/\mathbb{Q})$ and **skew**: if $[X:Y:Z:W] \in M \cap \overline{M}$, then $\omega Z = \omega^2 Z$ forces $Z = 0$ (hence $X = 0$) and $\omega^2 W = \omega W$ forces $W = 0$ (hence $Y = 0$), impossible in $\mathbb{P}^3$.

We obtain a $\mathbb{Q}$-birational isomorphism $\psi: \operatorname{Res}_{\mathbb{Q}(\omega)/\mathbb{Q}}(M) \dashrightarrow \overline{S}_3$ as follows: a general $\mathbb{Q}(\omega)$-point $P \in M(\mathbb{Q}(\omega))$ is distinct from its conjugate $\overline{P} \in \overline{M}(\mathbb{Q}(\omega))$, so the projective line $\ell_P = \overline{P \overline{P}} \subset \mathbb{P}^3$ is defined over $\mathbb{Q}$ and (generically) not contained in $\overline{S}_3$. Since $\deg \overline{S}_3 = 3$, the intersection $\ell_P \cap \overline{S}_3$ consists of $P$, $\overline{P}$, and a unique residual $\mathbb{Q}$-point $Q = \psi(P) \in \overline{S}_3(\mathbb{Q})$. Conversely, from a general $Q \in \overline{S}_3$, the unique line through $Q$ meeting both skew lines $M$ and $\overline{M}$ recovers $P$ and $\overline{P}$. Since $M \cong \mathbb{P}^1_{\mathbb{Q}(\omega)}$, the Weil restriction $\operatorname{Res}_{\mathbb{Q}(\omega)/\mathbb{Q}}(M)$ is $\mathbb{Q}$-birational to $\mathbb{A}^2_{\mathbb{Q}}$ (hence to $\mathbb{P}^2_{\mathbb{Q}}$), proving that $\overline{S}_3$ is $\mathbb{Q}$-rational.

Now consider the open positive octant $U_+ := \{[X:Y:Z:W] \in \overline{S}_3(\mathbb{R}) : X, Y, Z, W > 0\}$. It is nonempty (containing $[1:12:9:10]$, since $1^3 + 12^3 = 1729 = 9^3 + 10^3$), and since $\overline{S}_3$ is smooth and $\mathbb{Q}$-rational, $\overline{S}_3(\mathbb{Q})$ is dense in the Euclidean topology on $\overline{S}_3(\mathbb{R})$. Therefore $U_+ \cap (\overline{S}_3(\mathbb{Q}) \setminus (L_1 \cup L_2))$ is Euclidean-dense in the nonempty open subset $U_+ \subset \overline{S}_3(\mathbb{R})$, hence Zariski-dense in $\overline{S}_3$. Clearing denominators on each point in $U_+ \cap (\overline{S}_3(\mathbb{Q}) \setminus (L_1 \cup L_2))$ and scaling by $\mathbb{Z}_{>0}$ yields a Zariski-dense set of nontrivial positive integer solutions in $S_3$.

For $r = 4$, $\overline{S}_4$ is a K3 surface (hence not rational since $p_g = 1 > 0$). Swinnerton-Dyer (1968) proved that $\overline{S}_4(\mathbb{Q})$ is Zariski-dense via an elliptic pencil of positive Mordell–Weil rank, and $133^4 + 134^4 = 312900721 + 322417936 = 635318657 = 12117361 + 623201296 = 59^4 + 158^4$ is an explicit nontrivial positive solution. $\blacksquare$

---

## 2. First-Order Decidability Collapse vs. $\Sigma^0_1$-Complete Ignition (Theorem 2)

For fixed $r \ge 1$, define the $4$-ary relation on $\mathbb{Z}_{>0}$:
$$P_4^{(r)}(x, y, z, w) \iff x^r + y^r = z^r + w^r.$$
For a threshold $R \ge 1$, define the $5$-ary variable-exponent relation on $\mathbb{Z}_{>0}$:
$$P_4^{(\ge R)}(x, y, z, w, r) \iff r \ge R \;\wedge\; x^r + y^r = z^r + w^r.$$

**External claim (`hexagon:2612.00882`, unaudited).** Set $k_0 := 2\operatorname{ack}(13, 30) + 9$. For every integer $r \ge k_0$ and all $x, y, z, w \in \mathbb{Z}_{>0}$,
$$x^r + y^r = z^r + w^r \iff (x = z \wedge y = w) \;\vee\; (x = w \wedge y = z).$$

**Theorem 2.**
- **(a) Unconditional $\Sigma^0_1$-complete ignition at $r = 2$.** The existential theory $\mathrm{Th}_\exists(\mathbb{Z}_{>0}; +, 1, P_4^{(2)})$ is **$\Sigma^0_1$-complete** (undecidable).
- **(b) Conditional on `hexagon:2612.00882` — Full first-order collapse for $r \ge k_0$.** The full first-order theory
  $$\mathrm{Th}\bigl(\mathbb{Z}_{>0};\; +, 1, <, \{\equiv_m\}_{m \ge 2}, P_4^{(\ge k_0)}\bigr)$$
  (where the exponent $r$ may be existentially and universally quantified over $\mathbb{Z}_{>0}$) collapses effectively to Presburger arithmetic and is **decidable**.
- **(c) Conditional on `hexagon:2612.00882` — Exact Sidon embedding and linear-time 4-set collision detection.** For every integer $r \ge k_0$:
  1. Every finite set $A \subset \mathbb{Z}_{>0}$ has exact $r$-th power additive energy $E_r(A) := \#\{(a_1,a_2,a_3,a_4) \in A^4 : a_1^r + a_2^r = a_3^r + a_4^r\} = 2|A|^2 - |A|$ and exact maximum sumset size $|A^r + A^r| = \binom{|A|+1}{2}$.
  2. For any four finite sets $A_1, A_2, A_3, A_4 \subset \mathbb{Z}_{>0}$,
     $$\exists (a_1, a_2, a_3, a_4) \in \prod_{i=1}^4 A_i \text{ with } a_1^r + a_2^r = a_3^r + a_4^r \iff (A_1 \cap A_3 \neq \emptyset \wedge A_2 \cap A_4 \neq \emptyset) \vee (A_1 \cap A_4 \neq \emptyset \wedge A_2 \cap A_3 \neq \emptyset).$$
     Consequently, four-set power-sum collision detection for any $r \ge k_0$ is decidable in time $O(\sum_{i=1}^4 |A_i| \log |A_i|)$ (in the word-RAM / comparison model), completely independent of the magnitude of $r$.

*Proof.*
**(a)** We show that the squaring graph $w = u^2$ is existentially definable in $(\mathbb{Z}_{>0}; +, 1, P_4^{(2)})$. Consider the existential formula
$$\mathrm{Sq}(u, w) :\equiv \exists x \in \mathbb{Z}_{>0}\;\bigl(x + 1 = w + w \;\wedge\; P_4^{(2)}(x, u + u, x + 1, 1)\bigr).$$
We claim that for all $u, w \in \mathbb{Z}_{>0}$, $\mathrm{Sq}(u, w)$ holds if and only if $w = u^2$:
- ($\Rightarrow$) If $x \in \mathbb{Z}_{>0}$ satisfies $x + 1 = 2w$ and $x^2 + (2u)^2 = (x + 1)^2 + 1^2$, then expanding $(x + 1)^2 + 1^2 = x^2 + 2x + 2$ and cancelling $x^2$ gives $4u^2 = 2x + 2 = 2(x + 1) = 4w$, hence $w = u^2$.
- ($\Leftarrow$) If $w = u^2$ with $u \ge 1$, then $w \ge 1$, so $x := 2w - 1 = 2u^2 - 1 \ge 1$ lies in $\mathbb{Z}_{>0}$, satisfies $x + 1 = 2w$, and satisfies
  $$x^2 + (2u)^2 = x^2 + 4u^2 = x^2 + 2(x + 1) = (x + 1)^2 + 1^2,$$
  so $P_4^{(2)}(x, u + u, x + 1, 1)$ holds.

From $\mathrm{Sq}(u, w)$, multiplication $c = a \cdot b$ on $\mathbb{Z}_{>0}$ is existentially definable via
$$\mathrm{Mul}(a, b, c) :\equiv \exists s, t, v \in \mathbb{Z}_{>0}\;\bigl(\mathrm{Sq}(a, s) \wedge \mathrm{Sq}(b, t) \wedge \mathrm{Sq}(a + b, v) \wedge c + c + s + t = v\bigr),$$
since $2ab + a^2 + b^2 = (a + b)^2$. By the Matiyasevich–Robinson–Davis–Putnam (MRDP) theorem, $\mathrm{Th}_\exists(\mathbb{Z}_{>0}; +, 1, \cdot)$ is $\Sigma^0_1$-complete; since every atomic formula of $(\mathbb{Z}_{>0}; +, 1, \cdot)$ translates effectively to an existential formula of $(\mathbb{Z}_{>0}; +, 1, P_4^{(2)})$ (and the latter is visibly recursively enumerable), $\mathrm{Th}_\exists(\mathbb{Z}_{>0}; +, 1, P_4^{(2)})$ is $\Sigma^0_1$-complete.

**(b)** Assume the external claim of `hexagon:2612.00882`. Then for all $x, y, z, w, r \in \mathbb{Z}_{>0}$,
$$P_4^{(\ge k_0)}(x, y, z, w, r) \iff (r \ge k_0) \;\wedge\; \bigl((x = z \wedge y = w) \;\vee\; (x = w \wedge y = z)\bigr).$$
Since $k_0$ is an explicit positive integer constant, the right-hand side is a quantifier-free formula in the language of Presburger arithmetic $(\mathbb{Z}_{>0}; +, 1, <, \{\equiv_m\})$. Given any first-order sentence $\varphi$ in $(\mathbb{Z}_{>0}; +, 1, <, \{\equiv_m\}, P_4^{(\ge k_0)})$, replacing every atomic occurrence of $P_4^{(\ge k_0)}$ by this quantifier-free Presburger formula yields an equivalent sentence $\tilde{\varphi}$ in Presburger arithmetic. By Presburger's decision procedure (1929), truth of $\tilde{\varphi}$ is decidable.

**(c)** Assume `hexagon:2612.00882` and let $r \ge k_0$.
1. Every solution $(a_1, a_2, a_3, a_4) \in A^4$ to $a_1^r + a_2^r = a_3^r + a_4^r$ satisfies $\{a_1, a_2\} = \{a_3, a_4\}$. There are $|A|$ diagonal tuples with $a_1 = a_2 = a_3 = a_4$, and $2|A|(|A|-1)$ off-diagonal tuples with $a_1 \neq a_2$ and $(a_3, a_4) \in \{(a_1, a_2), (a_2, a_1)\}$, giving $E_r(A) = |A| + 2|A|(|A|-1) = 2|A|^2 - |A|$. Equivalently, the unordered pairs $\{a_1, a_2\}$ with $a_1, a_2 \in A$ have pairwise distinct sums $a_1^r + a_2^r$, so $|A^r + A^r| = \binom{|A| + 1}{2}$.
2. A tuple $(a_1, a_2, a_3, a_4) \in A_1 \times A_2 \times A_3 \times A_4$ satisfies $a_1^r + a_2^r = a_3^r + a_4^r$ if and only if either $(a_1 = a_3 \wedge a_2 = a_4)$ or $(a_1 = a_4 \wedge a_2 = a_3)$. The former occurs for some tuple iff $A_1 \cap A_3 \neq \emptyset$ and $A_2 \cap A_4 \neq \emptyset$; the latter iff $A_1 \cap A_4 \neq \emptyset$ and $A_2 \cap A_3 \neq \emptyset$. Testing nonemptiness of four intersections of sorted lists takes $O(\sum_{i=1}^4 |A_i| \log |A_i|)$ comparisons without ever computing $a^r$. $\blacksquare$

**Summary table of the four-term power-sum phase transition:**

| Exponent $r$ | Projective surface $\overline{S}_r$ | Kodaira dim $\kappa$ | Inf-inert cone $S_r$? | Positive solutions $S_r(\mathbb{Z}_{>0})$ | Theory $\mathrm{Th}_{(\exists)}(\mathbb{Z}_{>0}; +, 1, P_4^{(r)})$ |
|---|---|---|---|---|---|
| $r = 1$ | $\mathbb{P}^2$ (hyperplane) | $-\infty$ | trivial | polyhedral cone | full $\mathrm{Th}$ decidable (Presburger) |
| $r = 2$ | $\mathbb{P}^1 \times \mathbb{P}^1$ (Fano quadric) | $-\infty$ | yes (Thm 1) | Zariski-dense | $\mathrm{Th}_\exists$ **$\Sigma^0_1$-complete** (Thm 2(a), uncond.) |
| $r = 3$ | del Pezzo cubic ($\mathbb{Q}$-rational) | $-\infty$ | yes (Thm 1) | Zariski-dense (Thm 1) | open (abc-inert core; $+8$ param. inflation under `2612.00896`) |
| $r = 4$ | K3 quartic (elliptic fibration) | $0$ | yes (Thm 1) | Zariski-dense in $\overline{S}_4(\mathbb{Q})$, nontrivial in $\mathbb{Z}_{>0}$ | open (abc-inert K3 core) |
| $5 \le r < k_0$ | general type ($K = \mathcal{O}(r-4)$) | $2$ | outside deg-$\le 4$ thm | conjectured trivial only (Croot–Mao–Yip) | open (finite window) |
| $r \ge k_0$ | general type | $2$ | outside deg-$\le 4$ thm | **trivial only** (cond. `2612.00882`) | **full $\mathrm{Th}$ decidable** (Thm 2(b), cond. `2612.00882`) |

---

## 3. Two-Keys Law and Sum-Product Expansion for Affine-Bilinear Manin Read-Outs (Theorems 3–4)

In the Manin programme's **Two-Keys Law** (`LengthThreeClosingRelationLaw` `8d55ded`, `BilinearReadOutIgnitionLaw` `2eb5f05`), $\Sigma^0_1$-completeness requires two independent ingredients: a 3-term cancellative additive relation and a rank-$\ge 2$ multiplicative/bilinear read-out. Over a field $F$ of characteristic $0$, the two canonical 3-variable affine-bilinear read-out polynomials coupling addition and multiplication are
$$\Phi_+(x, y, z) := x + yz, \qquad \Phi_\times(x, y, z) := x(y + z).$$
For any finite witness alphabet $A \subset F^\times$, their images on the product box $A^3$ are literally the sum-product sets
$$\Phi_+(A^3) = A + AA, \qquad \Phi_\times(A^3) = A(A + A).$$
For any map $f: A^3 \to F$, define its **average fiber size** and **collision energy** by
$$\bar{\mu}(f; A) := \frac{|A|^3}{|f(A^3)|}, \qquad E(f; A) := \#\{(u, v) \in A^3 \times A^3 : f(u) = f(v)\} = \sum_{t \in f(A^3)} |f^{-1}(t) \cap A^3|^2.$$
By Cauchy–Schwarz, $E(f; A) \ge |A|^6 / |f(A^3)| = |A|^3 \bar{\mu}(f; A)$.

### 3.1 Unconditional Quantitative Two-Keys Separation (Theorem 3)

**Theorem 3 (unconditional).**
- **(a) Single-key compression.** For the purely additive 3-term read-out $\Sigma_3(x,y,z) = x + y + z$ and the purely multiplicative 3-term read-out $\Pi_3(x,y,z) = xyz$, there exist arbitrarily large finite sets $A \subset \mathbb{Z}_{>0}$ (namely $A = \{1, \dots, N\}$ for $\Sigma_3$, and $A = \{2, 4, \dots, 2^N\}$ for $\Pi_3$) achieving
  $$|f(A^3)| = 3|A| - 2, \qquad \bar{\mu}(f; A) = \frac{|A|^3}{3|A| - 2} = \Theta(|A|^2), \qquad E(f; A) \ge \frac{|A|^6}{3|A| - 2} = \Theta(|A|^5).$$
- **(b) Two-key unconditional expansion over every number field.** For every number field $F$ and every finite set $A \subset F^\times$,
  $$|A + AA| \gg |A|^{3/2}, \qquad |A(A + A)| \gg |A|^{3/2},$$
  with absolute implied constants independent of $F$ and $A$. Consequently, the average fiber sizes satisfy
  $$\bar{\mu}(\Phi_+; A) \ll |A|^{3/2}, \qquad \bar{\mu}(\Phi_\times; A) \ll |A|^{3/2}.$$
  Moreover, if $F$ admits a real embedding (e.g. $F = \mathbb{Q}$ or any totally real number field), the sharper real bounds of Stevens–Warren (2022) and Bloom (2025) transfer directly to give $|A + AA| \gg |A|^{3/2 + 3/170 - o(1)}$ and $|A(A + A)| \gg |A|^{3/2 + 1/42 - o(1)}$.

*Proof.*
**(a)** For $A = \{1, \dots, N\}$, $\Sigma_3(A^3) = \{3, 4, \dots, 3N\}$ has size $3N - 2$. For $A = \{2^1, \dots, 2^N\}$, $\Pi_3(A^3) = \{2^3, 2^4, \dots, 2^{3N}\}$ has size $3N - 2$. The average fiber size and Cauchy–Schwarz energy lower bound follow immediately.

**(b)** Choose any field embedding $\sigma: F \hookrightarrow \mathbb{C}$ (real if $F$ has a real place). Since $\sigma$ is a ring monomorphism, replacing $A$ by $\sigma(A) \subset \mathbb{C}^\times$ preserves $|A|$, $|A + AA|$, and $|A(A+A)|$.

For $\Phi_+(x,y,z) = x + yz$, form the point set $P_+ := A \times (A + AA) \subset \mathbb{C}^2$ (of size $|P_+| = |A| \cdot |A + AA|$) and the line set
$$\mathcal{L}_+ := \{\ell_{a, b} : Y = a X + b \;\mid\; (a, b) \in A \times A\}.$$
Since $(a, b) \mapsto (Y = aX + b)$ is injective, $|\mathcal{L}_+| = |A|^2$. For every $(a, b) \in A^2$ and every $c \in A$, the point $(c, ac + b)$ lies in $P_+ \cap \ell_{a, b}$. Hence the point-line incidence count satisfies $I(P_+, \mathcal{L}_+) \ge |A|^3$. By the Szemerédi–Trotter incidence theorem over $\mathbb{R}$ (1983) and its extension to $\mathbb{C}$ by Tóth (2015) and Zahl (2015), there is an absolute constant $C > 0$ such that
$$|A|^3 \le I(P_+, \mathcal{L}_+) \le C\bigl(|P_+|^{2/3} |\mathcal{L}_+|^{2/3} + |P_+| + |\mathcal{L}_+|\bigr) = C\bigl(|A|^2 |A + AA|^{2/3} + |A|\cdot |A + AA| + |A|^2\bigr).$$
If $|A| \ge 2C$, then $C |A|^2 \le \frac{1}{2} |A|^3$, so either $C |A| \cdot |A + AA| \ge \frac{1}{4}|A|^3$ (giving $|A + AA| \ge \frac{1}{4C} |A|^2 \gg |A|^{3/2}$) or $C |A|^2 |A + AA|^{2/3} \ge \frac{1}{4}|A|^3$ (giving $|A + AA| \ge (4C)^{-3/2} |A|^{3/2}$). For $|A| < 2C$, $|A + AA| \ge |A| \gg |A|^{3/2}$ trivially.

For $\Phi_\times(x,y,z) = x(y+z)$, take $P_\times := A \times A(A+A) \subset \mathbb{C}^2$ and
$$\mathcal{L}_\times := \{\ell'_{a, b} : Y = a X + ab \;\mid\; (a, b) \in A \times A\}.$$
Because $0 \notin A$, the map $(a, b) \mapsto (a, ab)$ is injective, so $|\mathcal{L}_\times| = |A|^2$. Every line $\ell'_{a,b}$ contains the $|A|$ points $(c, a(c + b)) \in P_\times$ ($c \in A$), so $I(P_\times, \mathcal{L}_\times) \ge |A|^3$. The identical Szemerédi–Trotter calculation gives $|A(A+A)| \gg |A|^{3/2}$. The average fiber bounds follow from $\bar{\mu}(f; A) = |A|^3 / |f(A^3)|$. $\blacksquare$

### 3.2 Near-Quadratic Expansion and Optimal Fiber Collapse under `hexagon:2612.00884` (Theorem 4)

**External claim (`hexagon:2612.00884`, unaudited).** For every integer $d \ge 1$ and every $\varepsilon > 0$ (along the sequence $\epsilon_n \to 0$), there exists $N_0(d, \varepsilon)$ such that every finite set $A \subset F^\times$ in a number field $F$ with $[F : \mathbb{Q}] \le d$ and $|A| \ge N_0(d, \varepsilon)$ satisfies
$$|A + AA| > |A|^{2 - \varepsilon} \qquad \text{and} \qquad |A(A + A)| > |A|^{2 - \varepsilon}.$$

**Theorem 4 (conditional on `hexagon:2612.00884`).** Assume the external claim above. Fix $d \ge 1$ and $\varepsilon > 0$, let $F$ be a number field with $[F : \mathbb{Q}] \le d$, and let $A \subset F^\times$ be any finite set with $|A| \ge N_0(d, \varepsilon)$.
- **(a) Affine-bilinear read-out expansion (rescaling invariance).** For every $\alpha, \beta \in F^\times$ and $\gamma \in F$, the general affine-bilinear Manin read-out $f(x, y, z) = \alpha x + \beta y z + \gamma$ and the factored read-out $g(x, y, z) = \alpha x(y + z) + \gamma$ satisfy
  $$|f(A^3)| > |A|^{2 - \varepsilon}, \qquad |g(A^3)| > |A|^{2 - \varepsilon}.$$
- **(b) Asymptotically optimal average fiber collapse.** The average fiber sizes satisfy
  $$\bar{\mu}(f; A) < |A|^{1 + \varepsilon}, \qquad \bar{\mu}(g; A) < |A|^{1 + \varepsilon}.$$
  Both exponents ($2$ for image size, $1$ for average fiber size) are asymptotically optimal: for $A = \{1, \dots, N\} \subset \mathbb{Z}_{>0}$, $|A + AA| \le N^2 + N \le 2|A|^2$ and $|A(A+A)| \le 2N^2 = 2|A|^2$, so $\bar{\mu}(\Phi_+; A), \bar{\mu}(\Phi_\times; A) \ge \frac{1}{2}|A|$.
- **(c) Anti-compression / target-set lower bound.** If $T \subset F$ is any finite target set such that the product witness box $A^3$ solves the affine-bilinear inclusion $f(A^3) \subseteq T$ (or $g(A^3) \subseteq T$), then necessarily
  $$|T| > |A|^{2 - \varepsilon}.$$
  In particular, over bounded-degree number fields, coupling the two Manin keys ($+$ and $\times$) raises the minimum target-set size needed to absorb a cubic witness box $A^3$ from linear ($3|A| - 2$ for either key alone) to near-quadratic ($|A|^{2 - o(1)}$).

*Proof.*
**(a)** Set $B := (\beta / \alpha) A \subset F^\times$. Since $\beta / \alpha \in F^\times$, we have $|B| = |A| \ge N_0(d, \varepsilon)$. Consider the affine bijection $\tau: F \to F$ given by $\tau(t) := (\beta / \alpha^2)(t - \gamma)$. For every $(x, y, z) \in A^3$,
$$\tau(f(x, y, z)) = \frac{\beta}{\alpha^2}(\alpha x + \beta y z) = \left(\frac{\beta}{\alpha} x\right) + \left(\frac{\beta}{\alpha} y\right)\left(\frac{\beta}{\alpha} z\right).$$
Therefore $\tau$ maps $f(A^3)$ bijectively onto $B + BB$, whence $|f(A^3)| = |B + BB| > |B|^{2-\varepsilon} = |A|^{2-\varepsilon}$ by `hexagon:2612.00884`. Similarly, $t \mapsto \alpha^{-1}(t - \gamma)$ maps $g(A^3)$ bijectively onto $A(A+A)$, giving $|g(A^3)| = |A(A+A)| > |A|^{2-\varepsilon}$.

**(b)** Immediate from (a) and $\bar{\mu}(f; A) = |A|^3 / |f(A^3)|$. For sharpness, if $A = \{1, \dots, N\}$, then $A + AA \subseteq \{2, \dots, N^2 + N\}$ and $A(A+A) \subseteq \{2, \dots, 2N^2\}$, giving $|A+AA|, |A(A+A)| \le 2N^2$ and $\bar{\mu} \ge N/2$.

**(c)** Immediate from $f(A^3) \subseteq T \implies |T| \ge |f(A^3)| > |A|^{2-\varepsilon}$ (and likewise for $g$). $\blacksquare$

---

## 4. Quadratic-Sum Translate Systems and Finite-Box Sparsity (Theorem 5)

For $m \ge 2$ and pairwise distinct parameters $a_1, \dots, a_m \in \mathbb{Q}$, consider the $m$-translate quadratic-sum Manin system (a system of $m$ diagonal quadratic constraints coupled by a single linear shift $b$):
$$\mathcal{Q}_m(a_1, \dots, a_m):\quad b + a_i = x_i^2 \qquad (i = 1, \dots, m).$$
Eliminating $b$ gives the $m - 1$ affine quadrics $x_i^2 - x_1^2 = a_i - a_1$ ($i = 2, \dots, m$), with projective closure $C_m(a_1, \dots, a_m) \subset \mathbb{P}^m$ defined by
$$X_i^2 - X_1^2 = (a_i - a_1) T^2 \qquad (i = 2, \dots, m).$$

**External claim (`hexagon:2612.00884`, unaudited).** Set $k := \operatorname{ack}(11, 8) + 1$. For any four pairwise distinct $a_1, a_2, a_3, a_4 \in \mathbb{Q}$, the number of $b \in \mathbb{Q}$ such that $b + a_i \in \mathbb{Q}^2$ for all $i = 1, 2, 3, 4$ is at most $k - 1$ (equivalently, the bipartite square-sum graph $G_\square(A, B)$ on finite sets $A, B \subset \mathbb{Q}$ with edge set $\{(a, b) \in A \times B : a + b \in \mathbb{Q}^2\}$ contains no $K_{4, k}$, with $4$ vertices in $A$ and $k$ vertices in $B$).

**Theorem 5.**
- **(a) Unconditional $m = 3 \mid 4$ phase transition.**
  1. For $m = 2$, $C_2(a_1, a_2) \subset \mathbb{P}^2$ is a smooth conic (genus $0$), and the number of integer solutions $b \in \mathbb{Z}$ to $\mathcal{Q}_2(a_1, a_2)$ is unbounded as $a_1, a_2$ vary.
  2. For $m = 3$, $C_3(a_1, a_2, a_3) \subset \mathbb{P}^3$ is a smooth complete intersection of two quadrics (genus $1$), placing rational solubility of $\mathcal{Q}_3$ inside the genus-one layer `G1`. Moreover, there is **no uniform bound** on the number of integer solutions $b \in \mathbb{Z}$ to $\mathcal{Q}_3(a_1, a_2, a_3)$ as $(a_1, a_2, a_3) \in \mathbb{Z}^3$ varies.
  3. For $m = 4$, $C_4(a_1, a_2, a_3, a_4) \subset \mathbb{P}^4$ is a **smooth complete intersection of three quadrics of genus $5$**; by Faltings's theorem, $\mathcal{Q}_4(a_1, a_2, a_3, a_4)$ has only finitely many rational (and hence integer) solutions for every distinct quadruple $(a_1, a_2, a_3, a_4)$.
- **(b) Conditional on `hexagon:2612.00884` — Height-independent finite-box sparsity and $m \ge 4$ witness bounds.** Assume the external claim above with $k = \operatorname{ack}(11, 8) + 1$.
  1. For any finite sets $A, B \subset \mathbb{Z}$ (of arbitrary bit-length / height), the solution count of the single quadratic-sum Manin equation $a + b = z^2$ satisfies
     $$\#\{(a, b, z) \in A \times B \times \mathbb{Z}_{\ge 0} : a + b = z^2\} \le (k - 1)^{1/4} \min\bigl(|A| |B|^{3/4} + 3|B|,\; |B| |A|^{3/4} + 3|A|\bigr).$$
     In particular, for $|A| = |B| = N$, the solution count is $O(N^{7/4})$, uniformly in the heights of $A$ and $B$.
  2. For every $m \ge 4$ and every finite shift set $A \subset \mathbb{Z}$, the total number of integer solutions $(a_1, \dots, a_m, b) \in A^m \times \mathbb{Z}$ with $a_1 < a_2 < \dots < a_m$ and $b + a_i \in \mathbb{Z}_{\ge 0}^2$ for all $i = 1, \dots, m$ is at most
     $$(k - 1) \binom{|A|}{m},$$
     completely independent of the heights of $A$ and with $b$ ranging over **all** of $\mathbb{Z}$ (unbounded box).
- **(c) Complexity-theoretic placement.** Combining (b) with `FeasibleManinBilinearSystems` (`0eaa0f3`) and `CompactnessIsCertificateLength` (`1949efd`): uniform $O(N^{7/4})$ single-clause sparsity and height-independent $m \ge 4$ witness counts do **not** prevent coupled finite-box quadratic/bilinear Manin systems from being NP-complete (and $\#\mathrm{P}$-hard to count up to orbits), because NP-hardness in a box arises from Boolean gadget coupling across many variables rather than high solution density on individual quadratic-sum clauses.

*Proof.*
**(a)**
1. For $m = 2$, $X_2^2 - X_1^2 = (a_2 - a_1)T^2$ is a smooth plane conic since $a_2 \neq a_1$. For any $L \ge 1$, choosing $a_1 = 0$ and $a_2 = 4 \cdot 3 \cdot 5 \cdots p_L$ gives $2^{L-1}$ distinct factorizations $a_2 = (x_2 - x_1)(x_2 + x_1)$ into two even factors of the same sign, hence $\ge 2^{L-1}$ distinct integer solutions $b = x_1^2 \in \mathbb{Z}$.
2. For $m = 3$, smoothness of $C_3 \subset \mathbb{P}^3$ follows from the same Jacobian check as for $m = 4$ below, and adjunction gives $K_{C_3} \cong \mathcal{O}_{C_3}(2 + 2 - 4) = \mathcal{O}_{C_3}$, so $g(C_3) = 1$. To prove unboundedness of integer solutions, pick any distinct rational squares $a_1, a_2, a_3 \in \mathbb{Q}^2$ for which the genus-$1$ curve $C_3(a_1, a_2, a_3)$ (which has the rational point $b = 0$) has positive Mordell–Weil rank — for instance $(a_1, a_2, a_3) = (0, 25, 49)$, where $x_2^2 - x_1^2 = 25, x_3^2 - x_1^2 = 49$ is $2$-isogenous to the congruent-number-type elliptic curve $y^2 = x(x + 25)(x + 49)$, or simply any congruent number $n$ (e.g. $n = 5$): by definition of a congruent number, $y^2 = x^3 - n^2 x$ has infinitely many rational points, which correspond to infinitely many rational $b \in \mathbb{Q}$ with $b - n, b, b + n \in \mathbb{Q}^2$ (taking $a_1 = -n, a_2 = 0, a_3 = n$). For any $L \ge 1$, pick $L$ distinct rational solutions $b_1, \dots, b_L \in \mathbb{Q}$ to $b_\ell + a_i = x_{i,\ell}^2$ ($i=1,2,3$), and let $M \in \mathbb{Z}_{>0}$ be a common denominator for all $b_\ell$ and $x_{i,\ell}$. Setting $a'_i := M^2 a_i \in \mathbb{Z}$ and $b'_\ell := M^2 b_\ell \in \mathbb{Z}$ yields $L$ distinct integer solutions $b'_\ell + a'_i = (M x_{i,\ell})^2$ to $\mathcal{Q}_3(a'_1, a'_2, a'_3)$.
3. For $m = 4$, the Jacobian matrix of the three defining quadrics $X_i^2 - X_1^2 - (a_i - a_1) T^2 = 0$ ($i = 2, 3, 4$) with respect to $(X_1, X_2, X_3, X_4, T)$ is
   $$J = \begin{pmatrix} -2X_1 & 2X_2 & 0 & 0 & -2(a_2 - a_1)T \\ -2X_1 & 0 & 2X_3 & 0 & -2(a_3 - a_1)T \\ -2X_1 & 0 & 0 & 2X_4 & -2(a_4 - a_1)T \end{pmatrix}.$$
   Let $P = [X_1:X_2:X_3:X_4:T] \in C_4(\overline{\mathbb{Q}})$.
   - If $T = 0$, then $X_1^2 = X_2^2 = X_3^2 = X_4^2$, so all $X_i \neq 0$, and columns $2, 3, 4$ of $J$ form $\mathrm{diag}(2X_2, 2X_3, 2X_4)$ of rank $3$.
   - If $T \neq 0$, then at most one of $X_1, X_2, X_3, X_4$ can vanish: if $X_i = X_j = 0$ for $i \neq j$, then $0 = X_j^2 - X_i^2 = (a_j - a_i)T^2$, contradicting $a_i \neq a_j$ and $T \neq 0$. If $X_2, X_3, X_4 \neq 0$, columns $2, 3, 4$ have rank $3$; if $X_2 = 0$ (so $X_1, X_3, X_4 \neq 0$), columns $1, 3, 4$ form a triangular matrix with nonzero diagonal $(-2X_1, 2X_3, 2X_4)$, hence rank $3$; symmetrically if $X_3 = 0$ or $X_4 = 0$.

   Thus $J$ has full rank $3$ everywhere on $C_4$, so $C_4$ is a smooth complete intersection of type $(2, 2, 2)$ in $\mathbb{P}^4$. Its degree is $2 \cdot 2 \cdot 2 = 8$, and by adjunction $K_{C_4} \cong \mathcal{O}_{C_4}(2 + 2 + 2 - 5) = \mathcal{O}_{C_4}(1)$, so $2g(C_4) - 2 = \deg K_{C_4} = 8$, whence $g(C_4) = 5$. By Faltings's theorem (1983), $C_4(\mathbb{Q})$ is finite, so $\mathcal{Q}_4(a_1, a_2, a_3, a_4)$ has only finitely many rational solutions.

**(b)** Assume the external claim of `hexagon:2612.00884`.
1. Since $z \in \mathbb{Z}_{\ge 0}$ is uniquely determined by $a + b = z^2$, the number of solutions $(a, b, z) \in A \times B \times \mathbb{Z}_{\ge 0}$ equals $|E(G_\square(A, B))|$. By the external claim, $G_\square(A, B)$ contains no $K_{4, k}$ with $4$ vertices in $A$ and $k$ vertices in $B$. Count copies of $K_{4, 1}$ (a vertex $b \in B$ together with $4$ neighbors in $A$): each $4$-subset of $A$ has at most $k - 1$ common neighbors in $B$, so
   $$\sum_{b \in B} \binom{d(b)}{4} \le (k - 1) \binom{|A|}{4} \le (k - 1) \frac{|A|^4}{24}.$$
   Let $\bar{d} := |E(G_\square(A, B))| / |B|$. If $\bar{d} \le 3$, then $|E| \le 3|B|$ and the claimed bound holds trivially. If $\bar{d} > 3$, then by convexity of $x \mapsto \binom{x}{4}$ on $[3, \infty)$ (extended by $0$ on $[0, 3]$) and the elementary inequality $\binom{x}{4} \ge \frac{(x-3)^4}{24}$ for $x \ge 3$,
   $$|B| \frac{(\bar{d} - 3)^4}{24} \le \sum_{b \in B} \binom{d(b)}{4} \le (k - 1) \frac{|A|^4}{24}.$$
   Multiplying by $24/|B|$ and taking fourth roots gives $\bar{d} - 3 \le (k - 1)^{1/4} |A| |B|^{-1/4}$, i.e. $|E| \le (k - 1)^{1/4} |A| |B|^{3/4} + 3|B|$. By symmetry of $a + b = z^2$ in $A$ and $B$, the bound $(k - 1)^{1/4} |B| |A|^{3/4} + 3|A|$ holds as well.
2. For any fixed $m$-tuple $a_1 < \dots < a_m$ in $A$ with $m \ge 4$, every $b \in \mathbb{Z}$ with $b + a_i \in \mathbb{Z}_{\ge 0}^2$ ($i=1,\dots,m$) in particular satisfies $b + a_i \in \mathbb{Q}^2$ for $i = 1, 2, 3, 4$. By the external claim, there are at most $k - 1$ such integers $b$. Summing over all $\binom{|A|}{m}$ strictly increasing $m$-tuples in $A$ yields the bound $(k - 1)\binom{|A|}{m}$.

**(c)** Immediate from (b) together with `FeasibleManinBilinearSystems` (`0eaa0f3`, Theorem 1) and `CompactnessIsCertificateLength` (`1949efd`). $\blacksquare$

---

## 5. Open Questions

1. **The $r = 3$ and $r = 4$ existential theories $\mathrm{Th}_\exists(\mathbb{Z}_{>0}; +, 1, P_4^{(r)})$:** Theorem 2(a) proves $\Sigma^0_1$-completeness at $r = 2$, while Theorem 2(b) proves full first-order decidability for $r \ge k_0$ (conditional on `hexagon:2612.00882`). Does $\mathrm{Th}_\exists(\mathbb{Z}_{>0}; +, 1, P_4^{(3)})$ or $\mathrm{Th}_\exists(\mathbb{Z}_{>0}; +, 1, P_4^{(4)})$ ignite $\Sigma^0_1$-completeness, or does the homogeneity of $P_4^{(3)}$ and $P_4^{(4)}$ prevent defining squaring?
2. **Closing the finite window $5 \le r < k_0$:** Can the Croot–Mao–Yip threshold $k_0 = 2\operatorname{ack}(13, 30) + 9$ in `hexagon:2612.00882` be brought down to $r = 5$ (the exact Kodaira-dimension boundary $\kappa = 2$ of Theorem 1)?
3. **Higher-rank bilinear Manin read-outs:** For a $k$-variable bilinear read-out $x_0 + \sum_{j=1}^r y_j z_j$ on $A^{2r+1} \subset (F^\times)^{2r+1}$ ($[F : \mathbb{Q}] \le d$), what is the sharp image exponent as a function of $r$ under `hexagon:2612.00884`, and how does it interact with the bilinear rank threshold in `BilinearReadOutIgnitionLaw` (`2eb5f05`)?
4. **Effective enumeration of $\mathcal{Q}_4(a_1, a_2, a_3, a_4)(\mathbb{Q})$:** `hexagon:2612.00884` gives a uniform count bound $k = \operatorname{ack}(11,8) + 1$ for $C_4(\mathbb{Q})$, but an effective height bound for the genus-$5$ curve $C_4$ would put the decision problem for $\mathcal{Q}_4$ (and finite-box witness enumeration for $m \ge 4$ shifts) into effective decidability / NP.

---

## References and Credits

- **Primary unaudited external inputs:**
  - `hexagon:2612.00882` (AI-written, unaudited, marked `withdrawn` on Hexagon; conditional on the 7 December 2026 announced Lean statements of L. Alpöge and an anonymous collaborator, `alpo.ge/statements_only.tar.gz`, proof bodies ending in `sorry`).
  - `hexagon:2612.00884` (AI-written, unaudited, marked `withdrawn` on Hexagon; conditional on the same 7 December 2026 announced Lean statements).
- **Classical and literature references:**
  - N. Alon, O. Angel, I. Benjamini, and E. Lubetzky, *Sums and products along sparse graphs*, Israel J. Math. 188 (2012), 353–384.
  - T. F. Bloom, *Control and its applications in additive combinatorics* (2025); S. Stevens and A. Warren, *On sum sets of convex functions*, Electron. J. Combin. 29 (2022).
  - E. Croot, J. Mao, and C. H. Yip, *Sidon sets and perfect powers* (2026); P. Erdős and R. L. Graham, *Old and New Problems and Results in Combinatorial Number Theory* (1980).
  - G. Faltings, *Endlichkeitssätze für abelsche Varietäten über Zahlkörpern*, Invent. Math. 73 (1983), 349–366.
  - M. Presburger, *Über die Vollständigkeit eines gewissen Systems der Arithmetik ganzer Zahlen* (1929); Yu. Matiyasevich, *Enumerable sets are Diophantine* (1970).
  - H. P. F. Swinnerton-Dyer, *The use of computers in the theory of numbers*, Proc. Sympos. Appl. Math. 19 (1968), 111–116.
  - E. Szemerédi and W. T. Trotter, *Extremal problems in discrete geometry*, Combinatorica 3 (1983), 381–392; C. D. Tóth, *The Szemerédi–Trotter theorem in the complex plane*, Combinatorica 35 (2015), 95–126; J. Zahl, *A Szemerédi–Trotter type theorem in $\mathbb{R}^4$*, Discrete Comput. Geom. 54 (2015), 513–572.
- **Manin programme context:** `LengthThreeClosingRelationLaw` (`8d55ded`), `BilinearReadOutIgnitionLaw` (`2eb5f05`), `FeasibleManinBilinearSystems` (`0eaa0f3`), `ArchimedeanCompactnessLaw` (`0732197`), `CompactnessIsCertificateLength` (`1949efd`), `InfMultiplicityInertnessOfAffineHypersurfaces` (`4447df6`), `AbcCoreLawForDiophantineDecision` (`ad51da3`), and `RankTwoShaBombieriLangAndFourCubeInertCrossover`.
