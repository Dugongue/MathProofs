# An unmarked family with growing radical at every large prime side

The [layer theorem](Layers.md) applies to the following family of unmarked cubes over every finite field. The side $n$ can be any integer at least $192$, including every prime in this range. All three determinant coordinates can be prescribed in a single ordinary tensor comparison, even when $n$ divides the multiplicative group order. Every individual contraction is singular in every mode and all three pair adjoints are scalar, over every extension field. The recovered small slice space has an ordered endomorphism algebra of dimension tending to infinity.

The construction uses the shifted rectangular blocks of [Flags, Section 5](Flags.md). The multiplicities, the nilpotent actions, and the use of maximum deficiency allow growing radical length and growing quotient dimensions together.

## 1. The slices

Put $m=\lfloor\sqrt{n/3}\rfloor$ and $s=n-2m^2-2m-1$. Thus $m\ge8$, $s\ge m^2-2m-1\ge8$. Use the following row of spaces for each block, with the position index first and multiplicity index second.

| Block | Input | Output |
|---|---|---|
| $A$ | $k^{m+1}\otimes k^m$ | $k^m\otimes k^m$ |
| $C$ | $k^{s+1}$ | $k^s$ |
| $B$ | $k^m\otimes k^{m+1}$ | $k^{m+1}\otimes k^{m+1}$ |

Write $X_0,Y_0$ for the sums on $A,C$ and $X_1,Y_1$ for the spaces on $B$. Thus total input $X$ and output $Y$ have dimension $n$.

For $r\ge2$ let $D_0,D_1:k^{r+1}\to k^r$ delete the last and first position respectively, and let $E$ be the rectangular matrix with sole one at position $(1,1)$. Use the appropriate $r$ on each block. With $J_t$ the single nilpotent Jordan block of size $t$, take the following independently supported matrices.

* On $A$ take $D_i\otimes I_m,D_i\otimes J_m$ for $i=0,1$.
* On $C$ take $D_0,D_1$.
* On $B$ take $D_i^t\otimes I_{m+1},D_i^t\otimes J_{m+1}$ for $i=0,1$.

Add **one** diagonal block matrix with entries $E\otimes I_m,E,E^t\otimes I_{m+1}$ respectively. Call the resulting span $W$. The eleven displayed generators are independent by their positions and multiplicity matrices.

In the block from $X_1$ to $Y_0$ allow row and column positions only in $\{2,4,6\}$, with all multiplicity indices. Take any $(n-11)$-space $S$ of these matrices containing all maps supported at row position two in both output blocks and column position two in the input block. This is possible since
$$
 (m+1)^2\le n-11\le 9(m+1)^2
$$
by $3m^2\le n<3(m+1)^2$. Take the tensor to be the inclusion of $V=W\oplus S$ into $\operatorname{Hom}(X,Y)$. No choice of basis in any of the three spaces is prescribed to the comparison.

The slices have no common input kernel and their images span $Y$, by the two deletions and the two inclusions. Thus the tensor is concise. Each slice sends $X_0$ into $Y_0$ of smaller dimension. A contraction at a fixed input or output covector has rank at most $11+3(m+1)<n$ by separating the contributions of $W$ and $S$. This proves all the singularity assertions.

## 2. Intrinsic recovery

The deficiency of $U\subseteq X$ is $\dim U-\dim VU$, where $VU$ is the span of the joint images. The **unique** subspace of maximum deficiency is $X_0$, with deficiency $m+1$.

For a deletion pair of multiplicity $t$, each deletion has kernel dimension $t$. Deficiency $t$ requires both end position spaces in the subspace and equality of its two deletion images. Starting from the full first position space, matching the two images then forces the second position space, and so on. In detail, a vector mapping by deletion of the first position to a given vector supported at position $i$ is that vector at position $i+1$ plus an arbitrary first-position vector, which can be subtracted. Thus equality requires the whole input block. For the two inclusions a nonzero subspace strictly increases dimension in the joint image, since the first occupied position differs between the two images.

Apply the deletion bounds to the projections of $U$ on $A,C$ and the inclusion bound to its projection on $B$. The images for these three pairs are independently available in disjoint output blocks, and the sum of projection dimensions is at least $\dim U$. Hence equality at $m+1$ needs zero projection on $B$, both other projections full and their dimensions summing to $\dim U$. This yields exactly $X_0$, which attains the bound even for the full slice space. The argument works over all extensions.

Use [Ivanyos, Qiao and Subrahmanyam, Theorem 1.5 and its proof](https://arxiv.org/pdf/1512.03531#page=15) to obtain a subspace of maximum deficiency. The algorithm supplies a matching blow-up rank certificate and shrunk subspace. If necessary work over an extension large enough for the polynomial field-size bound, obtainable by enumeration when the base field is small. Uniqueness gives descent by reduced echelon coordinates. Recover $Y_0=VX_0$. The slices killing $X_0$ with image in $Y_0$ form precisely $S$, since the diagonal restrictions of $W$ together determine its coefficients.

Consider all triples $p,q,D$ satisfying
$$
 qM-Mp=D(M),\qquad M\in V,\quad D\in\operatorname{End}(V).
$$
Both $p,q$ are block diagonal on the three displayed blocks. To see this, use a generator supported on a single block. A right off-diagonal block gives the compositions with $p$ in the corresponding block row, and a left off-diagonal block gives compositions with $q$ in the corresponding block column. They do not cancel at an off-diagonal position. Outside $S$ these compositions vanish, and the common kernels are zero and joint images full on each block. In the positions of $S$, both deletions of the relevant block of $p$ must have row support in $\{2,4,6\}$. This forces zero because the set has no consecutive positions and omits the endpoints. The same argument on columns against the two inclusions forces the corresponding blocks of $q$ to vanish.

Thus every $D$ preserves $W$ and $S$. The projection onto $S$ along $W$ occurs by taking $p,q$ to be the projections onto $X_0,Y_0$. Hence $W$ is the unique complement invariant under all these $D$. Solve linear equations for a projection with image in $S$, identity on $S$, commuting with every $D$. Its kernel recovers $W$. Indeed commuting with the displayed projection forces it to vanish on $W$. All data are intrinsic. For a source in this family any failure of the required tests on an arbitrary target rules out comparison, since an isomorphic target has all these properties.

## 3. The two algebras and the idealizers

The ordered endomorphisms $qM=Mp$ for $M\in W$ are block diagonal by the same argument with zero right side. On a deletion pair of multiplicity $t$ the overlapping block rows imply the same multiplicity matrix on every position in input and output. Explicitly the first $r$ block rows of $p$ are $[q\ 0]$ and the last $r$ are $[0\ q]$. Equality on the overlap makes all off-diagonals zero and the diagonal constant. Use transposition for inclusions. The extra generators with $J_t$ require the multiplicity matrices to commute with it, hence to be polynomials in it by cyclicity. The combined endpoint matrix adds no condition. Thus
$$
 R(W)\cong k[J_m]\times k\times k[J_{m+1}].
$$
Its dimension is $2m+2$ and its semisimple quotient has dimension three. Its radical has nilpotence index $m+1$. The nonzero deeper layers on the repeated blocks have position dimensions growing with $m$. The radical consequence of [Layers, Section 4](Layers.md) therefore gives the asserted one-query reduction.

For ordered endomorphisms of all slices, the complete rectangle at position two forces all multiplicity matrices to be one common scalar. Indeed if $P M=M Q$ for every rectangular matrix $M$, applying this to each matrix unit gives scalar matrices with equal scalars. This verifies one pair adjoint.

For the other two consider the right and left idealizers of $V$. These give the remaining pair adjoints because the slice inclusion is injective. If $Vp\subseteq V$, then $p$ is block diagonal by Section 2 with $q=0$. Products of a single-block generator with $p$ cannot involve the combined endpoint generator, since on another block its endpoint is independent of the separate generators. On a deletion block the first $r$ block rows of $p$ therefore have coefficients $P,Q$ in positions $(i,i+1)$, and its last $r$ block rows have coefficients $P',Q'$ in the corresponding positions in their own numbering. Overlap forces $P=Q'$ and $Q=P'=0$. Thus $p$ acts by a constant multiplicity matrix in the span of $I,J_t$ on repeated positions, or by a scalar on $C$. On the inclusion block use the inclusion with zero last row, which excludes the other shift in its product with $p$, giving the same conclusion. On each repeated block multiplication also by the $J_t$ generator forces the coefficient of $J_t$ in this multiplicity matrix to vanish since $I,J_t,J_t^2$ are independent. The combined endpoint generator equates the three scalars. For the left idealizer transpose the single-block calculations, interchanging deletions and inclusions and replacing $J_t$ by its transpose. This proves the remaining claims, including geometric scalarity.
