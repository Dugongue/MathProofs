# Unambiguous comparison of all vertex-primitive graphs of prime-power order

**Status.** Informal proof for independent review. The arguments use the classification of finite simple groups. No formal verification or claim of priority is made.

Let $\mathcal A$ be the finite simple graphs on at least two vertices whose **full** automorphism group is primitive affine. Let $\mathcal P$ consist of all vertex-primitive simple graphs of prime-power order. Primitivity includes transitivity. In the affine case the group has a regular elementary abelian normal subgroup $V$ and is $V\rtimes K$ with $K$ irreducible on the prime-field space $V$. We impose **no restriction** on the number or dimensions of direct summands permuted by $K$.

**Theorem.** For either $\mathcal C=\mathcal A$ or $\mathcal C=\mathcal P$, all three ordinary languages
$$
 \mathcal C,\qquad
 \{(X,Y)\in\mathcal C^2:X\cong Y\},\qquad
 \{(X,Y)\in\mathcal C^2:X\not\cong Y\}
$$
belong to $\mathsf{UP}$. The full automorphism group and order have a polynomial-time unambiguous transducer with domain exactly $\mathcal C$. On $\mathcal C^2$ so does the entire isomorphism coset, including the empty answer. Consequently GI on the promised pairs is in $\mathsf{UP}\cap\mathsf{coUP}$.

Only the graphs are supplied. The complement of the recognition language is outside the assertion. Neither unrestricted GI nor general linear equivalence of Boolean tables is settled here.

## 1. Deterministic theorem used in the proof

[Completion](Completion.md) proves a stronger algorithmic statement when a subgroup is supplied. For an explicit Boolean function on $V=\mathbb F_p^d$ with **any given irreducible linear subgroup of its stabilizer**, the full linear stabilizer is recoverable deterministically in time polynomial in $n=p^d$ and the input length. For two such inputs the full linear comparison coset is computable in the same bound. The given subgroups need not be conjugate.

The key distinction is between a proposed group $J$ and an unknown larger stabilizer $K$. When $J<K$, it is enough to find a preserving map outside $J$. For this search take a group $X$ just above $J$ inside $K$ and work with a maximum system of **that** group. An orbit and its linear dependencies list all possible systems even when $J$ preserves many more than $X$. Maximality is used to control how a small local group can occur. The large local case includes simple actions arising only in the permutation action on summands.

## 2. Exact affine recognition

Use a fixed vertex order. Guess only the canonical subgroup tables of a primitive preserving group $H$ and a regular normal elementary abelian subgroup $V'$ in it. Use for each prefix stabilizer the lexicographically first permutation for every attainable next image and a blank for all other images. These entries generate by successive cancellation. Check the encoding by regenerating it using stabilizer chains and greedy orbit minimization. Check the group conditions, membership and graph preservation by polynomial-time permutation group algorithms as in [Large, Section 1](../GraphPrimePowerActions/Large.md). Use a unique encoding and padding. Fix an origin and basis deterministically. The point stabilizer $J$ of $H$ acts irreducibly on $V'$ by primitivity.

Write $G$ for the full group. It is primitive since it contains $H$. We must exclude non-affine $G$ even for a false proposal. Apply [Recognition, Section 2](../GraphPrimePowerActions/Recognition.md) using **every** system of $J$ from [SmallOrder, Theorem 1](SmallOrder.md), including length one. Test each transposition of the values in one coordinate uniformly over all other coordinates, and in coordinate size $27$ every permutation of those values. Reject on a graph automorphism outside $H$. The cited argument uses only completeness of the list of systems. In brief, for non-affine $G$ the [prime-power degree classification](https://arxiv.org/abs/2402.13672) gives a product whose coordinate partitions come from one of these direct sums of $V'$. The independent actions supply a tested map not normalizing the proposed translations. The degree-$27$ case uses the exceptional simple group of order divisible by five.

It follows that $G$ is affine. Its translations $V$ coincide with $V'$. Indeed the $p$-group $V'$ acts on $V$ by conjugation and has a nonidentity fixed point by orbit counting. Such a point is in $V'$ since a regular abelian subgroup is self-centralizing. Thus $V'\cap V$ is nontrivial and normal in $H$, hence transitive and of order at least $n$. Equality follows. In these coordinates let $f(v)$ be adjacency of zero to $v$. Adjacency of $x,y$ is $f(y-x)$. Thus the full point stabilizer is precisely the linear stabilizer of $f$. Apply Completion with the known $J$ and require equality with its output.

The full group and its translations pass, and the argument forces every successful pair of tables to be exactly those two. Malformed encodings are rejected. All enumerations after the tables are deterministic.

## 3. Comparison and the non-affine case

Recover both groups. A comparison transports the translations, which are the unique minimal normal subgroup of a primitive affine group by regularity and self-centralization. Adjust by a target translation to fix the specified origins. Conjugation on translations then makes the map linear. Apply Completion to the two difference tables after checking equal degree. One success and the source group give the entire comparison coset. Exhaustion certifies emptiness.

For $\mathcal P$ permit one other tag, the [non-affine product certificate](../GraphPrimePowerActions/NonAffine.md). That theorem gives exact recognition, full group recovery and deterministic comparison after recovery for all non-affine primitive groups in this degree range. The two domains are disjoint. Different tags preclude isomorphism. Guess the two membership words in input order and accept precisely on the required comparison outcome. Thus even on pairs outside the promise there is at most one accepting word, proving the three ordinary language assertions. $\square$

**Corollary with supplied subgroups.** If a primitive affine subgroup of each graph's automorphism group is supplied by generators, recognition of the full group type, recovery and comparison are deterministic polynomial time, even if the full groups are non-affine. To find the translations of the supplied group, use a composition series and take the normal closures of its terms, as in [Residuals](Residuals.md). The first nontrivial such closure is minimal normal in the nonabelian case and a normal prime-power group in the other case. In an affine primitive group every nontrivial normal subgroup contains the translations, since otherwise it centralizes them. Thus only the prime-power case can occur, at the degree prime $p$. A normal $p$-subgroup of the irreducible point stabilizer is trivial by its nonzero invariant fixed space. The normal closure therefore equals the translations.

Use the subgroup's direct sums to try the product partitions of the non-affine recognition theorem deterministically. If the full group is non-affine, the compatibility argument cited in Section 2 guarantees the classified product occurs. A passing product forces that case and recovers the full group. Otherwise use the affine argument above, omitting any requirement that the supplied subgroup equal the result. This gives the corollary.

## Guide to the proof

| File | Role |
| --- | --- |
| [Completion](Completion.md) | Assembly, correct treatment of proper proposals and deterministic search |
| [SmallOrder](SmallOrder.md) | Exhaustive system enumeration from vector orbits, and a separate rank-one argument |
| [Monomial](Monomial.md) | Position permutations by hypergraph comparison, and a short list of elements with a cyclic vector |
| [Quotients](Quotients.md) | Small primitive models with few positions, enlarged by a cyclic kernel |
| [Maps](Maps.md) and [Lifts](Lifts.md) | Finding all required conjugators, including the central twists |
| [FactorSets](FactorSets.md) | Simple normalized algebras in time polynomial in vector count and table group order |
| [Residuals](Residuals.md) | Detecting perfect residuals of hidden normal subgroups of small index |
| [Wide](Wide.md) | Large primitive local groups, comparison across coupled simple factors and the central projection case |

The proof uses earlier results on [primitive linear stabilizers](../GraphPrimePowerActions/README.md) and [classical commutator ranks](../GraphTranslationRecovery/Structure.md). It does not require a strengthened bound for general string isomorphism.
