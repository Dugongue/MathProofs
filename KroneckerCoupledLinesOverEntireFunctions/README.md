# Kronecker-coupled lines over entire functions of two variables

**Status: written proof, not independently audited.**

Hilbert's tenth problem over $\mathcal O(\mathbb C^2)$ with the constants $z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}$ is $\Sigma^1_1$-complete (companion package [AnalyticCompletenessOfDiophantineProblemsInTwoVariables](../AnalyticCompletenessOfDiophantineProblemsInTwoVariables/)). The mechanism is a grid of lines $z_2=n$ coupled through crossing lines. This package asks what happens when the second exponential is tilted to $e^{2\pi i(z_2-\omega z_1)}$, an irrational-slope (Kronecker) foliation. Could the complexity depend on Diophantine properties of $\omega$? It does not, and the reason is short.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 2 | $\omega$ is the unique constant $c$ with $(z_2-cz_1)\mid e^{2\pi i(z_2-\omega z_1)}-1$; so $\omega$ is positive-existentially definable | PROVED |
| Thm 1 | For every $\omega\in\mathbb C$, H10 of $\mathcal O(\mathbb C^2)$ in $\{z_1,z_2,e^{2\pi iz_1},e^{2\pi i(z_2-\omega z_1)}\}$ is $\Sigma^1_1$-hard by an $\omega$-independent reduction, lies in $\Sigma^1_1(\omega)$, and is $\Sigma^1_1$-complete for computable $\omega$ | PROVED |
| Thm 3 | Any two independent linear forms $\ell_1,\ell_2$ with $\ell_j(p_j)=1$ at some Gaussian-rational point $p_j$ (any extra exponentials allowed): $\Sigma^1_1$-hard; complete for computable data | PROVED |
| Prop 4.1 | One exponential $e^{2\pi i(z_2-\omega z_1)}$: $\Sigma_1$-hard for every $\omega$ | PROVED |
| Prop 4.2 | One exponential: $\Sigma^1_1$-hard if the one-variable hypothesis (H$_S$) holds (a Diophantine family in plain $\mathcal O(\mathbb C)$ vanishing on $\mathbb N$ and containing $e^{2\pi iz}-1$). The companion package needed (H$_S$) and a definition of $\mathbb Z$ | CONDITIONAL on (H$_S$) |
| Prop 5 | Unnormalised forms: the route defines exactly $\mathbb Q$ as constants, and only $\tfrac1m\mathbb Z$ for an unknown $m$ per choice | PROVED (obstruction); hardness OPEN |
| — | "Complexity depends on $\omega$ Diophantine vs Liouville" | KILLED by Thm 1 |
| — | "Dense leaves destroy the product structure" | KILLED: the leaves $z_2-\omega z_1=n$ are disjoint closed complex lines for every $\omega$; density concerns only real traces |

## Known versus new

* KNOWN (used as input): the $\Sigma^1_1$-completeness for the untilted language (companion package, written proof), Kleene's $\Sigma^1_1$-completeness of ill-founded computable trees, DPRM.
* NOT FOUND IN THE LITERATURE (web and arXiv searches, December 2026): any study of Diophantine problems over entire functions with Kronecker-tilted exponentials. The results here are short consequences of the companion theorem; the new content is that the tilt is definable, which reduces all such variants to the untilted case.

## Open questions

1. Unnormalised independent forms: is $\mathbb Z$ definable as constants? Is the problem $\Sigma_1$-hard?
2. One exponential, unconditionally: $\Sigma^1_1$-hard?
3. Non-computable $\omega$: $\Sigma^1_1(\omega)$-complete?
4. All exponentials in one direction ($e^{2\pi iz_1},e^{2\pi i\omega z_1}$): anything above $\Sigma_1$?

## Credits

S. C. Kleene (ill-founded trees); M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich (DPRM); É. Picard (little Picard theorem, used for constancy).

Files: [Proof.md](Proof.md).
