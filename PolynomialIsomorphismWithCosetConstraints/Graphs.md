# Polynomial-time GI on the matching family and hidden table graphs

## Theorem 4. The entire earlier hard family

Let $T(G)$ be the Latin square graph on triples $xyz=1$, adjacent if distinct and agreeing in a coordinate. Put $U(G)=F(T(G))$ for the [seven-type matching construction](../ListonGraphIsomorphism/Template.md). Let $n=|G|\ge5$, with $G$ of odd order and nilpotency class at most two. Write $W=G'$ and let $k$ be its minimum number of generators. For each fixed $c$, the classes

$$
T(G),\qquad U(G),\qquad |W|^k\le n^c
$$

admit deterministic polynomial-time recognition, isomorphism testing, one isomorphism and generators of the full automorphism group. They can be compared to arbitrary input graphs. One can also replace the numerical condition by the invariant small-list test of [Section 1](Coupling.md) when that test is used on both sides.

In particular all the earlier examples from groups of exponent three and derived order 27 lie in this polynomial-time class. This conclusion needs no lower-bound conjecture. Combining it with [the earlier game transfer](../ListonGraphIsomorphism/Transfer.md) and [Liston's counting Version II lower bound](https://doi.org/10.5281/zenodo.23579874) gives a polynomial-time class with worst-case logarithmic counting dimension under the cited lower-bound input. The earlier [commuting-frame proof](../ListonGraphIsomorphism/Frames.md) gives a canonical table with a larger time bound. Here we obtain polynomial comparison and transport without claiming polynomial canonization.

### Recognition and transport

For $U(G)$ undo the template by the degree counts, toggles, row distances and star recovery of the earlier Theorem 1. Each step is polynomial. Require the sizes and adjacencies to agree with the reconstruction. For $T(G)$ enumerate five-cliques and take each together with its common neighbours. In a true table these sets are exactly the lines, since a clique of size greater than four must be on one line. Deduplicate them, test for three parallel classes of $n$ disjoint lines, unique intersections of lines of different classes, and the prescribed adjacency by common lines. Choose roles and a base cell. Read the group table using symbols at the base row and column to identify the three alphabets as in [Theorem 3](../ListonGraphIsomorphism/Transfer.md). Test the group law, order, class and derived condition, and verify the full reconstruction. These tests cannot reject a valid input because every choice of roles and base recovers an isomorphic group. Conversely the checked copies witness acceptance.

By [Theorem 2](Derived.md) and the small-list bound one can find one group map and generate all maps in polynomial time. On triples the role-preserving graph maps are precisely

$$
(x,y,z)\mapsto(a\phi(x),\phi(y)b,b^{-1}\phi(z)a^{-1}).
$$

Include the six permutations of roles implemented by cyclic rotations and reversal with inversion. Taking all $a,b$ for a fixed group map and the lifts of the group automorphism generators gives a transporter representative and generators after taking differences relative to a representative. Lift uniquely through $F$. This proves Theorem 4. $\square$

## Theorem 5. Dense graphs with unmarked parts and cross-part errors

Here the table graph is a hidden quotient and the errors can carry extra relations. The following intrinsic tests define a polynomial-time class for fixed constants $d,s,c$. The output graph is uncoloured. No group, quotient, partition or error locations need be supplied.

1. On adjacency rows, distance at most $2d$ must be an equivalence relation. Its classes are called parts. Recover a symmetric loopless quotient $Q$ by strict majority of entries on each rectangle of parts, counting the diagonal of square rectangles as zero entries of the original matrix. Reject ties. Toggle each complete rectangle indicated by $Q$. Require the remaining graph $E$ to have maximum degree at most $d$ and every connected component to have at most $s$ vertices.
2. Require $Q=T(G)$ from Theorem 4. The components of $E$, including isolates, give the ordered tuple colours below.
3. For some choice of roles and base cell, require the stated affine condition on those colours.

A sufficient latent model for the first step is that the graph is a blow-up of $Q$ by independent parts followed by toggling any simple graph of maximum degree $d$ with components of size at most $s$. Require part sizes greater than $2d$ and for any two quotient rows the sum of sizes of parts where they differ to exceed $4d$. Within a part row distances are then at most $2d$ and across parts they are greater than $2d$. Strict majority follows row by row. In particular sizes greater than $4d$ suffice for a twin-free quotient. The table graph here is twin-free. Adjacent points have different rows by the diagonal, and for two nonadjacent points a line through the first has at most three cells meeting the second, leaving a neighbour distinguishing them for $n\ge5$.

### Encoding the errors

For each $1\le r\le s$ and each ordered tuple of $r$ distinct parts, attach the multiset of isomorphism types of the components meeting exactly those parts, with their vertices coloured by the corresponding positions $1,\ldots,r$. Use identical colour conventions on both inputs. Components have bounded size, so canonical codes here take constant work per component apart from reading names. Include the empty multiset. This coding works for disconnected errors of unbounded total size.

A quotient map lifts to the original graphs exactly when it preserves all these tuple colours. Necessity follows from the intrinsic decoding. For sufficiency choose one ordering per support, match components by the corresponding multiset, and use colour-preserving component isomorphisms. They assemble to a bijection on the parts' vertices because components partition the vertex set. It preserves $E$ and the quotient rectangles, hence also their exclusive-or. The kernel on parts consists of the independent colour-preserving component automorphisms and permutations of equal components on the same support. These give explicit generators.

### The affine test

In the chosen coordinates write a cell by $(x,y)$, the first two group entries. Each colour at arity $r$ specifies a subset of $L^{2r}$, where $L$ is the additive group from [Theorem 2](Derived.md). Include only tuples of distinct cells. For each arity allow **one** colour to be exceptional. Require every other nonempty colour class to be a translate of an additive subgroup. This can be tested by subtracting one element and checking closure. It also gives a generating list. There are at most $n^{2s}$ tuples. The exceptional colour permits a sparse specified relation with an arbitrary complementary region.

For comparison fix one passing presentation of the source. Try every role choice and base cell on the target, using the same exceptional colour labels. Test that the palettes agree. Every genuine quotient isomorphism occurs in these trials. Indeed choose the target roles and base to be the images of those on the source. In the two normalized tables the map is then a group isomorphism acting simultaneously on both coordinates, since row and column identifications use the chosen base. Thus every required target class is affine in that trial. The use of normalized presentations avoids assuming that arbitrary changes of role preserve linearity in two coordinates.

For each trial apply Theorem 2 with the nonexceptional classes as named affine constraints and enumerate derived maps by the bound in Theorem 4. The remaining colour is forced since distinct-cell tuples map bijectively to distinct-cell tuples. Each successful trial yields a representative and generators for its maps. Combine successful trials by retaining their stabilizers and differences of representatives to a fixed success. This generates exactly the full quotient transporter, since all trials consist of genuine maps and cover every one. Lift representatives and generators through the component construction and add its kernel. This proves the polynomial bound. $\square$

### A nonconstant family of relations

For a table graph take any subgroup $J\le G$ and mark the cells with first coordinate in $J$. Use a common part size greater than four and put one internal edge in each marked part. Take $d=1,s=2$. The only varying colour is unary and the marked locus is $J\times L$ in additive coordinates. More generally, choose a group with a central element $z$ of order three and let it translate the first coordinate. For every cell $v$ join a fresh vertex of its part to a fresh vertex of the part of $zv$, using a separate endpoint for each incidence. If the two directions are merged the binary colour is a union of two translates, so the affine test need not pass. To distinguish directions use instead a three-vertex path with centre and one leaf in the source part and the other leaf in the target part. Use fresh vertices throughout and fill to a common size greater than eight. Now the two ordered nonempty binary colours are separate graphs of translation by $z$ and by $z^{-1}$. They are affine because the translating element is central. Unary counts are constant. Thus cross-part errors can encode relations even on a dense graph with no marked parts.
