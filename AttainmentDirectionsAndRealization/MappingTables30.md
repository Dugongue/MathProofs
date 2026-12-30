# A fixed linear compatibility rule for mapping degrees

We use continuous maps between smooth closed connected oriented manifolds. Write D(X,P) for their possible degrees from X to P. A word is a nonempty finite ordered list of integers. A forest is a set of words closed under taking nonempty prefixes. A forest may be empty. Computable enumerability means there is a single enumeration of its finite words.

## Statement

**Theorem 1.** There is a fixed aspherical target P of dimension nine and a fixed rule on successive maps to P with the following property. As the source X varies over the four-factor manifolds below, the sets of degree words of compatible finite sequences are exactly the computably enumerable forests. Every such forest has a realization with D(X,P) equal to all of Z. The same X works simultaneously at every length for a given forest.

The rule uses four intrinsic integer components of each map. They add to its ordinary degree. It consists of a nonzero condition on the first map, two linear equations at the first position and three linear comparisons between consecutive maps, as made explicit below. Neither the rule nor the identification of components involves an enumeration of the requested forest. Compatibility is invariant under oriented homotopy equivalences of the source. There is no witness map external to the proposed sequence.

**Corollary 2.** For each r at least one and each c.e. subset A of Z^r, even the empty subset, one can realize A exactly as the compatible r-tuples, with unrestricted degree set Z in each coordinate. Take the forest of nonempty prefixes of members of A. The only words of length r in this forest are the members of A.

This gives a specific interpretation and positive answer to the compatibility variant of Ganz, Question 11.6 [1, p. 49]. The question leaves the meaning of compatibility open. Here it is a linear constraint in integral group homology. We make no assertion about other prescribed notions of compatibility. The table theorem of Pullagurla [2, Theorem 1 and Corollary 4] treats unrestricted simultaneous degree sets in higher dimensions and explicitly separates this question. All the unrestricted entries considered in Corollary 2 are identical.

We use as input the universal-target theorem [1, Theorem A], in the following exact form. For one fixed smooth closed connected oriented aspherical 9-manifold P, every c.e. subset of Z containing zero occurs as D(M,P) for a smooth closed connected oriented 9-manifold M. All conclusions using this input depend on that preprint theorem. The argument below works verbatim in any dimension at least five with such an aspherical target.

## Four intrinsic components

We give the details for dimension nine. Given a source M with fundamental group G and an integer j in {1,2,3,4}, there is a smooth closed connected oriented source V with

    π₁(V) ≅ (G * F₂) × Z^j,       D(V,P) = D(M,P),

where F₂ is the free group of rank two.

Indeed, take the connected sum of M with 2+j copies of S¹ × S⁸. The first two new generators are free. Require the last j generators to commute with each other, with the free pair and with a finite generating set of G. Represent the commutator relations by disjoint embedded circles by general position. Their oriented normal bundles are trivial since an oriented vector bundle over a circle is trivial. Surgery with any framings kills precisely their normal closure by van Kampen, giving the asserted group H. The surgery trace is an oriented bordism over BH using the quotient homomorphism on the incoming boundary. One can see the extension by attaching the 2-handles along loops null in BH. Its restriction on the outgoing boundary induces the indicated isomorphism. In H₉(BH) the image of the fundamental class therefore equals the image of [M] under the classifying map followed by G → H. The connected-sum pinch adds the classes and the circle summands contribute zero since their classifying maps factor through S¹.

For an aspherical target, a map is specified up to free homotopy by its homomorphism on fundamental groups up to conjugation. Its degree is read by pushing the group fundamental class to H₉(P). Each homomorphism from H thus gives the degree obtained by restricting it to G. Conversely every homomorphism from G extends by sending the new generators to the identity. This proves the equality of degree sets.

Use four such manifolds V₁, V₂, V₃, V₄ constructed from possibly different inputs M, with the respective tags j = 1,2,3,4. Let X be their oriented connected sum and Γ = π₁(X). Denote the factors by Hⱼ. Each Hⱼ is noncyclic with center exactly Z^j since G * F₂ has trivial center, also when G is trivial. Thus in Γ the Hⱼ are characterized up to conjugacy as the maximal noncyclic centralizers of nonidentity elements, distinguished by center rank. Here maximality is by inclusion among these centralizers.

For clarity, use the tree of the free product, with trivial edge stabilizers and vertex stabilizers the conjugates of the factors or the trivial group [3]. A nonidentity element fixing a vertex fixes just that vertex and its centralizer preserves the vertex. A translating element has a preserved axis. Its centralizer acts by translations on that axis, faithfully since an element fixing it pointwise fixes an edge. Such a centralizer is cyclic. Each conjugate factor is itself a centralizer by taking a nonidentity element of its center. Distinct conjugate-factor vertices have stabilizers with trivial intersection, since fixing both fixes an edge. This proves the characterization and also shows that the normalizer of a factor is the factor itself.

The wedge of classifying spaces is a model for BΓ, as its universal cover is a tree of contractible spaces glued at points. Consequently

    H₉(BΓ) = ⊕ⱼ H₉(BHⱼ).

The summands in this formula are intrinsic images of inclusions. Conjugation acts trivially on group homology, so the identification does not require any marked decomposition. Decompose the classifying image of [X] into its four components. For f from X to P, push these components forward by the homomorphism induced by f. In units of [P], call the resulting integers (t,y,z,u), in order. They sum to deg f. This proves the claimed oriented homotopy invariance.

The possible quadruples are precisely the Cartesian product of D(Vⱼ,P). Indeed the connected-sum pinch sends [X] to the sum of the four fundamental classes and induces the free-product isomorphism. Every homomorphism on the free product restricts to the four factors, and conversely any four based homomorphisms combine. These observations identify the four components and prove independent realizability.

## The rule

For maps f₁,…,fᵣ write (tᵢ,yᵢ,zᵢ,uᵢ) for the four components. At the first position require

    t₁ ≠ 0,       2y₁ + z₁ = 3t₁,       u₁ = −3t₁.

At each successor require

    tᵢ₊₁ = tᵢ,
    2yᵢ₊₁ + zᵢ₊₁ = 2yᵢ + zᵢ + 2tᵢ,
    uᵢ₊₁ = uᵢ − tᵢ.

Equivalently, with one common t ≠ 0,

    2yᵢ + zᵢ = (2i+1)t,       uᵢ = −(i+2)t.

Thus deg fᵢ = it − yᵢ. The nonzero requirement excludes the all-constant sequence, which would otherwise force a zero word at every length.

Every spectrum for the stated class of sources is a c.e. forest. Prefix closure is immediate. The four individual degree sets are c.e. by simplicial approximation between finite triangulations, enumerating simplicial maps on subdivisions and reading the induced top homology map. Enumerating finite arrays of achievable components and filtering by the displayed equations gives the assertion. This is an existence statement for each X. It does not require an algorithm to find a connected-sum decomposition from an arbitrary triangulation.

## Realization and exclusion of spurious words

Enumerate the desired forest in words w(j) of lengths Lⱼ ≥ 1 with coordinates aⱼᵢ, repetitions allowed. The enumeration may have finitely many outputs or none. As each word appears choose a positive integer Tⱼ satisfying

    Tⱼ > 100 max(1, maxᵢ |aⱼᵢ|, max_{k<j} (Lₖ+2) Tₖ),

omitting an empty maximum. Prescribe the degree sets of the four factors, in order, to be

    {0} ∪ {Tⱼ},
    {0} ∪ {i Tⱼ − aⱼᵢ : 1 ≤ i ≤ Lⱼ},
    {0} ∪ {Tⱼ + 2aⱼᵢ : 1 ≤ i ≤ Lⱼ},
    Z.

Each union ranges over all enumerated words. These are c.e. sets containing zero, so the input theorem and surgeries give X. The fourth factor alone makes D(X,P) all of Z.

For w(j), choose t = Tⱼ, yᵢ = i Tⱼ − aⱼᵢ, zᵢ = Tⱼ + 2aⱼᵢ and uᵢ = −(i+2)Tⱼ. Each quadruple is realized, the rule holds and the degree word is w(j).

Conversely any nonempty compatible word must have t = Tⱼ for a unique j. We inspect a position i up to and including Lⱼ + 1 if it occurs. In the equation

    2yᵢ + zᵢ = (2i+1)Tⱼ

both terms on the left are nonnegative. A nonzero entry of either coordinate coming from a later word is at least 0.98 Tₖ for k > j, already exceeding the right side. Divide by Tⱼ. An earlier entry or zero is within 0.01 of zero. A current y entry is within 0.01 of an integer h between 1 and Lⱼ. A current z entry is within 0.02 of one. Consequently there are integers h in {0,…,Lⱼ} and b in {0,1} with

    |2h + b − (2i+1)| < 0.05.

It follows that b = 1 and h = i. In particular position Lⱼ + 1 is impossible. Every position present has yᵢ = i Tⱼ − aⱼᵢ and degree aⱼᵢ. This proves that exactly the requested nonempty prefixes occur. No actual infinite sequence of maps on this X is compatible, since its first map would fix a finite length bound Lⱼ.

## One fixed pair and infinite paths

Fix an effective listing of c.e. sets Wₑ of nonempty finite integer words. Form the c.e. forest consisting of all singleton words (e), for e ≥ 0, and all words (e,w) with w a nonempty prefix of a member of Wₑ. Apply Theorem 1 once. For every arity r and c.e. relation A in Z^r, choose e enumerating A as words of length r. The same X, P and succession rule realize A at length r+1 on requiring the first **ordinary degree** to be e and reading the remaining r entries. No maps are fixed in advance. In particular a single pair of manifolds with D(X,P) = Z has a c.e.-complete set of compatible two-term degree words, by using the universal c.e. set in the second coordinate.

For a stronger assertion, let B be the set of e for which there exists an infinite sequence of natural numbers x₁,x₂,… such that for every r the finite word (e,x₁,…,xᵣ) is realized. The witnessing maps may depend on r.

**Theorem 3.** B is lightface analytic-complete under computable many-one reductions. Yet there is no infinite compatible sequence of maps on the same X.

Indeed the existential quantifier over a sequence followed by the arithmetical condition on its prefixes puts B in the lightface analytic class. For hardness use the standard completeness of ill-foundedness of recursive trees on the natural numbers [4]. Given a recursive tree, enumerate all its nonempty nodes as Wₑ. This can be done uniformly from the tree index. Prefix closure introduces no new nonempty nodes. Thus e is in B exactly when the tree has an infinite branch. Equivalently, one may use the recursive-tree normal form directly for each lightface analytic predicate and apply this effective transformation to its parameterized trees. The final assertion was proved by the length bound. The use of arbitrary natural numbers as letters, rather than a fixed finite alphabet, matters here.

## A fixed topological realization of channel schedules

Take Shah's pair of fixed graphs G,H and integer K [5, Theorem 1]. Let A consist of pairs (a,b) of positive integers whose strong product with a copies of G and b copies of H has an independent set of size K^(a+b). This particular relation is recursive by finiteness. Use its index e in the single pair above. The compatible three-term word (e,a,b) expresses one-shot equality, and the existence of a positive multiple k for which (e,ka,kb) is compatible expresses finite attainment of the capacity of this mixture. This follows from the capacity identity in [5] and associativity of strong products. Thus membership in this fixed slice is decidable, but membership after allowing a common positive multiplier in the last two entries is Turing-equivalent to the halting problem. The application uses Shah's preprint theorem. Theorems 1 and 3 do not require it.

More generally any c.e. subset of positive primitive pairs can be the set of primitive directions meeting a **recursive** slice of this same topological system. For such a set E, let the slice consist of (a,b) whose primitive reduction has appeared by stage gcd(a,b) of an enumeration of E. This is recursive. A ray through a positive primitive pair meets it precisely when that pair belongs to E. This latter observation concerns the compatibility rule only. It does not assert that arbitrary such slices are one-shot equality sets of graphs.

## Simultaneous classification of finite and infinite degree sequences

We now vary the rule to control actual infinite sequences of maps. If F is a forest, write [F] for the infinite integer sequences whose every nonempty finite prefix belongs to F. Use the standard effective coding of integers by natural numbers. A set of infinite integer sequences is lightface analytic if it is the projection of the infinite paths of a recursive tree on pairs of integer and natural-number letters [4].

**Theorem 4.** There is a second fixed local linear rule, on six intrinsic components, for which the possible pairs of finite and infinite degree spectra are exactly

    (F,E),    F a c.e. forest,    E lightface analytic,    E ⊆ [F].

An infinite degree word must here be witnessed by a **single infinite sequence of maps** satisfying the rule at every position. Every listed pair occurs with D(X,P) = Z and with the same fixed 9-dimensional target P as before.

For this rule use six summands constructed as above, tagged by center ranks 1 through 6. Denote the partial degrees of the i-th map, in this order, by

    (tᵢ, yᵢ, zᵢ, uᵢ, sᵢ, dᵢ).

At every position impose

    tᵢ ≠ 0,       2yᵢ + zᵢ = 3tᵢ,       dᵢ = −3tᵢ − uᵢ − sᵢ.

Require s₁ = t₁ and on consecutive maps impose

    uᵢ = tᵢ + 2tᵢ₊₁,       sᵢ₊₁ = 0.

There is no successor test after the final map of a finite list. The ordinary degree is tᵢ − yᵢ. Necessity for F is as before. Infinite realizability implies realizability of every finite prefix. It is lightface analytic since a single sequence can witness all six component values and finite enumeration stages for their membership at each position. Checking these finite certificates and the local equations is recursive. Conversely, for any such certificates the corresponding maps can be chosen separately at each position since the rule only involves their components.

### Encoding paths with locally linear constraints

Consider a countable directed graph with a c.e. list of vertices, each carrying one integer label a(v). Suppose the directed edges and the designated starting vertices are also c.e. Vertices have unique natural-number identifiers and we may enumerate identifiers together with their labels, without repetitions. Give each vertex a distinct positive power T(v) of 100, chosen effectively at its appearance so that T(v) > 100 |a(v)|. Use the following sets of possible components in the six summands, adjoining zero to each set.

1. All T(v).
2. All T(v) − a(v).
3. All T(v) + 2a(v).
4. All T(v) + 2T(w) for directed edges v → w.
5. All T(v) for designated starting vertices.
6. All integers.

These sets are c.e. by waiting for the endpoints of each enumerated edge and the labels of each enumerated starting vertex. Again the sixth component makes the unrestricted degree set Z.

At a position whose first component is t = T(v), neither y nor z can come from a larger power, since either would exceed 3t and both are nonnegative. An entry from a smaller power or zero is at most 0.0102t. If y is such an entry, 2y + z is at most (0.0204 + 1.02)t. If z is such an entry, 2y + z is at most (2.02 + 0.0102)t. Both bounds are strictly below 3t. Hence y and z come from v itself and the degree is a(v).

The initial condition selects precisely a designated start. Base-100 digits uniquely determine the ordered pair from T(v) + 2T(w), even if v = w, since a repeated position gives digit three. Thus the successor equation forces an actual edge. Conversely, on any finite or infinite path from a designated start, set the first three entries from its current vertex, use the code of the outgoing edge in the fourth component whenever a successor occurs, and use zero there at a finite endpoint. The remaining components are fixed by the equations and are allowed. The independence of partial degrees realizes the path by maps. This proves exact equality of both degree spectra with the two path-label spectra.

### Realizing the two prescribed spectra independently

Given (F,E) as in the theorem, take a recursive tree T of pairs projecting to E. Its nonempty nodes consist of a finite integer word and a witness word of natural numbers of the same length. Keep only nodes whose integer word belongs to F. This gives a c.e. forest of paired words since membership in F can be witnessed by an enumeration stage. Add edges to immediate extensions, designate the nodes of length one as starts, and label each vertex by its last integer letter. Every finite path from a start reads a member of F. The infinite paths project to exactly E, because the extra restriction does not remove a prefix of any projected infinite path.

In disjoint components, add one separate finite directed chain for every enumerated word of F. The labels read that word in order, with only the first vertex designated. These chains contribute every member of F and only its nonempty prefixes, already in F. They contribute no infinite path. This completes the simultaneous realization, including the cases in which either set is empty.

**Corollary 5.** On one fixed source and target all finite degree words can be realized, while deciding from the first ordinary degree alone whether an actual infinite compatible sequence starts with that degree is lightface analytic-complete.

Take F to be all nonempty integer words and E to consist of sequences whose first entry belongs to a fixed lightface analytic-complete subset of the natural numbers, such as an index set for ill-founded recursive trees in a uniformly recursive family. Membership in E is lightface analytic by the recursive-tree normal form. Every allowed first entry has an infinite continuation in E, for instance the one with constant zero tail. Theorem 4 gives the assertion. In particular, finite tests of arbitrary length on the **degree words** impose no restriction whatsoever in this example.

## References

1. D. Ganz, [One aspherical manifold realizes every computably enumerable mapping degree set](https://hexagonmath.org/pdf/2612.04005v1), Theorem A, Lemma 2.7, Question 11.6.
2. A. R. Pullagurla, [Which Tables of Mapping Degrees Occur Between Closed Manifolds?](https://doi.org/10.5281/zenodo.25713830), Theorem 1 and Corollary 4.
3. J.-P. Serre, *Trees*, Springer, 1980, Chapter I, actions on trees and free products.
4. G. E. Sacks, *Higher Recursion Theory*, Springer, 1990, analytic predicates and recursive trees.
5. N. Shah, [Undecidability of Attaining Zero-Error Capacity with Mixtures of Two Fixed Channels](https://hexagonmath.org/pdf/2612.11774v1), Theorem 1 and Corollary 1.
