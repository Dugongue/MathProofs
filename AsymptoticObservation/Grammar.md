# Context-free input constraints reduce to ordinary Shannon capacity

Let $`G`$ be a finite nonempty simple graph. Allow any context-free language $`L`$ on its vertices, with ambiguity permitted. Define
```math
 C(G,L)=\limsup_{n\to\infty}
 \alpha\big(G^{\boxtimes n}[L\cap V(G)^n]\big)^{1/n},
```
using zero at empty lengths. We may also use a control alphabet with a letter-to-vertex map, by taking its language image. The ordinary capacity $`\Theta`$ uses all words. Throughout, an approximation oracle returns rational answers at any requested positive rational accuracy.

**Theorem.** Uniform approximation of $`C(G,L)`$ is equivalent to uniform approximation of ordinary Shannon capacity. Each requested accuracy needs only a finite, effectively specified list of ordinary graphs and accuracies, fixed before receiving any answers. This holds already for the path $`P_3`$ as the only input graph to the constrained problem. In the reduction from ordinary capacity the languages on that path can even be regular.

More precisely, for a fixed graph that is a disjoint union of cliques, $`C(G,L)`$ is uniformly computable from the grammar alone. Every other fixed graph gives the full equivalence. These are statements about uniform approximation. In particular, they do not convert one noncomputable grammar value into one noncomputable ordinary graph value.

## A product estimate

For a finite list $`H_1,\ldots,H_q`$ of nonempty graphs write $`H(u)`$ for the strong product with nonnegative integer multiplicities $`u_i`$, using one vertex for the empty product. Put $`F(u)=\log_2\Theta(H(u))`$. Taking subsequences of strong powers shows $`F(ku)=kF(u)`$ for positive integers $`k`$. For $`u\le v`$ coordinatewise,
```math
 0\le F(v)-F(u)\le\sum_i(v_i-u_i)\log_2|V(H_i)|.
```
For the lower bound fix the added letters. For the upper bound group a code by all the added letters in every block and take roots. Thus homogeneity defines $`F`$ on rational vectors and the bound, via coordinatewise minimum, gives an effective Lipschitz extension to the nonnegative orthant. No additivity on unlike factors is assumed.

Suppose the allowable multiplicities form an effectively semilinear set, a finite union of sets
```math
 a+\sum_{j=1}^h\mathbb N p_j.
```
Each factor has nonnegative integer length $`\ell_i`$, so the length of a product is $`\ell\cdot u`$. Suppose each linear component has only positive-length nonzero periods, discarding zero vectors. Then the limsup of
```math
 \frac{\log_2\alpha(H(u))}{\ell\cdot u}
```
as length tends to infinity is the largest, over components with periods, of
```math
 \max_{x\in\operatorname{conv}\{p_j/(\ell\cdot p_j)\}} F(x).
```
Indeed normalized multiplicities approach the respective convex hulls. Use $`\alpha\le\Theta`$ for the upper bound. For the reverse, each rational convex combination is $`p/(\ell\cdot p)`$ for an integral nonnegative combination $`p`$ of the periods after clearing denominators. Along $`a+mp`$ fix the letters in the base and use optimal codes for $`H(p)^{\boxtimes m}`$. Their normalized logarithms tend to $`F(p)/(\ell\cdot p)`$ by supermultiplicativity. Density proves the formula.

These maxima are uniformly approximable from ordinary capacity values. A finite rational mesh in the coefficient simplex and the Lipschitz bound control the error, and clearing denominators at each mesh point leaves one finite product query. The mesh and precisions may use integer upper bounds on the logarithms of the vertex counts. Logs of oracle values cause no problem since all queried capacities are at least one.

## Cutting a derivation into bounded parts

Use a binary grammar for the nonempty words, with productions to two nonterminals or to one terminal. This normal form follows by removing nullable and unit productions, assigning preterminals and binarizing. A derivation of length $`n`$ has $`2n-1`$ production nodes. Fix $`b\ge2`$.

Cut the tree from the bottom up. As soon as the attached remainder at a node reaches $`b`$ production nodes, detach it as a part. Each such part has at most $`2b-1`$ nodes since both child remainders had fewer than $`b`$. Keep any remaining root part. There are at most $`2n/b+1`$ parts. A severed child gives a hole labeled by its nonterminal. The sum of the numbers of holes is the number of parts minus one.

Refine any part with $`h\ge2`$ holes by considering the rooted paths from its root to its holes. At each fork with holes below both children, cut off both children that are still internal to the part, keeping the fork itself above these cuts. There are $`h-1`$ forks, by suppressing unary paths in this subtree. Each resulting part has at most two holes, since the first fork in the part terminates both paths. Thus there are at most $`6n/b+3`$ final parts, each with at most $`2b-1`$ nodes.

Record for each part only its root nonterminal, its ordered list of at most two hole nonterminals, and the lengths of the terminal strings before, between and after the holes. There are at most
```math
 J_b=3(|\mathcal N|+1)^3(2b+1)^3
```
records for nonterminal alphabet $`\mathcal N`$. Retain those realized by some partial derivation of between one and $`2b-1`$ nodes. For each retained record $`i`$ make a graph $`H_i`$ induced in the strong power of length $`\ell_i`$ by all concatenations of those terminal strings from such realizations. Here $`\ell_i`$ is the total recorded terminal length, possibly zero. The specified lengths recover the individual strings.

A tree of records must start with the start nonterminal and match each hole to a child root. Conversely every such tree is valid. It describes a language subset obtained by independent choices of realizations at its nodes. The lengths fix all final positions, so up to a coordinate permutation the induced graph on this subset is exactly $`H(u)`$, with $`u`$ the record counts. In particular one may combine arbitrary local choices. The record tree fixes the interfaces even for an ambiguous grammar.

The list of record trees read in preorder is context-free. Use a production outputting the record symbol and then the ordered hole nonterminals for each record. Thus the counts form an effectively semilinear set by [Parikh's theorem in constructive form](https://arxiv.org/abs/1006.3825). Every completed tree has at most $`2n-1`$ records because each uses at least one production. This rules out nonzero periods of zero length. Infinite languages have arbitrarily long record trees by the cutting argument. Finiteness can also be read off from these semilinear sets, giving value zero in the finite case.

## Bounding the loss and reversing the reduction

For an infinite language let $`A_b`$ be the real obtained by the product estimate on all the record trees. Every tree yields a subset of legal words, so $`A_b\le\log_2 C(G,L)`$. For the other direction cover the legal words at length $`n`$ by just the small trees from the cutting argument. An independent set has size at most the sum of its sizes inside these subsets. Preorder records determine the tree by their arities. Hence at most $`(J_b+1)^{\lfloor6n/b+3\rfloor+1}`$ subsets suffice. The largest individual normalized log size has limsup at most $`A_b`$. Consequently
```math
 A_b\le\log_2 C(G,L)\le A_b+\frac{6}{b}\log_2(J_b+1).
```
The error tends effectively to zero. Exponentiation on the bounded range gives the required base approximation.

If $`G`$ is a disjoint union of cliques, all induced block graphs and their products have the same property. Each ordinary capacity query is just a count of nonempty cliques in the partition. Otherwise a shortest path between nonadjacent vertices of a connected component gives an induced three-vertex path $`0,*,1`$. To encode a graph $`H`$, use one coordinate per unordered nonedge with an arbitrary orientation. Give its endpoints $`0,1`$ and all other vertices $`*`$. Add enough coordinates over $`\{0,*\}`$ to make the vertex words distinct, taking a positive total length $`l`$. This is an induced embedding of $`H`$ in $`G^{\boxtimes l}`$. The regular language of concatenations of these blocks has $`C(G,L)=\Theta(H)^{1/l}`$ by exact equality at every multiple of $`l`$. Raising to the known power gives the reverse reduction.

Thus a single context-free constraint still admits a reduction to the ordinary problem. In contrast, the intersection of two counter tests already realizes every lower semicomputable rate in the free-bit model of [two counters](Counters.md), with the control alphabet projected to path vertices after both tests.
