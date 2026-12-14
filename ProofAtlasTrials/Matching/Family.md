# Simultaneous cancellations for prescribed labellings

The single-count counterexample in [Proof.md](Proof.md) can be repaired by a particular relabelling. This companion result concerns **multiple exact counts**, or one binary-encoded integer weight. In these variants any short preassigned list of labellings can fail simultaneously. We also quantify the obstruction to transferring this construction to a single red count.

## Statement

Fix $r\ge1$ and $n\ge100(r-1)+13$. On two shores with $n$ vertices each, prescribe $r$ arbitrary pairs of bijections from the shores to $\{0,\ldots,n-1\}$. The list is fixed before the graph and coloring. There exists one bipartite brace with neutral edges and $r$ distinguished colors, admitting perfect matchings using exactly three edges of each distinguished color. For **every** prescribed labelling $(a,b)$, the matrix with entries

$$
(\lambda+a(u))^{b(v)} z_{c(uv)}
$$

on edges and zero elsewhere, with $z_0=1$ for neutral edges, has determinant with identically zero coefficient at $z_1^3\cdots z_r^3$. The same simultaneous failure holds for a single integer weight variable with edge weights $0,1,4,\ldots,4^{r-1}$ and target $4^r-1$.

## Packing the switches

For each labelling reserve ten fresh rows and ten fresh columns. The row labels must be the following ordered pairs with a common shift added.

$$
(7,9),\ (4,12),\ (3,5),\ (0,8),\ (1,11).
$$

The column labels must be five consecutive pairs beginning at a common starting label, in order. At step $j$ there are $n-12$ possible row shifts. Each of the $10(j-1)$ used vertices forbids at most ten shifts, and $n-12>100(j-1)$. The same argument works for the $n-9$ column starts. This uses only the current labelling. Pair the rows and columns as the five switches of [Proof.md](Proof.md), with color $j$ in place of red. A common row shift translates $\lambda$. A common column shift multiplies each term by the same nonzero polynomial.

There remain $n-10r\ge3$ vertices on each shore. Partition these into corresponding blocks of size two, using one block of size three if needed. Make each remaining block complete and neutral. Arrange the $m$ blocks, including all switches, in a cycle. Add every edge from rows of a block to columns in each of the next $L=\lfloor(m-1)/3\rfloor$ blocks, all in color $r$.

The neighborhood of a nonempty set of rows fills the column blocks it meets by index and each of their next $L$ successors. This either fills the shore or adds at least $L$ blocks of size at least two. The same holds with predecessors for columns. Hence the connected graph has the brace expansion inequality used in [Proof.md](Proof.md).

Any matching covering both shores and crossing blocks yields a balanced directed multigraph of transitions containing a simple cycle. Its positive steps are at most $L$ and sum to a multiple of $m$, so it has at least four edges. This exceeds the quota for color $r$. Thus feasible matchings are internal. Each group of five switches independently offers eight choices for its exact count, and the neutral blocks offer all internal permutations.

At labelling $j$, fix every assignment except the five switches prepared for $j$. Their signed contributions sum to zero by the identity $q e_1-e_3=0$ of [Proof.md](Proof.md). Reordering the shores contributes only a fixed overall sign. This proves simultaneous vanishing.

## Optimal scalar weights for this encoding

Give color $j$ weight $4^{j-1}$ and neutral edges weight zero. Four crossing edges already cost at least $4^r$. Without crossings the color counts $d_j$ range independently over $0,\ldots,6$. The equation

$$
\sum_{j=1}^r(d_j-3)4^{j-1}=0
$$

forces every $d_j=3$. At the largest differing index $j$ the magnitude is at least $4^{j-1}$ while all smaller terms together contribute at most $4^{j-1}-1$. Thus the coefficient at weight $4^r-1$ sums exactly the same signed terms.

In fact any nonnegative integral weights $w_j$ constant within each color and isolating $(3,\ldots,3)$ among these internal count vectors require

$$
3\sum_j w_j\ge 4^r-1 .
$$

The $4^r$ weighted sums on $\{0,1,2,3\}^r$ must all differ. A collision yields a nonzero difference in $[-3,3]^r$ that can be added to the central vector without changing its weight. The distinct sums lie between zero and $3\sum_j w_j$, proving the bound. This optimality concerns precisely the stated additive encoding.

## Why merging colors fails

Take two groups of five switches without crossing edges. If both colors count as red, at total six the two groups can trade red edges. For any labelling each assignment has leading coefficient one in its unsigned weight. Relative to the diagonal assignment, the leading signed coefficient at the total count is

$$
[z^6] (1-z)^8(1-z^2)^2=28-140+28=-84.
$$

Thus the combined polynomial is nonzero. A lower bound for a prescribed family of labellings in the original red/blue problem would need another argument. The theorem also leaves open labellings chosen adaptively from the input.

Run `python FamilyCheck.py` for finite checks of the packing, local cancellations, and scalar encoding using the Python standard library.

For instance, taking $r=\lfloor\log_4 n\rfloor$ for large $n$ permits simultaneous failure for that many prescribed labellings with every weight and the target at most $n$. Replacing a weight by a path with red edges changes the determinant factors, so this observation alone does not transfer the cancellation to the one-count problem.
