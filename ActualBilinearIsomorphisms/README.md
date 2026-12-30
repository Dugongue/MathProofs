# Bilinear undecidability with actual isomorphisms of smooth projective schemes

Fix a nonzero integral bilinear map $B: \mathbb Z^m\times\mathbb Z^n\to\mathbb Z^p$. There is a finite alphabet of isomorphism constraints over $\mathbb Q$, using disjoint unions of Cartesian products, for which existence of smooth projective witnesses is computably enumerable complete. Each product has two factors. In the restrictive version every connected component of every unknown is one of just two fixed geometrically integral canonically polarized varieties. Even the following promise holds.

* For **every** allowed assignment in this restrictive version, the two sides of every constraint are isomorphic over every completion, over a single fixed finite extension, and in integral Chow motives over $\mathbb Q$.
* For a positive instance the isomorphisms over $\mathbb Q$ can all be obtained by permuting components and swapping product factors.
* For a negative instance even allowing arbitrary smooth projective schemes as unknowns and asking only for equality of the two classes modulo the affine line gives no solution.

There is no bound imposed on component counts. The decision problem quantifies over the unknown schemes. It does not concern testing isomorphism of two supplied schemes.

## The alphabet

Use the fixed pair $X_1,X_0$ of [Manin's systems in the comparison kernel](../ManinComparisonKernel/README.md). They occur as full one-step extension schemes on one smooth rational cubic. The first has a rational point and the second has none. They have the comparison isomorphisms in the promise. Put $D=(X_1,X_0)$.

Represent one coordinate by an ordered pair $P=(P^+,P^-)$. Addition is disjoint union on both sides, negation swaps them, and multiplication is
$$
 P\star Q=
 \big((P^+\times Q^+)\sqcup(P^-\times Q^-),
      (P^+\times Q^-)\sqcup(P^-\times Q^+)\big).
$$
In the restrictive version each side is a nonempty disjoint union of copies of $X_1,X_0$, with **equal total numbers** of components on the two sides of a pair.

Take the integral systems of [Ganz, Theorem A](https://hexagonmath.org/pdf/2612.00484v2#page=2) with at most two signed terms per row and a fixed list of right sides. For a row $\sum a_{ij} B(u_i,v_j)=c$ form the tuple of pairs
$$
 \sum a_{ij}B_\star(P_i,Q_j)-c(D\star D)
$$
using the displayed operations coordinatewise and expanding the integral coefficients by signed copies. Require an actual isomorphism between the two sides of each resulting pair. The templates are finite up to variable names, and the grouped variable incidences are unchanged. In every comparison in the promise the two sides of each input pair are isomorphic. This property is preserved by the three operations, using direct sums and tensor products for motives.

## Why the reduction is exact

In the restrictive version label each copy of $X_i$ by the formal variable $z_i$. Take the formal sum of labels on the positive side minus that on the negative side, using products of labels for product components. This bookkeeping in $\mathbb Z[z_0,z_1]$ takes $\star$ to multiplication.

For an integer $a$ take $|a|$ copies of $D$, swapping the sides for negative $a$, and add $(X_0,X_0)$ in every case. This represents $a(z_1-z_0)$. An integral solution consequently makes every output difference the zero polynomial, since the original residuals are multiplied by $(z_1-z_0)^2$. For each of the three unordered product types the multiplicities on the two sides agree. Matching them gives the promised actual isomorphisms. No cancellation principle for varieties is needed.


Conversely, for arbitrary smooth projective pairs use the difference of their classes modulo the affine line and apply the [rational component character](../ManinComparisonKernel/README.md). It counts connected components having a rational point on smooth projectives. The value on $D$ is one, and the operations become addition, negation and multiplication in $\mathbb Z$. Equality even in the quotient therefore yields a solution to every original integral row. This proves equivalence and hence completeness on the indicated input codes by Ganz's theorem.

One can impose in addition that all unknown pairs have a **common** number of components on each side, by padding with $(X_0,X_0)$ after taking the maximum. No total computable function of input length bounds the least such number on positive instances. Otherwise one could search the finite box of integer values bounded in absolute value by that number, since the component character of each pair lies in that box. This would decide the integral problem.
