# All three determinants on a single cube over any field

For trilinear forms $T,T'$ in ordered slots of positive dimensions $n_1,n_2,n_3$, write $D_K(T,T')$ for the set of determinant triples of maps satisfying
$$
T'(g_1x,g_2y,g_3z)=T(x,y,z)
$$
over an extension $K$ of the coefficient field. The set can be empty. A matrix $P$ with integer entries acts multiplicatively on triples by taking one monomial per row. Put $l=\operatorname{lcm}(n_1,n_2,n_3)$.

**Theorem 1.** There is a deterministic polynomial-size translation to a pair of cubes $B,B'$ with the following properties.

* The output is concise, with only scalar pair adjoints over every extension. In particular it is absolutely indecomposable.
* There is an explicit unimodular three-by-three matrix $P$, depending only on the format, with
  $$
  D_K(B,B')=P D_K(T,T')
  $$
  for **every** extension $K$. This preserves ordinary and special-linear comparison simultaneously, including on nonconcise inputs. It transfers arbitrary prescribed determinant triples as well.
* For an input cube of side $n$ we can take $P=I$, and the output side is $O(n)$. The construction copies entries and constants. Neither the cost nor the dimensions depend on the field size.

Thus a deterministic same-field polynomial many-one reduction from special-linear to ordinary comparison on this restricted family would suffice on unrestricted three-tensors. The present construction retains the determinant conditions.

The [earlier scalar-pair reduction](../SquareZeroDeterminants/ScalarPairs.md) and [three-character construction](../DeterminantCharacterReductions/ThreeCharacters.md) work over fixed finite fields. We adapt the argument for [a single determinant product](../DeterminantCharacterReductions/Markers-v2.md) by using cycles of six spaces. Each cycle cancels its determinants separately in the three slots. We absorb the independent slot scalings by scalar comparisons of the original problem.

## A system with three integer weights per space

Use a system of based spaces $V_a$ and named tensors of bounded order, with one change $g_a$ per name and the contragredient on duals. We use substitution on arguments. Thus a vector is tested on a dual argument. Write
$$
\chi_i(g)=\prod_a(\det g_a)^{w_{ia}},\qquad i=1,2,3
$$
for integers $w_{ia}$. For an arbitrary positive integer $m$ we construct cubes of a common side $N$ divisible by $m$ whose comparisons have determinant triples precisely
$$
\big(t_i^N\chi_i(g)\big)_{i=1}^3,\qquad
 t_1t_2t_3=1,\quad g\text{ a system comparison}. \tag{1}
$$
The size is polynomial in the explicit data, $m$ and the sum of absolute weights. A description of **all** comparisons will follow.

Use trilinear terms with one argument per slot. Reduce higher orders first via named products and the canonical bilinear maps, which force the product actions since pure products span. Include a scalar line with its multiplication, so its action is one. Use it to raise lower orders to three. Mark evaluation into the scalar line whenever duals are used. These conventions give a list of trilinear constraints using spaces and their duals, with auxiliary weights zero.

Give each occurrence its own space, called a center, in the appropriate slot. Its sign is $+$ for a primal and $-$ for a dual. The sum of the terms on these distinct triples is $T_0$. Include both signs of every name in every slot, adding unused centers as needed. Pair opposite signs of the same name by evaluation whenever they are in different slots. The resulting graph for each name is connected, since one center per sign per slot gives a six-cycle and each additional center has a neighbor on it.

For every center $X_p$ in slot $i$ put at least two copies of its dual, called leaves, in slot $i+1$ cyclically. For each leaf include **two separately labeled copies** of its evaluation against its center. Every pairing, including those between centers, has a distinct label in the remaining slot. Write $B_e$ for the pairing assigned to label $e$. All pairing coefficients are one in standard bases.

Choose leaf counts so that for every slot $i$ and name $a$ the signed count of its centers and leaves in slot $i$ is $w_{ia}$. Here a leaf has sign opposite to its center. Starting with two leaves, increase the count on either sign in the preceding slot as needed. The scalar line has fixed action and may be ignored in this accounting. By adding leaves of this name make the dimensions of the center and leaf sums in the three slots equal to $d_0$. One is free to increase $d_0$ by one on all three sides, so choose it odd.

## Auxiliary spaces in six-cycles

Pad the labels with zero pairings to the same odd count $k\ge7$ in each slot. Identify each list with $1,\ldots,k$ with cyclic indexing. Let $z_e$ be its scalar coordinates. For each $j=1,\ldots,k$ use a cycle of six new spaces of dimension $h_j$ in slots
$$
1,\ 2,\ 3,\ 1,\ 2,\ 3.
$$
In order, starting with the first edge $12$ and ending with the closing edge $31$, use labels
$$
 (3,j),\ (1,j),\ (2,j),\ (3,j+1),\ (1,j+2),\ (2,j+3).
$$
On each edge use the coordinate dot product, except on the last edge where it is replaced by an invertible pairing with matrix $I+J_{h_j}$, with $J_h$ a single nilpotent Jordan block. Let $P_e$ be the sum of the pairings for label $e$. No edge has two equal slots. On each cycle a node meets two labels from different slots.

The output is the trilinear form
$$
 T_0+\sum_e z_e(B_e+P_e)+
 \prod_{i=1}^3\left(\sum_{e\ {\rm in\ slot}\ i}z_e\right). \tag{2}
$$
The side is $N=d_0+k+2\sum_jh_j$. Put $L=10(3d_0+3k+m+1)$, $H=100kL$, and take
$$
 h_j=H+jL+\eta\,{\bf1}_{j=1},\qquad 0\le\eta<m .
$$
Since $d_0+k$ is even one can choose $\eta$ with $m\mid N$.

Each fixed label in a slot uses disjoint edges with total pairing rank $h_j+h_{j-a}$, where $a$ is the shift $1,2$ or $3$ of that slot. Within the slot these ranks are separated by more than $3d_0$. Indeed the corresponding sums of two indices are distinct modulo $k$ since $k$ is odd, and the perturbation is smaller than $L-3d_0$. Different labels in one slot have disjoint supports on both other slots, as every node has one neighbor in each other slot. Thus two active labels give rank at least $4H$.

## Recovering all comparisons

Write $E$ for the direct sum of the nonlabel spaces and $C$ for the sum of the cycle spaces. Use restrictions in the appropriate slots, or take a labeled bilinear form on two slots as a symmetric off-diagonal pairing on their direct sum, zero on the third. These operations make sense in characteristic two.

A contraction with a vector in $E$ has rank at most $3d_0+2k$, since away from label rows and columns it sees only $T_0$. A nonzero label component gives rank at least $2H$ on the cycle spaces. This recovers $E$ slot by slot. On the quotient by $E$, take the minimum over lifts of the contraction rank restricted to the two remaining $E$ spaces. It is between the cycle rank and that rank plus $3d_0$. The separated singleton intervals thus recover all label axes individually modulo $E$. These minima serve only in the proof. Any comparison has the form
$$
(z,u)\longmapsto (D z,A u+Jz),\qquad u\in E,
$$
with $D$ diagonal, say of entries $\delta_e$.

On $E$ alone, $A$ carries $T_0$ to its counterpart and preserves the corresponding radicals $E_0$ in the three slots, taken together. Put $Q_e=B_e+P_e$. Comparing terms on one label and two nonlabel vectors gives
$$
\delta_e Q'_e(Au,Av)=Q_e(u,v),\qquad u\in E_0,\quad v\in E. \tag{3}
$$
Indeed the extra $T'_0$ term dies on $Au$. For a leaf $Y$ let $I$ consist of its two labels. Then
$$
 E_0\cap\bigcap_{e\notin I}\operatorname{rad} Q_e=Y.
$$
Every center has another leaf, and every other leaf retains its own pairing. Every cycle node has another incident label since the two omitted labels are in the same slot. On a given label the different edges involve disjoint spaces, so no cancellation occurs in testing radicals. Thus every leaf is preserved. Pairing it with $E$ by (3) recovers the dual of its center, so each center projection is preserved with some invertible center map. Their common kernel consists of the leaves and $C$, and the quotient of this kernel by all leaves is $C$.

For clarity we remove the shifts before analyzing that quotient. Compare the coefficients quadratic in $z$ and linear in $u$, choosing $Au$ supported on a leaf. Only its own evaluation contributes. The nonzero linear form $\sum_{e\in I}\delta_e z_e$ times the corresponding center component of $Jz$ vanishes, so all center components are zero. Next take $Au$ supported on $C$. The cycle component of $Jz$ lies in the radical of the off-diagonal pairing $\sum_e\delta_e z_e P_e$ on $C$ over the rational function field in the labels. This pairing is nonsingular. On each six-cycle separately the six labels are distinct, so setting the coefficients on a perfect matching to one and all others on that cycle to zero proves its determinant polynomial nonzero. The product of the nonzero polynomials stays nonzero even if different cycles share labels. These are formal coefficient identities over every field.

Thus $Jz$ has only leaf components. Setting $u=0$ in (2) shows the label product is preserved. Within each slot the $\delta_e$ therefore have a common value $t_i$, with $t_1t_2t_3=1$. Divide the full slot maps by these scalars. In fact the remaining leaf shifts vanish. For $Au$ supported on one center in slot $i$, the quadratic-label identity now pairs that center with the sum of its leaf shifts, each multiplied by its own two-label sum. The shifts depend only on labels of slot $i+1$, and the multiplying sums on disjoint coordinates of slot $i+2$. Equating coefficients gives every leaf shift zero. Hence the normalized comparison preserves $Q_e$ on all of $E$.

On the cycle quotient recover every node projection individually by taking the intersection of the dual images of its two incident pairings in that slot. Indeed the two labels specify a unique node. At nodes two and three the difference between the outgoing and incoming indices is zero, and at the respective opposite nodes it is one. At node one it is $-3$ and at node four it is one. For each of the six positions the incoming index determines $j$. Thus no pair is repeated in the same slot. Along a cycle the first five edges force maps alternating between $G_j$ and $G_j^{-t}$. The closing edge says that $G_j$ commutes with $J_{h_j}$. In particular the contributions to the determinant of each slot cancel.

There is no mixing. For any cycle vector $v$ and center vector $x$, test the two labels of a leaf on $v,x$. The leaf terms in the target agree, so the cycle terms agree. They are supported on disjoint cycle coordinates of $Av$ since the labels are distinct in one slot. The cycle map is onto, hence both terms vanish, and all leaf parts of $Av$ vanish by varying $x$. For every nonleaf label the cycle term vanishes directly by the same test since $Av$ has no center part. This kills the cycle parts of all center images since every node occurs in a perfect pairing. Testing each leaf label on two center vectors now kills the corresponding leaf part of the other center image. Only one direction contributes since every leaf is in the successor slot.

Connectedness of the evaluation graph forces the normalized center maps to be one map per name and its inverse transpose on duals. Leaves use the inverse transpose of their center map. Preservation of $T_0$ recovers each constraint. Conversely all such choices work, proving (1).

## Stabilizers and pair adjoints

A zero contraction has no label part by the rank bound. Testing each leaf with its label kills the center parts. Testing centers and cycle nodes with labels kills the leaf and cycle parts. Thus the form is concise.

On automorphism groups over $K$ we obtain the direct product of the system group with
$$
(K^\times)^2\times\prod_j (K[s]/s^{h_j})^\times,
$$
since the commutant of a cyclic Jordan block consists of its polynomials, and the choices multiply componentwise. The factor in the ordinary automorphism order over $\mathbb F_q$ is $(q-1)^{k+2}q^{\sum_j(h_j-1)}$.

Any automorphism fixing one slot pointwise has $t_i=1$ there by the labels. Every name and cycle occurs in that slot, forcing their maps to be identities. Only reciprocal scalars on the other slots remain. For a pair adjoint $B(P_1x,y,z)=B(x,P_2y,z)$, the maps $I+tP_1,(I+tP_2)^{-1},I$ over $K(t)$ therefore force both operators to be equal scalars. The other pairs work identically. A direct sum decomposition would give nonscalar paired projections.

## Removing the extra scalars

Choose $m=l$ and an integer unimodular matrix $P$ satisfying
$$
 (1,1,1)P=(l/n_1,l/n_2,l/n_3)=w .
$$
The last row vector is primitive by the definition of $l$. To see the cost, reduce its first two entries to their gcd and zero by the two-by-two matrix with first column a Bézout pair and second column the negated second entry and first entry divided by their gcd. Then repeat on the first and third entries. This sends $w$ to $(1,0,0)$ by right multiplication with a matrix of entries polynomially bounded in $l$. Doing the same for $(1,1,1)$ and composing with the inverse of the former operation gives the required $P$ with polynomially bounded entries.

Use the rows of $P$ as the weights on the three names of the input form. For $t=(t_1,t_2,t_3)$ as in (1) write $s=P^{-1}t$ multiplicatively, so $\prod_i s_i^{l/n_i}=1$. Put
$$
 r_i=s_i^{N/n_i}.
$$
Then $\prod_i r_i=1$ since $l\mid N$. Replacing the original maps $g_i$ by $\widehat g_i=r_i g_i$ preserves the comparison. Also
$$
 P(\det\widehat g)=P(\det g)\,t^N .
$$
This proves the determinant assertion. More precisely the parameters $(\widehat g,t,(G_j)_j)$ remain independent, since we can undo this scalar adjustment. Thus the same direct-product description holds on the special-linear stabilizers. Over finite fields the displayed factor in the ordinary count is also the factor for the number of comparisons with any prescribed determinant tuple, with the prescription transformed by $P$. This includes zero counts.

When all $n_i=n$, take $P=I$. Use one positive and one negative center of every input name in each slot, with the three positive occurrences in the original term among them. The leaf counts can be chosen cyclically symmetric on the three input names. Indeed two leaves per center give net weight zero, and one extra leaf on a negative center gives the required positive unit. Thus all contributions of the input names have equal total dimension in the three slots. The scalar name needs just a constant number of centers and leaves. Hence $k=O(1)$ and $d_0=O(n)$, which gives linear side growth. This completes the proof.

## Further specializations

* For general named systems with one integer character $\chi$, use the three weights $(\chi,1,1)$ in multiplicative notation, with $m=1$. The product of the three output determinants is exactly $\chi$. Requiring this product to be one or requiring all three determinants to be one gives the same decision on these outputs, by taking all $t_i=1$ in the converse.
* For an explicit finite field $\mathbb F_q$ one may instead take $m=q-1$ to realize three arbitrary characters exactly on the base field. The construction then costs polynomial in $q$. Theorem 1 avoids this dependence for the original three-tensor problem.
* Every contraction of the constructed tensor is singular. For a contraction in slot $i$, use the leaves in slot $i+2$ of a center in slot $i+1$. The fixed labels in slot $i$ map their direct sum into just that center's dual. There are at least two such leaves, giving a nonzero kernel in all cases.
