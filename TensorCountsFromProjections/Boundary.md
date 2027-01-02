# Linear congruences on the pieces of an excluded-subdivision graph

This result uses as an external input Xuda Ye's January 2027 preprint [Graph canonical labeling with an excluded topological minor is FPT](https://hexagonmath.org/2701.00751v1), specifically the results cited below. We need its structural and string theorems, in addition to the conclusion about graph labeling. We have not independently verified the whole preprint.

## 1. Statement

Take an explicit colored structure of fixed arity, with an underlying graph in which the distinct vertices of each relation tuple form a clique. Keep the graph itself as part of the structure. At designated vertices allow scalar shifts in $\mathbb Z/m$, with $m$ given in binary. Some named ordered relation tuples carry a value in this ring and a vector of integer coefficients, one per position. Keep the coefficients as ordinary colors. Matching a row requires its target value to be its source value plus the indicated linear combination of shifts at the **target** vertices. Combine repeated positions by addition. Permit several row types with fixed names, with at most one entry per tuple and type. Missing rows must remain missing.

**Theorem.** Suppose the graph excludes a subdivision of $K_h$ for
$$
                   3\le h=O(\log N/\log\log(N+4)),
$$
with $N$ the total bit length. There is a polynomial-time algorithm for the entire coset of vertex maps admitting simultaneous shifts. There is no bound on $m$, degree, number of children of equal type or depth. The cost of enumerating permutations of a boundary is bounded by $h!$, independent of the sizes of its shift groups.

We also give a separate result for small explicit alphabets in Section 6.

## 2. Group operations used in the pieces

Write $\widehat\Gamma_d$ for the groups with all composition factors embeddable in $S_d$. We use closure under subgroups, quotients and extensions, as in the preprint. For $d=2^{O(\sqrt{\log N})}$, [Theorem 1.1](https://hexagonmath.org/pdf/2701.00751v1#page=13) gives polynomial-time string transport under such groups, with representatives and generators. Two strings reduce by comparison with their canonical strings. Retain underlying actions to take preimages.

Here is the affine operation we need. Let a group $K$ of this class act by permutations on the coordinates of $V=(\mathbb Z/m)^a$, let $Z$ be an invariant submodule, and let $c(g)$ be specified on generators modulo $Z$, with
$$
                  c(gg')=c(g)+g c(g')\pmod Z .
$$
Find the coset $c(g)=b\bmod Z$.

Split off the prime powers at primes at most $d$ by trial division. On the remaining part, group order is invertible. The affine action $x\mapsto gx+c(g)$ has a fixed point $x_0$ modulo $Z$ by averaging the orbit of zero. Find one by simultaneous linear congruences on generators. This changes the test to $gx_0=x_0-b\bmod Z$, reduced to an ordinary string on the coordinates by [the coprime Hom argument](../TensorComparisonByBlocksAndMarks/Quotients.md).

On $\ell^e$-precision for a prime $\ell\le d$, proceed one digit at a time. After pulling out the previous solution, $c(g)$ and $b$ vanish modulo $Z+\ell^j V$ for the current group. Divide them by $\ell^j$ modulo $\ell$ using congruence solves, with ambiguity
$$
               J=\{v\bmod\ell : \ell^j v\in Z+\ell^{j+1}V\}.
$$
The resulting cocycle modulo $J$ acts by coordinate permutation and translation on fibers of size $\ell$. Lift generator values arbitrarily and include all translations in $J$. The exact kernel over the original group is $J$ by the cocycle identity. A string test carrying the graph of zero to that of the target digit gives precisely the next coset on projection. The new group is an extension by an elementary abelian $\ell$-group so remains in the class. This is [the digit proof](../TensorComparisonByBlocksAndMarks/Quotients.md) for an arbitrary cocycle. In taking a subgroup or moving a representative one evaluates the cocycle on words carried by permutation group operations, or on straight-line expressions using the displayed law. The number of precisions is at most the bit length of $m$.

## 3. The forest and what is stored

Use [Lemma 27.2, Definition 27.4, Lemma 27.5 and Proposition 27.12](https://hexagonmath.org/pdf/2701.00751v1#page=167) of Ye. Use a common parameter $t$ for both inputs, rejecting a trial parameter if a child has boundary size at least $h$. Try increasing $t\ge5$ within a polynomial bound, also requiring the string cost bound. A value $O(h^5)$ suffices by Lemma 27.2, since at $t\ge3h^3$ every component outside a closure has fewer than $h$ neighbors inside. The constants can alternatively be handled by a polynomial clock on the supplied preprint algorithms. The cuts depend on the underlying graph and the boundary marks, not on shifts.

A piece has a marked boundary and connected nonempty interior. Its core contains the boundary. Each child consists of a component outside the core and its neighbor set $B$ in the core. A row lies wholly in the core or involves just one child interior and its boundary, by clique support. Assign it only once, to the core in the first case and recursively to the child in the second. Keep structural graph edges in induced pieces. These rules are invariant. Empty-boundary roots correspond to connected components.

Process pairs of pieces bottom up, including self-pairs, storing the **full** permutation coset on all their vertices respecting boundary marks and admitting shifts. For a chosen permutation $g$, all its possible shifts are just the solutions of
$$
                     A v=y-gx ,
$$
where $A$ is the target row matrix for the piece. Find any particular shifts by Smith form. We will also need the effect on the boundary. Restrict to a specified boundary bijection by permutation group operations. If possible, take one such comparison, and compute the group of possible changes in its boundary shift using the target self-group fixing the boundary pointwise. The shifts of the identity permutation give $U=\operatorname{proj}_B\ker A$. Modulo $U$ the shift of a pointwise-boundary permutation is unique and a homomorphism by composition. Evaluate it on generators. This gives one coset of all allowable boundary shifts, lifts of each desired shift by word powers and a linear solve, and the entire group admitting zero shift there. The latter is obtained by abelian relations and commutators as in [the translation quotient proof](../TensorComparisonByBlocksAndMarks/Quotients.md). The calculation uses stored child answers and never starts new recursive computations for a new boundary assignment.

## 4. Children sharing one boundary

Fix a bijection between two boundary sets and identify the sets accordingly. First classify the children under comparisons fixing that boundary pointwise and allowing arbitrary boundary shift. These are equivalence classes by composition. Require equal type counts. In one nonempty type the allowable changes of shift on a child form the same subgroup $D$ for every copy, since conjugating by a comparison fixing the boundary does not change a pure boundary translation. Relative to one reference child the others have well-defined offsets modulo $D$. For any pair the allowed shifts are exactly target offset minus source offset modulo $D$.

A common shift taking the source multiset to the target multiset can now be found by trying all images of one anchor. For each candidate shift compare the two multisets with multiplicity. The successful residue set is empty or a coset of the translation stabilizer, with generators from differences of successful residues and $D$. Intersect these cosets over the types by congruences. This gives exactly the permissible shifts, together with a lift of any requested one, by matching equal offsets and using the individual child calculations. For boundary identity and zero shift the kernel is generated by the child kernels and transpositions of equal zero-shift types using one actual match and its inverse. Include the lifts of the possible common shifts to obtain all permutations when the shift is unrestricted.

Perform this computation for all at most $h!$ boundary bijections. Treat the entire family at one boundary as a record. Between two equivalent records the permitted bijections form a coset, computed together with one shift per feasible bijection and the pure shift subgroup on the target. For a single record that subgroup is invariant under all its permissible boundary permutations, by conjugation.

## 5. Combining overlapping boundaries on a core

For a source core fix one trial vertex in Ye's trial set, and try all corresponding target trial vertices. [Proposition 27.12](https://hexagonmath.org/pdf/2701.00751v1#page=171) gives numbering families whose covariance (27.8) supplies a candidate coset of core bijections under a group in $\widehat\Gamma_t$. Concretely require equality of the two groups in numbered coordinates, then use all maps identifying their numbering families, imposing the desired trial image. Impose the ordinary core data including row supports by string comparison. Preserve the record at every boundary **up to a permissible boundary bijection**. Use [Theorem 26.2](https://hexagonmath.org/pdf/2701.00751v1#page=162) on the corresponding boundary injections modulo each type's permutation group. Equivalently here, store a named point for each occurring boundary in the action on the collection of such sets after matching the sets, with its permitted listings. The theorem handles overlaps directly and avoids generating all $h$-subsets.

After pulling out a preliminary match, the remaining core group $K$ permutes the core rows and the occurrences $(B,i)$ with $i\in B$ a shift vertex. On the module of row and occurrence coordinates take the submodule
$$
 Z=\{(A_{\rm core} v,(v|_B)_B): v\text{ a core shift}\}
                   +\left(\{0\}\oplus\bigoplus_B D_B\right) ,
$$
where $D_B$ is the pure shift subgroup for the record. In this formula the second summand has zero row coordinates. It is invariant under $K$. For a candidate core map $g$ let $d(g)$ consist of the core discrepancy $y-gx$ and one allowed boundary shift for each family carried by the map, indexed on the target. Feasibility is exactly $d(g)\in Z$: the same core variables must work throughout. Between three cores these discrepancies add under composition with permutation of coordinates, modulo the pure boundary shifts. Thus for self-maps this is the cocycle of Section 2 modulo $Z$, and an initial cross-map gives a fixed target after pullback. This proves that the entire feasible core coset can be recovered.

Lift one representative and all generators by solving the congruences and lifting each family. For the kernel fixing the core vertices take generators of the allowed shift group
$$
         \{v:A_{\rm core}v=0,\quad v|_B\in D_B\ \text{for every }B\}.
$$
Lift these and add all family kernels at boundary identity and zero shift. This generates the projection of the entire kernel, since subtracting the lifted shifts eliminates all boundary discrepancies. Shift choices need not be unique. Across the successful trial images combine cosets by taking one representative, all subgroup generators and the differences of the representatives. Their union is the full comparison coset by covariance and the actual tests of every row and edge. At roots also allow permutations of equivalent components.

The number of pieces and trials is polynomial by the forest bounds. Each pair is processed once. All groups on the pieces are compressed by permutation group algorithms after combination. Congruences use matrices of polynomial size over one given modulus. The extra enumeration is $h!$ and the core algorithms have $2^{O(\log^2 t)}$ dependence. This proves the theorem.

## 6. Small explicit alphabets

A second version allows $h=2^{O(\sqrt{\log N})}$ if vertex changes are groups on explicit alphabets of size at most $d=2^{O(\sqrt{\log N})}$. Assume the vertex colors specify fixed alphabet models and allowed changes are independent local groups on those models given by generators before the relations are imposed. Relations are fixed-arity tables on the alphabets of a clique of base vertices. They can include consistency equations linking the changes. Use the same forest on the **base graph**. For a trial on a core, extend the numbering group by the independent local groups. The extension belongs to $\widehat\Gamma_{\max(t,d,5)}$. Compare ordinary expanded tables by string comparison. Cache the full lifted transporter on vertices and alphabets in each child. A boundary now has at most $h(d+1)$ positions, counting both vertices and alphabet points. Restrict a child transporter to these positions by point stabilizers and projection. Attach one boundary injection coset per child, preserving multiplicities, by Theorem 26.2 with parameter increased to $\max(5,t,h(d+1))$. This remains polynomial. The kernel on a fixed expanded core consists of independent child kernels and swaps among equal attachments, as in [Ye, Lemma 28.5](https://hexagonmath.org/pdf/2701.00751v1#page=174). Thus no $h!$ enumeration occurs in this version.

## 7. Application to tensor comparison over arbitrary explicit fields

Use [the pair factors and optional covector splitting](../TensorComparisonByBlocksAndMarks/Blocks.md). Suppose every multiplicity space has been resolved into lines. In particular **multiplicity one with arbitrary radicals** is allowed. Take one vertex per factor, active pair and resolved line, with the named binary incidence and Frobenius data. Take one ternary row for each nonzero scalar entry of a triangle form in the resolved coordinates. Make each support a clique on the three lines, keeping the ordered relation. Scalar Frobenius equations use the existing successor edges. This is the graph on which we impose the exclusion in Section 1.

Then the exact ordinary and prescribed-determinant comparison counts have polynomial-time unique transcripts on the stated domain. We explain how to avoid any bound on the field sizes in using the congruence theorem.

Choose the compatible cyclic bases of the block calculation. For line period $d$ a permitted multiplier satisfies $\lambda^{q^d-1}=1$ by the successor rows. Let $m$ be the least common multiple of all these orders and the orders of the multiplicative groups of the individual coefficient fields on both objects. All have polynomial bit length and there are polynomially many. Thus even the variable multipliers can be taken in $\mu_m$ without changing feasibility. Include rows imposing $\lambda_{\tau i}\lambda_i^{-q}=1$ from the beginning. In exponent coordinates the translation subgroup on all rows is exactly the image of the integer monomial matrix modulo $m$. This uses the actual image, without saturation across a separator.

First obtain the whole unweighted coset using the theorem with zero shifts. Pull out a match and write $H$ for its permutation group on the ordinary data. Split off from $m$ the prime powers at primes at most the number of graph vertices. The remaining part is coprime to $|H|$. Use [the equivariant Hom projection](../TensorComparisonByBlocksAndMarks/Quotients.md) for this remaining part. Its ordinary row colors are power products, evaluated without a common generator by the compatible field and host calculation in [coefficient compression, Section 4](../TensorComparisonBeyondBoundedIncidence/Compression.md). Calculate both color lists with **the same** Hom generators after alignment, then transport the target colors back. These extra colors are just names on existing rows, and every structural isomorphism already belongs to the corresponding unweighted coset.

For the remaining small primes the same Section 4 supplies explicit cyclic coordinates by complete factorizations of polynomial degree. Apply Sections 1–5 to the resulting congruences with the extra row colors. They now have precisely the local form required. The two primary parts are independent by the Chinese remainder theorem and the same permutation has been imposed. Only after obtaining the full coset impose the determinant conditions and recover the actual counts by [the pair-unit correction](../TensorComparisonByBlocksAndMarks/Blocks.md). No determinant row has to be supported on a clique in the decomposition.

There is also an application of Section 6 with the larger exclusion parameter. Use geometric multiplicity blocks as vertices without the optional splitting, make the three active blocks of any supported triangle a clique and keep their incidence and Frobenius data. Suppose each block of dimension $b$ and period $e$ has $q^{eb}\le d$. Take its whole vector space over the degree-$e$ field as alphabet, with independent invertible linear maps. Add the graph of the Frobenius map as a binary relation between the corresponding alphabets. Triangle tables give exact values in compatible field models. They suffice by multilinearity. After this comparison all normalized maps are explicit permutations, including scalar multiplication on one-dimensional blocks, and their determinants give characters on the stabilizer. Apply the same pair-unit correction, with no remaining line scalars. This proves the second tensor application.
