# A counterexample to the logical vertex cover conjecture and a criterion for bounded neighborhood diversity

[Dawar, Pago and Seppelt, Conjecture 7.7](https://arxiv.org/pdf/2502.06740#page=41), also [ITCS 2026, Conjecture 11](https://doi.org/10.4230/LIPIcs.ITCS.2026.46), proposes a characterization of small symmetric circuits for bipartite subgraph polynomials by the minimum of the vertex cover numbers of a pattern and its bipartite complement. We give a negative answer even with both graphs connected, both part sizes equal and both cover numbers linear. We also prove a replacement characterization under a bound on the number of distinct neighborhoods.

All graphs in this note have two specified sides. Pad patterns with isolated vertices to the host part sizes $n,m$. Their polynomial $p_F$ is the sum over distinct row and column permutations of the incidence matrix $F$, each matrix $M$ contributing $\prod_{ij:M_{ij}=1}X_{ij}$. Equivalently sum over all pairs of permutations and divide by the side-preserving automorphism count. Any change by a nonzero rational normalization depending on padding is immaterial here. Use rational weights, and circuit symmetry under $\mathfrak S_n\times\mathfrak S_m$.

Let $a(F)$ be the minimum number of rows and columns in total whose deletion leaves a matrix with **all rows identical or all columns identical**. Empty matrices qualify. The surviving entries then depend on at most one coordinate. This differs from demanding a constant matrix.

**Theorem.** Bounded $a(F)$ suffices for polynomial-size symmetric arithmetic circuits and bounded counting width on rationally weighted bipartite graphs. Conversely, for families with at most $D$ distinct rows and at most $D$ distinct columns, bounded counting width implies bounded $a(F)$. In fact the width grows at least linearly in $a(F)$ up to constants depending on $D$, for large $a(F)$.

Consequently on square hosts, or more generally when $n+m$ is polynomially bounded in $\min(n,m)$, the following conditions are equivalent for such bounded-diversity families.

1. $a(F)$ is bounded.
2. Counting width on rational edge weights is bounded.
3. Symmetric circuits of polynomial maximum orbit size exist.
4. Symmetric circuits of polynomial size exist.

We use the bijective pebble game convention for counting width. A change by one between the counting logic and Weisfeiler–Leman conventions does not affect the assertions. For the circuit implications we use [the support and game arguments in §§1–2](SymmetricCircuits.md). In particular polynomial orbit size on the indicated hosts bounds the support separately in each part by an absolute constant. As usual, for an orbit bound one can use rigid circuits, or pass to formal expressions, whose orbits are no larger. The host size proviso is only used for the implication from orbit size.

## 1. Connected examples

Let $n=m=2l$ with $l\ge3$. Split the rows into two sets $A,B$ of size $l$. All but two columns have neighborhood $A$. For distinct $a_0,a_1\in A$ and $b_0\in B$, the remaining two columns have neighborhoods

$$
(B\setminus\{b_0\})\cup\{a_0\},\qquad B\cup\{a_1\}.
$$

The ordinary columns connect all of $A$, and the second special column joins all of $B$ to it. In the complement the ordinary columns connect all of $B$, the first special column joins $A\setminus\{a_0\}$ to $b_0$, and the second joins $a_0$ to the other rows of $A$ except $a_1$. Both graphs are connected. Each contains a matching of size $l$ using ordinary columns alone, so the proposed logical vertex cover number is at least $l$. Yet $a(F)\le2$ by removing the special columns. One can fill out a family indexed by all pairs of part sizes by using the zero matrix at other sizes.

## 2. The upper bound

Fix at most $c$ exceptional rows and columns witnessing $a(F)\le c$. After transposing if necessary the residual entries depend only on the row. Enumerate injections of the exceptional rows and columns into their respective host sides. For each placement include the product of all required exceptional-to-exceptional entries.

Group the other pattern rows by their bit in the residual block and their incidences with exceptional columns. Group the other columns by their incidences with exceptional rows. There are at most $2^{c+1}$ types per side. For an available host row $i$ and row type $t$, let $R_{it}$ be the product of the required entries in exceptional columns, multiplied by the product of **all** entries in available columns of row $i$ if its residual bit is one. Define $C_{ju}$ for each available column $j$ and type $u$ by its required exceptional-row entries alone.

The coefficient of the prescribed row multiplicities in

$$
\prod_{i\ \mathrm{available}}\left(\sum_t Y_t R_{it}\right)
$$

sums over all assignments of row types. Use the analogous expression with the $C_{ju}$ for columns. Multiply the two coefficients and the exceptional product. Multiplying by the factorials of all type multiplicities restores the sum over labeled placements. Sum over the exceptional placements and normalize.

Coefficient extraction in a bounded number of variables of individual degree at most $n+m$ uses a polynomial-size grid of rational evaluations and interpolation. These operations are symmetric. Every permutation transports the subcircuit of a placement to that of the transported placement, with the same evaluation parameters. The host-indexed products are unordered. Moreover the gates are supported on the exceptional images and at most two further labels, since types and interpolation parameters are fixed. Thus the counting width bound follows from the support game directly, even for very unequal part sizes.

## 3. A large nonconstant rectangle of types

Collapse equal rows and equal columns to obtain a binary matrix $L$ with distinct rows and distinct columns. Call the resulting classes types and their cardinalities multiplicities. Put $a=a(F)$ and assume $a$ is large. Choose $M$ among $a/(4D\cdot 2^j)$ for $0\le j\le2D$ so no type has multiplicity in $[M/2,M)$. Such a choice exists by disjointness of these intervals and the bound of $2D$ on the total number of types. Call types of multiplicity at least $M$ large. Removing the other types costs at most $2DM<a$. Thus the large-by-large matrix depends on both coordinates.

Some two large row types $A,B$ and two large column types $C,D'$ have nonzero mixed difference

$$
\Delta=L_{AC}-L_{AD'}-L_{BC}+L_{BD'}.
$$

Otherwise the difference of any two rows on the large columns is constant. As soon as two rows differ, that difference is $1$ or $-1$, making both rows constant and so every row constant. If no two differ, all rows are identical. Either conclusion is impossible.

Among quadruples with $\Delta\ne0$, minimize the sum of the Hamming distances between the two full rows and between the two full columns of $L$. Then the only large row types agreeing with $A,B$ wherever these two agree are $A,B$ themselves. Indeed, any third such row would split their difference into two differences of strictly smaller distances, one of which still has nonzero mixed difference against $C,D'$. The same holds for the columns. Consequently a multiset of $s$ large row types with vector sum $L_{A,*}+(s-1)L_{B,*}$ must consist of one $A$ and $s-1$ copies of $B$. The unanimous coordinates force the two possibilities and one differing coordinate fixes the counts. There is an identical assertion for $C,D'$.

## 4. Two weighted inputs invisible to many pebbles

We use a parity construction in the spirit of [Cai, Fürer and Immerman](https://doi.org/10.1007/BF01305232). For all sufficiently large $t$ there is a simple bipartite base with $t$ vertices per side, all degrees between two and 66, in which deleting at most $t/8$ vertices leaves a connected component of size greater than $t$.

Take 64 independent uniform perfect matchings and add an alternating Hamilton cycle, suppressing duplicate edges. For a partition into $U,W,Z$ with $2t/5\le |U|\le t$ and $|Z|\le t/8$, one side contains at least $t/5$ vertices of $U$, and the opposite side contains at least $3t/8$ vertices of $W$, since it has at most $t/2$ of $U$. The probability a matching avoids that rectangle is at most $(1-3/8)^{t/5}$ by sampling without replacement. A union bound over at most $3^{2t}$ partitions gives probability less than one for any such separation in all 64 matchings. If there were no component larger than $t$ after deletion, one could take a component in the indicated size interval or accumulate smaller components until reaching $2t/5$, giving such a separation.

Take $t=\lfloor M/2^{66}\rfloor$, so the base exists for sufficiently large $a$. Replace each base vertex $v$ of degree $d_v$ by a fiber of $s_v=2^{d_v-1}$ binary strings on its incident edges, of prescribed parity $\epsilon_v$. Use row fibers on the left, column fibers on the right. The remaining host labels are called anchors. Each side uses at most $M/2$ positions in fibers. Compare all parities zero with exactly one parity one. Between fibers for an edge $e=vw$, color a cell according to whether the two strings agree on $e$, distinguishing the two colors separately for each base edge. Use a constant color on each other fiber pair. All cells from one anchor to a given opposite fiber receive one color specific to that anchor and fiber. Give every anchor-anchor cell a separate color. We will assign rational weights to these colors.

Duplicator wins the bijective game with $\lfloor t/8\rfloor$ pebble pairs for every common choice of weights. For occupied fibers maintain translations by bit strings, consistent on shared edge coordinates. They come from a global assignment of one bit per base edge, with incident sum modulo two equal to the difference of prescribed parities at every vertex except one defect in the component larger than $t$ outside the occupied base vertices. This holds initially by moving the single defect along a path to that component, toggling the edge bits of the path. The base is connected by construction.

After lifting a pebble the old large component lies inside the new large component. Keep anchors fixed. For each possible newly occupied vertex $v$, the large component remaining after also deleting $v$ lies in the current large component, since both have more than half the vertices. Move the defect inside the current component to a vertex of that remaining component. This preserves all occupied translations and gives the required translation at $v$. Use the resulting bijection on that fiber. These choices can be made separately for different unoccupied fibers to form the announced global bijection. After the move keep just the global edge assignment used for the selected fiber. On an anchor or already occupied fiber the unchanged assignment suffices. Thus the invariant persists, and all pebbled colors are respected.

## 5. The polynomial sees the parity

Use one indeterminate per color. In the all-even input place one row of type $A$ at the zero string of each row fiber and rows of type $B$ everywhere else in those fibers. Do the same with $C,D'$ in the column fibers. Fill the anchors with the remaining labels of the pattern in any fixed order. Every type is represented among anchors, since at most $M/2$ labels per side were used and all chosen types had at least $M$ labels. This placement contributes a monomial with positive coefficient.

Suppose a placement on the odd input contributed the same monomial. The exponents on anchor-anchor colors fix the entire labeled anchor submatrix. Its reduction by identical rows and columns is $L$, since the original anchors contained every type. Thus the alternative anchors must also represent all types. Their assignment induces an automorphism of the reduced matrix, possibly permuting the names of the types. Use the **original anchor names** for the types throughout this placement.

In these names, no fiber label can be of small type. Each large type in the original placement already has at least $M/2$ anchors, so must be assigned to an actual large type in the alternative placement by the multiplicity gap. This accounts for every large type. The remaining anchor names together use exactly the total multiplicity of all small types, leaving none for the fibers.

The exponents between one row fiber and each column anchor give the sums of the row entries over that fiber, for every column type. By §3 these sums force exactly one row of type $A$ and all the rest of type $B$. Likewise each column fiber has one $C$ and all remaining columns of type $D'$. Call the exceptional string in each fiber its selected string.

On a base edge $vw$ write $x_i$ and $y_j$ for the indicators that strings $i,j$ in the two fibers are selected. The incidence bit at their cell is

$$
L_{BD'}+(L_{AD'}-L_{BD'})x_i+(L_{BC}-L_{BD'})y_j+\Delta x_i y_j.
$$

Sum over cells of the agreement color. Every string agrees with exactly half of the opposite fiber on this edge coordinate because all degrees are at least two. Hence the first three terms contribute a fixed total independent of the parities and the selections. The last term contributes $\Delta$ precisely if the selected strings agree, and zero otherwise. Since $\Delta\ne0$, matching the monomial of the all-zero selections forces agreement on every edge.

The selected strings would therefore define one bit per base edge. The sum modulo two of their vertex parities must be zero, since each edge contributes twice. This contradicts the odd input. Thus the two polynomials in the color variables differ. Some common rational specialization distinguishes them, since the field is infinite. The earlier game strategy survives this specialization.

This proves the width lower bound because $t$ is bounded below by a positive constant times $a$ for large $a$, with the constant depending only on $D$. It proves the claimed equivalence and gives a quantitative obstruction in the bounded-diversity case without any sparsity hypothesis.
