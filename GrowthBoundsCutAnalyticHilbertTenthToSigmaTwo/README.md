# Growth bounds cut Hilbert's tenth problem over entire functions to $\Sigma^0_2$

**Status: written proof, not independently audited.**

Over all entire functions on $\mathbb C^2$ with the constants $z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}$, solvability of polynomial systems is $\Sigma^1_1$-complete (companion package). This package shows that any growth bound of finite order collapses it to exactly $\Sigma^0_2$, whatever the order.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Ceiling: if a ring of entire functions is a computable countable union of growth classes $\{|F|\le C\exp(\sigma\|z\|^\rho)\}$ (exponential type; order $\le\rho$ with finite type; order $<\rho$; finite order), its H10 is $\Sigma^0_2$. Effectively compact domain: $\Pi^0_1$ | PROVED |
| Thm 2 | Sharpness: with $z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}$, H10 is $\Sigma^0_2$-complete over functions of exponential type, of order $\le\rho$ and finite type ($\rho\ge1$), of order $<\rho$ ($\rho>1$), and of finite order | PROVED |
| Cor | One variable: H10 over exponential type with $z,e^{2\pi iz}$, and over finite order with $z$, is in $\Sigma^0_2$ | PROVED (upper bound only) |

Mechanism: growth classes are compact (Montel), so the Baire-space quantifier of the general case becomes a number quantifier over the class followed by a $\Pi^0_1$ condition. The lower bound codes a non-halting counter-machine run on the lines $z_2=n$, with data growing only linearly so that every witness has exponential type.

## Known versus new

* KNOWN: undecidability for one-variable entire functions of order $\le\rho$ in the language $\{z\}$ (Pasten, arXiv 2406.12791), for lacunary functions of finite order (Garcia-Fritz–Pasten), for exponential polynomials (Chompitaki–Garcia-Fritz–Pasten–Pheidas–Vidaux). These give $\Sigma^0_1$-hardness; we found no complexity upper bound stated in them.
* NOT FOUND IN THE LITERATURE (search December 2026): the $\Sigma^0_2$ ceiling for growth rings and the $\Sigma^0_2$-completeness in two variables.

## Weakest step

The effective-compactness bookkeeping in Theorem 1 (coefficient bounds and uniform tails).

## Open questions

1. Order $\le\rho$ with arbitrary type (Pasten's ring $H^\rho$): is H10 arithmetical?
2. Plain language $\{z_1,z_2\}$ under a growth bound: $\Sigma^0_2$-hard?
3. One variable, exponential type with $e^{2\pi iz}$: $\Sigma^0_2$-complete?

## Credits

H. Pasten; N. Garcia-Fritz; D. Chompitaki, T. Pheidas, X. Vidaux; M. Minsky (counter machines); Davis, Putnam, Robinson, Matiyasevich.

Files: [Proof.md](Proof.md).
