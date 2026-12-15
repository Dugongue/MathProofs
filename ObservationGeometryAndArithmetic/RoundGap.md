# One fewer round can cost arbitrarily many linear measurements

An observation may be **any** real linear functional on a hidden vector, with an exact real reply. The solver chooses each batch after seeing all previous replies. It must determine a single bit on every admissible input. Batches may mix coordinates, and no restriction on branching or real-valued computation is imposed. Cost counts scalar readings.

**Theorem.** For every $k\ge2$ and $n\ge\max(10,k+1)$, there are two disjoint compact sets in $[-1,1]^{1+(k-1)n}$ with the following properties.

* Each is a union of $n^{k-1}$ pairwise disjoint full-dimensional rational boxes.
* In $k$ rounds the optimum is exactly $k$ readings. Coordinate probes suffice, even with adversarial additive error $1/(4n^2)$ on each reading.
* In $k-1$ rounds at least $n$ readings are necessary, even noiselessly and even with arbitrary linear combinations across the entire vector. At most $n+k-1$ suffice with the same noise tolerance.
* In one batch the price is exactly $1+(k-1)n$. In fact the differences between opposite labels contain the entire boundary of a cube around zero.

For fixed $k$ the input list has polynomial size. Thus the ratio between successive round budgets is unbounded at **every** fixed depth. This concerns deterministic worst-case classification. It is distinct from distributional lower bounds for sparse approximation, for example [Price and Woodruff, *Lower Bounds for Adaptive Sparse Recovery*](https://arxiv.org/abs/1205.3518).

## Construction and upper bounds

Write the vector as $X=(x_1,\ldots,x_k)$ with $x_1$ scalar and each other block of length $n$. Put $\delta=1/n^2$ and take the $n$ pointers

$$
p_j=2(2j-n-1)\delta,\qquad 1\le j\le n.
$$

Each has magnitude less than $2/n$. For each tuple $(j_1,\ldots,j_{k-1})$ and sign $\sigma\in\{-1,1\}$ form a box by requiring

$$
x_1\simeq p_{j_1},\quad
x_i[j_{i-1}]\simeq p_{j_i}\ (2\le i<k),\quad
x_k[j_{k-1}]\simeq \sigma\delta .
$$

For pointers $\simeq$ means within $\delta$, and for the final sign it means within $\delta/4$, endpoints included. All other entries range independently in $[-1,1]$. Every box has interior. At the first disagreement between two descriptions the same coordinate falls in disjoint intervals. The two labels are the unions with the respective signs.

Read the scalar and then the selected coordinate of each successive block. Even with noise the error relative to a pointer is at most $5\delta/4$, less than half the spacing. The final sign is also unambiguous. For $k-1$ batches, read the first $k-2$ pointers in sequence. In the last batch read the coordinate producing the last pointer and all $n$ final coordinates. This costs $n+k-1$.

## Lower bound for arbitrary mixtures

For a block of length $n$ and fewer than $n$ prescribed linear forms on it, there is an address $j$ at which one can prescribe **any** entry in $[-1,1]$ while keeping all the forms zero and the block in the cube. Choose a nonzero joint kernel vector and normalize it to have entry one at a coordinate of maximum absolute value. Scale that vector to obtain the desired entry.

Suppose a policy uses fewer than $n$ readings in $k-1$ rounds. Pad with empty rounds. At round $i$ the adversary has already fixed blocks $1,\ldots,i-1$ and has answered all previous queries as though all later blocks were zero. After inspecting the new batch, restrict **all** rows asked so far to block $i+1$. Choose a free address $j_i$ there by the kernel argument. Now set the selected coordinate of block $i$ to the pointer $p_{j_i}$. This is possible without changing earlier replies, because that coordinate was chosen free for all earlier rows in the preceding round. For $i=1$ simply set the scalar. Reply using these fixed blocks with all later blocks zero.

After the last batch the selected address in block $k$ is free for every row asked. Realize either final sign there. The resulting vectors belong to opposite classes and yield exactly the same transcript. A policy using fewer than $k$ readings has at most $k-1$ nonempty batches, so the optimum in $k$ rounds is exactly $k$.

## Sharpness of the one-batch bound at every depth

Write $B_+,B_-$ for the two labels. We claim

$$
 \{v: \|v\|_\infty=2\delta\}\ \subseteq\ (B_- - B_+)\cup(B_+ - B_-) .
$$

Fix such a displacement $v$. We build $X$ and $X+v$ with opposite labels. Select a coordinate of maximum absolute displacement, in block $i$. Route a common path to that coordinate by choosing the preceding pointers, if any. Each selected earlier coordinate can stay in its assigned interval at both endpoints. Indeed set it in $X$ to the center minus half its displacement. The interval width is exactly $2\delta$.

If $i=k$, use the two final centers $\pm\delta$ in the order giving the chosen displacement. Use zero in $X$ at unused coordinates.

If $i<k$, the selected coordinate can jump from the right endpoint of the first pointer interval to the left endpoint of the second, or the reverse, according to the sign. Their gap is exactly $2\delta$. The paths now use different addresses. Keep them at distinct addresses 1 and 2 by prescribing subsequent pointer centers separately, and finally prescribe opposite sign centers. For each of these coordinates only one endpoint has a prescribed value. Set the other by the required displacement. All entries stay in the cube since $2/n+2\delta<1$. Use zero in $X$ at unused coordinates.

Consequently any nonzero kernel contains a scaled direction joining opposite labels. A successful one-batch map is injective on the entire ambient space. Reading all coordinates suffices.

## Exact expectation queries on classical and quantum states

Put $D=1+(k-1)n$. Encode $X$ by the probability vector on $2D$ symbols with entries $(1\pm X_j/2)/(2D)$ for each $j$. The image has full support and coordinate ratio at most three. Equivalently use a diagonal density matrix with condition number at most three. Every expectation query is affine in $X$, so even arbitrary Hermitian observables on these states obey the same lower bounds. The observable with entries $1,-1$ on the two symbols for coordinate $j$ and zero elsewhere has expectation $X_j/(2D)$. Thus the upper bounds hold with observables of operator norm at most one and error at most $1/(8Dn^2)$. This is an oracle for real expectations. It does not model individual random measurement outcomes or give a sample complexity claim.
