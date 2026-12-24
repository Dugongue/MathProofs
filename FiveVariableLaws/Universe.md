# Five names for the global membership relation

For a graph, an edge orbit means an orbit of unordered edges under its full automorphism group. The issue with a local interpretation at a temporary origin is how to compare codes given at unrelated origins. [Theorem 2](Cayley.md) makes this comparison possible even when **four free endpoints** are already present.

### Theorem 19. The universe on edge orbits, globally in five names

In ZF there is a parameter-free definable class graph, a Cayley graph of an elementary abelian 2-group, triangle-free of diameter two and chromatic number four with 3-extension, with the following properties.

* A definable family of edges modulo automorphism is a copy of $`(V,\in)`$. Each class has a representative at every vertex. The domain, equality and membership formulas each use at most five variable names, including the free endpoint names.
* Every parameter-free set-theoretic formula with at most two free variables has an effective five-name graph translation on arbitrary representatives. There is no restriction on the number of bound variables in the original formula. Conversely graph formulas translate into set theory by definition.
* Four-name sentences have a decidable theory. In particular the width for the translations of sentences is sharp.

The class assertions can be read schematically in ZF. The automorphisms witnessing equality below are definable with set parameters. For all automorphisms in a class theory with replacement for class functions the same orbit statement holds. No truth predicate for the ambient universe is assumed.

**A label graph without membership between atoms.** Take all sets as atom labels, treated as points without structure. Make three disjoint kinds of leaves for a point, a set of points and a set of ordered pairs of points. Include all finite ordered binary trees over these leaves. Each internal tree has its two child projections and is colored positive just in the cases
```math
(a,U)\text{ with }a\in U,\qquad ((a,b),W)\text{ with }(a,b)\in W
```
with the indicated leaf sorts. Give other internal trees their own color. Use a simple graph $`X`$ on these tree vertices with a private length-three path for each projection to a child. Give the two internal positions on each of the two kinds of path four distinct additional colors. Encode the nine colors by attaching pendant paths of lengths $`1,2,j+2`$ for color $`j`$, numbered from one. As in [Theorem 5](Logic.md), core, colors and both projections are definable with four names. A repeated child still uses two private paths. Every permutation of points supported on a set extends to the graph by transport of sets, relations, trees and private positions.

**Coding sets.** In the three-sorted language of the leaves use equality and the two application predicates. A code is a triple $`(U,E,r)`$ with $`r\in U`$, $`E\subseteq U^2`$, writing $`uEv`$ for a child of $`v`$. Require distinct points to have distinct sets of children, every nonempty subset of $`U`$ to have an $`E`$-minimal member, and every subset containing the root and closed under children to equal $`U`$. These are formulas since all subsets are available. Represent the triple by the tree $`((U,E),r)`$.

Well-founded recursion gives $`c(v)=\{c(u):uEv\}`$. Induction on rank shows that equal values force the same children and hence the same point. The image is transitive and every point is reached by a finite descent from the root, by the last condition. Thus it is the transitive closure of the singleton of $`c(r)`$. Every set is obtained by using that very closure with membership, taking its elements as point labels. Two codes have equal values precisely when there is a rooted isomorphism, expressible using a relation leaf. Membership means rooted isomorphism to the descendants of a child of the other root, including that child. Descendants are the intersection of the child-closed subsets containing the specified point. These arguments give the usual collapse proof directly. In particular any set formula can be read in the three sorts by relativizing quantifiers to triples and using these tests.

**Four names on trees.** We give the syntax detail needed for free codes. Store any finite assignment as a tree with its variables at fixed addresses. A new bound leaf extends the assignment by pairing it on the left of the old tree. Finite paths of projections from the assignment to an address are binary tests using three names apart from the local projection definitions. To evaluate a term built from these addresses and pairing, use a binary formula $`V_t(a,z)`$ with assignment $`a`$ and value $`z`$. At a pair of terms use
```math
V_{(s,t)}(a,z)\ \longleftrightarrow\
\exists u\,(\operatorname{Left}(z,u)\land V_s(a,u))
\land
\exists u\,(\operatorname{Right}(z,u)\land V_t(a,u)).
```
Tree uniqueness proves correctness. Equality of terms uses a common value, and application tests positivity of the appropriate term. A leaf quantifier asks for an extension whose right child is the former assignment and whose left child has the required sort, then tests the body there. Every test uses at most four names after local expansion. For one free code start at that code after checking the tree shape and leaf sorts. For two start by quantifying their ordered pair tree and checking the two projections separately. For sentences start at any leaf as an unused tail. The locations of all three components of each free triple are fixed addresses. This proves the four-name bound with free code arguments as well as for sentences.

**Transport.** Apply the free construction of Theorem 3 to $`X`$. All its ingredients are set-coded, using finite subsets for the binary space. The support and axis proofs work for classes since every fresh choice there avoids only finitely many points or values. For an actual matching-graph edge take its ordered pair of indices $`(x,y)`$ and require that $`y`$ is a $`U`$ label in the local copy at $`x`$ representing a valid code tree. This depends only on the displacement and is unchanged by reversing the edge, since the group has exponent two. At any vertex the prescribed diagonal step with a side and bit change gives the desired representative.

Given two such edges with indices $`(x,y),(u,v)`$, quantify one $`w`$ with $`Q_4(x,w,u,v)`$ and require $`(x,w)`$ to be a diagonal pair. Test the two-code formula locally at $`x`$ on $`y,w`$. The transport test uses five names. The local test uses four names plus $`x`$, locally rebinding $`u,v`$. Thus the combined formula needs exactly the available five slots. There is no simultaneous quantification of two transported pairs. This also works for equality and membership. Single-code and sentence tests use the local construction directly.

Every automorphism preserves the interpreted equality and membership structure, hence acts trivially on its quotient by set induction and extensionality. Conversely a rooted isomorphism of two codes is a bijection of their point domains. Extend it to a permutation of all points by first swapping the source with a disjoint fresh copy and then swapping the copy with the target according to the given map. Fresh rank tags supply the copy even for overlapping domains, without choice. The permutation carries the code tree to the other exactly. Functoriality lifts it to the graph. Translation then matches the starting vertices and hence the other endpoints since the side and bit differences are fixed. This proves the orbit assertion.

Finally the [support lemma](Base.md) decides four-name sentences, whereas the five-name translation includes arithmetic truth by the usual definitions of the natural numbers and arithmetic in set theory. Arithmetic truth is undecidable by diagonalization. The translations apply one formula at a time. $`\square`$

### Theorem 20. Optimal set-sized realizations

In ZFC, for every infinite cardinal $`\kappa`$, there is a graph of order $`2^\kappa`$ with all the geometric properties of Theorem 19 interpreting
```math
(H_{\kappa^+},\in)
```
on edge orbits, with the same five-name bounds on global relations and formula translations. This cardinality is least possible for **any** graph interpreting that structure by a quotient of tuples of fixed finite length. In addition a computably presentable countable graph of the same geometric kind interprets the hereditarily finite sets on edge orbits. Its five-name and full theories both have exactly the degree of true first-order arithmetic.

**Proof.** Take a set $`I`$ of $`\kappa`$ points and all subsets and binary relations on it. Modify the validity test on a code by requiring a bijection from the whole point sort onto the complement of its domain, witnessed by a relation leaf. Every set with transitive closure of its singleton of size at most $`\kappa`$ admits such a code, using one half of a partition of $`I`$ into two sets of size $`\kappa`$. Conversely the collapse has that size bound. For equal values the isomorphism of the domains now extends to a permutation by matching complements. Without the extra condition a code using all the points could fail to lie in the orbit of a code with spare points. All other arguments of Theorem 19 apply with this modified guard, including relativization of each quantifier.

There are $`2^\kappa`$ leaves, and finite trees, the path operations, finite subsets and finite products preserve this infinite cardinal. Conversely every subset of $`\kappa`$ is hereditarily of size at most $`\kappa`$. Thus the interpreted domain has at least $`2^\kappa`$ elements. An infinite graph of order $`\lambda`$ has just $`\lambda`$ tuples of any fixed positive finite length, proving optimality.

For the countable variant use the natural numbers as points and only finite sets and finite relations as leaves. Drop the complement condition. Every needed subset of a code domain and every needed isomorphism is finite, and a bijection of finite domains extends by the two swaps. The collapse gives exactly the hereditarily finite sets. All vertices and edges have decidable finite descriptions by the explicit tree, tag and finite subset rules. Enumerate the valid descriptions without repetitions to obtain a computable presentation.

In the hereditarily finite sets, ordinals are definable as transitive sets of transitive sets linearly ordered by membership. They are precisely the finite ordinals. Addition and multiplication are definable by bijections to tagged disjoint unions and Cartesian products, since every required finite function is present. Thus arithmetic truth reduces to five-name truth. Conversely in the computable presentation equality and adjacency are arithmetically definable, for example by finite computation histories of their deciding relations. Replacing the atoms gives a uniform translation of full graph truth to arithmetic truth. $`\square`$

### Sharpness on free endpoints

For the edge domains of both theorems, **each** of global equality and global membership individually requires at least five names. Indeed represent the first code by a row of bit zero at index zero and a column of bit one at its diagonal step $`a`$. Represent the second by a row of bit zero at index $`t`$ and a column of bit one at $`t+b`$, where $`b`$ is its step. Choose $`t`$ so that both $`t+a`$ and $`t+b`$ have four distinct nonzero coordinates, possible by the fresh-coordinate argument of Theorem 1. Both cross incidences are zero and the same-side indices are distinct. The induced ordered pattern is exactly two disjoint edges for **any** two chosen codes, including a repeated code. Every four-name formula on these endpoints depends only on that pattern by the support lemma. Equality and membership each take both truth values on it.
