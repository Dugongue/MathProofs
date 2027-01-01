# Fixed-arity relations and permutation group closure

**Theorem.** Fix $k\ge2$. Let $f\colon\Omega^k\to C$ be an explicit table of named colors, with $n=|\Omega|\ge2$. An automorphism acts by the same permutation in all slots. Given generators of any primitive $H\le G=\operatorname{Aut}(f)$, one can determine $G$ in deterministic polynomial time. For two such inputs one can compute the full isomorphism coset in polynomial time. With just the tables supplied, the three ordinary languages and the promise conclusion of [Theorem 1](README.md) hold with this type of table in place of a graph.

**Corollary.** For each fixed $k\ge2$, generators for the $k$-closure of a primitive permutation group can be computed in deterministic polynomial time. Indeed color every ordered $k$-tuple by its orbit, using orbit traversal. The group itself supplies the primitive subgroup. The color-preserving group is exactly the largest group with the same tuple orbits, because it contains the input group and preserves each orbit setwise. More generally any prescribed fusion of these colors admits the same full automorphism computation.

For related results see [Skresanov on rank three and two-closure](https://arxiv.org/abs/2202.03746) and [Ponomarenko and Vasil'ev on fixed $k\ge4$ with excluded alternating sections](https://arxiv.org/abs/2612.38479). Here there is no restriction on rank or alternating sections. The hypothesis throughout the corollary is primitivity of the given permutation group.

## 1. Tests independent of the arity

As in the overview, seek one preserving permutation outside $H$, iterate, then compare using the full groups. All trials check actual table preservation. Treat bounded $n$ directly. Test whether $G$ contains the natural alternating group by testing generators. If so, one odd permutation decides between alternating and symmetric, and comparison between two such full groups needs only the two parities. If just one full group contains the alternating group there is no comparison. Hence assume $G$ misses the natural alternating group.

The proofs for non-affine groups use ordered pairs in three places.

* In [Products](Products.md) encode a $k$-tuple as a word with one letter in $\Delta^k$ per position. In [Diagonal](Diagonal.md) use a table on $D^{k-1}$, giving the value $f(o,a_2o,\ldots,a_ko)$ together with the bits for $a_i o=o$. The bits recover the origin stabilizer, and translation of an arbitrary tuple by its first representative's inverse proves the table criterion. The position alphabets are now $\Delta^k$ and $T^{k-1}$ respectively. Their full word counts are at most $n^k$ and $n^{2(k-1)}$. The named-color procedure in the overview applies unchanged.
* In the grouping case of Products test **three-cycles** on two supplied alphabets jointly. Acting uniformly across remaining letters of the grouped alphabet gives an even permutation there, hence a member of its independent alternating group. Cycling $(1,1),(2,2),(2,3)$ while fixing $(1,3)$ changes the number of differing supplied positions for a suitable pair. The split test already uses independent simple group elements and needs no change.
* For a product overgroup in Diagonal use three-cycles on the recovered true coordinate. If all belonged to $H$, intersecting its socle with that independent alternating group gives a nontrivial normal subgroup of the alternating group, containing the indicated product of simple factors. Simplicity gives the same size contradiction. Here the product of factors lies in the alternating group by perfectness.

This proves the extension at degrees other than prime powers. The recognition and unambiguity argument uses exactly the canonical group encoding of the overview.

## 2. Prime-power degree, non-affine supplied group

Only affine, AS and PA types are possible at a prime power by the degree formulas for the other types in [Diagonal](Diagonal.md). If both groups are non-affine, the proof in Products applies with Section 1 above. In detail, [Aschbacher, Lemma 4.3 and Section 5](https://doi.org/10.1017/S1446788708000785) still put the supplied socle inside the larger socle when the larger group is PA, including the octal case. The incidence argument and grouping test require no arithmetic condition. For an AS larger group use Proposition 1 as before.

If the supplied group is non-affine and the larger group affine, [Aschbacher, Proposition 3](https://doi.org/10.1017/S1446788708000785) forces degree $8^r$ with $r$ supplied alphabets of size eight. The translations of the larger group split as a direct sum of independent translation groups on these very alphabets, by the equality of product structures in that proposition. Test all $8!$ permutations individually on each such alphabet. If all the independent translations were in $H$, their product would be a nontrivial abelian normal subgroup of $H$, a contradiction. Thus some trial is a strict enlargement.

## 3. Affine supplied group

Use the regular elementary abelian socle $V$ of $H$ to put the points in vector coordinates over $\mathbb F_p$, picking an origin and basis deterministically. The point stabilizer $J$ acts linearly and irreducibly. The elementary abelian group and the action table are available by listing the $n$ translations and expressing them in a basis.

### The larger group is affine

By Proposition 3 its translations are exactly $V$. The full linear part is the stabilizer of
$$
          (v_2,\ldots,v_k)\longmapsto f(0,v_2,\ldots,v_k)
$$
under simultaneous linear substitution, since subtracting the first argument leaves the table unchanged. Between two affine full groups a comparison transports the characteristic translations and after adjusting the origin is linear. Apply the [linear completion and comparison theorem](../GraphAffineSummands/Completion.md) with the following precise change to its table interface.

All the subgroup arguments and system lists there refer to the linear group on $V$ itself. The unknown larger stabilizer is still an irreducible overgroup of $J$ on this space. The proof uses the objective table to test individual maps and to filter position permutations after applying chosen local maps. For these filters in [Monomial](../GraphAffineSummands/Monomial.md), [SmallOrder](../GraphAffineSummands/SmallOrder.md) and [Wide](../GraphAffineSummands/Wide.md), put the $k-1$ values into a single letter at each position. Use the same map on all slots. In the deleted permutation module construction use all lifts in each slot, mark invalid words by a separate color and give each bit its slot index as an additional color. Keep a single set of letter vertices there, so the same letter permutation acts across slots and copies. The position and strip constraints are unchanged. The total bit count is still $O_k(\log n)$ including fixed output vertices after joint recoding. Thus the same hypergraph tests remain polynomial. Membership of a whole coset is still tested by the representative and its products with the right generators. This proves the required extension of that theorem. Even if the larger group is non-affine, every linear enlargement found in this way is valid.

### The larger group is non-affine

By [Aschbacher, Proposition 4](https://doi.org/10.1017/S1446788708000785), the true PA product is the product of a $J$-invariant direct sum of $V$, or $G$ is AS and the degree is prime. Try all these sums, including length one, by [SmallOrder, Theorem 1](../GraphAffineSummands/SmallOrder.md). Here only irreducibility of $J$ is needed. In detail the orbit of a line in one summand spans $V$. The connected components of the vector matroid of that orbit give a finest direct sum, found by linking basis members in the support of each orbit vector. Group its components by invariant partitions as in the cited proof. Every desired sum occurs from some line.

On the correct system the local action of $H$ is primitive affine: the translations act independently and any proper nonzero invariant subspace for a summand stabilizer would transport to a proper nonzero $J$-invariant direct sum. The local group of $G$ is primitive AS with simple socle acting independently. If it contains the natural alternating group, try its three-cycles independently. The local degree $m$ is at least five. Otherwise [Aschbacher, Proposition 1](https://doi.org/10.1017/S1446788708000785) forces $m=p$ prime.

Here is a polynomial list of embedded local simple groups for this last case. The simple socle is transitive of prime degree, hence primitive. Its Sylow $p$-group has order $p$, and is unique up to conjugacy. **The specific cyclic translation group of order $p$ in the supplied local action lies in that socle**: the socle is transitive and normal and $p!$ contains only one factor $p$, so the local quotient has order prime to $p$. By the [prime-power index classification, Jones and Sezer, Theorem 1.1 and Section 6](https://arxiv.org/abs/2402.13672), apart from bounded cases and the natural alternating group, the simple actions at prime degree are projective points or dual points with
$$
                        p=(q^h-1)/(q-1).
$$
Try the parameters and the natural models, handling bounded degrees by enumeration. Here $q^h\le p^2$. Multiplication by a generator of $\mathbb F_{q^h}^{\times}$ gives a projective $p$-cycle in the model. It lies in the simple group since the projective linear quotient by that group has order at most $q-1<p$. Try all $p(p-1)$ identifications carrying its cyclic group onto the known translation group. These cover the actual simple group since one can adjust any correct identification by inner conjugacy of Sylow groups. Test each model's generators independently on that coordinate.

The successful independent simple group in either case cannot be contained in $H$. Indeed each of its elements would preserve all supplied positions and induce an element of the local affine group. In the prime case that affine group is solvable. In the natural alternating case the affine group on $m=p^a\ge5$ letters cannot contain $\operatorname{Alt}(m)$. For $a=1$ this follows by solvability. For $a\ge2$ all affine maps preserve affine dependence, while three distinct collinear points can be taken to a noncollinear triple by an even permutation if $p$ is odd. For $p=2$ use four points of a plane and four affinely independent points, possible since $a\ge3$. Parity may be adjusted on unused points. Thus at least one tested generator lies outside $H$.

These alternatives are used only in the proof of coverage. Run the tests without guessing the larger type. Once both full groups are known, the same-type comparisons above apply and different types cannot match. This proves the theorem. $\square$
