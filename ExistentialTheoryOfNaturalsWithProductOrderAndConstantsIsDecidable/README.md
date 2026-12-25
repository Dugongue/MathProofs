# The existential theory of $(\mathbb{N},\cdot,\le)$ with all constants is decidable

Status: written proof, audited once; not peer-reviewed.

## Summary

We give an algorithm that decides every existential sentence about the natural numbers in the language of multiplication, order, $\max$ and names for all natural numbers. In particular, solvability of polynomial systems over the max-times semiring $(\mathbb{N},\max,\cdot)$ with arbitrary constants is decidable. Here sums are replaced by maxima, and solutions are sought in $\mathbb{N}$. The method reduces everything to systems of monomial constraints $N^\gamma\bowtie r$. Equations are solved by unique factorisation and Hilbert bases of monoids. Inequalities become linear programs whose right-hand sides lie in the $\mathbb{Q}$-span of the logarithms of the primes, where signs can be decided exactly. Feasible open regions that are unbounded in every coordinate always contain logarithms of integer points. The problem is NP-hard, and minimal solutions can be doubly exponential. For the Boolean-natural semiring $\mathbb{B}[\mathbb{N}]$ of finite sets under union and Minkowski sum, we show NP-hardness and decide the fragment without products of unknowns. We also show that this fragment cannot define singletons.

## Results

| Result | Statement | Where |
|---|---|---|
| Theorem 1 | the existential theory of $(\mathbb{N},\cdot,\le,\max)$ with all constants is decidable | [Proof](Proof.md), §§2–4 |
| Corollary 2 | positive-existential theory of $(\mathbb{N},\max,\cdot)$ with all constants is decidable | [Proof](Proof.md), §1 |
| Proposition 3 | NP-hard with constants $1,2$; least solutions can be doubly exponential | [Proof](Proof.md), §5 |
| Proposition 1.2 | positive-existential Presburger arithmetic embeds in $\mathbb{B}[\mathbb{N}]$; NP-hard | [Boolean-natural semiring](BooleanNaturalSemiring.md), §1 |
| Proposition 2.1 | solution sets of linear systems over $\mathbb{B}[\mathbb{N}]$ are union-closed; such systems cannot define singletons | [Boolean-natural semiring](BooleanNaturalSemiring.md), §2 |
| Proposition 2.2 | linear systems over $\mathbb{B}[\mathbb{N}]$ are decidable | [Boolean-natural semiring](BooleanNaturalSemiring.md), §2 |

## What is new versus known

Both semirings appear in Question J:q:semi(2) of *The decidability frontier of Diophantine problems* (Hexagon 2612.00860), with all constants named. Without named constants, decidability of the existential theory of $(\mathbb{N},\cdot,\le)$ follows from Krynicki and Zdanowski (J. Symbolic Logic 70 (2005)). Their order-preserving replacement of numbers by powers of two does not respect named constants. Corollary 2 has also been obtained independently by a different elimination argument. Theorem 1 covers in addition order, strict inequalities and negated atoms, and our proof is self-contained. The results on $\mathbb{B}[\mathbb{N}]$ are partial; the decidability of its positive-existential theory remains open.

## Open questions

- Is solvability over $(\mathbb{N},\max,\cdot)$ in NP (for example, with solutions written in factored form)?
- Is the positive-existential theory of $\mathbb{B}[\mathbb{N}]$ decidable? Is the set of singletons positive-existentially definable in $\mathbb{B}[\mathbb{N}]$? By Proposition 2.1, any definition must use products of unknowns.

## References

- M. Krynicki and K. Zdanowski, Theories of arithmetics in finite models, *J. Symbolic Logic* 70 (2005), 1–28.
- A. Schrijver, *Theory of Linear and Integer Programming*, Wiley, 1986.
- R. M. Karp, Reducibility among combinatorial problems (1972), in R. E. Miller and J. W. Thatcher (eds.), Plenum, New York, 85–103.
- *The decidability frontier of Diophantine problems*, Hexagon 2612.00860.
