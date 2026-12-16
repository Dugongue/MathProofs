# Counting shortest binary cube decompositions with one optimum supplied

A decomposition of a binary signature tensor is an unordered set of nonzero binary vectors whose third tensor powers sum to the tensor over $\mathbb F_2$. Repetitions cannot occur in a shortest list since identical terms cancel. Coordinates are labelled.

**Theorem.** Given a Boolean formula $f$, one can construct in polynomial time a tensor $S$, a shortest decomposition of length $4d$, and an integer $b\ge0$ such that

$$
\#\{\text{shortest decompositions of }S\}=2^b(1+\#\mathrm{SAT}(f)).
$$

There are $d$ independent alternating marker slices, entries with two or more markers vanish, and the projective rank-two locus of the slice span is finite. No blocks, direction planes or translations are prescribed in the count.

Thus counting actual optima with an optimum supplied is #P-complete under polynomial-time metric reductions. There is even a total version. Check the stated marker structure with $d>0$ (omit the finiteness test), the binary signature identities and the supplied decomposition of length $4d$. Return zero on failure. Otherwise count all unordered decompositions of that length. These checks are polynomial. [Obozov et al., Theorem 6.1](https://hexagonmath.org/2612.02107v1) certifies optimality after a marker basis change. Guessing a strictly lexicographically increasing list gives one accepting path per decomposition. Without a supplied list the same argument gives #P-completeness for counting decompositions attaining the certified bound, possibly zero.

## From formulas to exact-one clauses

Use a selector $s$ and accept precisely when either $s=0$ and every original input bit is zero, or $s=1$ and $f$ evaluates to true. This gives a known assignment and exactly $1+\#\mathrm{SAT}(f)$ assignments. Compile into AND and NOT gates, treating negation as a change of literal. For $z=x\land y$ use fresh $p,q,r$ and three exact-one clauses

$$
(z,\neg x,p),\quad(z,\neg y,q),\quad(p,q,r).
$$

The first two give $p=x-z$ and $q=y-z$ in ordinary integers, so $z$ cannot exceed either input. The last excludes $x=y=1,z=0$. Conversely the correct value gives unique auxiliaries. To force the final literal $o$ true use $(o,\neg o,\neg o)$, counting positions with multiplicity. Constants can use a fresh bit pinned by this rule or its negation. Include $(x,\neg x,\neg o)$ for any unused input. All extensions are unique.

## Four colours and one sink

We construct a simple bipartite graph. Each edge may be blank or carry one colour from its list. Prescribe the parity of each colour at each vertex. There are four colours, red and three distinct blues. Every exact-one assignment will extend uniquely.

First describe a network of ports. A binary wire has two distinct colours $A,B$ and must show one at each end. It can transmit the same colour or exchange them. Implement it as a fresh length-four path with lists $\{A,B\}$. At the first internal vertex require odd parity of both colours, forcing opposite nonblank choices. At the second use either the same requirement or all-even parity. At the third use all-even parity. All-even forces equality on two edges. This realizes either transmission rule with a unique interior for each allowed endpoint pair. Every unmentioned parity at an internal vertex is even.

A splitter has port pairs $AB,AC,BC$ for distinct colours. Prescribe the parities in the reference choice $(A,C,B)$. The only other choice flips all three ports, since the three change vectors $e_A+e_B,e_A+e_C,e_B+e_C$ have just one nonzero binary dependence. Thus either input value determines the other two, each bijectively. A splitter can also convert one pair to another sharing a colour by sending the unused output to a common sink. Any two pairs can be connected using at most two conversions, by passing through a pair meeting both.

For each variable start a wire at the sink, with a free binary choice. Split into a tree with one leaf per occurrence, converting leaf pairs as needed. At position $i$ of a clause the pair is red and blue $i$. Choose the transmission rules so red means the literal is true. Each branch carries a bijective function of the root bit and the final path permits either permutation. Each clause has its three ports and one extra connection to the sink allowing any blue or blank. Require each of the four colours odd. Four incident edges must then display each colour once, which forces exactly one true literal and uniquely determines the missing blue. Implement the extra connection by a length-four path with all internal parities even and all lists equal to the three blues.

All original network vertices including the sink lie on the same side of the bipartition after subdivision. The paths have distinct interiors so repeated connections cause no parallel edges. Prescribe sink parities using the known assignment. They hold for every assignment obeying the other vertices, since the total number of incidences of each colour is even. This proves a bijection and constructs one solution.

## Completing the reduction

Apply the [parity construction](Colours.md) to obtain a graph $H$ without four-cliques and a supplied degree-two basis. Its bases with the prescribed sum are in bijection with the graph assignments. Apply the [cubic moment construction](Lift.md) to $H$. [Rigidity](Rigidity.md) and the translation count give exactly the displayed formula with $b=8\,\#\{\text{triangles of }H\}$. The supplied basis gives a shortest list using zero translations. Dividing by the known power of two and subtracting one recovers the original count in polynomial time.

## Further consequences

* Ordering the columns multiplies the answer by $(4d)!$. The same unordered count describes minimum supports of binary parity terms with the given signature, using [Obozov et al., §2](https://hexagonmath.org/2612.02107v1). Arbitrary gate strings with free operations are outside this count.
* On the constructed instances, deciding whether there is an optimum with a different set of block direction planes from the supplied one is NP-hard. The known assignment gives a single basis and every additional assignment gives a different one. A second list with its blocks is a polynomial witness.
* Even a fixed constant factor approximation would decide satisfiability in polynomial time if deterministic. Add $j$ fresh unconstrained bits to the original formula before the selector construction. The count after division by the known factor is one in the unsatisfiable case and at least $1+2^j$ otherwise. For any factor $c\ge1$, choose $1+2^j>c^2$ to separate the intervals. The factor $2^b$ is recomputed for the enlarged instance.
* For unrestricted input without a certified optimum the theorem gives #P-hardness. An NP oracle can find the minimum by threshold queries before the counting step, since triangular elimination on supports of size at most three gives a polynomial upper bound. One can instead ask a #P oracle for the count at each exact length up to that bound and return the first nonzero answer. Thus the unrestricted function is complete for FP with a #P oracle under polynomial-time Turing reductions. Membership of the unrestricted function in #P itself is not asserted.

## Counting up to shears

There is a group interpretation of the entire power of two. For a binary linear map $T$ from marker space to data space consider the shear $(\eta,x)\mapsto(\eta,x+T\eta)$. It preserves $S$ precisely when

$$
\sum_\mu \Delta(Q_\mu,T e_\mu)=0,
$$

using the translation operator in the rigidity lemma. Indeed terms involving multiple markers vanish in the expansion, so only the data-only part can change, by the displayed sum. For a fixed plane basis the marker vectors $\eta_i$ are a basis, hence the values $T\eta_i$ can be prescribed independently. Any two decompositions with that basis differ by a shear, since the translations between their corresponding cosets specify such values and the resulting transformation carries one decomposition to the other, preserving their tensor. Conversely a shear preserves the direction planes.

Consequently every orbit has size $2^b$ and contains exactly one representative in which every data plane passes through the origin. Counting orbits other than the supplied orbit on this family is parsimoniously as hard as counting satisfying assignments. It has a #P witness test on the family. Guess the sorted list, verify the sum, group by marker vector, check each data group is a two-dimensional linear subspace and exclude the supplied representative after moving its groups through the origin. These tests extend to a total #P function by rejecting malformed certificates. In particular the orbit count requires no computational division in its witness test.

## Size and approximation

For formulas of size $l$ including the input list, the number of coordinates $N$ is $O(l)$. Each gate and occurrence uses constantly many ports and paths, the palette is fixed, and the graphs have linearly many edges and triangles by construction. The lift adds one vertex and three edges per triangle. Thus the marker count, one plus vertices plus edges after lifting, is linear too. Writing a dense tensor still takes cubic space in $N$.

This strengthens the approximation consequence. Pad by $j=l$ fresh free input bits before applying the selector. The ratio of the normalized yes lower bound to the no value is at least $2^l$, while $N\le C l$ for an absolute construction constant $C$ and all sufficiently large $l$. A deterministic polynomial-time approximation within $2^{o(N)}$ on this family would decide satisfiability by thresholding the normalized estimate at $2^{\lfloor l/2\rfloor}$ for large $l$, with finitely many small sizes handled directly.
