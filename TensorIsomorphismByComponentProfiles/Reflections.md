# Arbitrarily long chains of decreasing complementary spaces

The complementary-space operation for determinant-one tensors appears in [*Characteristic-Free Tensor Isomorphism Completeness*, Theorem 7.1](https://hexagonmath.org/pdf/2612.09300v1#page=43). The issue here is the degree of the **entire determinant map** after a chain of operations. We need small exponents for simultaneous root equations over fields of growing size. We give the calibration and a polynomial bound without reducing the exponents modulo the field order.

## A single step

Let $T$ have format $(a,b,c)$ and column matrix $U_T$ of size $ab$ by $c$ with rank $c$. Complete it to $C_T=[U_T,V_T]$. Take the last $ab-c$ columns of $C_T^{-\mathsf T}$ as the new column matrix. Make the same construction on the other side $T'$. Take $0<ab-c<c$.

For $F=P\otimes Q$, comparison means
$$
F U_T=U_{T'}R^{-\mathsf T}.
$$
Equivalently $C_{T'}^{-1}F C_T$ is upper block triangular with diagonal blocks $R^{-\mathsf T},Z$. On the complementary columns this gives the comparison $(P^{-\mathsf T},Q^{-\mathsf T},Z)$. Conversely the annihilator relation recovers the original column spaces and determines $R$ uniquely. Both directions are regular on the invertible loci. Thus the ordinary comparison varieties are isomorphic, and on stabilizers the correspondence respects composition. The determinant law is
$$
\det Z=(\det P)^b(\det Q)^a\,\det R\,\det C_T/\det C_{T'}.
$$
All requested original monomials can therefore be expressed in the new determinants with a known scalar. The scalar is one on self-comparisons. The operation can be made in any mode.

## Polynomial growth of the exponents

Let $N$ be the maximum initial side length. Consider any strictly decreasing sequence as above, requiring every tensor *before* a step to be concise and stopping if a side has length one. Retain the original ordering of coordinates. There are at most $3N$ steps because the sum decreases.

In additive exponent notation for the three determinant values, ignoring the known scalar offset, a step on the last coordinate acts by
$$
(x,y,z)\longmapsto(-x,-y,z-bx-ay).
$$
This is minus the Jacobian of the dimension map $(a,b,c)\mapsto(a,b,ab-c)$. The same formula in the reverse direction uses the unchanged other dimensions. Hence absolute values of the entries of the composite inverse exponent matrix are bounded by propagating unit variations along the reversed dimension path by the successive Jacobians. The common minus signs have no effect. We keep the subtraction in the Jacobian.

At a reverse step denote the side being increased by $c$ and the others by $a\le b$. Thus $c<ab/2$. The new side $ab-c$ is strictly greater than $b$ because $a\ge2$. Except possibly at the first reverse step, $c$ was not the preceding new maximum, since a consecutive reversal of the same coordinate cannot increase it. Thus $c\le b$ except for that first step.

For a variation let $M$ be the largest absolute variation divided by its own side length. The new relative variation is at most
$$
\frac{2ab+c}{ab-c}M\le5M.
$$
If $a\ge3$ and $c\le b$, the new maximum is at least $2b$. There are at most $\log_2 N$ such steps. It remains to control the stretches with $a=2$.

During a stretch with a fixed untouched coordinate of value two, the other two coordinates alternate as the one being increased. If their consecutive values are $n_{j-1},n_j$, the next is $2n_j-n_{j-1}$. Writing $\epsilon$ for the variation on the fixed coordinate and $v_j$ for the variation of $n_j$, the exact linearized recurrence is
$$
(v_{j+1}-v_j)=(v_j-v_{j-1})+n_j\epsilon .
$$
There are at most $3N$ terms and $n_j\le N$. Summing twice gives a polynomial bound on the growth of the variations over the whole stretch. The number of these stretches is bounded by an absolute constant. In the reversed path coordinates only increase, a coordinate of value two can be replaced at most once, and no new two is created. While any two remains untouched it can serve as the fixed coordinate, including steps replacing another two. A step removing the last two has both other sides greater than two and belongs to the previous estimate. This proves the polynomial bound for the full product and every contiguous subproduct. The determinant offsets can be updated by the same formulas with field operations.

## Consequence for profiles

For each local comparison one may first take any such chain chosen by the dimensions, stopping at the first eligible endpoint. At each intermediate stage check compatibility of ranks. Different completions of the columns only change bases in the complementary space, so eligibility under an intrinsic test is unchanged. Use a fixed tie rule for the choice of endpoint. The endpoint can be any of the families in [Operators](Operators.md) or a bounded mode. In the latter case the ordered-slice construction with the actual mode dimension needs no concision, as its endomorphism algebra is the algebra of the matrix tuple. If using the operator test require the endpoint to be concise.

Substitute the calibrated monomials for the three original determinants in the endpoint chart. The comparison isomorphisms above preserve connected components, and the polynomial bound keeps the degrees in [Profiles](Profiles.md) polynomial. This use of complementary spaces adds no variables per step to the final chart. Intermediate tensors have polynomial size since every side stays at most $N$. In particular there is no fixed bound on the number of reflections.
