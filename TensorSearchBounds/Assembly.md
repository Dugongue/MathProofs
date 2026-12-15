# Assembling exact counts without enumerating permutations

Take dense tensors over a fixed finite field $k=\mathbb F_q$. We compute the table of numbers of solutions of $hA(x,y)=B(fx,gy)$ indexed by the determinants of $f,g,h$. Work temporarily in natural tensor coordinates, so the three acting matrices are $f^{-\mathsf T},g^{-\mathsf T},h$. Invert the first two determinant coordinates on entering and leaving this convention.

**Assembly theorem.** Suppose an algorithm gives the table on concise, directly indecomposable blocks. On arbitrary inputs we can compute the full table in polynomial overhead and at most quadratically many calls in the number of blocks. The total overhead includes polynomial-bit integer arithmetic. Repeated copies of one block require no enumeration of the possible matchings. The same argument applies if each pair is handled by a different exact algorithm.

This is a counting version of the direct decomposition method. The proof includes the details because the relative signs of block interchanges and the two changes of basis affect individual entries of the answer.

## 1. Supports

In each mode take the column space of the unfolding with that mode as row index. These spaces are the minimal factors whose tensor product contains the array, as is seen in adapted bases. If ranks disagree return zero. Restrict to the supports, where the tensor is concise, meaning each unfolding has full row rank. A comparison on supports extends independently on each mode. For a mode of original dimension $a$ and support dimension $r<a$, the number of extensions per specified determinant is
$$
 q^{r(a-r)}|\mathrm{GL}_{a-r}(k)|/(q-1).
$$
Indeed the complementary invertible block has a freely chosen determinant and the off-diagonal block is arbitrary. Thus on this mode multiply by that number and sum over all prior determinant values for each output value. Unknown volume factors from the choice of support bases have no effect on such a uniform result. On full-dimensional modes retain all changes of basis. For zero tensors start with the trivial table in dimension zero and apply the same extension rule.

## 2. Blocks

On a concise array $A$ compute its centroid, the triples $(X_1,X_2,X_3)$ of endomorphisms for which acting on $A$ in any single mode gives the same result. These are linear equations. Each projection of the centroid is injective by conciseness. It is a commutative unital algebra under componentwise multiplication. Indeed in a product of two actions on one mode move the second to another mode and the first to a third. Commute the two and reverse the moves to switch their order on the original mode. Equality on the array implies equality of endomorphisms by conciseness. The same movement shows that their product gives the same result in any of the three modes.

One may solve on the smallest mode alone. Apply a candidate endomorphism there. In each other unfolding every row of the resulting tensor must belong to the original row space. This is necessary and sufficient since the left multiplier writing the new rows in the old basis is exactly the missing endomorphism in that mode.

Compute the subspace fixed under $X\mapsto X^q$ in the centroid by linear algebra. Its elements commute and are diagonalizable over $k$. Simultaneously split the three spaces by the eigenvalues of a basis, keeping corresponding eigenspaces together. Their projectors are polynomials in those basis elements by interpolation, hence belong to the centroid. All idempotents are fixed by the power map, so none can split a final piece further. All mixed coefficients vanish by applying the projectors in different modes. Conversely each direct splitting gives such idempotents. Consequently these are the intrinsic indecomposable summands, and every comparison permutes them by conjugating their projectors.

## 3. Matching and volume offsets

Compare the blocks across the pair by ordinary feasibility, given by positivity of the total in a local count table. The bipartite graph is a disjoint union of complete bipartite graphs on isomorphism types plus unmatched vertices. An unbalanced component precludes comparison. Otherwise choose one matching and convolve the local tables on $(k^\times)^3$, multiplying counts for choices with the same product and adding over alternatives. Here convolution means summing the products of the two counts over pairs whose determinant vectors multiply to a specified vector.

Let $U_i,V_i$ be the ordered source and target bases of mode $i$ obtained by concatenating the computed block bases, and $\pi$ the chosen block permutation from source order to target order. Write $a_{u,i}$ for the dimension of source block $u$ in mode $i$. Multiply the determinant index of the table in natural coordinates by
$$
 \det V_i\,(\det U_i)^{-1}
 (-1)^{\sum_{u<v,\ \pi(u)>\pi(v)} a_{u,i}a_{v,i}} .
$$
An interchange of two contiguous lists of basis vectors gives the indicated sign. On proper supports one can use volume one because of Section 1.

For each type with $m>1$ copies of dimensions $(a_1,a_2,a_3)$ convolve once more with the two terms
$$
 (1,1,1)\ \text{of weight } m!/2,\qquad
 ((-1)^{a_1},(-1)^{a_2},(-1)^{a_3})\ \text{of weight } m!/2 .
$$
Add the weights if the indices coincide. Indeed a transposition of two isomorphic blocks can be realized using any isomorphism on them and its inverse in the other direction. Those determinants cancel, leaving the displayed block sign in each mode, even for nonadjacent positions. Composition gives a bijection between assignments for two matchings. The sign depends only on the parity of their relative permutation for each type. This proves the formula, including in characteristic two. The volumes and signs can be applied after local convolution in the original convention with the first two offsets inverted.

## 4. Consequence for search

In odd characteristic the [bracket algorithm](Brackets.md) handles a pair whenever one member is a traceless matrix bracket of the specified type. If just one is recognized there are no comparisons. For other blocks one may use an ordered slice search. For the complexity statement here is a simple sufficient bound independent of implementation details. Choose a label axis of dimension $b$ in a concise block and enumerate at most $q^{b^2}$ invertible label maps. For each, solve the ordered matrix equations and count the fiber by the matrix algebra calculation below. The method is polynomial when $b=O(\sqrt{\log N})$ in dense input length $N$.

For fixed label map $f$ and matrix slices $A_i,B_i$ let $M$ consist of pairs $(g,h)$ with $hA_i=B(f e_i)g$. Let $R$ be the identity-label self algebra of the source, with radical $J$. If an invertible pair $P$ exists, $M=PR$, so $M/MJ$ is the regular right module of $R/J$. Compute this quotient and its matrix factors using [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495). In a factor $M_t(E)$ take an $E$-basis $v_1,\dots,v_t$ of the first diagonal matrix unit image on the quotient module. If the dimension differs from $t$, reject. The element $\sum_i v_i e_{1i}$ generates that component by multiplication by matrix units. Sum over components and lift to $P'$ in $M$. Then $P'R=M$ by nilpotence of $J$, so $P'$ must be invertible if any invertible pair exists. Check directly.

All choices now form $P'R^\times$ of size $q^{\dim J}\prod|\mathrm{GL}_t(E)|$. For a simple factor let $u,v$ be the composition multiplicities in the two natural mode modules. They are the sums over radical layers of the dimensions over $E$ of the first diagonal unit images. Its contribution to the pair of determinants ranges over $(z^u,z^v)$ for $z\in k^\times$, since each simple column contributes the norm of the field determinant and norms are onto. Units lift through the radical by a finite geometric series, so the factors vary independently. Translate the resulting group by the pair for $P'$ and divide the order by the group size for the common fiber count. With the specified label determinant this completes the calculation.

Thus the method is polynomial on arbitrary mixtures of the indicated bracket blocks and blocks with a sufficiently small mode. No bound on the number of copies or relative placement of the blocks is required. The general case reduces to controlling the remaining individual blocks. Even one such block can have all its mode dimensions large.


## 5. Removing a matrix factor

This is another way to shorten the residual calculation. Keep natural tensor coordinates. On a concise block $T$ compute the pair algebra of modes $i,j$ by solving
$$
 X^{(i)}T=Y^{(j)}T .
$$
The superscript indicates action in that mode. The product of pairs is $(X X',Y'Y)$. It is closed by the same movement argument as for the centroid. Projection to either component is injective, with the second reversing products. To compute the first projection use the row-space test of Section 2 on just mode $j$ after acting on $i$.

Suppose this **entire algebra** is $M_m(k)$ for $m>1$. Test this by finding explicit matrix units as in [Brackets](Brackets.md) or by finite algebra decomposition. Write $H_{uv},K_{uv}$ for the two components of those units. Choose bases for the images of $H_{11}$ and $K_{11}$ and transport them by $H_{u1}$ and $K_{1u}$ respectively for all $u$. These are bases of the full spaces by the matrix unit identities. In them the operators are $E_{uv}\otimes I$ and $E_{vu}\otimes I$. The equations for the diagonal units show that all off-diagonal blocks of $T$ vanish. Those for off-diagonal units equate all diagonal blocks. Thus $T$ is an identity array of side $m$ on the two designated modes times a smaller tensor $S$. This argument also shows the converse needed here. Once the two arrays have this form, any comparison of the smaller tensors extends by identities on the repeated coordinates.

Any comparison transports the full pair algebra by conjugation. Therefore split types must agree. In the chosen coordinates its induced algebra automorphism is conjugation by some $P\in\mathrm{GL}_m(k)$, by the matrix unit basis argument. The pair $(P,P^{-\mathsf T})$ on the repeated coordinates preserves the identity array. Remove it. The remaining maps commute with all the matrix units, hence are identity on the repeated coordinates times arbitrary maps on the multiplicity spaces. They give exactly a comparison of the two smaller tensors. Conversely all these choices work, with exactly $q-1$ representations of each resulting comparison. Indeed $P$ is determined up to a scalar and reciprocal changes to the two smaller maps absorb precisely that scalar.

For each smaller determinant vector $x$ with count $c$ and each $u\in k^\times$, keep the other coordinate and put
$$
 y_i=x_i^m u^{a_i},\qquad y_j=x_j^m u^{-a_j},
$$
where $a_i,a_j$ are the smaller dimensions. Include target-to-source basis volume ratios as in Section 3, meaning target volume divided by source volume. Add $c|\mathrm{GL}_m(k)|/(q-1)$ at this entry. After accumulating all terms divide every count by $q-1$. This preserves the correlations between the three determinants.

The smaller tensor is concise, since a missing support direction there would give missing directions in its expansion. A direct splitting would expand to a direct splitting of the original, so indecomposability is preserved too. At each such step the product of dimensions drops by a factor $m^2$. Thus the whole chain takes only logarithmically many calls before the remaining solver. For decision with prescribed determinants one may propagate supports of the tables instead of counts, querying every one of the constant number of determinant vectors at a terminal pair. Prescribing any vector reduces to special-linear TI by a target change with those three determinants in natural coordinates.

As an example, multiplying $a$ by $b$ rectangular matrices with $b$ by $c$ matrices gives three paired coordinates of sizes $a,b,c$. Each shared index of size greater than one can be removed. Indeed on the two modes sharing such an index, the slices on the other mode are an identity on that index times every elementary matrix on the remaining indices. In the pair equations comparison against each elementary matrix forces zero off-diagonal blocks on the remaining indices and identifies all diagonal blocks. The full pair algebra is exactly the matrix algebra on the shared index. Removing all shared indices leaves the scalar tensor. Independent dense basis changes do not affect this procedure.


## 6. Detecting truncated polynomial multiplication before any image search

There is a further polynomial stopping rule when the concise dimensions are $(d,d,d)$ with $d=s^e$, $s\ge2$. Consider
$$
 R=k[t_1,\ldots,t_e]/(t_1^s,\ldots,t_e^s).
$$
Allow arbitrary $s$ for $e=1$. For $e>1$ require $s$ a power of the characteristic. Independently rebased multiplication in $R$ can be recognized and counted directly from the centroid.

Let $\lambda$ extract the top monomial with all exponents $s-1$. The pairing $\lambda(xy)$ is nondegenerate because monomials pair with complementary monomials. Thus after reversing the output coordinate order, multiplication is the symmetric trilinear form $\lambda(xyz)$. For this form any pair algebra consists exactly of the two actions of multiplication by a common element. Indeed nondegeneracy gives $(Xx)y=x(Yy)$ on the argument spaces and substituting one gives the assertion. Thus the centroid is $R$ and has dimension $d$.

Test this dimension in the input. On the commutative centroid take the kernel $J$ of a $q$-power Frobenius iterate with exponent at least $d$. Require dimension $d-1$. In the model this gives the maximal ideal of elements of zero constant term. Compute $J^2$ and take lifts of a basis of $J/J^2$. This determines $e$, hence $s$. Require the indicated conditions on $e,s$, vanishing of the $s$th powers of the lifts, and independence of their $d$ monomials with exponents below $s$. In the model every such lift works. Indeed for multiple variables the power condition follows by Frobenius and for one variable by divisibility by $t$. Products of the generators span each $J^i/J^{i+1}$ by substitution of their linear classes, hence generate the algebra. Conversely passing these tests identifies the centroid with the displayed algebra.

On the three **argument** spaces of the trilinear form take the transposes of the natural centroid operators. Use the same ordered list of monomials on each. On each space pick a coordinate vector on which the top monomial acts nontrivially. The vectors obtained by applying the monomials to it form a basis. Indeed a nonzero annihilator ideal contains the top monomial. To see this, multiply any nonzero element by the monomial complementary to a term of least total degree, so all other terms vanish. In these three bases the form is $l(xyz)$ for one linear functional $l$, by moving centroid operators between the arguments. Conciseness makes $l(xy)$ nondegenerate. Solve for $u$ such that $l(ux)=\lambda(x)$ for every $x$. Multiplication by $u$ is injective by nondegeneracy of the top pairing, so $u$ is a unit. Change the first basis by it. This gives the desired standard form. If the three basis matrices are $P_i$ with columns in the input coordinates, the maps from standard to input in the bilinear convention are $P_1,P_2,P_3^{-\mathsf T}$, using the same output reversal on both standard tensors.

An ordinary self-comparison of multiplication is exactly
$$
 (a\sigma,b\sigma,ab\sigma),
 \qquad a,b\in R^\times,\quad \sigma\in\operatorname{Aut}_k R.
$$
Substitution of the identity in the two inputs forces the unit factors by bijectivity. Dividing them out gives the algebra automorphism. Its linear part on $J/J^2$ is any $D\in\mathrm{GL}_e(k)$, and each generator can have arbitrary additional image in $J^2$. The same power and generation argument proves this parametrization. On the associated graded the higher terms vanish. Elementary linear additions are unipotent on monomials by triangularity, and a diagonal scaling of one variable has determinant its scalar raised to the sum of the corresponding exponents, namely $d(s-1)/2$. These matrices generate the general linear group. Thus $\det\sigma=(\det D)^{d(s-1)/2}$. Multiplication by $a$ has determinant $a(0)^d$ by the same filtration.

Enumerate $a(0),b(0),\det D$ in $k^\times$. Each choice contributes exactly
$$
 q^{2(d-1)+e(d-e-1)}|\mathrm{GL}_e(k)|/(q-1)
$$
comparisons at the indicated triple, before frame offsets. This accounts for all comparisons, including the cases where several choices give the same triple.

## 7. A residual lower bound after all these operations

Take multiplication in
$$
 k[x,y]/(x^l,y^{l+1}),\qquad l\ge2,\qquad d=l(l+1).
$$
The top coefficient argument again gives conciseness and identifies every pair algebra and the centroid with this ring. It has no nontrivial idempotents since the zero-constant ideal is nilpotent and the quotient a field. It is commutative, so no split matrix step of size greater than one applies. The two generators of $J/J^2$ would require a square dimension in Section 6, but $l^2<d<(l+1)^2$. Also $d+1$ is not a square, so the bracket step does not apply.

In every mode the slice rank is $d$ and the codimension is $d^2-d$. On a self-comparison the remaining prefix method begins by trying all $q^d-1$ nonzero first images before any forced-slice test can apply. In the power basis starting with the identity, $(q-1)q^{d-1}$ such images are already genuine in the first input by multiplying it and the output by the same arbitrary unit. The dense length is polynomial in $d$ for fixed $q$. This disproves a universal polynomial bound on that search after all the stated preprocessing. The lower bound is specific to this procedure. It imposes no lower bound on other ways of using the algebra or ordinary TI.

