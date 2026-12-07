# Σ¹₁-complete Diophantine problems over entire functions in two variables

**Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.**

Hilbert's tenth problem over a ring of functions asks whether a polynomial system has a solution in the ring. A priori this is only a $\Sigma^1_1$ question, because the witnesses are infinite objects. The undecidability proofs we know for such rings all reduce from a $\Sigma_1$ problem, so they give $\Sigma_1$-hardness and no better lower bound. This package gives natural rings where the problem is **$\Sigma^1_1$-complete**, hence not arithmetical. We found no earlier example of a Diophantine problem over a ring of functions that is provably above every arithmetical set (searches December 2026; see "Known versus new").

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | H10 of entire functions on $\mathbb C^2$, language $\{z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}\}$, is $\Sigma^1_1$-complete | PROVED (audited: verified) |
| Thm 2 | H10 of entire functions on $\mathbb C_p^2$, language $\{z_1,z_2,s(z_1),s(z_2)\}$ with $s(z)=\prod_{n\ge0}(1-p^nz)$, is $\Sigma^1_1$-complete (every prime $p$) | PROVED (audited: verified; uses the Pell rigidity theorem of Garcia-Fritz–Pasten / Lipshitz–Pheidas, read at the source and re-derived) |
| Thm 3 | If $\{(c,e^{cz})\}$ is Diophantine in $\mathcal O(\mathbb C)$ (or, weaker: $\mathbb Z$ is Diophantine and some Diophantine family of functions vanishing on $\mathbb N$ contains $e^{2\pi iz}-1$), then H10 of $\mathcal O(\mathbb C^2)$ in the plain language $\{z_1,z_2\}$ is $\Sigma^1_1$-complete | CONDITIONAL (implication verified) |
| Thm 4 | One variable: if integrality on $\mathbb N$ and a shift-type coupling $g(n)=f(n+1)$ are Diophantine in $\mathcal O(\mathbb C)$, then H10($\mathcal O(\mathbb C)$) is $\Sigma^1_1$-complete | CONDITIONAL (implication verified) |
| Prop 5 | Solvability of "integrality at every $n\in\mathbb N$" systems without coupling between points (class PW) is $\Pi^0_2$-complete | PROVED (unconditional for the class PW; it is a class of H10 instances under the integrality hypothesis) |
| Cor 6 | The problems of Thms 1–2 are not hyperarithmetical, not $1$-equivalent to the halting set; their complements are $\Pi^1_1$-complete | PROVED (audited: verified) |

## The mechanism

Modulo $\sin\pi z_2$, a function of two variables is the same as an arbitrary sequence of one-variable entire functions, one on each line $z_2=n$. Positive-existential formulas pass to such a product line by line. So a one-variable definition of $\mathbb Z$ yields an integer on every line, which is one quantifier over Baire space. Lines in the other direction cross the horizontal lines at the points $(n,n)$ and $(n+1,n)$. A function constant on vertical lines therefore carries the integer of line $n+1$ to a point of line $n$. This gives the successor coupling needed to say "this sequence is a path through a computable tree". In one variable the same quotient is a product of copies of the field $\mathbb C$. Its Diophantine theory is decidable pointwise, and Proposition 5 shows that one such uncoupled class reaches exactly $\Pi^0_2$.

## Known versus new

* KNOWN: undecidability of H10 for $p$-adic entire functions in one variable (Lipshitz–Pheidas 1995) and in every characteristic (Garcia-Fritz–Pasten 2015); several complex variables with additional predicates (Pheidas–Vidaux, arXiv 1711.09412); exponential polynomials (Chompitaki–Garcia-Fritz–Pasten–Pheidas–Vidaux); bounded order (Pasten, arXiv 2406.12791). The first-order theory of $\mathcal O(\mathbb C)$ interprets second-order arithmetic (Becker–Henson–Rubel); that concerns full first-order logic, not existential sentences. The combinatorial analogue of the mechanism (rows of a plane tiling coding a path through a tree) is Harel's $\Sigma^1_1$-completeness of the recurring domino problem (J. ACM 33, 1986).
* NOT FOUND IN THE LITERATURE (searches December 2026, including the analytic-function H10 literature listed above): the $\Sigma^1_1$ lower bounds, the product-of-lines mechanism for Diophantine problems, and the $\Pi^0_2$ class PW.
* Unconditional undecidability of H10 over $\mathcal O(\mathbb C)$ in one variable remains a known open problem and is not claimed.

## Audit (2026-12-07)

Adversarial re-derivation of every step. Changes in Proof.md are marked "Corrected:".

| Item | Verdict | Note |
|---|---|---|
| Prop 2.1 ($\Sigma^1_1$ upper bound) | VERIFIED | coefficient identities are finite Cauchy products ($\Pi^0_1$ in the codes); wording corrected |
| (R1) restriction, (R2) extension (complex and $p$-adic) | VERIFIED | $p$-adic: the $n=0$ term cannot satisfy the choice of $k_n$; exempted (Corrected) |
| (R3$'$) quotient by $s_2$ is the product $\prod_{d\in D}\mathcal A$ | VERIFIED | injective by division (simple zeros), surjective by (R2) |
| (R3) point ideals | VERIFIED | $p$-adic generator $z_1-z_2/p$ replaced by $pz_1-z_2$ so that the system has coefficients in $\mathbb Z[L_p]$ (Corrected; same ideal) |
| Lemma 3.1 (witnesses chosen per line, then glued) | VERIFIED | disjunctions are turned into products in the domain $\mathcal A$ before lifting, as required |
| (R4) constants via little Picard; $\mathbb Z$ via $(z-c)\mid e^{2\pi iz}-1$ | VERIFIED | $0,1$ handled by $c(c-1)=0$; "unit" = nowhere-zero entire; negative integers included |
| (R4) $p$-adic: units are constants; Pell rigidity | VERIFIED-MODULO [Garcia-Fritz–Pasten, arXiv 1411.7109, Thm 4.1, read] | also re-derived from "units of $\mathcal O(\mathbb C_p^\times)$ are $at^n$" |
| Coupling through $(n,n)$, $(n+1,n)$ | VERIFIED | ideal membership $\Leftrightarrow$ vanishing at the points, by (R3) |
| Soundness and completeness of Thms 1, 2 | VERIFIED | negative lines handled by the four-squares padding factor; family of trees must be uniformly computable (Corrected wording) |
| Thm 3, Thm 4 | VERIFIED as implications | soundness uses only lines with index in $\mathbb N$ |
| Prop 5 | VERIFIED | unconditional as a statement about PW (Corrected: hypothesis moved) |
| Cor 6 | VERIFIED | Suslin–Kleene |
| Novelty | NOT-FOUND-IN-LITERATURE | "first natural" softened to "no earlier example found" |

No statement of this package was found false.

## Open questions

1. Plain-language $\mathcal O(\mathbb C_p^2)$ (no $s$): is there a Diophantine way to force a function with infinitely many zeros?
2. One complex variable: is any coupling of $f(n)$ and $f(n+1)$ Diophantine (under (E))? Is H10($\mathcal O(\mathbb C)$) ever $\Sigma^1_1$-hard?
3. Positive characteristic, and real-analytic or continuous functions on $\mathbb R^2$ with $\sin\pi x_j$: no linewise definition of the integers as constants is known.
4. Natural intermediate levels (hyperarithmetical but not arithmetical): none found.

## Credits

Pell rigidity over non-archimedean entire functions: N. Garcia-Fritz and H. Pasten; L. Lipshitz and T. Pheidas. Pell coding of the integers: J. Denef. $\Sigma^1_1$-completeness of ill-founded trees: S. C. Kleene. Diophantine representation of c.e. sets: Davis, Putnam, Robinson, Matiyasevich. Recurring dominoes: D. Harel.

Files: [Proof.md](Proof.md).
