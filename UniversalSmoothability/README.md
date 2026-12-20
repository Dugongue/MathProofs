# Linear universality for smoothability

**Status.** Proposed proofs for independent review. These are informal mathematical arguments. The arithmetic undecidability application explicitly uses a recent preprint as an external input. The geometric, real, and prime-extension results are independent of that input.

## Main theorem

For each format of a list of homogeneous quadrics there is a rational affine-linear embedding of its coefficient space into multiplication tables of one length $L$. Every table is a commutative local unital algebra with radical cube zero. For any characteristic-zero field $k$ the following statements are equivalent on this family.

1. The quadrics have a common point in projective space over $k$.
2. The algebra has a smoothing with generic fibre split over $k((t))$ and special fibre the given table.
3. There is such a degeneration already over $k(t)$, regular at zero.
4. For any chosen order $r\ge2$, the $r$-input product tensor is a formal limit over $k$ of $L$ simple tensors. One may require the $r$ input factors of each term to coincide.

Over the complex numbers ordinary smoothability is equivalent to these conditions. Over the reals one may instead use Euclidean limits of split real tables. The length and construction cost are polynomial in the dense quadratic input. The dimension is allowed to grow with the format.

The [linear construction](Pencil.md) adds one distinguished square and removes every quadratic dependence on the input coefficients. [Split descent](Descent.md) recovers a ground-field point from an arbitrary split smoothing by separating a spectral block and specializing its rank-one projectors. [Simultaneous powers](Powers.md) proves the tensor assertions. The proof uses no marked ideal and requires no prescribed form of a smoothing other than splitting over the stated field.

## Consequences

| Result | Precise scope |
|---|---|
| [Scheme universality](Sections.md) | Every affine scheme of finite type over the complex numbers occurs as a scheme-theoretic affine-linear section of a reduced smoothable multiplication-table locus. The ambient affine family consists entirely of local algebras. |
| [Degree and contact](Sections.md) | Lines give $2^{\Omega(L^{1/4})}$ lower bounds for separating degree and examples of that order of contact. |
| [Arithmetic decision problems](Arithmetic.md) | Real split approximation is hard for the existential theory of the reals even with complex smoothability guaranteed. Assuming the cited integer definability theorem, a single fixed rational pencil has a computably enumerable complete split formal smoothing problem on integer inputs despite success over every completion. |
| [Resource frontiers](Frontiers.md) | Any monotone circuit describes the exact pattern of success over independently adjoined prime square roots for one table. For graphs the smallest number field degree giving success equals $2^{\tau(G)}$ where $\tau$ is the minimum vertex-cover size. |
| [Tensor geometry](Powers.md) | The same section ideals occur for the minimal border rank of unrestricted polarized products and simultaneous powers at every fixed order. |
| [Local geometry](Germs.md) | At the auxiliary construction the reduced analytic germ of the fixed-leading-form smoothability locus is the orthogonal principal tuple germ times a smooth space of explicit dimension. |

These results distinguish the geometry of a section from the intrinsic singularity of the surrounding variety. They also distinguish split formal smoothing over the rationals from geometric smoothability. The latter has no undecidability claim here.

## Proof dependencies and context

The full auxiliary arguments are included. [Frame](Frame.md) supplies a constant rational configuration of squares with a unique relation. [Configurations](Configurations.md) realizes smoothings as limits of compressed diagonal operators. [Recovery](Recovery.md) reconstructs their extensions via the commutator representation on traceless symmetric matrices. [Assembly](Assembly.md) supplies a rational auxiliary configuration whose spectrum isolates the input tuple. The calculations over the complex numbers in these notes use algebraic identities in characteristic zero. The extra descent and approximation arguments for the field theorem are in [Descent](Descent.md).

The circuit and collision method builds on David Ganz, [Minimal border rank of concise tensors is NP-hard in every characteristic](https://hexagonmath.org/pdf/2612.04058v1). See also Daniel Erman and Mauricio Velasco, [A syzygetic approach to the smoothability of zero-dimensional schemes](https://www.sciencedirect.com/science/article/pii/S0001870810000216), and Pascal Koiran, [On the uniqueness and computation of commuting extensions](https://arxiv.org/abs/2401.01302). For comparison with questions about singularity types in Hilbert schemes see Daniel Erman, [Murphy's law for Hilbert function strata](https://arxiv.org/abs/1205.0587), and Joachim Jelisiejew, [Pathologies on the Hilbert scheme of points](https://arxiv.org/abs/1812.08531). No priority claim is intended.