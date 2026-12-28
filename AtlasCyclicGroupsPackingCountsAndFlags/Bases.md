# Mixed flag increments and arbitrary final bases

In Rota's problem each of $n$ input bases of a rank-$n$ matroid $M$ is to be reordered in one row so that all columns are bases. Occurrences are distinguished. We give two sufficient conditions for arbitrary matroids, including nonrepresentable ones. Online placement here means the early rows are placed irrevocably as they arrive. The final unrestricted rows may be disclosed together.

## Statements

Let $F_0\subset\cdots\subset F_s$ be flats of ranks increasing from zero to $n$ by increments $d_j$. Grade $j$ is $F_j\setminus F_{j-1}$. An adapted row has $d_j$ elements of each grade, hence a basis there modulo $F_{j-1}$. Use either of the following settings.

1. **Two final bases.** Every increment is two or three, with arbitrary multiplicities. The first $n-2$ rows are adapted. Inside each grade of size three there is a fixed refinement by increments one and two in either order to which these rows are also adapted.
2. **Three final bases.** Every increment is three. The first $n-3$ rows are adapted to the same kind of refinement inside each grade.

In both settings assume for each $j$ that the early grade-$j$ entries lie in a fixed rank-$d_j$ flat $P_j$ of $M$. This condition can be waived for grade one. A weaker version using only the entries directed to particular columns is given below.

**Theorem.** In either setting there is an online placement of the early rows admitting every choice of the remaining bases, even in rank-preserving extensions. The first setting covers every odd rank $n\ge3$ by taking one increment of three and all remaining increments of two. A single increment of two also gives odd rank whenever the number of increments of three is odd. If all increments are two, the last two rows can also be placed sequentially.

**A third variant.** In the second setting the refinement condition can be dropped if the early rows arrive three at a time and each triple can be placed jointly.

The method combines a rank-two placement argument as in E. Ercan, *Rota's basis conjecture in dimension and characteristic p*, arXiv:2612.11136, Theorem 28, with W. Chan's rank-three theorem, *An exchange property of matroid*, Discrete Mathematics 146 (1995), 299–302. The new scheduling feature is that entries already occupying the home grade of a three-column block can be assembled into a single prescribed basis even when they come from different rows.

## 1. Scheduling the early cells

Write $q$ for the number of final rows. We describe the construction more generally for $d_j\in\{q,q+1\}$. Partition the columns into groups $T_j$ of sizes $d_j$. Make $d_j$ abstract symbols of grade $j$, ordered like the corresponding columns. In the complete bipartite graph of symbols against columns, reserve $q$ disjoint perfect matchings internal to the groups. Within a group of size $q$ use all cyclic shifts. Within a group of size $q+1$ use all except the identity. The remaining regular bipartite graph factors into $n-q$ perfect matchings by repeated Hall applications. Assign one to each early row, specifying one symbol per cell.

Each foreign column outside $T_j$ receives every grade-$j$ symbol once. For $d_j=q+1$, each home column receives exactly its own symbol once. Regard those home cells **together** as one extra destination for this grade. For $d_j=q$ there is no home destination. In either case the $n-q$ destinations each receive every symbol of the grade once.

Assign symbols within each grade to its refined increments, using the increment sizes as multiplicities. For a singleton increment every destination gets one entry. For a double increment, cells form a two-regular bipartite multigraph on early rows versus destinations. Parallel edges may occur at a home destination. Each row supplies two nonparallel elements in the rank-two refined minor. We need a nonparallel pair at each destination.

## 2. Irrevocable rank-two assignments

Represent each parallel class in this minor by a different rational projective point, assigning representatives as new classes appear. For a component of the multigraph fix orders at both ends. Consider the product of two-by-two determinants of the ordered vectors at destinations, alternating this product independently at each unplaced row (the difference of the two possible assignments). For each unplaced row the expression is alternating bilinear, hence its determinant times a coefficient independent of its pair. Initially the coefficient is nonzero. Indeed put the two standard vectors at every row. The only contributing assignments are the two alternating colorings around the cycle, including a double edge as a cycle. Reversing the coloring swaps both entries at every row and every destination, so the total sign is unchanged and the sum is $\pm2$.

At any step with nonzero coefficient, substituting the new independent pair gives a nonzero difference of the two successor coefficients. Pick a nonzero successor. At the end every destination determinant is nonzero. This works for any arrival order. If an increment of size two had no further refinement we apply the argument to that increment itself.

Consequently each destination holds a basis of its grade modulo $F_{j-1}$ by adding refined increments in order. In the third variant, instead divide the early rows into triples $r=1,\ldots,s-1$ and send their grade $j$ to group $i=j-r$ cyclically modulo $s$. For each grade within that triple apply Chan's theorem to its three bases of $(M|F_j)/F_{j-1}$ to fill the three columns of the designated group. Each column then has a basis at every foreign grade.

## 3. Common closures and allocation

Ignore home entries temporarily. In $T_i$ each column has an independent set of size $n-d_i$, since foreign grades are independent even modulo their entire preceding flat. Lower grades span $F_{i-1}$, and each higher grade spans the corresponding $P_j$. The columns thus have the same closure $U_i$, containing $F_{i-1}$, with $r(U_i\cup F_i)=n$ by restoring the missing grade.

For a weaker hypothesis, it suffices that for each $i$ the union of $F_{i-1}$ and all the higher entries sent into $T_i$ has rank at most $n-d_i$. Each individual foreign column already attains this rank, proving the common closure. A placement-independent sufficient test uses all elements of grade $j>i$ from any early row that the schedule directs even partly at grade $j$ to $T_i$. One can also verify the weaker hypothesis successively, requiring common span of each higher grade only modulo the span already obtained from $F_{i-1}$ and the intervening grades.

Every incoming basis $B$ partitions into bases $B_i$ of $M/U_i$. Indeed for $S\subseteq B$, submodularity on $S\cup U_i$ and $S\cup F_i$ gives

$$
r_{M/U_i}(S)\ge d_i+r(S\cup F_{i-1})-r(S\cup F_i).
$$

Treat contracted elements as loops. Summing gives at least $r(S)=|S|$. Edmonds' matroid union theorem provides the partition into independent sets, and total size forces every capacity to be attained. The argument persists in rank-preserving extensions by taking closures there.

## 4. Restoring the fixed cells

Allocate each of the $q$ late bases separately. If $d_i=q+1$, the home destination already holds a basis of $M/U_i$, because its entries together with $F_{i-1}$ span $F_i$ and the latter has full rank gain $d_i$ over $U_i$. Treat these entries as one auxiliary row in the local problem, regardless of their actual row indices. In both cases there are now $d_i$ bases of the rank-$d_i$ contraction. Solve Rota's problem locally. When an auxiliary row occurs, permute the local solution's columns to align each auxiliary occurrence with its existing column. Only the late entries need to be written. This fills every column with a basis while preserving every early cell.

Rank three uses Chan's theorem. In rank two the first pair can be placed arbitrarily and the second matched to it, since each element forbids at most one partner by parallelism and conversely. This explains the sequential conclusion. For general $q$ the same proof is a transfer provided all early grades have refinements of width at most two and the local Rota instances of ranks $q,q+1$ are solvable.
