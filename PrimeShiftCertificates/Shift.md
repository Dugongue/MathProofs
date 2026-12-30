# One translation with every point stabilizer known

## Theorem 1

Fix a rational $0<\epsilon<1$. An instance consists of a simple graph $X$ on $N$ vertices, a prime $p>N^{1-\epsilon}$ with $p^2>N$, a surjection $c:V(X)\to\mathbb F_p$ with equal fibers, and generators of a subgroup $K$. Write $G=\operatorname{Aut}X$. The promises are as follows.

* Every automorphism adds a constant to $c$. Write $\theta:G\to(\mathbb F_p,+)$ for this homomorphism. The supplied group is exactly $K=\ker\theta$.
* $|K|=u^2$ with $p\nmid u$. The integer $u$ can also be supplied.
* $X$ has no proper nontrivial module, has diameter two, has vertex connectivity at least $N/2-1$ and has an odd number of spanning trees.

Call the negative side **exclusion**. It means there is no automorphism adding one to $c$.

1. Existence of a shift by one is in Promise-UP.
2. Exclusion is in Promise-UP if and only if GI belongs to $\mathsf{UP}\cap\mathsf{coUP}$. Exclusion is in Promise-NP if and only if GI belongs to $\mathsf{coNP}$.
3. The same equivalences for exclusion hold if the generators and $u$ are omitted. In this version the reduction from graph nonisomorphism is many-one.

Indeed the image of $\theta$ is zero or all of $\mathbb F_p$. The orders are $u^2$ and $pu^2$. In the latter case Cauchy's theorem gives an element of order $p$ outside $K$, and a power adds one. **Every** element outside $K$ is fixed-point-free, and all order-$p$ elements have exactly $N/p$ cycles. The extension splits whenever the image is nonzero. Conversely, the existence of a splitting conditional on surjectivity does not certify surjectivity.

Every nonempty tuple stabilizer is already determined. For any vertex $v$ we have $G_v=K_v$, and further pins just take stabilizers in this known group. Even the setwise stabilizer of a set of cardinality prime to $p$ lies in $K$, since invariance under a nonzero translation would require equal counts in all fibers. The latter assertion is a group identity, with no algorithmic claim about set stabilizers.

All shifts by one form a single coset $gK$. A unique positive witness is its lexicographically least member. At position $i$ check that $g(i)$ is the least image under $g$ of a point in the orbit of $i$ under $K_{1,\ldots,i-1}$. These checks are polynomial by [Furst, Hopcroft and Luks](https://hdl.handle.net/1813/6282). Do not require the least member itself to have order $p$.

## Construction

Take graphs $A,B$ of common order $m\ge4$ without isolates. Set $a=|\operatorname{Aut}A|$ and $b=|\operatorname{Aut}B|$. Ordinary inputs of equal size at least two can first be made connected by adding a universal root with a private path longer than the original order. The root has unique maximum degree and, after removing it, the path is the unique largest component. This preserves orders of groups and isomorphism. Trivial comparisons can be replaced by fixed pairs. To encode colors one can attach three paths of distinct lengths $1,2,3+i$ at an old vertex of positive color $i$. The old vertices then have degree at least three. A linear-size alternative for the families used below appears in [the lower bound](Projection.md).

For $D=A,B$ make $Y(D)$ by attaching one private leaf to every vertex of $D$. Take the complete join $Z(D)$ of $Y(D)$ and a tree $J$ with three arms of lengths $1,2,2m-3$. Use its center as a port. This is the odd-tree-count construction in [the earlier comparison](../SquareAutomorphismOrders/Prime.md). Here are the properties needed.

* $Z(D)$ has $4m+1$ vertices. Its complement has two connected parts of unequal size. In the complement of $Y$ the private leaves form a clique meeting every old vertex by an edge. A tree with disconnected complement must be a star, since a complete join with two vertices on either side contains a four-cycle. Thus the rigid $J$ is identified and fixed. Removing the leaves of $Y$ recovers $D$. All isomorphisms extend uniquely.
* Over $\mathbb F_2$, $I+L_Y$ has block rows $(L_D,I)$ and $(I,0)$, so is invertible and fixes the constant vector. Here $L$ denotes a Laplacian. The kernel equations for $L_Z$ are $(I+L_Y)x=(\sum y)\mathbf1$ and $L_Jy=(\sum x)\mathbf1$. Hence $x$ is constant of even length and $y$ is constant by the matrix-tree theorem on $J$. Its odd length forces both constants equal. Thus $Z$ has an odd number of spanning trees.

Use a cycle of length $3p$ with consecutive vertices $a_i,b_i,d_i$ at each $i\in\mathbb F_p$. Take $D_0=B$ and $D_i=A$ elsewhere. Attach by separate bridges one copy of $Z(D_i)$ at $a_i$ and another at $b_i$, each through its port. Add one leaf at $a_i$. Call this graph $H$. The size per position is $8m+6$, even. Choose $p>16m+12$. The central cycle is the only cycle of its length since all off-cycle attachments are smaller and reached by bridges. The three kinds of cycle vertex have degrees four, three and two. A reflection cannot preserve them, so only translations remain. At each position the two attachments are distinguished. Every translation extends if $A\cong B$, and only zero extends otherwise.

The group fixing all positions is the direct product of the groups of the $2p$ copies. Thus
$$
 |K|=(a^{p-1} b)^2,\qquad |G|=|K|\,p^{[A\cong B]} .
$$
The square root divides a power of $m!$ and is prime to $p$. The tree count of $H$ is odd by multiplication across bridges, since the central cycle contributes $3p$.

Finally set $X$ equal to the complement of $H$ with a private leaf attached to each vertex **before** taking the complement. Set $c$ equal to position throughout each attachment, including all new leaves. The old vertices in the uncomplemented graph are exactly those of degree at least two, so the group is unchanged. We have $N=(16m+12)p$.

For completeness, a module is a set that each outside vertex sees either completely or not at all. Before complementation, two parents in a module force their leaves inside, and two leaves force their parents inside. A parent and a different parent's leaf force the first parent's own leaf inside. A parent with its leaf forces every neighboring parent inside. Connectivity of $H$ now excludes every proper nonsingleton module. Complementation preserves modules. In $X$ the new leaves form a clique, each old vertex missing just its own leaf there. This gives diameter two and the claimed connectivity. For parity put $h=|H|$ and $s=\sum x+\sum y$ for the two halves of a binary Laplacian kernel vector of $X$. Since $2h$ is even, complementation adds the all-ones matrix. Thus
$$
 (L_H+I)x+y=s\mathbf1,\qquad x+y=s\mathbf1.
$$
The second equation yields $s=hs=0$ since $h$ is even. Hence $x=y$ is constant. The matrix-tree theorem gives the required parity.

Choose $p$ of order $m^\alpha$ with $\alpha=\max(1,(1-\epsilon)/\epsilon)$ and a sufficiently large constant factor. Bertrand's postulate permits this with $p^\epsilon>(16m+12)^{1-\epsilon}$. Trial division is polynomial here for fixed $\epsilon$. The construction is uniform. It refines the prime-comparison method of [Dutta and Kurur](https://arxiv.org/abs/0904.3941).

## Why supplying the kernel preserves the equivalence

When no generators are requested the construction is already a reduction. For the supplied version one must actually obtain the generators, so use the [two-pin reduction](../GraphIsomorphismAndOrderBits/Certificates.md). We give the argument to specify the quantifiers.

To compute the automorphism group of one input, build the groups $G_i$ fixing its first $i$ vertices, starting with $G_n=1$. Given $G_i$, test whether $i$ can map to each $y>i$ while fixing the earlier vertices. Try each $z>i$ as the preimage of $i$. Distinguish $(i,z)$ and $(y,i)$ respectively on the two copies with ordered colors, keeping the earlier pins. Both graphs now have known full groups $(G_i)_z$ and $(G_i)_y$. This allows the construction above with explicit kernel generators by replication. Find any needed isomorphism by extra matched pins in deterministic order. These preserve knowledge of the groups by point stabilization. One map per possible image together with $G_i$ generates $G_{i-1}$. Finally compare the two original graphs with their known groups.

In a nondeterministic simulation certify positive queries by the least coset member and negative queries by the hypothesized exclusion verifier. Every query after a correct prefix satisfies the promises. A first incorrect answer cannot certify, and the correct transcript has exactly one encoding with fixed order and padding. Dropping uniqueness gives the NP version. Conversely with GI in UP and coUP, compare two copies of $X$ colored respectively by $c$ and $c-1$. A color-preserving isomorphism is exactly a shift by one. The coNP converse uses the same pair. For the version without generators, GI in coUP alone supplies both signs by certifying the least isomorphism with negative certificates for every earlier possible next image at every prefix.

The known point stabilizers in this reduction therefore leave a genuine transport question. No step infers the absence of a translation from data at a single pinned graph.
