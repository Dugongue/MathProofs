# Certifying exclusion by local maps modulo a proposed group

The main device is a search whose shortcuts are valid for **any verified subgroup**. When the search finishes it can therefore verify that the subgroup is full. This removes the need for a proof that the guessed shortcuts were maximal.

## Theorem 2

Fix a polynomial budget and deterministic choices of the invariant partitions, matrices and orderings described below. There is a polynomial-time verifier with at most one accepting witness on every input for each of the following outcomes on its domain.

* Two colored graphs have no isomorphism, or have an isomorphism.
* A graph with labels $c$ has no automorphism adding one to $c$, or has such an automorphism.
* A graph has automorphism order prime to a specified prime, or divisible by it.

In the first case the domain consists of instances where both the target self-comparison and the comparison of the inputs finish within budget using the true target group. The second uses the pair colored by $c$ and $c-1$. The third needs just the self-comparison, without phase colors. On the promises of [Theorem 1](Shift.md) the second case tests the desired prime. With the exact kernel supplied, that comparison is deterministic on its domain and needs no self-comparison.

### Linear restrictions on a single cell

Write $A,B$ for the source and target and use column vectors for points. Use any deterministic polynomial-time isomorphism-invariant refinement of vertex colors, with names matched across the two inputs. Examples include stable color refinement and invariants of pointed graphs. A discrepancy of color counts settles nonisomorphism. Write $C_i,D_i$ for corresponding cells.

A particularly useful refinement on a colored comparison with phases is to apply further tests separately in each phase, keeping the phase as part of the name. Unlike an unpinned test on one uncolored input, this can distinguish arbitrarily many roles inside each position.

Choose a fixed tuple length $k\ge1$. In the vector spaces on ordered $k$-tuples include the orthogonal coordinate projectors onto the diagonal tuples of each cell. Add any deterministically polynomial-time constructible list of rational matrices of polynomial bit length, paired across inputs and intertwined by the tuple action of every isomorphism. Close the list under transpose. Examples include adjacency for $k=1$, tuple color projectors, coordinate permutations and sums over replacements of a single coordinate between prescribed tuple colors. Solve the simultaneous linear equations
$$
                  T M_A=M_B T
$$
over the rationals. Let $L_i$ be the **image** of the solution space on the diagonal tuples of $C_i$ into those of $D_i$. All these spaces and their restrictions are obtained by linear algebra of polynomial bit complexity for fixed $k$.

Let $\mathcal P_i$ consist of the bijections $C_i\to D_i$ whose permutation matrices belong to $L_i$. Each true isomorphism restricts into every $\mathcal P_i$. A crucial extra property is
$$
                P,Q,R\in\mathcal P_i \ \Longrightarrow\
                P Q^{-1} R\in\mathcal P_i.
$$
Indeed choose any three global linear lifts. The transpose of the middle lift intertwines in reverse, so their corresponding triple product intertwines forward. The cell projectors make the product restrict blockwise. On the chosen block the transpose is the inverse. No lift was required to be globally invertible. Thus a nonempty list is a coset $H_i P_i$ for any one of its members $P_i$, with $H_i$ a group on $D_i$.

### Enumeration up to known symmetries

Let $U\le\operatorname{Aut}B$ be supplied or guessed and checked generator by generator. Use $U_i$ for its image on $D_i$. Left multiplication by $U_i$ preserves $\mathcal P_i$ and $L_i$ because every element lifts to an actual target automorphism.

Choose a sequence of source columns on which evaluation is injective on $L_i$. One deterministic rule adds the first column killing some remaining ambiguity until the common kernel is zero. For a prefix, keep injections into $D_i$ whose specified unit-vector columns extend **linearly** to some member of $L_i$. This is a necessary condition. At the next column branch only over least representatives of unused target points under the pointwise stabilizer in $U_i$ of the preceding images. Feasibility is invariant under that stabilizer. At full evaluation the linear lift in the block is unique. Keep it only if it is a permutation matrix.

Induction on prefixes gives exactly one representative per $U_i$-orbit of feasible injections. Consequently the surviving list contains one representative per $U_i$-orbit on $\mathcal P_i$. If the list is empty there is no isomorphism. Otherwise choose its first member $P_i$. Generators for $H_i$ are those of $U_i$ and the ratios $P P_i^{-1}$ for representatives $P$. This follows by writing every member of $\mathcal P_i$ as $uP$. The full group $U$ may couple different cells. Independent action of its projections is used here only to describe **local** lists.

### Enforcing all pair constraints

Take the product $H=\prod H_i$ on the disjoint target cells and the union $P$ of the maps $P_i$. We need the subset of $HP$ transporting every source adjacency block to its target. Include the internal blocks. For each pair $i,j$ the corresponding group acts on binary matrices by permuting rows and columns, with simultaneous permutations for $i=j$.

Maintain the residual set as $L g P$ with $L\le H$, initially $L=H$ and $g=1$. For the next pair enumerate the orbit under $L$ of the current block of $gP(A)$, with one transporter to each matrix. If the target block is absent after completion, return empty. Otherwise take a transporter $l$ to the target, replace $g$ by $lg$ and $L$ by its subgroup stabilizing the target block. This stabilizer is computed by the Schreier generators from the enumerated orbit, conjugating to the target as needed. Reduce generator lists by permutation-group algorithms after every stage. The invariant is exact because the previous constraints hold throughout the old coset. After the last pair the survivors are precisely all isomorphisms. The extra local relaxations have disappeared.

No unrestricted set-stabilizer or subgroup-intersection oracle is used. Breadth-first orbit searches and the [polynomial permutation-group algorithms of Furst, Hopcroft and Luks](https://hdl.handle.net/1813/6282) suffice. Use a cutoff before an orbit or a search tree becomes too large. Reaching a cutoff returns **undecided**.

### Quantitative sufficient conditions

Let $b_{it}$ be the number of $U_i$-orbits of linearly feasible injections for prefix length $t$, including the empty prefix when feasible. A bound on $\sum_{i,t} b_{it}$ bounds the number of attempted children up to a factor of the number of vertices. A constant number of determining columns per cell suffices. Even an unbounded number is allowed when the quotient search stays small.

Let $R_{ij}$ be the target adjacency block and $U_{ij}$ the simultaneous image of $U$ on the two cells. For distinct cells its orbit under $H_i\times H_j$ has size at most
$$
 [H_i:U_i]\,[H_j:U_j]\,[U_i\times U_j:U_{ij}] .
$$
Indeed $U_{ij}$ fixes it. The first two indices are the lengths of the lists of representatives. On a diagonal block the corresponding bound is $[H_i:U_i]$. To make these bounds apply even to a wrong source block, search **from the target** under the current $L$ and invert the transporter. Thus polynomial bounds on the prefix sum and on these orbit sizes suffice, regardless of the order of $U$. The indices are only upper bounds. For instance a constant block has orbit size one even with an enormous index.

For an explicit case with unbounded cells, take disjoint cliques of distinct colors. On a cell of size $s$, using just cell projectors and adjacency, the linear space includes all permutation matrices and determining columns require at least $s-1$ points. The full symmetric group has one orbit at each injection length. The block searches have size one. This illustrates why a bound on the number of columns alone can discard easy certificates.

### Unique witness and absence of circularity

Fix the vertex order of $B$. Encode a subgroup by its table of stabilizer orbits, in increasing order of row and image. Row $i$ contains for each attainable image of $i$ fixing the earlier vertices the lexicographically least permutation in the subgroup realizing that prefix. There are at most quadratically many permutations. They generate the group by successive coset decompositions. From any generators the canonical table can be reconstructed in polynomial time by orbit and stabilizer operations, greedily minimizing later images within a coset. Use one fixed serialization.

Guess exactly this table for $U$. Check that its entries preserve $B$ and that reconstructing the canonical table of the generated group gives exactly the input table. Run the preceding procedure on $B,B$ with these generators. Require completion and equality of the computed group with $U$. The identity belongs to the result on every completed self-comparison. The proof of exactness used only $U\le\operatorname{Aut}B$, so every passing guess equals the full group. Now run the desired comparison or test the order of the group. On any cutoff reject for both signs.

All choices after the guess are deterministic. Hence each sign defines a total UP language, and the two languages partition the defined domain. In particular this yields a unique negative certificate even when the group required to shorten the search was initially unknown. No assertion that the domain contains every graph follows from uniqueness.
