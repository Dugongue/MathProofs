# Testing alternating product actions by localized overgroups

We treat actions on products of possibly different subset alphabets. The group on the coordinates can be arbitrary, even trivial, and the full action can have many block systems. For primitive actions the result includes every group with an element of order three fixing more than $5/14$ of the points.

Let
$$
\Delta_i=\binom{[m_i]}{k_i},\quad
\Omega=\prod_{i=1}^r\Delta_i,\quad
m_i\ge5,\quad 1\le k_i<m_i/2,\quad
f(m_i,k_i)=1-\frac{3k_i(m_i-k_i)}{m_i(m_i-1)}>\frac5{14}.
$$
Use $r\ge1$ and put $n=|\Omega|$. Write $T=\prod_i A_{m_i}$ for the independent alternating groups and $W$ for all independent symmetric letter maps together with permutations of coordinates of identical type $(m_i,k_i)$. Call the action of $G$ a product of the indicated kind if there is a labeling of its points in which $T\le G\le W$.

**Results**

* Given product coordinates and a membership test for any $G\ge T$, one can test $G\le W$ in polynomial time with the membership test. One needs only unconditional alternating groups on sets of coordinates, and individual factors restricted to one slice of one other coordinate.
* Given only polynomial-time membership on explicitly listed points, recognition of products of the indicated kind is in UP. The unique computation gives the coordinates up to $W$. It also supplies exact generators in the primitive case and more generally with a bound on the number of coordinate orbits. This yields a UP comparison criterion under polynomial-time realizability of each specified bijection.
* For nested sets and tuples on the points, including graphs, exact generators and a canonical form are available in the unique accepting computation without any coordinate-orbit restriction.

The proof extends the [small-motion argument](SmallMotion.md) and uses the fixed point ratio theorems of [Burness and Guralnick](https://arxiv.org/pdf/2112.03967). An ordinary three-cycle of letters on the $k$-subsets of $[m]$ fixes fraction $f(m,k)$. Indeed the moved sets contain exactly one or two of its letters, of which there are $3\binom{m-2}{k-1}$. In particular $m>3k$ in the displayed range, since $k/m\ge1/3$ would give fixed fraction below $1/3$.

## 1. The primitive case

By [Burness and Guralnick, Theorem 1, Corollary 3 and Section 6](https://arxiv.org/pdf/2112.03967#page=3), a primitive group with an element of order three fixing fraction greater than $5/14$ has a presentation
$$
A_b^s\le L\le S_b\wr S_s,\qquad
\Gamma=\binom{[b]}\ell,\qquad
\Omega=\Gamma^s,\qquad b\ge5,\quad 1\le\ell<b/2 .
$$
Here the wreath product is in product action. To see the threshold, the affine exception in Theorem 1 has fixed fraction $1/3$. The almost simple cases in Corollary 3 outside alternating or symmetric subset actions have fixed fraction at most $1/3$ or occur in its Table 1, whose order-three entry has fraction $5/14$. In product type the socle is the product of the constituent socles. A nontrivial coordinate permutation of order three has fixed fraction at most $|\Gamma|^{-2}$, even with arbitrary internal maps. For internal maps the fractions multiply. Thus the same almost simple bound applies to each nonidentity constituent of the element, giving the presentation. Finally $f(b,\ell)>5/14$, since an order-three permutation fixes only subsets invariant under each of its disjoint three-cycles. In particular $b>3\ell$. Conversely such a presentation with this bound supplies the required element.

We record elementary properties of $T$. On one alphabet $A_m$ is transitive and primitive. Ordered pairs of $k$-subsets are classified by distance, the number of letters of the first missing from the second. Indeed for $k\ge2$ at least two letters outside their union permit a parity correction, and for $k=1$ the group is doubly transitive. A nontrivial invariant equivalence identifying a pair at distance $d>0$ then identifies every pair at that distance. Two sets at distance $d$ from a given one can be chosen differing by just one letter, by varying one of the added letters. Hence all pairs at distance one are identified and the action is primitive. A point stabilizer fixes just its point, by transitivity on the letters inside and outside the subset, so the centralizer on the alphabet is trivial.

Every $T$-invariant partition on the product is given by agreement on some subset of the coordinates. Indeed the stabilizer of the part containing a fixed point contains the product of the point stabilizers. Its projection on each factor is either that point stabilizer or the whole simple group, by maximality. In the latter case its intersection with the factor is normal there and contains the nonidentity point stabilizer, hence contains the entire factor. This determines the part stabilizer as a product, and the part is its orbit of the fixed point. Also $T$ has trivial centralizer on the product by the same fixed-point property.

### Coarsening in a primitive overgroup

Suppose $L\ge T$ is primitive. Apply the preceding presentation to $L$, using any one original three-cycle. In the new presentation every original three-cycle fixes every new coordinate partition individually by its fixed fraction. They generate $T$. Thus each new coordinate records agreement on a nonempty subset $I$ of the old coordinates. These subsets are disjoint since distinct new coordinates can take arbitrary values independently. They cover all old coordinates since the new coordinates together determine a point. Each new alphabet is therefore a relabeling of $\Omega_I=\prod_{i\in I}\Delta_i$ for one part $I$ of a partition of $[r]$.

If $\ell=1$, the corresponding factor of the new socle is precisely $\operatorname{Alt}(\Omega_I)$, independent of the relabeling. If $\ell\ge2$, we claim $I$ is a singleton and the new socle factor is the original one.

In this second case the old factors in $I$ induce on the new letters a faithful subgroup $P\simeq\prod_{i\in I} A_{m_i}$ transitive on $\ell$-subsets. Transitivity there implies transitivity on unordered pairs. For completeness, take the indicator $a$ of a pair orbit. Its sum over pairs inside any $\ell$-set is constant. Compare two $\ell$-sets obtained by adjoining distinct letters $x,y$ to the same $(\ell-1)$-set avoiding both. All such sums of $a(x,z)-a(y,z)$ vanish. Exchanging one letter at a time makes the differences constant and hence zero. Thus $a$ is constant. In particular $P$ is primitive on the letters.

Choose an original three-cycle in a factor of $I$, inducing a permutation $\sigma\in P$ of order three. Its fixed fraction on the $\ell$-sets exceeds $5/14$. The same is true on letters. Otherwise the fraction on $\ell$-sets would be at most
$$
(5/14)^\ell+\frac{\ell}{3(b-\ell+1)}
\ \le\ (5/14)^2+1/6\ <\ 5/14 .
$$
Indeed the first term bounds sets of fixed letters. Every other invariant set contains at least three moved letters. Deleting one of them gives a noninvariant set $R$ with unique invariant extension $R\cup\sigma R$, proving the second bound by counting deletions.

Apply the same primitive presentation theorem to $P$ on the letters. Unordered-pair transitivity forces a single coordinate and subset size one. Several coordinates distinguish pairs by the number of differences, and larger subsets distinguish pairs by distance. Hence $P$ contains $A_b$ and equals it by perfectness. Simplicity gives $|I|=1$, the group order gives $m_i=b$, and the alphabet size gives $k_i=\ell$. This proves the claim.

In particular the socle of $L$ is a product of groups $D_I$ on disjoint parts $I$ of the old coordinates. Each $D_I$ is either an original factor on a singleton or the full alternating group on $\Omega_I$. In all cases it contains the original factors for $I$. It is the product of these $D_I$ that is the unique minimal normal subgroup of $L$, since the new coordinates are transitively permuted and the socle has trivial centralizer.

## 2. The overgroup test

Write $T_i=A_{m_i}$ in the original action. For $i\ne j$ fix any $\delta_j\in\Delta_j$ and let $T_{i\mid j}$ act as $T_i$ on the slice where coordinate $j$ is $\delta_j$, fixing all other points. We claim that for **every** $G\ge T$,
$$
G\le W
$$
if and only if both tests below pass.

1. Exclude containment in $G$ of $\operatorname{Alt}(\Omega_I)$ acting in parallel on all fibers, for each $I$ with $|I|\ge2$ and for each singleton $\{i\}$ with $k_i\ge2$.
2. Exclude containment in $G$ of $T_{i\mid j}$ for every ordered pair of distinct coordinates.

The tests use only generators. There are at most $2^r+r(r-1)$ groups to check, with $5^r\le n$.

Necessity follows from the product action. Each output coordinate depends bijectively on just one input coordinate. A nontrivial action on one coordinate conditional on another violates this rule. For $|I|\ge2$ a three-cycle of words differing only in one coordinate gives such a violation. On one alphabet with $k_i\ge2$, a three-cycle on the alphabet is not induced by any letter map. A nonidentity letter map taking $x$ to $y\ne x$ moves at least the $2\binom{m_i-2}{k_i-1}>3$ subsets containing just one of $x,y$.

We will use $N_{S_\Omega}(T)=W$. Indeed a normalizer permutes the simple direct factors. Their orders determine $m_i$ and the sizes of their orbits determine $k_i$. After cancelling permitted interchanges the normalizer preserves all individual coordinate partitions, the orbits of the complementary products. Its actions are independent. On the natural alphabet $k_i=1$ the symmetric group is already allowed. In the other cases $m_i\ge7$, so automorphisms of $A_{m_i}$ are induced by permutations of the letters. The centralizer is trivial, hence the actions are exactly as claimed.

### A minimal block system

Prove sufficiency by induction on $r$. The primitive case, including $r=1$, follows from Section 1. Its socle must equal $T$ because Test 1 excludes every other possibility, hence $G$ normalizes $T$.

In the imprimitive case choose a nontrivial invariant partition of smallest part size greater than one. By the $T$-partition property the parts are fibers with free coordinates $A$ and fixed coordinates $B=[r]\setminus A$, both nonempty. Write $T_A,T_B$ for the corresponding products. Use the natural identification of all fibers with $\Omega_A$. The induced group $L$ on one fiber of its setwise stabilizer is primitive by minimality. It is the same on all fibers, since $T_B$ transports them by the identity on $\Omega_A$.

The kernel $K$ of the fiber action lies in $L^{\Omega_B}$ and contains $T_A$ diagonally. The projection of $K$ on each fiber is a nontrivial normal subgroup of $L$, so contains the socle
$$
D=\prod_I D_I
$$
from Section 1, now with $I$ partitioning $A$. Let $M$ be the normal closure in $K$ of the diagonal $T_A$. Then
$$
M\le D^{\Omega_B},
$$
since $D$ is normal in $L$ and contains $T_A$. The projection of $M$ onto each fiber is all of $D$. It contains the normal closure inside $D$ of the old factors there, which is $D$ by simplicity and nontrivial projection on each $D_I$.

### Rigidity of the diagonal identifications

Thus $M$ is a subdirect product of the simple groups indexed by $(I,z)$ for $z\in\Omega_B$. Such a subgroup is a product of diagonals on disjoint parts, allowing isomorphisms between the coordinates tied together. This follows by projecting away one coordinate and inducting. The kernel is either the full last simple group or trivial. In the latter case the last projection is a surjection of the preceding product onto a simple group and uses exactly one direct factor, by commutation of the images.

Coordinates with different $I$ cannot be tied, since an old factor acting on one acts trivially on the other. For fixed $I$, an identification between two copies must fix all the old factors there elementwise because $M$ contains the diagonal $T_A$. Hence the identification is the identity. For an original factor this is immediate. For a genuinely enlarged alphabet the alternating group has degree greater than six, so its automorphisms are given by alphabet permutations. Centralizing the old transitive product on that alphabet forces the identity by Section 1.

In particular $M$ contains the parallel action of every $D_I$, by multiplying the corresponding untwisted diagonal copies. Test 1 therefore forces each to be just an original factor. For a fixed such factor $T_i$, the parts on which the diagonal copies act form a partition of $\Omega_B$ invariant under $T_B$, since $T_B$ normalizes $K$ and centralizes the diagonal $T_A$. By the partition property it is agreement on some coordinates in $B$. If any coordinate $j$ is used, multiplying the diagonal copies over the parts with $j$ fixed at $\delta_j$ gives $T_{i\mid j}$, contrary to Test 2. Thus each diagonal is over all fibers. We have proved $M=T_A$ diagonally.

### Splitting the action

Now $M$ is the socle of $K$. It is normal and a product of simple groups, with conjugation by $K$ permuting the factors. The products over factor orbits are minimal normal subgroups. Any further minimal normal subgroup would centralize $M$, impossible since $K$ acts within fibers and $T_A$ has trivial centralizer on each. Thus $M$ is characteristic in $K$ and normal in $G$.

A permutation normalizing this diagonal $T_A$ permutes its orbits, the fibers. On the copies of $\Omega_A$ it must induce the same conjugation of $T_A$ on every fiber. Triviality of the centralizer forces identical internal maps. Hence
$$
G\le W_A\times S_{\Omega_B},
$$
where $W_A$ is the product normalizer on the first set of coordinates.

Let $G_B$ be the image on $\Omega_B$. It contains $T_B$. The subgroup $K_B=G\cap S_{\Omega_B}$ acting trivially on $\Omega_A$ is normal in $G_B$ and also contains $T_B$. Every excluded group $V$ of Tests 1–2 on $B$ is simple and is normalized but not centralized by at least one of its involved factors $T_i$. If $V\le G_B$, then $V\cap K_B$ contains the nontrivial commutator subgroup $[V,T_i]$. It is normal in $V$, so $V\le K_B$, violating the original tests. Thus $G_B$ passes both tests. By induction $G_B\le W_B$. This finishes the overgroup proof.

## 3. The unique computation

If $T\le G\le W$ then $T$ is the socle of $G$. Indeed, as in Section 2, the products over factor orbits are minimal normal and the centralizer is trivial. The degrees and orbit sizes of its simple factors determine all the types. Any two identifications with the same sorted list of types differ by $W$ by the normalizer assertion.

Guess the sorted parameter list and the point identification in a fixed encoding. Test sizes and the fixed fraction inequalities. Check that the identification is lexicographically least under postcomposition by $W$, using [permutation group operations](https://doi.org/10.1109/SFCS.1980.34) to minimize point images successively in a coset. Check $T\le G$ on generators and perform Tests 1–2. No generators of $G$ have been assumed. The overgroup theorem forces the guessed geometry and hence gives UP recognition.

### Exact generators with only membership

In the identified coordinates $G/T$ lies in
$$
C_2^r\rtimes \prod_\tau S_{r_\tau},
$$
where $r_\tau$ counts the occurrences of type $\tau$. Membership in the projected coordinate permutation group $P$ is polynomial-time testable by trying all $2^r\le n$ sign choices and one lift per choice. This suffices since the remaining ambiguity is in $T$.

For primitive $G$ there is just one type and $P$ must be transitive. These two conditions are also sufficient, by the invariant partition description. Apply the [transitive overgroup list](TransitiveOvergroups.md) to recover $P$ in UP with this condition, since $r\le\log_5 n$. Lift its generators by the same sign trials and include all successful signs above the identity, together with $T$. This proves unambiguous recovery for every primitive group having an element of order three fixing more than $5/14$ of the points. The existence of such an element needs no independent guess by Section 1.

More generally let $a_\tau$ be the number of $P$-orbits of coordinates of type $\tau$. For any fixed $C$, one can impose the condition
$$
\sum_\tau a_\tau\log_2(a_\tau+1)\le C\log_2(n+2)
$$
and obtain exact generators in the unique computation. Take $C$ a nonnegative integer so the test can use integer products. Guess $P$ by its canonical stabilizer table and check inclusion and the bound. Use the [several-orbit argument](SeveralOrbits.md) inside the displayed product of symmetric groups on types. The only change is to partition candidate orbits into larger orbits separately within each type, since all actual overgroups under consideration preserve types. For a type with $r_\tau$ positions the transitive-list work on its pieces costs $2^{O(r_\tau+a_\tau\log(a_\tau+1))}$ by the same estimate as there. The subdirect-product step over **all** the pieces still costs $2^{O(r)}$. Thus exactness is checked in polynomial time. Recover $G$ by lifts as above.

Accordingly an isomorphism problem with such a projected source group and polynomial-time realizability of prescribed point bijections has a positive comparison language in UP with either of these exact-recovery conditions on the source. Guess a realizable bijection and verify that it is least under right composition by the recovered group. All realizable bijections form one coset. The proof imposes no condition on the pointwise kernel.

### Exact generators for nested values with arbitrary coordinate action

For an explicit nested value of sets and tuples, possibly shared subvalues, [the nested-object algorithm](NestedMotion.md) gives $G\cap W$ and a canonical $W$-image as soon as $T$ fixes the value. We detail the adaptations to the wider parameters so that this application has no orbit bound.

For an object of length $N$, every reachable subvalue $X$ has $[T:T_X]\le N$ since every translate occurs in the object. In coordinate $i$ take the maximal bulk of more than $3m_i/4$ letters on which the full alternating group acting alone fixes $X$, or the empty set if absent. For $m_i<7$ always use the empty set, so every nonempty bulk has at least five letters. The total number of letters outside the bulks is $O(r+\log N)$. Indeed the two filtrations in Section 2 of the nested-object argument have products of successive indices both equal to $[T:T_X]$ even for different factors. For each sufficiently large $m_i$ its letter bound uses only the two indices at that coordinate. All bounded degrees cost $O(r)$ in total. The bulks are found using three-cycle membership and transform equivariantly under $W$.

Standardize the family by sorting sizes **within each type** and using suffixes in the respective letter orders. The preserving group modulo the independent alternating groups on the bulks acts on $O(r+\log N)$ marks, retaining coordinates, exposed letters and sign pairs per nonempty bulk. This is the same quotient as for equal alphabets with the added type restriction. The coloring of marks recording a parent profile on a child uses only the size of each intersection with the child's bulk and membership bits on the other letters. Alternating groups on the nonempty bulks are transitive on subsets of any prescribed size, so the color test and adjusted lifts still give exactly the transported profiles and their stabilizers. Two standardized profiles in the same orbit can be aligned by sorting within each type. The root point used for individual point atoms now takes the first $k_i$ letters in coordinate $i$.

With these changes the remaining induction in Sections 3–4 of the cited construction applies directly. Each set of children is a union of orbits of the alternating groups on the parent's bulks. Each tuple position is fixed by those groups. A child's canonical image under the parent's profile stabilizer and the projected coset carrying it there distinguish exactly its bulk orbit. Thus the same singly exponential canonization on marks recovers both the parent image and its stabilizer. The cost stays polynomial since $r\le\log_5 n$. The subgroup-label extension there also applies when all labels lie in the intrinsic $W$, since its proof uses only simplicity of nonempty bulk alternating groups and preservation of equal-size profiles.

The resulting canonical value together with the sorted parameters determines the isomorphism class. For these explicit structures both comparison with the source condition and nonisomorphism with the condition on both inputs are therefore in UP, without restricting the coordinate permutation group.

## 4. Scope

For example take words on alphabets of sizes seven and eleven, with any positive number of coordinates of each type. Record the Hamming graph and distinguish edges by the size of the changed alphabet. Its full group is the product of the two wreath products in the theorem. Indeed the maximal cliques are the coordinate lines, and opposite edges of chordless squares identify parallel lines, since varying any other coordinate gives such a square. A line direction must therefore go to a direction of the same type. Fixing directions forces each output letter to depend only on the corresponding input letter. This action is imprimitive. A three-cycle on seven letters fixes only $4/7$ of the points but still meets the present threshold.

The overgroup tests use the product action on the explicitly listed points. They do not handle arbitrary actions of the same abstract simple groups, such as an alternating group acting on long ordered tuples of distinct letters. Nor is the existence of a qualifying projection on general graph or tensor instances asserted.
