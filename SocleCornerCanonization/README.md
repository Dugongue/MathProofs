# Canonical quiver tables from separate socle corners

We combine the [corner reduction](../RadicalCornerCanonization/README.md) and [small-image lifting for ungraded local algebras](../LocalAlgebrasWithoutIndex/README.md). The vertices may be permuted. A potentially very large arrow space is charged only through the part seen at **one homogeneous socle corner**. The dimensions of the individual simple matrix factors are unrestricted.

Use an ordered finite field $F$ of order $q$. The input is an associative unital algebra $A$ of explicit length $N$ whose quotient by its radical is split, with a presentation
$$
 A/J\simeq\prod_i M_{m_i}(F).
$$
For split basic algebras, meaning $m_i=1$ for all $i$, no quotient map is required. In general the quotient presentation is auxiliary and need not be respected by isomorphisms.

## 1. Reducing the problem and defining the parameter

Choose matrix-unit lifts and let $e_i$ be the first diagonal unit of each factor. In the corner $C=eAe$ with $e=\sum_i e_i$ retain the integers $m_i$ as vertex colors. Its radical $L=eJe$ has blocks $e_iLe_j$. Equivalence of these corner algebras requires carrying the $e_i$ by a color-preserving permutation. As proved in [the radical corner argument, Section 2](../RadicalCornerCanonization/README.md), this detects unmarked algebra isomorphism. Here is the mechanism. Quotient automorphisms are permutations of equal matrix factors followed by conjugations, and quotient units lift. Two choices of matrix units above identical quotient units are conjugate by a unit congruent to one modulo the radical. If $u_{ia},v_{ia}$ are the first column and first row units of a system and primes denote the other system, the conjugating element is $\sum_{i,a}u'_{ia}v_{ia}$. It reduces to one and intertwines by multiplication. Conversely reconstruct by taking $m_i$ by $m_j$ rectangular copies of $e_iCe_j$ and contracting matrix indices. All these operations take polynomial time in $qN$. In the split basic case the characters recovered by simultaneous eigenspaces on the dual regular module give the quotient map directly, as in Section 5 of the same reference.

Refine the vertex colors canonically, for example by repeatedly adjoining the multiset over vertices $j$ of their colors and the two arrow dimensions
$$
 \dim e_i(L/L^2)e_j,\qquad \dim e_j(L/L^2)e_i.
$$
Retain the old color and sort descriptions at every round until the partition stops splitting. Write $p$ for the largest color class size. Number vertices consecutively within each class temporarily. The order of the classes is fixed by the refinement.

On the tangent space $L/L^2$ take the intrinsic chain
$$
 T_h=\left(\{x\in L:xL^h=0\}+L^2\right)/L^2,\quad h=0,1,\ldots,
$$
where $L^0=C$. These are bimodule subspaces under the vertex idempotents. For each ordered pair of endpoint colors and each jump of the chain take one generator color $c$. Its generators at the individual vertex pair $i,j$ are lifts inside $e_iLe_j$ of a basis of the corresponding successive quotient. Order the colors by endpoint colors and then by decreasing jump index. Thus lower $h$ at the same endpoints occurs later in this order.

Give a word of arrows its multidegree of counts of generator colors, with all vertex idempotents of degree zero. Order degrees by increasing total degree and then by putting the larger entry first at the first difference. The tails of the spaces spanned by words give an intrinsic multiplicative filtration for the vertex-permuting corner problem. Indeed a generator changes into its own color, later colors and terms in $L^2$. Every arrow lift can be kept in its endpoint corner. Products of length $l$ span $L^l/L^{l+1}$, and replacing a letter by a later one or by a longer word increases the order. This proves invariance by applying the same reasoning in both directions. Write $B$ for the associated multigraded algebra, with $B_0=\bigoplus_i F e_i$.

One obtains $B$ and filtered lifts in polynomial time by keeping independent paths in $L^l/L^{l+1}$ in descending multidegree order, using separate endpoint spaces. Extend only retained paths by one arrow to form the next list. A discarded prefix is a combination of prefixes of the same or later degree and an error in the next radical power. Appending an arrow preserves the comparison and pushes the error one power further. This proves that every tail is spanned by its retained paths. Use the sum-degree component for multiplication in $B$. The nilpotency index bounds the number of stages by $1+\dim C$.

Write $B_+$ for the positive-degree ideal. A top is a triple $\lambda=(i,\alpha,j)$ such that $e_i B_\alpha e_j$ contains a nonzero element killed on both sides by $B_+$. Include degree zero when applicable. Take the linear projection $\pi_\lambda$ onto the **whole** corner of this degree, and put
$$
 I_\lambda=\{x: \pi_\lambda(a x b)=0\ \text{for all }a,b\in B\},
 \qquad C_\lambda=B/I_\lambda .
$$
For a generator color $c$ write $W_{\lambda c}=(C_\lambda)_{\mathbf e_c}$ where $\mathbf e_c$ is the unit multidegree. This is a direct sum over individual endpoint pairs. Let $d_{\lambda c}=\dim W_{\lambda c}$, and use
$$
 R=\max\left(1,\max_\lambda\sum_{c: \ d_{\lambda c}>1}d_{\lambda c}^2\right).
$$
These quantities are intrinsic. Although the order on the colors was fixed above, no tie among individual vertices has been broken in defining the filtration or $R$.

**Theorem.** A canonical multiplication table, an isomorphism to it and generators of the full automorphism group of $A$ are obtainable deterministically in
$$
 q^{O(p^4 R)} N^{O(1)} .
$$
The statement concerns ungraded isomorphism and does not require the original radical multiplication to respect any splitting of the filtration.

## 2. Preparing the graded table

Each $I_\lambda$ is a homogeneous two-sided ideal by testing with homogeneous multipliers. Their intersection is zero. Indeed any nonzero ideal meets the two-sided socle by multiplying on the left and right by radical powers of maximal total surviving exponent. Every nonzero socle element is detected by a top projection with both multipliers one. Here the socle is homogeneous and decomposes by endpoints, since left and right multiplication by homogeneous positive-degree elements test each degree separately and the socle is a bimodule.

The quotient $C_\lambda$ is generated by its surviving vertex idempotents and its generator spaces. Every surviving vertex at a positive top occurs as an endpoint of some surviving generator. To see this, nonzero detection of its idempotent requires a product through that vertex with nonzero top projection. Expand the multipliers in paths. At least one such path survives and has positive length, so an incident arrow survives. At a degree-zero top only its named vertex survives.

For a fixed choice of bases of generator spaces compatible with endpoints, encode this quotient by a deterministic multiplication table. Start the basis queue with the surviving idempotents in index order. Right multiply by the ordered generators and retain independent products, extending the queue until closed. Record coordinates of all named idempotents and generators and the degrees. Closure under right multiplication by idempotents is automatic for a basis of paths. This construction depends only on the algebra with the named generator maps. In particular a change on a one-dimensional **whole color** at a top never changes the encoded table, since its scalar is realized by scaling every homogeneous component by the corresponding power.

We describe the normalization with all vertex movements retained. Use ordinary polynomial-time permutation group operations on explicit finite domains. In a succession of orbit normalizations, always carry the pending input by a winner and pass to the full stabilizer of the chosen target. All possible winners differ by this stabilizer. Thus one group element can be required to realize every condition simultaneously.

Start with the product of the vertex class symmetric groups. Normalize the discrete data first. These include which top triples occur, all incidences of surviving vertices at each top, and all dimensions of generator spaces there split by vertex pair. A single entry involves at most four vertex positions, together with fixed degrees and color labels. Group entries into ordered arrays by their position colors and fixed labels. Each whole array has orbit size at most $(p!)^4$ because it involves at most four classes. Use generator orbit search with transporters to normalize each array. Zero entries may be included explicitly. The number of distinct degrees is at most $\dim B$, so the number of arrays and entries is polynomial.

In these fixed shapes allow independent general linear changes of every generator endpoint block at each top, together with the residual vertex permutations carrying such blocks to one another. This group acts faithfully on the disjoint union of the vertex set and the vector sets of all the individual blocks. An element carries all occurrence labels, and carries the quotient generator maps by inverse coordinate changes. It acts on tables by recomputing the queue with the moved generator list. This is an action because the queue depends only on the presented algebra with its generator maps.

Normalize entire arrays of top tables having fixed $\alpha$ and fixed endpoint colors. Such an array has at most $p^2$ entries. We justify that its orbit has size $q^{O(p^2 R)}$ even if the set of all its participating vertices meets arbitrarily many color classes. First specify the permutation of the top labels by the two endpoint classes, with at most $(p!)^2$ choices. For a particular matched pair of tops, the surviving endpoint pairs of a color with $d_{\lambda c}=1$ have forced destinations since just one pair occurs. Its scalar choice has no effect on the table. At a color of dimension $d>1$ the simultaneous endpoint permutation and basis changes on that color give an invertible $d$-dimensional matrix between the two coordinate lists. It has at most $q^{d^2}$ choices. Knowing this matrix fixes which nonzero source blocks go to which nonzero target blocks, hence fixes the corresponding vertex images. By the surviving-vertex observation this determines all remaining vertex images visible at that top. Degree-zero tops are immediate. Consequently each matched top contributes at most $q^R$ different table outcomes, proving the array bound. Enumerate the actual orbit by generators, without assuming independent choices can all be extended. Retain the full residual group on all domains.

## 3. Synchronizing the generator spaces

For each generator color $c$ retain the simultaneous image
$$
 U_c=\operatorname{im}\left[B_{\mathbf e_c}\longrightarrow\bigoplus_\lambda W_{\lambda c}\right].
$$
This map is injective by the intersection proof. It is not necessary to mark the individual endpoint subspaces inside $U_c$. Indeed multiplication by the diagonal vertex idempotents recovers them. All previous coordinate movements have also been applied to these images.

Group the summands for a color by the same top arrays as in Section 2. Each aggregate block is fixed setwise by all remaining movements and has dimension at most $p^2\sqrt R$. A movement is linear on it, also when its summands are permuted. Normalize the ordered list of subspaces by the small-block operation of [recursive tensor realizations, Theorem 2](../RecursiveTensorRealizations/README.md), retaining the original faithful domains in every step. We recall why it works for these coupled actions. Project a subspace to successive prefixes of blocks. The next projection determines its kernel in the new block and a map from the old projected subspace into the new block modulo that kernel. Normalize the kernel by orbit enumeration. Extend the map to the full preceding sum, adjoining translations by all maps vanishing on the preceding projected subspace. Each restriction of an extension to an earlier block belongs to a set of at most $q^{p^4 R}$ maps. Normalize their ordered tuple by orbit and stabilizer operations, then project out the translations. This maintains the exact stabilizer because every discrepancy between two extensions of the same map is correctable by a translation. These costs and the preceding array searches give the asserted bound.

Reconstruct the algebra by generating the subalgebra of the product of quotient tables on the diagonal vertex idempotents and the normalized $U_c$. Use deterministic reduced bases of the images split by vertex pairs and the same basis queue as above. This is the canonical multigraded table. Indeed every admissible graded isomorphism induces all the required movements on top quotients, and conversely simultaneous isomorphisms of the quotient tables transporting the diagonal images restrict to a graded isomorphism of the generated algebra. One recovers a witnessing map by the retained movements. The final stabilizer acts faithfully on this algebra, since every surviving top generator space is the projection of a diagonal image and the vertex permutation is recorded. Hence one obtains generators of the entire graded group $H$, allowing the indicated vertex permutations. To fix conventions for the next step, run this generator procedure deterministically on the canonical table.

## 4. Lifting deformations without a global index

For **every** degree $\beta$, the map from $B_\beta$ to the sum of the corresponding quotient components is injective. For each top array the image of $H$ on the sum of its $\beta$-components has order at most $q^{O(p^2 R)}$. In fact the same array argument as in Section 2 applies to actions, with one extra factor of at most $q-1$ per top. Having specified the movements at all generator colors of dimension greater than one and the top destinations, the remaining changes on one-dimensional colors scale every path of degree $\beta$ in the same way. The paths span. On degree zero the surviving vertex permutations have already been determined.

Intersect in $B_\beta$ the kernels of the projections onto successive arrays to obtain a descending flag. Each successive factor embeds into one array, giving an $H$-action of the indicated bounded order. This flag is chosen on the canonical table and does not require a small order for $H$ itself.

Lift the canonical graded identification linearly to the filtered corner $C$, using the chosen idempotents and adapted path bases respecting endpoints. Let $U$ act by the identity on the degree-zero summand, and on positive degrees by arbitrary unitriangular maps adding vectors of strictly later degree within the same endpoint pair. It is generated by elementary shears with coefficients from a prime-field basis. The group $H$ normalizes $U$ since it carries each endpoint pair to one endpoint pair and each multidegree to itself. In the aligned coordinates, two filtered corner tables with their vertex system are equivalent exactly when their products are transported by $UH$. Indeed every equivalence preserves the word filtration and induces a member of $H$. Removing that diagonal action leaves a movement in $U$. The converse holds because every element of $UH$ preserves the named idempotents up to an allowed permutation and the product condition is precisely multiplicativity.

Refine the degree tails by the flags on the individual grades. Every factor action of $UH$ has size at most $q^{O(p^2 R)}$, since $U$ acts trivially on each whole grade. Apply [small-image matrix tensor canonization, Theorem 3](../LocalAlgebrasWithoutIndex/README.md) to the multiplication tensor of the corner. That result permits a large unitriangular kernel on the grade factors. It normalizes the tensor in successive blocks under affine actions, with the linear image controlled by at most three factor images. It supplies a canonical corner with a witness and the generators of its symmetry group preserving the vertex system up to color-preserving permutations.

Reassemble the matrix factors in canonical order with the retained sizes $m_i$. Lift the corner generators by the matrix-index construction. For the full automorphism group adjoin inner automorphisms by unit generators. Use general linear generators of the matrix factors and $1+x$ for lifts of prime-field bases of $J^a/J^{a+1}$ over all positive powers. These generate by successive cancellation, since unit multiplication induces addition on each such layer. The adjustment in Section 1 proves that no automorphism is omitted. This completes the proof. $\square$

## 5. Distinct large arrow spaces seen one line at a time

There is no implication from the local parameter bound to bounded arrow multiplicities. Here is an example over a fixed field. Use vertices $u,v,w_1,\ldots,w_n$. Give the radical a space $X$ of dimension $n$ from $u$ to $v$, one line $F y_i$ from $v$ to $w_i$, and one line $F z_i$ from $u$ to $w_i$. With $f_i$ the coordinate functionals on $X$, take the only nonzero products of radical blocks to be
$$
 x y_i=f_i(x) z_i .
$$
Use the indicated vertex idempotents as left and right identities at the endpoints. The multiplication is associative because all triple products of radical elements vanish. Use distinct matrix sizes for the vertices in the expanded algebra, making $p=1$.

The initial corner algebra has the same displayed products, since each $z_i$ is a path product and these products are independent. The socle of the corner is precisely the sum of the $z_i$ lines. In fact no nonzero $x$ kills all the $y_i$, and each $y_i$ is detected on the left. The corresponding context quotient sees $X$ only through $f_i$. Thus $R=1$ while the single arrow multiplicity $\dim X=n$ and the combined rank of the tests on $X$ both grow without bound.
