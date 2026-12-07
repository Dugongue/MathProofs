# Infinitely many points across rings

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.

"Does $P=0$ have infinitely many solutions in $R$?" is always $\Pi_2$. This package determines its exact level for the main rings of Diophantine undecidability, or reduces the remaining cases to one named property (a finite-fold Diophantine model of $\mathbb N$).

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | For any infinite computable domain whose fraction field is not algebraically closed: H10 $\le_m$ Inf, and the complement of H10 $\le_m$ Fin and $\le_m$ "exactly $k$" | PROVED (Davis-type gadget with a norm-form conjunction) |
| 2.1 | **Collapse over large fields.** For a computable large field $K$ ("perfect" is not needed; see the audit), $V(K)$ is infinite iff some $K$-point is a smooth point of a complete-intersection curve contained in $V$, an existential criterion. So Inf$_K$ is c.e., and it is $\Sigma_1$-complete whenever H10$(K)$ is (e.g. computable PAC fields with 1-complete H10). For a large field that is not computably presented, such as the pseudo-finite fields $F_X$, Inf is $\Sigma_1$ relative to H10, not c.e. | PROVED; not found in the literature |
| 3.1 | A finite-fold (single-fold) Diophantine model of $\mathbb N$ in $R$ makes Inf$_R$ $\Pi_2$-complete under finite-fold (all counting problems classified under single-fold) | PROVED (conditional on FF/SF over $\mathbb N$, claimed proved in a 2026 preprint) |
| 3 | $D[T]$, $D$ any computable char-0 domain ($\mathbb Z[T]$, $\mathbb Q[T]$, $\overline{\mathbb Q}[T]$): Inf $\Pi_2$-complete, unconditionally | via Miller–Shlapentokh Thm 4.9; the case $\mathcal O_k[T]$, $k$ totally real, is KNOWN (their Cor. 5.12) |
| 3 | $\mathcal O_K$, $\mathbb Q$ (assuming Bhargava–Burungale, arXiv 2611.16130), $\mathbb F_q[t]$: in $\Pi_2$, $\Sigma_1$-hard; $\Pi_2$-complete if $\mathbb Z$ (or a model of $\mathbb N$) is finite-fold Diophantine there | exact level OPEN |
| 3.2 | A computable large perfect field has no finite-fold Diophantine model of $\mathbb N$ (given SF); unconditionally, such a model would refute finite-fold for one explicit primitive recursive set | PROVED |

Takeaway: the infinitude problem separates the sources of undecidability. Rings that carry a model of the integers ($\mathbb Z$ under FF, all $D[T]$) reach $\Pi_2$. Large fields, which are undecidable for Galois-theoretic reasons, collapse to $\Sigma_1$. The same field can sit on both sides: Inf is decidable over an algebraically closed $K$ and $\Pi_2$-complete over $K[T]$.

## Audit (2026-12-07)

| # | Verdict | Notes |
|---|---|---|
| 1.1 | VERIFIED | |
| 2.1 | VERIFIED, strengthened | "Perfect" can be removed. A K-rational point at which Y is regular is a smooth point, and the regular locus is dense open. |
| 2.2, the clause "Inf$_{F_X}$ is c.e." | **FALSE** | If Inf$_{F_X}$ were c.e., then H10$(F_X) \le_m$ Inf$_{F_X}$ would make H10$(F_X) \equiv_T X$ c.e. That fails for every $X \not\le_T 0'$. Corrected: Inf$_{F_X} \in \Sigma_1($H10$(F_X))$ and $\ge_m$ H10$(F_X)$. The rest of 2.2, for computable fields, is VERIFIED. |
| 3.1 | GAP-REPAIRED | The definition of a model must include $\{\iota(1)\}$. It is not positive-existentially definable from $+$ and $\times$, because $n \mapsto 0$ is a homomorphism. All the listed instances satisfy the repaired definition. |
| 3 instances: $D[T]$ | VERIFIED-MODULO [Miller–Shlapentokh, arXiv 1706.03302, Thm 4.9; source read] | The source proves the case where Q is contained in D only by reference. |
| 3 instances: $\mathcal O_K$, $\mathbb Q$, $\mathbb F_q[t]$ | VERIFIED (as bounds; exact level open) | For $\mathbb Q$ it depends on Bhargava–Burungale. For $\mathcal O_K$ the subset statement depends on Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman give only a model. |
| 3.2 | VERIFIED (conditional on SF as stated) | |

Classification: 2.1 is FOLKLORE-LIKELY (a direct reading of largeness). 3.1 is NOT-FOUND-IN-LITERATURE. The $\mathcal O_k[T]$ case is KNOWN (Miller–Shlapentokh Cor. 5.12).

## Open

* Does $\mathbb Z$ have a finite-fold Diophantine definition in $\mathcal O_K$? In $\mathbb Q$ (under Bhargava–Burungale)? Is there a finite-fold model of $\mathbb N$ in $\mathbb F_q[t]$?
* Exact Turing degree of Inf over pseudo-finite fields $F_X$ relative to $X$.

## Credits

F. Pop (large fields); R. Miller, A. Shlapentokh; J. Denef, L. Lipshitz, T. Pheidas, A. Shlapentokh, C. Videla, J. Demeyer; P. Koymans, C. Pagano; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman; M. Bhargava, A. Burungale; G. Faltings; M. Davis.
