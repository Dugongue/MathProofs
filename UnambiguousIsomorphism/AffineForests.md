# Unambiguous comparison from affine actions in Frattini forests

We extend the [normal subgroup test for permutation actions](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Trees.md). The cost below is sensitive to the individual branching dimensions, the excess prime power outside the normal core and the number of *different actions* on the orbits. In particular the number of orbits, the prime, and the maximum number of children can all grow. These are sufficient conditions on positive instances. We do not establish unrestricted graph isomorphism in UP.

## Statement

Use finite relational structures of fixed maximum arity on $n$ points, with explicit colors. Choose a prime $p\le n$ by any fixed polynomial-time rule, or use a fixed prime. Write $H$ for the source automorphism group and $Q=O_p(H)$ for its largest normal $p$-subgroup. Throughout, an orbit type of a group $P$ means an isomorphism class of transitive **$P$-sets** with the acting group kept fixed. Thus orbits of equal sizes need not have the same type.

On a $P$-orbit for a $p$-group $P$, form the following tree. At each nonsingleton block $B$ use as children the orbits of $\Phi(P_B)=P_B^p[P_B,P_B]$, with $P_B$ the setwise stabilizer. On the children retain the elementary abelian regular group induced by $P_B$. Indeed $P_B$ is transitive on $B$, a point stabilizer lies in a maximal subgroup of index $p$, and the quotient action is transitive abelian and faithful after passing to its image. Transitivity on a child follows already from the definition of the children. The translation group gives the children an affine space structure, with no distinguished origin. Each depth is transitive under the root action. Write $d_1,\ldots,d_h$ for the positive dimensions along a path, so the orbit size is $p^{\sum_i d_i}$.

Choose a fixed constant $C$ and a nonnegative integer $a$ computable from the source in polynomial time. It suffices to take $a=n$ when no extra information is available. Put

$$
 w_a(d)=d^2+d\min\{a,d(d-1)/2\},\qquad
 W_a(P)=\sum_{\text{one orbit per }P\text{-type}}\ \sum_i w_a(d_i).
$$

**Theorem.** Assume on every positive instance that

1. The vertex color classes are exactly the orbits of $Q$.
2. $v_p(|H/Q|)\le a$.
3. For a Sylow $p$-subgroup $S$ of $H$, let $W_a(Q;S)$ use the dimensions of the $Q$-trees but sum over one orbit per **$S$-type**. Require $p^{W_a(Q;S)}\le (n+2)^C$.

The orbits of $S$ are the same as those of $Q$ by the color condition. An $S$-equivariant bijection is $Q$-equivariant, and conjugacy of the Sylow subgroups makes the bound independent of the choice. For $Q\le K\le S$, each $K$-type is a union of $S$-types. Hence $W_a(Q;K)\le W_a(Q;S)$. No Sylow subgroup is given to the verifier.

Then isomorphism has a polynomial verifier with exactly one accepting word on positives and none on negatives. More precisely, every negative is rejected even without these assumptions. When the source satisfies the three conditions, its full group has a unique certificate independently of the target. With the corresponding two-sided assumptions, nonisomorphism also has an unambiguous verifier.

The first condition can be used with any polynomial-time source partition whose parts are individually $H$-invariant, for the positive isomorphism result. A single transitive $Q$ requires no supplied partition. At the end we give the version with boundedly many unknown orbits. The proof uses no oracle for any isomorphism problem.

## Cost of a supplied forest

An affine tree is a rooted tree as above with a regular elementary abelian translation group on each set of children. Maps are tree isomorphisms conjugating each translation group to the corresponding one. On a homogeneous tree, with all nodes at a depth of the same dimension and leaves at the same depth, the possible local maps, in chosen coordinates, are precisely the affine bijections. This follows by choosing an origin, identifying the set with its translations and conjugating the translations. Generators of the forest group fixing each root are obtained by lifting local affine generators and identifying the subtrees by fixed coordinates. On trees of the same shape an initial isomorphism is obtained in the same way.

Suppose on every path the product of the local affine group orders is polynomial. This holds under the displayed weight bound since $|\operatorname{AGL}(d,p)|\le p^{d^2+d}$. We can intersect the forest group with the automorphism group of the structure, and transport all colors between two such structures, in deterministic polynomial time.

Here are details of this last assertion. Work with cosets of subgroups of the forest group, processing the ordered root patterns of each relation one at a time. Within a pattern impose the color constraints on a product of current nodes, with the current subgroup preserving each of these nodes. If a coordinate is not a leaf, split the coset by the action of its subgroup on those children. The image is explicitly enumerable and has size at most the local affine group order. The kernel and lifts follow by orbit traversal and Schreier generators. In each subcoset, process the child products successively, updating the coset after each one. The remaining subgroup fixes all those children, so the recursion applies. At a leaf product just test the prescribed color. For a nonempty union of successful subcosets choose one representative and generate the right subgroup from their right subgroups and the differences from that representative. This is exact since the original product is invariant under the group at entry, making its full solution set a coset. Recompress generators by polynomial-time permutation group operations.

For a fixed tuple of leaves, multiplication of branch counts on its path is bounded by the product of the path bounds for its coordinates. Use a fixed coordinate order for splitting. Summing over leaf tuples and allowing the polynomial depth gives a polynomial bound, since arity is fixed. This also applies to many trees and to a subgroup correlating them. Root permutations within a bounded set of roots can first be enumerated separately.

## The normalizer step

We use deterministic polynomial-time permutation group operations including order, membership, ordinary and successive point stabilizers, and the normal $p$-core. For the latter use the Sylow and normal core algorithms as in [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf). For the Frattini subgroup take the normal closure of commutators and $p$th powers of generators. The quotient is elementary abelian and the construction is exact. Set stabilizers in building a group tree are stabilizers in explicit block systems, hence computed as point stabilizers on these systems.

Guess a canonical code for a $p$-group $K\le H$, testing containment on the structure. For a canonical code use the fixed point order, with the lexicographically first representative for every possible next image in each successive stabilizer. Recompute it from the group generated by its entries, by orbit minimization in permutation cosets. The code generates the group by stripping off successive images. Require the given color classes as orbits and $p^{W_a(K)}\le(n+2)^C$. Orbit type equality is easy to check by trying the image of one point and propagating along all generators, requiring a well-defined bijection.

Form the affine forest of $K$ and compute the subgroup $L$ of $H$ respecting it by the supplied-forest algorithm. Require $K=O_p(L)$. The forest is functorial for conjugation, so $N_H(K)\le L$. Consequently $Q\le K$. Otherwise $K$ is proper in the $p$-group $QK$ and has strictly larger normalizer there, by the normalizer condition for finite $p$-groups. But
$$
 N_{QK}(K)\le (Q\cap L)K=K,
$$
since $Q\cap L$ is normal in $L$. Conversely $K=Q$ satisfies this check as its forest is $H$-invariant.

It remains to exclude $K$ strictly larger than $Q$. We deterministically list polynomially many affine forests, including the true forest on promised sources for **every** candidate reaching this point. For each listed forest require the subgroup of $H$ respecting it to lie in $L$. The true forest then forces $H=L$, giving $K=Q$. No extraneous forest can cause the true guess to fail.

## Generating the list

It suffices to work on one orbit per $K$-type. Every $K$-equivariant identification carries the true $Q$-tree and its translations to the corresponding ones because $Q\le K$. Use fixed identifications for copies. Enumerate compositions of the base-$p$ logarithm of each representative orbit size into dimensions and keep profiles whose joint weight meets the bound. The number of profiles is polynomial since the sum of these logarithms is bounded by $W_a(K)$. Every genuine profile survives by taking any Sylow subgroup containing $K$.

At a given depth of a representative root, work at just one node $B$, transporting the result to the other nodes by $K$. Require transitivity at the depth and invariance under the node stabilizer so transport is well-defined. These tests retain the true forest, since $Q$ is normal in $K$. Below, $d$ is the specified dimension at $B$ and $e$ the next dimension, or zero if the children are leaves.

### Choosing the partition

Fix $x\in B$. The possible invariant partitions correspond to intermediate subgroups between $K_x$ and $K_B$, the block of $x$ being its orbit under the intermediate subgroup. To get $p^d$ children, descend by $d$ index-$p$ steps, always containing $K_x$. Every desired subgroup is reached because in a finite $p$-group maximal subgroups have index $p$. At each current subgroup $M$, stop this branch if
$$
 [M : \Phi(M)K_x]>p^{d+e}.
$$
Otherwise enumerate all hyperplanes in this elementary abelian quotient and take preimages. The quotient can be listed by ordinary subgroup coset traversal with the cutoff, and hyperplanes listed using all nonzero linear forms.

To see why no required path is lost, let $A$ be the true child containing $x$ and consider $K_A\le M\le K_B$. The group $Q_A$ is transitive on $A$, so $K_A=Q_A K_x$. The subgroup $Q_A$ can be generated over $Q_x$ with $e$ further elements. Indeed the index of $\Phi(Q_A)Q_x$ in $Q_A$ is $p^e$ by the next partition, and generation modulo the Frattini subgroup implies generation. This also holds for a singleton child. At most $d$ more generators extend $K_A$ to $M$ by strict subgroup growth. This proves the cutoff. There are at most $p^{d(d+e)}$ paths at this node, including possible repetitions.

### Choosing the translations

For any surviving partition compute the group $R$ induced by $K_B$ on the children. At a true partition $R$ contains the translation group $E$ induced by $Q_B$, a regular normal elementary abelian group of order $p^d$. As the normalizer of $E$ is affine, the point stabilizer in $R$ has order at most $p^{d(d-1)/2}$ by the $p$-part of $|\operatorname{GL}(d,p)|$. Also $[R:E]\le [K_B:Q_B]\le p^a$. Thus discard when
$$
 |R|>p^{d+\min\{a,d(d-1)/2\}}.
$$
Enumerate all ordered $d$-tuples of elements of $R$ and retain their generated subgroups that are normal, elementary abelian and regular on the children. The true $E$ occurs. The cost in tuples is at most $p^{w_a(d)}$. Transport this choice along with the partition.

Summing $d(d+e)$ over each path costs at most twice the sum of the squares. Consequently the product of the partition and translation search bounds over the representative paths is at most $p^{3W}$ for a retained profile of weight $W$. The explicit group operations, transport to other nodes, and intersection with the supplied forest all have polynomial cost. This proves the list assertion and the normalizer step.

## Completing the comparison

On positive inputs only the canonical $Q$ passes. Guess one isomorphism and check by permutation stabilizers that it is least in its right coset modulo $L$. This selects exactly one word. Reject all redundant fields and use unique lengths and delimiters. Negative inputs cannot pass the isomorphism check. For the two-sided nonisomorphism assertion take the same prime on both sides and use the original color classes. Certify the two groups and use the supplied-forest transporter with roots matched by colors. Different tree shapes already imply nonisomorphism. Otherwise every isomorphism respects the affine forests by functoriality, so emptiness is decisive. Use only the two group codes as guesses.

## Boundedly many unnamed orbits

Alternatively drop the color hypothesis, assume at most a fixed number $r$ of $Q$-orbits and use the weight sum over **all** of them. Allow root permutations throughout. Test the same bounds for the candidate $K$, so again $Q\le K$. Enumerate the true root partitions inside its orbits by the subgroup procedure above. In a $K$-orbit containing $x$, enumerate subgroups above $K_x$ of index $p^f\le r$ using $f$ successive steps. For the true root $A$ one has $K_A=QK_x$, and $Q$ needs only the first root dimension $e$ generators over $Q_x$. Thus the same cutoff works with $d=f$ and the first dimension in place of the next dimension. One can use the upper bound $\lfloor\log_p n\rfloor$ for that dimension here. The depth $f$ and number of calls for root partitions are bounded by constants, so this adds only polynomial cost, also when $p$ varies. Keep at most $r$ roots. For each root use its stabilizer in $K$ and proceed as before, without identifying different roots. The true root stabilizer contains $Q$ and is transitive on that root. Require all forests to be respected by $K$ and use all compatible root matches for the two-sided assertion.

## Range

With $a=n$, the cost is governed by a sum of cubes of dimensions. With bounded $a$ it is governed by a sum of squares. In particular no uniform constant bound on branch size is needed. For a concrete example take $2^{d^3}$ named copies of the set $\mathbb F_2^d$. In each copy use the four-place relation $x-y=z-w$, and between successive copies record the identity matching. The group consists of the same affine permutation on all copies. Indeed subtract the image of zero and the four-place relation forces additivity. The normal $2$-core is the diagonal translation group, since a normal $2$-subgroup of the full linear group has a nonzero invariant fixed space and the natural module is irreducible. Every Sylow subgroup has just one orbit type across the copies. With $2^{d^2}$ copies one can instead name the differences by giving each pair its difference as color, leaving precisely the common translations and allowing $a=0$. Both variants permit unbounded branching and arbitrarily many orbits. These examples illustrate the parameter range only.

The preceding criteria promise enough information for the list to include the true forest. They give no acceptance bound on isomorphic inputs outside the promise.
