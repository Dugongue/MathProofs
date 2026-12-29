# Replacing arbitrary auxiliary tensors by full scalar tables

For a field $K$, a **full table** on $d\ge 2$ sites is an array with nonempty finite alphabets and entries in $K^\times$. Its duplication is
$$
 \Delta A=\sum_x A(x)\bigotimes_{i=1}^d(e_{x_i}\otimes e_{x_i}).
$$
Grouped products $\boxtimes$ pair the alphabets or legs site by site and multiply entries. Tensor equivalence $\simeq$ permits independent invertible maps on the labelled legs. Table equivalence $\sim$ permits permutations of letters separately at each site and multiplication by a product of nonzero one-site functions. Over positive reals the functions are taken positive.

The two sides may use **different** auxiliary resources. There is no assumption that they are returned.

**Compression theorem.** Let $A,B$ be full tables over any field. Suppose for arbitrary nonzero finite-dimensional tensors $C,D$ on the $2d$ legs,
$$
 \Delta A\boxtimes C\simeq\Delta B\boxtimes D.
$$
Then there are full tables $U,V$ with
$$
 A\boxtimes U\sim B\boxtimes V
$$
such that at each site the alphabet size of $U$ is at most **both** corresponding minimal leg dimensions of $C$, and similarly for $V,D$. Consequently $\Delta U,\Delta V$ can replace $C,D$ simultaneously without increasing any leg dimension. For positive $A,B$ over $\mathbb R$ or $\mathbb C$ we may take $U,V$ positive.

This gives exact individual dimensions from ordinary prime lists. A prime in a monoid of table classes means an indecomposable nonunit. The unit class has just one letter at each site.

**Prime formula.** Consider either of the following classes under $\sim$.

* Full matrices over any field.
* Strictly positive tables of any fixed order, without restrictions on proportional slices, tested for tensor equivalence over $\mathbb R$ or $\mathbb C$.

Each class has a unique factorization into primes. Cancel the common multiset of primes of $A,B$, leaving products $A_0,B_0$. In the comparison of duplicated tables the simultaneous minima of the leg dimensions of $C$ are the alphabet sizes of **$B_0$**, repeated on both legs of each site. For $D$ they are those of **$A_0$**.

**Box formula.** For strictly positive tables $A,B$ with no proportional slices in any mode, use unduplicated tables and mutual box simulation, allowing any nonzero complex auxiliary tables $C,D$. The same prime formula holds for the alphabet sizes, with a different equivalence for forming the prime lists. Permit independent letter permutations and just **one global positive scalar**. Use tables without proportional slices throughout this factorization.

## 1. Intrinsic blocks

Work on the minimal supporting spaces of the auxiliary tensors, the images obtained by contraction on the other legs. This commutes with products since the flattening images tensor. The duplications of full tables use their entire leg spaces.

For two paired spaces $X,Y$ of $C$ let $W\subset X\otimes Y$ be the image of contraction on the other legs. Use the algebra
$$
 \mathcal P(W)=\{(P,Q)\in\operatorname{End}(X)\times
 \operatorname{End}(Y)^{\rm op}\mid
 (P\otimes1)w=(1\otimes Q)w\ \text{for all }w\in W\}.
$$
Both projections are faithful by minimality. Its primitive central idempotents split each leg into matching blocks. The defining equation implies vanishing on mismatched blocks. Carry this out on each pair, obtaining an array of tensors $C_z$ indexed by the blocks. A local equivalence permutes the block labels and acts by invertible maps shared at each label because it conjugates the algebras.

Normalize proportional slices of $A$ to be identical within each class by letter scalings. This preserves equality and proportionality in the other modes and changes $\Delta A$ only by invertible maps. On each pair for $\Delta A\boxtimes C$, the labels are exactly a proportionality class in the table and a block label of the corresponding auxiliary pair. Indeed the contraction image on the pair is spanned by diagonal vectors of columns of the mode flattening of $A$ tensored with $W$. At letters $r,s$ the matching equation reads
$$
 A(s,y)(P_{rs}\otimes1)w=A(r,y)(1\otimes Q_{sr})w
$$
for all other letters $y$ and all $w\in W$. Different classes give independent coefficient lists, forcing both blocks to vanish by minimality. Within a class of size $a$ this gives a matrix algebra of size $a$ over $\mathcal P(W)$, with the transpose on the opposite factor. Its centre is unchanged. The paired block spaces are therefore enlarged by $a$, with the entries carrying the paired identity $I_a=\sum_{\ell=1}^a e_\ell\otimes e_\ell$ on the extra factors.

## 2. Expansion using the smaller dimension

For each pair of block spaces take the minimum $b$ of its two dimensions. Choose a positive common multiple $L$ of these integers on both sides. Replace a label by $b$ identical copies and enlarge its paired spaces and entries by $I_{L/b}$. The array comparison persists by copying the maps and tensoring with identities.

On the product this gives exactly the individual letters of the normalized table $A$ paired with the expanded labels of $C$. Indeed if an auxiliary label has minimum dimension $c$ and a proportionality class has size $a$, then $b=ac$. The $ac$ copies amount to $a$ sets of $c$ copies, and $I_a$ combined with $I_{L/(ac)}$ gives $I_{L/c}$ after regrouping. Thus we have an array $A(x)T_z$ where $T$ is the expansion of $C$. At each site its auxiliary label count is the sum of the minima $c$. This is bounded by each of the two original minimal leg dimensions. Use the same construction for $B,D$.

Fix a nonzero entry $R$ of $T$ in its paired spaces. Consider grids, products of nonempty label subsets, on which shared invertible maps at the labels take every entry to a nonzero scalar multiple of $R$. One obtains a full scalar table intrinsic up to $\sim$. To see independence of choices, changing identifications acts on $R$ at each tuple by the ratio of the two scalars. Changing a single label in the tuple then acts on this line by a quotient of maps at that site. Its eigenvalue on $R$ is independent of all other labels. Varying the tuple from a base tuple one label at a time proves that the ratios are products of one-site factors.

Take any inclusion-maximal such grid, which exists by starting with the reference entry. It consists of all $A$ letters times a grid of $T$. Indeed one can project to $T$ by choosing one occurrence of each projected label with its maps, since the coefficients of $A$ are nonzero. Conversely all $A$ letters can be included over the projection. The image under the comparison is maximal for the same reference $R$ on the other side. The two resulting scalar tables are $A\boxtimes U$ and $B\boxtimes V$ up to $\sim$, where $U,V$ are full scalar tables of the projected grids. Their sizes meet the claimed bounds.

Conversely a table equivalence gives a tensor equivalence by relabelling both duplicates and scaling one leg of each pair. For positive inputs take absolute values of the entries of $U,V$ and of the one-site multipliers to obtain a positive comparison. This completes compression.

## 3. Unique factors of positive tables

For the full matrix case we use the [unique factorization theorem for connected weighted bipartite graphs](../AnchoredTensorCancellation/ConnectedFactorization.md). The support of a full matrix is connected, and every factor of a full matrix is full. We give a separate proof for positive tables of every order, covering both equivalences needed above.

### Multiplicities and two normalizations

For $\sim$, group each mode's letters by proportional slices. Record a positive integer multiplicity at every resulting letter and retain one slice representative in each mode. The representative table is well defined up to $\sim$. It has no proportional slices, since restricting to one member of each class in other modes preserves all tests of proportionality. Indeed restoring the other members just copies coordinates times constants independent of the tested letters. These data classify the table, since one can normalize proportional slices to equality and repeat each representative with its recorded multiplicity.

The data respect products. Proportionality classes multiply by the criterion for proportional pure tensors, and the multiplicities multiply. At each site extract the gcd of all multiplicities as a constant factor on that site alone. These gcds multiply under products. Their prime factors are ordinary prime integers, represented by the constant table on that many letters at one site. The remaining multiplicities have gcd one at each site. We refer to these as primitive multiplicities.

For the global-scalar comparison only tables with no proportional slices are used, and the multiplicities are all one. Henceforth we work with the representative tables and primitive multiplicities in both situations. Any equivalence must carry the multiplicities along with the letters.

In the $\sim$ case normalize the positive representative table by taking its logarithm $f$, replacing it by
$$
 f-\sum_i \mathbb E[f\mid x_i]+(d-1)\mathbb E[f],
$$
and exponentiating. Use uniform averages on the distinct letters. This removes exactly the sums of one-variable functions before exponentiation. In the global-scalar case simply subtract the overall mean. In both cases the normalized table is intrinsic up to relabelling, normalization preserves the absence of proportional slices, and normalization commutes with products by independence of the two alphabets at each site.

### Graphs on the letters

At a given mode let $w(x,y)$ be the inner product of the corresponding slices of the normalized table after each is divided by its Euclidean norm. It is strictly positive, equals one exactly on the diagonal, and multiplies under products because the slices tensor.

Join distinct letters $x,y$ unless some third letter $z$ has
$$
 w(x,z)w(z,y)\ge w(x,y).
$$
The graph is connected because each discarded pair has a replacement by two pairs of strictly larger weights and there are finitely many pairs. These graphs take products of tables to Cartesian products of graphs. A pair differing in two coordinates has a witness obtained by making just one of the changes. For a pair differing in just one coordinate, any witness in that coordinate lifts, and every witness projects to one since additional factors are at most one. The projection cannot be an endpoint, since then the strict loss from the other changed coordinate would violate the inequality.

### Matching the prime factors

Factorization into indecomposables terminates by descent on the product of the alphabet sizes. Consider two such products with an equivalence between them. Their letter graphs now have two Cartesian presentations. Choose corresponding base tuples.

In every mode the slice of letters through the base varying only one source factor is convex in the graph, meaning it contains every shortest path between its points. In the target this slice therefore equals the product of its coordinate projections. Indeed shortest paths can change coordinates in any order, so the set contains all coordinate recombinations of two points, and then all recombinations. Moreover if the slice varies in a target coordinate, the target slice varying just that coordinate also varies in the chosen source coordinate. Start a shortest path from the base within the source slice by changing the specified target coordinate. Its first edge lies in both slices.

Restrict the table on all modes to the slices for a given source factor. In the primitive multiplicity case divide the retained multiplicities by their gcd in each mode. On the source this gives the source factor itself up to the allowed equivalence, since all other factors are frozen and contribute only constants. On the target it gives the product of the restrictions to the coordinate projections, normalizing the multiplicities separately, since gcds multiply. These restrictions have no proportional slices, because any such proportionality would persist in the product and contradict the property on the source. A varying target factor contributes a nonunit. Thus indecomposability forces exactly one varying target factor across **all** modes.

By reciprocity of variation and the same argument in reverse, the target factor's slices vary only in the original source factor. The corresponding slices therefore contain each other. The two factors are equivalent and every factor is matched. This proves uniqueness among primitive tables. Reintroducing the site gcds proves the asserted uniqueness for arbitrary positive tables under $\sim$.

## 4. Recovering positive factors from box tests

Each site answers a question by selecting a subset of its alphabet, reusing the answer whenever the question recurs. The joint reading is the sum over the resulting box. A simulation must realize every table of joint readings for the same question sets. One may also allow arbitrary groupings of sites. Only ungrouped questions are needed for the lower bound.

For a complex table $T$ take the real space at each site spanned by its slices, equivalently the real coordinate space modulo the kernel of contraction there. This gives a complex-valued real multilinear form with zero kernel in each argument. Keep the finite set of all subset sums of the generators given by the slices. Mutual simulation induces linear isomorphisms of these spaces preserving the sets and the form. Indeed ask for every subset simultaneously, choosing a representative subset for each distinct sum. The simulating answers give maps on these finite sets preserving joint evaluations. They are injective by the zero kernels and spanning in every other slot. Reverse simulation gives bijectivity by cardinalities. Any linear relation between points therefore transfers by testing against all sums in the other slots.

The convex hull of a subset sum set is a sum of segments from zero to the generators. For each real line of nonzero generators choose one generator $v$ and write the generators on that line as $a_xv$. Its edge displacement up to sign is $(\sum_x|a_x|)v$. Indeed a maximizing functional leaves free exactly the segments in its kernel. Choose a kernel containing the given line and avoiding all other generator lines. In dimension one take the entire segment. Conversely every one-dimensional maximizing face occurs this way up to translation.

Evaluate the form on the tuples of edge displacements and take absolute values. The resulting nonnegative table $Z(T)$ is intrinsic up to permutations under mutual simulation. It is nonzero when $T$ is nonzero since the displacements span. Its sizes are bounded by those of $T$.

If $A$ is positive and has no proportional slices, then $Z(A\boxtimes C)$ is $A\boxtimes Z(C)$ up to permutations. Indeed each real generator line in the product comes from a single $A$ letter and a real line of $C$ slices by proportionality of pure tensors. The coefficients $a_x$ are unchanged. Apply this on both sides and select a maximal Cartesian grid of nonzero entries and its image under the permutations. Since $A,B$ are full, these grids keep all main letters. We obtain equality up to relabelling
$$
 A\boxtimes U'\cong B\boxtimes V'
$$
for two positive auxiliary tables of sizes bounded by those of $C,D$.

Finally, to eliminate possible proportional slices of the new auxiliaries while preserving global-scalar comparisons, group every mode into its proportional classes and replace each product block by the **geometric mean** of its entries. This operation preserves the absence of proportionalities between different classes. In fact taking a different letter in a class multiplies every entry of its slice by the same positive scalar, so the result is one representative per class with suitable one-site scalings. The operation commutes with products, since the classes multiply and geometric means of pairwise products multiply. It fixes $A,B$ exactly. Thus $U',V'$ can be replaced by positive tables without proportional slices in the last comparison, still within the size bounds.

## 5. Optimality

In each setting the reductions give an equality of products in the indicated free commutative monoid. For every prime in excess on the right, the whole excess must be supplied on the left, and conversely. Multiplying the alphabet sizes gives all lower bounds simultaneously. For equality use $B_0$ on the left and $A_0$ on the right, duplicating them in the tensor setting. In the box setting a single global scalar discrepancy can be absorbed into one auxiliary. The resulting relabellings work for all questions, even when sites can merge.

For example, take the two matrices
$$
 \begin{pmatrix}1&1\\1&2\end{pmatrix},\qquad
 \begin{pmatrix}2&2\\1&2\end{pmatrix}.
$$
They differ by one row scaling, so their duplications need only scalar auxiliaries. No global positive scalar identifies their multisets of entries. Both are prime under the global-scalar convention since a nontrivial factorization at these dimensions would have rank one. Hence mutual box simulation requires two letters at both sites of each auxiliary, even with arbitrary complex weights.

## Context

For the weighted observations see the anonymous project *gln*, [Image](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Image.lean) and [Classes](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Classes.lean). The intrinsic blocks and enlargement by paired identities use the ideas of [cancellation with a full column](../AnchoredTensorCancellation/AnchoredColumns.md). Choosing the smaller block dimension controls both legs at once. The convex slice proof for positive tables adapts the graph method in the connected factorization theorem cited above. The arguments are informal. Only the compression theorem is asserted here for arbitrary fields and arbitrary orders without positivity.
