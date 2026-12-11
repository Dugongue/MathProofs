# Algebraic criteria cannot see analytic completeness

**Status: informal, not independently audited.**

Several natural Diophantine problems have $\Sigma^1_1$-complete solvability: integer sequences with the shift, Witt vectors $W(\mathbb Z)$ with a Frobenius $F_p$ or with Verschiebung $V_2$, and entire functions on $\mathbb C^2$ with $z_j,e^{2\pi iz_j}$ (companion packages). One proposed use of this is to translate open problems into polynomial systems over these rings and then attack them with algebraic geometry, Nevanlinna theory, scheme theory or arithmetic duality. This package asks what any such criterion can achieve. It proves barrier theorems in exact, effective form. It also shows that the tempting "meagre / measure-zero" form of a barrier is false.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Productivity: from an index of any sound $\Sigma^1_1$ unsolvability criterion (or $\Pi^1_1$ solvability criterion) one computes an explicit system that the criterion misses. This covers every arithmetical and hyperarithmetical criterion | PROVED |
| Cor 2 | For every c.e. theory $T$ that is $\Pi^1_1$-sound for these statements (ZFC, ZFC + large cardinals), one computes an unsolvable system whose unsolvability $T$ does not prove. Dually for solvability. Not a forcing independence: the statements are Shoenfield-absolute | PROVED |
| Thm 3 | Local blindness (shift ring, Witt ring with $F$): there is a family with $\Sigma^1_1$-complete solvability where every instance is solvable over $\mathbb R$, $\mathbb C$, every $\mathbb Z_\ell$, $\mathbb Q_\ell$, every $\mathbb Z/m$, and in every finite window. The Archimedean local problem is itself $\Sigma^1_1$-complete | PROVED |
| Thm 4 | Tame invariants: on the one-parameter universal system, every invariant that is constant on the pieces of a finite semialgebraic or constructible partition of coefficient space is eventually constant. Examples: dimension, genus, Hilbert polynomial, Newton polygon, singularity type, any first-order property over $\mathbb R$ or $\mathbb C$. Any criterion built on such an invariant errs on a $\Sigma^1_1$- or $\Pi^1_1$-complete set | PROVED |
| Thm 5 | Height and growth: existence of a solution of height $\le C\,h$ is $\Sigma^0_2(h)$. There is a $\Sigma^1_1$-complete family on which no solution is hyperarithmetical or has hyperarithmetically bounded height. For entire functions this means no solution has finite order | PROVED |
| Thm 6 | Correction: in parameter spaces, analytic solvability sets have the Baire property and are universally measurable, so an open criterion is right off a meagre set. Shift-invariant families satisfy a 0–1 law. The generic bit is still $\Sigma^1_1$-hard | PROVED |
| — | Local blindness for $W(\mathbb Z)$ with $V_2$ | expected by the same proof, not written out |
| — | Local blindness over entire functions, where the constants contain roots of every polynomial | OPEN |

## Relation to the thesis

This tests claim 1 ("the compiled system can then be attacked by algebraic machinery") and **corrects it**. Every algebraic method has an effective description: a c.e. proof system, an arithmetical invariant, a local test, a growth class. Each such method certifies only a set of bounded complexity, and Theorem 1 and Corollary 2 turn that bound into explicit systems the method misses. Theorems 3–5 show that the most natural algebraic data (local solvability, tame invariants of the coefficients, growth and Newton-polygon data of solutions) are constant or uninformative on families whose solvability is $\Sigma^1_1$-complete. The $\Sigma^1_1$ content sits entirely in solutions of non-hyperarithmetical size. Theorem 6 shows that the barrier is not about genericity. Which way the generic bit falls is itself as hard as the original problem.

What survives of claim 1 is the converse direction, treated in the companion package WindowPropernessDichotomyForShiftDiophantineProblems. There, algebraic geometry (properness of the window correspondence, decidable by Tarski) determines the *level* of a problem class exactly, but it never determines the answer.

## Prior art

Productive sets and their $\Pi^1_1$ analogues (Kleene, Spector; standard in hyperarithmetic theory). Computable trees without hyperarithmetical paths: Kleene, and Harrison's pseudo-well-orderings. Baire property and universal measurability of analytic sets: Lusin, Sierpiński. Absoluteness: Shoenfield. Tarski–Seidenberg, Chevalley. The Hasse-violating polynomial $(u^2-2)(u^2-17)(u^2-34)$ is classical; it is used here as a local-blindness device. Gödel-type unprovability for Diophantine statements over $\mathbb Z$ is classical (Davis–Matiyasevich–Robinson). The new parts, as far as we found, are the transfers to the $\Sigma^1_1$-complete rings and the height barrier tied to them.

## Open questions

1. Local blindness over $\mathcal O(\mathbb C^2)$ with "local" meaning restriction to compact sets.
2. Is there a natural *non-effective* algebraic criterion, one not arithmetical in the coefficients, that is correct on a $\Sigma^1_1$-complete family? Theorem 1 says it would have to be at least $\Pi^1_1$ (as an unsolvability test) or $\Sigma^1_1$ (as a solvability test).
3. Exact complexity of the generic-value map of Theorem 6(3): is it $\Sigma^1_1$?

## Credits

S. C. Kleene, C. Spector, J. Harrison, J. R. Shoenfield, N. Lusin, W. Sierpiński, A. Tarski, A. Seidenberg, C. Chevalley, A. Macintyre, M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich. Our companion packages on Witt vectors, shift rings and entire functions (same repository); D. Ganz, Hexagon 2612.00734 (analytic hierarchy of Diophantine problems).

Files: [Proof.md](Proof.md).
