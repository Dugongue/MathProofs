# Polynomial-space tensor search and middle dimensions

Four research drafts study isomorphism and a related planted low-rank problem over a fixed finite field. Search times below are averages over a uniform source. The target and the source presentation can both be chosen adversarially after seeing the source. The randomized algorithms use private coins and count working space separately from streamed output.

## Square-root time without the large table

[Polynomial-space search](LowSpaceSearch.md) gives a randomized algorithm for listing all isomorphisms of ordinary three-tensors of side $n$, and all changes of variables for homogeneous cubics, alternating trilinear forms or symmetric trilinear forms. Put $M=(q^n-1)/(q-1)$. The algorithm takes
$$
                   \sqrt M\,\operatorname{poly}_q(n)
$$
in mean time and polynomial working space. On each input pair the probability of missing a map is at most $q^{-n}$. Every output is verified.

A pseudorandom walk visits an implicit list of records. A second walk compares the source with itself to detect when a single match could miss other isomorphisms. These steps use [the reachability bounds of Lyu and Zhu](https://arxiv.org/pdf/2210.07534#page=14). Sparse and highly symmetric instances can trigger more expensive searches. Their contributions are included in the mean. For balanced ordinary tensors the [earlier deterministic algorithm](../ExactAverageTensorSearch/ExactAverage.md) retains the advantage of exact output on every run.

## Fewer candidates near the middle dimension

[Middle dimensions, §7](MiddleWidths.md) gives a deterministic algorithm correct on every pair. Let $N=n^2$ and $r=\min(m,N-m)$. The mean bound is
$$
                       q^{r(N-r)/(2N)+O_q(n^{3/2})}.
$$

| Input | Guaranteed output |
| --- | --- |
| Matrix spaces of dimension $m$ in $M_n(\mathbb F_q)$ with $r\ge2$ | All left-right equivalences |
| Tensors of format $n,n,m$ with $2\le m\le N/2$ | All isomorphisms |
| Tensors of format $n,n,m$ with $N/2<m\le N$ | Decision and one witness when equivalent |

At $m=N/2$ the leading exponent is $N/8$. The algorithm marks a subspace of the domain, recovers bases from the matrices vanishing there and solves for the remaining freedom by linear equations. [The polynomial-space variant, §6](LowSpaceSearch.md) reaches the same mean exponent with bounded error. A subexponential bound relative to $m$ remains open here when $m$ and $N-m$ are proportional to $N$.

## Exact forms and communication

[Form comparison, §6](FormsSharper.md) gives deterministic exact listing for cubic polynomials and symmetric or alternating trilinear forms in mean time $q^{2n/3+O_q(\sqrt n)}$ even in adversarial source bases. The [preceding certificate bound](../TensorThresholdsAndSearch/FormsCompletion.md) had leading exponent $3n/4$ under that maximum. A restricted Fourier estimate and samples drawn from unused coefficients of the input allow the algorithm to find a subspace with a verifiable guarantee.

[Communication for a hidden low-rank direction](AdaptiveLinear.md) treats a pencil of $m\sim n$ square matrices of side $n$ split into two additive shares. Distinguishing a uniform pencil from the three planting laws at nullity $d\sim\sqrt n$ with advantage $q^{-o(n)}$ requires $(1-o(1))mn^2\log_2 q$ bits of communication, even allowing nonlinear interaction. The paper derives consequences for streams of additive updates and adaptive linear queries. The sharp depth bound for unrestricted adaptive queries remains open.

The results do not establish subexponential search for balanced tensors over fixed fields, a worst-case time bound of the same order, or a concrete security estimate.
