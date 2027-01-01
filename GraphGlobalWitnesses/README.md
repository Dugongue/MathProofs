# Global witness counts for graph isomorphism

How many different comparisons can pass one polynomial-time check? The point of working globally is that the same symmetry may act on many different blocks and the same comparison may be needed at many different nodes. The results below count accepting words of ordinary nondeterministic polynomial-time machines. They are informal mathematical proofs.

## All-input result

Let $X,Y$ be explicitly given finite simple graphs, optionally with named vertex colors. Handle malformed inputs, unequal orders and order zero directly, with one word for the empty positive pair. Write $n$ for the common positive order. All algorithms, constants and choices of ordering are fixed in advance. All logarithms for complexity estimates are binary. Quasipolynomial ambiguity means at most $2^{(\log(n+2))^{O(1)}}$ accepting words.

**Theorem.** For every fixed positive integer $a$ and every positive polynomial-time integer cutoff $D=D(n)$ bounded by a polynomial, the uniform verifier below decides unrestricted GI. On negative inputs it has **zero** accepting words. On every positive input it has at least one and at most
$$
 \min\left\{
 [G:K],\quad \operatorname{lcm}_g m_g,\quad
 \mathbb E_g\left[m_g\left(1+\frac{m_g-1}{D+1}\right)\right]
 \right\},\qquad
 [G:K]\le 2^{O_a(1+n\,2^{-a(\log(n+1))^{1/3}})}.
$$
Here $G=\operatorname{Aut}X$, $K$ fixes the [short pin list](../GraphPinsAndAmbiguity/History.md) pointwise, $g$ ranges uniformly over all actual isomorphisms, and $m_g=[G:H_g]$ for the subgroup constructed from $g$. Neither the full group nor any of these indices is needed to run the verifier. For each $M\le D$ at most $\lfloor M\rfloor$ words with $m_g\le M$ pass, for $M\ge1$.

One fully specified choice is as follows.

1. Compute the short pin subgroups on both sides. Guess the source pin images once and take the least extension, rejecting if none exists. Use input orders for minimization throughout.
2. If the source or its complement is disconnected, use [Trees](Trees.md) with identical terminal encodings and the restrictions of both pin subgroups as initial maps. Include its star tests.
3. Otherwise use [Orbits](Orbits.md) with $W=2^{\lfloor\sqrt[3]{\lfloor\log(n+1)\rfloor}\rfloor}$. If some source $K$-orbit is too large, use the join of the two pin subgroups after transport. In the recursive case use the source $K$-orbits in each current set and the nonempty intersections of target pin orbits with the current target set.
4. In the selected case run the leastness and traversal tests of [Counting](Counting.md).

**Proof.** The case is fixed before the comparison. Both constructions compute $H_g\ge K$ in polynomial time and prove $h\in gH_g\Rightarrow H_h\le H_g$ for all comparisons. In step 3 each source set reached is a union of $K$-orbits, and when its size exceeds $W$ it has at least two such parts. The star tests can reject only on evidence of strict descent. Apply (2), (3) and (4) of Counting. This also proves the theorem for the short versions of Trees and Orbits used individually. $\square$

## When the bounds become small

* [Counting](Counting.md) proves that a quasipolynomial second moment of the global index suffices for quasipolynomial ambiguity, and a polynomial second moment suffices for polynomial ambiguity. If all indices are at most $D$, there is exactly one word per minimal comparison coset.
* [Orbits](Orbits.md) allows arbitrary deterministic subdivisions on paired sets and imposes the full system of cross-rectangle constraints. For partitions induced by a comparison coset, a dimension excess $d_*$ gives at most $B_{1+2d_*}$ possibilities, where $B_j$ is a Bell number.
* [Trees](Trees.md) counts a partition and a single family of transports per component of that partition, with no factor for cycle edges or repeated subtree matchings. Its bound (8) can be one even when independent matching choices give exponentially many words.
* [Motion](Motion.md) uses distances and spherical bounds on the joint action. Assume distance zero occurs exactly on $H_f$, as it does with positive weights. A constant number of attained nonzero distances suffices for polynomial ambiguity. A polylogarithmic number suffices for quasipolynomial ambiguity.
* [Adaptive](Adaptive.md) gives a second verifier when the subgroup choices lack the containment property. A quasipolynomial index still gives quasipolynomial ambiguity. Even a polynomial index alone can leave superpolynomially many words for this selection rule.

## Ordinary languages and scope

The structural bounds above are sufficient conditions on positive inputs. On promises satisfying them the corresponding ambiguity bounds hold, with no false positives on arbitrary negative inputs. Recognizing the promises is a separate question.

[Recognition](Recognition.md) proves **ordinary FewP** for GI restricted to two members of a polynomial-time recognizable invariant graph class. Its rank test uses a linear relaxation on a single graph. The number of words on positives is exactly the index of the subgroup preserving the unnamed cells individually. The language rejects pairs outside the class. Trees and Motion give additional total languages using deterministic tests of individual words.

The unrestricted upper estimate can exceed quasipolynomial. These arguments establish neither unrestricted quasipolynomial ambiguity nor unrestricted GI in FewP. They give no verifier for nonisomorphism. [Arvind and Kurur](https://www.sciencedirect.com/science/article/pii/S089054010600023X) use signed counting in SPP. Such cancellation does not bound the number of accepting words here. The recent deterministic running-time results stated by [Chen and Li](https://arxiv.org/abs/2612.35979) and [Hajiaghayi and JafariRaviz](https://arxiv.org/abs/2612.39483) address a different resource. The proofs above use polynomial-time subroutines on explicitly bounded domains.
