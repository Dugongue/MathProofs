# Geometric marginal costs for nonarchimedean tensors

Let $K$ be any field with a real-valued nonarchimedean absolute value, possibly trivial. Extend the absolute value to an algebraic closure $\overline K$. We consider $d$-tensors over $K$ with $d\ge2$ and a weight vector $\alpha_i\ge0$ with $r=\sum_i\alpha_i>0$. Write $\theta_i=\alpha_i/r$. Legs with $\alpha_i>0$ are active. All other legs may be grouped into one passive coefficient space.

In a valued extension $L$ use the cost from [Ternary product tests for ultrametric weighted boxes](UltrametricTests.md),
$$
 G_{\alpha,L}(T)=\inf\prod_{i\ {\rm active}}
 \left(\sum_x e^{u_{ix}/\alpha_i}\right)^{\alpha_i},
 \qquad
 |T'_{x_1,\ldots,x_d}|\le
 \exp\left(\sum_{i\ {\rm active}}u_{i x_i}\right).\tag{1}
$$
Here $u_{ix}$ are arbitrary real weights and $T'$ is obtained by arbitrary changes of coordinates invertible over the valuation ring of $L$. Inactive changes can be omitted since they preserve sup norms. Define
$$
 \mathcal G_\alpha(T)=G_{\alpha,\overline K}(T),\qquad
 \mathcal G_\alpha(0)=0 .
$$

**Theorem.** The geometric cost $\mathcal G_\alpha$ has the following properties.

* It is independent of the chosen extension of the absolute value and unchanged by every isometric field extension.
* It is multiplicative under grouped tensor product. Its $1/r$ power is additive under direct sum. The scalar unit has cost one and a shared diagonal of size $n$ has cost $n^r$.
* For any local linear maps $A_i$ over $K$ it satisfies
$$
 \mathcal G_\alpha((\bigotimes_i A_i)T)
 \le \left(\prod_i\|A_i\|\right)\mathcal G_\alpha(T)
$$
with maximum entry norms.
* Over every subring $O$ of $K$ with unit, it yields a functional for weighted box comparisons with any ring seminorm for height satisfying $h(1)\le1$. One can first merge sites into $d$ fixed groups.
* For the trivial absolute value $\mathcal G_\alpha=F_\theta^r$ for the geometric upper support functional defined in [Product tests with three coefficients](TernaryProductTests.md).

This extends the [two-active-leg price construction](../WeightedBoxSpectra/NonarchimedeanSlopes.md) to all marginal weights after passing to geometric bases. We do not assume an integral minimizer over the original field. We use the [flag product theorem](FlagProducts.md), which relies on the determinant contraction in [*Tensor semistability and asymptotic slice rank over arbitrary fields*, Lemma 2.1](https://hexagonmath.org/pdf/2612.01299v1#page=4).

## 1. Basic reductions and attainment

Existence and conjugacy of extensions of valuation rings to an algebraic closure are recalled in [the extension theorem for valuations, Theorem 3.3](https://math.huji.ac.il/~temkin/teach/math599/2010/Independence_of_valuations.pdf#page=4). The real normalization is forced on algebraic extensions. Indeed for any nonzero algebraic element two terms in a polynomial relation have the same largest value, so a positive integral power of its value belongs to the old group. The resulting logarithmic value is in the divisible hull of the old logarithmic group. Thus the geometric cost is unambiguous.

The following elementary argument applies to $G_{\alpha,L}$ for any $L$. Integral local maps cannot increase the cost. To see this, write a feasible expansion with each leg's basis vectors replaced by arbitrary integral vectors. On an active leg process those vectors in decreasing order of assigned weight. In the coordinates beyond the pivots already chosen, send any nonzero remainder onto the next coordinate by choosing a largest pivot and clearing the others by integral invertible operations. Assign that coordinate the weight of the processed vector. Thus the vector is supported on coordinates of at least its assigned weight. Earlier spans are preserved. Unused coordinates can receive arbitrarily negative weights. The new coefficient bounds hold by the ultrametric inequality and the assigned weights form sublists. The passive case is immediate.

Scaling the tensor by a scalar multiplies the cost by its absolute value by shifting all weights in one leg. Factoring out a largest entry from each map gives the claimed norm inequality. The same pivot argument permits compression onto the minimal supporting subspace of each active leg using an integral invertible change followed by coordinate projection. Adding back zero coordinates costs nothing. For the rest of the proof we work with nonzero tensors on their minimal active spaces. These spaces multiply on products and add on direct sums, by the corresponding facts for flattening images.

We describe an attainment device, also used for [matrix-space prices with dense valuation groups](../WeightedBoxSpectra/DenseValuations.md#4-attainment-in-a-valued-extension-and-descent-of-the-maps). For $L=\overline K$ choose a nonprincipal ultrafilter $\omega$ on the positive integers. Let $L_*$ be the field of bounded sequences in $L$ modulo those whose absolute values tend to zero along $\omega$. Give it the ultralimit absolute value. A nonzero class has an inverse by inverting on the set where its values exceed half their positive limit and putting zero elsewhere. This field is algebraically closed, since for a monic polynomial over it one may choose roots termwise in $L$, bounded by the maximum of one and a common coefficient bound. Its residue field is algebraically closed by lifting monic polynomials. For a nontrivial valuation the logarithmic group of $L$ is dense by divisibility, hence that of $L_*$ is all of $\mathbb R$.

We have $G_{\alpha,L_*}(T)=G_{\alpha,L}(T)$. Any integral invertible basis maps over $L_*$ and their inverses can be represented by ordinary invertible maps and their inverses over $L$ with norms tending to one along $\omega$. Indeed choose bounded representatives and take their actual inverses wherever the determinants have absolute value bounded away from zero, using the identity elsewhere. The inverses represent the given inverse classes. The coefficient inequalities in a feasible presentation then hold on an ultrafilter set with arbitrarily small positive error added to the logarithmic bounds. Apply the norm inequality to the inverse maps and let the errors go to zero. The opposite inequality follows by constant sequences.

There is a minimizing presentation of $T$ over $L_*$. Take a minimizing sequence over $L$. By shifts summing to zero normalize the largest weight on each active leg except the last to zero. A bound on cost then bounds all weights above. Each active flattening on dual vectors is injective and has a fixed linear left inverse of finite norm. Rows of an integral invertible change have norm one, and integral invertible changes on the remaining legs preserve norms. Thus in every presentation, for each index on each active leg, some entry using that index has absolute value at least a fixed positive constant. The inequalities now bound every weight below. Pass to ultralimits of the weights and to the classes of the coordinate changes. This proves attainment. If the valuation is trivial, attainment already holds over $L$ by the same bounded-weight argument and finiteness of support patterns.

## 2. A residue certificate

For now work over an algebraically closed valued field whose logarithmic value group is $\mathbb R$. In a feasible presentation of cost $C$ put
$$
 p_{ix}=e^{u_{ix}/\alpha_i}/\sum_y e^{u_{iy}/\alpha_i}.
$$
Order each active leg by decreasing $p_{ix}$, equivalently decreasing $u_{ix}$. Choose nonzero scalars $a_{ix}$ with $\log |a_{ix}|=u_{ix}$ and set
$$
 D=\operatorname{red}\left((\bigotimes_i \operatorname{diag}(a_i)^{-1}) T'\right),
 \tag{2}
$$
using the identity on the passive factor. The tensor before reduction is integral by feasibility. Its nonzero residue entries correspond precisely to equalities in the coefficient bound.

**Certificate.** A presentation attains the infimum exactly when $D$ satisfies the flag condition for $p$. This means that after any lower triangular invertible changes on the active legs over the residue field, the support admits a distribution with marginals $p_i$.

For necessity lift any such change $R_i$ to an invertible lower triangular integral matrix $\widetilde R_i$ and apply to $T'$ the matrix
$$
 \operatorname{diag}(a_i)\widetilde R_i\operatorname{diag}(a_i)^{-1}.
$$
It and its inverse are integral by the ordering of the $u$'s. The same weights are feasible, and now the reduction in (2) is $(\bigotimes_i R_i)D$. At a minimum there must be at least one tight entry. If no distribution as required exists, separation from the convex hull of point marginals gives numbers $w_{ix}$ such that every tight entry has $\sum_i w_{i x_i}\ge0$, but $\sum_{i,x}p_{ix}w_{ix}<0$. Indeed translate one leg's weights by a common scalar after strict separation. Then $u+\epsilon w$ is feasible for sufficiently small $\epsilon>0$ and the logarithmic cost has strictly negative derivative. This proves necessity.

For sufficiency we compare the presentation to any other feasible one, with weights $v_{ix}$, cost $C'$ and basis maps $M_i$ taking $T'$ to its new coordinates. Put $\log|b_{ix}|=v_{ix}$. Use integral diagonal reduction on each active leg to write
$$
 \operatorname{diag}(b_i)^{-1} M_i\operatorname{diag}(a_i)
   =U_i\operatorname{diag}(t_i)V_i,\qquad l_{ij}=\log |t_{ij}|,
$$
where $U_i,V_i$ are integral invertible and $l_{ij}$ are decreasing in $j$. This reduction uses a largest pivot, clearing its row and column by integral operations and repeating. Since multiplication by the $U_i$ preserves sup norm, the residue support of $(\bigotimes_i\overline V_i)D$ satisfies
$$
 \sum_i l_{i j_i}\le0 .\tag{3}
$$
Indeed the entries before multiplication by the $t_i$ at such positions have norm one and after multiplication have norm at most one.

Write $\overline V_i=L_i P_i R_i$ with $L_i,R_i$ lower triangular invertible and $P_i$ a permutation carrying $x$ to $\sigma_i(x)$. For example, pivot at the last nonzero in the first row, clear below by row additions and to the left by column additions, and continue on the remaining rows and columns. Applying the $L_i^{-1}$ preserves (3) since it can move entries only toward no larger $l$'s. By the flag condition we can average (3) after the permutation using the prescribed marginals before it, which gives
$$
 \sum_{i,x}p_{ix}l_{i,\sigma_i(x)}\le0.\tag{4}
$$

The following minor bound supplies the missing link to the cost.

**Minor bound.** On a single leg omit $i$. The vector $v$ majorizes the vector with entries $z_x=u_x-l_{\sigma(x)}$.

Indeed
$$
 \operatorname{diag}(b)=M\operatorname{diag}(a)V^{-1}\operatorname{diag}(t)^{-1}U^{-1}.
$$
The greatest absolute value of a minor of each fixed size is unchanged by integral invertible maps on either side, by minors of products and the same bound for the inverses. Take $X$ to be the indices of the $j$ largest $z_x$, resolving ties by earlier $x$. We show the minor of $V^{-1}$ on rows $X$ and columns $\sigma(X)$ has absolute value one.

In the residue product $R^{-1}P^{-1}L^{-1}$ a nonzero term in the minor expansion must pass through a set $Z$ with $Z\le X$ and $\sigma(Z)\ge\sigma(X)$ in componentwise order on sorted indices. This follows by triangularity of both factors. Therefore
$$
 \sum_{x\in Z}(u_x-l_{\sigma(x)})\ge
 \sum_{x\in X}(u_x-l_{\sigma(x)}).
$$

Equality is forced by the choice of $X$. Among maximizing sets $X$ has the smallest sum of indices, so $Z\le X$ forces $Z=X$. This term is nonzero by the triangular diagonals and the permutation minor. Thus the corresponding minor after diagonal scaling has log absolute value $\sum_{x\in X}z_x$, bounded by the sum of the $j$ largest $v$'s. Equality for the full determinant gives majorization.

It follows that
$$
 \begin{aligned}
 \alpha_i\log\sum_x e^{v_{ix}/\alpha_i}
 &\ge \alpha_i\log\sum_x e^{(u_{ix}-l_{i,\sigma_i(x)})/\alpha_i}\\
 &\ge \alpha_i\log\sum_x e^{u_{ix}/\alpha_i}
       -\sum_x p_{ix}l_{i,\sigma_i(x)}.
 \end{aligned}
$$
The first inequality uses convexity of the exponential under majorization. Explicitly the sums of positive parts above each threshold increase by the partial sum inequalities, and integrating these against the second derivative gives the exponential inequality. The second inequality is Jensen's inequality with weights $p_i$. Summing and using (4) gives $C'\ge C$, proving the certificate.

## 3. The trivially valued case

Consider a tensor over a trivially valued algebraically closed field $L$. At a minimum of (1) let $D_0$ consist of its tight entries, namely those with $\sum_i u_{i x_i}=0$, in minimizing coordinates. For any invertible changes within groups of equal weights on each leg the tight part becomes precisely the transformed $D_0$, with all other support entries still having strictly positive weight sum. As in Section 2, the first derivative implies that the transformed tight support carries a law with marginals $p_i$.

The same conclusion for the support of $D_0$ holds after arbitrary lower triangular changes. In fact any movement of an entry to a strictly lower weight reduces its total weight below zero. Thus the total-weight-zero part after such a change comes precisely from the invertible diagonal blocks of equal weights. This proves the flag condition.

This also identifies (1) with $F_\theta^r$. In any fixed bases and any feasible weights, for every support law $P$,
$$
 \sum_i \alpha_i H(P_i)
 \le \log C-\mathbb E_P\sum_i u_{i x_i}\le\log C,
$$
by nonnegativity of relative entropy with respect to $p_i$. With these bases fixed the optimal weights exist on the minimal spaces, and the derivative argument already provides a law on tight entries giving equality there. Minimize over the bases. Passive basis changes leave the active support unchanged, and every law on the active support lifts to the full support. Compression does not alter $F_\theta$ by monotonicity of the geometric support functional. Alternatively the fixed-basis formula on nonminimal spaces follows by setting unused weights arbitrarily negative, which gives the same conclusion without prior monotonicity.

If one passes to any algebraically closed valued extension with full real logarithmic group, the same presentation is still optimal. Indeed choose the scalars $a_{ix}$ using a multiplicative section of the logarithmic valuation on the subgroup generated by the finitely many $u_{ix}$. This is possible by choosing lifts of a basis of the finitely generated free abelian subgroup. The products of the $a_{ix}$ along tight entries are then exactly one. Reduction in (2) gives $D_0$ via the inclusion of $L$ in the residue field. The flag condition survives extension of an algebraically closed field. Failure has a witness in the form of triangular invertible matrices producing a forbidden support pattern. This is a finite system of polynomial equations and inequations, so existence over an extension implies existence over the original field by the Nullstellensatz. The certificate thus proves the assertion.

## 4. Extension, products and sums

For a nontrivially valued $K$ and an isometric extension $K'/K$, embed their algebraic closures compatibly with their valuations by the conjugacy used in Section 1. Form both ultralimit fields using the same ultrafilter, so the former embeds isometrically into the latter. A minimizing presentation over the former exists, its reduction satisfies the flag condition, and that condition persists under residue extension by the argument in Section 3. The certificate now proves optimality over the latter field. Thus the geometric cost is unchanged. If $K$ is trivially valued and $K'$ is nontrivially valued, Section 3 applies with the ultralimit field of $\overline{K'}$. For two trivial valuations, realizing any support pattern is again a question of polynomial equations and inequations over the smaller algebraically closed field, giving the same conclusion.

It therefore suffices to prove the product and sum identities in the nontrivial case. For example a trivially valued field embeds in its Laurent series field with its usual absolute value. Work in the ultralimit field of Section 1. Take minimizing presentations of both tensors.

In the product use the product bases and add the weights. The cost is the product, the probability lists are product laws, and the reduction is the grouped product of the reductions by choosing product scalars in (2). By the [flag product theorem](FlagProducts.md) the new reduction satisfies the flag condition. Hence the certificate proves multiplicativity.

For a summand of cost $C$ shift all the weights of each active leg by a constant so that its partition sum $\sum_x e^{u_{ix}/\alpha_i}$ becomes $C^{1/r}$. The shifts sum to zero. They leave the probabilities unchanged and the reduction can be kept unchanged as well, by scaling all $a_{ix}$ on a leg by the same scalar and arranging product one across the legs. Concatenate the presentations for the two summands. If the costs are $C_1,C_2$, the new cost is $(C_1^{1/r}+C_2^{1/r})^r$ and the probability lists on each summand are multiplied by the common factor $C_j^{1/r}/(C_1^{1/r}+C_2^{1/r})$ for that summand.

The new reduction is the direct sum of the reductions, with any unused passive coordinates omitted. The sum case of the flag theorem applies, using the shared scalar passive space when all legs are active. By the certificate this attains the infimum. Zero summands are harmless by compression. The normalization follows directly from (1) in dimension one and then by taking direct sums.

Finally, multiplicativity gives the weighted box conclusion by [Section 4 of Ternary product tests for ultrametric weighted boxes](UltrametricTests.md#4-from-multiplicativity-to-weighted-box-comparisons), applied in $L=\overline K$. In particular the changes of basis may use algebraic elements outside the domain $O$ while the separating product tests use only $0,1,-1$ in $O$. The comparison is that of the anonymous project *gln*, [hulls](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Hull.lean) and [functionals](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean). $\square$

These proofs are informal. The geometric definition matters. The argument by itself does not identify the cost over the original valuation ring with its geometric version, or classify all weighted box functionals.
