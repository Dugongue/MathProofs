# A unique certificate using a tree of partial maps

The purpose of the tree here differs from that of [the overlap theorem](Join.md). Its leaves partition the source vertices. The target images of these parts are unknown.

Fix a deterministic polynomial-time choice of binary tree and a polynomial-time test on partial injections. Require invariance under target automorphisms, passage by every restriction of an isomorphism, heredity under restriction to child nodes, and exact isomorphism testing for full maps. For example, require preservation of colors and induced adjacency, together with a global fractional isomorphism realizing the prescribed entries. For a verified subgroup $U$ of the target automorphism group, store at a node one passing map per orbit under postcomposition by $U$.

## Theorem 3

With singleton leaves, a polynomial bound on both of the following quantities suffices for polynomial-time construction of the root list given $U$.

1. The number of stored representatives per node.
2. For every pair of child representatives $f,g$, the number of double cosets
$$
                |U_{\operatorname{im} f}\backslash U/U_{\operatorname{im} g}|,
$$
where both stabilizers are pointwise.

The second condition can be weakened to a bound on the number of surviving orbits of partial alignments at every intermediate prefix, as specified below. For fixed polynomial cutoffs, a canonical guess of the full target group gives total UP sublanguages for either answer. In particular the negative test applies to the large-prime translation problem.

### Proof

Fix the left map at $f$ using the target action. All right maps lie in $Ug$. The residual group is $L=U_{\operatorname{im} f}$. Its orbits on $Ug$ are the displayed double cosets, since two elements of $U$ give the same right map exactly when they differ on the right by a pointwise stabilizer of its image.

Write the images of $g$ in fixed source order. Build possible images of this tuple one entry at a time. At each step use one representative per orbit of the next point under the stabilizer in $L$ of the images already chosen. Require that the prescribed prefix extend to some member of $Ug$. This is a point-tuple transporter test inside $U$, performed by successive stabilizers. It is invariant under the residual group. Every passing prefix extends, so projection from complete orbits onto prefix orbits is surjective. Hence at most the double-coset count occurs at any depth. There are at most $n$ attempted children per representative for target order $n$.

At the end require disjoint images and the parent test. Each passing orbit has been represented once, because its restrictions determine the child orbits and the remaining equivalence after aligning $f$ is precisely the $L$-action. At singleton leaves direct enumeration suffices. This proves the two bounds. Alternatively prune at each prefix for disjointness and any residual-group-invariant conditions necessary for a passing parent. In this version bound the actual surviving prefix counts directly. The surjection argument is unnecessary for that version.

When the target group is not given, guess its unique stabilizer table as in [the local verifier](../PrimeShiftCertificates/Verifier.md). The table lists the lexicographically least group member for every possible image of the next vertex fixing all previous ones. Require that the permutations preserve the graph and that the canonical table recomputed from their generated group $U$ agrees exactly. Run the tree on the target against itself first. A completed root list has exactly $[\operatorname{Aut}B:U]$ entries by the free action on full permutations. Require one. This proves equality without assuming completeness during the search. Then perform the desired comparison. Reject on any budget overrun. All details after the table guess are deterministic, so at most one witness succeeds, also off the domain. The domain for either decision together consists of instances completing both searches with the true target group.

For a chain that adds one singleton at each step, the double-coset count is at most $n$. For a rigid target it is one on every tree. Neither observation bounds the number of surviving representatives on general inputs. In particular a proof of closure needs more than low alignment cost alone.
