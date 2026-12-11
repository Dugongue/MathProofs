# Ordinal calibration of unsolvable Witt systems

**Status: informal, not independently audited.**

Over the big Witt vectors $W(\mathbb Z)$ with $F_2,V_2$, solvability of polynomial systems is $\Sigma^1_1$-complete (companion package DiophantineProblemsOverWittVectors). This package shows that the reduction behind that theorem is provable in the weakest standard base theory $\mathrm{RCA}_0$. Natural independence results from proof theory therefore become statements about single, explicit polynomial systems. The proof-theoretic ordinal of a theory is the supremum of the ranks of the solution trees of the systems it proves unsolvable.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1.1 | For every primitive recursive tree $S$: $\mathrm{RCA}_0\vdash$ ($S$ has a path $\leftrightarrow$ the explicit system $\Psi_S$ is solvable in $W(\mathbb Z)$); $\Psi_S$ has $m+2$ unknowns ($m\le44$ modulo the nine-unknowns theorem) | PROVED |
| Thm 2.2 | Fixed unsolvable systems: $\Psi_{\varepsilon_0}$ not provably unsolvable in $\mathrm{ACA}_0$; $\Psi_{\Gamma_0}$ and $\Psi_{\mathrm{KT}}$ (Kruskal) not in $\mathrm{ATR}_0$; $\Psi_{\psi_0(\Omega_\omega)}$ and $\Psi_{\mathrm{EKT}}$ (Friedman's extended Kruskal) not in $\Pi^1_1\text{-}\mathrm{CA}_0$; $\Psi_{\mathrm{KT}}$ provably unsolvable in $\Pi^1_1\text{-}\mathrm{TI}_0$ | PROVED modulo Friedman/Buchholz/Gentzen as stated in Simpson 1985 (Lemma 2.7, Satz 2.8, Lemma 5.13, Satz 5.14, Bem. 2.9) and Freund (Thm 5.7, Prop 6.5), all opened |
| Thm 3.2 | For c.e. $\Pi^1_1$-sound $T\supseteq\mathrm{ACA}_0$: $|T|_{\Pi^1_1}=\sup\{\mathrm{rk}(A_\Phi): T\vdash\Phi$ unsolvable$\}$, $A_\Phi$ the canonical tree of finite partial solutions | PROVED |
| Prop 3.4 | Rank is necessary, not sufficient: there is a $\Psi_S$ with solution-tree rank $\le4$ whose unsolvability is $\mathrm{Con}(T)$ | PROVED |
| Thm 4.2 | Existence side: a solvable $\Psi_{(\omega)}$ whose solutions all compute $0^{(\omega)}$; $\mathrm{ACA}_0\nvdash$ solvable, $\mathrm{ACA}_0^+\vdash$ solvable. Over $\mathbb Z$ every true solvability statement is provable in Robinson's Q | PROVED |

## Relation to the thesis

Claim 3 ("the reductions would prove unprovability") is **corrected**. The reductions *transport* known unprovability to ring statements: Kruskal's theorem becomes the unsolvability of one Witt system, and the transport costs nothing because the reduction lives in $\mathrm{RCA}_0$. They never create it, and they give no set-theoretic independence: every system here has an absolute truth value. What the rings add over $\mathbb Z$ is (i) a $\Pi^1_1$ ordinal scale on unsolvability and (ii) unprovability on the *existence* side, which is impossible over $\mathbb Z$.

## Known versus new

* KNOWN: Friedman's unprovability of Kruskal's theorem and its extension, the ordinals $\varepsilon_0,\Gamma_0,\psi_0(\Omega_\omega)$ of $\mathrm{ACA}_0,\mathrm{ATR}_0,\Pi^1_1\text{-}\mathrm{CA}_0$ (Gentzen; Friedman, McAloon, Simpson; Buchholz; exposition Simpson 1985); MRDP in EA (Gaifman–Dimitracopoulos); Kleene–Brouwer orders; the characterization of $|T|_{\Pi^1_1}$ by provable well-orderings.
* NEW as far as we found (no search hit for Witt vectors or Diophantine problems over function rings in this context): the $\mathrm{RCA}_0$ formalization of the Witt reduction (the analytic version was only argued over $\mathrm{ACA}_0$), the fixed unprovable Witt systems, Theorem 3.2 in this Diophantine form, Proposition 3.4, Theorem 4.2. Each is short given the cited inputs. Similar transfers are standard for other $\Sigma^1_1$-complete combinatorial problems, so the novelty is the ring.

## Weakest step

The bookkeeping in Theorem 3.2 (the extension-preserving map from descending sequences into partial solutions, and $\mathrm{rk}\le\mathrm{otp}\,\mathrm{KB}$). The degree of $\Psi_S$ is inherited from the DPRM representation and is astronomically large; only the unknown count is small.

## Open questions

1. The least natural subsystem proving $\Psi_{\Gamma_0}$ and $\Psi_{\mathrm{EKT}}$ unsolvable.
2. A natural theorem of algebra or analysis, not a combinatorial principle, whose Witt compilation is unprovable in $\mathrm{ATR}_0$.
3. Parametrised versions over $\mathrm{RCA}_0$: the Witt language has no element that encodes a set parameter readably (named elements are coordinate-local), so the $\Sigma^1_1\text{-}\mathrm{AC}_0$ / $\Pi^1_1\text{-}\mathrm{CA}_0$ / $\mathrm{ATR}_0$ equivalences of the analytic package are not yet available over $\mathrm{RCA}_0$.

## Credits

H. Friedman; S. G. Simpson; W. Buchholz; G. Gentzen; K. McAloon; A. Freund (exposition); J. Kruskal; H. Gaifman, C. Dimitracopoulos; Yu. Matiyasevich, J. P. Jones; B. Dwork; S. C. Kleene.

Files: [Proof.md](Proof.md).
