# Factorization of all regular matrix pencils under arbitrary catalysis

Work over the complex numbers, with three labeled legs and products grouped by leg. A regular pencil has format $n\times n\times2$ with some invertible slice. Proportional slices are allowed.

**Theorem.** For two products of regular pencils of the same ambient format the following are equivalent.

1. Their multisets of primitive pencil types agree and the products of their removed multiplicities agree.
2. The products are locally GL equivalent.
3. For some positive $k$ their equal $k$th powers are equivalent after multiplication by the same nonzero three-leg tensor of arbitrary dimensions.

For each factor take the gcd of the positive counts of Jordan blocks indexed by point and size. This is its removed multiplicity. Divide those counts by the gcd and retain the projectively labeled partitions as the primitive type. There is no lower bound on the number of spectral points. The result is about equivalence. It does not identify strict degenerations.

A uniform multiplier of the counts is an extra matrix identity on the first two legs. These identities multiply, proving (1) implies (2), and (2) implies (3). For necessity work with the repeated lists. At the end divide their factor counts by $k$. The ambient third dimension determines the number of original factors, and the first dimension then determines the product of removed multiplicities.

We include the paired-block argument from *Cancellation of regular pencils with arbitrary Jordan blocks*, followed by the additional steps for factors with fewer than three spectral points. In each primary block one may choose the complementary vector $w$ independently. Indeed changing that direction adds a multiple of the nilpotent to the leading identity coefficient up to rescaling. Renormalizing gives a polynomial in the nilpotent with zero constant and nonzero linear term, preserving its partition.

After choosing a nonsingular slice and normalizing, a regular pencil is $(I,J)$. On a primary block write its tensor as $I\otimes v+N\otimes w$ for independent $v,w$ and nilpotent $N$. The line of $v$ is its spectral point in this convention. Spectral points with their Jordan partitions classify pencils up to projective changes: a fractional linear map regular at the eigenvalues preserves block lengths by its nonzero derivative, and similarity classifies a normalized pair. See [Matrix Pencils and Entanglement Classification](https://arxiv.org/abs/0911.1803).

Compress the legs to their intrinsic supports. For a concise tensor $T$ take the algebra of pairs $(P,Q)$ of endomorphisms on the first two spaces satisfying $(P\otimes1\otimes1)T=(1\otimes Q\otimes1)T$, with opposite multiplication on the second side. Opposite-leg actions commute and each projection is faithful. Primitive central idempotents split the first two legs into matched blocks, since the two idempotent actions agree. Their third-leg supports remain in the same ambient space. The paired algebra on a matched block is the corresponding algebra component, since actions on that block extend by zero. All of this is intrinsic under equivalence. This algebra tensors under grouped products. Indeed identify it with the intersection of the two single-leg action images on the tensor inside the ambient tensor space, using faithfulness. For products both images tensor by expansion of endomorphisms and intersections tensor by imposing the two sides separately. The natural algebra map realizes this identification. Centers also tensor, by commuting with each factor separately. Primitive central blocks therefore pair up under products since a tensor product of finite complex local commutative algebras is local (sum of extended radicals nilpotent, quotient the field).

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

For a product of pencils and a catalyst, primitive block indices are $(x,s)$ with $x$ a spectral word and $s$ a catalyst block. The intrinsic socle spaces are $L_x\otimes W_s$ where $L_x$ is the product line and $W_s=L(C_s)$. The number of words is independent of the numerical weights of the pencil blocks. The number of spectral words is known from the number of blocks divided by the number of catalyst blocks.

Fix any ordered configuration test $H$ of $a\ge3$ distinct points on a projective line. For each successful ordered test of block spaces denote their span by $U$, selected blocks by $T_j$ and their socle spaces by $U_j$. Record the ordered data
$$
\left(\frac{h(T_j[U])}{h(T_j[U_j])}\right)_{j=1}^a,\qquad
\left(\frac{\dim X_{U_j}(T_j)}{\dim X_{U_1}(T_1)}\right)_{j=2}^a .
$$
If all spectral words coincide, their common compressed pencil factor cancels in both lists. The resulting multiset is the corresponding catalyst data repeated once per spectral word, so may be subtracted.

Otherwise the configuration test forces distinct words on one coordinate line and one common catalyst socle space $W$. Indeed a successful test means the spaces in their joint span are simultaneously isomorphic to the ordered lines of $H$ tensored with one common nonzero vector space. Two distinct word lines give complementary test spaces. Every further selected space projects isomorphically onto both, forcing its word line into their span off the two axes and its catalyst space to equal both catalyst spaces. All lines are then distinct. The ordered projective type is determined because normalizing the first three lines to the axes and diagonal leaves only simultaneous identical changes on the two axes, preserving every other scalar slope. The span $U$ is the entire varying two-dimensional factor times the fixed remaining lines times $W$. The first list is exactly the primary polynomials of the varying factor divided by their respective block counts $b_j$. The second list is the ratios $b_j/b_1$ multiplied componentwise by the ratios $\dim X_W(C_{s_j})/\dim X_W(C_{s_1})$. Indeed all fixed factors restrict to their own socle lines. The catalyst ratio multiset, over ordered selections of blocks with a common $W$, allowing repeated catalyst indices, is fixed and nonempty. It cancels by the Laurent domain argument in the group of positive rational tuples, separately for each first list. This recovers ordered projective test counts decorated by partitions up to one common positive scaling of block counts per test.

## Decoding

Divide counts by the total number of spectral words. The resulting statistic is the sum over factors of their decorated test counts divided by their numbers of distinct points, since each copy lies on one coordinate line. Take the largest number of points among candidates. A full ordered test of that size with its decorations detects precisely one primitive projective type, with positive coefficient. Indeed the block-count ratios and normalized polynomials determine all partitions up to common scale, removed uniquely by the gcd. Subtract that type and descend to size three. This works even in the presence of factors with one or two spectral points since a line containing three distinct product points varies in exactly one coordinate. Indeed a combination with both coefficients nonzero of two words differing twice has rank two across one differing coordinate versus the rest.

## Directed pairs and the two-point case

Select two ordered blocks with disjoint socle spaces $U_1,U_2$ of the same positive dimension. Put $U=U_1+U_2$. Require the third support of $T_1[U]$ to project onto all of $U_2$ along $U_1$. Record the two lists of decorations above for this pair. If the spectral words coincide, the common compressed pencil portion cancels from these decorations, and the test is the corresponding catalyst test. Subtract these contributions using the known number of words.

Consider distinct words $x,y$, with catalyst spaces $W_s,W_t$. In each differing coordinate use the two spectral representatives as the ordered basis, and complete the spectral representative to a basis in every unchanged coordinate. The first block has identity as leading matrix and a nilpotent alternative in every coordinate. For a first covector, expand the contraction in the resulting third-leg product basis. Its coefficient at the word $x$ is a vector in the second leg tensored with the catalyst output space. Every other coefficient is obtained by applying on the second leg the corresponding product of commuting nilpotents (transposed if needed). This follows by expanding the product of the primary expressions before contraction.

For a covector in $X_U$, the leading coefficient uses only $W_s$. If two or more coordinates differ, all single-coordinate changes have zero coefficients since they are outside the two allowed words. The coefficient at $y$ must then also vanish. If just one coordinate differs, the coefficient at $y$ still uses only $W_s$, so surjectivity requires $W_t\subseteq W_s$, hence equality. Conversely, when the spaces coincide and the source nilpotent in the varying coordinate is nonzero, the test succeeds. Indeed $U$ then permits the entire varying factor, the fixed spectral lines and just the common catalyst socle space. The restricted catalyst has full third support on that space by the socle definition. A zero source nilpotent cannot pass.

The surviving tests thus count ordered pairs in one varying factor with nonzero source nilpotent. The same multiplicative cancellation of catalyst ratios applies, now with two indices. Divide by the number of words and subtract the contributions of all known larger factors. The two normalized primary polynomials and their block-count ratio determine the primitive two-point type, since any ordered pair of distinct projective points can be sent to any other. Each type contributes its known positive number of passing orientations divided by two. This recovers all two-point factors with a nonzero nilpotent.

## Isolated directions and the one-point case

For a primitive block take the associated graded algebra $R$ of its local paired center and the associated graded module $M$ of its first space, using the radical filtrations. For each $j\ge1$ take the isolated projective points of
$$
\{[u]\in\mathbb P(R_1): u^{j+1}=0\}
$$
at which $u^j\ne0$. Label each by $j$ and the Jordan block counts of multiplication by $u$ on $M$ divided by $\dim M$. The finite multiset is intrinsic, since scalar rescaling does not change nilpotent block sizes. There are only finitely many relevant degrees and isolated points.

These records add as multisets under tensor products of primitive blocks. The graded algebras and modules tensor by the filtration argument above. In degree one write a vector as $(u,v)$. Its last nonvanishing power has degree the sum of the two last degrees (degree zero for a zero vector), by the binomial formula in characteristic zero and distinct bidegrees. Mixed directions cannot be isolated because varying their relative scale gives a curve of the same degree. Near a pure direction of degree $j$, the first component's $j$th power stays nonzero. Thus in the displayed locus the other component must vanish there, proving that a pure direction is isolated precisely when it was isolated in its own factor. Its module action simply repeats on tensoring, preserving the normalized label.

Average the counting measures over primitive central blocks. Since block indices pair independently, the averages add. Subtract the catalyst average and the contributions of all recovered factors. Every primary nilpotent of largest size $m>1$ has graded center $\mathbb C[t]/(t^m)$, contributing one axis. Its associated graded module is the sum of the graded cyclic strings of the original block lengths, so the label recovers the partition up to scaling. Semisimple primary blocks contribute no axes. The remainder thus identifies precisely the one-point factors having a nonzero nilpotent, each with its primitive type.

## Semisimple factors and conclusion

Take the multiset of constant coefficients of the block polynomials $h$. It multiplies by convolution under tensor products. Divide every element by the minimum in its multiset, an operation compatible with convolution. Cancel the catalyst and known factors in the Laurent domain of the positive rational multiplicative group restricted to the finitely many generators involved. Removed multiplicities disappear under normalization.

What remains consists of all subset products of the ratios $r=b_{\max}/b_{\min}\ge1$ for semisimple two-point factors. Each one-point scalar factor contributes the singleton one. The least value strictly above one gives the smallest nonunit ratio. Cancel the multiset $[1,r]$ and repeat. The final cardinality is two to the number of unit ratios. A ratio in lowest terms gives both primitive multiplicities. The remaining number of proportional-slice pencils follows from the ambient third dimension. All their primitive types are identical. This finishes the proof.
