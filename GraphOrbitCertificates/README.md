# Graph isomorphism from orbit structure and subgroup certificates

These are informal mathematical proofs for review. They give polynomial ambiguity on a class defined by permutation rank, deterministic compression for a hidden alternating action, and further sufficient conditions for unambiguous comparison. **Unrestricted GI in FewP and unrestricted quasipolynomial ambiguity remain open in these arguments.** We make no priority claim.

## Two main results

**Linear rank.** Let $G$ be the automorphism group of an explicitly given graph on $n$ vertices. Fix $r$ and $\alpha>0$. Suppose $G$ has at most $r$ vertex orbits. In each such orbit $O$, fixing one vertex must leave at least $\alpha|O|$ orbits on $O$.

* There is a polynomial-time verifier for an automorphism subgroup of **constant index** with polynomially many successful tables. It has a successful table for the full group. This gives promise FewP for comparison with any target.
* The conclusion persists on adding arbitrary named colors or bounded-arity relations to the base, even if the resulting group has many more orbits.
* If the base group also has a bounded number of generators, we recover it unambiguously. With the hypotheses on both inputs we obtain promise UP intersect coUP and the exact comparison count. A weaker generator condition on projected actions suffices.

[Rank, Sections 1–3 and 5](Rank.md) give the proofs. The key step applies [Bergman and Lenstra](https://doi.org/10.1016/0021-8693%2889%2990275-5) inside a bounded number of parts. This gives bounded cells and small induced groups on the cells. The certificate checks every joint lift of the projected choices, so it works even when the choices on different parts depend on one another. The verifier receives none of the partitions. Section 6 gives a total FewP language by using a computable pair coloring to certify the rank bound and a checked subgroup to certify transitivity on each indicated vertex class.


**Hidden alternating action.** Suppose some subgroup of the automorphism group of a simple graph permutes $m$ cells of size $b$ and induces at least $A_m$, with $m>2b+2$ and $m\ge7$. There is an ordering in which all diagonal blocks of the adjacency matrix coincide and all off-diagonal blocks coincide. Conversely those two matrices exhibit such an action. When $b$ is at most a fixed power of $\log(n+2)$ there are deterministic polynomial-time algorithms for recognition, comparison and recovery of full automorphism groups on this class.

[Orbits, Section 1](Orbits.md) proves this using agreement on two outside cells and a majority test. The partition can be hidden and need not be invariant under the entire group. No vertex transitivity is required. Section 2 handles a different setting with large prime cell size and a full-group invariant partition.

## Other results

| Proof | What it supplies |
| --- | --- |
| [Successive projections](Batch.md) | A verifier correct on all pairs. The gcd of subgroup indices bounds its ambiguity, and applying the bound separately on successive projected actions can be sharper. Another test uses residual point orbits. |
| [Coset lists and counting](Batch.md) | A list with addresses of $O(\log(t+2)+\log D)$ bits meeting every coset of index at most $D$ in a given permutation group on $t$ points. One short accepting-path count recovers the exact count above a specified density threshold, returning zero below it. |
| [Sparse relations](Sparse.md) | A Cartesian power encodes dense tuple data using the degree of the individual sparse relations. It gives closure algorithms and a normalizer test on nilpotent actions. |
| [Tuple orbits](Orbits.md) | Two-sided and one-sided ambiguity estimates, computation of closures for certain actions with large alternating sections, and amplification of the gap in orbit counts by adding tuple positions. |
| [Central subgroups](Descent.md) | Unambiguous recovery on certain transitive nilpotent and solvable actions, including cases where only an additive estimate of a central rank is needed. Additional transport results apply to several large affine layers. |


## Dependencies and limits

The linear-rank FewP theorem and the two-block-matrix characterization above are independent of the recent research drafts. The chapters separate the following uses of external results.

* The group-table extension in Rank, Section 4 and the low-degree transport arguments in Descent, Sections 4–6 use different theorems of [Qiao and Zhang](https://arxiv.org/abs/2612.33273). In particular the tensor-module result concerns actions on specified subquotients. It does not solve unrestricted graph comparison.
* Orbits, Sections 3–5 specify where the [closure theorem of Ponomarenko and Vasil'ev](https://arxiv.org/abs/2612.38479) or [Kaled's orbit correspondence proposition](https://hexagonmath.org/pdf/2612.12758v1#page=1) is used. A decision-query decoder alone does not certify the unknown answers to its queries.
* The larger degree range in Sparse uses the stated result of Ye, Chu and Lin, [Graph Isomorphism at Bounded Maximum Degree is FPT](https://xuda-ye-math.github.io/Graph-Isomorphism/). The larger width ranges in Orbits, Section 6 use the respective running times stated by [Hajiaghayi and JafariRaviz](https://arxiv.org/abs/2612.39483) and by Ye in [A Faster Deterministic Algorithm for Graph Isomorphism](https://raw.githubusercontent.com/xuda-ye-math/Graph-Isomorphism-Fast/main/README.md).

For arbitrary inputs the implicit indices or tuple deficits may be too large, and the small-index list argument requires a known ambient action and a bound on the index. A polynomial-time verifier with few successful guesses and a deterministic quasipolynomial-time algorithm are different conclusions.

