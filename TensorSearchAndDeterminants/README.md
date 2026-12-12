# Tensor search and simultaneous determinants

Four research drafts on ordinary and special-linear tensor isomorphism. These are written arguments awaiting independent review. The results leave both the general special-linear reduction and subexponential average-case three-tensor isomorphism open.

## Deterministic search on random cubes

**[Two lists of projective points](SingularSlices.md).** Given a three-tensor of side $n$ over $\mathbb F_q$, a deterministic test accepts a fraction at least
$$
                  1-q^{-n/2+O(\sqrt n+\log^2 n)}
$$
of uniform first inputs. On each accepted first input the algorithm works against **every** second tensor. It recovers the full set of determinant triples of isomorphisms and one witness for each attainable triple. The total cost is
$$
              q^{n/2+O(\sqrt n\log(n+1))}\operatorname{poly}(n,\log q)
$$
with no decision oracle. A failed source test may give an inconclusive answer.

The two lists come from fixed subspaces whose dimensions sum to $n+1$. Any change of basis matches at least one pair of points. The difficulty is getting usable records at every enumerated source point. At singular slices the proof follows successive kernels around the three modes. An extension-field combination supplies operators whose coefficients over the original field recover ordered bases.

**[Invertible slices](AverageRecovery.md).** At a fixed point conditional on an invertible slice, the probability of failing to obtain a complete pointed record is at most $q^{-n+O(\sqrt n)}$. Normalizing the slice leaves conjugacy of a matrix space through the identity. A joint Fourier estimate for the Gram matrix and a matrix-valued quadratic expression treats spaces with nondegenerate trace pairing. A separate argument handles a nonzero radical.

[Li, Li, Qiao, Tao and Wang, Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14) asks for $q^{o(n)}$ time. The fixed lists here need at least square-root size by an averaging argument. Improving the exponent to sublinear will require going beyond that strategy.

## Special-linear isomorphism

**[Arbitrary supplied permutation covers](Determinants.md).** Fix a finite field. Suppose a coset containing all true comparisons on each designated space is supplied through a linear representation of a permutation group given by generators. Ordinary tensor isomorphism decision queries suffice in deterministic polynomial time to recover one attained joint image when one exists and generators of the source automorphism image. In particular one obtains all simultaneous determinants. The permutation degree counts in the input. There is no bound on the composition factors or the dimensions of irreducible constituents. Constructing such covers in general remains open.

**[Permuted copies in restricted comparisons](SpecialReduction.md).** When a secret tensor can only be used through the explicit comparison model in the paper, allowing arbitrary matchings of copies in either direction costs a polynomial factor in the number of slots in the probability bound. This gives an exponential adaptive query lower bound for special-linear decision over fixed finite fields with $q>2$ and a rational search bound without the previous factorial loss. The model excludes direct inspection of the hidden tensor. It gives no lower bound against algorithms allowed to compute arbitrary functions of its entries.

The unrestricted question is [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10).
