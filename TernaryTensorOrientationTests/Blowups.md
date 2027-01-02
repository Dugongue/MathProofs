# Odd symmetric substitutions for alternating matrix spaces

Let $Q=\langle Q_1,\ldots,Q_k\rangle\subseteq\operatorname{Hom}(U,U^*)$ consist of alternating matrices over $F=\mathbb F_3$, with $n=\dim U>0$. An ordinary blow-up of size $d$ is a $d$ by $d$ block matrix with blocks in $Q$. A symmetric substitution means that the coefficient matrices in $\sum_i S_i\otimes Q_i$ are symmetric. Equivalently the full matrix is alternating. Here **odd size** refers to the number of block rows. Its significance is that a congruence by $I_d\otimes g$ multiplies the Pfaffian by $\det(g)^d=\det(g)$.

## A criterion for every space

If there is no invertible ordinary blow-up, the answer is negative. Otherwise choose any one $P$ of size $d$, and let $R_{ab}$ be the blocks of its inverse. On $U\oplus U^*$ use projections $e,f$ in that order and the adjoint $\tau$ for the hyperbolic evaluation pairing. Form the algebra
$$
 A=\langle e,f,Q_i,R_{ab},R_{ab}^t\rangle,
$$
placing arrows in their indicated off-diagonal corners. It is $\tau$-stable since $Q_i^t=-Q_i$ and $e^\tau=f$. Let $\overline A=A/\operatorname{rad}A$, with its induced involution. In each simple matrix factor the images of $e,f$ have equal rank $r$, since $P$ and its inverse give mutually inverse maps between $d$ copies of the two corners. Involutions either exchange factors or fix a factor. On a fixed factor use the usual orthogonal, symplectic or unitary type over its center.

**Theorem.** The following conditions are equivalent.

1. There is an invertible odd symmetric substitution from $Q$.
2. There is an invertible alternating map $J:U\to U^*$ in $fAe$.
3. No fixed orthogonal factor of $\overline A$ has odd $r$.

These tests and constructions are deterministic polynomial time, including the production of a polynomial-size odd substitution when one exists. In particular the criterion is independent of the chosen invertible $P$.

### Necessity

An invertible matrix $X$ of size $b$ over $fAe$, viewed as a map of the underlying $b$ copies, still gives an invertible map of the two corners after quotienting. Indeed compose $d$ copies of $X$ with $b$ copies of $P^{-1}$, with the natural identifications of the copies. The result is an invertible element of the ambient endomorphisms in $M_{bd}(eAe)$. Its inverse belongs to this algebra by Cayley–Hamilton. Thus after quotienting $d$ copies of $X$ are invertible, which proves the assertion.

On a fixed orthogonal factor the two complementary spaces of dimension $r$ are totally isotropic since $e^\tau=f$. The pairing identifies the second with the dual of the first. Under this identification a skew-adjoint corner matrix on $b$ copies gives an alternating form of dimension $br$. It cannot be invertible for odd $b$ and odd $r$. Apply this to a symmetric substitution or to $J$.

### Constructing the skew map

On exchanged factors choose any invertible map from the first corner to the second on one factor and its negative adjoint on the other. On a fixed factor choose hyperbolic bases of the two complementary spaces. A skew-adjoint corner map corresponds to an alternating matrix in orthogonal type, a symmetric matrix in symplectic type, and a skew-Hermitian matrix in unitary type. This follows by writing the pairing with off-diagonal blocks $I,\epsilon I$, using conjugate transpose in the unitary case. Under condition 3 use standard two-dimensional alternating blocks, the identity, or a nonzero trace-zero scalar times the identity, respectively.

Lift the resulting element to $fAe$ and replace the lift $Z$ by $(Z-Z^\tau)/2$. Its image has not changed. An inverse between the quotient corners lifts to an inverse between the original corners since products differ from the corner identities by nilpotent radical elements. This gives $J$.

### Returning to linear substitutions

Span $fAe$ by paths, extending a linearly independent word basis until it stabilizes. The number of words retained and their lengths are $O(n^2)$ by the dimension bound. Write $J$ as a sum of terms $W-W^t$ with scalars absorbed into $W$, by antisymmetrization. Each path is of the form
$$
 Q_{i_0}R_1 Q_{i_1}\cdots R_t Q_{i_t},
$$
where each $R_j$ is a block of $P^{-1}$ or its transpose. Length-zero inverse lists give terms directly in $Q$.

For a term with $t>0$ write $W=XL^{-1}Y$. Use $t$ diagonal blocks in $L$, each $P$ or $P^t$ as appropriate. If the selected inverse block in position $j$ is $(a_j,b_j)$, put $-Q_{i_j}$ at position $(b_j,a_{j+1})$ in superdiagonal block $j$. All other off-diagonal entries are zero. Put $Q_{i_0}$ in block column $a_1$ of the first block of $X$, and $Q_{i_t}$ in block row $b_t$ of the last block of $Y$. Inversion of the upper triangular block matrix gives the claimed path.

Use one central copy with the direct terms and attach for each such path the invertible block and coupling
$$
 D=\begin{pmatrix}0&L\\-L^t&0\end{pmatrix},\qquad B=[Y^t,\ X].
$$
In the full alternating matrix put $B$ above and $-B^t$ below the diagonal. The central Schur complement gains
$$
 BD^{-1}B^t=XL^{-1}Y-Y^t L^{-t}X^t.
$$
Different attached blocks have zero mutual coupling. The complement is $J$, so the whole matrix is invertible. Every small block belongs to $Q$, and the total number of copies is $1+2d\sum t$, odd and polynomial for polynomial $d$. This proves the equivalence.

The initial ordinary full-rank test and witness follow from [Ivanyos, Qiao and Subrahmanyam](https://arxiv.org/abs/1512.03531), using an extension and then its regular representation over the fixed base. The finite algebra and involution steps use [Ivanyos and Qiao, Theorem 18 and Section 3.5.2](https://arxiv.org/pdf/1708.03495#page=18). The deterministic cost polynomial in the characteristic is sufficient here. The next section details how to make the choice of coefficients independent of a change of the physical basis.

### A short sufficient condition

Suppose $n$ is even and $\dim\sum_i Q_i V>\dim V$ for every nonzero proper subspace over the algebraic closure, with $\sum_iQ_iU=U^*$. The noncommutative rank theorem supplies $P$. A subspace $V$ invariant under all $R_{ab}Q_i$ satisfies, with $W=\sum_iQ_iV$,
$$
 P V^d\subseteq W^d,\qquad P^{-1}W^d\subseteq V^d.
$$
These imply equality of dimensions. Hence the action over the algebraic closure is irreducible, so Burnside's theorem gives the whole endomorphism algebra there and therefore over the base by dimension. Then $fAe$ contains $\sum_iQ_i\operatorname{End}(U)=\operatorname{Hom}(U,U^*)$. Condition 2 follows.

## Choosing coefficients from an ordered tuple

For a reduction using both inputs together, any source witness is sufficient. For a separate map on each input we justify the extra naturality needed. The following is a rank-based implementation of the blow-up method of [Ivanyos, Qiao and Subrahmanyam](https://arxiv.org/abs/1512.03531). In particular no coordinate minor chosen in the physical space becomes part of the output coefficients.

Fix a common extension $K/F$ of polynomial size greater than $16n^7+2$ and deterministic field presentations and orders. We construct the same ordinary blow-up coefficients on ordered tuples related by simultaneous invertible left and right changes. Start with the zero matrix at size one. At size $d\le2n$ suppose the current $A_0$ has rank $rd<nd$. Put $\mathcal B=M_d(K)\otimes Q_K$. Compute
$$
 W_0=0,\qquad W_{j+1}=\mathcal B A_0^{-1} W_j,
$$
where inverse denotes preimage and multiplication denotes span. If the sequence stabilizes within the image of $A_0$, its preimage has dimension $\dim W_j+\dim\ker A_0$ and is mapped into $W_j$ by every member of $\mathcal B$. This prevents any full blow-up, by taking further copies and reordering common multiples of sizes.

Otherwise take the first escape at $\ell\le nd$. There is a word $B_\ell A_0^{-1}\cdots B_1\ker A_0$ escaping the image, with $B_i$ from the ordered list of elementary blocks of the tuple. Indeed preimages distribute over nonempty sums of subspaces inside the image. Fix the first possible letter successively by testing the remaining suffix with the full space. All intermediate subspaces before the last step are within the image by minimality. Moreover a starting vector can be chosen with escaping final value, independent of choices of intermediate preimages for that vector, because a difference would give a shorter escape.

On $\ell$ copies add to the block diagonal of $A_0$ a cyclic shift with successive blocks $zB_1,\ldots,zB_\ell$. Its generic rank is strictly larger than $\ell rd$. Otherwise every constant kernel vector lifts to a formal power series kernel vector by solving on a minor invertible at zero with free coordinates fixed. Starting with the escaping vector in the first copy, the coefficient equations around the cycle contradict escape. Specialize to the first field element giving increased rank, by the degree bound on minors. The new size is at most $4n^3$.

Here are details for rounding rank at any current size $b\le4n^3$. Let $L/K$ be the degree $b$ field with Frobenius $\sigma$ and fixed basis $c_i$. On $L$ use the matrices $c_i\sigma^j Y^j$ for $0\le j<b$, with $c_i$ acting by multiplication. They are a basis of $M_b(K(Y))$ over $K(Y)$ by independence of distinct automorphisms. Their span over $K(Y^b)$ is a division algebra. Products stay in the span, and after clearing central denominators the lowest nonzero coefficient of any nonzero sum is a nonzero field multiplication followed by an automorphism. Thus it is invertible over $K(Y)$, and finite dimensionality over the center gives an inverse in the span.

Express the current blow-up using this ordered basis and the original ordered tuple, retaining its explicit coefficients. Replace each scalar coefficient successively by the first constant of $K$ retaining at least current rank over $K(Y)$. A nonzero minor has degree at most $nb$ in this coefficient. After replacements, elimination over the division algebra makes the rank a multiple of $b$. Specialize $Y$ preserving that rank, using the bound $nb^2$ on minor degrees. During replacement the original coefficients are combinations of powers $Y^{-j}$, so rational degrees and rank computations remain polynomial. Thus rounding raises the normalized rank to at least its ceiling.

While $b>2n$ delete the last block row and column and round again. From rank $rb$ this loses at most $2n$ before rounding, and $(rb-2n)/(b-1)>r-1$ for $r\ge1$. Thus the normalized integral rank is retained. Each escape followed by rounding and shrinking increases it by at least one. There are at most $n$ increases. Regular representation of $K$ yields an ordinary full blow-up over $F$. All field constructions have polynomial cost in fixed characteristic, using [deterministic irreducible polynomial construction](https://shoup.net/papers/detirred.pdf).

Every word, specialization and rank choice above is invariant under simultaneous left and right changes, and deletion acts only on block indices. In particular under congruence the resulting inverse blocks transform contragrediently. On the hyperbolic algebra choose a basis by the first independent paths in a fixed order, extending retained paths by generators. Its multiplication, involution and corner tables are identical under congruence. Carry out the skew-map construction deterministically on these tables, using the faithful left regular representation if needed, and return to the chosen path basis. Consequently one obtains a congruence-covariant invertible alternating $J$ for each passing ordered tuple.

## Application to one determinant

Suppose the tested role has an intrinsically recovered or marked family of alternating forms. Suppose there is a polynomial list of ordered tuples of such forms transported as a set by every comparison, and at least one tuple passes the criterion. Color each tuple by the Pfaffian of its constructed $J$, with zero for failures. The color changes by exactly the tested determinant under transport since the Pfaffian of $g^tJg$ is $\det(g)\operatorname{Pf}(J)$. Encode the tuple list by its split coordinate algebra with the evaluation forms at each position and the color vector. Use separate lists for different lengths and omit duplicate tuples. Thus every positive-determinant comparison extends, and the nonzero color forces every extension to have positive determinant. The original data remain present. This gives a separate construction per object and a single ordinary comparison. For negative determinant reverse target colors. No full lists of substitutions are needed.

For a $k$-dimensional space one may use all ordered bases when $k^2=O(\log N)$. When $k=O(\log N)$ one can instead use all tuples of any fixed length if some such tuple passes. These bounds concern the size of the lists, not the size of a blow-up. In the pairwise version simply take one passing source tuple and pin it in turn to each listed target candidate, evaluating the **same** source substitution on that candidate and testing the Pfaffian ratio. Use [ordinary disjunction](Labels.md). The pairwise version even permits a list with extra target candidates, provided it covers the true images. This second argument is independent of the invariant choices in the preceding section.

## A family invisible to scalar Pfaffians

Use four variables $t,x,y,z$. Expand the noncommutative polynomial
$$
 [x,y]^2+[x,z]^2=\sum_{j=1}^8\epsilon_j a_j b_j c_j d_j
$$
into signed words. Build a $25$ by $25$ linear pencil $A$ with leading block the direct sum of eight blocks
$$
 \begin{pmatrix}t&-b_j&0\\0&t&-c_j\\0&0&t\end{pmatrix}.
$$
Use last column $(0,0,d_j)^t$ on each block, last row $(\epsilon_j a_j,0,0)$ and bottom corner zero. For commuting scalar inputs with $t\ne0$ the Schur complement vanishes by commutativity. The determinant is therefore identically zero, including at $t=0$, as a polynomial identity.

Take the alternating pencil with blocks $0,A,-A^t,0$ in row-major order. Substitute symmetric matrices of size three:
$$
 t=I,\quad x=\operatorname{diag}(0,1,2),\quad
 y=E_{12}+E_{21},\quad z=E_{23}+E_{32}.
$$
The Schur complement of the leading blocks in the evaluated $A$ is the negative of the displayed commutator polynomial, whose value is $\operatorname{diag}(-1,-2,-1)$. Hence this odd symmetric substitution is invertible. With $h$ identical diagonal copies sharing the variables, every scalar combination over the algebraic closure has corank at least $2h$, and the same substitution still works.

For even $h$ every space-preserving congruence has positive determinant. Indeed in copy-major frames every nonsingular substitution of this same size has Pfaffian an $h$-th power, hence one over $F$. The fixed reordering factor cancels in ratios. For odd $h$ negating the first 25 coordinates of each copy preserves the space and has negative determinant.

To realize this on raw tensors use the [exterior quotient construction](../OneSignTensorComparison/SymbolicPencils.md). In $U\otimes U$ put the annihilator of the pencil within $\Lambda^2 U$ and take the bilinear quotient by that subspace. To identify the second input with the first after rebasing, solve for maps $m$ on the second input making the kernel vanish in the symmetric square after applying $1\otimes m$. In the displayed coordinates every nonzero $u$ admits an independent $v$ with $Q_i(u,v)=0$ for all $i$, since there are at most four equations. Then $u m(v)=v m(u)$ in the symmetric algebra, forcing $m(u)$ proportional to $u$. Thus the solutions form just the scalar line and any nonzero choice recovers the same alternating space by annihilation. This gives an unmarked example with all scalar combinations singular. The example distinguishes the test from a scalar Pfaffian test, without implying separation of complexity classes.
