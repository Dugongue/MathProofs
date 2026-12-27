# One residue field and one constrained mode suffice over the ternary field

Over $k=\mathbb F_3$, unrestricted special-linear three-tensor isomorphism reduces by at most seven nonadaptive tests to the following problem.

> Given multiplication tensors of even-dimensional commutative local $k$-algebras with residue field $k$, decide ordinary equivalence with determinant one required on the first map alone.

The algebras are graded, generated in degree one, and have radical $J$ with $J^3=0$ and $\operatorname{Ann}(J)=J^2\ne0$. Their dimensions are linear in the sum of the input dimensions. All three determinants of every multiplication transporter between the constructed tables are equal. Thus the target is also a restriction of special-linear isomorphism. The reduction is an equivalence under constant-query polynomial-time Turing reductions.

This replaces the six quotient vertices of *Every determinant character in a connected algebra with radical cube zero* by one. We use a symmetric variant of the construction in the companion note on permutation parity. Each marker has dimension one, and the subspace used to recover the input has codimension at most four. The optional square below controls parity without introducing another determinant sign.

## Characters and supports

The determinant triples of transporters form either the empty set or an affine subspace of $\{1,-1\}^3$ viewed as a vector space over $\mathbb F_2$. It contains the identity precisely when each nonempty product of determinant signs attains $+1$, by separation of a point from an affine subspace.

First restrict each tensor to its three minimal supporting spaces, the images of the flattenings into the respective modes. Different dimensions exclude isomorphism. Every transporter restricts, and every support transporter extends. A mode with a nonempty complement supplies either sign independently. Retain the original basis in every full mode. Thus only characters supported on full modes need testing. If no mode is full, ask for both signs of any one character on the concise restrictions and take the disjunction. Zero tensors are immediate. These rules use at most seven tests. Asking for both signs of all relevant characters recovers the entire coset in at most fourteen tests.

Permute a selected mode to the output and dualize the other two spaces. Inverse determinant equals determinant. For a nonzero concise $T:U\times V\to W$ and transporters $hT=T'(f-,g-)$ we must read
$$
(\det f)^a(\det g)^b\det h,\qquad a,b\in\{0,1\}.
$$

## Symmetric product with at most four markers

Assign $1+a$ indices to $U$ and $1+b$ to $V$. Write $D_i$ for the corresponding side, $d_i=\dim D_i$ and $w=\dim W$. Choose spaces $Y_i$ with dimensions $y_i$ satisfying
$$
y_i>w+4+\sum_{j<i}y_j,\qquad y_i\equiv 1+d_i\pmod 2.
$$
Use the least choices. Since there are at most four indices these dimensions are $O(w+1)$. Put
$$
S=U\oplus V\oplus\bigoplus_iY_i,\quad
M=S\oplus\bigoplus_i k x_i,\qquad
N=W\oplus\bigoplus_i (D_i\oplus Y_i)_{\rm out}.
$$
Each output copy is separate. Write $p_i:S\to D_i\oplus Y_i$ for coordinate projection. On $M$ prescribe a symmetric bilinear product with $uv=T(u,v)$ and $s x_i=p_i(s)$ in the indicated output. All other products are zero unless forced by symmetry. Use the unital algebra $k\oplus M\oplus N$ with $N$ killing $M\oplus N$. If the dimension is odd, enlarge $N$ by a line and set $x_1^2$ to its basis element.

Triple radical products vanish, giving associativity. The radical square is $N$ since the original outputs span $W$. The common radical of the pairing on $M$ is zero, first by testing against the $Y_i$ and then against the $x_i$. This proves the annihilator assertion.

## Recovering the original map

An isomorphism induces maps on $M=J/J^2$ and $N=J^2$ respecting the product. Their determinants multiply to the algebra determinant. Neither a splitting nor any labels are required by the test.

The elements of $M$ of multiplication rank at most $w+4$ are exactly $S$. A nonzero marker component has rank at least $y_i$ by restricting to $Y_i$. Conversely the products of a fixed $s\in S$ lie in $W$ plus at most four directions. The restricted product has image span $W$ and radical $R=\bigoplus_i Y_i$ by conciseness. The pairing $R\times(M/S)\to N$ is well defined. The rank on $R$ of a marker combination is the sum of the $y_i$ for its nonzero coefficients. Distinct subset sums recover each marker line. Intersecting the annihilators of the other markers in $R$ recovers each $Y_i$.

The induced map $S\times(M/S)\to N/W$ identifies every $\ker p_i$. Modulo $R$, its kernel for a marker on one side is the opposite side, so we obtain $f,g$ on $S/R$ and $h$ on $W$. They constitute an original transporter. Conversely every transporter extends by the identity on the marker lines and pads, the corresponding maps on their output copies and the identity on the optional square.

Write $B_i$ for the pad maps and $c_i$ for the marker scalars. On $SM/W$, the output for index $i$ has determinant
$$
c_i^{d_i+y_i}\det B_i\det f_i,
$$
where $f_i$ is the associated side map. This follows by taking the map on $S/\ker p_i$ and multiplying by $c_i$. Possible shifts of markers by $S$ disappear modulo $W$. The optional quotient $N/SM$ has scalar $c_1^2=1$. In the total determinant each pad determinant therefore occurs twice and each $c_i$ has even exponent $1+d_i+y_i$. The remaining sign is exactly the prescribed character.

For an isotopy of the unital products, evaluation on the two units writes the three maps as $L_s\sigma,R_t\sigma,L_sR_t\sigma$ for units $s,t$ and an algebra isomorphism $\sigma$. In fact the first two units are the images of one under the first two maps, and dividing the third map by their product gives the multiplicative map. Multiplication by any unit acts on each radical layer by its residue scalar and hence has determinant one by even dimension. This proves the one-mode assertion. Transporting the target table simultaneously by a fixed reflection reverses the required sign. Every step preserves an ordinary isomorphism promise.

## A quadratic degree obstruction inside the one-vertex family

Apply this construction to the multiplication tensors of $C_X$ from *Quadratic degree for orientation on algebras with radical cube zero*, using $a=b=1$. They are concise by their units. For their possibly noncommutative multiplication the three transporter determinants have product $\det\sigma$ since the unit multipliers cancel in pairs. Thus the new commutative local algebra admits a negative automorphism exactly when $X\ne0$. Its dimension is $O(n)$ and its entries still depend affinely on the $n^2$ variables. All structural choices depend only on dimensions.

Compare this table with its simultaneous reflection. A constant ordinary witness is supplied. The one-mode decision bit has reduced polynomial degree exactly $2n^2$ in the parameters, since it equals $1-\prod_{i,j}(1-X_{ij}^2)$. For any polynomial invariant under determinant-one changes of algebra basis, the difference of its values on the two tables vanishes for $X\ne0$. If it separates them at zero this difference is a nonzero multiple of the complementary indicator and must have degree at least $2n^2$. Affine substitution cannot raise degree. The same lower bound applies to simultaneous use of any number of lower-degree invariants since each agrees at that pair. It does not imply a circuit or oracle lower bound.

The unrestricted ordinary-isomorphism reduction remains open. One sufficient target is to remove the single determinant constraint on exactly these commutative local tables.
