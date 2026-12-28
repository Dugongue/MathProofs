# Unrestricted comparison inside symmetric cubes with scalar pair adjoints

**Theorem.** Over any field, ordinary equivalence of ordered three-tensors reduces to ordinary equivalence of symmetric trilinear forms under independent changes of their three arguments, with the following simultaneous properties.

* The output is a concise cube of side linear in the sum of input dimensions.
* All three pair adjoint spaces and the centroid consist of scalars, even geometrically.
* One common rational vector gives an invertible contraction in every mode.
* On these outputs independent equivalence is the same as congruence up to an overall scalar. For the constructed pairs it is also equivalent to exact congruence, exact special-linear congruence and independent special-linear equivalence.

The reduction preserves the answer over every extension. It uses symmetric trilinear arrays directly, including in characteristics two and three. No tensor-to-polynomial polarization is required.

## Construction

Compress supports first, rejecting discrepant ranks and handling zero directly. Equivalence on supports is equivalent to the original comparison since basis changes extend over complements. Use a concise trilinear form $T$ on $A_1,A_2,A_3$ of dimensions $a_i$, with $d=\sum a_i$. Put $D=4(d+6)$ and choose
$$
H_i=A_i\oplus A_i^*\oplus W_i,\qquad
\dim H_i=a_i+2^{i-1}D .
$$
Let $B_i$ be the standard perfect symmetric pairing of $A_i$ with its dual, orthogonally summed with the identity matrix on $W_i$. Extend it by zero on the other blocks of $H=\bigoplus H_i$. Let $E$ have basis $e_1,e_2,e_3$.

Define a symmetric form $C$ on $E\oplus H$.

1. On $H^3$ use all six placements of $T$ on the three $A_i$ projections and zero on other block triples.
2. Set $C(e_i,h,h')=B_i(h,h')$ and $C(E,E,H)=0$.
3. On $E$ set $C_{112}=C_{223}=1$, $C_{122}=C_{233}=-1$, with their symmetric placements. Put $C_{123}=C_{113}=C_{133}=0$ and choose each diagonal $C_{iii}$ so that $\sum_j C_{iij}=1$.

Contraction at $e_1+e_2+e_3$ is identity on $E$ and $\bigoplus B_i$ on $H$, with zero mixed terms. A comparison of the original forms extends by the inverse dual changes, the identity on the padding and the identity on $E$. This gives exact congruence. The determinant on every $H_i$ is one since the two nontrivial determinants cancel. Thus even exact special-linear congruence holds on yes instances, implying independent special-linear equivalence. Both imply ordinary output equivalence.

## Scalarity

For $h\in H$ contraction has rank at most $d+6$, since the restriction to $H$ factors through the $d$-dimensional input sum, and bordering adds at most six. For a vector with nonzero $e_i$ coefficient the restriction to $W_i$ has rank $\dim W_i>d+6$. Thus $H$ is the entire low-rank locus at this threshold.

A centroid endomorphism $P$ in the common space satisfies
$$
C(Px,y,z)=C(x,Py,z)=C(x,y,Pz).
$$
It preserves $H$ since contraction at $Px$ factors through contraction at $x$. For $e\in E$ the equality $C(Pe,e_j,h)=C(e,e_j,Ph)=0$ forces every $H_j$ component of $Pe$ to vanish by perfectness. Thus $P$ preserves $E$. For $h,h'\in H_j$ with $j\ne i$, comparing $C(Pe_i,h,h')$ with $C(e_i,Ph,h')$ kills the $j$th coordinate of $Pe_i$. Write $Pe_i=c_i e_i$. The nonzero coefficients $112,223$ force all $c_i$ equal. The $B_i$ identities now give $P|_H=c_1 I$.

In fact any pair $P,Q$ with $C(Px,y,z)=C(x,Qy,z)$ is scalar. Swapping the last two arguments shows that $Q$ acts identically in the last two slots, hence by symmetry in all slots. The preceding argument and conciseness give $P=Q=cI$. A centroid triple is in particular scalar. This also excludes nontrivial direct sums geometrically.

If $C'(Fx,Gy,Lz)=C(x,y,z)$, interchange $x,y$ on the right and use symmetry on the left. In the variables $u=Fx,v=Gy,w=Lz$ this gives
$$
C'(u,v,w)=C'(GF^{-1}u,FG^{-1}v,w).
$$
Moving the second transformation across gives a pair adjoint, so $G$ is proportional to $F$. The same holds for $L$. Hence only proportional congruence needs to be analyzed.

## Recovering ordered modes

The intrinsic $H$ is preserved by proportional congruence. The radical of $C|_{H^3}$ is
$$
R=\bigoplus_i (A_i^*\oplus W_i)
$$
by conciseness of the original tensor, testing the other two arguments in the complementary slots. Each class $v\in(E\oplus H)/H$ gives a well-defined pairing on $R\times H$ by contraction. Its rank is
$$
\sum_{i:v_i\ne0}2^{i-1}D
$$
since $B_i$ is perfect on $H_i$ and $\dim R_i=2^{i-1}D$ for $R_i=R\cap H_i$. Thus the three labeled lines of the quotient are distinguished by their three individual weights.

For explicit recovery, the kernel on the $R$ side of the pairing for the $i$th line is $\bigoplus_{j\ne i}R_j$. Intersecting the two other kernels recovers $R_i$. On the $H$ side its kernel for the $i$th line, using all of $R$, is
$$
A_i^*\oplus\bigoplus_{j\ne i}H_j.
$$
After adding $R$ and passing to $H/R$ this is precisely the sum of the other two input spaces. Intersect the corresponding two sums to recover each ordered $A_i$ in $H/R$. The descended restricted form on these spaces is $T$. Its possible overall scalar is absorbed by one input change. This proves the converse over every extension.

For a many-one convention the elementary rejection branches can use fixed inequivalent outputs of the same size, for example the construction on concise formats $(1,2,2)$ and $(2,1,2)$ with perfect bilinear factors. Their $d$ and hence side lengths agree, and the recovered ordered dimensions differ. Fixed yes branches use identical outputs.

The result locates a complete subclass for ordinary tensor comparison. It does not imply that the subclass is outside polynomial time.
