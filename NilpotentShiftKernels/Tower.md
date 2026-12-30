# Marking a Sylow normalizer by a partition of ordered pairs

Let $G$ be the exact automorphism group of a structure on $n$ vertices. Let $P$ be a Sylow $q$-subgroup of $G$. Add the equivalence relation on ordered pairs whose classes are the orbits of $P$ on those pairs. The classes are **unnamed**. Loops are included.

**Lemma.** The new automorphism group is exactly $N_G(P)$.

Indeed a normalizer preserves this partition. Let $P^{(2)}$ consist of the permutations fixing every individual class setwise. This is a $q$-group. To prove this, place $P$ in a Sylow $q$-subgroup $R$ of the symmetric group. Then $P^{(2)}\le R^{(2)}$, since every $R$-orbit is a union of $P$-orbits. We give the details that $R^{(2)}=R$.

Write $n=\sum a_i q^i$ in base $q$. On $a_i$ separate blocks of size $q^i$ use the rooted tree of depth $i$ with children labeled by $\mathbb F_q$. Allow independent translations of child labels at each internal node. Take the product over blocks. The exponent of $q$ in its order is $\sum_i a_i(q^i-1)/(q-1)=\nu_q(n!)$, so this model suffices by Sylow conjugacy. Fixing individual pair orbits preserves each block by the diagonal orbits. Within a block it preserves common prefix length and the oriented difference of the first unequal digits. Thus it preserves the tree and induces a translation at each node, proving the equality.

Now $G\cap P^{(2)}=P$ by maximality. The stabilizer in $G$ of the unnamed partition normalizes its kernel on classes, exactly this intersection. This proves the lemma.

## Iteration and comparison

Given two structures and generators of both exact groups, use the same fixed order of the primes at most $n$. At each prime choose Sylow subgroups independently in the current groups, mark the two partitions with matching relation names and replace each group by the corresponding normalizer. Use [Kantor on Sylow subgroups](https://doi.org/10.1016/0022-0000(85)90052-2) and [the polynomial normalizer algorithm](https://darkwing.uoregon.edu/~kantor/PAPERS/SylowNormalizer.pdf). The ambient vertex set stays unchanged.

Every current isomorphism conjugates one current full group onto the other. By Sylow conjugacy it can be postcomposed with a target automorphism taking the transported Sylow subgroup to the chosen one. This preserves all earlier relations. Conversely every new isomorphism is an old one. Existence is preserved at each step even though individual maps can be lost.

A single pass suffices. The chosen Sylow subgroup is normal and Sylow in its normalizer. Having a normal Sylow subgroup for a given prime persists in every subgroup by intersection. Thus the final groups have normal Sylow subgroups at all primes and are nilpotent.

## One graph encoding at the end

Keep the original colored graph. For each stage introduce one node per class and one per ordered pair including loops. Join each pair node to its class and to the two original endpoints via separate first and second incidence nodes. Give each new role and stage its own color. All new nodes have uniquely determined images under an allowed vertex map. In particular every nonempty class is specified by its incident pair nodes. Conversely any colored isomorphism respects the partitions. A generator extends by the same rule.

The size is polynomial since there are at most $n$ stages with $O(n^2)$ nodes each. The output groups are supplied exactly and remain nilpotent. For plain graphs one may encode positive integer colors $c$ by attaching three paths of distinct lengths $1,2,3+c$ privately to each vertex. Original vertices have degree at least three, and extensions are unique. Renumber the palette jointly to keep size polynomial.
