# Bipartiteness is the threshold for cancellation of pair interactions

Fix a finite simple graph $G$ on labelled sites. A full table on $G$ assigns to each tuple of letters, one from a nonempty finite alphabet at each site, a value
$$
 A(x)=\prod_i a_i(x_i)\prod_{ij\in E(G)} M_{ij}(x_i,x_j)
$$
in the multiplicative group $K^\times$ of a field. All factors are nowhere zero. Edge orderings are fixed. A constant factor can be absorbed in one site. We assume at least one site.

Write $A\sim B$ for independent permutations of the alphabets and multiplication by arbitrary one-site factors. A product $\boxtimes$ pairs alphabets site by site and multiplies table entries. Write
$$
 \Delta A=\sum_x A(x)\bigotimes_i(e_{x_i}\otimes e_{x_i}).
$$
For tensors $\simeq$ allows independent invertible maps on every labelled leg. Corresponding legs are grouped in products.

**Theorem.** If $G$ is bipartite then, over every field, for all full tables on $G$, every integer $m\ge1$ and every nonzero finite-dimensional auxiliary tensor $C$ on the duplicated legs,
$$
 (\Delta A)^{\boxtimes m}\boxtimes C
 \simeq
 (\Delta B)^{\boxtimes m}\boxtimes C
 \quad\Longleftrightarrow\quad A\sim B .
$$
Proportional slices and singular edge matrices are allowed.

For bipartite $G$ over $\mathbb C$ there is a second conclusion for the original unduplicated tables. Assume in each table that different letters in a site give nonproportional slices over $\mathbb C$. Then the following are equivalent.

* Some equal positive powers, tensored with the same nonzero complex table, simulate each other in box experiments.
* $A,B$ agree after relabellings and multiplication by one-site functions valued in roots of unity.
* At every equal positive power a suitable common nonzero table makes the products identical after relabellings alone.

If $G$ is nonbipartite, both cancellation conclusions can fail, even for sign tables with no proportional slices. In the first conclusion the examples work over any field of characteristic different from two. A common auxiliary sign table with at most two letters per site already produces equality by relabellings.

## 1. Products of families of matrices

For a bipartition $I,J$ orient all edges from $I$ to $J$. Regard the edge matrices as a family, indexed by the fixed edges. Its equivalence allows a permutation at each site shared across all incident edges, with arbitrary row and column scalings chosen independently on each edge. Two factorizations give equivalent full tables under $\sim$ exactly when their edge families are equivalent. Indeed after matching the letters, take the quotient and cross-multiply on a rectangle varying just the ends of one edge. The edge quotient must have every two-by-two minor zero, hence is a product of one-site factors. The converse follows by multiplication.

We allow in addition a colour $c_i(x_i)$ at each letter in a torsion-free abelian group $\Gamma$, written additively. Equivalence must match colours exactly. Products add colours on paired letters and take Kronecker products on edges.

**Lemma.** For these coloured families, equality up to equivalence after taking equal positive powers and multiplying by a common family implies equivalence of the original families.

First the sizes of the alphabets agree by cancellation of positive integers. The colour multisets also agree at each site. They multiply by convolution, and we can restrict to the finitely generated subgroup containing all colours in the comparison. Its integral group ring is a Laurent polynomial domain because this subgroup is free abelian. Both a common nonzero multiset and equal powers cancel, the latter by factoring the difference of powers and using positivity of the other factor.

Fix a homomorphism $\rho$ from that free group to the positive reals by sending a basis to positive algebraically independent numbers. Thus finite sums of $\rho(c)$ with integer multiplicities determine their multisets, by clearing Laurent denominators.

Choose lengths $r_i\ge1$ for $i\in I$. For each such $i$ choose an ordered list of letters $x_{ia}$ of length $r_i$, allowing repetition. For each $j\in J$ choose an anchor letter $h_j$. On the alphabet at $j$ put probability proportional to $\rho(c_j(y))$, and record the law $p_j$ of the vector
$$
 \left(
 \left[\left(\frac{M_{ij}(x_{ia},y)}{M_{ij}(x_{ia},h_j)}\right)_{a=1}^{r_i}\right]
 \right)_{i\sim j}
 \quad\text{in }\quad
 H_j=\prod_{i\sim j}\left((K^\times)^{r_i}/\operatorname{diag}(K^\times)\right)
$$
with the diagonal quotient taken separately in each factor. An empty product is the trivial group. This is one joint law on all neighbours of $j$. Each law gives positive probability to the identity by the anchor choice.

The record is the tuple $p$ of these laws together with the ordered tuple $z$ of colours at all left list positions. Sum records formally over all lists and anchors, counting multiplicities. This sum is invariant under equivalence. Multiply records by convolving the laws coordinatewise and adding $z$. The sum for the product family is the product of the sums, since all selections split, and the probabilities at the paired letters factor by the homomorphism property of $\rho$.

Multiplication by any such sum is injective on finite signed sums of records. More precisely this holds for every nonnegative nonzero sum having a term with all laws concentrated at the identity. Repeating one letter within each left list supplies such a term. For the proof put
$$
 E(p)=\sum_{j\in J}\sum_{g\in H_j}p_j(g)^2.
$$
Convolution with $q$ averages translates, so $E(p*q)\le E(p)$. Equality forces all translates used on a given coordinate to coincide, by strict convexity of the squared Euclidean norm. Since each $q_j$ charges the identity, equality implies $p*q=p$.

Choose a tuple $p$ of maximal energy occurring with nonzero coefficient in a signed sum, collecting the colours $z$ as monomials of their group ring. In the product only that tuple can contribute to the coefficient of $p$, by the equality case. Its coefficient polynomial is multiplied by the polynomial of the terms fixing $p$, which is nonzero by positivity and the identity term. The group ring of the colour tuples is again a Laurent domain. This proves injectivity. Sums having the stated identity term are closed under multiplication and addition. Factoring a difference of powers therefore cancels equal positive powers as well.

We have matching sums for the original families for every length tuple. Inclusion-exclusion within each list gives matching sums restricted to lists without repetitions. Indeed requiring prescribed positions equal amounts to shortening the list and then repeating the corresponding coordinates of every projective vector and the recorded colours. With each left list exhausting its alphabet, choose matching records. These fix colour-preserving permutations on the left. The normalizing totals for the probabilities at each right site agree by the known colour multisets. Hence equality of the laws and algebraic independence recover, at each projective tuple, the multiset of colours of the letters giving that tuple. Match these letters to produce a single permutation for that right site. Dividing rows on each edge by their anchor entries is a permitted row scaling. The remaining projective ambiguity is an independent column scaling on that edge. This proves the lemma.

## 2. Full scalar auxiliary tables

Suppose two full graph tables, multiplied by the same full scalar table $D$, agree up to $\sim$. No factorization hypothesis is made on $D$. In either product, consider the inclusion-maximal grids (products of nonempty letter subsets) on which the restriction factors on $G$. The property is invariant under relabellings and one-site scalings. Every maximal grid consists of all letters of the graph table times a maximal such grid for $D$. Indeed project a grid onto the auxiliary alphabets. For each projected letter at each site choose one lift in the grid. The corresponding restriction of the graph table factors on $G$, so dividing it out gives a graph factorization of the projected restriction of $D$. Conversely all letters of the graph table can be used over any such restriction.

There is at least one maximal grid, by taking a singleton and enlarging. Multiplying over the maximal grids, permuted by the equivalence, replaces $D$ by a common full graph table and raises the original graph tables to a common positive power. The uncoloured case of Section 1 gives cancellation, including if we started at equal positive powers.

We need a refinement over $\mathbb C$ when the one-site factors in the given comparison are roots of unity. The same grid argument preserves this stronger hypothesis. For a full table $T$ give each letter at $i$ the colour
$$
 c_i(x_i)=\frac{1}{\prod_{j\ne i}|X_j|}
 \sum_{x_{-i}} [T(x_i,x_{-i})]
 \quad\text{in }\Gamma=\mathbb C^\times/\mu_\infty,
$$
where $\mu_\infty$ is the group of roots of unity and brackets denote classes written additively. This divisible torsion-free group allows unique division by positive integers. Colours add under products and are unchanged by the permitted scalings.

Apply the coloured lemma. After the resulting common relabellings the quotient of the graph tables is a product of one-site functions. Its class in $\Gamma$ has the form $\sum_i f_i(x_i)$ and has zero conditional average at every letter of every site. Subtracting two conditional averages at one site shows $f_i$ is constant there, so the sum is zero everywhere. Thus the entire quotient takes values in $\mu_\infty$. It splits into one-site factors valued in this group by taking the value at a base tuple and the ratios from changing one coordinate at a time.

## 3. Arbitrary tensor catalysts on duplicated legs

We detail the passage to Section 2 since the catalyst may have arbitrary support and no chosen decomposition. Replace its legs by their minimal supporting spaces, the images obtained by contracting the other legs. This commutes with products by the tensor product rule for flattenings. Full tables use the entire leg spaces of their duplications.

For two paired leg spaces $U,V$ let $W\subset U\otimes V$ be the image from contracting the remaining legs. Use the algebra
$$
 \mathcal P(W)=\{(P,Q)\in\operatorname{End}(U)\times
 \operatorname{End}(V)^{\rm op}\mid
 (P\otimes1)w=(1\otimes Q)w\ \text{for all } w\in W\}.
$$
Minimality gives faithful projections. Primitive central idempotents split the paired legs into matching blocks, with zero components on mismatched blocks by the displayed equality. Do this for each pair. We now have an array of tensors on the block labels, with maps shared at each label. A local equivalence permutes the labels and identifies these arrays because it conjugates the algebras.

Write $F$ for the graph table before duplication, possibly already a power. In each mode normalize proportional slices of $F$ to be identical by scaling once at each letter. This preserves proportionality and equality at the other modes. In $\Delta F\boxtimes C$ the labels at a site are the pairs consisting of a proportionality class of letters of $F$ and a catalyst block label. To check this, the paired contraction image is spanned by the diagonal vectors of mode-flattening columns of $F$ tensored with the corresponding image $W$ for $C$. The equation on letters $r,s$ reads
$$
 F(s,y)(P_{rs}\otimes1)w=F(r,y)(1\otimes Q_{sr})w
$$
for all other letters $y$ and $w\in W$. Distinct classes give independent coefficient lists, forcing both blocks to vanish by minimality. Within a class of size $a$ the equation gives a matrix algebra of size $a$ over $\mathcal P(W)$, with the transpose on the opposite factor. Its centre is the same as that of $\mathcal P(W)$. Each paired space in this class is enlarged by $a$, with its entries carrying the paired identity $I_a=\sum_{\ell=1}^a e_\ell\otimes e_\ell$ on the extra factors.

Choose $L$ divisible by all first-leg dimensions of these pairs on both sides of the comparison. Replace a label with first-leg dimension $b$ by $b$ copies and multiply its paired spaces and tensor entries by $I_{L/b}$. An equivalence of arrays gives an equivalence after this expansion. Applied to the product above this gives exactly the individual letters of $F$ paired with the labels of the similarly expanded catalyst. Indeed if a catalyst label has first dimension $d$, there are $ad$ copies, and $I_a$ combined with $I_{L/(ad)}$ gives $I_{L/d}$. Thus the expanded array is of the form
$$
 F(x)T_z
$$
on paired labels $(x_i,z_i)$, with the same auxiliary array $T$ on both sides.

Fix any nonzero entry $R$ of $T$ in its paired block spaces. Consider maximal grids on which invertible maps shared at each label take all entries to nonzero multiples of $R$. A single reference entry gives such a grid before enlargement. The resulting full scalar table is intrinsic up to $\sim$. Indeed comparing two identifications gives transformations at the labels taking $R$ to the ratio times $R$. Changing just one label acts by the quotient of that label's new and old maps on the output line of $R$. Its eigenvalue is independent of the other labels, so varying one label at a time proves that the ratio factors.

Again maximal grids consist of the whole graph table times maximal grids of $T$. One can project by choosing one occurrence of each catalyst label with its maps, then expand by all graph letters because they contribute only nonzero scalars. Multiply the intrinsic scalar tables over all maximal grids. We get a comparison up to $\sim$ of equal powers of the original tables multiplied by a common full scalar table. Section 2 proves necessity. Conversely relabel both copies and use the site scalings on just one copy per pair.

## 4. Box experiments

Each site receives a question and selects a subset of its alphabet, reusing the selection each time that question occurs. A joint reading is the sum over the product of the chosen subsets. Simulation means that all joint reading tables from one resource can also be realized from the other on the same question sets. Allow arbitrary merging of sites, giving each merged site the product alphabet. We use only unmerged questions for necessity.

For a complex table $U$ use in each mode the real vector space spanned by its slices. The corresponding complex-valued real multilinear form is obtained by quotienting the real coordinate spaces by the kernels of contraction, so it has zero kernel at each slot. Keep the finite set of all subset sums of the mode slices.

Under mutual simulation these spaces are linearly isomorphic by maps preserving the forms and the finite sets. Ask simultaneously for every subset in every mode, taking one representative for each distinct subset sum. Answers on the other table give maps of the finite sets preserving all joint evaluations. These maps are injective since the other subset sums span and the form has zero kernels. Reverse simulation forces bijectivity by cardinalities. A real linear relation among points in a slot now transfers by testing against all sums in the other slots and using surjectivity. This proves the linear assertion.

The convex hull of a subset sum set is the sum of segments from zero to the generators. Its edge displacements, up to sign, are obtained by grouping the nonzero generators on each real line, writing them as $a_x v$ for a representative generator $v$, and taking $(\sum_x|a_x|)v$. A maximizing functional leaves free exactly the segments in its kernel, and one can annihilate a chosen line and avoid all others. In dimension one use the entire segment. Evaluation on tuples of these displacements gives a nonzero table $Z(U)$ because the displacements span, and mutual simulation identifies such tables up to permutations and local signs.

For a table $F$ with no proportional slices over $\mathbb C$, including any positive power of such a table, $Z(F\boxtimes E)=F\boxtimes Z(E)$ up to those same choices. Indeed two nonzero pure tensors can be proportional only with corresponding factors proportional. Each real line of product slices comes from one $F$ letter and one real line of slices of $E$, with the coefficients $a_x$ unchanged.

Thus the two products with common catalyst $Z(E)$ agree up to permutations and signs. Take maximal grids of nonzero entries and multiply over them. Since both input tables are full, these grids simply multiply all their alphabets by the maximal nonzero grids of $Z(E)$. Section 2 applies with the resulting full scalar catalyst and gives the required equivalence by roots of unity.

Conversely take a finite group $H$ of roots of unity containing all the scalings. Use the table on $H$ at each site given by $E(h)=\prod_i h_i$. At every power the one-site scalings merely permute the $H$ coordinates depending on the local letters. Such relabellings preserve every experiment, even after sites merge.

## 5. Why an odd cycle changes the answer

Choose an odd cycle in $G$, give its vertices alphabets $\mathbb F_2^2$ and every other vertex a singleton. Put all factors outside the cycle equal to one. On each cycle edge use
$$
 (-1)^{x^{\mathsf T} B y},
 \qquad
 B=\begin{pmatrix}0&1\\1&0\end{pmatrix}
$$
for the first table and use the identity matrix in place of $B$ for the second. These signs are read in a field of characteristic different from two. The two tables have no proportional slices, since changing one letter yields a nonconstant ratio already as a function of one neighbour.

If they were equivalent up to one-site factors, taking rectangles on an edge would give agreement of the bilinear pairings after subtracting from each label permutation the image of zero. Precisely, the resulting bijections $P_i$ fixing zero would satisfy
$$
 (P_i x)^{\mathsf T}P_j y=x^{\mathsf T}B y
 \qquad\text{over }\mathbb F_2
$$
for all $x,y$ on every cycle edge. Nondegeneracy and surjectivity imply linearity by testing additivity against the opposite side. Since $B$ is symmetric, the two neighbours of each vertex have the same map. An odd cycle forces one common map $P$, contradicting $P^{\mathsf T}P=B$, as the identity pairing is nonalternating and $B$ is alternating.

Adjoin a binary letter at each cycle vertex and use the common table with edge factors $(-1)^{st}$ there and ones elsewhere. The resulting pairings are $B\oplus[1]$ and the identity in dimension three. For the former, the vectors $(1,0,1),(0,1,1),(1,1,1)$ have Gram matrix the identity. Thus the products agree after a common basis relabelling at all cycle vertices. The same equality after duplication proves failure of the first assertion, while the unduplicated equality permits all box experiments. $\square$

## Context and scope

The experiments and products are those of the anonymous project *gln*, [Image](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Image.lean) and [Classes](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Classes.lean), in their finite array form. The joint distributions used here extend the anchored-column method for a single matrix by retaining the common labellings on each vertex and simultaneous additive colours. The odd-cycle example transfers the distinction between alternating and nonalternating symmetric bilinear forms in characteristic two. This is an informal proof for full graph tables. No assertion is made for general sparse factorizations.
