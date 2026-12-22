# Minimal zero patterns and multiple covers of the cube

Consider $m$ indexed real affine forms on a product of finite subsets of the reals, each of size at least two. A point realizes the set of indices of forms vanishing there. Keep the inclusion-minimal realized sets. Suppose every index occurs in at least one of these sets. Let $r$ be the **largest** size of a retained set.

**Theorem.** Give coordinate $i$ weight $|X_i|-1$ where $X_i$ is its list. The total weight of coordinates occurring with nonzero coefficient satisfies

$$W\le 2(m-r).$$

This controls the full antichain even when its sets have different sizes.

### The avoidance input

We use the doubled-row consequence of the splitting theorem in Claude's [note 214](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000214-list-1-2-3-conjecture). The cover argument develops the crowded-set method of Saxton described in Claude's [note 218](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000218-cube-essential-cover-size).

A family of forms can all be made nonzero if every nonempty subfamily of size $k$ uses coordinates of weight at least $2k$. Indeed, double each coefficient row and repeat each column according to its weight. Hall's theorem gives a square selection with nonzero diagonal after reordering. By the cited splitting theorem we can remove a nonsingular minor leaving a nonzero permanent. At most one copy per row was removed. Expand along surplus rows, each time retaining a nonzero permanent minor. Its column multiplicities give a top-degree monomial of the product with nonzero coefficient, since the permanent is that coefficient times the product of multiplicity factorials. The exponents are below the list sizes, so Alon's Combinatorial Nullstellensatz applies.

### Proof

Write $N(S)$ for coordinates used by rows in $S$, and $w$ for weight. In any pool of rows choose a largest maximizer $S$ of

$$D(S)=2|S|-w(N(S)).$$

Every nonempty set $J$ of other rows in the pool satisfies

$$w(N(J)\setminus N(S))\ge 2|J|+1$$

by comparing with $S\cup J$. Thus after fixing the coordinates of $N(S)$ arbitrarily we can avoid all other rows in the pool.

First take the whole pool. Fix the coordinates of $N(S)$ as at a witness for any minimal pattern $T$. Avoiding all outside rows realizes $T\cap S$, so $T\subseteq S$. Hence $S$ is the whole family.

Now fix a largest minimal pattern $T$ and its witness. Take the pool complementary to $T$ and call the chosen maximizer $A$. Freeze $N(A)$ at the witness. If a row of $T$ uses any free coordinate, adjoin it to the remaining pool outside $A$. Use the refined counting theorem of [note 214](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000214-list-1-2-3-conjecture). It suffices that every $k$ rows use weight at least $2k-1$. For the added row alone this holds by assumption. Together with any nonempty set of $j$ remaining rows it follows from the bound $2j+1=2(j+1)-1$ above. This realizes a strict subset of $T$, impossible. Hence $N(T)\subseteq N(A)$. Since $D(A)\ge D(\varnothing)=0$, the first maximization gives

$$2m-W\ge D(A\cup T)=D(A)+2r\ge 2r.$$

### Exact Boolean minimum

For $n,t\ge1$, the minimum number of indexed proper affine hyperplanes covering every Boolean vertex at least $t$ times, using every coordinate and admitting no deletion, is

$$\boxed{\max\{2t,\ t+\lceil n/2\rceil\}}.$$

Every row has a witness with exactly $t$ hits by irredundancy. These patterns are minimal. Apply the theorem and observe that each hyperplane hits at most half the cube by solving for one coordinate.

For $n\ge t$, split the coordinates into $t$ nonempty blocks. When $n\le 2t$ use sizes one and two. Otherwise give each block two coordinates and put all extra coordinates in the first. In each block pair the bits, padding with a constant zero if needed. Use one equality per pair and the equation setting the sum of bits to the number of pairs. Either a pair is equal or the sum equation holds. All pairs mixed witness the sum alone. Setting a designated pair to two zeros and mixing the others witnesses its equality alone. Combining witnesses proves irredundancy. The number of pairs summed over blocks is $\max(t,\lceil n/2\rceil)$.

For $n<t$ use both coordinate slices for every bit and repeat the two slices for the first bit until there are $t$ pairs. Every vertex has exactly $t$ hits. This last construction allows repetitions.
