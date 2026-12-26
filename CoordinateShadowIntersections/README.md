# Intersections of coordinate shadows near Loomis–Whitney equality

Let $E$ be a nonempty finite subset of a product of $d\ge2$ sets. Write $\pi_i$ for the projection omitting coordinate $i$, and put
$$
 t=|E|^{1/d},\quad u_i=|\pi_i E|,\quad
 u=\sum_i u_i,\quad g=u-dt^{d-1}.
$$
The finite Loomis–Whitney inequality gives $g\ge0$. Consider the sets
$$
 J_{ij}=\{x\notin E: \pi_i x\in\pi_i E,\ \pi_j x\in\pi_j E\},
 \qquad i<j.
$$
These are the spurious tuples obtained by imposing just two coordinate shadows. Equivalently they are outside intersections of lines parallel to different axes meeting $E$.

**Theorem 1.** For a constant depending only on $d$,
$$
 \sum_{i<j}|J_{ij}|\le C_d(tg+g^2).
$$
Both terms are needed already for families with $g=o(t^{d-1})$ when $d\ge3$.

The conclusion controls a different quantity from distance to a product set. Joining two projections can introduce many new tuples even when only a few points are added to a box. The square term captures that effect. For context on stability of Loomis–Whitney under symmetric difference see [Ellis, Friedgut, Kindler and Yehudayoff, Geometric stability via information theory](https://arxiv.org/abs/1510.00258). We give a self-contained proof.

The estimate has a geometric consequence. In the [projective deletion hierarchy](../ProjectiveDeletionHierarchy/README.md) the order of the permitted number of exceptional fibers can be increased from a square root of the projective parameter to a constant times that parameter, with exact equality conditional only on the availability of a disjoint box. Section 4 gives a larger unconditional range as well.

## 1. Entropy control of holes on frequent coordinates

Let $X$ be uniform on $E$, write $\mathcal H$ for Shannon entropy with natural logarithms and let $P$ be the law of $X$. Let $R$ denote the product of its one-coordinate marginals. Put
$$
 A=\mathcal H(X)-\sum_i\mathcal H(X_i\mid X_{-i}).
$$
The entropy chain rule with conditioning reducing entropy gives $A\ge0$, and
$$
 A=\sum_i\mathcal H(X_{-i})-(d-1)\mathcal H(X)
 \le \sum_i \log u_i-(d-1)\log|E|
 \le d\log\left(1+\frac{g}{dt^{d-1}}\right)
 \le g/t^{d-1}.
$$
This also proves the sum version of Loomis–Whitney used here. Ordering $i$ first in the chain rule gives
$$
 \mathcal H(X_i)-\mathcal H(X_i\mid X_{-i})\le A.
$$
Summing over $i$ and subtracting $A$ shows that the relative entropy
$$
 D(P\|R)=\sum_i\mathcal H(X_i)-\mathcal H(X)
 \le (d-1)A .
$$
Since $P$ is supported on $E$, Jensen applied to $\log(R(x)/P(x))$ gives $D(P\|R)\ge-\log R(E)$. Consequently
$$
 R(E^c)\le (d-1)g/t^{d-1}. \tag{1}
$$

Fix $0<\alpha<1$ depending only on $d$, to be chosen below. Call a label in coordinate $i$ frequent if its fiber after fixing that coordinate has size at least $\alpha t^{d-1}$. Each coordinate has at most $t/\alpha$ frequent labels. Any tuple of frequent labels has product mass at least $(\alpha/t)^d$. By (1), the number of missing tuples on such labels is at most $(d-1)\alpha^{-d}tg$. This controls the part of all $J_{ij}$ inside the product of frequent labels.

## 2. The number of shadow entries carrying rare labels

For fixed $i$, let $L$ be the number of points of $E$ with a rare label in coordinate $i$. Write $V$ for the total number of entries over the shadows $\pi_j E$, $j\ne i$, carrying one of these labels. If the nonempty rare slices have sizes $n_a$, the sum version of Loomis–Whitney inside each slice gives
$$
 V\ge (d-1)\sum_a n_a^{(d-2)/(d-1)}
 \ge (d-1)\alpha^{-1/(d-1)}L/t.
$$
For $d=2$ each nonempty slice contributes one to this count, which is the same formula. Choose $\alpha$ so the last expression is at least $2dL/t$.

Removing these slices decreases the total shadow size by at least $V$. The remaining set still satisfies Loomis–Whitney. Hence
$$
 \begin{aligned}
 u&\ge V+d(t^d-L)^{(d-1)/d}\\
  &\ge V+dt^{d-1}-dL/t .
 \end{aligned}
$$
Here we used $(1-x)^{(d-1)/d}\ge 1-x$ on $[0,1]$. Thus $V\le2g$. Summing over $i$, there are at most $2dg$ shadow entries containing **any** rare label across all the shadows, counting each entry in its own shadow.

For $x\in J_{ij}$ with a rare label, at least one of its two defining shadow entries carries such a label, since two different omissions cannot both hide the same coordinate. Fix this entry. The other shadow must agree on all shared coordinates and has just one additional coordinate to specify. For that coordinate there are at most $t/\alpha$ frequent choices, and at most $2dg$ choices with a rare label by the global shadow bound. Each compatible pair of entries determines a single tuple. Thus the total contribution for a fixed pair of omissions is at most
$$
 2dg(t/\alpha+2dg).
$$
Combining this with Section 1 proves Theorem 1. $\square$

## 3. Two different sources of missing tuples

Start with the box $[n]^d$ and remove one point for $n\ge2$. Every shadow is unchanged, so each pair of shadows creates the missing point. Here $t\sim n$ and $g$ is of order $1/n$ by the mean value theorem. A bound by $O_d(g^2)$ is impossible even for this one deletion.

Next let $d\ge3$ and add to $[n]^d$ two crossing lines of length $l$ in the first two directions, on new labels in every part, sharing their single crossing point. Keep the other $d-2$ coordinates constant on these two lines. There are $2l-1$ new points and the first two shadows grow by $l$ each. Each other shadow grows by $2l-1$. The new first and second shadows produce $(l-1)^2$ missing tuples on their common slice. Choose $n\ll l\ll n^{d-1}$ in the sense that both ratios tend to zero. Then $t\sim n$ and the increase in $dt^{d-1}$ is $O_d(l/n)$ by the mean value theorem, so $g$ is of order $l$. This forces the quadratic term even at vanishing relative excess.


## 4. Projective deletion distances

Consider $d$ copies of the point space of $\operatorname{PG}(s-1,q)$, for fixed $q,d$ and large $s$. Each has $N=(q^s-1)/(q-1)$ points and each hyperplane has $H=(q^{s-1}-1)/(q-1)$ points. Write $Q=q^{s-2}$ and $M=HN^{d-1}$. An admissible relation $W$ has each one-variable fiber contained in some hyperplane. Its deficit is $D=M-|W|$, and $\tau(W)$ is the smallest number of entries that must be deleted in order to lie inside a maximum relation, one having all fibers hyperplanes.

**Theorem 2.** There are positive constants $c,\eta$ depending only on $q,d$ such that if $k\ge1$ is an integer with $k^{d-1}\le cQ$ and
$$
 k^d\le\tau(W)\le\eta N^d,
$$
then
$$
 D\ge dQ k^{d-1}-k^d .
$$
Equality holds precisely for the following construction. Take a maximum relation $R$ and a disjoint box of side size $k$ on nonspanning sets in each part. In every fiber meeting this box intersect the old hyperplane with any hyperplane containing the new side in that direction, then add the whole box. Such a relation has $\tau(W)=k^d$. In particular equality is attainable throughout the additional range $k\le q^{\lfloor(s-1)/d\rfloor}$ subject to the stated hypothesis $k^{d-1}\le cQ$.

*Proof.* It suffices to assume $D\le dQ k^{d-1}-k^d$. Choosing $c,\eta$ small enough allows [the structural dichotomy, Theorem 2](../ProjectiveDeletionHierarchy/README.md), since $D\le dc Q^2$ and $\tau(W)$ excludes its distant case. It gives a closest maximum $R$ such that for $E=W\setminus R$ the number of coordinate fibers meeting $E$ is at most $C D/Q$ with $C$ depending only on $q,d$. These are precisely the shadow entries, so in the notation of Section 1,
$$
 u\le C D/Q,\qquad t=|E|^{1/d}\ge k .
$$
In particular $g\le u\le CdcQ$ and $t\le (u/d)^{1/(d-1)}$. We can take $c$ small enough that
$$
 C_d(t+g)\le Q/2,\qquad t<Q,
$$
for the constant of Theorem 1 and all sufficiently large $s$.

Each fiber meeting $E$ loses at least $Q$ of the entries of $R$, since it must lie in a different hyperplane. Losses counted in two directions belong to $J_{ij}$, as they are outside $E$ and both of their corresponding fibers meet $E$. Counting all pairwise overlaps bounds the excess count even at a point in three or more affected fibers. By Theorem 1 we get
$$
 \begin{aligned}
 D&\ge Qu-C_d(tg+g^2)-t^d\\
  &\ge dQ t^{d-1}-t^d+(Q/2)g .
 \end{aligned}
$$
The function $dQx^{d-1}-x^d$ is strictly increasing for $0<x<Q$. Thus the lower bound follows, with equality requiring $t=k$ and $g=0$.

Equality in the entropy and arithmetic-geometric mean steps of Section 1 forces independent coordinates of the uniform law on $E$ and all shadow sizes equal. Thus $E$ is a product of sets of size $k$. For such a box two affected fibers in different directions can intersect only in the box. Losses of $R$ on the affected fibers are disjoint and each must have size exactly $Q$, with no other losses. Consequently all entries in the corresponding hyperplane intersections remain. This proves the asserted necessity.

Conversely the indicated construction is admissible and attains the displayed deficit by disjointness of the losses. It has deletion distance at most $k^d$. No different maximum can be as close. Indeed its normalized symmetric difference from $R$ would be at most $2(D+2k^d)/N^d$ by the triangle inequality. This is arbitrarily small for sufficiently small $c$ and large $s$, using $k^{d-1}\le cQ$. Distinct maxima are separated by a fixed positive fraction by [global tensor uniqueness](../GlobalProjectiveTensor/README.md) and [the exact form description](../ExactProjectiveFibers/README.md). This proves the distance assertion. Decrease $c$ if necessary to ensure $k^d\le\eta N^d$.

For explicit attainment identify the vector spaces with $\mathbb F_{q^s}$ in a polynomial basis. Use the maximum relation testing whether the constant coefficient of the product of the representatives vanishes. Each one-variable test is a nonzero linear functional because the other representatives are nonzero. Use on each side representatives of polynomials of degree at most $\lfloor(s-1)/d\rfloor$ with constant coefficient one. They give distinct points in a proper subspace and every product still has constant coefficient one, since no degree reduction occurs. Choose any $k$ such points per part. This proves the last assertion. $\square$

The estimate also gives a quantitative form of rigidity. Under the same structural hypotheses and smallness of $D/Q^2$, the excess of $D$ over $dQ t^{d-1}-t^d$ controls the actual sum excess of the projections with factor $2/Q$. This follows directly from the penultimate inequality without requiring $t$ integral.
