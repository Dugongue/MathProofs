# Borel complexity and genericity of measure-universal patterns

Status: written proof, audited once; not peer-reviewed.

## Summary

A set $A\subset\mathbb R$ is measure universal if every set of positive measure contains an affine copy of $A$; the Erdős similarity conjecture says that no infinite set is universal, and it suffices to consider strictly decreasing null sequences. Using the folklore characterisation of non-universality by finite blockers (a finite piece of the sequence and an open set of small measure that meets every copy of that piece at a given range of scales), we record three structural facts. In the Polish space of decreasing null sequences, the universal ones form a meagre $F_\sigma$ set, so the generic sequence is non-universal; the same holds inside envelope classes such as sequences with all ratios at most $\gamma<1$. In the hyperspace of compact subsets of $[0,1]$, the universal compact sets form a dense meagre $F_\sigma$, and the generic compact set is a null set that is not universal. Finally, the conjecture is a lightface $\Pi^1_1$ sentence and therefore cannot be changed by forcing.

These are routine consequences of the finite-blocker characterisation; we have not found them stated in the literature. They do not decide any individual case.

Proof file: [Borel complexity and genericity of measure-universal patterns](Proof.md).

## Results

| Result | Statement | Where |
|---|---|---|
| Proposition 1 (folklore) | $a$ is non-universal iff for every scale band and $\eta>0$ some finite $F$ and some (rational) open $H$ with $\lvert H\rvert<\eta$ meet every copy of $a_F$ in $[0,1]$ at that band | [Proof](Proof.md), §2 |
| Lemma 2 | The blocking condition is open in the space of sequences | [Proof](Proof.md), §3 |
| Theorem 3 | Non-universal sequences form a dense $G_\delta$; universal ones a meagre $F_\sigma$ | [Proof](Proof.md), §3 |
| Proposition 4 | In envelope classes $a_{n+1}\le\gamma_na_n$ the generic sequence is non-universal, under a mild hypothesis; for constant $\gamma<1$ via the non-universality of geometric sequences | [Proof](Proof.md), §3 |
| Theorem 5 | In the hyperspace of $[0,1]$, non-universal compact sets and null compact sets form dense $G_\delta$ sets; universal compact sets a dense meagre $F_\sigma$ | [Proof](Proof.md), §4 |
| Theorem 6 | The conjecture is equivalent to a lightface $\Pi^1_1$ sentence, hence absolute for transitive models and forcing | [Proof](Proof.md), §5 |

## What is new and what is known

Proposition 1 is folklore; its mechanism appears as the finite witnesses of *The two-summand case of the Erdős similarity conjecture with independent dilations* (Hexagon 2612.05234, Proposition 6.3). Density of non-universal sequences uses the theorem of Falconer (1984) and Eigen (1985) on slowly decaying sequences; the constant-ratio case of Proposition 4 uses the theorem of Jiang and Xi (arXiv:2610.11449). Absoluteness of $\Pi^1_1$ sentences is Mostowski's theorem. The Borel-class and genericity statements (Theorems 3 and 5, Proposition 4) are, to our knowledge, not stated in the literature, but they are routine.

## Open questions

1. Tail invariance: if $a$ is non-universal, is every tail $(a_n)_{n\ge n_0}$ non-universal? A positive answer would give a converse of Proposition 4.
2. Is the set of non-universal sequences lightface $\Pi^0_2$ on the space of decreasing null sequences?

## References

- J. Eigen, *Putting convergent sequences into measurable sets*, Studia Sci. Math. Hungar. 20 (1985) 411–412.
- K. J. Falconer, *On a problem of Erdős on sequences and measurable sets*, Proc. Amer. Math. Soc. 90 (1984) 77–78.
- T. Jech, *Set Theory*, third edition, Springer, 2003.
- Jiang and Xi, arXiv:2610.11449 (non-universality when $\liminf a_{n+1}/a_n>0$).
- A. S. Kechris, Graduate Texts in Mathematics 156, Springer, 1995 (Polish spaces, hyperspaces, Baire category).
- *The two-summand case of the Erdős similarity conjecture with independent dilations*, Hexagon 2612.05234.
