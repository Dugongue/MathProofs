# Products of prescribed marginals under triangular basis changes

Work over an algebraically closed field $k$ of arbitrary characteristic. Consider a nonzero tensor
$$
 D\in V_1\otimes\cdots\otimes V_h\otimes C,\qquad h\ge1.
$$
The last factor is passive. At each active leg $i$ fix an ordered basis of size $n_i$ and a positive probability list $p_i=(p_{i1},\ldots,p_{in_i})$ in decreasing order, allowing ties. The support is the set of active tuples having nonzero coefficient in $C$.

Say $D$ satisfies the **flag condition** for $p$ if after arbitrary invertible lower triangular matrices on the active coordinates its support carries a probability law with marginals $p_i$. Thus entries at higher probabilities may be added to those at lower probabilities. We will see that within equal-probability groups one may use arbitrary invertible matrices as well.

**Theorem.** Suppose $D,E$ satisfy the flag condition for $p,q$ respectively, with the same number of active legs.

1. The grouped product $D\boxtimes E$ satisfies the flag condition with probabilities $p_{ix}q_{iy}$, placing all pairs in decreasing order of their product.
2. On the direct sum in all legs the condition holds for probabilities $t p_i$ and $(1-t)q_i$ combined and sorted, for $0<t<1$. With at least two active legs the passive coordinates can also be shared instead of summed.

The product permits triangular operations mixing different pairs with unrelated individual weights. The blockwise product theorem of [*Tensor semistability and asymptotic slice rank over arbitrary fields*, Lemma 4.1](https://hexagonmath.org/pdf/2612.01299v1#page=7) allows arbitrary changes inside the separate pair blocks. We extend its method, using the bounded-exception determinant contraction of Lemma 2.1 there. We give the additional flag and tableau arguments in detail. The application to nonarchimedean weighted box functionals is given separately.

## 1. Weighted filtrations

On a based space $V$ take the projections $\pi_j$ to the first $j$ coordinates and put $p_{n+1}=0$. For a real weighted filtration $F$, whose space $F_a$ at level $a$ is spanned in a splitting basis by vectors of weight at least $a$, set
$$
 \tau_p(F)=\sum_{j=1}^n(p_j-p_{j+1})\operatorname{tr}(\pi_j F),\qquad
 J_p(F)=\sum_{j=1}^n(p_j-p_{j+1})\operatorname{tr}\exp(\pi_j F).
$$
Here $\pi_j F$ consists of the images of its spaces, and trace means the sum over weights counted with multiplicity. For the exponential use the exponentials of the weights. Write
$$
 m_p(U)=\sum_{j=1}^n(p_j-p_{j+1})\dim\pi_j U
$$
for a subspace $U$. This equals the greatest total probability of a set of coordinates restricting to a basis of $U^*$, since the greedy choice in order has $\dim \pi_j U$ coordinates among the first $j$.

Two filtrations split in common bases, by lifting bases of their pairwise intersections modulo the sum of the two next smaller intersections. Apply this to $F$ and the flag of tails of the ordered basis. The resulting splitting basis can be ordered to give a lower triangular matrix. With weights $w_x$ in that basis we have
$$
 \tau_p(F)=\sum_x p_x w_x,\qquad J_p(F)=\sum_x p_x e^{w_x},\qquad
 m_p(F_0)=\sum_{x:w_x\ge0}p_x.
$$
Only the tails at strict probability drops matter for these formulas.

For a tuple of filtrations $\mathcal F=(F_i)$ let $\nu_{\mathcal F}(D)$ be the minimum total weight on the support in any splitting bases. This is intrinsic, since the condition $\nu\ge a$ means membership in the sum of tensor products of filtration spaces whose levels sum to at least $a$, with $C$ appended. The flag condition is equivalent to
$$
 \nu_{\mathcal F}(D)\le\sum_i\tau_{p_i}(F_i)
 \qquad\text{for every }\mathcal F.\tag{1}
$$
Indeed split each $F_i$ respecting the tail flag and average over the prescribed support law. Conversely if the law is impossible in some triangular coordinates, strict separation from the convex hull of point marginals gives violating weights in the corresponding basis. The same argument with the shorter flag of strict drops proves the assertion about ties.

The condition forces full flattening rank in each active leg. Otherwise take weights zero on the minimal supporting subspace and negative on a complement, with zero weights on all other legs, contradicting (1) by positivity.

For a tensor with these full ranks, consider
$$
 \min_{\nu_{\mathcal F}(D)\ge0}
 J(\mathcal F),\qquad J(\mathcal F)=\sum_i J_{p_i}(F_i).\tag{2}
$$
The condition holds exactly when this minimum is $h$. In one direction use $e^w\ge1+w$. In the other, given a violation of (1) shift the weights on each leg by a constant so that the minimum support sum becomes zero and **every** weighted mean becomes strictly negative. Multiplying all new weights by a sufficiently small positive number makes each exponential mean strictly below one by differentiation.

The minimizing filtrations in (2) exist and are unique. For existence, in triangular splitting bases there are finitely many possible supports. For each, upper bounds on $J$ bound all weights above, and full ranks ensure every coordinate occurs, so the constraints bound the weights below. This gives compact minimizations.

For uniqueness split two minimizers together in each leg, without requiring these bases to respect the tail flags. The midpoint weights in these bases are feasible. For any such splitting basis $(v_x)$, the trace of the exponential on $\pi_j F$ equals
$$
 \max_{I}\sum_{x\in I} e^{w_x},
$$
where the projected vectors $\pi_j v_x$ for $x\in I$ form a basis of the first $j$ coordinates. This follows by greedily selecting independent images in decreasing weight order. Hence this trace is convex in the weights. For $j=n$ it is strictly convex and has positive coefficient $p_n$ in $J_p$. Thus the weights coincide in the common bases. In particular any invertible symmetry preserving the tail flags at the strict drops, allowed to act on the passive factor as well, preserves the minimizing filtrations.

This proves the direct sum assertion. Indeed the two summands together have full active ranks. The minimizing filtrations split across summands by scalar symmetries. With two or more active legs, scale the first summand on any one leg by a nonzero scalar distinct from one, and compensate by its inverse on a different active leg. With one active leg use the summed passive leg for compensation. Each restricted tuple of filtrations has nonnegative minimum weight on its own tensor. In bases respecting the separate tail flags and those filtrations, interleaving by the combined probabilities shows that $J$ is the $t,1-t$ weighted average of the two objectives. Each is at least $h$.

## 2. Lifting by initial segments

Assume now that the probabilities are rational. Choose a common denominator $b$ and in each leg put
$$
 m_x=b p_x,\quad n(t)=\#\{x:m_x\ge t\},\quad
 \widehat V=\bigoplus_{t=1}^{m_1} V(t),
$$
where $V(t)$ is the space of the first $n(t)$ coordinates. Thus $\dim\widehat V=b$. Denote by $P_t:V\to\widehat V$ projection to these coordinates followed by inclusion into the $t$th summand. Make a new tensor $\widehat D$ by summing
$$
 (\bigotimes_i P_{t_i}\otimes 1_C)D
$$
over all tuples of the labels $t_i$, recording the tuple in an additional passive factor with independent basis vectors.

**Claim.** If $D$ satisfies the flag condition, $\widehat D$ satisfies it for uniform probabilities, hence is semistable for the product of special linear groups on the active legs.

First, $\widehat D$ has full ranks. To see this for one leg, select the passive record with its label equal to $t$ and all other labels one. The flattening image of that component fills $V(t)$ since $D$ has full rank and $V(1)=V$.

Use (2) with uniform probabilities on the enlarged spaces. The unique minimizer splits on each leg across its $V(t)$, by the scalar symmetries compensating on the passive labels. Moreover, for $t<t'$ it respects projection $V(t)\to V(t')$. Indeed adding this projection from the $t$th summand to the $t'$th sends the family of maps $P_s$ to itself up to an invertible linear recombination, since the projection carries $P_t$ to $P_{t'}$. This transvection on the active leg can therefore be compensated by the inverse transpose on the passive record. Its invariance gives the required inclusions for every filtration level.

Restrict the minimizing filtrations to the summands $V_i(1)$, calling these restrictions $F_i$. The passive record with all labels one gives $\nu_{\mathcal F}(D)\ge0$. On the summand $V(t)$ the minimizing filtration contains $\pi_{n(t)}F$ at every level by the projection property. Its trace of the exponential is at least that for this image filtration. Summing over $t$ and dividing by $b$ gives a lower bound of $J_p(F)$, since $n(t)=j$ occurs $b(p_j-p_{j+1})$ times. The objective on the enlarged tensor is thus at least $h$, proving uniform balance. Its equivalence to semistability follows by Hilbert–Mumford as recalled in [the proof of Lemma 4.1](https://hexagonmath.org/pdf/2612.01299v1#page=7). This proves the claim.

By [Lemma 2.1 of the same work](https://hexagonmath.org/pdf/2612.01299v1#page=4), for all positive multiples $N$ of some fixed integer, $\widehat D^{\boxtimes N}$ has a nonzero evaluation by a product of forms on the grouped legs. On each active leg the form is a product on disjoint slots of full determinants in dimension $b$ and a form on a bounded number of exceptional slots. There is an arbitrary form on the passive leg.

Expanding the passive labels selects at least one nonzero term. Each full determinant in that term must use exactly $n(t)$ slots from summand $t$, for every $t$. Thus it factors up to a nonzero scalar and sign into determinants of **initial segments** in the original coordinates, one of each size $n(t)$ with repetitions. Pulling back the exceptional forms by the chosen maps gives forms on the same bounded number of exceptional slots of the original tensor. We obtain the following conclusion on $D^{\boxtimes N}$.

* There is a nonzero product evaluation. In a given active leg, outside $s=O(1)$ exceptional slots, the form consists of $l=(N-s)/b$ collections of initial-segment determinants. The multiset of column heights in each collection is $(n(t))_t$. When arranged as columns of a Young diagram the total row lengths are
$$
 \lambda_x=l m_x=(N-s)p_x.\tag{3}
$$

## 3. Weight of a permutation-invariant subspace

Consider a single pair of active legs $V,W$ from $D,E$ with probabilities $p,q$. Let $U\subseteq V^{\otimes N}\otimes W^{\otimes N}$ be invariant under independent permutations of the two sets of slots. Suppose a product of two forms of the kind just obtained in Section 2 is nonzero on $U$. Then
$$
 m_{p^{\otimes N}\otimes q^{\otimes N}}(U)\ \ge\ (N+1)^{-O(1)}
 \tag{4}
$$
for large $N$, using the decreasing order of product probabilities.

To prove this, choose specific basis covectors on the exceptional slots retaining nonzero evaluation, by expansion. Project to words matching these fixed letters there. In the other slots keep exactly words of the row-count types $\lambda,\mu$ prescribed by (3) on the two legs. We show that this coordinate projection of $U$ has dimension at least $f^\lambda f^\mu$, where $f^\lambda$ is the number of standard Young tableaux of shape $\lambda$.

Take a vector of $U$ with the nonzero evaluation. Apply the unnormalized signed sum of permutations independently inside every determinant column. The result is still in $U$. Terms with repeated letters within a column cancel, in all characteristics. For a column of height $j$, the smallest possible sum of letter indices of a surviving word is $1+\cdots+j$. The row-count type in (3) has exactly the sum of these minima. Thus after the coordinate projection the only surviving columns use the first $j$ letters, each once. The projected vector is precisely the product of the corresponding alternating column tensors, times the nonzero evaluation up to sign.

Permute the nonexceptional slots to place the columns according to arbitrary standard tableaux, separately in the two legs. The projection commutes with these permutations. In each tableau the least word in lexicographic order records the row of every entry. It occurs with nonzero coefficient and determines the tableau since each row is increasing. Hence the resulting products are independent, proving the dimension estimate.

Writing $M=N-s$, the hook-length formula gives
$$
 f^\lambda\ge\frac{M!}{\prod_{x=1}^n(\lambda_x+n)!}
 \ge (N+1)^{-O(1)}e^{M H(p)}.
$$
Indeed each hook in row $x$ at position $j$ has length at most $\lambda_x-j+n$, and the second bound follows from the multinomial estimate by Stirling's formula in fixed dimension. Equivalently one may use the standard-tableau count as in [Lemma 3.1 of the cited paper](https://hexagonmath.org/pdf/2612.01299v1#page=5), here for the prescribed nonrectangular shapes. Use the analogous bound for $\mu$. Every retained coordinate has probability at least a constant times
$$
 e^{-M H(p)-M' H(q)}
$$
for the respective numbers $M,M'$ of nonexceptional slots, since the exceptional counts are bounded and all probabilities positive. Independent projected coordinates extend to a coordinate basis on $U$. This proves (4).

## 4. Tensorization

Suppose the product fails the flag condition. It has full ranks. As in Section 1 there are triangular splitting bases with weights having nonnegative support sums and exponential means bounded by a common $c<1$ for the corresponding product probabilities. Take powers of these bases on $(D\boxtimes E)^{\boxtimes N}$, adding weights. These bases still respect the probability tail flags after sorting. Indeed a triangular substitution can send a coordinate only toward ones with at most its original probability. The resulting tuple is feasible in (2) and has objective at most $h c^N$.

Take the unique minimizer in (2) for this power. It is preserved by the independent permutation groups of the $D$ and $E$ slots, with simultaneous action on all legs and the passive factor. These permutations preserve the flags at strict probability drops. Therefore the level-zero spaces $U_i$ on its active legs are invariant under the two permutation groups. They satisfy
$$
 m_{p_i^{\otimes N}\otimes q_i^{\otimes N}}(U_i)
 \le h c^N
$$
by the exponential objective. Every supported tuple in splitting bases has at least one weight nonnegative. Hence the tensor belongs to the sum over $i$ of the subspaces with that leg in $U_i$ and the other legs unrestricted.

Take $N$ arbitrarily large divisible by both integers needed in Section 2. The product evaluations for $D,E$ together are nonzero on the tensor. On at least one active leg the paired form must then be nonzero on $U_i$, since otherwise the entire sum of subspaces would be killed. Formula (4) contradicts the exponential upper bound.

Finally, for real probabilities the tuples satisfying the condition in a fixed order form a rational polytope intersected with positivity. Indeed only finitely many triangular support patterns occur, and for each pattern the allowed marginals form the convex hull of the point marginals. Include the weak order inequalities. Approximate the original tuples individually by positive rational points of these polytopes, keeping any original ties by imposing their equalities. Pass to a subsequence with the same ordering of product probabilities. The closed support conditions pass to the limit, and new ties cause no problem by (1). This completes the proof. $\square$

This is an informal proof. The argument depends on the bounded-exception determinant contraction over arbitrary characteristic. In particular we do not infer the existence of a nonzero full multilinear polarization of an arbitrary invariant in positive characteristic.
