# Graph isomorphism and alternating quotients

## How many vertices does an alternating quotient require?

**Proposed solution of [Babai's Conjecture 16.2](https://arxiv.org/pdf/2110.08492#page=33).** Let $m(n)$ be the minimum order of a finite simple graph $X$ for which there is a surjective homomorphism $\operatorname{Aut}(X)\to A_n$. For $n\ge20$ the bounds proved here give
$$
 \binom n{\lfloor n/2\rfloor}
 \ \le\ m(n)\ \le\
 4\left(n+4\binom n{\lfloor n/2\rfloor}\right).
$$
Thus $m(n)=\Theta(2^n/\sqrt n)$. The lower bound allows an arbitrary kernel, even in a nonsplit extension. A kernel of order two suffices for the upper bound. For comparison, when the full automorphism group is $A_n$ itself, [Liebeck's bound](https://doi.org/10.1112/plms/s3-47.2.337) is $2^n-n-2$ for $n\ge13$, as recorded by Babai. A subgroup condition alone permits the empty graph on $n$ vertices.

The proof uses the fact that a graph automorphism group contains every permutation agreeing on each ordered pair with some group element, possibly a different one for each pair. Below the threshold we construct such a permutation that acts like an odd permutation on the kernel orbits. The obstacle is that even permutations chosen separately on small label sets can disagree on the internal maps of the orbits. We prove that these disagreements can be corrected simultaneously.

### Proof guide

1. [Local consistency of cosets](local.md) proves a local-to-global theorem for possibly nonabelian groups. Only the homogeneous constraints need symmetry. The last example shows why the lifts must fix the values over fixed supports.
2. [Alternating quotients](alternating.md) derives the symmetry from small-index subgroups, [Babai's Unaffected Stabilizer Theorem](https://arxiv.org/pdf/1512.03547#page=62) and a simultaneous lifting argument. Theorem 1 treats arbitrary bounded arity. Theorem 2 handles the two-equal-block exception and gives the stated graph bound.
3. [Oriented subsets](orientations.md) gives the matching constructions. At fixed arity $r\ge2$ the minimum number of points is $\Theta_r(\binom n{\lfloor n/r\rfloor})$. For a budget of $O(n^k)$ points with fixed positive integer $k$, the required arity is $n/k+O(1)$. Counting listed tuples in the budget restores the exponential lower bound at every arity.
4. [Preserving comparisons](transfers.md) distinguishes the size needed to encode all even isomorphisms from the cost of deciding whether one exists. It also gives a lower bound on finite group order when an alternating group occurs as a section of the automorphism group.

The graph theorem concerns full automorphism groups. It does not imply a polynomial-time algorithm for general graph isomorphism, exclude a polynomial many-one decision reduction for even graph isomorphism, or separate special-linear and general-linear tensor isomorphism.

## Three other connections

| Question | Result | Scope |
|---|---|---|
| Can graphs with an unknown dense perturbation be canonized? | [Hidden flips and exceptional vertices](canonical.md) gives deterministic time $2^{O_d(t(k+1))}N^{O_d(1)}$ for a canonical labeling, a witness and automorphism generators. | After deleting at most $k$ vertices from an $N$-vertex graph, complementing selected pairs of $t$ parts leaves maximum degree at most fixed $d$. Both the parts and the deleted vertices may be unknown. |
| Can a smooth variety record the sign of a graph comparison? | [Smooth hypersurfaces](geometry.md) realizes graph comparisons as isomorphisms and, in two degree regimes, all birational comparisons. | Over every field. With trivial canonical bundle a chosen top form transforms by the vertex sign, which distinguishes the two signs outside characteristic two. |
| How much structure can remain invisible to the spectrum? | [Semisymmetric graphs](cospectral.md) encodes prime-field tensor isomorphism even on cospectral regular bipartite graphs of diameter four, with a group of class at most two acting regularly on edges. | The input is a bilinear equation. The expanded graph can be exponentially large. The note recovers arbitrary graph comparisons in that family and gives their multiplicities. |

The last note's $\mathrm{SPP}$ consequence invokes the earlier proposed theorem *Exact signed counts for tensor isomorphism over finite fields*. The upper bound for solvable group order in the comparison note uses *Linear log order, exact outer comparisons and table groups*. The alternating quotient proof and both of its constructions are independent of these two results.

These are research proofs for independent review. The stated asymptotic orders leave the exact minimum graph size open. No priority claim is made.
