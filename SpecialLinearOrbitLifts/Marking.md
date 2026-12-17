# Marking algebraic summands with an ordinary tensor oracle

Work over $K=\mathbb Q(i)$ in the binary bit model, with **complex** changes of basis. TI means ordinary three-tensor isomorphism with labelled modes. Write SL for the corresponding special-linear decision problem.

**Theorem.** Fix $h\ge0$. Consider cubes of side $n$ with an essentially unique minimal decomposition into $r$ simple tensors. Assume each of the three lists of factor lines contains a projective frame. Assume the geometric summands are given as a finite étale list over $K$, as specified below. There is a deterministic polynomial-time Turing reduction from SL to TI in either of the following cases.

* All summands are individually defined over $K$.
* The permutation group induced on the summands by the ordinary stabilizer has a base of size at most $h$. This means some $h$ or fewer labels have trivial pointwise stabilizer in the permutation group. No base need be supplied.

In the second case the queries can all be made in parallel. The oracle receives only tensors over $K$. The method computes the entire coset of determinant products. It also covers the case of no ordinary transporter, with empty coset.

**Raw input consequence.** For $n+3\le r\le\lfloor4n/3\rfloor$, on general sums of $r$ simple tensors the second reduction works with $h=0$ directly from tensor entries. Both inputs are promised to be in the open family described in §4. Thus the excess $r-n$ can grow linearly. The [star method](../ComplexSpecialLinearTensorOrbits/Star.md) gives an oracle-free algorithm for fixed positive excess on its own class. This theorem trades oracle calls for a wider range of ranks.

## 1. What a matching determines

Let $T=\sum_i t_i$ and $U=\sum_j u_j$ be the two decompositions. Minimality implies that the $t_i$ are linearly independent, since otherwise one could eliminate a term by changing coefficients. The same holds in the target. Every ordinary transporter matches the summands exactly by uniqueness. A frame in projective dimension $n-1$ consists of $n+1$ lines, any $n$ independent. A map fixing each such line is scalar by diagonalizing in the first $n$ lines and using the last one.

Consequently a realizable permutation determines each of the three projectivities uniquely. With representatives $A,B,C$ of these projectivities compute $\lambda$ from $(A,B,C)T=\lambda U$. All transporters inducing that match have determinant product
$$
 d=\det A\det B\det C/\lambda^n .
$$
The SL test is whether one occurs among these values. Indeed if the product is one, choose scalar corrections making each determinant one. Their product is an $n$th root of unity and can be cancelled in one factor without affecting determinants.

Compare the use of a full matrix algebra in [Random tensor isomorphism, §3](../AverageTensorIsomorphism/README.md), building on [Ganz, §10.4](https://hexagonmath.org/pdf/2612.00981v1#page=76). Here the three projective maps come from linear equations after matching labels. We need neither canonical bases nor a probability estimate. The determinant product plays the role of the remaining scalar label of §6 there.

## 2. Realizing a partial match over a small field

A finite étale list consists of a squarefree polynomial of degree $r$ over $K$ and tensor entries in its quotient algebra, whose evaluations at the roots are the summands. A split list can equivalently be given explicitly. For any fixed number of source and target slots, take the tensor product of their list algebras. This represents all ordered tuples, with repetitions if desired. Split it into fields by factoring the characteristic polynomial of a separating element. Such an element is found among linear combinations of the slot generators with coefficients $1,s,s^2,\ldots$ by trying successive integers, testing squarefreeness. Each pair of distinct tuples excludes at most the number of slots in trials. A power basis then converts every entry to a polynomial in the separator. Factorization uses [polynomial-time number field algorithms](https://doi.org/10.1137/0214015).

In a field factor $E$, require that specified distinct labels $i_a$ go to distinct $j_a$. Compare the simultaneous pairs
$$
 \left(T,\sum_a a\,t_{i_a}\right),\qquad
 \left(U,\sum_a a\,u_{j_a}\right)
$$
with $a$ starting at one. By independence and uniqueness this is exactly the required test. In the split case any number of matches can be imposed this way over $K$.

Here is why one ordinary TI query over $K$ suffices per field factor. Regard $E^n$ as a $K$-space in each mode and include multiplication by the specified primitive element as an endomorphism in each. Send any coefficient $z$ to the element of $E^{\otimes_K 3}$ which has value $\sigma(z)$ on equal embeddings $(\sigma,\sigma,\sigma)$ and zero elsewhere. Concretely multiply $z\otimes1\otimes1$ by the two equality idempotents on slots 1,2 and 2,3. For primitive polynomial $f$ the equality idempotent is
$$
 \frac{f(X)-f(Y)}{X-Y}\, f'(X)^{-1}
$$
in the two-slot algebra, with divided difference taken before reduction. This constructs the two tensors over $K$.

Over the complex numbers commuting with the prescribed endomorphisms forces the maps to preserve every embedding block. Hence the test is the conjunction of the tests at all embeddings. They have the same truth value since a field isomorphism between the embedded number fields over $K$ extends to an automorphism of $\mathbb C$. Thus the query answers every tuple in the field factor. Use the [Futorny–Grochow–Sergeichuk tensor system reduction](https://arxiv.org/abs/1810.09219) for this fixed diagram of three spaces, three endomorphisms and two order-three tensors. Its block constructions use ground-field entries and identity and zero blocks, with polynomial size for a fixed diagram. Apply its equivalence over $\mathbb C$ to the output constructed over $K$.

## 3. Recovering the character coset

In the split case first test ordinary equivalence, then extend the empty matching greedily by successful tests to obtain one full match. For the source against itself, fix the first $j$ labels in turn and find one extension for every possible image of label $j+1$. Collect these permutations for all $0\le j<r$. They generate the group by successive removal of coset representatives along the point stabilizer chain. Solve the projective linear equations and apply §1 to each. More explicitly, impose that each matrix send the corresponding source lines into the matched target lines. The solution space in each mode is one-dimensional even allowing singular matrices, by composing with a known-to-exist inverse and using the frame argument. The stabilizer values form a finite subgroup of $K^*$ since they factor through a finite permutation group. They therefore lie among the four Gaussian units. Multiply the subgroup generated by the collected values by the value of the initial match.

In the bounded-base case try all source tuples of lengths through $h$ and corresponding target tuples. For each successful match determine the entire relation of possible additional pairs by §2, with at most $2h+2$ slots. Repeated labels simply require consistency. Retain the tuple match exactly when the relation is the graph of a bijection. It then specifies a unique full permutation, since success already guarantees existence. Every realizable permutation occurs by restricting it to a base. This procedure also detects the lack of such a base on testing a tensor against itself.

For clarity, the graph test does not require choosing individual complex roots. Over the field $E$ of the tuple, form the two additional slot algebras by scalar extension. The successful field factors of their product give an idempotent mask by the Chinese remainder theorem. Trace over either extra slot must give the constant one on the other, since on geometric points trace sums the zero-one indicators. For a retained graph impose the line equations over $E$ by multiplying by that mask and equating coordinates in the product algebra. One can use all columns of each one-mode flattening of a simple term as line generators and wedge their images with all corresponding target columns. This gives precisely the linear systems above. Compute $d$ in $E$ and collect the roots of the characteristic polynomial of multiplication by $d$ for every retained field factor. Testing whether one occurs just requires polynomial evaluation.

All slot algebras have polynomial dimension for fixed $h$. The arithmetic uses a bounded number of stages of linear systems, determinants, polynomial factorization and polynomially bounded powers on polynomial-bit data. Power tables can be computed as powers of multiplication matrices, with polynomial bit lengths by clearing common denominators and bounding matrix products. Linear systems have polynomial bit bounds by minors. The split greedy tests always rebuild markings from the original list. No tower of fields containing a growing number of selected roots is needed.

## 4. General overcomplete cubes without supplied decompositions

Write the factors as $a_i,b_i,c_i$ and slices in the last direction as $T_j$. Require each list to be in linear general position, the first list to have trivial projective set symmetry, all $c_{i1}\ne0$, and $T_1$ invertible. For $A_j=T_1^{-1}T_j$, $j>1$, require every commutator of distinct matrices to have rank $2(r-n)$ and the sum of image spaces for any two pairs sharing exactly one index to have dimension $3(r-n)$. These are the maximal dimensions here, by the commuting extension equations. By [Koiran, Theorems 1 and 30 and §6](https://arxiv.org/abs/2404.07801), these commutator conditions hold generically in the stated range and give uniqueness and the commuting extension construction. The rank also follows from any one commutator once the promise holds.

For the symmetry condition, fix a nonidentity permutation moving label $i$. Choose $n+1$ indices excluding $i$ and its preimage. The projectivity matching those frames is independent of the coordinates of point $i$. It cannot take a varying $i$ to its fixed prescribed image. Thus the symmetry cuts out a proper closed condition on the frame locus. Excluding finitely many such conditions proves genericity and yields the empty base.

Here are the arithmetic details for nonsplit summands. The rational-decomposition hypothesis in Koiran's Theorem 31 requires care. Up to simultaneous diagonalization, use steps 1 and 2 of Algorithm 2 and the linear systems of [On the uniqueness and computation of commuting extensions, §4](https://arxiv.org/abs/2401.01302). An extension exists over the complex numbers by the decomposition. The basis choice for the first upper-right block is a basis of an intersection of commutator images defined over $K$. The complex extension can be conjugated on the added coordinates to have that basis. The remaining uniquely determined blocks are obtained by linear systems over $K$, so the construction descends. The polynomial bit bound for these stages applies unchanged to Gaussian rationals by using pairs of rational coordinates. In the many-matrix construction the triple systems reuse the same initial basis, without iterated extension of the ground field.

Denote the resulting commuting matrices of size $r$ by $Z_j$. They are simultaneously diagonalizable over $\mathbb C$ with distinct joint eigenvalue tuples by Koiran's extension uniqueness and the distinct normalized third factors. Form $M=\sum_{j=2}^n s^{j-2}Z_j$ with simple spectrum by the same separating search as in §2, trying at most $1+(n-2)\binom r2$ integers. In the algebra of its characteristic polynomial $f$ use the projector
$$
 P(X)=\operatorname{adj}(XI-M)/f'(X).
$$
At each root this is the corresponding rank-one spectral projector by diagonalization. The slices of the associated term are
$$
 T_1 P(X)_{[n],[n]},\qquad
 T_1 (Z_jP(X))_{[n],[n]}\quad (j>1),
$$
where brackets take the leading square block. Their sum over roots gives the original slices. Each term is simple since $Z_jP$ is proportional to $P$, and none vanishes by minimality. This is precisely the input to §2, obtained by polynomial-size determinant and linear operations. No rational eigenvectors were assumed.

## 5. Signed paths inside one ordinary orbit

For every $N\ge4$ use the integral cube $X_N$ whose three factor lists are the columns of
$$
 [I\mid-\mathbf1],\quad [I\mid-\mathbf1],\quad
 [(N+1)I\mid-(1,2,\ldots,N)^t].
$$
All three are frames. By [the first overcomplete cube formula, §6](../ComplexSpecialLinearTensorOrbits/Star.md), a stabilizer permutation must preserve the line of $(1,2,\ldots,N+1)^t$. Positivity and the maximum entry force the multiplier to be one, and distinctness forces the identity. Hence every stabilizer has determinant product one. For any square $R$ of size $N$,
$$
 (R,I,I)X_N\sim_{\rm SL} X_N\quad\Longleftrightarrow\quad\det R=1 .
$$
For invertible $R$ this follows by the stabilizer coset. For singular $R$ the first flattening drops rank since the cube has full first support by the paired-column independence in the cited formula.

Take the layered signed permutations of [Signed paths, §1](../SignedPathCanonization/README.md). Write $D$ for the strictly block lower triangular adjacency matrix with entries $\sigma_{i,j}$ at row $(i,\pi_i(j))$, column $(i-1,j)$. Let $e$ pick the free start and $L$ sum all final coordinates. Use the bordered matrix
$$
 R=\begin{pmatrix}I-D&e\\-L&0\end{pmatrix},
$$
padding by identity to side at least four. Its determinant is $L(I-D)^{-1}e$ by the Schur complement. The finite geometric series follows the unique path from the free start, giving exactly its sign, regardless of endpoint. Thus the transformed cubes are affine linear in the signed adjacency entries and always in one ordinary orbit. The two signs occupy different special-linear orbits.

In particular use a single rail up to position $i$ with signs $1-2y_j$. The comparison reports whether the $i$th coordinate of $x$ stays unchanged under the mate involution $J$ in [Local canonization, §1](../LocalCanonizationAndGuardedProducts/README.md), since the displacement there is the binary prefix sum. This realizes the sign predicate itself. It does not transfer a selector lower bound to unrestricted TI.

The open issue in [Question 1.9](https://arxiv.org/abs/2306.03135) remains for unrestricted inputs. The marking proof relies on an accessible intrinsic finite list and control of its permutation action.
