# An invertible radical contraction and linear flag jumps in the one-vertex reduction

Work over $k=\mathbb F_3$. The one-vertex reduction to determinant-one isomorphism survives the extra requirement that the symmetric product
$$
\beta:(J/J^2)\times(J/J^2)\to J^2
$$
admit a nonsingular scalar contraction. This forces an exact large-jump formula for the canonical weighted compression flags of the full multiplication tensor in **every** ordered pair of modes. The quadratic polynomial degree obstruction survives as well.

## Statement

For every concise nonzero bilinear map $T:U\times V\to W$ and $a,b\in\{0,1\}$ we construct an even-dimensional commutative local algebra $A_T$ with residue field $k$, $J^3=0$, and $\operatorname{Ann}(J)=J^2$. Its dimension is linear in the sum of the three mode dimensions. For each matching $T'$,
$$
\{\det\sigma\mid \sigma:A_T\simeq A_{T'}\}
=
\{(\det f)^a(\det g)^b\det h:hT=T'(f-,g-)\}.
$$
Thus the support and character argument of *One residue field and one constrained mode suffice over the ternary field* applies unchanged, including the at-most-seven nonadaptive tests and the ordinary-isomorphism promise. For clarity, the three determinant signs on a nonempty transporter set form an affine subspace over $\mathbb F_2$. It contains the identity precisely when each of the seven nonzero linear characters attains $+1$. Dualizing and reordering modes puts any such character in the displayed form. On nonconcise inputs complement maps supply either sign independently, so only characters on full modes matter, after restricting to supports. If no mode is full it suffices to detect ordinary equivalence, for example by asking for both signs of a single character on nonzero concise restrictions. Zero inputs are immediate.

## Hyperbolic enlargement

Assign $1+a$ markers to $U$ and $1+b$ to $V$. Allow one further dummy marker with side zero. Denote the sides by $D_i$ and their dimensions by $d_i$. Write $w=\dim W$. Choose successive positive pad dimensions $y_i$ as small as possible subject to
$$
y_i>w+8+\sum_{j<i}y_j,\qquad d_i+y_i\equiv1\pmod2.
$$
With $Y_i=k^{y_i}$ set $S=U\oplus V\oplus\bigoplus_iY_i$. Append the dummy marker and its pad exactly if necessary to make $s=\dim S$ odd. Its pad is odd-dimensional, so this works. There are $2\le l\le5$ markers. Let $p_i:S\to D_i\oplus Y_i$ be coordinate projection, also for the dummy side.

Use degree-one and degree-two spaces
$$
M=S\oplus S^*\oplus kx_*\oplus\bigoplus_i kx_i,\qquad
N=W\oplus S_{\rm out}\oplus\bigoplus_i (D_i\oplus Y_i)_{\rm out}\oplus kz\oplus B.
$$
Choose $B$ of dimension one or two to make $1+\dim M+\dim N$ even. Choose $b_i$ among the coordinate basis of $B$ using every basis element. Add a universal marker $x_*$ with $b_*=b_1$, $p_*=\mathrm{id}_S$ and its own output $S_{\rm out}$. The product formulas include this marker. Define the symmetric product by
$$
uv=T(u,v),\quad t x_i=p_i(t)_{\rm out},\quad
t\phi=\phi(t)z,\quad x_i^2=b_i
$$
for $u\in U,v\in V,t\in S,\phi\in S^*$, with unlisted products zero. Adjoin a unit and let $N$ kill $M\oplus N$. The bounded number of pads gives the asserted linear size. All outputs are spanned, so $J^2=N$. Taking the functional equal to one on $z$ and each basis element of $B$, zero elsewhere, gives a hyperbolic pairing on $S\oplus S^*$ and the identity on the marker span. This proves nonsingularity and the annihilator assertion.

## Intrinsic recovery and orientation

In $M=J/J^2$, the vectors of multiplication rank at most one are exactly $S^*$. A nonzero marker coefficient gives rank at least $y_i$ by restricting to its pad for an indexed marker, or at least $s$ by projecting onto the universal output for the universal marker. Without markers, a nonzero $S$ component produces the pairing line by multiplication with $S^*$ and a nonzero output independent of it by some marker. The product $S^* M$ therefore identifies $kz$. The space of rank at most $w+7$ is exactly $S\oplus S^*$, since its products lie in $W$, the pairing line and at most six extra directions for any fixed vector.

Modulo $S^*$ in the domain and $kz$ in the output, we recover $S$ and its restricted product, with image span $W$ and radical $R=\bigoplus_iY_i$. On the marker quotient the subspace spanned by combinations of rank less than $\dim R$ on $R$ is exactly the indexed marker span. Indeed a universal coefficient forces full rank, and every single indexed marker misses at least one pad. Within this span the distinct subset sums of the $y_i$ identify every indexed marker line. The common kernel of the other indexed markers on $R$ identifies $Y_i$. The product on the marker quotient modulo $(S\oplus S^*)M$ takes values in $B$. The common orthogonal complement of the indexed lines under this product is precisely the universal line since every $b_i$ is nonzero. Modulo $W$, each marker gives $p_i$ up to its scalar, regardless of shifts by $S$. Thus on $S/R$ its kernel distinguishes the opposite side for each genuine marker. We recover $f,g$ on the two sides and $h$ on $W$ with the desired transporter equation.

Let $A$ denote the map on $S$, $L_i$ the pad maps, $c_i$ the marker scalars and $\lambda$ the pairing-line scalar. Then
$$
\det A=\det f\det g\prod_i\det L_i.
$$
The dual-space map is $\lambda A^{-t}$ by the intrinsic pairing. On each marker output the determinant modulo $W+kz$ is $c_i^{d_i+y_i}\det L_i\det f_i$ with $f_i$ the side map, interpreted as one for the dummy. The final quotient by $W+kz$ and all marker outputs is $B$. Each $b_i$ maps to $c_i^2 b_i=b_i$ there, so its determinant is one. Hence in the full algebra determinant the pairing scalar contributes $\lambda^{s+1}=1$ and each marker scalar contributes $c_i^{1+d_i+y_i}=1$.
The universal marker has determinant contribution $c_*^{s+1}\det A=\det A$ including its input line. Thus each pad determinant occurs twice, and the side exponents are $1+(1+a)$ and $1+(1+b)$ as required. Conversely any transporter extends by the given side maps, identity pad and marker maps, inverse transpose on the dual, the induced maps on the outputs, and identities on the pairing line and $B$. This proves the formula.

Multiplication by a unit on this algebra has determinant one, since the residue scalar acts on every layer and the total dimension is even. Every multiplication isotopy has the form $(L_u\sigma,R_v\sigma,L_uR_v\sigma)$ by evaluating at the units and dividing the output map by their product. Thus all three signs equal the algebra sign.

## The exact flag cost

Write $m=\dim M$, $p=\dim N$, $D=1+m+p$. For an ordered pair of modes form the matrix space by contracting the remaining mode. At positive weight $t$ take the largest subspace $X$ maximizing $t\dim X-\dim Y_X$, where $Y_X$ is the span of its images under that matrix space. At each cut in this nested flag, charge the largest source jump strictly after the cut and the largest image jump up to the cut, taking the maximum and allowing empty lists. This is the parameter of *Optimal two-mode compression and ordinary decision queries*.

For the input pair of the multiplication table, the successive spaces are
$$
0,\quad N,\quad J,\quad A_T,
$$
with dimensions $0,p,p+m,D$ and image dimensions $0,1,1+m,D$. Indeed a subspace containing a unit has full image. For nonzero $X\subseteq J$, products against the unit supply the scalar-coordinate functional in the image by contracting with a functional nonzero on $X$. The image modulo that line has dimension at least $\dim((X+N)/N)$ by the nonsingular contraction. At $N$ and $J$ equality holds. Hence for $t<1$ a nonzero radical subspace cannot beat $N$, and for $t\ge1$ it cannot beat $J$, with the largest maximizer resolving ties. Comparing the four displayed spaces gives breakpoints $1/p,1,p$. The minimum cut cost is exactly $m$.

For either pair involving the output, contraction by the unit on the remaining input gives an invertible map. Then $\dim Y_X\ge\dim X$ and the largest maximizer jumps directly from zero to the whole space at one. The cost is $D$. Therefore the best choice over all ordered pairs has cost $m=\Theta(D)$, since the pads dominate $w$ and there are boundedly many markers. This is a limitation of the stated flag parameter, not a lower bound on arbitrary oracle reductions.

Finally use the multiplication tables from *Quadratic degree for orientation on algebras with radical cube zero* as the original $T$, with $a=b=1$. Multiplication transporters there have product of signs equal to the algebra sign because unit multipliers cancel in pairs. The present construction has affine entries in the same $n^2$ parameters and dimension $O(n)$. A negative automorphism exists exactly away from parameter zero. An invariant separating the zero table from its reflected copy must therefore have degree at least $2n^2$ by the complementary indicator argument of that note. Thus the linear flag cost and quadratic degree obstruction occur on the same family.
