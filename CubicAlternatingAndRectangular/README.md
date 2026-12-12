# Cubic forms, alternating forms and rectangular tensors over finite fields

These research drafts give deterministic algorithms on recognizable classes of uniform sources. An accepted source can be compared with any target, including an adversarially chosen one. A decline gives no decision. The estimates concern the indicated distributions, and no priority or practical security claims are made.

## Three growing-field results

For every sequence $q=q(n)\to\infty$, the following three problems have proposed deterministic $q^{o(n)}$ algorithms on invariant source classes of density $1-o(1)$. In each case the algorithm can test membership, return a canonical representative and list every isomorphism to a target.

| Uniform source | Allowed change of variables | Proof |
| --- | --- | --- |
| Ordinary three-tensor of side $n$ | Three independent invertible matrices | [Frobenius orbits of six-cycles](../TensorOrbitsAndMinRank/CycleRefinements.md) |
| Homogeneous cubic in $n$ variables | One invertible matrix acting by substitution | [Twelve marked lines](FormOrbits.md) |
| Alternating trilinear form in dimension $n$ | One invertible matrix acting on all slots | [Twelve marked lines](FormOrbits.md) |

The underlying bound for explicit search and canonization is $2^{O(n)}q^{O(1)}$. Decision takes $2^{O(n)}\operatorname{poly}(\log q)$. These bounds and the decline estimates hold uniformly over all finite fields. For fixed $q$ they remain exponential in $n$. Thus [Li, Li, Qiao, Tao and Wang, Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14), read with the convention in §2.1, remains open. The papers also leave open a subexponential mean bound for a total algorithm.

The new form construction uses twelve independent lines in a cycle. Consecutive lines annihilate the form on contraction. For alternating forms some equations disappear automatically, and two families of additional triple conditions restore the dimension count. Conjugate cycles supply enough vectors for linear comparison. A block matrix built from four slices permits canonization even for alternating forms in odd dimension. In characteristics two and three the method verifies cubic equivalence on the original polynomials because polarization can lose information.

## Beyond equal dimensions

* **[Fixed graphs over extensions](OrbitFrontier.md)** gives deterministic decision and compressed transporter descriptions in $2^{O(c)}\operatorname{poly}(\log q)$, with explicit listing in $2^{O(c)}q^{O(1)}$, on a class of density tending to one uniformly over the field. It covers $a\le b\le c\le a+b-2$ as $a$ grows, $c=a+b-1$ as $2a-b$ grows, and additional families. In particular it covers all $n,n,c$ formats with $n\le c\le2n+2$.
* **[Wide matrix spaces](WidthFrontier.md)** uses contractions by small matrix spaces in place of individual rank-one pairs. For $n,n,c$ with $n,c\to\infty$ and $c=o(n^{3/2})$, the decline probability is $O(1/q)+q^{-\Omega(\min(n,c))}$. Explicit listing takes $2^{O(n+c)}q^{O(1+(c/n)^2)}$, which is $q^{o(\max(n,c))}$ when $q\to\infty$. The result includes uniform $c$-dimensional subspaces of square matrices under left-right equivalence.

## What would a fixed-field algorithm need to see?

[The previous reduction](../TensorOrbitsAndMinRank/SmallField.md) uses a weak test for a hidden low-rank linear combination of $m$ random square matrices. [Linear measurements and planted MinRank](MinRankFrontier.md) bounds the best possible distinguishing advantage if the test first takes a fixed linear sketch, allowing unlimited computation afterward. At fixed $q$ and the stated threshold, inverse-polynomial advantage requires retaining all but $O(n^2\log n)$ of the $mn^2$ dimensions. The paper also identifies two regimes with different optimal strategies and treats adaptive queries returning entire slices.

This limits attempts to compress the input before testing. It gives neither a fast test on the full input nor a time lower bound against such a test.
