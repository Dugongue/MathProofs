# Repeated-row moments for curved permanent degenerations

Write $P_n$ for the sum of the $n!$ permutation words in $(K^n)^{\otimes n}$. An affine row factor is normalized to have $e_1$ coordinate one. The input parameter is $t$, the coefficient ring is $R=K[[t]]$, and the weights lie in $K((t))$.

## Common coordinate factors permit arbitrary poles

Reserve one row for the anchor. Number the other rows $1,\ldots,m$ in a fixed order, with $m=n-1$. Write $U_{sij}(t)$ for the coefficient of $e_j$, $2\le j\le n$, in the normalized row factor of summand $s$. Suppose that on the active rows

$$
U_{sij}(t)=c_{sij}f_{ij}(t),\qquad
c_{sij}\in K,\quad 0\ne f_{ij}(t)\in tR .
$$

The constants may vary independently with the term, row and label. The curved factors $f_{ij}$ may vary with the row and label. The reserved row imposes no condition on its non-anchor coordinates.

For each subset $S$ of the non-anchor letters choose an ordering assigning it to the first $|S|$ active slots, and let

$$
A_S=\sum_{i=1}^{|S|}\operatorname{ord}_t f_{i,s_i}.
$$

Assume $A_S\le A_U$ whenever $|S|<|U|$. This holds for arbitrary positive row speeds when $\operatorname{ord}_t f_{ij}$ is independent of $j$.

**Theorem.** Every such integral arc with specialization $P_n$ requires at least $2^{n-1}$ terms, irrespective of the weight pole orders. The bound is attained in this class.

**Proof.** Choose also an ordering assigning each complement $U^c$ to the last $m-|U|$ active slots, and write $B_U$ for the resulting sum of orders. Let $L_{Ss}$ be the product of the $c$ coordinates in the first list, and $C_{sU}$ their product in the second. With term weight $\lambda_s(t)$ put

$$
N_{SU}=\sum_s L_{Ss} C_{sU}\,[t^{-A_U-B_U}]\lambda_s(t).
$$

Here coefficient extraction depends on the column $U$, so $N$ factors through the $r$ summands over $K$.

For $|S|\le |U|$ the two slot lists are disjoint. The corresponding actual tensor coefficient is $\sum_s L_{Ss}C_{sU}\lambda_s(t)$ times the product of the chosen $f$ factors. The latter has order $A_S+B_U$. If $A_S<A_U$, integrality forces $N_{SU}=0$. If $A_S=A_U$, the coefficient of $t^0$ in the tensor entry is $N_{SU}$ times the product of the leading coefficients of those factors. A missing non-anchor letter or a repeated label makes this target coefficient zero. In the equal-size case it is nonzero exactly when $S=U$, and is then one. In the strictly smaller-size case the reserved row and an unused active row both carry the anchor label, so it is zero.

Ordering by cardinality and then by $A_S$ gives a lower triangular matrix with nonzero diagonal. The independent choices of the constants therefore require $r\ge 2^m$. The Boolean inclusion–exclusion arc attains this bound by taking all $f_{ij}(t)=t$ and coefficients $c_{sij}\in\{0,1\}$. The resulting $2^m$ terms retain precisely the words using every non-anchor label. At degree $m$ these are exactly the permutation words. $\square$

The same theorem allows a common integral invertible moving frame on each row, provided its reductions together preserve the projective class of $P_n$. Removing the frames and rescaling the weights by a common unit reduces to the displayed form.

## Arbitrary poles occur in repeated-row moments

For any $n\ge3$, let $x=e_1+t(e_2+\cdots+e_n)$ and $v=e_2+e_3$. Work first in characteristic different from two. Start with the $2^{n-1}$ terms of the Boolean inclusion–exclusion arc. Its full-subset term has tensor factor $q_0=x^{\otimes n}$ and weight $t^{-(n-1)}$.

Let $q_-$ replace row 2 in $q_0$ with $x-t^2v$. Let $q_+$ replace row 2 with $x+t^2v$ and row 1 with $x+t^B e_2$. Choose integers $M>2n$ and $B>M$. Add

$$
t^{-M}(q_++q_--2q_0)
$$

to the arc, using just two new summands and changing the weight of $q_0$. By linearity in row 2, the bracket would vanish if the row 1 perturbation were omitted. The actual bracket belongs to $t^B(V^{\otimes n})[[t]]$. The modified tensor is integral and still specializes to $P_n$. The difference from the Boolean arc may have arbitrarily high order by increasing $B$.

In the prefix–suffix moment matrix, take both subsets to be the full set of non-anchor labels in increasing order. Its prefix uses the first $n-1$ rows and its suffix uses the last $n-1$ rows. Row 2 occurs twice, at letters 3 and 2, respectively. Before perturbing row 1 the new summands contribute to this entry exactly

$$
t^{-M}t^{2(n-2)}
\big((t+t^2)^2+(t-t^2)^2-2t^2\big)
=2t^{2n-M}.
$$

The row 1 perturbation contributes an integral term since $B>M$. The original moments are integral as all original scalar weights have pole order $n-1$ and overlapping entries use more than $n$ coordinates with positive order. Thus this entry has pole order $M-2n$.

The enlarged family of generic simple tensors is linearly independent. For the Boolean tensors, evaluating one slot on each required non-anchor label and all other slots on $e_1^*$ gives the subset containment matrix times nonzero powers of $t$. It is invertible. To distinguish the two new terms modulo the Boolean span, send rows 1 and 2 to the exterior product and contract the other rows by $e_1^*$. It kills all Boolean terms and sends $q_-$ to a nonzero multiple of $x\wedge v$. Modulo that line the image of $q_+$ is $t^B e_2\wedge(x+t^2v)$, which is nonzero since $x,v,e_2$ are linearly independent. This proves independence even when the tensor error is arbitrarily high.

Over an algebraic closure in characteristic two, choose distinct nonzero scalars $a,b$, use row 2 perturbations $at^2v$ and $bt^2v$, and give their tensors and $q_0$ the extra coefficients $b,-a,a-b$, multiplied by $t^{-M}$. Both the constant and linear parts still cancel. The repeated-row coefficient becomes $ab(a-b)t^{2n-M}$ plus an integral term, and the independence argument is unchanged.

These arcs have $2^{n-1}+2$ terms. They show that tensor integrality and independence of the generic simple tensors alone cannot force the repeated-row moments to be integral. A comparison theorem in an exact-length or shorter family requires further information about the arc. The broader distinction between ordinary and border decompositions is visible in the unit-evaluation argument in Liu's ordinary rank proof. [Liu, Lemma 2.1 and Theorem 5.1](https://hexagonmath.org/pdf/2611.01113v1)
