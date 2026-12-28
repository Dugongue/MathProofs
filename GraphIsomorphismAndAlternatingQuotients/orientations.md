# Sharp constructions for alternating quotients

Let $m_r(n)$ denote the minimum number of points of a finite relational structure of arity at most $r$ whose full automorphism group admits a quotient $A_n$. The signature may include colors. Let $m_{\rm gr}(n)$ denote the analogous minimum for ordinary uncolored undirected simple graphs. Then, for fixed $r\ge2$,
$$
 m_r(n)=\Theta_r\!\left(\binom n{\lfloor n/r\rfloor}\right),
 \qquad
 m_{\rm gr}(n)=\Theta\!\left(\binom n{\lfloor n/2\rfloor}\right).
$$
The lower bounds follow from the [alternating quotient theorem](alternating.md). Use $d=\lfloor(n-5)/r\rfloor$. The binomial indices differ by a bounded amount at fixed $r$, and $2^{n-2}$ is harmless for sufficiently large $n$. We prove the upper bounds for sufficiently large $n$.

An orientation on a finite set means a formal sign on orderings, changing by the sign of a reordering. Equivalently take the two generators of its top exterior power over the integers. A bijection transports orientations naturally. Deleting a specified element induces an orientation on the remainder by moving that element to the last position with the appropriate sign and then deleting it. Concatenation on disjoint sets means exterior multiplication in the indicated order.

## 1. An uncolored graph with an alternating quotient

Put $a=\lfloor n/2\rfloor$, $b=n-a$. Use three colors of vertices, namely the original $n$ points $L$, all orientations of $a$-subsets in the first layer, and all orientations of $b$-subsets in the second. Even if $a=b$ the layers are distinct. Join each oriented vertex to the points of its support. Fix one orientation on $L$.

Within each layer, between subsets differing by one exchange, join two oriented vertices exactly when the bijection fixing the intersection and matching the two exceptional elements carries the first orientation to the second. There are no other within-layer edges. Between layers use two rules on disjoint types of pairs.

* If $a=b$, connect equal subsets with equal orientations. If $b=a+1$, connect a subset and a superset when deletion of the extra element gives the smaller orientation.
* Between complementary subsets connect the vertices exactly when their concatenation, first layer followed by second, gives the fixed orientation on $L$.

Every color-preserving automorphism acts on $L$ by some permutation $\sigma$. Incidence forces the underlying subset of each image. On each pair of orientations the map must be natural transport by $\sigma$ followed by a possible flip. The exchange rule forces equal flip bits on adjacent subsets, since the bijection used in that rule commutes with transport. The exchange graph of subsets of a fixed size is connected by successive replacements. There is thus one flip bit per layer, and the equality or deletion rule identifies the two bits. In the complement rule two flips cancel. Hence the complement rule holds exactly for even $\sigma$. Conversely each even permutation and either common flip gives an automorphism. The full group is $A_n\times C_2$, with the second factor acting only off $L$.

To remove colors attach to every vertex a single pendant path, of one, two or three new vertices according to color. All old vertices already have degree at least three and all new ones have degree at most two. Every color-preserving map extends uniquely, and the paths recover the colors. The number of vertices is at most $4(n+4\binom n a)$. This gives the upper bound for simple graphs and hence also for binary structures.

There is also a version using only $O(n\binom n a)$ edges. Drop the exchange edges and retain all incidences to points. If $b=a+1$, deletion edges between the layers already connect their underlying subsets, since two adjacent $a$-subsets in the exchange graph have a common $(a+1)$-superset. If $a=b$, add one layer on oriented $(a-1)$-subsets with incidence to points and deletion edges to the first layer. Two adjacent $a$-subsets now have a common $(a-1)$-subset. The equality edges still connect the two original layers. In either case every flip bit is forced to be the same by the connected incidence pattern, so the original complement test suffices. Each oriented vertex accounts for at most linearly many incidences and deletions downwards and at most constantly many equality and complement edges. Path lengths up to four remove the colors.

## 2. Higher arities

For fixed $r\ge3$ set $b=\lceil n/r\rceil$. Take the points and both orientations of every subset of sizes one through $b$, colored by size, with incidence to the original points and deletion relations between consecutive sizes. Color the two kinds of singleton orientations separately, using the positive and negative of the one-letter ordering. These relations force natural transport on each level by induction from singletons. Indeed a choice of orientation on a larger set is determined by its deletion at any one specified element. The smaller support specifies that element.

Take a relation on ordered $r$-tuples of oriented parts which partition $L$, with prescribed positive balanced sizes differing by at most one, requiring their concatenation to equal the fixed orientation on $L$. Exactly the even permutations remain. The full group here is $A_n$ itself. The size is bounded by
$$
 n+2\sum_{i=1}^b\binom ni=O_r\left(\binom n{\lfloor n/r\rfloor}\right)
$$
since the ratios on running downwards are bounded away from one for all sufficiently large $n$. This size counts points, regardless of the number of relation tuples.

**Arity at a polynomial point budget.** Let $k\ge1$ be a fixed integer. For every sufficiently large $n$ there is a structure of $O_k(n^k)$ points and arity $\lceil(n-1)/k\rceil$ with full automorphism group $A_n$. Use the same construction with all sizes through $k$, and take the final ordered relation on disjoint nonempty parts of prescribed sizes at most $k$ covering exactly $n-1$ points. Append the unique remaining letter positively when testing concatenation. The letter is determined by the parts and needs no extra argument. Conversely a family on $O(n^k)$ points with even just an alternating quotient must have arity $r>(n-5)/k$ for all sufficiently large $n$. Otherwise use $d=k$ in Theorem 1, whose size threshold is then $\binom n{k+1}$ for large $n$. Hence the leading coefficient of the required arity is exactly $1/k$.

This tradeoff counts only points. If the signature is finite and all relation tuples must be listed, the number of points plus the number of listed tuples is at least $\binom n{\lfloor n/2\rfloor}$ for $n\ge20$, regardless of arity. Add one vertex for each tuple, colored by relation name, with separate binary incidence relations for the argument positions. The original domain has its own color. An automorphism on that domain extends uniquely precisely when it preserves all relations, since a tuple is determined by its name and ordered entries. Apply Theorem 2 to this binary structure. One can even list the complement separately instead of any individual relation, since this leaves the automorphism group unchanged.

## 3. An exact sign test and its limit

Use the first construction on ordered point sets and additionally place any input graph on the original points. The old vertex degree condition still holds. Comparing the two resulting graphs tests existence of an even graph isomorphism, with exactly two extensions per even comparison. Reversing the chosen total orientation on one side tests odd comparison. The input graph occupies previously unused pairs.

More generally consider a graph with a distinguished invariant $n$-set and any number of auxiliary vertices whose induced permutations on the distinguished set are exactly $A_n$. Its full automorphism group maps onto $A_n$. Thus the lower bound shows that the order of growth of this direct parity construction is optimal even allowing arbitrary kernel actions. This is a vertex bound for fixed auxiliary graphs encoding the permissible permutations. It is compatible with the polynomial-time Turing reduction using ordinary graph isomorphism to individualize vertices, recover automorphism generators and test signs.
