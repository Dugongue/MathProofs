# Rank is constant up arbitrary towers of Henselian lifts at good primes

Let $R_1,\ldots,R_s$ be fixed tensors with integral entries. There is a finite exceptional set of primes depending on this list. At every other prime $p$, start with $K_0=\mathbb F_{p^f}$ for any $f\ge1$, and take a tower
$$
 K_0,\ K_1,\ \ldots,\ K_h
$$
in which each $K_i$ for $i>0$ is the fraction field of a Henselian valuation ring with residue field $K_{i-1}$. No restriction is placed on the length, value groups or ramification. Interpret integer entries by the prime ring.

**Theorem.** For every $R_j$ the following two numbers each stay constant from bottom to top.

1. Ordinary tensor rank over $K_i$.
2. Laurent-series border rank over $K_i$, meaning the least number of pure summands over $K_i((t))$ whose sum is integral in $t$ with constant term $R_j$.

This does not identify the two ranks with one another. The entire list at every $f$ and height is determined by the ordinary rank of one integral symmetric three-tensor over $\mathbb F_p$ as in [Cyclic ranks](CyclicRanks.md). One can include any finite list of tensor restrictions, orbit equivalences, fixed products or fixed powers.

In particular a fixed integral tensor has the same rank over $\mathbb F_p$, $\mathbb Q_p$, $\mathbb F_p((u))$ and $\mathbb Q_p((u))$ at all sufficiently large primes. The assertion is for fixed data reduced or lifted from the integers. It gives no equality for arbitrary lifts of a residue tensor.

## 1. A uniform existence lemma

Let $U$ be a constructible set presented by a fixed Boolean combination of polynomial equations over the integers. Outside a finite set of primes, the truth of $U(K_i)\ne\varnothing$ is the same throughout every tower as above. More precisely there is a finite Galois extension $L/\mathbb Q$ and a finite set $X$ with an action of $G=\operatorname{Gal}(L/\mathbb Q)$ such that at every level the condition is
$$
 X^{g^f}\ne\varnothing,
 \tag{1}
$$
for $g$ a Frobenius representative at $p$.

To prove this, partition the geometric characteristic-zero set into disjoint smooth geometrically integral locally closed strata, permuted by $G$ for a sufficiently large $L$. Use smooth opens in the separate irreducible components away from the others and repeat on the remainder. Denote the set of strata by $X$. Their stabilizer fields define the individual pieces by descent. Equivalently there is a finite étale scheme $D$ of labels over $\mathbb Q$ with geometric set $X$, together with a smooth scheme $W\to D$ of finite type whose fibres are the labelled strata. The map from $W$ to affine space over $\mathbb Q$ is bijective on points onto $U$ over every field of characteristic zero. Indeed a point lies in a unique geometric stratum, giving a rational label and a rational point on that piece.

After excluding finitely many primes, spread this presentation over the localized integers with $D$ finite étale, $W\to D$ smooth, and all geometric fibres nonempty and integral. The partition remains a disjoint locally closed partition after splitting the labels by the localized ring of integers of $L$, by constructibility. Consequently the point assertion remains true over every field of the remaining characteristics as well. In particular it does not rely on inferring rational surjectivity from geometric surjectivity of an arbitrary morphism. The labels are finite étale and the individual pieces are locally closed immersions after splitting.


Over the bottom field the labels are indexed by $X^{g^f}$. Above every available label the smooth stratum has a rational point once $p$ is sufficiently large, uniformly in $f$, by [Lang–Weil](https://doi.org/10.2307/2372655) with fixed spread data, as in [the residue argument](LocalProfiles.md). Dimension zero is immediate.

At every step a finite étale label over $K_i$ extends uniquely to the valuation ring by properness and reduces to one below. Conversely every label below lifts uniquely by Henselianity. Every point of the smooth scheme $W$ downstairs lifts to a point upstairs by smooth lifting over a Henselian local ring. Thus **labels descend and witnesses ascend**. This proves (1) by induction without changing the exceptional set. All rings used receive the localized integers, since the only possible residue characteristics in the tower are zero and $p$.

The same assertion applies to finite-type schemes with a fixed presentation, by taking a finite affine cover. For Boolean combinations of existence tests apply the assertion separately. Nothing requires arbitrary formulas with alternating field quantifiers to transfer along such a tower.

## 2. Ordinary and Laurent-series rank

Ordinary rank at most $j$ is solvability of the coordinate equations for $j$ pure summands. As the number of entries bounds the rank, finitely many applications of Section 1 suffice. The same proof works for restrictions by product linear maps and for invertible changes of basis by imposing determinant inequations.

For the Laurent-series version let $\Phi$ be the polynomial sum of $j$ pure tensors, $j\ge1$. Over $\mathbb Q$ take a smooth projective resolution $V$ of the graph closure in a product of projective spaces, preserving the smooth open graph over affine input space. Let $Z$ be the closed fibre of the output projection over the given tensor. Spread the smooth projective geometrically integral model, the graph isomorphism on the open and the projection outside finitely many primes. We use ordinary characteristic-zero resolution, as in the setting of the anonymous project *gln*, [resolution statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AlgebraicGeometry/Resolution/Statement.lean). There is no application of resolution over the remaining residue characteristics.

For any field $F$ of these characteristics or characteristic zero, Laurent-series border rank at most $j$ is now equivalent to $Z(F)\ne\varnothing$. A Laurent witness extends through the proper model and has centre in $Z$. Conversely an $F$-point in $Z$ admits an arc over $F[[t]]$ with generic point on the open graph. Here it is important that $F$ may be finite. In completed regular coordinates take a nonzero power series vanishing on the complement of the open graph locally, or the constant one if the centre is already on the graph. There are positive integer weights giving its support a unique monomial of least weight. Indeed choose weights in the real interval $(1,2)$ for each coordinate. Only finitely many monomials can be minimal, by comparison with a fixed nonzero term. Avoid their finitely many tie hyperplanes with rational weights and clear denominators. Substitution of those powers of $t$ thus does not annihilate the series. The resulting arc has the required generic point and output constant term. This extends the open-arc argument of [the proper model for border rank](../BorderRankOverQIsARationalPointProblemOnAProperModel/README.md) to finite residue fields in this spread.

Applying Section 1 to the closed fibres $Z$ proves the second rank assertion. Rank zero is simply the zero test. Finally take a common Galois extension for all the finite label sets. The cyclic subgroup at $p$ up to conjugacy determines the fixed labels at each power up to relabelling, so [Theorem 1 on cyclic ranks](CyclicRanks.md) proves the single-tensor claim.

## 3. Consequence for local order sets

The monomial lifting argument in [Local profiles](LocalProfiles.md) requires Henselianity at the last discretely valued step and the answers to finitely many constructible existence questions over its residue field. That residue field may now be any $K_i$ in the tower. By Section 1 the questions have the same answers as over $K_0$. Thus an additional Henselian discrete valuation above **any** such tower gives the very same sets of orders with the fixed angular conditions as over $K_0((t))$. The comparison concerns the top discrete order, without prescribing inner valuations of leading coefficients.

