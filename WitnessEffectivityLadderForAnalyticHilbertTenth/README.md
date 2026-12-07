# The witness-effectivity ladder for Hilbert's tenth problem over entire functions

**Status: written proof, not independently audited.**

Over entire functions on $\mathbb C^2$ with the constants $z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}$, solvability of polynomial systems is $\Sigma^1_1$-complete (companion package). Here the systems stay fixed and only the *witnesses* are restricted to an effective subring. One computable family of systems then runs through the whole hyperarithmetic hierarchy.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Transfer: for every Turing ideal $\mathcal C$, H10 over the ring of entire functions with a name in $\mathcal C$ is $\equiv_1$ to "the computable tree $T_e$ has a path in $\mathcal C$"; one map $e\mapsto\Phi_e$ works for all $\mathcal C$ at once | PROVED |
| Thm 2 | Ladder: computable witnesses $\Sigma^0_3$-complete; computable from $0^{(n)}$: $\Sigma^0_{n+3}$-complete; from $H_a$: $\Sigma^0_3(H_a)$-complete; arithmetical: $\Sigma^0_1(0^{(\omega)})$-complete; limit unions: $\Sigma^0_1(H_a)$-complete; hyperarithmetical: $\Pi^1_1$-complete; from Kleene's $\mathcal O$, constructible, or all: $\Sigma^1_1$-complete | PROVED (uses Spector–Gandy, Kleene basis, Shoenfield) |
| Cor 3 | For every computable ordinal $\alpha$ a ring with H10 $\equiv_1\emptyset^{(\alpha+3)}$; for limit $\lambda$ one with $\emptyset^{(\lambda+1)}$ | PROVED |
| Rem | "Computable entire function" must mean computable as a point of the Fréchet space. With only computable Taylor coefficients the ring is larger; its H10 is $\Sigma^0_3$-hard and in $\Sigma^0_4$ | PROVED bounds; exact level OPEN |

The brief's seed ("hyperarithmetical witnesses: $\Pi^1_1$-complete; computable witnesses: $\Sigma^0_3$") is confirmed, with the correction in the last row.

## Known versus new

* KNOWN: $\{e: P_e$ has a computable member$\}$ is $\Sigma^0_3$-complete (Cenzer–Remmel); Spector–Gandy ($\Pi^1_1$ = existence of a hyperarithmetical witness); Kleene basis; uniform $\Pi^0_1$-singleton representation of the $H$-sets (re-proved for uniformity).
* NOT FOUND IN THE LITERATURE (search December 2026): the transfer theorem for Diophantine problems over function rings and the resulting ladder for one fixed family of equations.

## Weakest step

Uniformity of the $\Pi^0_1$-singleton lemma at limit notations (standard, not rechecked against a written source).

## Open questions

1. Exact level of H10 with coefficient-computable witnesses.
2. The rungs $\emptyset^{(\alpha+1)}$, $\emptyset^{(\alpha+2)}$ by a witness restriction of this kind.
3. Turing ideals not containing $\mathcal O$ and not inside HYP.

## Credits

Cenzer and Remmel (index sets of $\Pi^0_1$ classes); Spector and Gandy; Kleene; Shoenfield; Davis, Putnam, Robinson, Matiyasevich.

Files: [Proof.md](Proof.md).
