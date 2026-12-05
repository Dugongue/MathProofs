# The space of solutions, including its computational degrees

Let $T\subseteq\mathbb N^{<\mathbb N}$ be any recursive rooted tree. For its input to the [periodic rank-three matrix](PeriodicGramCompletion.md), the space of **all** integral completions is computably homeomorphic to
$$
                        [T]\times\mathbb N^{\mathbb N}.
$$
The space of **all** marked homomorphisms from the fixed cyclic-cover group to the integral Heisenberg group at the corresponding input has the same computable homeomorphism type. The constructions and both directions are uniform in an index for a decider for $T$. Thus there is a computable homeomorphism between the full solution spaces of the two models for that input. This refines the equivalence of existence predicates.

Here $[T]$ denotes the infinite branches of $T$. Use the product of the discrete topologies for all integer entries, group-generator values and branch digits. A transformation is computable when each requested output coordinate can be calculated by a halting oracle algorithm reading the input coordinates. A computable map in these representations is continuous. The group is the kernel of the homomorphism onto $\mathbb Z$ specified in [the manifold construction](CoherentExtensions.md). A homomorphism is recorded by its values on the explicit countable kernel generating family, with the relators imposed.

## A general fact about fillings of an edge

Suppose the integer-labeled state path is known and a filling of each step is a member of a decidable set $W(u,v)$ of finite tuples of integers. Suppose each allowed pair has countably infinitely many fillings, the decidability test is uniform, and the global assignments are exactly a path and one such filling per step. Fix a computable bijection between the possible tuples of the fixed arity and natural numbers. For every allowed pair, enumerate the valid tuple codes in increasing order. The $k$-th valid code is computable from $u,v,k$ by search because there are infinitely many. For a supplied valid code its index is computed by counting valid smaller codes. No decision whether an *arbitrary* pair has any filling enters either algorithm.

Therefore a complete assignment is computably equivalent, in mutually inverse directions, to its state path and one unrestricted natural number at each step. This argument also works with finitely many computably distinguished tuple formats. A computable bijection $\mathbb N\cong\mathbb Z$ identifies the two-sided sequence of ranks with one element of Baire space. This proof gives a homeomorphism, including at inputs with no solutions, where both spaces are empty.

For a path through $s_e$ at time zero, its entire past is forced to be the feeder. Its first forward move must enter the machine root, since a countdown cannot be infinite. Its subsequent states have the unique first-acceptance records for each prefix. For a tree decider these records are recovered computably from its branch by simulating each terminating computation. Conversely reading the last digit of each ordinary state gives the branch. Thus the path coordinate itself is computably homeomorphic to $[T]$.

## Verifying the hypotheses in both realizations

**Integral matrices.** For fixed successive states $u,v$, take as the tuple the raw witnesses $(\mathbf w,h)$ in $F=(2h-1)P(u,v,\mathbf w)=0$. This is an explicitly decidable test on integer tuples. Every allowed pair has a witness $\mathbf w$ for $P=0$, and then every integer $h$ is valid. All other circuit wires are determined by evaluation. Given these tuples and a path, construct the vectors in the global standard frame by the triangular gate formulae. Each matrix entry is the dot product of two such vectors, so a request for an entry uses data from at most the blocks of the two vertices. Conversely reading the Gram entries against the three reference vertices of block zero recovers the coordinates of every vector. The linking pins force the same frame in every block. The first coordinate of each raw wire carrier reads its value. These operations are inverse on every completed matrix by the anchored minor identity. Empty entries between far-apart blocks contain no additional free information.

**Heisenberg homomorphisms.** For each layer take the tuple of the three integer coordinates of every local wire generator, omitting the common coefficients and the state variables already determined by the path. The block relators form a finite decidable test with the two endpoints fixed. Every true integral edge has infinitely many tuples, for example by varying the scalar $h$ and lifting the resulting gates with zero central coordinates. The kernel presentation in the manifold proof says that independent choices of valid tuples, together with the given path, determine exactly one homomorphism and exhaust all homomorphisms. Reading those generator values performs the inverse operation. The equality is for actual homomorphisms with marked generator images prescribed, without quotienting by conjugacy.

## Realizing degrees of witnesses

Taking the extra Baire coordinate constantly zero gives a computable embedding of $[T]$ into either solution space and a computable left inverse. The degrees of *individual* complete solutions in each model are exactly
$$
 \{\mathbf d\mid\text{some }b\in[T]\text{ satisfies }\deg_T(b)\leq\mathbf d\}.
$$
Indeed each solution computes a branch. Conversely, if a real $z$ of degree $\mathbf d$ computes a branch $b$, the pair $(b,z)$ has degree exactly $\mathbf d$. The computable homeomorphism preserves that degree in both directions. In particular, a tree with paths but no hyperarithmetical path yields an instance with global integral solutions but no hyperarithmetical integral solution in either model; every finite window still has a computably obtainable integral solution.

The conclusion applies to every effectively closed subset of Baire space, uniformly from an enumeration of its forbidden basic cylinders. Use the recursive tree consisting of strings whose prefixes have not been forbidden in the first $|\sigma|$ enumeration steps. Prefix closure follows from the increasing time allowance, and a forbidden prefix eventually excludes every sufficiently long extension. Adjoin the empty root if necessary; for an infinite branch its eventual tests are unaffected. The path set is exactly the given closed set. This realization compares full witness spaces and is compatible with the rational and profinite solvability assertions for the two integral models.

The homeomorphisms and degree classification have written proofs. The topological assertions for maps into $S^2$ in the companion manuscript concern existence of continuous extensions.
