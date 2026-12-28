# Recovering a tensor diagram from a polarized cubic

Let $p$ be prime. Use $k=\mathbb F_p$, and allow comparison over any extension except where rational points are specified. All polynomials are formal. Write $\partial_d f$ for the symmetric $d$-linear coefficient of $t_1\cdots t_d$ in $f(\sum t_j v_j)$ for a degree-$d$ form. No division is used. In particular $\partial_3$ may be alternating. We will preserve comparisons even through this loss of information.

## 1. Encoding the field and the rational maps

Use based diagrams of vector spaces with named linear maps, bilinear maps and vector pins. A comparison consists of arbitrary invertible maps preserving all data. Duals and tensor products are forced by evaluation into a pinned scalar line and by the canonical bilinear maps. A tensor can be pinned as a vector in such a product. For one three-tensor a cheaper method is to regard it as a bilinear map on two dual spaces with the third as output. This preserves comparisons one to one. Remove zero-dimensional vertices and redundant zero conditions and check incompatible formats directly.

If the given field is $K=\mathbb F_{p^e}$ in an explicit polynomial basis, work over $k$ by restriction of scalars with the linear action of a field generator marked at every nonzero vertex. The maps commuting with that action are exactly the $K$-linear ones. The bilinear maps are tables over $k$ and the comparison counts are unchanged. Use the same presentation for both inputs. For a zero or empty diagram one may include a pinned line.

There is an optional modification to retain only the original rational comparisons even after geometric base change. For every initial $k$-vertex $V$ adjoin the successive symmetric powers through degree $p$, with their surjective-in-span multiplication maps by $V$. Add the linear map
$$
            V\longrightarrow \operatorname{Sym}^p V,\qquad e_i\longmapsto e_i^p.
$$
An extension of a comparison matrix $g$ is unique and the new condition is $g^{[p]}=g$, entrywise. Thus over any extension field the surviving matrices are precisely the original matrices over $k$. This is the Frobenius marking used in the [constant stabilizer construction](../DisconnectedStabilizersAndTensorComparison/matrix.md). The dimension cost is polynomial for fixed $p$. It suffices to apply this before adding forced auxiliary vertices. The construction below does not require any theorem on algebraic stabilizers.

## 2. From a diagram to a sum of trilinear forms on labeled slots

Construct a vector space $U=\bigoplus_{i=1}^r U_i$ and a squarefree cubic $t$ which is a sum of trilinear forms, each on three **distinct** slots. Here and below $t$ includes its values on all input coordinates, also when some supplied arrows are zero. The term “slot” means a named summand.

For every vertex take a primal and dual slot with an evaluation term multiplied by a new scalar slot. Introduce fresh paired copies as needed. A copy is identified with its original by another evaluation between the copy and the original dual, multiplied by a new scalar slot. These are in addition to the copy's own evaluation. Use fresh copies for all occurrences in the actual arrow and pin terms. Encode a bilinear arrow $m$ by
$$
                   (x,y,\phi)\longmapsto\phi(m(x,y))
$$
on the indicated inputs and output dual. A linear arrow uses one new scalar slot as the third factor. A pin uses the output dual and two new scalar slots. Distinct occurrences use distinct copies even when their underlying vertices agree.

Color each primal slot red and each dual blue. Give every scalar slot used above color red. Pad to at least three red scalar slots and add one blue scalar slot. Write $L_1,\ldots,L_m$ for all scalar slots. Add the product for every unordered pair of distinct red scalar slots with the blue scalar slot. For each $L_j$ add an extra pair of one-dimensional slots $P_j,Q_j$ occurring only in a product with $L_j$. Color the extra pair red and blue for a red scalar slot, both red for the blue scalar slot. Thus every term has two red factors and one blue. The product tensors use the specified unit coordinates. These additional slots are separate from the scalar slots. All triples of supports used in this construction are distinct.

Write $\tau=\partial_3 t$. Since each term meets distinct slots, its trilinear table can be read off by restricting $\tau$ to the slots in the indicated order. Also $\tau$ has zero one-slot radical. To see this, evaluate on the two private slots $P_j,Q_j$ to detect the $L_j$ component and on one of them and $L_j$ to detect the other. For any paired primal and dual use the scalar slot for their own evaluation and test successively against the primal and dual. The only term meeting the indicated pair is the required evaluation. This detects every component.

Consider maps preserving each labeled slot and carrying the target $\tau'$ back to $c\tau$. The scalar triples imply that all red scalar maps are one common $\lambda$, by comparing triples with two shared members. Write $\mu$ for the blue scalar map. Then $c=\lambda^2\mu$. To extract diagram maps divide red slot maps by $\lambda$ and blue slot maps by $\mu$. Now the scalar slots are fixed, the dual maps are forced, the copies agree and the other terms are precisely the original equations. Each extra pair $P_j,Q_j$ contributes one free scalar and its inverse. Conversely these data give all maps. For counting projective maps only, normalize by dividing the entire linear transformation by $\lambda$, so the red scalar is one and the blue scalar is free. In particular if the original diagram has $h$ comparisons over $k$, exactly
$$
                              (p-1)^{m+1} h                                      \tag{1}
$$
projectively normalized slot similarities occur over $k$. They carry the cubic polynomial back to its specified multiple, including in characteristics two and three.

## 3. Making the labels intrinsic

Write $d_i=\dim U_i$ and $d=\sum_i d_i$. Let $L=10(d+r+1)$ and $M_i=2L(r+i)$ for $1\le i\le r$. Take
$$
 H_i=U_i\oplus Z_i\oplus U_i^\vee,\qquad
 \dim H_i=M_i,\qquad z_i=\dim Z_i=M_i-2d_i ,
$$
where $Z_i$ carries the split quadratic form of even dimension $z_i$. Give $H_i$ the hyperbolic quadratic form $Q_i$ pairing $U_i$ with $U_i^\vee$ and with this split form on $Z_i$. Let $B_i$ be its nondegenerate polar bilinear form. In characteristic two this is alternating. The newly added dual summand is padding independent of the logical dual slots above. Give it the color opposite to its logical slot and color the two halves of the padding red and blue. With every axis of $E$ red, the entire cubic below has bidegree $(2,1)$.

Set $H=\bigoplus H_i$, let $E$ have basis $e_i$ with coordinate functions $a_i$, and put $W=E\oplus H$. With $\pi:H\to U$ the projection, take
$$
               C(a,h)=\sum_i a_i Q_i(h_i)+t(\pi h),\qquad S=\partial_3 C .
$$
Only the first summand of $H_i$ contributes to $\pi h$. This is related to the [paired slot construction for symmetric arrays](../SymmetricCubeComparisonAndSimpleAlgebras/SimpleAlgebras.md). Here we use the full polarization of a polynomial and recover all comparisons on the quotient.

**Lemma 1.** A similarity $S'(g-,g-,g-)=cS$ preserves $H$ and induces a diagonal map on $W/H$ in the displayed coordinates. On a further intrinsic quotient it induces exactly the labeled slot similarities of Section 2. Conversely every such slot similarity lifts to a similarity of the cubic polynomials with the same factor. The one-slot radical of $S$ is zero, and $S$ does not vanish identically on any hyperplane of $W$.

**Proof.** For $v=(a,h)$ the rank of the contracted form $S(v,-,-)$ differs from
$$
                         \sum_{i:a_i\ne0} M_i
$$
by at most $d+2r$. Indeed the principal block on $H$ is the indicated sum of nondegenerate forms plus a term factoring through $U$, and adjoining the $E$ rows and columns costs at most $2r$. The rank intervals for empty support and each singleton are disjoint from one another and from all larger supports since $2M_1-M_r=4L$. Thus $H$ and each axis of $W/H$ are intrinsic. A radical vector belongs to $H$, where testing with $e_i$ and $H_i$ forces it to vanish. If $S$ vanished on some hyperplane, every contraction by a vector there would have rank at most two, putting the hyperplane inside $H$, which has codimension $r>1$.

On $H$ the radical of the restricted trilinear form is
$$
                  R=\ker\pi=\bigoplus_i R_i,\qquad R_i=Z_i\oplus U_i^\vee
$$
by the zero radical of $\tau$. On $R\times H$ the contraction with a lift of the $i$-th axis gives $B_i$ up to scale, independent of the lift. Its kernel on the second side consists of the sum of the other blocks and $U_i^\vee$ inside $H_i$. To recover just $U_i$, first recover $R_i$ as the intersection in $R$ of the left kernels for all other axes. The radical of $B_i|_{R_i}$ is precisely $U_i^\vee$. Its pairing with $H$ recovers the projection to $U_i$ up to change of basis. Thus $H/R$ has all its slots intrinsically labeled. Restricting $S$ to $H$ gives exactly the required similarity of $\tau$ on that quotient.

Conversely lift a slot map $g_i$ on $U_i$ by identity on $Z_i$ and $g_i^{-t}$ on $U_i^\vee$. Scale each axis of $E$ by $c$. This preserves the polynomial up to $c$ as asserted. $\square$

## 4. All lifts through the cubic polarization

Write a similarity as $h$ on $H$ and $e_i\mapsto b_i+\delta_i e_i$ on the other basis vectors. The component on $U_i$ of $b_i$ vanishes. Indeed, test $e_i$ with two vectors of $H$ whose images under $h$ have arbitrary projections just on slots $j,k$ distinct from each other and from $i$. Choose their images supported in $H_j,H_k$. The $B_i$ term on the source vanishes as well, since $h$ respects the quotient slots and a priori the source vectors may have $Z_i$ components only if $h$ mixes these with the other blocks. To verify the required absence of mixing, use
$$
             \delta_i B_i(hv,hw)=cB_i(v,w)\qquad(v\in R_i,\ w\in H).
$$
Since $hR_i=R_i$, the image by $h$ of every other block has $i$-th component in $U_i^\vee$ only. The same argument holds for $h^{-1}$. This justifies the vanishing. We obtain the contraction of $\tau'$ by $\pi b_i$ on slots $j,k$ equal to zero. To isolate the $i$-component use precisely the private tests of Section 2, which for each tested slot use two other slots and isolate that slot alone. Thus $(\pi b_i)_i=0$.

For $j\ne i$, test $e_i,e_j$ against $R_i$. Since $hR_i=R_i$, this shows that the $H_i$ component of $b_j$ is in $U_i^\vee$. In particular every $b_j$ belongs to $R$. Now the test on $e_i,H,H$ gives
$$
                      \delta_i h^* B_i=c B_i
$$
on all of $H$. The radicals of these forms force $h$ to respect each $H_i$. Testing $e_i,e_j,H_i$ for distinct $i,j$ now kills the entire $H_i$ component of $b_j$. Finally $e_i,e_i,H_i$ kills $b_i$ if $p$ is odd. In characteristic two this last tensor is alternating and imposes no condition. Conversely arbitrary $b_i\in R_i$ in characteristic two work, since contractions on three distinct axes give zero and the two-axis tests just imposed suffice. This exhausts the triples of summands.

Here is the exact number over $k$ for fixed normalized slot maps and fixed axis scalars $\delta_i\ne0$. On $H_i$ the multiplier is $\sigma_i=c/\delta_i$. Write $J_i$ for the matrix of the padding pairing. The block matrices of $h$ are
$$
                     \begin{pmatrix}
                     g_i&0&0\\ X_i&D_i&0\\ Y_i&F_i&G_i
                     \end{pmatrix}.
$$
We have $G_i=\sigma_i g_i^{-t}$ and $D_i^tJ_iD_i=\sigma_iJ_i$. The latter equation has as many solutions as the isometry group $I_i$ of $J_i$, since the split pairing has every multiplier by scaling a half. Choose $X_i$ freely. The mixed pairing then determines $F_i$ uniquely and it remains to solve
$$
              g_i^tY_i+Y_i^tg_i=-X_i^tJ_iX_i .
$$
In odd characteristic the right side is symmetric. In characteristic two it is alternating. In both cases the equation is soluble by filling a triangular part and the free dimension is respectively $d_i(d_i-1)/2$ and $d_i(d_i+1)/2$. Define
$$
 f_i=z_i d_i+
 \begin{cases}
 d_i(d_i-1)/2 & (p\ne2),\\
 d_i(d_i+1)/2+z_i+d_i &(p=2).
 \end{cases}
$$
Accounting for the $b_i$ and free $\delta_i$, the number of normalized similarities is
$$
                 h(p-1)^{m+1+r}\prod_i |I_i|p^{f_i}.                    \tag{2}
$$
Here and subsequently normalization divides the full map by the scalar on the red scalar slots. The letter $h$ in (2) denotes the original comparison count. In characteristic two the isometries needed here are those of the alternating pairing, even though $C$ uses a quadratic polynomial.

For clarity the factors in (2) are explicit. With $z_i=2a$, count ordered symplectic bases in characteristic two recursively by choosing a nonzero vector, a partner with pairing one and then a basis in the perpendicular space. This gives $\prod_{j=1}^a(p^{2j}-1)p^{2j-1}$. In odd characteristic, in a split space of dimension $2j$ there are $(p^j-1)(p^{j-1}+1)$ nonzero isotropic vectors by counting pairs with zero dot product. For each first vector an isotropic partner with pairing one has $p^{2j-2}$ choices, by adding a perpendicular component and uniquely adjusting the coefficient of the first vector. The remaining space is split by hyperbolic cancellation. Alternatively, move the first vector to a standard basis vector using interchange of the halves, a general linear change and a skew shear, then identify the quotient by that vector inside its orthogonal complement. This gives $\prod_{j=1}^a (p^j-1)(p^{j-1}+1)p^{2j-2}$.

## 5. Raising the degree without losing the cubic

For $p=2$ take $X=W$, $P=C$. For $p\ge3$ take $X=k\oplus W$ and
$$
                         P(s,w)=s^{p-2}C(w).
$$
Put $n=\dim X$. Consider the degree $p+1$ polarization $S_P=\partial_{p+1}P$.

**Lemma 2.** This form has zero radical. Its similarities, up to the scalar normalization above, give exactly (2) over $k$ with an additional factor $p-1$ for $p\ge3$. Over any extension a similarity still gives a comparison of the original diagram over that extension.

**Proof.** For $p\ge3$ the restriction to $p-2$ scalar arguments and three vectors of $W$ is $(p-2)!\,S$. The factorial is invertible. All other distributions on the two summands vanish. Thus contractions detect each component of a putative radical vector. The hyperplane $W$ is the unique hyperplane with zero restriction. Indeed any other such hyperplane has a vector of nonzero scalar coordinate. Repeating it $p-2$ times and using three vectors of the intersection with $W$ contradicts Lemma 1. A similarity therefore acts by
$$
                      (s,w)\longmapsto (\beta s,g w+s b).
$$
Testing on $p-1$ scalar arguments and two vectors in $W$ gives $(p-1)!\,S'(b,g-,g-)=0$, whence $b=0$. The cubic similarity multiplier is the multiplier on $S_P$ divided by $\beta^{p-2}$. Projective normalization fixes the red scalar at one, leaves the blue scalar as cubic multiplier and leaves $\beta$ arbitrary. Color the new coordinate $s$ red. Consequently $P$ has bidegree $(p,1)$ in every case. For $p=2$ there is no extra scalar. $\square$

Only the logical quotient colors need be respected by a similarity. The full padding can mix the two colors. The dimension of $X$ is polynomial in the original size for fixed $p$. For a single ordinary three-tensor over the prime field **without** the optional Frobenius marking there are constantly many logical slots and $n$ is linear in the sum of the three input dimensions plus a constant. All dimensions in the construction depend only on the input format, even for a zero tensor. In particular there is no unrecorded choice of support bases.
