# Sharp integral catalyst dimensions from Galois actions

Let $L/k$ be a finite Galois extension with group $G$. Set $\mathcal O=k[[t]]$, $\mathcal R=L[[t]]$ and take $d\ge3$ tensor legs. We consider exact integral restrictions, meaning application of one $\mathcal O$-linear map on each leg. A catalyst is a nonzero tensor $C$ used as the same factor on both sides of a restriction, grouping corresponding legs.

For a finite nonempty $G$-set $X$ with a $G$-invariant integer weight $w(x)\ge0$, define a $d$-tensor $T_X$ over $\mathcal O$ as follows. On an orbit $G/H$ of weight $a$ use the multilinear form
$$
 t^a\operatorname{Tr}_{L^H/k}(x_1\cdots x_d)
$$
in a $k$-basis of the fixed field. Take the direct sum over orbits. Equivalently after extension to $\mathcal R$ this is the diagonal
$$
 \sum_{x\in X} t^{w(x)}e_x^{\otimes d}
$$
with the labels permuted by $G$ in the semilinear action. Indeed evaluation at the embeddings identifies $L^H\otimes_k L$ with a product of copies of $L$ indexed by the cosets, carrying trace to sum. This is an integral invertible basis change since it is already invertible over the constants.

Fix a finite list of pairs $(X_j,Y_j)$ with the same multiset of weights on the two sides of each pair. Say $H\le G$ is **admissible** if for every $j$ the two weighted sets restricted to $H$ are isomorphic, by a weight-preserving equivariant bijection. The trivial subgroup is admissible.

**Theorem.** The least possible dimension in each leg of a common catalyst for the restrictions
$$
 T_{X_j}\boxtimes C\longrightarrow T_{Y_j}\boxtimes C
 \qquad\text{for every }j \tag{1}
$$
is exactly
$$
 c=\min_{H\ {\rm admissible}}[G:H].
$$
These minima are attained simultaneously. All the restrictions in (1) are automatically integral isomorphisms on minimal supporting spaces.

More precisely, extend $C$ to $\mathcal R$ and take its canonical decomposition by primitive idempotents of the integral centroid on minimal supports, as defined below. Then (1) holds **if and only if** the stabilizer in $G$ of each summand is admissible. The possible tuples of flattening ranks of common catalysts are exactly the nonempty finite sums of vectors
$$
 [G:H](r_1,\ldots,r_d),\qquad
 H\text{ admissible},\qquad
 1\le r_i\le\prod_{b\ne i}r_b\quad\text{for all }i,
 \tag{2}
$$
with integers $r_i$.

The common-weight hypothesis gives isomorphism over the splitting field. Thus [the weighted comparison argument](ResidueGap2.md#1-the-weighted-comparison) makes all these pairs indistinguishable by the nonarchimedean weighted box functionals of the anonymous project *gln*, [functional definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean). Here we determine the cost of returning the same auxiliary tensor under exact integral maps.

## 1. Minimal supports and integral isomorphism

On each leg of a tensor over either valuation ring, take the span of its flattening columns over the fraction field and intersect with the given free lattice. This is a direct summand since the quotient is torsion free over a discrete valuation ring. Its rank is the corresponding flattening rank. The tensor belongs to the tensor product of these summands, as seen by choosing bases adapted to them. We may compress to these spaces and expand by zeros with integral maps. This compression commutes with extension from $\mathcal O$ to $\mathcal R$, by the adapted bases. In particular $C$ can be assumed concise, meaning that each flattening has full rank over the fraction field. Each $T_X$ is concise and products of concise tensors are concise by the product rule for matrix ranks.

Fix a comparison in (1). Its two concise tensors have matching dimensions and become isomorphic by integral invertible changes over $\mathcal R$ because their label weights agree as multisets. For a leg of dimension $n$, consider the minimum $t$-adic valuation of the nonzero minors of order $n$ of its flattening. This minimum is finite and invariant under integral invertible changes, and is unchanged by extension of the constant field. In an integral restriction between tensors of these dimensions the local maps must be invertible over the fraction field by conciseness. The minimum on this leg increases by at least the valuation of the determinant of its local map. Indeed that matrix acts on all $n$ rows, and the maps on the remaining legs can only form integral combinations of minors by the minors-of-products formula. Equality of the minima on the two sides forces each determinant to be a unit. This proves the assertion on isomorphisms.

## 2. A canonical finite set attached to the catalyst

For the concise tensor $C$ over $\mathcal R$ let $Z(C)$ consist of tuples of endomorphisms $u_i$ of its leg lattices for which action on $C$ in any one leg has the same result in all legs. This is the integral centroid.

Action in a single leg on $C$ is injective as a function of the endomorphism there, by conciseness. For two tuples $u,v$ and three distinct indices $i,j,l$, write subscripts for the leg of action. Then
$$
 u_i v_i C=u_i v_j C=v_j u_l C=u_l v_i C=v_i u_j C=v_i u_i C.
$$
Thus the two endomorphisms in each leg commute. Also $u_i v_i C=u_i v_j C=v_j u_j C=u_j v_j C$ for $i\ne j$, proving closure under multiplication. This makes $Z(C)$ a commutative unital algebra with coordinatewise operations.

The identity splits into a finite sum of nonzero orthogonal primitive idempotents, by repeatedly splitting any nonprimitive summand. The process terminates because each nonzero idempotent has positive rank on every leg, and the ranks add. The set of idempotents obtained is unique, since multiplying two such decompositions gives a common refinement by commutativity.

Call this finite set $A$. It is a $G$-set via the action on coefficients. For $a\in A$ the images of its projections on all legs are free direct summands. In the decomposition of $C$ according to these summands only matching tuples contribute. Indeed moving an idempotent action from one leg to another kills any putative component with distinct labels on those legs. Thus
$$
 C=\bigoplus_{a\in A} C_a .
$$
All $C_a$ are nonzero and concise in their summands. Define $v(a)$ to be the least valuation of a nonzero entry of $C_a$ in integral bases. This does not depend on the bases, since integral invertible changes preserve the ideal of entries. It is constant on $G$-orbits.

Isomorphisms conjugate centroids on all legs, and therefore permute the primitive summands preserving their entry valuations. A direct sum of concise tensors has centroid the product of their centroids. In fact the block projections belong to its centroid, so all its elements commute with the projections and are block diagonal. The defining identities then separate over the blocks. Multiplication of a tensor by a nonzero scalar leaves its centroid unchanged by torsion freeness.

## 3. Fixed points determine which summands work

For $H\le G$ use the polynomial
$$
 M_H(X)=\sum_{x\in X^H} z^{w(x)}\in\mathbb Z[z]
$$
and similarly $M_H(A)$ with weights $v$. In the splitting coordinates, the primitive summands of $T_X\boxtimes C$ are exactly the $t^{w(x)}C_a$ indexed by $X\times A$. Their valuations add. An isomorphism descended from $\mathcal O$ induces an equivariant bijection of the weighted primitive sets. Hence for each $j$,
$$
 M_H(X_j) M_H(A)=M_H(Y_j) M_H(A).
$$
If $A^H\ne\varnothing$ this gives $M_H(X_j)=M_H(Y_j)$. For a stabilizer $G_a$ the equality thus holds at **every** subgroup of $G_a$.

Recall that two finite sets for a finite group are equivariantly isomorphic if their fixed point counts agree for every subgroup. Indeed on decomposing into transitive sets, counts at a subgroup $H$ receive contributions only from orbits whose stabilizer contains a conjugate of $H$. In order of decreasing subgroup size one recovers the multiplicities of all orbit types, since the diagonal contribution per orbit is $|N(H):H|>0$ in the given group. Apply this to each weight separately for the group $G_a$. Thus every stabilizer is admissible.

Conversely suppose every $G_a$ is admissible. Fix one comparison $X,Y$ and for one $a$ in each orbit choose a weight-preserving $G_a$-equivariant bijection $f_a:X\to Y$. Extend by $f_{ga}=g f_a g^{-1}$ throughout the orbit. This is well defined. On each leg send the copy of the $a$-summand at label $x$ identically to its copy at label $f_a(x)$. These are integral invertible maps, carrying the source tensor to the target since the weights match. They commute with the semilinear $G$-actions. Returning to the original bases, the entries of the maps and their inverses lie in $\mathcal R^G=\mathcal O$. This proves the criterion.

## 4. Optimal dimensions

Every orbit in $A$ has size $[G:G_a]$ and all its summands have the same dimensions. Conciseness of a summand implies the inequalities in (2) by flattening. Hence (2) is necessary and every leg has dimension at least $c$.

For any admissible $H$, take the unweighted trace tensor $T_{G/H}$ as catalyst, i.e. every exponent is zero. Its primitive summands after splitting are exactly the size-one labels of $G/H$, so the criterion applies. This proves simultaneous attainment over all ground fields.

Over every field a tuple $(r_i)$ satisfying the inequalities in (2) admits a concise tensor. Reorder so that $r_d$ is largest. In the product of the first $d-1$ index sets, numbered from zero, choose $r_d$ distinct tuples $f(j)$ collectively meeting every value in each coordinate. Indeed first take the tuples $(j\bmod r_i)_{i<d}$ for $0\le j<\max_{i<d}r_i$. These are distinct by looking at a largest one of the first $d-1$ coordinates. Fill the remaining positions by distinct unused tuples, possible by (2). The tensor
$$
 \sum_{0\le j<r_d} e_{f_1(j)}\otimes\cdots\otimes e_{f_{d-1}(j)}\otimes e_j
$$
has full rank on the last leg by distinctness. Every other flattening on one leg has nonempty rows with disjoint supports by the last label. Tensor the preceding catalyst by any such tensor to obtain the tuple in (2). Direct sums of catalysts are catalysts by blockwise maps. This proves all assertions. $\square$

## 5. Factorial dimension and all mixed products

Let $E/k$ be separable of degree $h\ge2$ with normal closure $L$ and write $Z$ for its set of embeddings into $L$. Use $T=\Delta_1\oplus t\Delta_h$ and $S=\Delta_1\oplus t B$ with $B$ the trace tensor of $E/k$ as in [First-order obstructions](ResidueGap2.md). For each $n\ge1$ consider
$$
 U_a=T^{\boxtimes a}\boxtimes S^{\boxtimes(n-a)},\qquad 0\le a\le n,
$$
with zeroth powers omitted. Products of weighted labels have the diagonal group action and the sum of weights, as follows at once in splitting coordinates. All $U_a$ have the same weight counts. Their polynomials at a subgroup $H$ are
$$
 (1+hz)^a(1+|Z^H|z)^{n-a}.
$$
For distinct $a,b$ these are equal precisely when $H$ fixes every embedding. Since the conjugates of $E$ generate $L$, this means $H$ is trivial.

Consequently a nonzero integral catalyst enables a restriction between **any** two distinct members at equal length if and only if $G$ acts freely on its primitive summands over $\mathcal R$. The same catalyst then enables all comparisons at all equal lengths. Every flattening rank of the catalyst must be divisible by $[L:k]$, and the trace tensor of $L/k$ attains that value in every leg.

This minimum can be $h!$ for tensors of leg dimension $h+1$. For instance take $L=\mathbb Q(x_1,\ldots,x_h)$ on algebraically independent variables, $k=L^{\mathfrak S_h}$ and $E=L^{\mathfrak S_{h-1}}$ for the point stabilizer. By finite Galois correspondence the normal closure is $L$ since the action on the points is faithful. These are informal proofs.
