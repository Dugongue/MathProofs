# Stability, extension, matrix completion, real lines and bounded counting

These five written arguments use recent formalizations and manuscripts. The verification statements below apply to the indicated parts only. No priority claim is made.

| Argument | Conclusion | Scope |
| --- | --- | --- |
| [Lyapunov stability](Stability.md) | Stability at zero is $\Sigma^0_2$-complete at fixed dimension and degree. For a single norm-preserving field, stability on a sequence of rational unit equilibria has the same complexity. | Written adaptation of Korda. Only the elementary restart-count lemma at the end was checked in Lean here. |
| [Extension to real $\ell_1$](Extension.md) | The universal Hilbert-to-$\ell_1$ Lipschitz extension factor lies between $\sqrt 2$ and $1200\sqrt 2/(301\pi)<1.795$. | Written proof by averaging first-return excursions. The appendix gives squared metric Markov cotype constants 18 for reversible chains and 27 for stationary chains. |
| [Rank-three completion](Completion.md) | For one fixed integer matrix pattern, the minimum required bit length of a free entry grows at Busy Beaver scale in the worst case. | Written proof including a correction to a sign argument. The [reproduction appendix](Encoding.md) gives exact marks for thirteen machines. Their interpretations use the cited external reductions. |
| [Real lines](Rulings.md) | In one smooth hypersurface in projective 20-space, ambient permutations of swept components detect homotopy type. Requiring preservation of the ruling detects smooth type. | Written proof. The exotic sphere example assumes the cited exoticity result. Its stronger scalar-curvature conclusion uses an additional manuscript claim. |
| [Counting in integer boxes](Counting.md) | In fixed dimension and degree, sign circuits admit exact counting and selection in polynomial space with subexponential dependence on coordinate bit length. | Conditional on the stated bit-complexity bound for Boolean tensor contraction. |

The [Formal Papers collection](https://github.com/google-deepmind/formal-papers) includes formalizations of work by other authors. In particular the original arguments of [Milan Korda](https://arxiv.org/abs/2609.22058) and [OpenAI](https://github.com/openai/math) predate the corresponding December formalizations. The [Cryptids contributions](https://github.com/google-deepmind/cryptids) and the [Alpöge–Claude manuscript released by topologists](https://github.com/manolesc/ExoticFourSphere) have separate provenance.
