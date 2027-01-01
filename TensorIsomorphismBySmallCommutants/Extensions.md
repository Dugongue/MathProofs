# Two extensions of the finite-field theorem

The notation and complexity conventions are those of [FiniteFields](FiniteFields.md).

## A bounded gap in the double centralizer

**Proposition.** The second case of the finite-field theorem still holds with the equality $\operatorname{Cent}(B)=A$ replaced by
$\dim\operatorname{Cent}(B)-\dim A\le c$ for any fixed $c$.

**Proof.** Write $D=\operatorname{Cent}(B)$, and choose a linear projection $\pi:D\to L$ with kernel $A$ and $\dim L=l\le c$, so $D=A\oplus L$. Compare the dimensions on the two inputs and reject mismatches. The first intertwining step for $\alpha$ now uses $D$, while the available paired stabilizers still have first image $A^\times$. We need a representative up to the latter group.

In the first application of [Sections](Sections.md), let $P_0$ be the seven-parameter map and $h_i$ the spanning columns there. Replace $P_0$ by

$$
P=P_0+\sum_{a=1}^{l(l+1)} b_a\sum_i t_a^i h_i
$$

using fresh parameters. Retain the rank test, the intertwining equations and invertibility of $P$. Add a variable $d\in L$, require $1+d$ invertible, and use $\widehat P=P(1+d)$ as the first map for the next step. This still implements $\alpha$. In the final determinant equations use $\widehat P$ and the same two paired corrections as before.

Fix any actual geometric transporter $g$ and its $\alpha$. Put $e=g_1^{-1}P\in D$. To have $\widehat P^{-1}g_1\in A^\times$ we want

$$
\pi(e)+\pi(e d)=0.
$$

Require that the linear operator $d'\mapsto\pi(e d')$ on $L$ be invertible. On this open set $d$ is uniquely determined, regularly. When $e=1$ the operator is the identity and $d=0$. Both the invertibility of this operator and the condition that the resulting $1+d$ be invertible are open conditions on the linear data

$$
\left(\pi(e),\ d'\mapsto\pi(e d')\right)\in L\oplus\operatorname{End}(L).
$$

They hold on a nonempty open of the image of $D$ in this space.

To see why the parameters reach this open, first choose generic parameters of $P_0$, so that $P_0$ is invertible and the $g_1^{-1}h_i$ span $D$. The values of the polynomial curve $\sum_i t^i g_1^{-1}h_i$ span $D$ over $\bar k$ by coefficient comparison. In the linear data space its values therefore include a basis of the image, needing at most $l(l+1)$ samples. The free coefficients $b_a$ make the linear data dominant onto that image. Thus the two required open conditions hold generically. Invertibility of $P$ holds on a nonempty open as well, by taking all $b_a=0$. The parameter space is irreducible, so these opens intersect. If $e(1+d)$ is invertible in $D$ and belongs to $A$, its inverse belongs to $A$ by Cayley–Hamilton.

One detail is needed when descending to the small chart. There we have no $g$ with which to test the open condition on the linear operator. In the lifted chart $g_1=P(1+d)a$ with $a\in A^\times$. Hence $e=a^{-1}(1+d)^{-1}$. Left multiplication by $a^{-1}$ preserves $A$ and is invertible on $D/A$. The open test is therefore precisely invertibility of

$$
d'\longmapsto\pi((1+d)^{-1}d')
$$

on $L$, an equation with a nonzero determinant on the small chart alone. Impose this test. In reconstructing the lifted chart from $g$ the unique $d$ is obtained as above and the paired correction is determined by $\widehat P^{-1}g_1$. Conversely the chart test ensures that this reconstruction returns the original $d$. Thus the lifted chart still identifies with a nonempty open over each transporter component, and the component proof applies with a bounded number of extra variables. $\square$

## Large modes close to full flattening rank

**Proposition.** Suppose one site has dimension $r$, and the others have dimensions $a,b$. On inputs of full rank $r$ at that site with $ab-r$ bounded, prescribed-determinant comparison is in deterministic polynomial time over represented finite fields of arbitrary characteristic. This assertion allows all three dimensions to grow.

This is the complementary-space operation also used in [*Characteristic-Free Tensor Isomorphism Completeness*, Theorem 7.1](https://hexagonmath.org/pdf/2612.09300v1#page=43). We give the determinant calibration for our conventions.

Write $U_T$ for the $ab$ by $r$ column matrix and complete it to $C_T=[U_T,V_T]$ invertible. Let $W_T$ be the last $ab-r$ columns of $C_T^{-\mathsf T}$. Make the same choices for the target $S$. Put $F=P\otimes Q$. A comparison satisfies $FU_T=U_S R^{-\mathsf T}$. Thus $C_S^{-1}FC_T$ is upper block triangular with diagonal blocks $R^{-\mathsf T},D$. Equivalently $F^{-\mathsf T} W_T=W_S D^{-\mathsf T}$. In the reverse direction this last equality recovers the original column spaces by annihilators and determines the invertible $R$ uniquely. Taking determinants gives

$$
\det D=(\det P)^b(\det Q)^a\,\det R\,\det C_T/\det C_S .
$$

For three prescribed determinants apply the bounded-site theorem to the complementary tensor with the first two determinants inverted and the third given by this formula. If $r=ab$, there is no complementary slot. The displayed right side must be one, and that suffices since $P,Q$ of the required determinants can be chosen freely and then determine $R$. For partial prescriptions one may keep the same monomial equation using the actual first two determinants in the small-site chart. Its exponents are polynomially bounded. More explicitly, for a constraint on $\det R$ substitute $(\det D)(\det P^{-{\mathsf T}})^b(\det Q^{-{\mathsf T}})^a\det C_S/\det C_T$ for it. Such a comparison is still a translate of a subgroup defined by determinant characters, so the component and Lang arguments are unchanged. In the zero-complement case impose the resulting single multiplicative equation with the free determinant variables. Solvability is membership in the subgroup of powers with exponent the gcd of the free exponents and $q-1$, by cyclicity. $\square$
