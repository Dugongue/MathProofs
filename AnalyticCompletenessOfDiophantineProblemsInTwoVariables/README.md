# Σ¹₁-complete Diophantine problems over entire functions in two variables

**Status: written proof, not independently audited.**

Hilbert's tenth problem over a ring of functions asks whether a polynomial system has a solution in the ring. A priori this is only a $\Sigma^1_1$ question, because the witnesses are infinite objects. The undecidability proofs we know for such rings all reduce from a $\Sigma_1$ problem, so they give $\Sigma_1$-hardness and no better lower bound. This package gives natural rings where the problem is **$\Sigma^1_1$-complete**, hence not arithmetical. These are the first natural Diophantine problems we know of that are strictly above every arithmetical set.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | H10 of entire functions on $\mathbb C^2$, language $\{z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}\}$, is $\Sigma^1_1$-complete | PROVED |
| Thm 2 | H10 of entire functions on $\mathbb C_p^2$, language $\{z_1,z_2,s(z_1),s(z_2)\}$ with $s(z)=\prod_{n\ge0}(1-p^nz)$, is $\Sigma^1_1$-complete (every prime $p$) | PROVED (uses the Pell rigidity theorem of Garcia-Fritz–Pasten / Lipshitz–Pheidas) |
| Thm 3 | If $\{(c,e^{cz})\}$ is Diophantine in $\mathcal O(\mathbb C)$ (or, weaker: $\mathbb Z$ is Diophantine and some Diophantine family of functions vanishing on $\mathbb N$ contains $e^{2\pi iz}-1$), then H10 of $\mathcal O(\mathbb C^2)$ in the plain language $\{z_1,z_2\}$ is $\Sigma^1_1$-complete | CONDITIONAL |
| Thm 4 | One variable: if integrality on $\mathbb N$ and a shift-type coupling $g(n)=f(n+1)$ are Diophantine in $\mathcal O(\mathbb C)$, then H10($\mathcal O(\mathbb C)$) is $\Sigma^1_1$-complete | CONDITIONAL |
| Prop 5 | Evaluation plus interpolation plus integrality, without coupling between points, gives only $\Pi^0_2$-complete problems | PROVED |
| Cor 6 | The problems of Thms 1–2 are not hyperarithmetical, not $1$-equivalent to the halting set; their complements are $\Pi^1_1$-complete | PROVED |

## The mechanism

Modulo $\sin\pi z_2$, a function of two variables is the same as an arbitrary sequence of one-variable entire functions, one on each line $z_2=n$. Positive-existential formulas pass to such a product line by line. So a one-variable definition of $\mathbb Z$ yields an integer on every line, which is one quantifier over Baire space. Lines in the other direction cross the horizontal lines at the points $(n,n)$ and $(n+1,n)$. A function constant on vertical lines therefore carries the integer of line $n+1$ to a point of line $n$. This gives the successor coupling needed to say "this sequence is a path through a computable tree". In one variable the same quotient is a product of copies of the field $\mathbb C$. Its Diophantine theory is decidable pointwise, and Proposition 5 shows that without coupling one only reaches $\Pi^0_2$.

## Known versus new

* KNOWN: undecidability of H10 for $p$-adic entire functions in one variable (Lipshitz–Pheidas 1995) and in every characteristic (Garcia-Fritz–Pasten 2015); several complex variables with additional predicates (Pheidas–Vidaux, arXiv 1711.09412); exponential polynomials (Chompitaki–Garcia-Fritz–Pasten–Pheidas–Vidaux); bounded order (Pasten, arXiv 2406.12791). The first-order theory of $\mathcal O(\mathbb C)$ interprets second-order arithmetic (Becker–Henson–Rubel); that concerns full first-order logic, not existential sentences.
* NEW (not found in the literature; searches December 2026): every $\Sigma^1_1$ lower bound above, the product-of-lines mechanism, and the $\Pi^0_2$ ceiling for uncoupled systems.
* Unconditional undecidability of H10 over $\mathcal O(\mathbb C)$ in one variable remains a known open problem and is not claimed.

## Open questions

1. Plain-language $\mathcal O(\mathbb C_p^2)$ (no $s$): is there a Diophantine way to force a function with infinitely many zeros?
2. One complex variable: is any coupling of $f(n)$ and $f(n+1)$ Diophantine (under (E))? Is H10($\mathcal O(\mathbb C)$) ever $\Sigma^1_1$-hard?
3. Positive characteristic, and real-analytic or continuous functions on $\mathbb R^2$ with $\sin\pi x_j$: no linewise definition of the integers as constants is known.
4. Natural intermediate levels (hyperarithmetical but not arithmetical): none found.

## Credits

Pell rigidity over non-archimedean entire functions: N. Garcia-Fritz and H. Pasten; L. Lipshitz and T. Pheidas. Pell coding of the integers: J. Denef. $\Sigma^1_1$-completeness of ill-founded trees: S. C. Kleene. Diophantine representation of c.e. sets: Davis, Putnam, Robinson, Matiyasevich.

Files: [Proof.md](Proof.md).
