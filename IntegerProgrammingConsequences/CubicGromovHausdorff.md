# Cubic Hilbert distortion for the space of finite metric spaces

Let $\mathcal M_n$ be the isometry classes of nonempty metric spaces with at most $n$ points, in Gromov–Hausdorff distance $d_{\rm GH}$. Write $c_2$ for least distortion in Hilbert space.

**Theorem.** For $n\ge2$,

$$
\sqrt{\binom n2}\le c_2(\mathcal M_n)\le Cn^3.
$$

The lower bound, the finite-dimensional embedding theorem and the Assouad dimension calculation appear in [Euclidean embeddings and exact Assouad dimension for finite Gromov–Hausdorff spaces](FiniteGromovHausdorff.md), motivated by [Zava's questions](https://doi.org/10.2140/agt.2025.25.5153). Here we improve the quantitative upper bound when there is no restriction on target dimension. The main idea is to sample nested sets of pairs, retaining large gaps in the distance list deterministically and smaller gaps with smoothly varying probabilities. At one scale a single comparison of the retained sets controls all large gaps at once.

## 1. Nested sets and their weights

Set $m=\binom n2$. For a space $X$, list the distinct positive entries of its distance matrix in increasing order. For each value $t$ take the set $S\subset X^2$ of ordered pairs at distance at least $t$ and assign it weight $a_S$ equal to the gap from the preceding value, starting at zero. All other nonempty subsets have weight zero. Thus the positive support is a strict inclusion chain of length at most $m$, and

$$
d_X=\sum_S a_S {\bf1}_S.
$$

We recall two useful properties. A surjection $p:Z\to X$ pulls the distance matrix back to the possibly degenerate distance $p^*d_X$ on $Z$, and the positive sets simply pull back with unchanged weights. For two arrays on the same label set, the corresponding weights differ coordinatewise by at most twice the supremum difference of the arrays. Indeed each weight is the positive part of the minimum on the set minus the maximum off it, including zero in that maximum.

A subchain $T$ of the support is regarded up to equality after pullback to a common finite label set via two surjections. This equivalence relation uses fiber products for transitivity as in the companion proof. Its class $[T]$ determines the number of members, and agreement of two pulled-back chains identifies their members in decreasing inclusion order. Include the empty chain. In a given support different subchains may have the same class.

## 2. The map

For dyadic $r>0$ put

$$
\alpha(v)=\frac\pi2\min(1,\max(0,2v-1)).
$$

Select each support set $S$ independently with probability $\sin^2\alpha(a_S/r)$. In particular weights at least $r$ are always selected, and weights at most $r/2$ are never selected. Write $P_r(T)$ for the probability of the resulting subchain and $a_T$ for its list of weights in decreasing inclusion order.

Let $\nu_{r,X}$ be the probability distribution of the pair

$$
([T],a_T+rG_{|T|}),
$$

where $G_j$ is an independent standard Gaussian in $\mathbb R^j$ and the empty vector is used at dimension zero. Take $F_r(X)$ to be the square root of its density on the disjoint union of the Euclidean spaces indexed by classes, using Lebesgue measure in each, including unit mass in dimension zero. This is a unit Hilbert vector. The map is invariant under pullback. The Gaussian perturbation will allow us to compare ordered weights smoothly. The number of possible sampled chains at the critical scale will control the effect of mixing them.

Take a piecewise linear function $\psi$ zero outside $[1/2,4]$, one on $[1,2]$, linear on the two intervening intervals. Put

$$
A_r(X)=\left(\sum_S\psi(a_S/r)^2\right)^{1/2},
\qquad
\Psi(X)=\bigoplus_{r} r A_r(X) F_r(X).
$$

Each input has only finitely many nonzero summands. No arbitrary point labeling is used in the definition.

## 3. Lipschitz upper bound

Write $\delta=d_{\rm GH}(X,Y)$. By the correspondence formula, use a common finite set with surjections to $X$ and $Y$ for which the pulled-back distance arrays differ by $2\delta$ in supremum norm. Write $a,b$ for the two pulled-back weight arrays. Then $|a_S-b_S|\le 4\delta$ on the at most $2m$ indices in the union of supports.

We have

$$
\sum_r A_r(X)^2\le C m,\qquad
\sum_r r^2 |A_r(X)-A_r(Y)|^2\le C m\delta^2.
$$

The first follows from bounded overlap of the dyadic ranges. For the second, apply the reverse triangle inequality and sum coordinatewise. For any two nonnegative numbers $u,v$ at most eight scales contribute to $\sum_r r^2|\psi(u/r)-\psi(v/r)|^2$, each at most $4|u-v|^2$.

At fixed $r$, temporarily keep the full sampled set $T$ on the common labels instead of just its class. Forgetting this extra information contracts the distance between square roots of densities by Cauchy–Schwarz on each fiber. Before forgetting, the inner product of the density square roots is

$$
\sum_T\sqrt{P_{r,X}(T)P_{r,Y}(T)}
\exp\!\left(-\frac{\|a_T-b_T\|_2^2}{8r^2}\right),
$$

by completing the square. Only chains positive on both sides enter. Replacing the exponentials by one costs at most $C m\delta^2/r^2$. The remaining sum is a product of cosines of angle differences $\alpha(a_S/r)-\alpha(b_S/r)$ by independence. Its deficit from one is at most half the sum of squared angle differences, hence at most $C m\delta^2/r^2$. Consequently

$$
\|F_r(X)-F_r(Y)\|^2\le C m\delta^2/r^2.
$$

Splitting the change in the map into coefficient and unit-vector changes and using the two sums above gives $\|\Psi(X)-\Psi(Y)\|\le Cm\delta$.

## 4. One scale separates the spaces

Assume $\delta>0$. For each $r$ let $k_r$ be the number of weights in $[r,2r)$, counted across both spaces. Put $\lambda=\delta/(100\sqrt m)$. Choose the **smallest** dyadic $r$ with

$$
r\sqrt{k_r}\ge\lambda .
\tag{1}
$$

To see existence and bound the omitted weights, on any collection of scales $s$ failing (1) we have

$$
\sum_s 2s k_s\le 4\lambda\sqrt m+
2\lambda^2\sum_{s>\lambda/\sqrt m}1/s
\le 8\lambda\sqrt m .
$$

Here use $\sum_s k_s\le2m$ for the small scales and $k_s<\lambda^2/s^2$ for the others, with the last sum taken over dyadic scales. The total weight across both spaces is the sum of diameters, at least $2\delta$ by the correspondence formula. Hence a scale exists, and the sum of all weights below the chosen $r$ is less than $\delta/10$.

At least one coefficient $r A_r$ is at least $\lambda/\sqrt2$. If the other is less than half this amount, the difference of norms separates the images by $c\lambda$. Otherwise, by the identity

$$
\|aF-bF'\|^2=(a-b)^2+ab\|F-F'\|^2
$$

for unit vectors and real scalars, it suffices to prove

$$
\|F_r(X)-F_r(Y)\|\ge c\min(1,\delta/(r\sqrt m)).
\tag{2}
$$

Take any two possible chains, one on each side, with the same class. Pull back to a common set witnessing that equality. The omitted weights on the two sides sum to less than $\delta/10$. Reconstructing the distance arrays from the retained sets and omitted ones yields

$$
2\delta\le\|a_T-b_{T'}\|_1+\delta/10,
\qquad
\|a_T-b_{T'}\|_2\ge \delta/\sqrt m.
$$

In particular all opposite centers sharing a class are separated, without requiring a unique representative of that class.

If $k_{r/2}=0$, both chains are deterministic. Either the classes differ or the Gaussian inner product formula in Section 3 gives (2). Otherwise there are at most $2^{k_{r/2}}$ candidate chains per side because only weights in $(r/2,r)$ are randomized. By minimality,

$$
1\le k_{r/2}<4\lambda^2/r^2
=\frac{\delta^2}{2500mr^2}.
$$

Classify the observed pair by the nearest candidate center within its class, breaking ties in fixed order. For a sample from any component, a wrong decision requires that some opposite center beat its true center. For one opposite center the scalar Gaussian tail along the line joining the centers bounds that probability by $\exp(-\delta^2/(8mr^2))$. A union bound using the last display gives error below $1/4$ on both sides. Thus the probabilities of the first classifying decision differ by at least $1/2$. The difference of any event probabilities is at most twice the distance of the square roots of densities by Cauchy–Schwarz. This proves (2) in the random case.

Finally the larger coefficient is at least $r/\sqrt2$ as well, because $k_r\ge1$. If the smaller is less than half the larger, the norm difference already suffices. Otherwise (2) multiplied by a constant times $\max(r,\lambda)$ gives separation at least $c'\delta/\sqrt m$. Together with the $Cm$ upper Lipschitz bound this gives distortion $O(m^{3/2})=O(n^3)$.

