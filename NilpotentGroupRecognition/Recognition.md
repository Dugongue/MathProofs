# Recognizing a nilpotent full group by excluding missing images

Let $X$ be a finite simple graph on a numbered vertex set. Colors are allowed. Put $K=\operatorname{Aut}(X)$, using color-preserving maps. The numbering is for computation only.

## A total language from any of the tests

Take a fixed deterministic polynomial-time procedure comparing two graphs with proposed subgroups of their automorphism groups. It can return **excluded** or **undecided**. Its sole soundness requirement is that on isomorphic inputs with both supplied groups exact it never returns excluded. A procedure deciding comparisons on a structural class can return undecided when its hypotheses are unavailable.

For a group $H\le K$ write $H_i$ for the pointwise stabilizer of the first $i$ vertices, including $H_0=H$. For every $i$, every $y>i$ outside the $H_{i-1}$-orbit of $i$, and every $z>i$, compare $X$ to itself with earlier vertices individually fixed and two more ordered pins

$$
                          (i,z)\longmapsto(y,i).
$$

Refine the old colors by the pin roles. Supply $(H_i)_z$ on the source and $(H_i)_y$ on the target.

**Theorem.** The following language belongs to UP. The full group $K$ is nilpotent and the procedure excludes every comparison on the list formed from $K$. Its unique certificate supplies the full group. There is no promise on rejected graphs.

Guess the canonical table of $H$, check that $H$ preserves the graph and is nilpotent, then require exclusion everywhere on its list. At equality, acceptance is precisely the stated condition. For a proper subgroup choose the **largest** $j$ with $H_j<K_j$. Then $H_{j+1}=K_{j+1}$. At $i=j+1$ orbit-stabilizer gives a missing image $y$ realized by some $g\in K_{i-1}$. It satisfies $y>i$. Set $z=g^{-1}(i)>i$. The listed comparison has witness $g$, and both supplied groups are exact by $H_i=K_i$. This comparison cannot be excluded. The argument works even if every earlier comparison was treated incorrectly on inexact data.

This applies the last-disagreement argument of the [earlier reduction](../IsomorphismWithFewWitnesses/Nilpotent.md) directly to deterministic exclusion. It removes the assumption of a nilpotent ambient group in a verifier using local action data. Different procedures may exclude different comparisons. Taking the disjunction of a fixed finite list of exclusion tests on each comparison preserves soundness and determinism.

## The table and its cost

For each $i$ and target vertex record a blank if that image of $i$ is impossible in $H_{i-1}$, and otherwise the lexicographically first permutation in $H_{i-1}$ giving that image. These representatives generate $H$ by successively cancelling images. Reconstruct the group from all entries, regenerate the table and demand equality in a fixed encoding. This removes the multiplicity of generating sets.

Given generators, orbits and stabilizers permit successive choice of least images in a coset. Use polynomial permutation group membership, order, stabilizer and generator reduction algorithms as in the [group table argument](../IsomorphismWithFewWitnesses/Reduction.md). Test nilpotence by checking normality of a Sylow subgroup at each prime dividing the order, using the [polynomial Sylow algorithm](https://doi.org/10.1016/0022-0000(85)90052-2). Only primes up to the degree occur. There are polynomially many comparisons and every choice inside the deterministic tests is fixed. Empty and singleton graphs can be decided directly.

## The basic forest test

Any isomorphism conjugates the two exact groups. For nilpotent groups build their [Frattini forests](../IsomorphismWithFewWitnesses/Nilpotent.md#unique-tables-from-local-normalizers). The roots are vertex orbits grouped by color and size. At a transitive node the children are orbits of $A_{p'}\Phi(A_p)$, where $A$ is the induced node action, $p$ is the least prime dividing the node size, and $A_p$ is the Sylow subgroup. The children form a torsor for an elementary abelian quotient. Recurse using the action of the child stabilizer. Every conjugating map matches profiles and has affine child maps. Split root buckets by profile. Incompatible profiles or counts exclude a comparison immediately.

Allow all permutations within matched buckets and all affine child maps independently. Compatible profiles give one coset using arbitrary coordinate identifications. Require the factorial of each bucket size and the product of the affine group orders along each path within a root to be at most $n^c$ for fixed $c$, with $n$ the graph size. If a budget fails return undecided. Otherwise intersect the coset with the adjacency and color tables by the ordered-pair tree procedure in the cited proof. For distinct graphs the coset representative specifies the target of a subtree. The kernels and child actions in the recursion are on the source. Each ordered pair tree has path product at most $n^{4c}$, so this is polynomial. Exclude exactly when the intersection is empty.

The [local group test](Local.md) and the [graded test](Graded.md) give other choices. The [Hall test](Hall.md) works directly on the original graph, without requiring its structural hypotheses after individualization. On any one of the total accepted languages, a polynomial-time predicate of the full table can be imposed with no additional ambiguity. On the promise of membership in that language, either answer to such a predicate has an unambiguous verifier.
