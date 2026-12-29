# Minimal auxiliary states and the spectra of their cuts

Let $A,B$ be unit tensors of the same finite complex format with labelled parties. Call a nonzero tensor $C$ an auxiliary state for the comparison if
$$
 A\boxtimes C \sim_u B\boxtimes C .
$$
Here $\boxtimes$ groups corresponding parties, and $\sim_u$ is equivalence by a product of unitaries, allowed to mix all registers at a party. We may normalize $C$. We use the [three-party cancellation theorem](../TensorCancellationAndWidth/Tripartite.md). No balancing assumption on $A,B$ is required until the last section.

## 1. Spectral operations on the auxiliary state alone

Across any nontrivial bipartition, take the positive Schmidt coefficients $s_j$ of a tensor $X$ with orthonormal Schmidt vectors $u_j,v_j$. For real $t$ define
$$
 D_t(X)=\sum_{s_j>0}s_j^t u_j\otimes v_j .
$$
In particular $D_1(X)=X$. Zero terms stay absent even for $t\le0$. The definition is independent of Schmidt bases. It is equivariant under local unitaries and commutes with grouped products, by the product Schmidt decomposition. The two extreme normalized limits as $t\to\pm\infty$ retain the largest and smallest positive coefficients, respectively, with their entire multiplicities.

**Lemma.** If $C$ is auxiliary, so is $D_t(C)$ for every real $t$, as are its two nonzero normalized limits. In these conclusions the compared states stay $A,B$.

For any degree $s$ take the permutation contraction $f$ given by tracing the tensor power of the rank-one projector against a separate copy permutation at each party. As in the proof of three-party cancellation these tests separate arbitrary pure tensor LU classes by averaging and Schur–Weyl duality. They are multiplicative. Equivariance on the grouped systems gives
$$
 [ f(D_t(A))- f(D_t(B)) ]\,f(D_t(C))=0
$$
for every real $t$. All three quantities are real analytic in $t$ with complex values, being finite exponential sums. If $f(A)\ne f(B)$ the first factor is nonzero near $1$, so the second vanishes identically. Thus $f(A)f(D_t(C))=f(B)f(D_t(C))$ also when the first factor at $1$ vanishes. Separation proves the assertion. Normalization and nonzero limits preserve the conclusion by continuity of every test.

In fact the same proof works for every real analytic path of equivariant operations commuting with grouped products that starts at the identity, whenever the resulting auxiliary tensor is nonzero. One can iterate different operations on different cuts. Each time the original compared states remain fixed.

## 2. Constraints at minimum local dimensions

Measure each auxiliary dimension on its actual one-party support. This is harmless since the support of a grouped product is the product of the supports. The unitaries restrict to these spaces and can be extended on unused dimensions. Fix an auxiliary with Pareto-minimal dimensions, meaning that no other auxiliary can weakly decrease all dimensions and strictly decrease one. Such a choice exists beneath any given dimension tuple.

**Theorem.** Every such $C$ is balanced. Moreover, across any cut $I\mid I^c$ and for **every distinct positive** Schmidt coefficient $s$, the normalized equal-weight vector of its Schmidt block is balanced on all the original parties in their full dimensions. Equivalently, if $P_s$ is the projector on the corresponding left singular space of rank $r_s$, then for each $i\in I$
$$
 \operatorname{Tr}_{I\setminus\{i\}} P_s=\frac{r_s}{c_i} I_{c_i},
$$
where $c_i$ denotes the auxiliary dimension. The analogous formula holds on the right.

Indeed projection to the leading Schmidt block on a one-party cut gives another auxiliary by the lemma and reduces that dimension if the positive coefficients differ. Hence $C$ is balanced. For every $t$ the transformed tensor also has minimal dimensions, since it lives in the original spaces. Its normalized one-party reductions must again be scalar. For $i\in I$ this gives
$$
 \sum_s s^{2t}
 \left(\operatorname{Tr}_{I\setminus\{i\}}P_s-\frac{r_s}{c_i}I_{c_i}\right)=0.
$$
Independence of the distinct exponentials, or Vandermonde inversion at consecutive nonnegative integers, gives each assertion. This argument proves balancedness of internal spectral blocks too. Only the extreme blocks have been asserted here to be auxiliary states themselves.

For any specified cut one may therefore choose an auxiliary that is simultaneously balanced and flat on that cut, by taking an extreme block. It keeps all minimal local dimensions. Also every positive block obeys
$$
 r_s\ge \max_{i\in I}\left\lceil\frac{c_i}{\prod_{j\in I\setminus\{i\}}c_j}\right\rceil
$$
and the corresponding bound on the other side, by the rank bound for partial trace.

## 3. Four parties and simple extreme coefficients

Suppose $A\not\sim_u B$ have four parties. On every two-against-two cut of **any** auxiliary, both the largest and the smallest positive Schmidt coefficient have multiplicity at least two. Indeed a simple extreme would give an auxiliary tensor equal to a product of two bipartite vectors on disjoint pairs. On each bipartite vector every permutation test is strictly positive. In Schmidt coordinates it is a product over cycles of the relative permutation of sums of even powers of positive Schmidt coefficients. Thus every test is nonzero on their product. Cancelling these numbers would imply $A\sim_u B$.

A stronger condition applies to a minimal auxiliary. If any positive coefficient on a two-against-two cut is simple, the two factors on that Schmidt line must each be maximally entangled across their two individual parties, by Section 2. In particular both paired dimensions agree within their pair. If they do not agree, every block has multiplicity at least two. Simple coefficients at the extremes are ruled out even when paired dimensions agree.

## 4. Equivalence of catalytic comparisons for balanced endpoints

Now take balanced unit endpoints of any order. The following are equivalent.

* For some nonzero $C$ one has a degeneration $A\boxtimes C\leadsto B\boxtimes C$.
* For some balanced $D$ one has $A\boxtimes D\sim_u B\boxtimes D$.

Moreover the dimensions of $D$ can be chosen componentwise at most those of $C$. Indeed Section 4 of the [cancellation note](../TensorCancellationAndWidth/Tripartite.md) produces LU equivalence with a common auxiliary in the same spaces, prior to the order-three step of that proof. Minimize the dimensions below that tuple and apply Section 2. The reverse implication is immediate. Thus even when comparing orbit closures in one direction, existence of some auxiliary for balanced endpoints is a symmetric relation. Nothing here reverses a degeneration using the same prescribed auxiliary.

These results concern exact finite-dimensional equivalence and orbit closure, not transformations by general measurement protocols. For a four-party instance with a genuine auxiliary see [the stabilizer construction](../TensorCancellationAndWidth/Four-v2.md).
