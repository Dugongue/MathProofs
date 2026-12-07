# A zero-set criterion for $\Sigma^1_1$-complete Hilbert tenth problems over entire functions

**Status: written proof, not independently audited.**

Hilbert's tenth problem over entire functions on $\mathbb C^2$ with $z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}$ is $\Sigma^1_1$-complete (companion package). Which named functions give the same result? It is enough that the named function have infinitely many simple zeros forming a set over which the integers are Diophantine. No shift structure on the zero set is needed: the solution itself chooses the successor of each line.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | If $s$ is computable entire with infinitely many simple zeros $D$ and $\mathbb Z$ is Diophantine over $(\mathbb C;D)$, then H10 of $\mathcal O(\mathbb C^2)$ with $z_1,z_2,s(z_1),s(z_2)$ is $\Sigma^1_1$-complete (also with finitely many extra constants used by the definition) | PROVED |
| Cor 2 | Examples: $\sin\pi z$; $1/\Gamma$; $z\prod(1-z/n^k)$ ($k\ge2$, via Hilbert–Waring); Weierstrass $\sigma$ of $\mathbb Z[i]$ (via Denef); $e^z-1$ with the constant $\pi$ | PROVED |
| §3 | One exponential in one variable only; $e^{z_j}$ without $\pi$ ($\mathbb Q$ is Diophantine there, $\mathbb Z$ unknown); bidisc, annuli, real-analytic: OPEN, with the exact obstruction named | OPEN |

## Known versus new

* KNOWN: Denef's Diophantine definition of $\mathbb Z$ over imaginary quadratic rings of integers; Hilbert–Waring; DPRM; Kleene. The plain languages $\{z_1,z_2\}$ and one-variable $\mathcal O(\mathbb C)$ are known open problems and are not addressed.
* NOT FOUND IN THE LITERATURE (search December 2026): the criterion and its examples beyond $e^{2\pi iz}$.

## Weakest step

The gluing estimate for an arbitrary discrete zero set; Corollary 2(4) depends on Denef's theorem as cited.

## Open questions

1. Does a single exponential $e^{2\pi iz_2}$ (with $z_1,z_2$) suffice?
2. Is $\mathbb Z$ Diophantine over $(\mathbb C;2\pi i\mathbb Z)$?
3. Zero sets with no arithmetic structure (e.g. $\{\log n\}$).

## Credits

J. Denef; D. Hilbert; Davis, Putnam, Robinson, Matiyasevich; S. C. Kleene.

Files: [Proof.md](Proof.md).
