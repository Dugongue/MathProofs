# Improving the variable bound by balancing the cubic tensor

Keep the notation of [the linear degree-gap theorem](../LinearCubicBound/README.md). Set
$$
 C_0=\max\left(2,\frac{3e+1-g}{2(e+1-g)}\right).
$$
Then the entire ordinary-jet theorem holds under the weaker hypothesis
$$
 n\ge16 C_0(4M+1).
$$
In particular $n\ge40(4M+1)$ always suffices. For $e\ge5g/2$ one has $C_0\le13/6$ and $M=3$, so $451$ variables suffice. For $e\ge3g$ one has $C_0=2$ and $416$ variables suffice. In the statement for general finite local algebras of embedding dimension at most $h$, one can replace the coefficient $60$ of (9) by $40$.

## 1. Balancing by a common change of coordinates

Let $T$ denote the symmetric trilinear tensor of the smooth cubic. We claim that its G-stable rank with all weights one is exactly $n$ over the complex numbers.

Equip the tensor space with its usual Hermitian norm. In the Euclidean closure of the orbit under simultaneous $\mathrm{SL}_n$ changes in all three factors choose $w$ of least norm. Such a point exists by compactness in a sufficiently large closed ball. It is symmetric and nonzero. Indeed the discriminant of the cubic is a nonzero constant on the orbit and hence also on its closure. For the invariance, the singular forms constitute an irreducible hypersurface. Incidence with a singular projective point is a projective bundle over the point space for projectivized forms, since vanishing of the gradient at a fixed point imposes $n$ independent conditions. Its dimension is one less than the form space, and a sum of cubes omitting exactly one variable has finite singular locus. The reduced defining polynomial of the hypersurface thus transforms by a character of $\mathrm{SL}_n$, necessarily trivial since elementary unipotent subgroups generate it.

For a traceless Hermitian matrix $H$, the closure is stable under $\exp(tH)$ for all real $t$. Write $\Phi_i$ for the flattening with the $i$-th index as row. By symmetry,
$$
 0=\left.\frac{d}{dt}\right|_{t=0}
 \|(\exp(tH))^{\otimes3} w\|^2
 =6\operatorname{tr}\big(H\Phi_1(w)\Phi_1(w)^*\big).
$$
Consequently every $\Phi_i(w)\Phi_i(w)^*$ equals $\|w\|^2 I/n$. The squared operator norms of the flattenings are therefore $\|w\|^2/n$.

By [Derksen, Theorem 5.2](https://arxiv.org/pdf/2002.08435), the G-stable rank is the supremum over independent invertible changes of basis of the minimum over $i$ of the squared tensor norm divided by the squared operator norm of the $i$-th flattening. Approximating $w$ by points in the simultaneous orbit gives at least $n$, and the row count gives the reverse inequality.

By Proposition 4.9 and Theorem 5.4 of the same reference this gives
$$
 s(T\boxtimes B)\ge\frac23 n\,s(B)
$$
for every trilinear form $B$. The inequality in terms of slice ranks passes to all algebraically closed fields of characteristic zero as in §2 of the linked proof.

## 2. The two constants in the count

In §1 of the linked proof the coefficient $5/2$ bounding each product loss for the two kernel layers can be replaced by $C_0$. Indeed when the left layer is nonzero we already have coefficient two. Otherwise the sum of layer codimensions is $2\dim V$ and the loss is at most $\dim U$. The first left layer is still used only once, giving
$$
 \dim\Lambda_r\le4C_0r-C_0\quad(r>0).
$$
By §1 above, (7) becomes
$$
 \gamma(T\boxtimes D_\lambda)\ge\frac{nr}{4M+1}.
$$
The exponent after two differences and summation on the rank-$r$ stratum is at most
$$
 4C_0r-C_0-\frac{nr}{4(4M+1)}\le-C_0\le-2 .
$$
This is enough for the full singular-centre subtraction and terminality argument of §6. In §7 keep the original estimate on $\dim\Lambda_r$ and use the improved geometric rank $nr/(2^{h+1}M+1)$. This yields the stated replacement in (9).
