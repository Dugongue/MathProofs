# Deterministic certification after adversarial rebasing

Fix $k=\mathbb F_q$. The always-correct stabilizer and determinant algorithm of [CertifiedTape](CertifiedTape.md) can be made deterministic with expected time
$$
                          q^{n/2+O_q(\sqrt n)}
$$
even if the source is rebased after drawing the independent uniform $n$-cube. The target is arbitrary. This includes the oracle-free version using Section 5 there. More precisely the expectation bounds the maximum time over all choices of both displayed inputs within those rules. The algorithm below uses the same fallback costs. The loss relative to birthday time is subexponential. Removing it for a deterministically chosen probe space remains open here.

## Enlarging the probe spaces

Call a nonzero source vector bad if any pointed branch fails, as in [BorderLaw](BorderLaw.md) and [CertifiedTape](CertifiedTape.md). Write $B$ for the total number of bad vectors. This is invariant under rebasing, and the pointwise estimates give $\mathbb E B=O_q(1)$.

Start at $d=\lfloor n/2\rfloor+1$. In a fixed coordinate $d$-space $L$ run the exhaustive source tests, retaining frames only at nonbad vectors. If the observed number of bad vectors is **at least** $q^{2d-n}-1$, increment $d$ and retry. If this occurs at $d=n$, enter the first fallback of CertifiedTape. Otherwise use one target branch at every nonzero vector of a coordinate $d$-space on the other side, also running this target step for self-comparison. Keep the key and comparison caps of CertifiedTape with fallback on overflow.

Every comparison has at least $q^{2d-n}-1$ nonzero vectors in $L$ carried into the target space by dimension. The strict stopping test guarantees that one of these is nonbad. All frames on the source versus one arbitrary branch on the target therefore recovers the comparison. This argument needs no randomness.

## Uniform per-point bound

Outside probability $O_q(q^{-2n})$, simultaneously in every basis, every point costs at most $q^{O_q(\sqrt n)}$ to process. To see this put $a=\lceil 4\sqrt n\rceil+2$.

* For each nonzero vector in any of the three modes the contraction is a uniform square matrix before rebasing. Nullity at least $a$ has probability $O_q(q^{-a^2})$ by counting $a$-planes in the kernel. Union over the three modes and all nonzero vectors. Below this nullity threshold every node of the fixed-length singular chain has at most $q^a$ children up to constant factors. The tests and final choices in BorderLaw cost polynomial time per node.
* For each fixed invertible-slice label, conditional on its matrix, [CertifiedTape, Section 3](CertifiedTape.md) bounds the probability of trace radical dimension at least $a$ by $O_q(q^{-(a-1)a/2})$. Union over the labels. Below this threshold the enumeration of radical directions and tuples has cost $q^{9a+O_q(1)}\operatorname{poly}_q(n)$ per point.

These events involve only invariant dimensions. The union estimates suffice without assuming independence across labels.

## Cost

On the event of the uniform per-point bound, the work to test a dimension $d$, including sorting and checking capped keys, is at most $q^{d+O_q(\sqrt n)}$. For dimensions above the starting one, reaching $d$ under **any** rebase requires
$$
                            B\ge q^{2(d-1)-n}-1.
$$
Markov bounds its probability by $O_q(q^{n-2d})$. The geometric sum of the dimension costs times these bounds, including the initial cost separately, gives the claimed expected bound. On the exceptional event of the per-point bound, impose a total work cap $q^n\operatorname{poly}_q(n)$ before fallback as in CertifiedTape. More precisely use this cap on all inputs. The expected capped work on the exceptional event is negligible, and on the uniform event the cost of entering the first fallback on reaching the cap is charged to the work already spent.

Exhausting $d=n$ with too many bad vectors costs fallback probability $O_q(q^{-n})$. Overflow of the key or comparison caps requires a nonscalar stabilizer and costs probability at most $q^{-n^2+O_q(n)}$ by [CubeProbe](CubeProbe.md). The first fallback's scan costs $q^n\operatorname{poly}_q(n)$, and the oracle-free second fallback costs $q^{o(n^2)}$ only on the invariant exceptional event of probability $q^{-\Omega_q(n^2)}$ from [Tape](Tape.md). This proves the estimate.

The argument isolates the remaining loss in summing branch costs on adaptively chosen spaces. The possible concentration of failed labels alone does not require that loss. This refinement still leaves [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) open.
