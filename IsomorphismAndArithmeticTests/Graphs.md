# Sublinear nondeterminism, smart queries and unambiguous alternation for graph isomorphism

We allow any finite structure $X$ on $n$ vertices specified by vertex colors and a complete table of colors $A(x,y)$ on ordered vertex pairs. The input lists the vertices explicitly. The colors have fixed names. Several binary relations may be bundled into one color. This includes directed graphs, simple graphs and comparison of rectangular matrices under independent row and column permutations, in the last case with $n$ equal to the sum of the two dimensions. For matrices use distinct vertex colors for the two sides, put entries on ordered pairs from the row side to the column side and use a common symbol elsewhere.

**Theorem 1.** There is an absolute rational $\delta>0$ such that for
$$
 B(n)=O\!\left(\frac{n}{2^{(\log_2 n)^\delta}}\right)
$$
the following statements hold without structural promises. Bounds are asymptotic, with small inputs handled directly.

1. A deterministic polynomial-time algorithm chooses an ordered tuple $P$ of source vertices. Given any proposed images of $P$ in $Y$, it computes the entire coset of isomorphisms extending these images, including the empty answer, in deterministic polynomial time. It returns a representative and generators of the source pointwise stabilizer in the nonempty case. The chosen tuple satisfies $|P|\lceil\log_2(n+1)\rceil\le B(n)$.
2. Positive comparison has a polynomial-time verifier using at most $B(n)$ nondeterministic **bits**. The number of accepting paths on a positive pair is exactly
$$
 [\operatorname{Aut}(X):\operatorname{Aut}(X)_{(P)}]\le 2^{B(n)}.
$$
All negatives have zero. For every source the subgroup in this index is obtained deterministically in polynomial time.

3. Each decision uses at most $B(n)+1$ adaptive smart Unique-SAT queries, with at most one affirmative reply. Exact comparison counts, including zero, and automorphism orders take $O(1+B(n))$ smart queries. Each decision also has a globally unambiguous alternating polynomial-time game starting existentially with at most $B(n)+2$ blocks. The latter bound applies to any deterministic polynomial-time predicate of the full source group in a canonical table and the lexicographically first comparison, including a special value for absence.

In particular $B(n)=o(n/\log^j n)$ for every fixed $j$. These bounds strengthen the unrestricted [witness count](../FewWitnessesAndSmallSupports/SmallSupports.md) and extend the sublinear [query](../FewWitnessesAndSmallSupports/Queries.md) and [alternation](../IsomorphismWitnessBounds/Games.md) bounds beyond their structural settings. They do not give polynomial ambiguity for unrestricted GI.

## 1. Two reductions in the size of color classes

The external time bound used below is [Babai, Corollary 1.1.4](https://arxiv.org/pdf/1512.03547#page=5). On vertex-colored graphs of size $N$ and largest color multiplicity $W$, decision takes time
$$
 N^{O(1)}\,2^{O((\log_2(W+2))^c)}
$$
for an absolute integer $c\ge1$. The usual pinnings give search and generators within the same form of bound. Try images of the next point in order and color matched points by fresh corresponding colors. In self-comparison, obtain one map per possible image fixing the preceding points. These transversals generate by successively undoing the images. No color class grows.

The same bound holds for our tables. After matching original vertex colors, encode each ordered pair by a new vertex of a color giving its pair color and the two endpoint colors in order. Use separate tail and head vertices on its connections to the two endpoints, carrying distinct role colors together with the pair vertex color. All new color types are disjoint from the old ones. Loops work with the same convention. Every table isomorphism extends uniquely and every graph isomorphism restricts to a table isomorphism. Multiplicity is at most $W^2$ and the graph size is polynomial. Color names can be sorted and compressed on the two inputs together.

The first reduction below uses individualization, refinement and flips as in the classical degree reduction tradition, for example [Babai and Luks, Section 4.4 on the reduction of Zemlyachenko](https://ix.cs.uoregon.edu/~luks/CanLabel.pdf#page=10). The second reduction keeps the resulting multiplicities small even in the presence of large connected components. Both are given explicitly to control the number of guessed bits.

### From short row distances to bounded degree

Fix integers $t,b\ge2$. For a vertex $x$ use the two-sided row
$$
                 R_x(z)=(A(x,z),A(z,x)).
$$
For every pair of vertices with rows differing in at least $t$ positions, form the set of these positions. A deterministic greedy choice of at most $1+\lceil 2n\ln(n+1)/t\rceil$ positions hits all the sets. Indeed among any nonempty family of remaining sets some position hits at least a $t/n$ fraction. Start with fewer than $(n+1)^2$ sets and use $1-u\le e^{-u}$. If $t>n$ no positions are needed. Call the chosen positions, in selection order, $P_0$. Ties may use input order.

Pin $P_0$ by giving its members distinct extra colors. Repeatedly refine by keeping the old color and the histogram of $R_x(z)$ over each current color of $z$. Do this for $n$ rounds, by which time the partition is stable. Call its cells $C,D,\ldots$. Vertices in the same cell have row distance less than $t$ because all chosen positions are distinguished.

On each ordered rectangle $C\times D$ record the strict majority two-sided color, or a special undefined value if none exists. These data are compatible with reversing ordered pairs since reversing interchanges the two entries of the color. A fixed $x\in C$ against uniform $z\in D$ has the same two-sided color distribution as the rectangle, by stability. The same holds with $z$ fixed and $x$ uniform, by stability in the other direction.

Make a simple graph $Z$ by joining distinct $x,z$ when their two-sided color differs from the rectangle majority or that majority is undefined. Keep the actual pair colors on these edges, all vertex colors and all loops. The other ordered pair colors are recovered from the majority table. Equivalently use an explicit new default color on all absent pairs and compare this modified structure together with the majority table. No two positions in different connected components of $Z$ have an exceptional pair between them.

For fixed $x\in C$ and a cell $D$, write $p_i$ for the color probabilities on $C\times D$. For uniform $x'\in C$, the expected number of disagreements with $R_x$ on $D$ is
$$
              |D|\left(1-\sum_i p_i^2\right).
$$
Indeed each $z\in D$ contributes $1-p_{R_x(z)}$. If a strict majority exists, the number of exceptions in that row is $|D|(1-\max_i p_i)$, at most this expectation. If there is no strict majority the expectation is at least $|D|/2$. Thus the degree of $x$ is at most twice its expected row distance from $x'$, hence less than $2t$. This bounds the **total** degree across the different cells.

An isomorphism realizing proposed images of the pins preserves all the refinement data. To compare two graphs use joint signature naming at each round and check equal cell sizes and majority tables. If a check fails there is no extension. Transport of the modified structure with these tables equal is precisely transport of the original structure respecting these pins.

### From bounded degree to bounded multiplicity

Use the bound $\Delta=2t$ on maximum degree in $Z$. Set aside every connected component of $Z$ of size less than $b$, collecting these in $U$. In the remaining induced graph choose any vertex of a component of size at least $b$. Take the closed ball about this vertex at the first radius where the ball has size at least $b$. Record its center as a new pin, record its vertices as a set $D_1$, and remove them. Repeat in the remaining induced graph whenever it has a component of size at least $b$. Use input order to make all choices deterministic. Write $D_1,\ldots,D_j$ for the successive removed sets and $P_1$ for the list of centers. Then
$$
           j\le n/b,\qquad b\le |D_i|\le (\Delta+1)b.
$$
The preceding ball has fewer than $b$ vertices and one growth step at most multiplies size by $\Delta+1$. Each removed set is forced by the center and the previous removals. In the target construct the corresponding sets by using the **proposed center images in the source order**. Check availability of the centers, component sizes, corresponding radii and ball sizes, and the stopping condition. The target never has to reproduce a numbering-dependent choice made on the source.

Every component remaining outside $U$ after the last removal has fewer than $b$ vertices and touches at least one removed set. Otherwise it was a whole original component of size less than $b$ and was in $U$. Assign it to the first $D_i$ it touches in $Z$. At most $\Delta|D_i|$ components can be assigned there. Give $D_i$ and the components assigned to it a common new label $i$, refining all the retained vertex colors. Pin the centers individually as well. The largest color multiplicity on the resulting structure outside $U$ is at most
$$
               W=b(\Delta+1)(1+b\Delta).
$$
The label is preserved under any comparison taking the pin list to its proposed image, so it loses no extensions. Conversely transport respecting the updated colors takes the centers and the first list of pins to their required images.

On $U$ compare the multiplicities of the types of its connected components by pairwise tests of the modified colored structures. Each component has fewer than $b$ vertices. The forced colors of $P_0$ are retained also here. Within each type any matching works. For the source group use generators of each internal group together with interchanges between equal-type components by a chosen comparison and its inverse. These generate since any permutation of equal components is realized and a map fixing all the components restricts to their internal groups. The component calculation combines independently with the one on the complement of $U$, because all cross entries of the modified tables are default.

Use the concatenation $P=(P_0,P_1)$ with inconsistent or noninjective partial assignments rejected. If a center is already pinned it must have the same image both times. This establishes the deterministic extension and group calculation with cost polynomial in the input size times $2^{O((\log_2(W+2))^c)}$. All auxiliary comparisons for generators or search use refinements of these bounded-multiplicity instances.

### Choice of parameters

Write $L=\lfloor\log_2(n+1)\rfloor$ and choose a positive rational $\delta$ with $c\delta<1$. Take
$$
                 b=t=2^{\lfloor 2L^\delta\rfloor}.
$$
The floors are computable by integer operations since $\delta$ is fixed rational. Then $\log_2(W+2)=O(1+L^\delta)$ and every extension calculation is polynomial-time. For $d_X=|P|\lceil\log_2(n+1)\rceil$ we have
$$
 d_X = O\left(\frac{n\log^2(n+1)}{2^{2L^\delta}}+\log(n+1)\right)
      = O\left(\frac n{2^{(\log_2 n)^\delta}}\right).
$$
Use a uniform upper bound $B(n)$ from the displayed pin counts. For example the greedy count can be replaced by $1+\lceil 2n\lceil\log_2(n+1)\rceil/t\rceil$.

## 2. Counting guesses and scoring the group

Write $G=\operatorname{Aut}(X)$ and $H=G_{(P)}$. Use the extension calculation on the identity pin assignment to obtain $H$. Guess the target tuple in a fixed-length encoding with one representation per image vertex, using $d_X$ bits, and accept exactly when it extends. Each nonempty fiber of comparison maps with the same tuple is exactly one right action orbit under $H$. This gives both the bit bound and the exact path count. In particular
$$
                 [G:H]\le n^{|P|}\le 2^{d_X}.
$$
For rectangular matrix comparison the nondeterministic bits are measured in the numbers of rows and columns even if the table is dense or has many different entries.

Here is the smart query argument in full. A call to Unique-SAT is smart when the formula queried on the actual computation has zero or one satisfying assignments. We use the subgroup table and score strategy of [Smart queries](../FewWitnessesAndSmallSupports/Queries.md) with the new subgroup $H$.

Guess a canonical table of an intermediate group $H\le J\le G$. In point order, at the step for point $x$, consider the elements fixing all earlier points. Store the lexicographically least such permutation for each possible image of $x$ under this stabilizer and a blank for each impossible image. A full table generates the group by successive cancellation of point images. Recompute the table from its entries and verify equality, test the individual entries as automorphisms and test containment of the computed $H$. These are polynomial-time operations by [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). For lexicographic minimization in any explicitly given coset, choose each next least image via a point orbit and continue with the corresponding representative and point stabilizer.

Use the computable score
$$
               s(J)=\lfloor\log_2[J:H]\rfloor .
$$
A proper subgroup of $G$ containing $H$ loses at least one score unit from $s(G)$ by Lagrange's theorem. In descending order from $d_X$ to zero ask for the table at this score together with a comparison $f$ least in $fJ$. Require canonical encodings with fixed padding and force every gate value by equivalences, so the satisfying assignments are exactly the records. Stop at the first yes. If a comparison exists, the first occupied score is $s(G)$ and the unique record consists of $G$ and the least of all comparison maps. Otherwise all queries are empty. This proves smartness and the query bound for either decision.

After a positive reply ask for the bits of $[G:H]$ from that unique record at the known score. Each bit test requires the complete record and that the specified bit equal one, so is smart. The index uses at most $d_X+1$ bits. Multiplication by the computed $|H|$ gives the exact comparison count. On nonisomorphic inputs use zero. For the order alone take $Y=X$.

## 3. Globally unambiguous alternation

The qualitative placement of GI in unambiguous alternating polynomial time is classical, see [Crasmaru, Glaßer, Regan and Sengupta, Corollary 3](https://cse.buffalo.edu/~regan/papers/pdf/CGRS04.pdf#page=9). We apply the [increasing-score game](../IsomorphismWitnessBounds/Games.md) to the bounded range just proved. A globally unambiguous game requires a unique winning move whenever the player to move can win, even in positions resulting from previous incorrect choices.

Allow either a group table alone or a table with the least comparison in one coset as before. Omission is always permitted. Add one to $s(J)$ when a comparison is supplied. All scores are now between zero and $d_X+1$. When isomorphic there is exactly one maximum, namely the full table and the least comparison. On negatives the full table with omission is the unique maximum.

The first existential player submits a record meeting the desired predicate. Subsequently players alternate, each required to submit any valid record of strictly higher score, without the predicate restriction. Invalid moves lose and play ends immediately upon attaining the numerical upper bound. At any continuation below the actual maximum a player can win by moving to that maximum. Every smaller valid move loses because the opponent can then play that maximum. At the maximum no improving move wins. Thus all positions, including those after unsuccessful proposed records, meet global uniqueness. For blocks of binary choices, the unique winning whole record also gives at most one winning continuation bit at every prefix. The first player wins exactly when the maximum satisfies the predicate. At most $d_X+2$ blocks are used, as claimed.

## Scope

These are polynomial-time procedures with a bounded number of guessed bits, queries or alternating blocks. A quasipolynomial deterministic running time bound alone would not imply these resource bounds inside polynomial time. The choices of the sparse graph and the successive balls are used to obtain a short list of pins with deterministic extension for each prescribed image list. The construction gives no polynomial bound on the number of distinct extendible lists for arbitrary graphs.
