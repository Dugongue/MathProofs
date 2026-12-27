# Linear diameter of direct powers

Lengths use generators and inverses. Write $\Delta(G)$ for the maximum diameter over generating sets.

**Theorem 1.** Fix a finite list of nonabelian finite simple groups. Any product of $m$ groups from the list has worst diameter $\Theta(m)$. The upper bound holds for subdirect products too. Constants depend on the list.

For bounds tracking factor sizes see [Donà](https://arxiv.org/abs/1902.06932) and [Eberhard, Maini, Sabatini and Tracey](https://arxiv.org/abs/2604.15303). Here we interpolate many coordinates simultaneously.

### Selecting a pattern

Let $S$ generate the product. Choose a coordinate of maximal order with group $T$, and a list $B$ of at most $\log_2 |T|$ generators projecting onto a generating list there. Each new choice at least doubles the subgroup until it is full. Identify isomorphic factors with a common model. A pattern is the tuple of values of the chosen letters in a factor, together with its group.

For any generating pattern in $T$, any prescribed $a\in T$ is the value of a word trivial on every pattern outside its automorphism orbit. Indeed let $\phi:F\to T$ evaluate free words at the chosen pattern and $\psi$ at a competing pattern. If $\phi(\ker\psi)=1$, then $\psi(F)$ surjects onto $T$, forcing an isomorphism by maximality of the order. Thus outside the orbit $\phi(\ker\psi)=T$ by simplicity. Intersect these kernels. The image remains $T$ because $[K,L]\subseteq K\cap L$ for normal subgroups and $T$ is perfect. Only finitely many patterns occur even across all products, so the lengths are uniformly bounded. This applies also to $B$ with one extra letter.

Let $E$ be the coordinates in the chosen orbit. Normalize each by the unique isomorphism taking its generating tuple to the chosen one. We now have constant words on $E$ supported there. For each $s\in S$ and $u\in T$ we also have a word taking any prescribed constant value on $\{i\in E:s_i=u\}$ and trivial elsewhere, by applying the argument to $(B,s)$. These subsets separate points of $E$, since agreement on every generator would force the two-coordinate image into a diagonal.

### Interpolating all coordinates in one walk

There are an involution $t$ and an element $c$ of odd prime order $p$ in $T$ with $tct^{-1}=c^{-1}$. Indeed the odd order theorem gives an involution. By the Baer–Suzuki theorem some conjugate $t'$ generates with it a group that is not a 2-group, as $O_2(T)=1$. This group is dihedral, so a power of $tt'$ works.

For each separating subset $U$ take the word equal to $t$ there and trivial elsewhere. Its action on $\langle c\rangle^E$ multiplies exponent vectors over $\mathbb F_p$ by a sign vector $\sigma_U$ negative exactly on $U$. Starting at the all-ones vector, build a tree by adjoining any single sign multiple of a previous vertex outside the current span. At termination the span is invariant under all sign operators and hence under both projections $(1\pm\sigma_U)/2$. Products of these projections isolate each point. Thus the vertices form a basis of size $|E|$.

Traverse the tree from the root and back, reading the corresponding word down each edge and its inverse on return. At the first visit to a vertex insert a constant power of $c$ on $E$. The edge words telescope to the identity when insertions are removed. Each insertion contributes its conjugate by the preceding edge product, hence exactly the chosen scalar times the vertex in exponent coordinates. These contributions commute. We obtain every rotation tuple at cost $O(|E|)$.

The conjugates of $\langle c\rangle$ generate $T$. There is a fixed ordered sequence of such subgroups whose product is $T$, by concatenating one expression for each element and allowing identity entries. Conjugating the rotation tuples by the constant words gives every tuple on $E$ in linear cost.

Remove $E$ and repeat on the remaining projection. Later words can affect earlier blocks, so apply the corrections in reverse order. Total length is $O(m)$. Conversely, generators supported on single factors require at least $m$ letters to move every coordinate.

For a subdirect product keep one coordinate for each distinct kernel of the projections. Equal kernels give copies related by a fixed isomorphism. The retained projection is full, since the intersection of all other kernels still maps onto any one factor by the same perfectness argument.

### An explicit constant for varying factors

Suppose there are $h$ isomorphism types, all orders at most $Q$, and the maximum single-coordinate diameter for the given generating set is $D$. Then the diameter is at most
$$
20h^2 Q^{10} Dm .
$$
Indeed use the two-generation theorem for finite nonabelian simple groups to choose two **words** of length at most $D$ as the list $B$ at the chosen coordinate. The extra letter in the tests still ranges over the original generators. There are at most $hQ^3$ competing patterns. For each competitor the two-pattern image has order at most $Q^2$, and its projection kernel supplies any prescribed value at the chosen pattern. The corresponding word costs at most $Q^2D$ by connectedness. Merge these words using a balanced commutator tree, prescribing child values downwards by the Ore theorem of Liebeck, O'Brien, Shalev and Tiep that every element of a nonabelian finite simple group is a commutator. Every competitor is killed at the root. With $b$ leaves each appears at most $2b$ times. If there is no competitor use a direct word in the pair. Thus each required pattern word costs at most $H=4h^2Q^8D$.

The rotation walk costs at most $3|E|H$ since an arbitrary constant power takes one pattern word. Products of at most $Q-1$ conjugates of powers of $c$ suffice by connectedness. In each of these slots run through all at most $Q$ conjugators, inserting the appropriate rotation tuple with zero exponents at coordinates using other conjugators. This costs at most $5Q^2|E|H$ per block, giving the stated estimate. Its dependence on $Q$ is crude.

### Nilpotent kernels

**Theorem 2.** Let $K$ be a fixed finite perfect group with a nilpotent normal subgroup $N$ and $K/N\simeq T$ for a nonabelian simple $T$. Then $\Delta(K^m)=\Theta_K(m)$.

First, a fixed perfect central extension inherits linear diameter of powers from the base. Every tuple is a bounded product of commutators by perfectness in the fixed group, padding coordinates with identities. Each commutator is unchanged by arbitrary central changes to the lifts of its two arguments.

Put $V=N/[N,N]$. We need bounded length words in $N^m$ projecting onto $N$ at each specified coordinate, with no prescription at other coordinates. Choose at most $\log_2|K|$ letters generating $K$ at that coordinate. Let $P$ be their image subgroup in $T^m$ and let $J\triangleleft K$ be the image at the specified coordinate of the kernel of this map from free words. Then $J\le N$ and $P$ surjects onto $K/J$.

In fact $P=A\times H$ where $A$ is a product of copies of $T$ on distinct generating patterns up to automorphism and $H$ is the projection on nongenerating patterns. The generating projection is full after deleting duplicates by Theorem 1's kernel argument. Filtering $H$ by successive coordinate kernels shows that its composition factors all have order less than $|T|$. The image in $A$ of the kernel of projection onto $H$ must be all of $A$, since otherwise a nontrivial quotient of $A$ would be a quotient of $H$. This proves the splitting.

The image of $H$ in $T$ under $P\to K/J\to T$ is normal and trivial by its composition factors. Hence the image of $A$ covers $T$, and the quotient of $K/J$ by that image is both nilpotent and perfect, thus trivial. A quotient of $A$ has no nontrivial nilpotent normal subgroup, so $N/J=1$. This proves the assertion about words, including a uniform length bound because the map into $K\times P$ has bounded image order after duplicate patterns are removed. Call these words seeds.

We now spell $[K,V]^m$ modulo $[N,N]^m$ in linear length. Conjugation on $V$ factors through $T$. Work on each primary part $M$ of $V$ for a prime $p$, projecting the seeds to it by a bounded integer power.

Use the blocks of Theorem 1 on the simple quotient. In the remaining projection take a block $E$ and fix $t\in T$ of prime order $q\ne p$ in its normalized coordinates. Such a prime exists since $T$ is not a $p$-group. Let $a_U$ act by $t$ on a test subset $U$ and trivially elsewhere, using bounded words as before. Include $E$ itself as a test. These operators commute on the remaining module, even if the normalizing automorphisms differ. Start with all vectors $(a_E-1)v$ for projected seeds $v$, realized by bounded commutators. They vanish outside $E$ in the remaining projection.

Build a forest by retaining a starting vector whenever it enlarges the subgroup so far, then adjoining a single test translate of an existing vertex whenever it enlarges the subgroup. There are at most $|E|\log_2|M|$ vertices. At termination the subgroup contains every tuple in
$$
\prod_{i\in E}(t_i-1)M,
$$
where $t_i$ denotes the local version of $t$. Indeed on this product the operator $q^{-1}\sum_{j=0}^{q-1}a_U^j$ is zero on $U$ and identity outside, by telescoping, with the inverse taken modulo the exponent of $M$. These operators and their complements isolate points, and the starting vectors project onto each indicated image.

Every combination costs $O_K(|E|)$ by walking each tree as before, inserting powers of the root word. The order of edge actions along a path is immaterial precisely because all these operators commute on the remaining module. The walk always returns to the identity in the full simple quotient. Its output on deleted coordinates can be arbitrary in the module. Vary $t$ over the conjugacy class of one such element. At each coordinate these conjugates generate $T$ by simplicity, and the images of their differences from identity sum to $[T,M]$ by $ab-1=(a-1)b+(b-1)$. Moreover every inserted commutator lies in $[T,M]^m$ on all coordinates, so spillover stays correctable. Reverse block order gives the desired linear length.

Now $K/[N,N]$ modulo $[K,V]$ is a perfect central extension of $T$. The central observation and the preceding correction therefore give linear diameter modulo $[N,N]^m$. For each subsequent layer $\gamma_j(N)/\gamma_{j+1}(N)$ of the lower central series, simple commutators of weight $j$ generate and depend only on inputs modulo $[N,N]$, by the usual lower central commutator identities. A bounded number suffices in the fixed finite layer, padding coordinates as before. Lift their inputs in linear length by the result modulo $[N,N]^m$. Correcting the finitely many layers proves the upper bound. Single-coordinate generators again give the lower bound.

**Example.** For a fixed finite commutative local ring $R$ and $d\ge3$, take $K=\mathrm{SL}_d(R)$. Elementary row reduction over a local ring gives generation by elementary matrices, each a commutator by using a third index. The kernel to the projective residue group is nilpotent, since the first congruence subgroup has a central filtration by ideal powers and the quotient acts trivially on each layer by scalar conjugation. Thus the worst diameter of $m$ copies is linear even for generating sets coupling all copies.
