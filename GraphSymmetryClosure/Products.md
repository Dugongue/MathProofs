# Hidden cells carrying a product of alternating actions

We give a sufficient condition for unambiguous graph comparison, including exact counts and canonical images. The large permutation action here is **on the cells**. The comparisons inside different cells can obey arbitrary joint constraints imposed by the input. We use neither a transitive subgroup given in advance nor a promise of transitivity on vertices.

## 1. Statement

Use a finite graph with named vertex colors, or a fixed list of explicit relations of bounded arity on a common vertex set. One vertex color suffices for an uncolored graph. Let $N$ be the input length and $G$ its automorphism group. Fix the intended number $m$ of cells, supplied or given by a common polynomial-time invariant rule. Let $d\ge5$ be an integer with $\log d=O(\sqrt{\log(N+2)})$. All logarithms are binary.

**Theorem 1.** Suppose some $G$-invariant partition into $m$ nonempty cells has the following properties.

* Each vertex color $\chi$ occurs $b_\chi$ times in every cell, with $b_\chi\le d$.
* In some identification of the cells with $\Omega^j$, where $\Omega=\binom{[a]}{k}$, the induced group $P$ satisfies
$$
        A_a^j\ \le\ P\ \le\ S_a^j\rtimes S_j,
        \qquad a\ge7,\quad 1\le k<a/2,\quad
        a-k>\max_\chi b_\chi,\quad j\ge1 .
$$
Here $A_a$ and $S_a$ act on subsets by permuting the letters. The rightmost group acts by independent letter changes and permutations of the $j$ positions.

There is a polynomial-time transducer with exactly one successful word on this promise. It recovers the partition, the product coordinates up to independent letter and position permutations, the entire group $G$ and a canonical representative with a witnessing map. For two promised inputs with the same prescribed $m$ the full comparison coset, including the empty case, and the exact count have such a transducer. In particular comparison belongs to promise $\mathrm{UP}\cap\mathrm{coUP}$ on the two-input promise. The source promise alone gives promise $\mathrm{UP}$ for comparison with arbitrary targets.

Only $m$ and the width bound need to be fixed. In particular $a,k,j$, the partition and all generators are hidden. The theorem does not require $P$ primitive. Every uncolored fixed-width instance uses $m=n/b$ for the fixed width $b$ and vertex count $n$. With named colors the total width can be arbitrarily large. If the occupancies have gcd one, $m$ is the gcd of the color class sizes. These are ways of specifying $m$, not tests for the promise.

### Inputs from the literature

For $u\ge5$ use $\widehat\Gamma_u$ for the groups all of whose composition factors embed in $S_u$, including cyclic factors. We use the string results of [Xuda Ye, *Graph Canonical Labeling at Bounded Maximum Degree is FPT*, Chapters 1, 2 and 22](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf), including the prescribed-target bound from [Ye, Chu and Lin, Corollary 24.12](https://xuda-ye-math.github.io/Graph-Isomorphism/Paper/main.pdf). For a permutation group in $\widehat\Gamma_u$ acting on an explicit polynomial-size domain, the canonical string, a map to it and full stabilizer generators cost $(2^{O(\log^2(u+2))} N)^{O(1)}$ in the sizes here. We use the cited manuscript results as inputs. For a fixed upper bound on both $d$ and $j$, ordinary comparison with stabilizers also follows from [Luks's bounded-factor algorithm](https://doi.org/10.1016/0022-0000(82)90009-5).

Relations are strings on tagged ordered tuple domains. To test whether a given cell permutation lifts to a comparison, choose any bijection respecting the cell prescription and vertex colors, or reject if none exists. The remaining action is by the product of symmetric groups inside the cell-color intersections. It belongs to $\widehat\Gamma_d$ by closure under sections, products and extensions. Transport the full input string, including every cross-cell relation. The answer supplies an actual lift or proves that none exists. Within-cell choices are never assumed independent after this test.

The approach differs from recovering the kernel of an action on blocks as in [Products](../GraphActionsBeyondPrimitivity/Products.md). The case $j=k=1$ is closely related to the two-matrix result of [Orbits, Section 1](../GraphOrbitCertificates/Orbits.md). The underlying group theory concerns invariant Cartesian decompositions, studied for instance by [Baddeley, Praeger and Schneider](https://arxiv.org/abs/math/0312352). We give the needed containment argument below. We make no priority claim.

## 2. A trial and its incidence with the true cells

Guess a partition into $m$ cells and coordinates
$$
                   \Delta^s,\qquad \Delta=\binom{[c]}{q},
$$
with $c,q,s$ satisfying the same numerical conditions as $a,k,j$, respectively. Check the color occupancies. Require that the independent alternating groups $A_c^s$ lift on the guessed cells. Test one coordinate at a time on generators, for instance all 3-cycles of the letters. Since the liftable permutations are a subgroup, these tests suffice. They require no coherent choice of lifts or section of the group extension.

**Lemma 2.** On the promise every such trial uses the true partition.

**Proof.** Denote the guessed cells by $\mathcal C$ and the true cells by $\mathcal B$. Fix an occurring color $\chi$. For every $B\in\mathcal B$ take its support on $\mathcal C$, namely the cells containing at least one of its vertices of color $\chi$. Each support has size at most $b_\chi$ and each $C\in\mathcal C$ lies in at most $b_\chi$ distinct supports. The family of supports is invariant under $A_c^s$ because all these permutations lift and every lift preserves $\mathcal B$.

Suppose one support through $C$ also contains $C'\ne C$. In a coordinate on which they differ, let $A_{c-q}$ permute the complement of the subset at $C$, fixing all other letters and coordinates. It fixes $C$ and hence acts on the at most $b_\chi$ supports through $C$. If $c-q\ge5$, this action is trivial by simplicity and $(c-q)!/2>b_\chi!$. The orbit of $C'$ under the same group has at least $c-q$ elements, since its subset in that coordinate contains between one and $q<c-q$ outside letters. This contradicts the support bound.

There is one small case. When $c-q=4$, necessarily $c=7,q=3$. Here $b_\chi\le3$. On the at most three supports through $C$, the normal Klein four subgroup of $A_4$ acts trivially, since a homomorphism $A_4\to S_3$ kills that subgroup. Its orbit on a set of one or three outside letters has size four, and on a pair has size two. In the latter case, use instead the full product of $A_4$ on the outside letters and $A_3$ on the inside letters. This subgroup fixes $C$ and gives $C'$ at least $6\cdot3=18$ images by varying its outside pair and inside singleton. The union of the supports through $C$ has at most $1+3(3-1)=7$ elements, a contradiction.

Consequently every support is a singleton. Equal occupancy gives a bijection from $\mathcal C$ to $\mathcal B$ for each color. Each such bijection intertwines the two cell actions of the subgroup of $G$ preserving $\mathcal C$. Two bijections differ by a permutation centralizing $A_c^s$ on $\mathcal C$. This centralizer is trivial. A point stabilizer in $A_c^s$ fixes just that point, since the letter stabilizer of a $q$-subset acts transitively on the subset and on its larger complement. A commuting permutation must therefore fix each point. Thus all the bijections agree, proving the lemma. $\square$

## 3. Containment between product actions

The cell set, now common, has two coordinate systems. In the guessed system we know $A_c^s$ acts. Every one of its permutations, expressed in the true system, lies in $S_a^j\rtimes S_j$.

**Lemma 3.** Each true coordinate is obtained by grouping some nonempty set of guessed coordinates and applying a bijection of alphabets from their product to $\Omega$. The groups of coordinates partition $[s]$. If $k\ge2$, all the groups are singletons, $c=a$, $q=k$, and the identifications are induced by letter bijections.

**Proof.** A 3-cycle of the letters in one guessed coordinate fixes a fraction
$$
     \frac{\binom{c-3}{q}+\binom{c-3}{q-3}}{\binom c q}
          =1-\frac{3q(c-q)}{c(c-1)}\ \ge\ \frac17
$$
of the cell set. The bound follows from $q(c-q)\le(c^2-1)/4$ and $c\ge7$. If its action on the true positions were nontrivial it would have a cycle of length three on those positions. The first entry on this cycle determines the other two in any fixed point, even with alphabet changes, so the fixed fraction would be at most $|\Omega|^{-2}\le1/49$. Thus $A_c^s$ fixes all true positions, regardless of their number.

Any $A_c^s$-invariant equivalence on $\Delta^s$ is equality on some coordinate subset. Here are details. The stabilizer $L$ of a letter subset $Q$ in $A_c$ is maximal and self-normalizing. To see maximality, a larger subgroup contains the stabilizer also of another $q$-subset $Q'$. The two alternating groups on the complements, each of size greater than $c/2$ in **letter count**, generate the alternating group on their union. In general the alternating groups on two intersecting sets of at least four letters generate the one on the union. With two common letters use a 3-cycle on them and any new letter and conjugate by the first alternating group. With just one common letter conjugate a 3-cycle using the common letter and two new letters by an element moving that common letter inside the first set. The resulting triples give two overlapping copies of the second alternating group with at least two letters in common, after which the preceding argument applies. The union of the two complements includes a letter in $Q$. Conjugating further by $L$, which is transitive on $Q$, gives $A_c$. Self-normalization follows since $Q$ is the unique fixed $q$-subset of $L$.

At a constant tuple of subsets $Q$, the stabilizer of its equivalence class contains $L^s$. If the projection in one coordinate is larger than $L$, it is $A_c$. The intersection with that single coordinate group is normal in the projection and contains $L$, so the entire single group is present. Thus the class stabilizer is a product of full groups and copies of $L$. Its orbit of the chosen tuple is the whole equivalence class by invariance and transitivity. This proves the equivalence assertion.

Apply it to equality of each true coordinate. Each coordinate depends bijectively on the indicated guessed subtuple. Different subtuples must be disjoint since all combinations of true coordinate values occur. They cover $[s]$ by injectivity of the coordinate system.

Suppose $k\ge2$. For a true coordinate grouping $h$ guessed coordinates, $A_c^h$ embeds in $S_a$ and is transitive on the $k$-subsets of the $a$ letters. Indeed it acts faithfully on the grouped tuple, and the letter action on $k$-subsets is faithful. Hence it acts transitively on unordered pairs of letters. To verify this, color a pair by membership in one pair orbit. Every $k$-set has the same total of these indicators. For two letters $x,y$, subtract the counts on adjoining $x$ or $y$ to any $k-1$ of the other letters. All such sums of indicator differences vanish. Comparing sums differing by one entry shows that the differences are constant and therefore zero. All pairs have the same color.

This letter action is primitive since a nontrivial invariant partition would distinguish pairs. Each nontrivial normal direct factor is transitive. If two factors occur, one acts regularly since its point stabilizer commutes with the other transitive factor. The regular factor is normal. The order of its unique element carrying one letter to another is therefore invariant on unordered pairs, as reversal inverts the element. This contradicts pair transitivity since $A_c$ contains elements of orders two and three. Hence $h=1$.

Now $a\ge c$ by comparing group orders. The equality $\binom a k=\binom c q$ gives $k\le q$ by strict monotonicity up to the midpoint. The image of the subset $Q$ under the alphabet bijection is a $k$-subset of the $a$ letters. Its set stabilizer in $A_c$ contains the alternating group on the $c-q$ letters outside $Q$. This group fixes the $k$ letters individually because $c-q>k$. When $c-q\ge5$ use simplicity and orders. When $c-q=4$ and $k\le2$, $A_4$ has no quotient of order two. The remaining possibility $c=7$, $q=k=3$ gives $a=c$ immediately by the binomial equality. In that exceptional case the action on the seven letters is the natural one up to relabeling, since an index-two subgroup of $S_7$ is $A_7$ and all automorphisms of $A_7$ are induced by $S_7$ (see [Dixon and Mortimer, Chapter 8](https://doi.org/10.1007/978-1-4612-0731-3)).

Outside that exception the stabilizer of one of the $k$ letters is a maximal subgroup of $A_c$ by primitivity on the $a$ letters. It contains the alternating group on the $c-q$ outside letters. It is intransitive on the $c$ letters, since otherwise conjugating this alternating group would cover the letters by intersecting sets of size greater than $c/2$ and generate $A_c$. Its small orbit of size $v\le q$ therefore has set stabilizer equal to the subgroup by maximality. Consequently the action on the $a$ letters is equivalent to the action on $v$-subsets of the $c$ letters. For $v\ge2$ this contradicts pair transitivity by intersection sizes. Thus $v=1$, $a=c$, and $k=q$.

In all cases, after identifying the letters, the alphabet bijection commutes with $A_c$ on its $q$-subsets. It is the identity by the point stabilizer argument in Lemma 2. $\square$


## 4. Rejecting spurious coordinate systems

For each nonempty $U\subseteq[s]$ let the full alternating group on the alphabet $\Delta^U$ act on the specified subtuple, identically for all values of the remaining coordinates. Test if this action lifts, using all 3-cycles as in Section 2. There are at most $2^s\le m$ subsets and every alphabet has size at most $m$.

Require **failure** of the full lift for every $U$ with $|U|\ge2$, and also for every singleton if $q>1$.

The true coordinates pass. For two or more positions their joint alphabet has pairs at different Hamming distances. The full alternating group on this alphabet is transitive on ordered distinct pairs, whereas the true ambient group preserves Hamming distance of cell tuples. For a singleton with $k>1$ use the two different possible intersection sizes of pairs of distinct $k$-subsets in the varying position. The ambient group preserves the multiset of coordinate intersection sizes for a pair of tuples.

If $k\ge2$, Lemma 3 already shows that every successful coordinate system is the true one up to letter and position permutations. If $k=1$, every true position admits its full alternating group on its alphabet, which is the full alternating group on the subtuple of guessed positions identified in Lemma 3. The tests force that subtuple to be a singleton and $q=1$. Then $a=c$, and every alphabet identification is a letter identification. Thus all surviving coordinate systems belong to exactly one orbit under
$$
                         W=S_a^j\rtimes S_j.
$$

Use the given vertex order to order cells by their least vertices. Require the coordinate list in this order to be lexicographically first under $W$. This can be checked in polynomial time by taking successive point images of least possible value in the current coset, passing to the point stabilizer after each choice. The group has explicit generators on $m$ points. Use the usual [Furst–Hopcroft–Luks permutation algorithms](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). The true list can be adjusted to meet this rule, which does not change the lift tests. Encode the trial using unique representations, with fixed padding. Every check after the guess is deterministic. This proves existence and uniqueness of a successful word.

## 5. Completing the comparison and canonization

Assume the inputs satisfy the promise. Any isomorphism transports a true model to a true model, so it maps the recovered cells to the recovered cells by an element of $W$ in their respective coordinates. Reject inconsistent recovered parameters or color counts. Use the same numbered model on both sides, with the same internal ordering of color positions in each cell. Let $K$ be the group of all independent permutations within each cell-color intersection and lift a permutation of cells by preserving the internal indices.

Put $B=A_a^j$ and $D=(C_2)^j\rtimes S_j$ where each $C_2$ uses the same fixed transposition in its own alphabet of $a$ letters. Then
$$
             W=B\rtimes D,\qquad \mathcal L=K\rtimes D.
$$
Use the full string theorem on $\mathcal L$. The bound holds since $\mathcal L\in\widehat\Gamma_{\max(d,j,5)}$ and $j\le\log m$. Its generators depend only on the numbered domain and the parameters. This handles long products without enumerating $j!$ choices.

For a source structure $x$ in the common model, every cell permutation in $B$ has some lift in the stabilizer of $x$. This suffices to show
$$
                         (K\rtimes W)x=\mathcal L x .
$$
Indeed for a cell map written $d_0 b$ with $d_0\in D$, $b\in B$, precompose the original map with an automorphism lifting $b^{-1}$. The resulting map has cell action $d_0$ and gives exactly the same output. Hence canonizing by $\mathcal L$ gives a canonical image under all desired changes, even if the lifts of the base generators do not obey their relations. Use a fixed encoding of the recovered domain for this operation and transport the result to the standard ordered vertex set. Every image is reached by an actual vertex bijection. On a common promise domain equality implies isomorphism by composing the witnesses.

For any fixed comparison target, split the comparison set by the right factor $b$ in $d_0 b$. Right multiplication by one lift of $b$ bijects the piece with right factor one onto the piece indexed by $b$. Thus the count is
$$
                (a!/2)^j\,|\operatorname{Iso}_{\mathcal L}(x,y)|.
$$
Obtain the restricted comparison coset by the string theorem, including the empty answer. To generate the full source stabilizer, adjoin to the restricted source stabilizer one actual lift of each base generator, obtained in the initial tests. The same cancellation proves generation. This yields the full comparison coset from a single witness. With only the source promised one can instead guess the lexicographically first isomorphism modulo this full group and check minimality by successive images as in Section 4. This completes Theorem 1. $\square$

### Enlarging the width range for graphs

Keep $a-k>\max_\chi b_\chi$ and replace $b_\chi\le d$ by the following condition. On each true cell's induced colored graph, ordinary stable color refinement alternating with simultaneous splitting of all classes of size at most $d$ reaches singletons, starting with just the named colors. Require this check also for the trial cells. Then all the conclusions hold.

Indeed add one uniquely colored universal root inside the auxiliary copy of each induced graph. The refinement on the old vertices is unchanged. The rooted history result of [Ye, Chapter 24](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf) gives a canonical cell graph, a labeling and its full color-preserving group in $\widehat\Gamma_d$. For the group bound, every count refinement gives a subgroup on the preceding history and every simultaneous split adds a kernel contained in a product of symmetric groups of degree at most $d$. Delete the auxiliary root. The true cells have identical canonical forms by base transitivity. Require this in each trial and compare the forms across inputs. Work in these common internal labelings, replacing $K$ everywhere by the product of the canonical cell graph groups, using the same ordered generators on the common model. Any lift of a cell permutation must respect the internal graphs, and the remaining tuple test still imposes all external edges simultaneously. In Lemma 2 only the bound $b_\chi<a-k$ was needed for the true and trial parameters. The remainder of the proof is unchanged.

The hypotheses concern a hidden quotient containing the full product of alternating groups. No assertion for arbitrary primitive quotients or unrestricted graph isomorphism follows from this argument.

