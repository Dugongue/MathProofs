# Universal $\Sigma^1_1$ Diophantine equations over Witt vectors and entire functions

**Status: informal, not independently audited.**

Matiyasevich's universal Diophantine equation has every c.e. set as a section. This package gives the analogue one level up the analytical hierarchy. There is one fixed polynomial equation over the big Witt vectors $W(\mathbb Z)$ with Frobenius and Verschiebung, and one fixed system over $\mathcal O(\mathbb C^2)$ with $z_j,e^{2\pi iz_j}$, each with two integer parameters $(k,a)$, such that every $\Sigma^1_1$ set of naturals is $\{a: \text{the equation with parameters }(k,a)\text{ is solvable}\}$ for a suitable $k$. Sizes are explicit. The space of solutions is computably equivalent to a space of chains of a c.e. relation, so the compilation neither loses nor adds information.

## Theorems

* **Chain normal form (Thm 1.1).** With $R_{k,a}=\{(x,y):\pi_3(a,x,y)\in W_k\}$, every $\Sigma^1_1$ set is $\{a: R_{k,a}\text{ has an infinite chain}\}$ for some $k$.
* **Universal Witt equation (Thm 3.2).** A single equation $\mathfrak U_{k,a}=0$ over $(W(\mathbb Z);+,\cdot,F_2,V_2)$ in $4\nu_U+10$ unknowns, of degree $\le8\delta_U$, is solvable iff $R_{k,a}$ has a chain. Here $(\nu_U,\delta_U)$ is the size of any universal Diophantine equation over $\mathbb N$. With the figures $(58,4)$ reported for Jones (1982), this gives **242 unknowns and degree $\le32$**. For a fixed $k_0$ the one-parameter equation $a\mapsto\mathfrak U_{k_0,a}$ is $\Sigma^1_1$-complete.
* **Universal analytic system (Thm 4.2, Cor 4.4).** Over $\mathcal O(\mathbb C^2)$ with $z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}$: $28\nu_U+106$ unknowns, $12\nu_U+46$ equations, degree $4\delta_U+2$. Modulo Jones: 1730 unknowns, 742 equations, degree 18. It reduces to one equation of degree $\le2^{\lceil\log_2 742\rceil}\cdot18$ via the conjunction lemma $a=b=0\iff a^2+z_1b^2=0$ (Lemma 4.3).
* **Solution spaces are chain spaces (Thm 5.1).** Computable maps go both ways between solutions and chains. Consequences: solvable instances without hyperarithmetical solutions (new for $W(\mathbb Z)$); Gandy and Kleene basis theorems for solutions.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Chain normal form, two-parameter universal c.e. relation | PROVED (standard Kleene normal form, repackaged) |
| 2.1 | Integer core: $4\nu_U+8$ witnesses, 3 equations, degree $\le4\delta_U$ | PROVED |
| 3.2 | Universal Witt equation, one equation, $4\nu_U+10$ unknowns, degree $\le8\delta_U$ | PROVED |
| 3.2 (numbers) | 242 unknowns, degree $\le32$ | PROVED modulo the size $(58,4)$ reported for Jones 1982 (paper not re-opened) |
| 3.3 | Same for $V_2$ alone ($8\nu_U+20$ unknowns), $p$-typical $W_{p^\infty}(\mathbb Z)$; existence for $F_p$ alone | PROVED |
| 4.2 | Universal $\mathcal O(\mathbb C^2)$ system with explicit size | PROVED |
| 4.3–4.4 | Conjunction lemma $a^2+z_1b^2$; single universal analytic equation | PROVED |
| 5.1 | Medvedev equivalence of solution sets with chain sets, both rings | PROVED |
| 5.2 | No hyperarithmetical solutions for some solvable instances; Gandy/Kleene bases | PROVED (transfer of Kleene, Gandy) |

## Relation to the thesis

This package tests **claim 1 (the compiler)**. The compiler exists, uniformly and with small constant size: every $\Sigma^1_1$ problem compiles into one fixed equation, and the instance enters only through an integer coefficient. Theorem 5.1 is the adversarial half. The compiled equation's solutions are, up to computable translation, exactly the infinite witnesses of the original problem. The compiler is a change of notation that preserves the witness space, not a translation into a setting where new information appears. Whether ring-theoretic invariants extract anything is examined in the companion package InvariantsOfCompiledSystemsSeeOnlyArithmeticalShadows (answer: only the arithmetical shadow).

## Prior art

* Universal Diophantine equations: Matiyasevich; Jones (1982), with the size table used here; Sun (2021), with universal equations in 11 integer unknowns.
* Kleene's normal form and $\Sigma^1_1$-completeness of ill-founded trees; Gandy's basis theorem.
* Our $\Sigma^1_1$-completeness theorems over $W(\mathbb Z)$ (DiophantineProblemsOverWittVectors, FrobeniusAloneOverWittVectors) and over $\mathcal O(\mathbb C^2)$ (AnalyticCompletenessOfDiophantineProblemsInTwoVariables; also D. Ganz, Hexagon 2612.00734). This package reuses their gadgets, adds the explicit universal form and sizes, and proves the solution-space equivalence.
* The "universality" theorem of Pogudin–Scanlon–Wibmer (Forum Math. Sigma 2020) is a difference Nullstellensatz, not a universal equation. No overlap.
* NOT FOUND IN THE LITERATURE (searches December 2026): a universal $\Sigma^1_1$ Diophantine equation over any ring, with explicit size.

## Open questions

1. Smaller sizes. Can the per-step witnesses be packed into $Y$ using the independent chains along different odd parts of the ghost index, or using several prime Frobenii? Is there a universal Witt equation with fewer than 20 unknowns?
2. A universal equation over $\mathcal O(\mathbb C^2)$ with a number of unknowns independent of $\nu_U$. The integrality gadget currently costs 7 unknowns per core witness.
3. A universal equation for Frobenius alone with explicit size.
4. Does every $\Sigma^1_1$-complete Diophantine problem over a natural ring admit a universal equation of size bounded independently of the ring? This is a converse direction to the coupled-product principle.

## Credits

S. C. Kleene; R. O. Gandy; M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich; J. P. Jones; Z.-W. Sun; B. Dwork; E. Picard; J. Lagrange.

Files: [Proof.md](Proof.md).
