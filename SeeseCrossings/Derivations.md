# Recursive generation of binary relations

All vector spaces are binary. Use the [ordinary MSO conventions](README.md). We allow recursion with unbounded depth, local choices of unary sets made separately at each occurrence, repeated states and no supplied ordering of the states.

## Data

The coordinates $P$ and state set $S$ are supplied on boundedly many vertex copies. A parameter $a$ is any fixed tuple of points and unary sets satisfying a fixed MSO condition. It is held fixed during one derivation. A predicate specifies allowed root states for $a$. At a state a production chooses another fixed tuple of points and unary sets subject to a fixed formula. It gives

* a set of child occurrences on boundedly many copies, a map sending each occurrence to a state and an MSO-defined linear order of the occurrences,
* a vector $e$ on $P$ given by an MSO membership test.

The order and map are checked locally. Empty child sets are allowed. The order is only needed for summing bits. A bounded number of children needs no order advice. Derivations are **finite trees**. Children with the same state can make independent choices. The output is the sum of all node vectors, including multiplicities.

For the emission $e$ allow the hypotheses of the [ordered list span theorem](../SeeseOrders/Span.md). There is a fixed MSO family of subsets of $P$ with bounded Littlestone dimension. The production specifies an individually ordered list from this family, meaning a definable subfamily with a definable strict total order on its sets. The bit $e(p)$ is constant on coordinates having identical membership patterns on the list. A fixed number of list types can be used on separate tags. The list, order and emission may depend on all the local choices. For example singleton lists with individually orderable supports suffice for arbitrarily large emissions.

Write $W$ for the span of the outputs of **all** successful derivations over all allowed indices and roots. There is no promise of unique output.

## Theorem

On a nonuniversal host, $W$ is the image of a supplied matrix of bounded width. Finitely many such matrices can be used together. The same common cut bounds as in the ordered list span theorem hold if any fixed number of its initial generator families are replaced by these recursive ones.

**Proof.** Recall the lift in the [span proof](../SeeseOrders/Span.md). There is a common supplied matrix $H$ with bounded row weight on a fixed number of copies and for each permitted local emission a vector $z$ with
$$
 Hz=e .
$$
The predicate $z\cdot w=1$ for an arbitrary unary test vector $w$ is MSO with local production parameters. To recall why, the stable family is represented by a dictionary of bounded point multiplicity. Each list member uses boundedly many dictionary names. Order active names by their first use, with bounded ties. Coordinates of $z$ name subsets of names co-occurring at a point. Boolean inversion on these bounded sets expresses the emission through incidence with subsets. The first-use order with bounded ties permits cumulative parity on the coefficients. Dictionary parameters are common to all productions. The cited construction supplies the naming and inversion, including the empty subset.

Let $Z$ be the span of the sums of lifted emissions over complete derivations. We give a single MSO test for $w\in Z^\perp$. For a fixed $a$ consider pairs $(s,b)$ of a state and a bit. A set of such pairs is closed if the following implication holds for every production at every state. Choose a bit for every child occurrence such that its state and bit belong to the set. Then the parent state with bit
$$
 z\cdot w+\sum_{\text{child occurrences }o} b_o
$$
belongs to the set as well. This is ordinary MSO. A pair set uses two unary sets on the states. A bit assignment uses one unary set on the occurrences, and the sum uses alternating colors on the selected subsequence of the checked order. Quantifiers for production choices are inside the closure test.

Membership in every closed set is precisely realizability by a finite derivation. Induction on a derivation proves one inclusion. For the other, the realizable pairs themselves form a closed set by attaching one finite proof tree per child occurrence. This argument excludes cycles with no terminating derivation. Now forbid membership in every closed set for the pair consisting of any allowed root and bit one, for every $a$. Equivalently, for each such pair require a closed set omitting it. This tests exactly $Z^\perp$.

Mark an information set for $Z^\perp$, a coordinate set on which restriction is an isomorphism to the full space on those coordinates. Let $B$ send a vector to the unique member of $Z^\perp$ agreeing there. Its linear action is tested by the preceding formula and equality on the mark. Thus $B^2=B$ and
$$
 Z=\ker B^\top=\operatorname{im}(1+B^\top),\qquad
 W=\operatorname{im} L,\qquad L=H(1+B^\top).
$$
The [one-direction theorem](../SeeseOneSided/Operators.md) gives a common bounded-width representation for the entry relations of $H,B$ and the copy links. Entries of $B$ can be read by testing singletons. Entries of $L$ use only bounded parity since rows of $H$ have bounded weight. Thus $L$ is supplied and has bounded width by joint interpretation. For the cut assertion, $W$ is the image of the testable-map construction above, or one may use $Z=(\operatorname{im}B)^\perp$ and $W=HZ$ directly in the cited span proof. $\square$

## Use with independent local descriptions

Suppose a matrix has a supplied partition of its rows. For each column $y$ assume the touched part names can be ordered by a fixed formula with advice chosen for that column. On each touched part suppose the restriction of the column has a permitted emission description, with fresh advice for this pair of part and column. The stable dictionary may consist of sets local to their parts, provided their pooled family is supplied and uniformly stable within each part. The pool is then stable globally, since a ladder of sets has a common point and thus lies in one part, ignoring empty sets.

Generate a root emitting the unit at $y$ on the input copy. Its children are the touched part names in their local order. At each child use a local description on the output copy, requiring exact agreement there with the column restricted to the part and zero outside. In checking the list condition one can include the whole part as a list member, since the family of parts is stable. These derivations exist for each $y$ and generate exactly the graph of the matrix as a linear map. Thus under nonuniversality the matrix has bounded width. This argument needs no common choice of local descriptions and no relation pairing every part with every column on a new coordinate sort.

More generally one can test whether derivations exist and whether all their outputs equal a specified supplied vector for each index. Repeat the closure test with a single coordinate of $e$ in place of $z\cdot w$, separately for each coordinate, and test productivity without bits. Every complete tree is checked by these coordinate tests. Requiring merely a separate successful tree for each correct bit would be weaker.
