# Comparison through a quotient on unnamed cells

The cells in this argument may be permuted. The input partition need not be the orbit partition of the full automorphism group. A supplied group is needed in the first theorem.

**Theorem 1.** On each side let $X$ be a finite simple graph with a partition $\mathcal B$ of its vertices. Write $G$ for the group of graph automorphisms permuting the cells, and $K$ for the kernel on cells. Suppose generators for the **entire kernel** are supplied and its induced action on every nonsingleton cell is primitive. There is a deterministic polynomial-time construction on the pair producing two simple graphs $Q_X,Q_Y$ with the following properties.

* Isomorphisms $Q_X\to Q_Y$ correspond bijectively to bijections of the cells that lift to graph isomorphisms $X\to Y$.
* The lift of a successful cell bijection is computable in polynomial time, and all lifts form a coset of the source kernel.
* $\operatorname{Aut}(Q_X)\cong G/K$ via the action on cells, and likewise for $Y$.

The construction allows auxiliary labels chosen jointly on the two inputs. No canonical labeling of arbitrary graphs is asserted.

**Corollary.** Given generators for the full automorphism groups of two graphs acting primitively on each of their nonsingleton vertex orbits, comparison reduces in polynomial time to comparison of two rigid graphs. There is no bound on orbit count or order. Use the true orbit partitions. Comparisons preserve these partitions, the kernels are the whole groups and the two quotients are rigid. This corollary also permits the empty graph. The hypotheses do not provide an algorithm for recognizing the supplied groups as full.

The proof uses a separate permutation group fact that may be useful even without the graph application.

## 1. A short list of permutation isomorphisms

**Lemma 2.** Given generators of two primitive permutation groups $H,H'$ of the same degree $m$, one can list, deterministically in polynomial time, all conjugating bijections modulo postcomposition by $H'$. The list can be empty. In particular generators for the full symmetric-group normalizer of a primitive group can be computed in polynomial time.

The order bound on this list is known. See [Guralnick, Maróti and Pyber, Theorem 1.1](https://www.renyi.hu/~maroti/pyber19.pdf). For an earlier quasipolynomial normalizer algorithm see [Roney-Dougal and Siccha](https://arxiv.org/abs/2002.01377). The algorithm below concerns the full symmetric ambient group. We use the structural and algorithmic lemmas cited below from the primitive and linear comparison arguments, without any graph objective.

**Position groups.** For two transitive groups $P,P'$ on $r$ positions one can list conjugators modulo $P'$ in $2^{O(r)}$ times polynomial input cost. Use [Wiebking, Corollary 10](https://arxiv.org/pdf/1904.10454#page=10) to obtain a conjugator if one exists and the normalizer of $P'$. Indeed canonical labelings give the normalizer as the differences of the labelings, and equal canonical forms give one transporter. The index of $P'$ in its normalizer is at most $5^{r-1}$ by [Guralnick, Maróti and Pyber, Theorem 1.8](https://www.renyi.hu/~maroti/pyber19.pdf#page=3). Traverse cosets by generators and subgroup membership. This also works for $r=1$.

### 1.1. Nonabelian socle

Compute the socles, their simple factors and the actions by conjugation, as in the [primitive action argument, Sections 2–3](../GraphPrimitiveActions/README.md). Require matching types. Write $E=T^r$ for the source socle, with nonabelian simple $T$. By the degree formulas there, in product action $m=c^r$ with $T$ faithful on $c$ letters, and in almost simple type put $r=1,c=m$. In all remaining cases $|T|^r\le m^2$. Thus $r=O(\log m)$ and $|\operatorname{Out}(T)|^r=m^{O(1)}$, using $|\operatorname{Out}(T)|=O(\log |T|)$ and $|T|\le c!$ in the first two cases.

An isomorphism of socles permutes the factors and uses one abstract simple-group isomorphism per factor. For conjugating bijections of the primitive groups the factor permutation must conjugate their induced groups $P,P'$. With just one minimal normal subgroup these position groups are transitive. Apply the position procedure and lift any adjustment by $P'$ to an element of $H'$. This is allowed because the desired list is modulo $H'$.

With two minimal normal subgroups each is regular and the other is its centralizer. The correspondence of the first with the opposite regular group obtained by fixing an origin identifies the two sets of factors. Indeed the origin stabilizer acts on the regular group by automorphisms and on the opposite copy by the same automorphisms. The two regular groups themselves fix all factors under conjugation. Thus the position action consists of two identical copies of one transitive action on $r/2$ points. Try both possible orders of the orbits. On the first use the preceding list modulo the target action, adjusting both orbits at once. The map on the second has to induce the same conjugation, so differs from the first by an element of the target centralizer on $r/2$ points. There are at most $r/2$ such elements, obtained by prescribing one point image and propagating.

For each position choice try all simple isomorphisms modulo inner automorphisms on each factor, by the simple group algorithms in the cited primitive action argument. The missing inner adjustments are independent in the target socle, hence allowed. For each resulting abstract socle map, prescribe the image of one vertex in all possible ways and propagate equivariance on generators. The socle is transitive, so this gives every desired map up to the allowed adjustments. Check bijectivity and conjugation of $H$ onto $H'$. Deduplicate modulo $H'$ by membership. This proves the nonabelian case.

### 1.2. Elementary abelian socle

Put the regular socles in vector coordinates and choose origins. After a target translation a conjugating bijection fixes the origin. It must then be a linear map carrying the irreducible point stabilizer $J\le \mathrm{GL}_d(p)$ onto its counterpart $J'$, where $p^d=m$. It suffices to cover all these maps modulo $J'$. In what follows precomposition by $J$ is also allowed since a genuine conjugator takes $J$ onto $J'$.

Use [SmallOrder, Theorem 1](../GraphAffineSummands/SmallOrder.md) to enumerate systems of permuted direct summands of maximum length for each group. Take one source system and try every target system of the same maximum length. A conjugator must carry the selected source system to one of them. Write $t$ for the length, $e=d/t$ and $N=p^e$. The groups on the summands are transitive by irreducibility. The local image $L_i$ of a summand stabilizer is linearly primitive, since any further direct sum system would transport to a longer one. Use the position procedure to fix the summand bijection $\pi$ up to target action. There are only $2^{O(t)}$ choices. We explain how to finish **with this bijection fixed**.

For local order at most $N^{c_0}$, with the fixed constant in [Wide, Section 1](../GraphAffineSummands/Wide.md), list all local conjugators by [Small, Section 4](../GraphPrimePowerActions/Small.md). Try the choices independently in each position. The cost is $N^{O(t)}=m^{O(1)}$. In all branches require the prospective local groups to have matching orders.

For larger order, [Wide, Section 1](../GraphAffineSummands/Wide.md) and [Large, Sections 1–4](../GraphPrimePowerActions/Large.md) give an extractable normal quasisimple group $D_i$ in each $L_i$, transported into its counterpart by every local conjugator, with
$$
 [L_i:D_i]\le N^5,\qquad |D_i/Z(D_i)|>N^6,\qquad
 |\operatorname{End}_{D_i}(W_i)|\le N^2
$$
on the $i$th summand $W_i$. In particular the center has size at most $N^2$. Linear conjugators of the $D_i$ are available in $N^{O(1)}$ time modulo the corresponding quasisimple group. Form
$$
 J_0=J\cap\prod_i D_i,\qquad B=J_0'.
$$
These computations are in Wide, Section 1, first taking the kernel of the position action and then imposing each local preimage condition at index at most $N^5$. These facts apply to the given linear groups themselves. No assumption on an unknown graph stabilizer is needed.

If $J_0$ projects onto the $D_i$, the derived group $B$ is a product of quasisimple groups supported on disjoint sets of positions, each projecting onto every $D_i$ of its support with central kernel. Apply the strip argument of [Wide, Section 4](../GraphAffineSummands/Wide.md) before its graph filter. More explicitly, require $\pi$ to match the supports on both sides. On a distinguished summand of a source support try a local conjugator of the layers modulo its source layer. Adjusting by the group on that support realizes this representative with no change of position. Choose generators of the support group that are commutators, retaining their arguments, by normal closure of the initial generator commutators and perfectness. Conjugate the projections of the arguments at the distinguished summand and lift in the target support group. The commutator of the lifts is independent of the lifts by centrality and must be the image of the given generator. At each other position the linear equations for an intertwiner with these forced images have at most $N^2$ solutions if an invertible one exists, by the endomorphism bound. Skip larger solution spaces and enumerate all others. The adjustments on different supports are independent in $B\le J$. This costs $N^{O(t)}$.

Otherwise let $F$ denote the kernel on positions. Wide, Section 1 gives $|F_i|\le N^2$ for each projection and shows that $D_i/Z(D_i)$ is a section of a subgroup of the symmetric group on $t-1$ letters. In particular
$$
 |D_i|\le\min(N^e,N^2t!)\le m^{O(1)} .
$$
Use the first bound for $e\le t$ and the second for $e>t$, where $\log_2(t!)\le t e$. Thus list **all** conjugators of the layers on the first summand by expanding the representatives there. Write $u$ for one such map. For each $i$ take $a_i\in J$ sending position $1$ to $i$ and choose $b_i\in J'$ inducing the position permutation $\pi\bar a_i\pi^{-1}$, where the bar denotes action on positions. These are ordinary permutation action lifts. A required conjugator $g$ must satisfy
$$
                  g a_i g^{-1}\in F' b_i ,
$$
where $F'$ here denotes the target position kernel. Its map from $W_i$ to the target position $\pi(i)$ therefore belongs to
$$
          F'_{\pi(i)}\,(b_i|_{W'_{\pi(1)}})\,u\,(a_i|_{W_1})^{-1}.
$$
Both sides have the same projection case for a genuine comparison. Try at most $N^2$ choices per remaining position. This uses a polynomial list for the first map only once.

All generated linear maps are tested for actual conjugation of $J$ onto $J'$. The position adjustments, strip adjustments and target translations were all inside the permitted groups. Thus the list covers every required coset. Deduplication works as before. For a self-comparison the listed elements and $H$ generate its normalizer, proving Lemma 2. For an ambient permutation group $A$ containing $H$, retain the representatives belonging to $A$ by membership. Each coset is entirely in or entirely out, so these representatives with $H$ generate $N_A(H)$. This argument requires the containment. See also the [announcement by Roney-Dougal of joint work with Brachter](https://sites.google.com/view/newperspectivescgt/abstracts) for related algorithms under containment.

## 2. Separating the linked cells

Join distinct cells when their adjacency rectangle is nonconstant. Call a connected component of this graph of cells a packet. Keep isolated cells. Two cells in different packets have a single constant adjacency bit between them. An isolated singleton has no internal data.

For a nonconstant rectangle, equality of rows is an invariant equivalence on its source cell. It cannot be universal, since equality of all rows and transitivity on the target would make the rectangle constant. Thus the rows are distinct. So are the columns. Consequently a member of $K$ fixing one of these cells pointwise fixes the other pointwise. In a packet $P$ the group $H_P$ induced by $K$ is therefore faithful on each cell. It is primitive there unless the whole packet is a singleton. Restriction to any one of these cells is an isomorphism onto its image, and the inverse on elements is computable by lifting along a permutation action. One may also propagate along the nonconstant rectangles.

The kernel $K$ is the direct product of its actions $H_P$. Restricting a member to one packet and acting identically elsewhere preserves all edges to other packets since the member fixes each cell as a set. Furthermore any graph comparison carrying cells to cells permutes packets, conjugates the entire kernels and induces a conjugation of the corresponding packet groups. This is where the full-kernel assumption matters.

In the output use one vertex per cell, initially colored by size, one vertex per packet and their membership relation. Record the constant bits between cells in different packets. It remains to encode the within-packet information with **exactly one extension** of every liftable permutation of cell vertices and no extension of any other. We use finite relations of bounded arity with named colors until the last step.

## 3. Nonregular primitive actions

In a nonsingleton packet all cell actions are either nonregular or all regular. Indeed a regular primitive group is cyclic of prime order, whose faithful transitive actions are all regular. Mark the cases by different colors. The centralizer of a primitive nonregular permutation group is trivial. Its orbits form an invariant partition. If the centralizer is transitive the original group is semiregular, a contradiction. Otherwise every orbit is a singleton. Thus between two such actions of the **same abstract group** there is at most one equivariant bijection. Test existence by prescribing one point image in all ways and propagating.

**Choosing common actions.** On the combined list of nonregular cells of the two inputs, classify the induced permutation groups up to conjugacy by Lemma 2. Assign the classes distinct shared names and a fixed total order. For a packet $P$ use its least occurring class as a tag and record it on the packet vertex. Any comparison of packets as above preserves the tag. For each tag take one fixed model $R$, the actual induced group on one cell of that class in the combined list.

Construct for $P$ a list of isomorphisms
$$
                         \theta:R\longrightarrow H_P .
$$
For every cell of the tag class in $P$, use Lemma 2 on the model and the action on that cell. Conjugation by each listed bijection followed by the inverse restriction gives such a $\theta$. Use the maps on generators. The list is nonempty and covers modulo postcomposition by inner automorphisms of $H_P$ every identification realized on any cell of the tag class. Faithfulness of the restriction and availability of all its image elements justify this last assertion. One need not find all abstract automorphisms of $R$.

**A table for an identification.** Regard each cell $i$ in $P$ as an $R$-set via $\theta$. For each fixed tag collect these actions across all packets, identifications and inputs. Classify them by equivariant bijection for the fixed generators of $R$, by the preceding observation. Choose one ordered representative set for each class. There is a unique equivariant map from a cell to its representative. Denote this coordinate map by $u_{\theta,i}$. Record the following table.

1. At each cell $i$ record the name of its $R$-set class.
2. At each ordered cell pair $(i,j)$ record the complete adjacency matrix in the coordinates $u_{\theta,i},u_{\theta,j}$. Include $i=j$.

Names and matrix strings are jointly coded by equality on the two inputs. If $\theta$ is replaced by $\operatorname{Int}(h)\theta$ with $h\in H_P$, the new coordinate maps are $u_{\theta,i}h^{-1}$ on their respective cells by uniqueness. Thus the entire table is unchanged. This proves that quotienting the list of identifications by inner changes loses no tables.

For each **distinct** table add one vertex of a common new color linked to the packet. Store its entries by colored relations on this vertex and the corresponding one or two cell vertices, preserving slot order. Repeated tables give just one vertex. All lists and matrices have polynomial total size.

**Exactness.** A comparison taking packet $P$ to packet $P'$ induces an isomorphism $\alpha:H_P\to H_{P'}$ by conjugation. For every listed $\theta$ the map $\alpha\theta$ is realized on a cell of the target tag class, so occurs up to an inner change. The comparison is equivariant for those two identifications, so it carries the corresponding tables to one another. Apply the same argument in reverse. Hence it matches the sets of distinct tables.

Conversely, for a proposed bijection $\sigma$ of cells, even one matching pair of tables gives a lift on this packet. On cell $i$ use
$$
                  u_{\theta',\sigma(i)}^{-1}u_{\theta,i}.
$$
All internal adjacencies are correct by the matrix entries. The packet map conjugates the two packet groups by $\theta'\theta^{-1}$. The induced action on the **table vertices** is unique for any fixed $\sigma$, because identical tables have been merged. Different choices of a matching pair may of course give different lifts on the original vertices.


## 4. Regular actions

Here $H_P$ is cyclic of prime order $p$, acting regularly on each cell. For each ordered pair of cells $i,j$ include as new vertices all $H_P$-equivariant bijections $f:i\to j$. Include pairs with $i=j$. There are precisely $p$ maps for each pair, obtained by prescribing the image of one point. Mark source and target by their respective relations to the cell vertices. Give $f$ the bit recording adjacency of $x$ and $f(x)$, independent of $x$ by transitivity. Use zero for a point paired with itself. Add the ternary relation recording composition, with distinguished slots for the two inputs and their composite.

Any comparison conjugating the packet groups acts on these vertices by transport of maps. Conversely suppose we have a comparison of the encoded relations over a cell bijection $\sigma$, writing $f\mapsto f^*$ for its action on these maps. Choose one cell $i$ in the packet and arbitrary $x\in i$, $x'\in \sigma(i)$. Every original point in cell $j$ is uniquely $f(x)$ for a map $f:i\to j$. Set
$$
                              f(x)\longmapsto f^*(x').
$$
This is bijective. For any map $h:j\to k$ it sends $h(f(x))$ to $h^*(f^*(x'))$ by the composition relation. Thus it transports every map as specified. Since each ordered pair of original vertices is of the form $(y,h(y))$, the bits prove preservation of adjacency.

To check uniqueness on encoded vertices, two liftings of the same cell bijection differ by a cell-fixing automorphism of the source packet. Such an automorphism extends by the identity on the rest of the graph and hence lies on the packet in $H_P$. It commutes with all the recorded maps by definition. Thus the two induced permutations of map vertices agree. This argument also covers a single regular cell.

## 5. The resulting graphs

The matching lifts on different packets combine freely because the interpacket bits are recorded. They give isomorphisms of the original graphs inducing exactly the prescribed cell bijections. On the encoded relations each such bijection has just one extension by Sections 3 and 4. This correspondence respects composition, since it is given by restriction to cell vertices. All original lifts form a coset of $K$ by taking differences. The explicit choices above recover one lift from any encoded isomorphism. Given just a cell bijection, in a nonregular packet search for a matching pair of tables. In a regular packet try all $p(p-1)$ conjugating bijections of one source cell with its prescribed image (one conjugator followed by the affine group of the regular prime cycle). Propagate to the other cells using distinct columns on nonconstant rectangles along a spanning tree. Check the resulting packet maps and all cross bits. Packets are independent, so one success per packet suffices.

For completeness convert the relations to a vertex-colored simple graph using one extra vertex per relation tuple, colored by the relation and its value, and one slot vertex per tuple entry, colored by slot. Join the tuple vertex to its slots and each slot to the corresponding object. Use disjoint palettes for object, tuple and slot roles. Equal tuple records are stored only once. The encoding extends comparisons uniquely, including for repeated entries of a tuple.

To remove colors, number the joint palette starting at one. At every vertex of color $a$ attach three disjoint pendant paths of lengths $1,2,a+2$, measured in edges from that vertex. Original vertices are exactly the vertices of degree at least three. After their removal the incident path lengths recover their colors. The three lengths are distinct at each vertex, so no permutation of paths or internal reversal over a fixed original vertex is possible. This gives simple uncolored graphs with the claimed exact comparison and automorphism properties, in polynomial time. This proves Theorem 1.

**An implication using rigid graph nonisomorphism.** Suppose rigid graph nonisomorphism has an unambiguous polynomial-time verifier on pairs of rigid graphs. Then for the full-group promise of the corollary, both comparison outcomes have unambiguous polynomial-time verifiers. Positive comparisons of rigid graphs have just one map. For negative comparisons use the hypothesis on the two rigid outputs. The same conclusion holds if the full groups under this promise are available via unambiguous polynomial-time transducers. No such procedure for arbitrary hidden orbit partitions follows from this argument.

For an unnamed invariant partition, Theorem 1 also permits testing whether its cells are already the full group orbits, under the supplied-kernel hypotheses. The kernel is transitive on each cell, so equality holds exactly when the quotient graph is rigid. Under the same rigid nonisomorphism hypothesis this latter property has an unambiguous verifier on all graphs, by the [smart reduction of graph automorphism to rigid graph isomorphism](https://pages.cs.wisc.edu/~dieter/Papers/gi-mktp-note.pdf). Indeed each oracle query on the true execution uses rigid graphs. Simulate the two possible answers by the two verifiers. At the first incorrect answer the corresponding verifier cannot accept, so later queries off the true execution cannot create another accepting computation.

