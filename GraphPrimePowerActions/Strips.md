# Conjugating products of quasisimple diagonal subgroups

Let $V=\bigoplus_{i=1}^t V_i$ be a known decomposition over $\mathbb F_p$, with $n_i=|V_i|=p^{d_i}$ and $n=|V|=\prod_i n_i$. Suppose the projected groups $D_i\le\mathrm{GL}(V_i)$ are quasisimple groups with the natural actions, including repetitions, of [Large, Section 1](Large.md). In particular
$$
                \dim_{\mathbb F_p}\operatorname{End}_{D_i}(V_i)\le 2d_i .
$$
Use a second such system on $V'$ with groups $D_i'$ and fix a matching of the summands. Renumber the target using that matching. Reject unequal matched dimensions.

**Lemma.** Suppose $B\le\prod_i D_i$ and $B'\le\prod_i D_i'$ are given perfect subgroups projecting onto every factor. In deterministic polynomial time in $n$ and the input size one can list representatives modulo $B$ of all linear bijections $f:V\to V'$ taking each $V_i$ to $V_i'$ and conjugating $B$ onto $B'$. Thus the set of such maps is explicitly given as a polynomial list of cosets $fB$, possibly empty.

The lemma applies to any fixed matching. All matchings can be tried if $t!$ is polynomially bounded in $n$, in particular for $t$ bounded by a fixed constant. The groups themselves can have superpolynomial order. Throughout, use [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0) for permutation group operations on the vector sets.

## 1. The subgroups arising from a permuted decomposition

Suppose $K\le\mathrm{GL}(V)$ permutes equal summands transitively. Write $L_i$ for the group induced by the stabilizer of $V_i$. Suppose $D_i\trianglelefteq L_i$ are as above with
$$
                 [L_i:D_i]\le n_i^5,\qquad |D_i/Z(D_i)|>n^{10}.
$$
They are carried into one another by $K$. Indeed a quasisimple subgroup of this size has no nontrivial image in a quotient of order at most $n_i^5$, since each proper normal subgroup of a quasisimple group is central. Comparing the transported group with the target group in both directions proves equality. Put
$$
           A=K\cap\prod_iD_i,\qquad B=[A,A].
$$
These are normal in $K$, and $[K:A]\le t!\prod_i n_i^5=t!n^5$ by the kernel of the action on the summands. This is smaller than every $|D_i/Z(D_i)|$. In fact $n^{10}<|D_i|\le p^{d_i^2}$ gives $d_i>10t$, so $t!<n$. The projection of $A$ into $L_i$ is normal, lies in $D_i$, and has index in $L_i$ at most $[K:A]$. If it were proper in $D_i$ it would be central there, contradicting the bound. Thus $A$ projects onto every $D_i$. The same holds for $B$ by perfectness of each $D_i$.

If only $K$ and the system are supplied, extract the $D_i$ as in [Large, Section 2](Large.md). To obtain $A$, first take the kernel of the summand permutation action. Within this kernel impose the separate conditions that the projection lies in $D_i$, one at a time. Stabilize the identity coset in the action on $L_i/D_i$ using that projection. The cosets are enumerable by traversal since the index is polynomial. This avoids arbitrary subgroup intersections. Compute the derived group by normal closure of commutators.

## 2. The simple quotients and the centers

We give the subdirect product argument, often called Scott's lemma, and the additional step for centers. Let $A$ be any subgroup projecting onto every $D_i$. The image $\bar A$ modulo all the centers is a subdirect subgroup of the product of nonabelian simple groups $S_i=D_i/Z(D_i)$. It is a product of full diagonal subgroups on disjoint parts of the coordinate set, allowing arbitrary isomorphisms within each part. Indeed project away the last coordinate and induct. The kernel in that coordinate is normal in the entire simple group there. A full kernel splits off a new factor. A trivial kernel expresses the last coordinate as a surjective homomorphism from the preceding product of simple groups. Exactly one factor maps onto it, by normality and commutation of the images, and the map of that factor is an isomorphism.

Call each part of the resulting partition a strip support. We have $A=[A,A]Z(A)$ because $\bar A$ is perfect and the projection kernel is central. Hence $B=[A,A]$ is itself perfect. For each support $I$ take the preimage $A_I$ in $A$ of the corresponding simple diagonal subgroup, with other simple coordinates trivial. Distinct $A_I$ commute, since on every coordinate one of the two projections is central. Together they generate $A$. Thus
$$
                            B=\prod_I B_I,\qquad B_I=[A_I,A_I].
$$
Each $B_I$ is trivial off $I$ because the other projections of $A_I$ are central, so the product is direct. Each $B_I$ is perfect by the same central kernel argument, surjects onto every $D_i$ in $I$, and is quasisimple. In particular the kernel on any one coordinate of $I$ is central in $B_I$, since triviality there implies triviality in the entire diagonal simple image. This does not require the quasisimple groups on a support to have identical centers.

For the lemma one can take $A=B$ since the given subgroup is perfect. Compute the supports from $B$ by testing every two-coordinate projection. It is the whole product if the indices are on different supports and is proper otherwise, by the simple diagonal description. Compare orders to decide this. Obtain generators for $B_I$ by restricting generators of $B$ to $I$ and making the other coordinates trivial, valid by the direct product assertion. Perform the same operations for $B'$. The proposed matching must identify the two support partitions.


## 3. Fixing a single coordinate per support

For each support $I$ choose a distinguished coordinate $i$. By [Large, Sections 3–4](Large.md) list the linear conjugators $V_i\to V_i'$ between $D_i$ and $D_i'$ modulo $D_i$. Only the projected groups are needed there. Their field choices, multiplicity actions, and possible natural-module coordinates are handled by those procedures. Check conjugation and discard duplicates if desired. The list has length $n_i^{O(1)}$ with absolute constants.

Choose one such representative $c_i$ per support. Every sought map occurs, modulo $B$, with exactly these distinguished components for some choice. Indeed, in each support precompose by an element of $B_I$ lifting the required change in $D_i$. The lifts can be made independently because the supports are disjoint. No separate adjustment is prescribed at the other coordinates.

For each $I$ we next determine the images of generators of $B_I$ forced by this choice. Use a generating set consisting of individual commutators $[x,y]$ in $B_I$, retaining the pair $(x,y)$ for each generator. To find one, take the commutators of the original generators and form their normal closure in $B_I$. This is the derived group, hence $B_I$. When adding a conjugate of a retained commutator, store the conjugated pair. Discard elements already generated using membership tests, and continue until the subgroup is invariant under every original generator. This is polynomial since each strict adjunction at least doubles the order. There is no need to express an arbitrary given element as one commutator.

For a retained pair $(x,y)$ let $x_i,y_i$ denote its projections. Find any lifts $\tilde x,\tilde y\in B'_I$ with distinguished projections
$$
                         c_i x_i c_i^{-1},\qquad c_i y_i c_i^{-1}.
$$
Such lifts exist by surjectivity. For instance, prescribe the images of a basis in $V_i'$ one vector at a time within the current coset of $B'_I$. Each step is a point transporter followed by a stabilizer in an explicit permutation action. Since the action is linear, the resulting projection is exactly the prescribed matrix.

All choices give the same element
$$
                              z=[\tilde x,\tilde y],
$$
because the kernel on the distinguished coordinate is central. In any desired conjugation with that component $c_i$, the images of $x,y$ are particular lifts in $B'_I$, so $[x,y]$ must map to $z$. This is where it matters that the generators are actual commutators with known arguments. The central ambiguity of a lift of $[x,y]$ alone would give no such conclusion.

## 4. Intertwining on the other summands

At each other $j\in I$ solve for a prime-linear map $u_j:V_j\to V_j'$ using the equations
$$
                       u_j [x,y]_j = z_j u_j
$$
for every retained pair and the corresponding forced image. Any genuine conjugator gives an invertible solution. If there exists one invertible solution $u$, the whole solution space equals
$$
                         u\,\operatorname{End}_{D_j}(V_j).
$$
Indeed dividing on the left by $u$ leaves precisely the maps commuting with a generating set for the projection of $B_I$, namely $D_j$. Reject this choice if the dimension exceeds $2d_j$. Otherwise enumerate all solutions and retain only the invertible ones. This also handles inconsistent prescriptions of images, since it makes no presumption that the forced values define a homomorphism.

Assemble all resulting direct sums with the prescribed $c_i$ on the distinguished coordinates. Check that each conjugates $B$ onto $B'$ by two generator containment tests. Duplicates modulo $B$ are removed by testing membership of $f^{-1}g$ in $B$. The preceding argument proves that every needed coset remains. Across all distinguished coordinates the product of list sizes is at most $\prod_i n_i^{O(1)}\le n^{O(1)}$, and the product on the other coordinates is at most $\prod_j p^{2d_j}\le n^2$. Generator lists may be compressed beforehand. Thus even the product enumeration takes polynomial time. This proves the lemma.

For example if a comparison is required to conjugate $K$ onto $K'$ and transport an input structure preserved by $K$, these further tests are constant on each coset $fB$ because $B\le K$. Where the matching identifies the local groups, it transports the distinguished $D_i$ by their order gap, so every such comparison necessarily carries $B$ to $B'$. In the self-comparison one can likewise test the representatives for additional symmetries whenever $B$ is already known to preserve the input.

