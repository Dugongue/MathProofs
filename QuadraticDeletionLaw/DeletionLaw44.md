# The quadratic deletion law for equivariant principal repair

An entire block can be wrong at a site pair, and a separate exceptional set can have arbitrary incident corruption. We give a sharp quadratic bound on the number of **additional sites** needed to recover an ideal principal square from a single equivariant answer. The loss has leading constant one at small error rates when the exceptional set is negligible. A rank-one family attains the quadratic correction and the dependence on the exceptional budget.

## 1. Statement

Let $A$ be a symmetric bilinear form on a direct sum of explicitly based spaces at $n$ sites over any field. An explanation consists of a symmetric ideal $L$ of rank at most $r\ge1$, with every nonzero row combination supported on at least $\Delta$ sites, and an exceptional set $O$ of size at most $p$. Outside $O$ at most $m$ **ordered** blocks differ between $L$ and $A$. Thus an erroneous off-diagonal block costs two. All blocks touching $O$ are unrestricted. Assume $1\le\Delta\le n$. Put
$$
 s=r+1,\qquad h=\lfloor\Delta/(6s)\rfloor,\qquad
 \beta=p+\lfloor m/(h+1)\rfloor .
$$

**Theorem 1.** Suppose $\beta\le\Delta/6$. One can deterministically output a symmetric form $M$ of the true rank, equivariant under permutations and independent local basis changes, in $(r+2)^{O(r^3)}N^{O(1)}$ operations. For every explanation there is a set $Z$ disjoint from $O$ of size $z\le\beta-p$ such that
$$
 M=L\quad\text{on the principal square outside }O\cup Z,
 \qquad z(\Delta-2p-z)\le m.
$$
In particular the number of deletions beyond the exceptional budget is at most
$$
 \left\lfloor\frac{\Delta-2p-\sqrt{(\Delta-2p)^2-4m}}{2}\right\rfloor
$$
whenever the discriminant is nonnegative. One may always take the largest integer $z\in[0,\beta-p]$ satisfying the quadratic inequality as an upper bound.

**Theorem 2.** For integers $p,z\ge0$ with $z>0$, $c=\Delta-2p-z$ even and $c\ge2z$, there is a scalar rational observation for which every permutation-equivariant reconstruction needs at least $p+z$ deletions for some rank-one explanation with $m=zc$. This holds in particular on families within the hypothesis of Theorem 1.

An earlier [agreement-core estimate](../PrincipalAgreementCores/AgreementCore31.md) gave $p+3m/\Delta$ deletions for scalar arrays at a smaller global budget. The point of the quadratic estimate is to recover even those sites beyond the first threshold that are fairly reliable. Reclassifying every site independently can count the noise on an uncertain pair twice. We instead freeze a reliable part, refit the rest against it alone, and charge errors only across the resulting disjoint sets.

## 2. Initial labels and the two classes

Call a site light in an explanation if it lies outside $O$ and has at most $h$ faulty blocks outside $O$. Let $U$ be the light set. Then $n-|U|\le\beta$. On $U\times U$ the input has at most $h$ erroneous blocks per row site.

Use the equivariant version of [Robust Basis Game, Theorem 2](../RobustBasisGame/RobustGame43.md) with site budget $\beta$ and ordinary budget $h$. Indeed
$$
 3\beta+2h\le 2\Delta/3,\qquad
 2\beta+2sh\le 2\Delta/3.
$$
It gives an equivariant initial matrix $M_0$ of the true rank agreeing on the light square of every explanation. Return zero in rank zero. Otherwise write $M_0=XJX^{\mathsf T}$ with $X$ of full column rank and $J$ symmetric nonsingular.

For each explanation take a factorization $L=QJQ^{\mathsf T}$ with $Q_U=X_U$. This is possible since $U$ preserves the full ideal rank on restriction to its square. Indeed restricting the column space loses no dimension, and the same holds for rows. The two factorizations of the common restriction differ by an invertible change of column basis, and applying a left inverse to the two equal products identifies their pairings in that basis.

Call a site **easy** if its entire observed row admits a label $y$ predicting $yJX^{\mathsf T}$ with at most $\Delta/4$ discrepant sites. Such a label is unique since the design on $U$ has weight at least $\Delta-\beta>\Delta/2$. Write $Y_i$ for this label, which need not equal $X_i$. Let $E$ denote the easy set. All other sites are called hard. These classes depend only on the data and the initial matrix. Every light site is easy since its cost is at most $\beta+h\le\Delta/4$.

Freeze the easy labels $Y_i$, which equal $Q_i=X_i$ throughout $U$ by uniqueness. Write $t=n-|E|$ for the number of hard sites. At every hard site $i$ fit the entire row of blocks on $E$ by
$$
 xJY_E^{\mathsf T}
$$
with fewer than $(\Delta-t)/2$ mismatching sites. Among qualifying labels use the one of least cost if unique. In a tie or with no qualifying fit use zero. All updates use the same frozen labels.

Both the easy-site tests and the hard-site lists are obtained exactly by the whole-site fit procedure of [Rank-Only Mixed Repair, Section 1](../RankOnlyMixedRepair/RankOnly40.md). Indeed on $U\subseteq E$ the design retains weight at least $\Delta-\beta$. The correct positions of a qualifying fit retain weight greater than $\Delta-\beta-\Delta/2\ge\Delta/3$ for each nonzero coefficient vector, and there are fewer than $\Delta/2$ other positions. The cited procedure therefore lists every fit, including joint fits with a common discrepancy set over an arbitrarily large local dimension. Only distinct labels are counted. This also proves equivariance of the rule, since the entire set of fits transforms bijectively with its costs preserved. Changes of factor frame transform labels and pairing compatibly.

Return the product of the final labels with $J$. The unchanged light labels ensure the true rank and imply that at most $\lfloor m/(h+1)\rfloor=\beta-p$ nonexceptional labels can be wrong.

## 3. Charging the cut

Fix an explanation in the frame just chosen. Let $Z$ be the nonexceptional sites whose final labels differ from their true labels $Q_i$. Partition the nonexceptional sites into the following four classes.

| Class | Size |
| --- | --- |
| Easy and correct | $n-\ell$ |
| Easy and wrong | $u$ |
| Hard and correct | $v$ |
| Hard and wrong | $w$ |

Write $G$ for the first class. Let $o=|O|$ and let $e$ be the number of exceptional easy sites. Then
$$
 z=u+w,\qquad \ell=o+z+v\le\beta,\qquad t=w+v+o-e.
$$
Here $G$ contains $U$. For a nonexceptional site outside $G$ let $d_i$ count its actual erroneous blocks toward $G$. Each such error contributes two distinct ordered blocks to the budget across this cut.

**Easy and wrong.** The chosen easy prediction against $X$ differs from the ideal prediction on at least $\Delta-\beta$ sites in $U\subseteq G$, because a nonzero scalar label difference gives a nonzero ideal row combination. Its observed cost is at most $\Delta/4$. Hence
$$
 2d_i\ge 3\Delta/2-2\beta.
$$

**Hard and correct.** Even its true label against $X$ had observed cost greater than $\Delta/4$. At most $\beta$ of that cost could be outside $U$. Hence
$$
 2d_i\ge \Delta/2-2\beta.
$$

**Hard and wrong.** Let $c_i$ be the cost of the true label against the frozen easy design. Since $E\setminus G$ has size $u+e$,
$$
 c_i\le d_i+u+e.
$$
If $c_i\ge(\Delta-t)/2$, we obtain
$$
 2d_i\ge\Delta-t-2u-2e=\Delta-o-z-v-u-e.
$$
Otherwise the true label qualified. Since the returned label is wrong, some distinct label had cost at most $c_i$, even in the tie case. On $G$ this competing label and the true label differ in at least $\Delta-\ell$ positions. Thus
$$
 \Delta-\ell\le d_i+c_i\le 2d_i+u+e .
$$
Both cases give $2d_i\ge\Delta-2p-z-u-v$.

By symmetry and disjointness,
$$
\begin{aligned}
 m&\ge 2\sum_{i\notin G\cup O}d_i\\
 &\ge w(\Delta-2p-z-u-v)+u(3\Delta/2-2\beta)+v(\Delta/2-2\beta)\\
 &\ge z(\Delta-2p-z)+(u+v)(\Delta/2-2\beta-w)\\
 &\ge z(\Delta-2p-z).
\end{aligned}
$$
The last step uses $w\le\beta\le\Delta/6$. The quadratic is increasing throughout the allowed interval for $z$. Agreement off $O\cup Z$ follows directly from equality of labels. This proves Theorem 1.

## 4. Equality examples

Use $\Delta$ scalar sites divided into groups $B_+,B_-,P_+,P_-,Z$ of respective sizes $c/2,c/2,p,p,z$. Observe ones everywhere except between $Z$ and the other groups, where the observed signs are positive toward $B_+,P_+$ and negative toward $B_-,P_-$. Use symmetry and leave the whole square on $Z$ equal to one.

For either sign $\sigma$ there is a rank-one ideal $vv^{\mathsf T}$ with all coordinates one on $B_+,B_-$ and $P_\sigma$, all coordinates $\sigma$ on $Z$, and arbitrary nonzero coordinates on the exceptional group $P_{-\sigma}$. The only nonexceptional errors are the two orientations of the rectangle from $Z$ to the opposite $B$ group. Thus $m=zc$ and minimum support is $\Delta$.

Fix any equivariant output. For each ordinary anchor $j\in B_+\cup B_-$ its entries toward $Z$ are equal, by the automorphisms permuting $Z$. For some sign $\sigma$, at least $c/2$ anchors have that common entry different from $\sigma$. Choose that explanation and assign each exceptional coordinate a rational nonzero value whose square differs from its returned diagonal value. All $p$ exceptional sites must be deleted. If any site of $Z$ is kept, all the mismatching anchors must also be deleted. Thus when $c/2\ge z$ at least $p+z$ deletions are required. This proves the asserted equality bound in this range. For fixed $p,z,r$ and arbitrarily large compatible $\Delta$ the hypotheses of Theorem 1 hold, as they do for sufficiently small positive ratios $p/\Delta$ and $z/\Delta$ at fixed rank. $\square$
