# Strict orbit drops and semistable cancellation

The factors are labelled and complex. For nonzero tensors of common format let $A\leadsto B$ denote that $B$ belongs to the product-GL orbit closure of $A$. Call this strict if the orbits differ. Use grouped products $\boxtimes$. For a nonzero tensor $A$ let $\delta(A)$ be its affine GL orbit dimension, in the indicated ambient spaces.

## 1. Strictness survives every nonzero multiplier

For any number of factors, any $A\leadsto B$ and any nonzero $C$,
$$
 \delta(A\boxtimes C)-\delta(B\boxtimes C)
 \ \ge\ c(C)\,[\delta(A)-\delta(B)] ,
 \qquad
 c(C)=\dim\bigcap_i L_i(C)\ge1,
$$
where $L_i(C)$ is the space of images of $C$ under arbitrary endomorphisms on its $i$-th factor. In particular no strict degeneration becomes an isomorphism after multiplication. There is no conciseness requirement. For concise tensors of order at least three $c$ is the centroid dimension.

**Proof.** The tangent space of a GL orbit at $X$ is $\sum_i L_i(X)$, by differentiating the action. Each
$L_i(X\boxtimes C)=L_i(X)\otimes L_i(C)$ after regrouping, by spanning the local endomorphisms by pure products. Write the ambient tensor space of $C$ as $J\oplus W$, where $J=\bigcap_i L_i(C)$. Since every $L_i(C)$ contains $J$, we have
$$
 \delta(X\boxtimes C)=
 c(C)\delta(X)+
 \dim\sum_i L_i(X)\otimes (W\cap L_i(C)).
$$
The last dimension is the rank of a matrix of linear forms in $X$, by using fixed bases of the indicated intersections and of the endomorphism spaces. It is constant along each GL orbit. Rank cannot increase at a specialization. A proper orbit in an orbit boundary has strictly smaller dimension, and $C\in J$, proving the claims.

In particular for any positive $m$,
$$
 \delta(A^{\boxtimes m}\boxtimes C)-\delta(B^{\boxtimes m}\boxtimes C)
 \ \ge\
 c(C)\bigg(\sum_{j=0}^{m-1}c(A)^j c(B)^{m-1-j}\bigg)
 \big(\delta(A)-\delta(B)\big).
$$
Replace one copy at a time. The identity $c(X\boxtimes Y)=c(X)c(Y)$ follows by intersecting the simultaneous conditions on both factors separately. The first inequality is sharp, for instance with a scalar auxiliary tensor. More generally if the two sets of one-leg action spaces have constant individual dimensions along the specialization and the auxiliary spaces modulo their common intersection form an internal direct sum, equality holds by the displayed tangent formula.

## 2. A semistable target forces semistability of the source

Call a tensor semistable if zero is outside its orbit closure for the product of special linear groups. Write $T_0$ for a unit balanced representative of the unique closed orbit in that closure, rescaled to unit norm, well-defined up to local unitaries by Kempf–Ness. Call $T$ polystable if it is semistable and already in the closed orbit before normalization.

**Theorem.** Suppose $A,B$ have the same format, $C\ne0$, $B$ is semistable and
$$
 A\boxtimes C\leadsto B\boxtimes C .
$$
Then $A$ is semistable. For any number of parties some nonzero auxiliary tensor $D$ satisfies $A_0\boxtimes D\sim_u B_0\boxtimes D$. In three parties $A_0\sim_u B_0$. In three parties, if either $A$ or $B$ is polystable, the original comparison holds if and only if $A\leadsto B$.

**Proof.** Use [the weighted flags of Section 4](../TensorCancellationAndWidth/Tripartite.md), with $a_i$ the common dimensions of $A,B$. Recall that the auxiliary tensor supplies optimal weights $w_i$, an initial tensor $C_0'$ of weight $b=\sum_i a_i\operatorname{Tr}(w_i^2)>0$ and a normalized minimum representative $D$ for the block kernel there. We use a prime to distinguish this initial tensor from a balanced representative. Put $z_i=I_{a_i}\otimes w_i$.

For every semistable $T$ of those dimensions the block kernel orbit closure of $T\boxtimes C_0'$ contains a nonzero multiple of $T_0\boxtimes D$. Indeed the special linear action on the first factor lifts into the kernel since the infinitesimal determinant weights on that factor are scalar on each leg. The auxiliary kernel lifts as in the cited proof. Both actions commute, so the two limits can be taken independently. The resulting representative has densities $z_i$ and is critical for the block kernel. Thus the same convex hull proof gives the upper bound $b$ on minimum support weight for any flags of norm $\sqrt b$ on $T\boxtimes C$, with equality only at the lifted flags.

If $A$ were unstable, Hilbert–Mumford would yield in suitable bases traceless weights $u_i$ of strictly positive minimum weight on $A$. On the product, the weights $z_i+\epsilon u_i\otimes I$ increase the minimum by a strictly positive multiple of $\epsilon$ and the squared norm only by $O(\epsilon^2)$, by orthogonality. After rescaling to norm $\sqrt b$, the minimum would exceed $b$. Transport the flags by a degenerating sequence and take a convergent subsequence. Closedness of the condition that the minimum is at least the specified value gives a contradiction at $B\boxtimes C$.

With both sides semistable, uniqueness of the limiting flags gives the graded block degeneration as in the cited proof. The kernel closure and scalar argument there now identifies $A_0\boxtimes D$ and $B_0\boxtimes D$ by local unitaries. In three parties cancel $D$. If $B$ is polystable this gives $A\leadsto A_0\sim_u B_0\sim_{\rm GL} B$. If $A$ is polystable it instead gives $B\leadsto A$. The latter specialization cannot be strict by Section 1 and the assumed reverse comparison after multiplication. This proves the equivalence.

**Power version.** The same three-party conclusion holds if the hypothesis uses matched powers $A^{\boxtimes m},B^{\boxtimes m}$ for any $m\ge1$. A semistable tensor has semistable powers since its special-linear degeneration to a nonzero multiple of a balanced tensor lifts to powers, whose limit is still balanced up to scale. An unstable tensor has unstable powers by lifting a destabilizing weight on one copy. Hence we can cancel the auxiliary and then take the local unitary root of the balanced representatives. The strictness argument applies to powers by Section 1.

## 3. Consequences and limits

If two semistable three-tensors have different balanced representatives up to local unitaries, all matched positive powers remain incomparable under degeneration with any nonzero common auxiliary. If the representatives agree and one tensor is polystable, the direction toward the polystable one always works. The reverse works only for tensors in the same GL orbit.

In **every** order a strictly semistable tensor multiplied by a polystable tensor cannot be polystable. Take its special-linear specialization to a nonzero closed orbit, keeping the other tensor fixed. The specialization remains strict by Section 1, and the special-linear maps lift since determinant one is preserved on repeating a factor. This excludes the premise of Observation 11 in [Local Transformations of Multiple Multipartite States](https://arxiv.org/abs/2007.06256), without excluding reversible catalysis by other mechanisms.

The argument does not classify products of two unrelated nonclosed orbits with equal closed representative. In order four even balanced representatives can require the common auxiliary, as shown in [the four-party construction](../TensorCancellationAndWidth/Four-v2.md).
