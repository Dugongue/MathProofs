# Positive existential arithmetic on rings of arithmetic curves

Let $A$ be an infinite finitely generated commutative ring. Allow parameters, and write DPRM for the property that every computably enumerable relation of any finite arity is definable by a finite disjunction of existential systems of polynomial equations.

Suppose each minimal component is finite or is a characteristic-zero domain of transcendence degree at most one. This includes all torsion-free finite type rings over $\mathbb Z$ of Krull dimension at most two.

**DPRM holds exactly when the spectrum with all maximal ideals removed is connected and some positive integer kills the nilradical.** These are the same conditions that [Aschenbrenner, Khélif, Naziazeno and Scanlon](https://arxiv.org/abs/1610.04768) obtained for ordinary first-order bi-interpretability with arithmetic. They suffice here for positive existential bi-interpretability as well.

The [proof](Proof.md) establishes a general transfer theorem in every characteristic and dimension when the minimal components have DPRM. It follows that extending this criterion to all infinite finite type rings is equivalent to establishing DPRM for infinite finite type domains.

The proof uses powers of one element to keep computations consistent across intersections. A finite sum of powers then lifts arbitrary relations through nilpotents killed by an integer. On connected rings in the affirmative case, one finite system suffices.

**Status.** Written proof pending independent audit. The arithmetic curve case uses [Miller and Shlapentokh, Theorem 7.1](https://arxiv.org/abs/1706.03302) and [Koymans and Pagano, Theorem 1.2](https://arxiv.org/abs/2412.01768). The logic uses [Pasten, Theorem 1.2](https://arxiv.org/abs/2012.14054). The appendix adapts the constant-field approach suggested by [Jaswal and Ryan](https://hexagonmath.org/pdf/2612.01489v1) without requiring abc or the recent number-field theorems.
