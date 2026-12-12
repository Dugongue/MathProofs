# Exact tensor and form search and two measurement thresholds

These four research drafts address different aspects of isomorphism and low-rank search. The algorithms below are deterministic and correct on every pair. The time bounds are averages over a uniform source, with the target allowed to depend on the source. Throughout the algorithmic results the finite field is fixed.

## Search on every input

[Tensor comparison at superlinear widths](FixedWidths.md) treats independent changes of basis on an $n$ by $n$ by $c$ array. The mean bounds include maximization over all presentations of the uniform source.

| Width | Output | Mean bit cost |
| --- | --- | --- |
| $n=o(c)$ and $c=o(n^2)$ | All isomorphisms | $q^{c/2+o(c)}$ |
| $c=n^2-m$ with $m=o(n^2)$ | Decision and one witness if it exists | $q^{3m}\operatorname{poly}_q(n)$ |
| Same, with $n=o(m)$ | Decision and one witness if it exists | $q^{m/2+o(m)}$ |
| $c\ge n^2-O(\log n)$ | Decision and one witness if it exists | $\operatorname{poly}_q(n,c)$ |

The first bound uses two lists of labels. For any unknown change of basis the matched labels hit the nonzero set of every polynomial function of degree at most $n$. This makes it possible to certify a negative answer. Near full width, passing to an annihilator reduces the dimension. Rare kernels can make the mean cost of printing every isomorphism exponential even when finding one is easy.

[Fourier certificates for forms](FormsCompletion.md) treats homogeneous cubic polynomials, symmetric trilinear forms and alternating trilinear forms in $n$ variables. A high Fourier moment of kernel counts certifies that every possible transporter would have produced a match. Increasing the tested dimension and eventually using simultaneous intertwiner spaces gives exact listing in mean time
$$
 q^{2n/3+O_q(n^{3/4})}\quad\text{in the original uniform presentation},
 \qquad q^{3n/4+O_q(n^{3/4})}\quad\text{under arbitrary source presentation}.
$$
The [earlier square-root bound for forms](../FixedFormsWidthsAndMeasurements/FixedForms.md) is faster on a high-probability class but does not certify all exceptional inputs. For ordinary balanced tensors the [earlier exact algorithm](../ExactAverageTensorSearch/ExactAverage.md) already gives $q^{n/2+O_q(\sqrt n)}$ mean time in the original uniform presentation. Subexponential time over fixed fields for the balanced problems in [Li et al., Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14) remains outside these bounds.

## Information in restricted observations

[Exact probabilities at the hidden shift threshold](QuantumThreshold.md) derives the limiting optimal detection and identification probabilities for $t$ quantum samples sharing a hidden element of a group of order $L$, when $L2^{-t}$ tends to a positive finite constant. At ratio one the limiting identification probability is $64/(9\pi^2)$. The proof computes a Marchenko–Pastur law and shows asymptotic optimality of the pretty good measurement. Examples include projective tensor records, regular shifts of rigid graphs and wreath product cosets. The measurement may be expensive to implement.

[Adaptive queries for a hidden low-rank direction](AdaptiveFrontier.md) considers a pencil of $m\sim n$ matrices of size $n$ with a planted direction of nullity about $\sqrt n$. Achieving distinguishing advantage $q^{-o(n)}$ needs at least $(1-o(1))mn^2$ adaptive entry queries. The result also covers scalar linear queries within common blocks of $o(\sqrt n)$ rows along each transcript. The sharp bound for unrestricted adaptive linear queries remains open.

Both information bounds depend on the specified access models. Neither gives a concrete security estimate for a cryptographic scheme.
