# P22: Diagonal-Star Tensors, Border Completion Rank, and the Pole Obstruction

## Context

`SatisfiabilityAtTheBorder/README.md` (Theorem 1) proved that naive matrix-completion encodings of SAT into 3-tensors $T_P = A \otimes e_0 + \sum_{s \in S} E_s \otimes e_s$ fail for border rank whenever stars share rows or columns: a column of stars absorbs $A$ to first order, collapsing $\underline{R}(T_P)$ to the flattening rank. Its "NEXT #2" proposed testing **unabsorbable stars** — specifically, $n$ diagonal stars in distinct rows and distinct columns:
$$T(A) := A \otimes e_0 + \sum_{i=1}^n E_{ii} \otimes e_i \in K^n \otimes K^n \otimes K^{n+1},$$
where $A$ is an $n \times n$ matrix with zero diagonal.

Here we prove three exact structural results on $T(A)$ (verified symbolically and numerically in `verify_p10_and_p22.py`) that clarify both the power and the exact limitations of this approach to **P22** (NP-hardness of border rank, arXiv:1911.02534).

---

## Proposition 1 (Universal Upper Bound by Border Completion Rank)

For **every** partial matrix $P$ (with blank set $S$ and known part $A$ vanishing on $S$), let $\underline{\operatorname{mr}}(P)$ be its **border completion rank** (Bläser–Ikenmeyer–Jindal–Lysikov, STOC 2018): the least $r$ such that there exist Laurent series $\lambda_s(\varepsilon) \in K(\varepsilon)$ ($s \in S$) and a matrix $M(\varepsilon)$ of rank $\le r$ over $K(\varepsilon)$ satisfying
$$M(\varepsilon) = A + \sum_{s \in S} \lambda_s(\varepsilon) E_s + O(\varepsilon).$$
Then for $T_P = A \otimes e_0 + \sum_{s \in S} E_s \otimes e_s$:
$$\underline{R}(T_P) \le |S| + \underline{\operatorname{mr}}(P).$$

*Proof.* Write $M(\varepsilon) = \sum_{\ell=1}^r a_\ell(\varepsilon) \otimes b_\ell(\varepsilon)$ over $K(\varepsilon)$. Then
$$e_0 \otimes M(\varepsilon) + \sum_{s \in S} \bigl(e_s - \lambda_s(\varepsilon) e_0\bigr) \otimes E_s = e_0 \otimes A + \sum_{s \in S} e_s \otimes E_s + O(\varepsilon) = T_P + O(\varepsilon)$$
is a sum of $|S| + r$ rank-one tensors over $K(\varepsilon)$ whose limit as $\varepsilon \to 0$ is $T_P$. $\square$

---

## Proposition 2 (Strict Gap Between Exact Rank and Border Rank Already at $n = 3$)

Even for diagonal stars (distinct rows and distinct columns), $\underline{R}(T(A))$ can be strictly smaller than $R(T(A)) = n + \operatorname{mr}(A)$.

Specifically, for $n = 3$ and the strictly upper-triangular Jordan block $A = E_{12} + E_{23}$:
- $\operatorname{mr}(A) = 2$, so $R(T(A)) = 3 + 2 = 5$.
- $\underline{\operatorname{mr}}(A) = 1$, witnessed by
  $$\begin{pmatrix} \varepsilon \\ 1 \\ 0 \end{pmatrix}\begin{pmatrix} 0 & \varepsilon^{-1} & 1 \end{pmatrix} = \begin{pmatrix} 0 & 1 & \varepsilon \\ 0 & \varepsilon^{-1} & 1 \\ 0 & 0 & 0 \end{pmatrix} = A + \varepsilon^{-1} E_{22} + \varepsilon E_{13}.$$
- $\underline{R}(T(A)) = 4$:
  - **Upper bound ($\le 4$):** By Proposition 1 (explicitly):
    $$\varepsilon^{-1}(e_0 + \varepsilon e_2) \otimes (x_2 + \varepsilon x_1) \otimes (y_2 + \varepsilon y_3) - \varepsilon^{-1} e_0 \otimes x_2 \otimes y_2 + e_1 \otimes x_1 \otimes y_1 + e_3 \otimes x_3 \otimes y_3$$
    $$= T(A) + \varepsilon\bigl(e_0 \otimes E_{13} + e_2 \otimes (E_{12} + E_{23})\bigr) + \varepsilon^2 (e_2 \otimes E_{13}).$$
  - **Lower bound ($\ge 4$):** $T(A)$ has $4$ linearly independent $e$-slices ($A, E_{11}, E_{22}, E_{33}$), so $\underline{R}(T(A)) \ge 4$ (also confirmed by Strassen's commutator bound $3 + \frac{1}{2}\operatorname{rank}([D, A]) = 3 + 1 = 4$). $\square$

---

## Proposition 3 (Exact Algebraic Obstruction in Border Substitution)

Let $T(A) = A \otimes e_0 + \sum_{i=1}^n E_{ii} \otimes e_i$ have border rank $r$, witnessed by $T_\varepsilon = \sum_{\ell=1}^r a_\ell(\varepsilon) \otimes b_\ell(\varepsilon) \otimes c_\ell(\varepsilon) = T(A) + \varepsilon T_1 + \varepsilon^2 T_2 + \cdots$ over $K(\varepsilon)$.

Since the slices $E_{11}, \dots, E_{nn}$ are linearly independent modulo $e_0$, we can select $n$ vectors $c_{r-n+1}(\varepsilon), \dots, c_r(\varepsilon)$ whose images modulo $K(\varepsilon) e_0$ form a basis of $K(\varepsilon)^n$, and let $\phi_\varepsilon : K(\varepsilon)^{n+1} \to K(\varepsilon)$ be the unique $K(\varepsilon)$-linear functional with $\phi_\varepsilon(e_0) = 1$ and $\phi_\varepsilon(c_\ell(\varepsilon)) = 0$ for $\ell > r - n$. Contracting $T_\varepsilon$ with $\phi_\varepsilon$ gives
$$\phi_\varepsilon(T_\varepsilon) = A + \sum_{i=1}^n \phi_\varepsilon(e_i) E_{ii} + \sum_{k \ge 1} \varepsilon^k \phi_\varepsilon(T_k), \qquad \operatorname{rank}_{K(\varepsilon)}\bigl(\phi_\varepsilon(T_\varepsilon)\bigr) \le r - n.$$

- **No-pole regime:** If $\phi_\varepsilon(e_i) \in K[[\varepsilon]]$ for all $i$ (no poles in $\varepsilon$), then $\sum_{k \ge 1} \varepsilon^k \phi_\varepsilon(T_k) = O(\varepsilon)$, so $\underline{\operatorname{mr}}(A) \le r - n$, which together with Proposition 1 gives $\underline{R}(T(A)) = n + \underline{\operatorname{mr}}(A)$.
- **Pole obstruction:** Whenever some $\phi_\varepsilon(e_i)$ has a pole of order $p \ge 1$ in $\varepsilon$, the error term $\sum_{k=1}^p \varepsilon^k \phi_\varepsilon(T_k)$ contributes an **$O(1)$ perturbation to the off-diagonal entries of $A$**, so the substitution argument does **not** directly yield $\underline{\operatorname{mr}}(A) \le r - n$.

### Numerical Evidence and Remaining Bottlenecks for P22
In `verify_p10_and_p22.py`, numerical BFGS tests on $T(E_{13} + E_{24})$ ($n = 4$, $\underline{\operatorname{mr}} = 2$, Strassen bound $= 5$) give best residual $1.00$ at rank $5$ and $1.7 \times 10^{-5}$ at rank $6$, suggesting $\underline{R}(T(E_{13} + E_{24})) = 6 = n + \underline{\operatorname{mr}}$. Likewise, for generic $5 \times 5$ $A$ ($\underline{\operatorname{mr}} = 3$, Strassen bound $= 8$), rank $7$ gives residual $0.15$ while rank $8$ gives $1.4 \times 10^{-5}$.

Two open bottlenecks block turning diagonal-star tensors into an NP-hardness proof for P22:
1. Proving whether $\underline{R}(T(A)) = n + \underline{\operatorname{mr}}(A)$ holds for all diagonal-blank matrices $A$ (controlling the pole obstruction in Proposition 3).
2. Even if $\underline{R}(T(A)) = n + \underline{\operatorname{mr}}(A)$ holds, Bläser–Ikenmeyer–Jindal–Lysikov (STOC 2018) proved NP-hardness of $\underline{\operatorname{mr}}(P)$ for **general** blank patterns (with $O(n^2)$ blanks), not for **diagonal-only** blank patterns ($n$ blanks).
