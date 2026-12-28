# Special orthogonal comparison on one matrix algebra and a line

Let $k=\mathbb F_3$. A multiplication tensor compares associative algebras by three independent invertible linear maps with $T(xy)=R(x)S(y)$. Require $R$ to preserve a given nonsingular symmetric form and have determinant one. On comparison with the metric but without the determinant constraint we call $\det R$ the sign. A change to the contravariant convention preserves the sign.

**Theorem 1.** General special orthogonal tensor isomorphism with one measured mode reduces by a deterministic polynomial-time many-one reduction to multiplication on
$$
                              M_d(k)\times k
$$
with $d$ odd. The abstract algebra can be **the same on both sides**. Only the metric varies. Equivalently use the identity metric on the first mode and two presentations of the same algebra. The reduction preserves both attainable signs with an explicit common number of lifts.

For multiplication on $M_d(k)$ alone, either the sign is automatic on metric comparisons or both signs occur. Thus ordinary TI suffices there. This gives a boundary already within split semisimple algebras.

We use [the cubic construction](circuits.md) to start with a nonzero symmetric trilinear input $C$ on $X=k^n$, for $n$ positive and even, with the ordinary dot product. We want an orthogonal $g$ with
$$
                C'(gx,gx',gx'')=C(x,x',x'')
$$
and a specified determinant. The same proof works from [the earlier symmetric trilinear formulation](../FlagQuotientsAndOrthogonalTensorComparison/eighteen-orthogonal.md).

## 1. A metric on matrices

Put $d=2n+1$ and identify $M_d(k)$ with $U\otimes V$ by matrix coordinates. Use
$$
 U=ku\perp X\perp P,\qquad V=kv\perp (Y\oplus Z).
$$
The first space has dot product $H$. On the second, $J$ gives $v$ norm one and pairs the two totally isotropic summands $Y,Z$ by the identity matrix. Each of $X,P,Y,Z$ has dimension $n$. Use $p$ for the first basis vector of $P$ and $\Omega$ for the alternating matrix on $P$ with successive diagonal blocks $\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$. Write $x_i,y_i,z_i$ for the coordinate covectors, with $u^*,p^*,v^*$ also denoting coordinate covectors. Extend each covector and $\Omega$ by zero outside its indicated block. Set
$$
 \begin{aligned}
 A_1 &=\sum_i (u^*\wedge x_i)\otimes(v^*\wedge y_i),\\
 A_2 &=\Omega\otimes\sum_i y_i\wedge z_i,\\
 A_3 &=\sum_{i,j,l} C_{ijl}
           ((u^*+p^*)\wedge x_i)\otimes(y_j\wedge z_l),\\
 B &= H\otimes J+A_1+A_2+A_3 .
 \end{aligned}                                                    \tag{1}
$$
A product of two alternating forms here is a symmetric pairing on the tensor product. The symmetric-symmetric and alternating-alternating parts can be separated intrinsically under $\mathrm{GL}(U)\times\mathrm{GL}(V)$ by the half sum and half difference under interchanging only the $U$ inputs.

**Nonsingularity for all tables.** On $U\otimes v$ the restriction is $H$, and this summand is perpendicular to $U\otimes Z$. The restriction to $U\otimes Z$ is zero. The cross matrix from the $Y$ rows to the $Z$ columns is
$$
         D=(H+\Omega)\otimes I_n+
                  \sum_i ((u^*+p^*)\wedge x_i)\otimes C_i ,
                    \quad (C_i)_{jl}=C_{ijl}.
$$
In the split $(ku\oplus P)\oplus X$, the first diagonal block is $K\otimes I_n$, with $K=\operatorname{diag}(1,I+\Omega|_P)$. The second is identity. The off-diagonal blocks factor on the first summand through the column $w=(1,p)$ and the row $w^t$. Since $(\Omega|_P)^2=-I$,
$$
             w^tK^{-1}w=1+p^t(I-\Omega|_P)p/2=1+1/2=0
                        \quad\text{in } k .
$$
The Schur complement is exactly identity, whatever the slices $C_i$. Hence $D$ is invertible. Eliminating $U\otimes v$ leaves a matrix of the form
$\left(\begin{smallmatrix}*&D\\ D^t&0\end{smallmatrix}\right)$, with determinant $(-1)^{dn}\det(D)^2$, a nonzero square.

On the entire algebra use the form
$$
       \mathcal H((x,s),(y,t))=B(x+s m_0,y+t m_0)+st,\qquad
                          m_0=u\otimes v .
$$
This is an invertible shear of $B\perp[1]$ and has square determinant. By diagonalization and converting pairs of negative diagonal entries by sum and difference we may use identity coordinates. Correct each frame change to determinant one by a reflection. This uses one basis change on the whole algebra, and we may use that same basis in all three modes.

## 2. All comparisons

The unit equations give $R=a\phi$, $S=\phi b$, $T=a\phi b$ for units $a,b$ and an algebra isomorphism $\phi$. Indeed $a=R(1)$ and $b=S(1)$ are units by surjectivity of $T(x)=R(x)b=aS(x)$. The two factors have different dimensions, so $\phi$ preserves them. On $M_d(k)$ an automorphism is inner, by transporting the matrix units and using the first column on a vector of the first diagonal image. Hence $R$ acts by independent invertible left and right multiplications on the matrices, precisely by $G\otimes L$ in the indicated coordinates, and by a scalar $\alpha=\pm1$ on the last line.

The ambient dimension $d^2+1$ is even. Multiply $R$ by $\alpha$ to normalize its last entry to one without changing the sign. Then $G\otimes L$ preserves $B$ between the two instances and takes $m_0$ to $m_0$ by the cross term and nonsingularity. Separating the symmetric-symmetric part in (1) gives $G^t H G=cH$ and $L^t J L=c^{-1}J$. Since $d$ is odd, determinants give $c=1$. The two maps preserve $ku$ and $kv$ and we can choose their simultaneous signs so that they fix $u$ and $v$. This representative is unique, since the kernel of the tensor product action consists of reciprocal scalars.

Evaluating the alternating-alternating part with $u,v$ in the first slots of the two pairs isolates $A_1$. On $u^\perp\times v^\perp$ the resulting pairing is the identity pairing of $X$ and $Y$, with kernels $P$ and $Z$. Therefore $G$ preserves $P$ and $X$, and $L$ preserves $Z$. If $g$ is the orthogonal map on $X$, the map on $v^\perp/Z$ is $g^{-t}=g$ and the map on $Z$ is also $g$. Thus on $Y\oplus Z$ the action is $(y,z)\mapsto(gy,g(z+Ky))$ for some skew matrix $K$ by isometry.

Evaluating on $P,P,Y,Z$ forces $G|_P$ to preserve $\Omega$, by the already determined quotient and subspace actions. On $P,P,Y,Y$ we now get $K-K^t=0$, so the shear vanishes. The entries on $u,X,Y,Z$ give exactly the desired trilinear comparison by $g$. Finally the entries on $P,X,Y,Z$ force $G|_P$ to fix $p$ since the table is nonzero. Every such tuple works by substitution. The last free map on $P$ has determinant one by symplecticity, so the first-mode sign is
$$
              (\det G)^d(\det L)^d=\det g .
$$

The freedom on $P$ is the unitary group in dimension $n/2-1$ over the quadratic extension of $k$. Indeed an orthogonal matrix preserves $\Omega$ just when it commutes with its matrix. The latter acts as a square root of $-1$, giving coordinates in $k[i]$ on each plane. The two real coordinate forms of the standard Hermitian product are the dot product and the alternating form up to sign. Fixing $p$ fixes its whole unitary line pointwise and leaves its complement free. Thus each $g$ has exactly
$$
                     2\,|(M_d(k)\times k)^\times|\,
                          |\mathrm U_{n/2-1}(3)|
$$
full lifts. The factor two restores the first-map sign scalar, while $R$ already determines $a,\phi$ and $b$ is arbitrary. The unit group order is twice $|\mathrm{GL}_d(3)|$. This proves the asserted exact transfer on the constructed inputs. Forgetting the algebra promise gives the reverse reduction. $\square$

## 3. Why the scalar factor matters

On a single full matrix algebra every possible first map $G\otimes L$ has determinant $(\det G\det L)^d$. For even $d$ this is one in the algebra frames, and for odd $d$ negating the entire first map flips the determinant while preserving every metric comparison. Negate the output at the same time. Thus after ordinary diagram feasibility the sign is determined or both signs occur. For independent hidden input frames one accounts for the known frame determinants using [the recovery of multiplication coordinates](algebra.md) and standard matrix-unit coordinates on the simple quotient. By contrast Theorem 1 uses just one further simple factor, a single copy of the base field.

This is an equivalence of decision problems. Proving that the scalar factor strictly increases their complexity would separate ordinary and special orthogonal TI. The construction does not make that assertion.
