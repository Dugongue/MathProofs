# One rank for all local order profiles and all residue degrees

Fix finitely many constructible sets $U$ in affine spaces over $\mathbb Q$, each equipped with a list of polynomials $F_1,\ldots,F_b$ over $\mathbb Q$. Fix also finitely many constructible conditions over $\mathbb Q$ on tuples of nonzero leading coefficients. Use reductions of these data in positive characteristic, excluding finitely many primes.

For a complete discretely valued field $K$ with residue field $\mathbb F_{p^f}$ and a uniformizer $\pi$, take $x\in U(K)$. Record which $F_i(x)$ vanish and the signed integer orders of all the others, with $v(\pi)=1$. A leading coefficient condition tests the residues
$$
 \operatorname{ac}(F_i(x))=
 \overline{\pi^{-v(F_i(x))}F_i(x)}
$$
at the nonzero entries. A profile is the set of all order vectors for one fixed zero pattern and one such condition, allowing the vacuous condition.

**Theorem.** There is one integral symmetric three-tensor $T$ and a finite list of translates of finitely generated additive monoids in integer lattices with the following properties, for every sufficiently large $p$.

* The single number $\operatorname{rank}_{\mathbb F_p}(T\bmod p)$ determines **all profiles, simultaneously for all $f\ge1$**. Each profile is a union of members of the fixed list. Rank here is ordinary tensor rank.
* The same answer holds for every such $K$ of that residue degree, in equal and mixed characteristic, for every absolute ramification index in mixed characteristic and every choice of uniformizer.
* For each member of the list, the rule activating it is that $f$ is divisible by at least one integer in a fixed finite set determined by the rank. Thus the dependence on $f$ is periodic from the start.
* The entire infinite array of profiles has only finitely many possible values. Each has rational prime density. Under the root-count estimate of the anonymous project *gln* the corresponding log-weighted counts up to $x$ are the density times $x$ plus $O(\sqrt{x}(\log x)^A)$ for some $A$. Requiring such an estimate for all these problems is equivalent to the root-count estimate.

The first three assertions and the density statement are unconditional. The tensor depends on the fixed problems. The coefficient tests are fixed beforehand, not varying elements supplied from the growing residue fields.

This combines [cyclic Frobenius ranks](CyclicRanks.md) with the order method of [Laurent profiles](../ResolutionCrossovers/LaurentTensorProfiles.md) and [Laurent centres](../ExactPointLifts/LaurentCentres.md). Compare the anonymous project *gln* on [characteristic-zero resolution](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AlgebraicGeometry/Resolution/Statement.lean), [point counts](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/WeilConjectures/Statement.lean) and [the prime root-count statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/SquareRootCancellation/Statement.lean). We need no resolution theorem in positive or mixed characteristic.

## 1. Reducing the entire order set to finitely many residue questions

First partition by the zero patterns and into smooth locally closed pieces over $\mathbb Q$. This is possible by smooth-locus induction on reduced schemes. Compactify each smooth piece and apply projective resolution with strict normal crossings boundary, preserving that open piece. Every remaining $F_i$ is invertible on the piece, so its divisor on the smooth compactification is supported on the boundary.

Spread these finitely many models, partitions and isomorphisms over $\mathbb Z[1/N]$ for some $N$, enlarging $N$ to retain smoothness, properness and relative strict normal crossings. One can spread a finite open cover with local boundary equations and monomial expressions
$$
 F_i=u_i\prod_{j=1}^h z_j^{B_{ij}}
$$
for units $u_i$ and integral exponents $B_{ij}$. Use pieces of the cover specified by exactly which boundary divisors contain the residue point and absorb other factors into the units on the opens where they are invertible. A smooth boundary divisor may split into disjoint geometric components. At a residue point its local equation still contributes just one parameter. All these conditions are obtained by spreading finitely many charts and removing finitely many bad primes. In particular the union of the original smooth pieces still gives the required constructible partition in every remaining characteristic.


For each piece of this cover with exactly these boundary divisors, form the constructible residue condition in variables $w,\lambda$. It asks that $w$ be on the piece and $\lambda\in(\mathbb G_m)^h$, and that
$$
 \left(u_i(w)\prod_j\lambda_j^{B_{ij}}\right)_i
$$
satisfy the specified leading coefficient condition. This is a fixed constructible set over the localized integers. If it has a residue-field point, include the whole translate
$$
 B\mathbf 1 + B\mathbb Z_{\ge0}^h .
 \tag{1}
$$
The case $h=0$ contributes just the zero vector.

Indeed, properness gives a centre for any valued point on the model after base change to the valuation ring. At that centre the orders of the vanishing boundary equations are positive and their angular components are units, giving necessity. Conversely take any such residue solution and any positive contact numbers $m_j$. Set $z_j=\pi^{m_j}\widetilde\lambda_j$ for arbitrary unit lifts of the given residues. Relative strict normal crossings means these functions are part of an étale coordinate system locally at the residue point, after base change to the valuation ring. Lift the other coordinates arbitrarily with the required residues. Hensel lifting gives an integral point in the chart reducing to $w$ with the specified coordinates. Its generic point is in the original open piece, and its orders and angular components are exactly as required. No extraction of roots of the uniformizer is involved. This proves (1).

## 2. One finite group and one tensor

For each of the finitely many constructible residue questions, stratify its geometric generic set over $\overline{\mathbb Q}$ into finitely many disjoint geometrically integral locally closed strata permuted by Galois. One may start with a rational locally closed partition and on each piece take the open parts of irreducible components outside their pairwise intersections, then recurse in smaller dimension. Use a common finite Galois extension $L/\mathbb Q$ defining the strata, with group $G$. After omitting more primes, all the strata remain nonempty and geometrically integral and form the indicated disjoint partitions with Galois action. This uses spreading of geometric integrality and removal of the finitely many primes where any of the finitely many constructible identities fail.

Let $g\in G$ be a Frobenius representative. A point over $\mathbb F_{p^f}$ must lie on a stratum fixed by $g^f$ because the partition is disjoint. Conversely a fixed stratum descends to $\mathbb F_{p^f}$ and has a point over it for all sufficiently large $p$, **uniformly in $f$**. For dimension zero this is automatic. In higher dimension use the [Lang–Weil estimate](https://doi.org/10.2307/2372655) on its closure and remove the lower-dimensional complement. Degrees, dimensions and the numbers of boundary components are uniformly bounded by the fixed spread presentations, so the positive main term dominates for all the field sizes in question. Equivalently one can use the same estimates on a fixed affine embedding, since the closed sets obtained by closure and boundary of a Frobenius-stable stratum descend in that embedding.

The permitted $f$ are therefore precisely the multiples of at least one cycle length of $g$ on the given set of strata. Changing the representative or replacing $g$ by a generator of the same subgroup does not change any of these lists. Theorem 1 of [Cyclic ranks](CyclicRanks.md) now supplies a single tensor for this $L$ giving all the data from its ordinary prime-field rank. The profiles are periodic with period dividing the exponent of $G$. The complete array depends only on the cyclic subgroup class, so Chebotarev gives its densities. Theorem 2 there gives the conditional square-root error for each array, and for every union of arrays.


## 3. The converse and tensor consequences

Even **one type of profile** suffices for the converse. For an integral tensor $R$, use as variables the coordinates of a sum of $j$ pure tensors. Record all input coordinates and all output differences from $R$ as observables. Require the inputs to be integral and all differences to have order at least one, admitting zero in both requirements. This is a test on the order sets with their finitely many zero patterns at $f=1$. It succeeds exactly when $R\bmod p$ has rank at most $j$, since one may lift any residue solution arbitrarily. Use all $j$ up to the number of entries to read the exact rank. If the stated log-weighted square-root error holds for every array for all fixed problems, summing over the finitely many arrays gives it for the first moments of these ranks. For field trace tensors the means are the group averages by Chebotarev and the rank formula of [Cyclic ranks](CyclicRanks.md). Theorem 2 there yields the root-count estimate.

In fact for any prescribed $L$ one can use just these rank tests on the tensor of Theorem 1 there. Then the arrays at $f=1$ already distinguish **every** conjugacy class of cyclic subgroups of $G$. Thus the cyclic subgroup distinction in Section 2 cannot generally be coarsened.

Other direct applications to any fixed finite collection of integral tensors are as follows.

* Over $\mathbb F_{p^f}((t))$ allow arbitrary input orders and require positive order for the output differences. This gives Laurent-series border rank over $\mathbb F_{p^f}$ with the approximation taken over that field. Truncation sufficiently far out preserves those finite lower bounds and clearing denominators gives the usual shifted polynomial approximation.
* Over a finite extension of $\mathbb Q_p$ with residue degree $f$ impose any vector of lower bounds on the output orders and any pole caps on the inputs, or impose exact equality to the target by requiring zero errors. All answers at once follow from the same lists. Equal residue degree gives equal answers at good primes even when the ramification indices differ.
* Allow the zero test on the outputs and impose no integrality constraint on the inputs. This gives ordinary rank over the valued field itself. One can similarly include rank over the residue field by the first test in this section.

All these decisions are read from one prime-field rank depending on the fixed list of tensors. The theorem is about existence and the resulting order sets. It does not compare the number of lifts or allow coefficients explicitly depending on a chosen uniformizer.

