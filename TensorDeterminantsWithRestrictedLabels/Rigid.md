# Determinants of transporters for cubes obtained by restricting a field trace

This is an informal argument. Fix a finite field $k=\mathbb F_q$. A cube is a trilinear form on three $n$-dimensional spaces. Write $B(fx,gy,hz)=A(x,y,z)$ for the transporter equations. Inverting or dualizing the maps to use a different tensor convention does not change the special-linear decision problem.

**Theorem.** Let $2\le s$ and $10s\le n$, set $r=n+s$ and $E=\mathbb F_{q^r}$. Consider cubes admitting the presentation

$$
 A(x,y,z)=\operatorname{Tr}_{E/k}
   \bigl(\lambda\,\iota_1(x)\iota_2(y)\iota_3(z)\bigr),
 \qquad \lambda\in E^\times,
$$

where the three $k$-linear injections have the same image $W\subset E$. Require that the first $n+1$ successive Frobenius conjugates of the linear form $\iota_1$ constitute a projective frame over $E$. This means any $n$ are independent. The property is unchanged by using either other mode or cyclically shifting the list.

1. There is a deterministic polynomial-time recognition algorithm from the entries alone. Against any target one can compute the entire set of attainable determinant triples and produce a rational transporter for each attainable triple. The same holds for the union over the displayed range of $s$.
2. For all sufficiently large $n$ and $s=\lfloor n/10\rfloor$, this class contains cubes whose stabilizer over the algebraic closure consists scheme-theoretically of just scalar triples of product one. Every nonzero contraction in any mode has rank at least $s+1$ even over the algebraic closure, and at least $n-s$ over $k$.

In particular take $n$ divisible by $q-1$. On these rigid examples, over $k$ every transporter to a given isomorphic target has the same determinant triple. All $(q-1)^3$ possibilities occur by independent changes of bases. This includes the two independent power-residue classes when the product has been prescribed. The theorem gives a same-field many-one reduction to ordinary TI on the stated class by deciding first and outputting a fixed yes or no instance.

The proof uses commuting extensions as in [Koiran](https://arxiv.org/abs/2401.01302). Compare also [Kothari, Moitra and Wein](https://arxiv.org/abs/2411.14344) on generic overcomplete tensor decomposition. We supply the slice selection, extension recovery, and uniqueness arguments because genericity of a decomposition does not by itself supply deterministic choices on this family. No claim is made that a general rigid cube has a trace presentation.

## 1. A low-degree rank increase test

All auxiliary choices of slice directions take place over $K=\mathbb F_{q^{r+1}}$. The composite $D=K\otimes_k E$ is a field of degree $r$ over $K$, since $r$ and $r+1$ are coprime. In arguments over $K$ continue to denote the $K$-span by $W$. The form becomes the corresponding trace from $D$. In particular multiplication by any nonzero element of $D$ is invertible. This is the reason for using a disjoint auxiliary extension.

For a matrix depending linearly on several parameters we will increase its rank by finding a direction of perturbation. Put the current matrix into block form with invertible leading block $C$ of size equal to its rank and zero elsewhere. After adding $t$ times a perturbation depending linearly on a vector $z$, consider the Schur complement of the leading block, as a formal power series in $t$. The coefficient of $t^j$ is homogeneous of degree $j$ in $z$. A nonzero entry of a coefficient for $1\le j\le 3$ proves that there is a rank increase among the following polynomially many trials.

* Try directions supported on at most three coordinates with entries in a fixed set of four field elements containing zero. This detects any such nonzero polynomial, by restricting to the variables of a nonzero monomial and interpolating.
* For each direction try more distinct values of $t$ than the maximum possible degree of a minor. Indeed a nonzero Schur entry implies that a larger minor is a nonzero univariate polynomial, by the bordered determinant identity.

We need only test the actual ranks. The existence proof may use hidden bases since invertible row and column operations preserve rank and a linear change of parameter coordinates preserves the degree bound. We use matrices of size at most $n$ in the actual trials, and $K$ has more than enough elements. For background on deterministic finite-field algorithms in fixed characteristic see [Lenstra](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1991b/art.pdf) and [Shoup](https://www.shoup.net/papers/detirred.pdf).

## 2. Finding an invertible slice

Write $A_x$ for contraction in the first mode. In the proof alone identify all spaces with $W$. For $u\ne0$ the matrix $A_u$ has rank at least $n-s$. Indeed the nondegenerate pairing $(v,w)\mapsto\operatorname{Tr}_{D/K}(\lambda uvw)$ on $D$ restricts to $W$ with radical of dimension at most $s$.

Start with any slice $A_p$. If it is singular choose a nonzero $u$ in its radical. In a hidden basis of $W$ adapted to the radical, write $A_p$ as an invertible symmetric block $C$ and a zero block. Consider the pencil $A_p+tA_z$. If the first Schur coefficient is nonzero we are done with this increase. Otherwise $A_z$ vanishes on pairs of radical vectors for all $z$. Thus $A_z u$ belongs to the dual of the complementary block and we can define

$$
 Lz=C^{-1}A_z u
$$

in that block. The rank of $L$ is at least $n-s$, since $A_z u=A_u z$.

In odd characteristic the second Schur coefficient on $(u,u)$ is $-(Lz)^{\mathsf T}C(Lz)$. This cannot vanish identically. Its vanishing would make the image totally isotropic by polarization, of dimension at most half the block size.

In characteristic two use the third coefficient, which on $(u,u)$ is

$$
 A(z,Lz,Lz)=\operatorname{Tr}_{D/K}(\lambda z(Lz)^2).
$$

In a basis $e_i$ of $W$ the coefficient of $z_i z_j^2$ is $\operatorname{Tr}_{D/K}(\lambda e_i(Le_j)^2)$, including $i=j$. These monomials are all distinct. Identical vanishing would put the span of the $(Le_j)^2$ in the trace annihilator of $\lambda W$, of dimension $s$. Squaring is a semilinear bijection, so this span has dimension at least $n-s$. This is impossible.

Section 1 therefore finds a rank increase at every singular slice, including zero. Repeating at most $n$ times gives an invertible $A_p$.

## 3. Hidden multiplication and measured commutators

Compute $M_z=A_p^{-1}A_z$. To analyze this family, use the nondegenerate pairing $\operatorname{Tr}_{D/K}(\lambda p vw)$ on $D$. Its restriction to $W$ is invertible, so $D=W\oplus N$ with $N=W^\perp$ of dimension $s$. In this splitting multiplication by $z/p$ has the commuting extension

$$
 \widehat M_z=
 \begin{pmatrix}M_z&U_z\\ V_z&R_z\end{pmatrix}.
$$

The leading block indeed represents $A_p^{-1}A_z$ by pairing with $W$. The auxiliary blocks are linear in $z$. If $G,H$ denote Gram matrices on $W,N$, then $V_z=H^{-1}U_z^{\mathsf T}G$. The crucial expansion property is that for every nonzero $v\in N$,

$$
 \dim_K\{U_zv:z\in W\}\ge n-s . \tag{1}
$$

This follows by multiplying the $n$-space $W$ by $v/p$ in the field $D$ and projecting along $N$.

We need to select three labels $z_1,z_2,z_3$ such that the concatenation $U=[U_{z_1}\ U_{z_2}\ U_{z_3}]$ has rank $3s$. These blocks are unknown. The following argument computes the rank of any such concatenation from the visible matrices.

For variable labels $w_i$ form the visible matrix $\sum_{i=1}^3[M_{z_i},M_{w_i}]$. Up to sign and multiplication on the right by $G^{-1}$ it equals

$$
 F=U B^{\mathsf T}-B U^{\mathsf T},\qquad
 B=[U_{w_1}H^{-1}\ U_{w_2}H^{-1}\ U_{w_3}H^{-1}].
$$

We used the upper left block of commutation. The rank is at most $2a$, where $a=\operatorname{rank}U$. By (1), for each $v\in K^{3s}$ nonzero, the span of all variations $\Delta B\,v$ has dimension at least $n-s$, by varying a label for which the corresponding component of $v$ is nonzero.

**Claim.** Whenever $\operatorname{rank}F<2a$, a first or second Schur coefficient of this family is nonzero. Consequently deterministic rank increases on the visible matrices compute $2a$.

Write $C_0=\operatorname{im}F$. If $\operatorname{im}U$ is not contained in $C_0$, take $v\in\ker F$ with $U^{\mathsf T}v\ne0$. Such a vector exists since $F$ is alternating. The space $\ker B^{\mathsf T}\cap\ker U^{\mathsf T}$ lies in $\ker F$ and has dimension at least $n-6s>s$. Hence some $d$ in that space pairs nontrivially with some $\Delta B\,U^{\mathsf T}v$, by the dimension bound above. This gives a nonzero first coefficient on $(d,v)$.

Otherwise use a congruence to put $F$ into a nonsingular alternating block $C$ of size $c<2a$ and zeros. Then $U$ has the form $(U_0,0)^{\mathsf T}$ in block notation, meaning the lower rows vanish. The matrix $U_0^{\mathsf T}C^{-1}U_0$ is nonzero because an isotropic space for a nondegenerate alternating form has dimension at most $c/2$. Here the second Schur coefficient, up to sign, is

$$
 (\Delta B)_{\rm low}\,U_0^{\mathsf T}C^{-1}U_0\,
       (\Delta B)_{\rm low}^{\mathsf T}.
$$

A variation with $(\Delta B)_{\rm low}$ of full column rank $3s$ exists. Indeed if a current choice has a kernel vector $v\ne0$, the span of further variations on $v$ after deleting $c$ rows has dimension at least $n-s-c>3s$. It therefore leaves the current column space. This gives a nonzero first-order rank increase of the lower matrix by the same bordered minor argument as in Section 1. Iterate until the lower matrix is injective. For this choice the displayed second coefficient is nonzero. This proves the claim in all characteristics.

We can now measure $a$ for any triple of labels. To increase $a$ itself when $a<3s$, take a nonzero vector in the kernel of $U$. By (1) variations on this vector span at least $n-s>3s$ dimensions, so they leave the current image. This ensures a first-order rank increase detectable by the same trials, now using the visible rank measurement to evaluate each candidate. Thus the desired triple is obtained in polynomial time.


## 4. Recovering the terms

Abbreviate chosen labels by $1,2,3$. Write $K_{ij}=[M_i,M_j]=U_jV_i-U_iV_j$. Since $U$ has full column rank and the stacked $V_i$ have full row rank,

$$
 \operatorname{im}K_{ij}=\operatorname{im}U_i\oplus\operatorname{im}U_j.
$$

Pairwise intersections give each of the three summands. The following reconstruction determines the entire extension up to the one common change of basis on $N$.

* Pick the columns of $U_1$ to be any basis of its recovered space. This fixes the auxiliary basis. Project $K_{12},K_{13}$ onto this space along their other summands to read off $V_2,V_3$.
* Project $K_{23}$ onto its two summands to recover $U_2,U_3$ using right inverses of $V_3,V_2$. Then read off $V_1$ from $K_{12}$.
* For any label $z$, solve $K_{iz}=U_zV_i-U_iV_z$ for $U_z,V_z$. In a homogeneous solution the image of the variation of $U_z$ lies in every $\operatorname{im}U_i$ by surjectivity of $V_i$, hence is zero. Injectivity of $U_i$ then forces the other variation to vanish.
* The upper right blocks give $M_iU_j+U_iR_j=M_jU_i+U_jR_i$. Directness and injectivity determine $R_i,R_j$, and the analogous equations with any label $z$ then determine $R_z$.

These are linear equations with solutions supplied by the field model. Work on a basis of labels. Over $D$ the commuting matrices have $r$ distinct joint eigenlines, one for each embedding of the field into the splitting field over $K$. Indeed the eigenvalue forms are the conjugate label forms divided by their values at $p$, hence distinct by the frame assumption. To see distinctness for nonconsecutive positions, equality of projective conjugates would give a proper period dividing $r$. This is at most $r/2<n$, excluded by the frame. Obtain the joint eigenlines by successive eigenspace refinements. Their joint projections $P_i$ give

$$
 A_z=\sum_i \rho_i(z)\,A_p(P_i)_{11},
$$

where $\rho_i$ is the corresponding eigenvalue form and the subscript denotes the leading block. These terms are exactly the $r$ conjugate simple tensors of the trace expansion. In split coordinates multiplication is diagonal, and projection to the $i$-th coordinate followed by pairing with $W$ gives the single coordinate contribution. In particular the recovered simple tensors have entries in $E$ in the original rational bases, even though the computation took place over $D$.

This reconstruction is intrinsic among the allowed presentations. Any other such presentation with the same $s$ has nonzero coordinates for the chosen $p$, because the disjoint extension still gives a field. The measured pair commutator images, together spanning $3s$ dimensions, force the same full joint rank of the auxiliary columns and of the stacked rows in that presentation. The recovery equations therefore give exactly the same simple tensors up to reordering.

For geometric automorphisms the same conclusion holds. The good choices of $p,z_1,z_2,z_3$ include a nonempty Zariski open set over the algebraic closure, by the existence above and the nonvanishing minor conditions. Require nonvanishing of every split coordinate of $p$ as well. For a second presentation obtained by an arbitrary geometric change of bases use the intersection of the two nonempty opens. Even when a particular original $p$ would have a zero coordinate in the other presentation, this intersection supplies simultaneous good choices. Thus any geometric automorphism permutes the recovered terms.

## 5. Verification, matching and rational determinants

For an arbitrary input run the bounded procedures above, rejecting any failed step or inconsistent dimensions. Verify directly that the output consists of $r$ nonzero simple tensors in a single Frobenius orbit in $E$, with sum the input. Require the indicated frame property in each mode. Taking linear factors of the first term, then their successive conjugates, gives three maps to $E$ with injectivity certified by the frames.

It remains to check that the maps can be rescaled to have the same image. For each of the last two modes solve for a multiplier $b\in E$ which carries its image into the first image. These are linear equations over $k$. A nonzero solution gives equality by injectivity of field multiplication and equal dimensions. Compensate both rescalings in the coefficient $\lambda$. Conversely in any valid presentation the recovered first term is one of the original conjugates. Its three factors are unique up to nonzero scalings, so these tests succeed. This verifies the exact source condition.

Apply recognition with the same $s$ on the target. If the source was accepted and an isomorphism exists, the target necessarily admits that presentation. Rational transporters match the recovered terms by one of $r$ cyclic shifts. For each match, in each mode solve the linear equations that the pullbacks of the target linear factors lie on their assigned source lines. Use rational unknown entries and expand over $k$. A projective frame determines a projective map uniquely. In fact imposing the first $n$ line conditions gives a diagonal matrix in the matched bases, and imposing the next point fixes the ratios of all its entries since every coordinate of that point is nonzero. Thus the solution space has dimension at most one. Reject missing or singular maps. Try the $(q-1)^3$ rescalings, checking the original tensor equation and recording all determinants with witnesses.

Each construction has polynomial size over $k$, including the fields of degrees $r$, $r+1$ and $r(r+1)$. The rank searches nest to constant depth and each successful increase raises an integer at most $n$. One can try all allowed $s$ if unspecified. This proves the algorithmic assertion.

## 6. Strong rigidity and large geometric contraction ranks

Take $\alpha\in E$ of degree $r$ over $k$, and $W$ spanned by $1,\alpha,\ldots,\alpha^{n-1}$. Write $\alpha_i=\alpha^{q^i}$ and $v_i=(1,\alpha_i,\ldots,\alpha_i^{n-1})$. The split terms in adapted bases are

$$
 \lambda^{q^i}v_i^{\otimes 3}\quad (0\le i<r).
$$

Any $n$ of the $v_i$ are independent by Vandermonde. A nonzero contraction uses at least $r-n+1=s+1$ terms since a nonzero polynomial of degree below $n$ has at most $n-1$ roots. If it uses $t$ terms, its rank is at least $2\min(t,n)-t$ by the product rank inequality applied to the two Vandermonde factors and the invertible diagonal of the active coefficients. This gives the claimed $s+1$ over the algebraic closure and $n-s$ over $k$, where all terms are active.

Any geometric automorphism must permute the terms by Section 4. The possible permutations on the $v_i$ induced by projective transformations number at most $r(r-1)(r-2)$. Indeed for any four distinct indices take $n-2$ additional indices disjoint from them, possible since $s\ge2$. Write $[i,j]$ for the determinant with these additional columns followed by $v_i,v_j$ as columns. The ratio

$$
 \frac{[i,j][u,v]}{[i,u][j,v]}
$$

is unchanged by projective transformation and rescaling of any points. By Vandermonde this ratio is the cross ratio formed with the corresponding differences of the $\alpha_i$. Hence the images of any three points determine every other image. Each possible permutation also determines the projective maps on all three modes by the frame.

For a nonidentity permutation $\sigma$ choose a moved $i$ and any $j\ne i$. Fix representatives of the three projective maps. Comparing term coefficients at $i,j$ eliminates the three global scalar factors and forces

$$
 \lambda^{q^{\sigma(i)}+q^j-q^i-q^{\sigma(j)}}=c
$$

for a fixed nonzero constant independent of $\lambda$, using the permutation direction in which the term at $i$ maps to the term at $\sigma(i)$. The exponent is nonzero since a sum of two powers of $q$ determines its unordered exponent pair, including a repeated pair for $q=2$, and the two multisets here differ. We may rotate the at most four indices modulo $r$ by raising the equation to a common $q$-power, using $\lambda^{q^r}=\lambda$. Starting immediately after the largest cyclic gap puts them in the interval from zero to $\lfloor3r/4\rfloor$. The new exponent is still nonzero and has absolute value at most $2q^{3r/4}$. Thus at most that many choices of $\lambda$ permit the permutation. For sufficiently large $r$ the union over all nonidentity possibilities misses some $\lambda\in E^\times$. This is an existence argument and the recognition algorithm needs no search for good weights.

For this choice only the identity permutation remains. Every projective map fixing a frame is the identity, so the point stabilizer is exactly the scalar triples of product one. To check infinitesimal rigidity, consider a stabilizer over the dual numbers reducing to the identity. Keep the original good labels in Section 4. All inversions and direct decompositions used there remain valid, since the required minors are units. The pair images recover the same auxiliary column submodules by intersecting direct sums, and after a common auxiliary basis change the same linear equations recover the identical extensions. The joint projections are also unique over the dual numbers. Over the algebraic closure one can choose a linear combination of the recovered matrices with pairwise distinct eigenvalues. For this diagonal matrix an eigenvector lifting one coordinate line must span that same line, since all other eigenvalue differences are units. Consequently the individual simple tensors are fixed to first order. Frame fixation over the dual numbers forces the three maps to be scalar, again of product one. Thus the tangent dimension is two, equal to the dimension of the scalar torus already present. The stabilizer is smooth at the identity and hence everywhere by translation, proving the scheme assertion.
