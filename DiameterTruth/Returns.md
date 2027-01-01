# Strict successor jumps with arbitrarily long exact returns

Write $D_\alpha^*$ for [graph truth at stage $\alpha$](Heights.md) and $\mathcal P_\alpha$ for the [individual probabilities](Escape.md) of finite tests there. Use the same syntax numbering and the same physical calibration throughout.

**Return theorem.** Fix any nonzero set ordinal $\xi$. There is a single sequence of length $\xi$ of complete graph theories that occurs on unboundedly many intervals of stages, even restricting the starting stages to beth fixed points. At corresponding positions all the numerical spectra $\mathcal P$ agree, with agreement formula by formula. Yet at **every** stage the following strict comparisons hold.

$$
(D_\alpha^*)'\le_T D_{\alpha+1}^*,\qquad
(\forall p\in\mathcal P_\alpha)\ p<_T D_\alpha^*,\qquad
(\exists p\in\mathcal P_{\alpha+1})\ p\equiv_T D_\alpha^* .
$$

Here the prime is ordinary halting relative to the indicated set. For a real the degree means that of arbitrarily precise approximation, with rational reals computable.

**Proof.** The strict comparisons were proved in [Heights](Heights.md) and [Escape](Escape.md). For the return assertion use the assignment

$$
\alpha\longmapsto\{(i,e)\in\xi\times\mathbb N:
                  e\in D_{\alpha+i}^*\}.
$$

This is a definable class function with a set of possible values. For each input it uses satisfaction for a **set** structure, given uniformly by the clauses on finite formulas and assignments. In particular the argument does not require a truth predicate for the ambient universe. Beth fixed points are unbounded by countable iteration starting above any given ordinal. If the occurrences at fixed points of each possible value were bounded, take for each value the least strict bound, using zero for the empty case. Replacement and union would give one bound on all fixed points, a contradiction.

For a fixed finite test the strict rational comparisons with its inner probability have uniform sentence translations by [Escape](Escape.md) and [Frames](Frames.md). Equal graph theories therefore imply equal cuts for every one of the same formula codes. This also proves the assertion at corresponding internal positions of any two occurrences.

## Loss and recovery for one fixed measurable event

Choose two occurrences $\alpha<\beta$ arbitrarily far apart with $\beta>\alpha+1$. On the fixed power space take the indexed open event for the sentence bits of $D_\alpha^*$. Denote its raw probability by $p$. Then

$$
p\notin\mathcal P_\alpha,\qquad
p\in\mathcal P_{\alpha+1},\qquad
p\notin\mathcal P_\beta,\qquad
p\in\mathcal P_{\beta+1}.
$$

Indeed the very same intervals are selected at both occurrences, so even the **event** is recovered by the same successor formula. At a returning stage no finite formula can have even its mass. This alternation occurs unboundedly often for one fixed event, using one recurring theory. For a block of length $\xi$ it holds simultaneously for the corresponding family of $\xi$ indexed events.

Thus the dependency on how the lower dimension is specified in the evaluation theorem is essential. In particular $D_{\alpha+1}^*$ can lie strictly above $D_\beta^*$ for $\beta$ arbitrarily far beyond $\alpha+1$. The proof selects repeated theories by existence. It gives neither a procedure locating the first return nor an isomorphism of the graphs, which have different cardinalities.
