# Cancellation of regular pencils with arbitrary Jordan blocks

All comparisons here are complex local GL equivalences, with labeled legs. We make no assertion about strict degeneration for unequal Jordan data.

**Theorem.** For regular square matrix pencils of the same size, equivalence after any equal positive powers and any common nonzero tensor catalyst implies ordinary projective pencil equivalence. More generally products of regular pencils each having at least three distinct spectral points recover their factor types up to moving common integer multiplicities between factors. Specifically, divide all Jordan block counts in each factor by their joint gcd. The multiset of these primitive types and the product of the removed gcds are complete invariants, even with arbitrary common catalysts.

## A block invariant

After choosing a nonsingular slice and normalizing, a regular pencil is $(I,J)$. On a primary block write its tensor as $I\otimes v+N\otimes w$ for independent $v,w$ and nilpotent $N$. The line of $v$ is its spectral point in this convention. Spectral points with their Jordan partitions classify pencils up to projective changes: a fractional linear map regular at the eigenvalues preserves block lengths by its nonzero derivative, and similarity classifies a normalized pair. See [Matrix Pencils and Entanglement Classification](https://arxiv.org/abs/0911.1803).

For a concise three-party tensor use the paired algebra of [the pencil note](Pencils.md). This algebra tensors under grouped products. Indeed identify it with the intersection of the two single-leg action images on the tensor inside the ambient tensor space, using faithfulness. For products both images tensor by expansion of endomorphisms and intersections tensor by imposing the two sides separately. The natural algebra map realizes this identification. Centers also tensor, by commuting with each factor separately. Primitive central blocks therefore pair up under products since a tensor product of finite complex local commutative algebras is local (sum of extended radicals nilpotent, quotient the field).

For $(I,J)$ the paired algebra is the centralizer of $J$, from the two equations on the slices. Its center is the polynomial algebra in $J$: on each cyclic Jordan summand commutation with the summand projection and shift forces a polynomial there, and the quotient maps from a longest block at each eigenvalue force compatibility. Thus primitive central blocks correspond to distinct spectral points. On a primary block its center is $\mathbb C[N]$.

For each primitive block tensor $T\in A\otimes B\otimes D$ take its intrinsic supports. Let $Z$ be its local paired center with radical $\mathfrak m$. Use two decorations.

* Let $L(T)\subset D$ be the span of the third supports of all tensors obtained by acting on the first leg by elements of the socle $\operatorname{Ann}_Z(\mathfrak m)$. It is nonzero by faithfulness and tensors under products, since the socle of the product center is the tensor of socles by the two annihilator conditions. For a primary pencil it is the single spectral line, by applying the highest nonzero power of $N$.
* Let $h(T)$ be the polynomial with coefficient at $z^j$ equal to $\dim(\mathfrak m^j A/\mathfrak m^{j+1}A)$. More generally for any concise tensor use the radical of its entire paired center. These polynomials multiply by the tensor filtration, since the product radical is the sum of the extended radicals and adapted vector-space bases give the convolution. For the primary pencil the coefficients count blocks of length greater than $j$, hence determine the partition.

Thus the multiset of $h$ over primitive blocks is multiplicatively convolved under products. Any nonempty such multiset cancels: the multiplicative group of rational functions positive on positive reals is torsion-free, so on finitely generated subgroups the group ring is a Laurent polynomial domain. Equal positive convolution powers also cancel by factoring a difference of powers. This already handles a single pencil with one or two spectral points, since a projective transformation can realize any bijection of those points. The number of points is recovered as well. Compression of a proportional-slice pencil merely gives the one primary type with all blocks of length one.

## Directional measurements

We must attach the right partitions to points, even if several factors have the same unweighted projective type. For a block tensor $T$ and subspace $U$ of the common third space put
$$
X_U(T)=\{f\in A^*:T(f)\in B\otimes U\}.
$$
Restrict the first input to $X_U$ and compress all legs to their supports, writing $T[U]$ for the result. For $U$ containing $L(T)$ this is nonzero: precompose a first covector with a socle element acting nontrivially. Both operations tensor for product subspaces. Indeed the first contraction maps are injective and intersection with a tensor product of subspaces tensors, after which intrinsic supports multiply.

For a primary pencil and its spectral line $L$, $X_L$ is the kernel of the transpose nilpotent and $T[L]$ has one third dimension and an invertible matrix of size the number $b$ of blocks on its used legs. Hence $h(T[L])=b$. Taking the whole third space restores $h(T)$.

For a product of pencils and a catalyst, primitive block indices are $(x,s)$ with $x$ a spectral word and $s$ a catalyst block. The intrinsic socle spaces are $L_x\otimes W_s$ where $L_x$ is the product line and $W_s=L(C_s)$. The unweighted configuration counting formula in [the pencil theorem](Pencils.md) therefore applies. The number of spectral words is known from the number of blocks divided by the number of catalyst blocks.

Fix any ordered configuration test $H$ of $a\ge3$ distinct points on a projective line. For each successful ordered test of block spaces denote their span by $U$, selected blocks by $T_j$ and their socle spaces by $U_j$. Record the ordered data
$$
\left(\frac{h(T_j[U])}{h(T_j[U_j])}\right)_{j=1}^a,\qquad
\left(\frac{\dim X_{U_j}(T_j)}{\dim X_{U_1}(T_1)}\right)_{j=2}^a .
$$
If all spectral words coincide, their common compressed pencil factor cancels in both lists. The resulting multiset is the corresponding catalyst data repeated once per spectral word, so may be subtracted.

Otherwise the pencil counting argument forces distinct words on one coordinate line and one common catalyst socle space $W$. The span $U$ is the entire varying two-dimensional factor times the fixed remaining lines times $W$. The first list is exactly the primary polynomials of the varying factor divided by their respective block counts $b_j$. The second list is the ratios $b_j/b_1$ multiplied componentwise by the ratios $\dim X_W(C_{s_j})/\dim X_W(C_{s_1})$. Indeed all fixed factors restrict to their own socle lines. The catalyst ratio multiset, over ordered selections of blocks with a common $W$, allowing repeated catalyst indices, is fixed and nonempty. It cancels by the Laurent domain argument in the group of positive rational tuples, separately for each first list. This recovers ordered projective test counts decorated by partitions up to one common positive scaling of block counts per test.

## Decoding

Divide counts by the total number of spectral words. The resulting statistic is the sum over factors of their decorated test counts divided by their numbers of distinct points, since each copy lies on one coordinate line. Take the largest number of points among candidates. A full ordered test of that size with its decorations detects precisely one primitive projective type, with positive coefficient. Indeed the block-count ratios and normalized polynomials determine all partitions up to common scale, removed uniquely by the gcd. Subtract that type and descend to size three. At equal powers the multiplicities recovered are multiplied by the common exponent, so division recovers the original lists. The ordinary matrix size determines the remaining product of gcds. Conversely a uniform multiplicity $g$ is an extra identity matrix of size $g$ on the first two legs, and these matrices tensor by multiplying sizes. This proves both claims.
