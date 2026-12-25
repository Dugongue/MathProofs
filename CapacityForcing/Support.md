# Block couplings and the graph with no finite hidden maximizer

## Block bounds

Call letters confusable if equal or adjacent. For a graph $`F`$ and a law on length-$`n`$ words let $`d_n`$ be the minimum mutual information of two copies confusable coordinatewise. For a stationary process let $`D_F`$ be the corresponding minimum mutual information rate over stationary couplings. Then

```math
d_n\le\log\alpha(F^n),\qquad D_F=\lim_{n\to\infty}d_n/n\le\log\Theta(F).
```

The [finite matrix proof](Matching.md) applies to the graph $`F^n`$. For the limit, a stationary coupling restricted to blocks bounds the limsup from above by its information rate. Along a subsequence giving the liminf, concatenate independent optimal block pairs and stationarize by a uniform phase. Fixed marginal windows converge to the prescribed law since they rarely cross boundaries. Joint entropy rate before taking a weak limit equals paired block entropy divided by length, as the phase contributes at most $`\log n`$ bits in total. Joint entropy rate can only increase at a weak limit by upper semicontinuity. Since normalized marginal block entropies converge to marginal entropy rate, the limit coupling has information rate at most the liminf. This proves the assertion including existence.

## The complementary pair

Use the 63-vertex graphs $`P,Q`$ defined by the binary alternating form $`b`$ in [the disclosure example](Laws.md). That proof gives fitting matrices of rank at most seven over the binary and real fields respectively and a diagonal 63-code on their product. Both graphs have a clique and a code of size seven. Use the six basis vectors together with their sum for pairwise $`b=1`$, and the seven nonzero vectors in the span of the sums of three disjoint basis pairs for pairwise $`b=0`$.

Both graphs are vertex-transitive. The form is nondegenerate since its matrix is the identity plus the all-ones matrix in even dimension, whose square as a sum is the identity. If $`b(x,y)=1`$, the form-preserving map $`u\mapsto u+b(u,x+y)(x+y)`$ takes $`x`$ to $`y`$. For distinct nonzero orthogonal $`x,y`$, nondegeneracy gives a vector pairing to one with both, so two such maps suffice.

In a product with $`a`$ copies of $`P`$ and $`b'`$ of $`Q`$, the independence number is exactly

```math
63^{\min(a,b')}7^{|a-b'|}.
```

For the lower bound use the diagonal codes and single codes. For the upper bound restrict one minority factor to a uniformly translated seven-clique, retaining in expectation one ninth of the code. Within that restriction the factor may be deleted injectively as it never distinguishes. Iterate and use the fitting rank bound on the remaining pure power. This gives $`9^{\min(a,b')}7^{\max(a,b')}`$ as required.

Take $`F=P\sqcup Q`$, tagging the components by signs. Put $`A=\tfrac12\log 63`$, $`t=A-\log 7>0`$. For sign sum $`S_n`$ the log code bound within the sign word is $`nA-t|S_n|`$. Summing over signs gives $`\Theta(F)=2\sqrt{63}`$ by the balanced words at even lengths and the upper bound $`2^n2^{nA}`$. There is strict loss at every positive length. All these conclusions for $`r`$ disjoint copies of $`F`$ acquire the additional factor $`r^n`$ in code sizes.

For a stationary law on the copies, share the sign word in a block coupling and optimize inside it. The block bounds give

```math
D\le h(\text{signs})+\log r+A.
```

Thus at equality the signs must be independent fair bits. To attain equality take these signs and independent uniform copy indices. Pair pluses with minuses by matching each plus to its first subsequent return to the walk level just before that plus. The symmetric walk returns almost surely in both directions, so this is a stationary perfect pairing. Equivalently each minus traces back to the last visit to the level it lands on before the excursion. Assign the same independent uniform vector label to both ends of each pair. Two confusable copies agree on signs and copy indices, hence on the pairing. They must agree on every label by the diagonal code. Thus their information rate is the process entropy rate, at least $`1+\log r+A`$ by reading all signs, indices and plus labels. This proves attainment.

## Hidden states

Suppose an optimal process is presented by a stationary Markov chain on $`m`$ hidden states with outputs conditionally independent given the chain, depending on the current state or transition. On a long block of $`k n`$ letters share the hidden states at the $`k+1`$ cuts spaced $`n`$ apart and all signs. This costs at most $`(k+1)\log m+kn`$ bits. Conditional on these data, blocks are independent bridges, so couple each bridge using the finite bound inside its sign word. Forgetting the shared data can only reduce mutual information. Divide by $`k`$, send $`k`$ to infinity, and obtain

```math
nD\le \log m+n+n(\log r+A)-t\,\mathbb E|S_n|.
```

For independent fair signs $`\mathbb E|S_n|`$ is unbounded by the central limit theorem. This contradicts optimality.

In [the joined graph](Reoptimization.md) the proof by varying projections excludes output letters at every stationary optimum. The remaining input graph is four copies of $`F`$. Hence the obstruction applies there as well.
