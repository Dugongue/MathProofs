# Transport over prime-power orbits and interchangeable blocks

A subgroup of prime-power order can move many points in a single orbit. We give a marker test that works on the **set of orbits**, permits nonabelian kernels, and allows every prime. A further test removes repeated interchangeable collections of orbits before any size or refinement condition is imposed. Both compute genuine comparison cosets. The second method can succeed even when no equivariant auxiliary graph on the original points can have the required refinement property.

We use graphs with named vertex colors or explicit named relations of fixed arity. Pointings are additional colors. A fixed encoding of all inputs and fixed polynomial bounds are understood. The letter $N$ denotes explicit size, $n$ the number of original points, and $d\ge5$ satisfies $\log^2(d+2)=O(\log(N+2))$. We use $\widehat\Gamma_d$ for the class of groups **all** of whose composition factors embed in $S_d$. These are the conventions of [Primes](../GraphSymmetryClosure/Primes.md).

## 1. Conclusions for markers

Let $P\le\operatorname{Aut}(X)$ and $P'\le\operatorname{Aut}(Y)$ be given $p$-groups for the same prime. In particular they can be lines, meaning groups of order $p$. Use the following hypothesis.

* On each of its point orbits the induced image of $P$ is cyclic. Make the same assumption on $P'$. An orbit of size one has trivial induced group. The prime, the rank and the order of $P$ are unrestricted. For instance $P$ can be an arbitrary subdirect product of cyclic groups acting by shifts.

Let $\mathcal O_X$ be the set of orbits. One may work with this set or with the terminal blocks of Section 4. In the latter version first merge orbits whose single transposition lifts to an actual comparison, then repeat on the new sets. This step needs no bound on the number of orbits or on the size of a merged block.

Use any polynomially constructed colored auxiliary graph on the chosen set, allowing additional vertices and distinguishing the chosen set by a color sort. Include the sizes of the orbits or the structural types of the terminal blocks as colors. Require equivariance under the comparisons specified below. For example, use the type colors alone, or include edge counts of the input graph between these sets as colors on ordered pairs via incidence vertices. The test succeeds when stable color refinement alternating with splitting all classes of size at most $d$ into singletons reaches discreteness on the auxiliary graph after at most a fixed constant number of individualizations. It suffices in particular that each type occurs at most $d$ times, with **no** condition on the original vertex counts in these types. The empty domain is immediate.

**Theorem 1.** On successful tests one can deterministically compute in polynomial time all genuine comparisons which

1. respect the auxiliary graph on the chosen set in the sense of admitting an extension to its auxiliary vertices, and
2. match each original orbit to an orbit, conjugating the induced cyclic permutation groups there.

An empty answer or a polynomial list of cosets is obtained. The second condition allows the local conjugations to be chosen independently subject to the actual input relations. If the auxiliary rule is equivariant under these comparisons, every graph comparison carrying $P$ to $P'$ is among the answers. In particular the self-test contains the full normalizer inside $\operatorname{Aut}(X)$. Equivariance under genuine conjugation of the marked groups suffices for this last guarantee.

This replaces the full-marker tests of [Verifier](../GraphSymmetryClosure/Verifier.md), [Primes](../GraphSymmetryClosure/Primes.md) and [Lines](../GraphSymmetryClosure/Lines.md) for graphs and explicit relations. All existing tests can also be kept. Section 5 explains the index and ambiguity bounds, including exactly when the stronger threshold argument for lines still applies.

### External inputs

We use the string, subset-family and rooted history results of [Xuda Ye, Chapters 2, 22, 23 and 24](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf), including the dependence on [Ye, Chu and Lin, Corollary 24.12](https://xuda-ye-math.github.io/Graph-Isomorphism/Paper/main.pdf), as external manuscript results. For $\widehat\Gamma_d$ these give polynomial-time transport of explicit strings and listed families of subsets, with witness and full stabilizer. The rooted history procedure supplies a full rooted graph coset in this class. We use [Rotations, Sections 1–2](../CanonicalLabelCertificates/Rotations.md) for polynomial-time string transport also when a normal abelian subgroup has all primes greater than $d$ and the quotient lies in $\widehat\Gamma_d$. No subset-family theorem is assumed for that larger class. These applications count the field characteristic at value whenever a field occurs. All primes used for field operations below are at most the explicit permutation degree.

## 2. Strings over a normal $p$-group

Here is the transport lemma. It uses an iterated affine calculation, even for a nonabelian kernel. It is stated with an explicit complement because the actions in Section 3 supply one.

**Lemma 2.** Let $K=T\rtimes D$ be supplied on a faithful permutation set, acting also on a string domain $\Omega$. Let $T$ be a $p$-group with $p>d$ and $p\nmid |D|$. Suppose $D$ has a normal abelian subgroup whose primes are greater than $d$ with quotient in $\widehat\Gamma_d$. Allow the abelian subgroup to be trivial. For every $T$-orbit $O$ in $\Omega$ form the orbit of the restriction $x|_O$ under $K$, regarding this restriction as a colored partial string with support $O$. Assume these lists have polynomial size for the two input strings $x,y$.

Then one can compute the full string transporter in polynomial time, with the action on the faithful permutation set retained. If $D\in\widehat\Gamma_d$, the polynomial bound need only hold for the orbits of these partial strings under $T$.

**Proof.** Use left actions. Empty and trivial cases cause no difficulty. Standard [permutation group algorithms](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0) give orbit traversal, orders, image lifts and generator compression. Every projection to $D$ below is available on generators, keeping a separate faithful permutation representation of $D$. Compute the kernel by pointwise stabilization on that representation. Every list can be clipped at its prescribed polynomial cap, reporting failure if exceeded.

### Matching the local orbits

For each $O$ let $Y_O$ consist of the distinct $T$-translates of $x|_O$. First match the union of the $Y_O$ to its target counterpart. This union is invariant under $T$. Under the larger list bound, enumerate all partial strings in the stated $K$-orbits by generator traversal, and use ordinary string transport under $D$ on their union, marking membership in the respective lists. With the weaker bound for $D\in\widehat\Gamma_d$, represent a partial string by its graph in $\Omega\times\{\text{colors}\}$. Use subset-family transport under $D$. The support of a partial string distinguishes the underlying orbit. In either case an empty answer excludes comparison.

Pull the target back by a successful representative. Write $D_0$ for the source family stabilizer in $D$. The remaining problem is to carry one tuple to the other in
$$
                         \prod_O Y_O
$$
under $T\rtimes D_0$. This product is never enumerated. Each of its individual sets is explicit. Local orbits may be very far from independent in the actual action of $T$.


### Central layers of the kernel

Use the series
$$
                T_0=T,\qquad T_{i+1}=T_i^p[T_i,T].
$$
It is characteristic and the factors are elementary abelian, centralized by $T$. The series terminates in at most $\log_2|T|$ strict steps. Indeed for nontrivial $T_i$, its nonzero Frattini quotient has a nonzero invariant functional for the $p$-group $T$, by counting orbits on the dual. This functional vanishes on the displayed next subgroup. Compute the series by taking normal closures of generator commutators with the generators of $T$ and generator $p$th powers. The resulting quotient is central in the ambient $p$-group and has exponent dividing $p$, which proves sufficiency of the generators. A normal closure is computed by adding missing conjugates, compressing generators after each strict increase.

At stage $i$ use the tuple of local $T_i$-orbits of the entries. The initial tuple is already matched. Suppose $J\le T\rtimes D_0$ is the full current source stabilizer and the target has been pulled back to agree through this stage. In each position $O$ the refinement choices form the set $F_O$ of $T_{i+1}$-orbits inside the selected $T_i$-orbit. This is a transitive set for $T_i/T_{i+1}$. Giving it the origin of the source refinement makes it an affine space with translation space $V_O$ over $\mathbb F_p$. Indeed the induced abelian group acts regularly after dividing by the stabilizer. The elements of $V_O$, their addition and the map from the layer generators can all be obtained by traversal on $F_O$. A translation is uniquely specified by its value at the origin. One can select a basis by adjoining elements outside the current span and listing that span. All these lists are bounded by $|Y_O|$.

On $V=\bigoplus_O V_O$ the action of $J$ is affine. A generator sends a position to a position and intertwines the two translation actions by conjugating $T_i/T_{i+1}$. Its value on the source gives its offset and the induced maps between translation groups give the linear part. Put
$$
                U=J\cap T,\qquad E=\text{image of }J\text{ in }D .
$$
Since $T$ fixes each position and centralizes the layer, $U$ acts by translations. Its offsets form an invariant subspace $W\le V$. Compute it from generator offsets, keeping linear lifts by products of powers. The kernel on these offsets is obtained by successive stabilizations on the $p$ possible values of each additive coordinate. The induced affine action on $V/W$ is a genuine action of $E$.

### Returning to an ordinary permutation action

Solve for an affine fixed point of $E$ on $V/W$ by linear equations on generators. It exists by averaging since $p\nmid|E|$. Change origin to it. The **linear** action has a small permutation representation mapping onto its module. In fact $E$ permutes
$$
                         Z=\coprod_O \{O\}\times V_O
$$
by the linear maps between the individual translation spaces. This is well defined even if different lifts of an element of $E$ have different offsets, since $U$ acts trivially on the linear parts. Map the basis vector at $(O,v)$ of $\mathbb F_p[Z]$ to $v$ in its summand, modulo $W$. This gives an equivariant surjection onto $V/W$. It admits an equivariant linear section by averaging any section, again in coprime characteristic. Compute one by the linear equations expressing a right inverse and intertwining on generators. The number of points used is just $\sum_O |V_O|$.

Thus after changing origin and using this fixed section, comparing the two points is an ordinary string comparison under $E$ on $Z$. The group still has the required abelian normal subgroup and small quotient by intersection and projection. Use the ordinary string algorithm of Rotations. In particular we did not need an affine theorem for general groups having large cyclic composition factors.

Lift a successful element to $J$ and correct the offset to the desired refinement by a member of $U$. Lift and correct the source stabilizer generators the same way, to fix the source refinement. Adjoining the zero-offset kernel in $U$ gives the entire next stabilizer, by projection and cancellation. Pull back the target by the resulting witness and continue. The final tuples are the actual strings. All orbit lists, vector spaces and generator lists have polynomial size relative to the original parameters, and the number of layers is polynomial. This proves Lemma 2. $\square$

## 3. Lifting permutations of orbits

Take a proposed coset on the set of orbits, respecting their sizes, with group $H\in\widehat\Gamma_d$. This coset can come from any method. We compute all comparisons over that coset respecting the induced cyclic groups, with no bound on $p$.

A faithful transitive cyclic image on an orbit of size $p^e$ is regular. Use the generator found by deterministic traversal of this image and a base point to identify the orbit with $\mathbb Z/p^e\mathbb Z$. A map conjugating two copies of these cyclic groups is exactly
$$
                         x\longmapsto u x+v
$$
where $u$ is a unit. Indeed the image of translation by one prescribes the increment. For singletons use just the identity. On the two inputs make these identifications independently. Lift the coset representative by preserving the new indices. After moving the target back we must transport the input under the group consisting of independent local affine maps with top action $H$ permuting equally sized orbits. The top lifts by preserving indices. These are all permitted maps before testing the relations.

If $p\le d$ this entire group belongs to $\widehat\Gamma_d$, because the local groups are solvable with all prime divisors at most $p$. Apply ordinary string transport. If every orbit is a singleton one can also do this directly for any $p$.

Suppose $p>d$ and some orbit is nontrivial. On a nonsingleton orbit take the normal subgroup of translations and multipliers $u\equiv1\bmod p$. This is a $p$-group, generally nonabelian. The quotient is $\mathbb F_p^\times$ and a complement consists of the roots of $u^{p-1}=1$. Indeed the units are abelian of order $(p-1)p^{e-1}$, reduction is onto and its kernel has $p$-power order. The complement is found by listing units, with $p^e\le n$. Take $T$ to be the product of the local normal $p$-groups and $D$ the product of the complements extended by $H$. Then $D$ is coprime to $p$. The product of the parts at primes above $d$ of the complements is normal abelian in $D$ with quotient in $\widehat\Gamma_d$.

Use Lemma 2 on the tagged tuple domains of the relations. On a tuple of arity $b$ at most $b$ distinct original orbits are involved. Every partial coloring on a $T$-orbit there has at most $n^{3b}$ translates under the whole group. The destinations of its original orbits have at most $n^b$ possibilities and each of at most $b$ local affine maps has at most $n^2$ possibilities. This bounds the number of translates of that partial coloring including its support. Fixed arity therefore supplies the required list bound, even when the full group has superpolynomial order. This gives the coset computation.

### Noncyclic groups with a short list of isomorphisms

There is a second version useful for noncyclic images. Suppose $P$ has order $v$ and minimum generator number $r$ with $v^r\le (N+2)^c$ for a fixed $c$. Compare two such marked groups by actual conjugation. List the groups and try all generator images, checking each homomorphism by propagation and multiplication. A generating tuple of minimum size is obtained in the elementary abelian Frattini quotient. This uses the usual fact that a proper subgroup lies in a maximal subgroup, which has index $p$ and contains commutators and $p$th powers. Reject unequal orders before these operations.

Fix one isomorphism $\phi:P\to P'$. Orbits correspond as transitive $P$-sets precisely when the point stabilizers match up to conjugacy under the specified identification. This can also be tested by trying all images of one point and propagating by generators. Select common coordinates for each transitive type. Impose the type matching on the proposed orbit coset by a string test. In each type the residual local group is the centralizer of the transitive action. It is a $p$-group, since it identifies up to opposite multiplication with $N_P(P_x)/P_x$ by the image of the base point $x$. It has at most the orbit size elements, obtainable by propagation. For $p\le d$ apply the ordinary string theorem. For $p>d$ apply Lemma 2 with $T$ the product of these centralizers and $D$ the remaining orbit group in $\widehat\Gamma_d$. The same fixed-arity list estimate applies. Taking all $\phi$ yields the full conjugating answer. This version uses the orbit test before merging unless the compatibility rule used in Section 4 is also imposed.


## 4. Removing interchangeable blocks

In the cyclic case use the group $\Lambda_X$ of all automorphisms respecting the orbit partition and carrying each individual induced group to its counterpart. Its induced group on $\mathcal O_X$ need not be given. In the second version of Section 3 one can instead use $\Lambda_X=N_{\operatorname{Aut}(X)}(P)$ and actual conjugation throughout. In either version the comparisons under consideration are closed under composition and inverse. We can decide whether any **specified** orbit bijection lifts and recover all lifts by using the trivial top group in Section 3. For a nonempty self-coset, witnesses and generators suffice. In the version using a list of isomorphisms, take one witness, all source stabilizer generators and differences from this witness for all other nonempty pieces.

Start on the orbit set. Join two elements if their single transposition belongs to the induced group. Replace this set by the connected components, retaining all child incidences. Repeat with the induced group on the new set, stopping at a stage with no edges. Each nonterminal step reduces the number of elements. This is the transposition construction of [Permutations, Section 1](../TensorWitnessOrbits/Permutations.md) applied to a different permutation image.

Here are the details ensuring that a changing top group introduces no branching. At each step the graph of transpositions is invariant under the current group. Its edges within one component generate every permutation of that component, acting trivially on the other components. Consequently the kernel on the next set is exactly the full product of these symmetric groups. Children of a common parent have the same structural type, defined at the bottom by the orbit size and successively by the multiset of child types. For a proposed permutation at any level, reject incompatible types and match children in their respective input orders down to the orbit set. Such a lift belongs to the bottom permutation image if **any** lift does, by the kernel description at successive levels. Thus every new edge can be tested by just one bottom test. Record actual lifts of edges. Together with the kernel on the original orbit set, they generate the full kernel on terminal blocks by successive cancellation.

For a cross-input comparison first require identical stage counts and corresponding types. Any admissible comparison transports every transposition graph by conjugation, hence also its components and stopping time. Given a coset of type-preserving bijections on terminal blocks, lift its representative and generators by preserving the fixed local order of children. This respects composition, so the subgroup used on original orbits is a copy of the supplied subgroup. Every admissible map over the terminal coset differs from a map having this fixed lift on original orbits by an element of the source kernel, since arbitrary child permutations are available at all earlier levels. Apply Section 3 on the fixed lifts. In a nonempty answer recover all comparisons by adjoining the recorded kernel to the source stabilizer. Every new element thus allowed is a genuine comparison. This remains true when matching the auxiliary graph since the source kernel acts identically on its terminal points.

Finally apply the rooted history theorem to the auxiliary graphs on terminal blocks, or on the original orbit sets if no merging is used. Fix one successful tuple on the source and try all target images. Every genuine auxiliary isomorphism carries it to a successful tuple. At each successful pair compute the rooted graph coset and project it onto the distinguished points. It has subgroup in $\widehat\Gamma_d$ by the refinement and split history, as detailed in [Primes, Section 1](../GraphSymmetryClosure/Primes.md). Use the preceding lift and comparison procedure on each projected coset. This proves Theorem 1. The resulting cosets can overlap. To count a whole transporter when it is a coset by the comparison rule, generate its source stabilizer using witnesses and differences as above, then take its order. Summing the sizes of overlapping pieces is invalid. $\square$

## 5. Consequences for graph verifiers

All tests have relabeling-invariant success and compute sets independent of internal choices of listings, coordinates and generators. This is because the final answer uses the whole specified comparison condition, and each reduction retained all lifts. Thus a rule of Theorem 1 can be included in the simultaneous enlargements of [Markers](../CanonicalLabelCertificates/Markers.md) and [Verifier](../GraphSymmetryClosure/Verifier.md). Every addition is in the true automorphism group and every normalizer at a successful test is included. In particular the all-pairs verifier there still has exactly the resulting residual index of accepting words on positive comparisons. In the proposed-table versions the inclusion tests check representatives and generators of all the computed cosets. The Sylow certifications, prime-power index congruences and backward orbit exclusions use only these inclusions. They require no new guesses.

For the line theorem there is one extra issue. Use any of the sound polynomial listings of representatives from [Lines, Sections 1 and 6](../GraphSymmetryClosure/Lines.md) at a prime of rank at least two. Require a successful rule for each listed line. The original proof using strong embedding and the bounds in its Sections 1–4 apply unchanged, since the transporter still contains every line-conjugating map. For the sharper conclusion define
$$
                     d_*=\max(d,\text{largest number of children at any merge})
$$
over the tests used, putting $d_*=d$ without merges.

**Corollary.** Under the line hypotheses with these rules, $d_*=O(\log(N+2))$ suffices for polynomial ambiguity, independently of the prime. A polylogarithmic bound gives quasipolynomial ambiguity. In the two-sided statement use a common working prime. For the one-sided total language one may guess the prime as in Lines.

**Proof.** Only the alternating case in [Lines, Section 5](../GraphSymmetryClosure/Lines.md) needs checking. There a line $U$ has a normalizer in $G$ with an image containing $A_p$. For a successful quotient rule the action of that normalizer at the terminal level lies in the induced auxiliary graph group. The latter has a subgroup of polynomial index in $\widehat\Gamma_d$, obtained by stabilizing a successful tuple before projecting. Pull this subgroup back to the normalizer. The kernel on the terminal points acts on the original orbit set through a subgroup of successive products and extensions of symmetric groups of degrees at most $d_*$. The remaining kernel is a subgroup of a product of affine groups on cyclic orbits and is solvable. Thus the pulled-back subgroup has all **nonabelian** composition factors embeddable in $S_{d_*}$. This weaker bound is important when $p>d$.

The class with just this nonabelian restriction is closed under sections by intersecting a composition series with a subgroup and refining it, using closure for simple sections of symmetric groups. Passing to the indicated $A_p$ therefore gives a subgroup of polynomial index with this same nonabelian restriction. The order estimate of Lines still applies. For a primitive group on $v$ points the case containing $A_v$ for $v\ge5$ forces $v\le d_*$, and the other case has order at most $4^v$ by [Praeger and Saxl](https://doi.org/10.1112/blms/12.4.303). Multiplying bounds on orbits or on a block action and its kernel gives $(16d_*)^{v-1}$ for arbitrary groups in this class. Hence
$$
                  p!\ \le\ 2(N+2)^{O(1)} (16d_*)^{p-1}.
$$
The estimate $p!\ge(p/\mathrm e)^p$ gives $p=O(d_*+\log(N+2))$ in the exceptional case. Its index is at most $4^p$ by Lines. This proves the stated bounds using the other cases there. $\square$

### A family separating the tests

Let $p\ge5$ tend through primes and let $t=(p-1)/2$. Take $t$ disjoint undirected cycles of length $p$ and add one vertex adjacent to all the cycle vertices. The hub is distinguished by degree. The automorphism group is $D_{2p}\wr S_t$ on the cycles, with $D_{2p}$ of order $2p$. Its normal Sylow $p$-subgroup $P$ consists of all independent rotations, since $t<p$. The test on orbits merges the $t$ cycles in one step. The hub is separate. The terminal test succeeds by types alone, and every automorphism belongs to the answer. The initial Sylow-marker verifier of Markers thus accepts just the full group. This example uses no listing of lines or restriction on the number of children in a merge.

In contrast, no equivariant auxiliary graph with the original vertices distinguished, of polynomial size and with a constant number of extra individualizations, can pass the original history test here in the allowed threshold range. Its induced group contains $P$, but a successful tuple would give a subgroup in $\widehat\Gamma_d$ of polynomial index. For large $p$ one has $p>d$ because the input length is polynomial in $p$. The index would then be divisible by $|P|=p^t$. Even on the raw orbit set an equivariant auxiliary graph retaining the cycle permutation action would require a polynomial-index subgroup of $S_t$ in $\widehat\Gamma_d$, impossible by the same order estimate with $d$ in place of $d_*$. This separates the marker conditions. The graphs themselves are easy by other methods.

Large permutation actions can remain on the orbit set after every available merge. The argument gives no polynomial ambiguity bound for unrestricted graph isomorphism.


## 6. Only a merge of size exactly the prime need be excluded

For lines, the corollary holds with $d$ in place of $d_*$ if at each required line there is a successful rule with **no merge of exactly $p$ children**. There is no upper bound on the sizes of other merges. The condition is directly testable on each chosen rule, and includes the version with no merging. For a conjugacy list it suffices to check the representatives.

**Proof.** We need only consider the exceptional alternating case of Lines, Sections 3 and 5. There $p\ge5$ and we have a quotient $\rho:G\to X$ with kernel of order prime to $p$, where
$$
                         A_{2p}\le X\le S_{2p}.
$$
For the line $U$ chosen there, $\rho(U)$ cycles one $p$-set $I$ and fixes the complementary $p$-set $J$. The image of $N_G(U)$ contains the full alternating group $A_J$ supported on $J$.

Let $K$ be the genuine self-comparison group used to compute merges at $U$, before imposing the terminal graph. Thus $N_G(U)\le K\le G$. Let $Z$ be its kernel on the original $U$-orbits. This is solvable by the cyclic affine description and contains $U$. Put $Z'=\rho(Z)$. It is solvable and normal in $\rho(K)$.

Every $z\in Z'$ preserves $J$. Indeed both $A_J$ and $A_{zJ}$ lie in $Z'A_J$, a solvable extension with quotient $A_J$ since $Z'\cap A_J=1$. Distinct disjoint supports give two commuting simple groups, each injecting into this quotient, which is impossible. Distinct intersecting supports generate the alternating group on the union. To see this with at least two common points, conjugate 3-cycles through two common points by the first alternating group to adjoin each new letter. With one common point, conjugate the second alternating group by an element of the first moving the common point. The resulting two copies on the second support and its image have at least two points in common, reducing to the previous case. The larger simple alternating group could not inject into the quotient either.

The restriction of $Z'$ to $J$ is a solvable subgroup of $S_J$ normalized by $A_J$. Its intersection with $A_J$ is trivial by simplicity, so it centralizes $A_J$ by commutators and hence is trivial. Since $Z'$ contains $\rho(U)$, its support is precisely $I$. Consequently
$$
                           \rho(K)\le S_I\times S_J .
$$
A merge of size $s\ge p$ produces a composition factor $A_s$ of $K$, by the full product of symmetric groups in the kernel at that step. Since $p$ divides $|A_s|$, this factor survives in $\rho(K)$. Every simple factor of a subgroup of $S_I\times S_J$ has order at most $p!$, by projection and restriction to the kernel. This forces $s=p$.

Under the hypothesis, therefore, every merge at this line has size below $p$. Set $E=N_G(U)\cap\rho^{-1}(A_J)$. Its kernel on the terminal blocks has no $A_p$ section, by the successive symmetric groups of degrees below $p$ and the solvable original kernel. Since this kernel is normal in $E$ and $\rho(E)=A_J$, its image is trivial. Thus the terminal action of $E$ itself surjects onto $A_J$. Restricting to the projected successful tuple stabilizer now gives a polynomial-index subgroup of $A_J$ in $\widehat\Gamma_d$. The argument in Section 5 gives $p=O(d+\log(N+2))$ as claimed. $\square$

