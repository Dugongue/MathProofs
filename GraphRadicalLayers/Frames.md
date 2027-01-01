# Local comparison from colors of translations

Suppose a current point is a part of the original vertex set. In one layer a block $B$ of current points carries a regular elementary abelian permutation group $V_B$. Different blocks may be acted on by the same global group with dependencies between the actions. Here we use only the local images. Put $w=|B|=p^e>1$.

**Local lemma.** There are deterministic polynomial-time tests, specified below, with the following guarantee whenever they pass. For any two tested blocks the output is empty or a coset of bijections containing every local restriction of a graph comparison that transports the current parts, the blocks and their local translation groups. The output cosets contain identities on equal objects and are closed under inversion and composition with matching endpoints. In particular this covers transports supplied by any subgroup preserving the indicated data. The comparisons being covered need not normalize that subgroup.

Fix constants $c\ge2$, $b\ge1$ and all color and flag rules in advance. The tests may supply any of the following.

* An affine group of order at most $w^c$ on a block, with a corresponding comparison coset.
* An invariant tree in a block whose local affine groups at branch width $u$ have order at most $u^c$. There is no fixed height bound. The product of these orders down any path is at most $w^c$.
* A solvable group on the block, with generators and a comparison coset, without an order bound.

The last alternative is separate from the path-order estimate. The local lemma constructs ambient comparisons. The original relations must still be imposed jointly.

## 1. Intrinsic tables

Use any fixed list of polynomial-time colors of tuples of bounded length formed from the original graph, its current parts and the block. Require that comparisons transporting those data preserve the colors. Use fixed ordered encodings with actual equality of labels across inputs. For example one can include equality patterns, part sizes and edge counts between the indicated original parts. One can also use counts of prescribed adjacency patterns on a fixed number of vertices drawn from the indicated parts. The list may use the translation actions if required to respect their transport. It must not rely on a proposed group being the full group.

Write $V=V_B$ additively. An arbitrary origin in $B$ identifies the action with addition in $V$. A bijection conjugating $V$ to $V_{B'}$ induces an additive isomorphism $f:V\to V_{B'}$ by conjugation. Its point map is affine with linear part $f$, by applying it to the translates of the origin. Conversely all such affine maps transport the translation actions. Blocks of unequal orders cannot match.

For each tuple color $C$ use a table on vectors given by
$$
  (v_1,\ldots,v_r)\ \longmapsto\
  \{\!\{ C(x,v_1x,\ldots,v_rx):x\in B\}\!\}.
$$
Here $vx$ denotes the point obtained by applying the translation $v$. The multiset removes the origin choice. A compatible restriction transports all these tables by its linear part. Include a unary color distinguishing zero. A regular action of order $w$ can be listed by generator traversal, and a basis obtained by successively expanding a span. The tables have polynomial size for fixed arity. Bases, origins and choices of coordinates used to realize maps can always be made deterministically in input order.

A rule can use the single section $0<V$, or construct a flag
$$
               0=V_0<V_1<\cdots<V_s=V .
$$
For example take the spans of cumulative unary color classes in increasing color order, discarding repetitions. The same construction applies to unary signatures formed by aggregating higher-arity colors over the other entries. More generally use any fixed polynomial rule for a flag transported by every linear table comparison. At each section $W_i=V_i/V_{i-1}$ form the table on quotient vectors whose entry is the multiset of the original table entries over all lifts in $V_i$ of the indicated tuple. Again distinguish zero. This is polynomial by enumerating tuples upstairs, including when $s$ grows. Every compatible linear map transports the flag and these tables.

## 2. Testing a section without a supplied frame

For one section write $W=\mathbb F_p^d$ in working coordinates and $u=p^d$. We seek all linear table comparisons and their group on a single section. Each of the next two tests can be used independently. Both decide success on an individual table by an invariant rule. One may try them in fixed order, taking the first that succeeds. In dimensions $d+1\le c$ one can simply enumerate the general linear group, since even with translations the order is at most $u^{d+1}$. All accepted procedures below give the same exact linear table comparisons.

### Partial spans

Start with the empty tuple. Extend each retained independent tuple of length $j-1$ by every vector outside its span. For each extension $(v_1,\ldots,v_j)$ compute the strings of all colors on its span using coefficient vectors in $\mathbb F_p^j$ in fixed order. For example a binary color is recorded on
$$
              \left(\sum_i a_i v_i,\ \sum_i b_i v_i\right)
                 \qquad (a,b\in\mathbb F_p^j).
$$
Retain just the tuples with the least string among the extensions, recording that string for this stage. Fail if the retained list at any stage exceeds $u^{c-1}$. One may finish inspecting the extensions before applying this bound, since their number is at most $u^c$ if the preceding stage passed. The lengths of the strings are polynomial in the original input, and $d\le\log_2 u$.

Any linear table isomorphism bijects the lists at each stage, by induction. Thus passing and the sequence of recorded strings are invariant. For two successful sections with matching parameters and strings, fix one retained source basis and map it to each retained target basis. The final string certifies all table entries, and the bijection of lists ensures completeness. A discrepancy excludes a comparison. In particular the linear group has order at most $u^{c-1}$.

An alternative direct test applies when the elements in unary color classes of size at most $p^{c-1}$ span $W$. Select any basis of such elements. Try the images of each basis element within its own color, checking independence and then every table entry. There are at most $p^{(c-1)d}=u^{c-1}$ trials. Arbitrary deterministic source basis choices give the entire comparison coset.

### A small invariant spanning set

Choose by a fixed rule a set $Y$ transported by every linear table comparison. For instance take the union of the first nonzero color classes in a prescribed order until their span is $W$. Require that $Y$ span $W$ and $|Y|\le bd$. No bound is placed on the multiplicities within $Y$.

Use the evaluation map $\eta:\mathbb F_p^Y\to W$ taking the coordinate vector at $y$ to $y$. Pull all table colors back along $\eta$ in each argument. Include the predicate $\eta(a)=0$. A bijection of the two sets $Y$ transporting these tables carries the kernel of one evaluation onto the other and so induces a linear isomorphism of the quotient spaces. It respects the section tables by surjectivity. Conversely every linear table comparison transports $Y$ and the pulled-back entries. Since $Y$ spans, its action determines the linear map.

Here are details of the single-exponential bound. Apply [Luks, Hypergraph isomorphism and structural equivalence of Boolean functions](https://doi.org/10.1145/301250.301427) on $O_{b,r}(d\log p)$ vertices for maximum arity $r$. For each $y$ make one vertex and one further vertex for each argument slot and binary digit of a residue modulo $p$. Mark all these vertices with singleton edges. Join each further vertex to its own $y$ and mark the type of each vertex by an edge to an auxiliary marker. The types distinguish the main vertices and each slot and digit. Markers lie on a disjoint rigid tree with three branches of distinct lengths $1,2,L$ from its center. Take $L\ge3$ large enough for distinct markers for all purposes. The tree is recovered from the ordinary edges on the vertices without singleton edges, so its individual markers are fixed.

Encode a pulled-back entry by a hyperedge containing the digit vertices for the one bits of its coefficient tuple, three fixed markers, a marker for the table, and marker vertices for the one bits of its color index. Use disjoint marker sets for these roles. Compare actual color palettes first, indexing equal palettes in increasing order. There are at most $u^r$ distinct colors per original section table, so $O_r(d\log p)$ color markers suffice. Only valid residues are encoded, and a permutation of $Y$ preserves this validity. The entry edges have size at least four and recover the entire pulled-back tables. To prescribe a partial bijection of $Y$, join the corresponding main vertices to matching extra markers, distinct for each prescription. All markers still fit in the stated vertex budget.

The number of entries and the time per decision test are $2^{O_{b,r}(d\log p)}$, polynomial in $u$. Successively prescribing images gives a comparison when one exists. On a single table fix each successive prefix of $Y$ pointwise, trying every image of the next point and finding one extension for each feasible image. Successive cancellation proves these extensions generate the group. Pass to the linear maps on $W$ by the quotient just described. This gives a transporter and generators even if listing the group would exceed the order bound.

## 3. Assembly and the size tests

For each section let $D_i$ be its computed linear group and $u_i=|W_i|$. Check orders by stabilizer chains. For the tree option require $u_i|D_i|\le u_i^c$ at every section. For the solvable option require all $D_i$ solvable, tested by the derived series. These are polynomial-time permutation group operations on the explicit section points, using [Furst, Hopcroft and Luks](https://hdl.handle.net/1813/6282). For a single section the order test gives the first alternative of the lemma.

Use the cosets of the $V_i$ in $B$, beginning at the root $B$ and descending to singleton points. A coset of $V_i$ has a set of children naturally acted on regularly by $W_i$. At corresponding nodes allow the affine maps with arbitrary translations and linear part one of the section comparisons. Coordinates within each node use any chosen origin. Allow these choices independently at different nodes. If the flag lengths, section orders or section tables do not match, the comparison is empty. Otherwise identify corresponding trees by one section comparison at each level. All permitted maps form one coset, since differences on each child set have linear parts in $D_i$, and conversely every such source tree automorphism can be applied. Generators are obtained by inserting generators of each local affine group at each node in the chosen coordinates and acting identically on descendant labels. This describes an explicit permutation action on the leaves.

The true affine maps carry cosets of $V_i$ to their counterparts and satisfy every local condition. The construction is closed under composition and inversion by the corresponding properties of the section tables. In particular a choice of transports by a transitive proposed group between blocks gives the same local cosets as independent comparisons whenever that group preserves the data. A graph map outside the proposed group transporting those data remains covered. The independent choices need not all preserve the original graph.

The path bound follows from $\prod_i u_i=w$. For example a full flag has local width $p$ and admits even the entire affine line group of order $p(p-1)$ at every step. A single affine action preserving such a flag can have a triangular linear group of order $(p-1)^e p^{e(e-1)/2}$, yet the tree has path product at most $w^2$. In the solvable option the whole tree group is solvable by successive extensions of products of solvable groups. For explicit strings on a polynomial-size permutation domain the solvable-group transporter is then polynomial by [Luks's group recursion](https://doi.org/10.1016/0022-0000%2882%2990009-5) and [Wolf's primitive solvable order bound](https://doi.org/10.4153/CJM-1982-079-5). Indeed on a transitive domain split over the kernel of a primitive block action, whose index is polynomial in the number of blocks. Recurse on the blocks in succession within each coset, retaining the current subgroup. On intransitive domains process the orbits in succession. The indices along a branch multiply to at most a fixed power of the original degree, as each primitive split divides the domain size by its number of blocks. Merge nonempty pieces using a representative, the returned subgroup generators and differences of representatives. These operations also apply after taking a subgroup or an induced action, which preserves solvability.

All list choices, tests and coset constructions are deterministic, including on a false proposal. No claim about the full graph group follows from a local success alone. The tests introduce no additional accepting paths. $\square$
