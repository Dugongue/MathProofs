# One quadratic prime cutoff for all residue degrees and ramification indices

Fix finitely many systems of polynomial equations over the integers with integer parameters $a$. Put $k=1+$ the total binary length of $a$. At a rational prime $p$ consider **all** finite extensions $K$ of $\mathbb Q_p$, including ramified ones. For each system record solvability in

* $K$,
* its valuation ring,
* every quotient of that ring by a positive power of the maximal ideal.

**Written theorem.** Outside a set of primes of total logarithmic weight $O(k)$, all three answers coincide and depend only on the residue degree $f$. More generally every henselian local ring with residue field of size $p^f$ gives that same integral answer. There is a family constant $M$ such that each system's yes-degrees form the union of the multiples of some subset of $\{1,\ldots,M\}$. No restriction on dimension or singularities is needed.

Thus there is a finite list of possible joint patterns up to finitely many exceptional primes. Each has a natural density with bounded denominator. A pattern of density zero occurs only among the exceptional primes. Under the [Dedekind ERH assertion in OpenAI's December 12 release](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex), the **whole distribution** is determined by finite-field tests alone at
$$
p\le Ck^2,\qquad 1\le f\le M.
$$
This is deterministic polynomial time for each fixed family and tolerates arbitrary changes to the observations at a sufficiently small fixed fraction of sampled primes. Constants are existence bounds for fixed systems. We do not claim to recover the exceptional primes or to verify ERH.

For example, for fixed partial matrix formats this computes the joint distribution of the minimum attainable determinantal ranks over all these local fields and rings simultaneously. Use the systems of minors for each rank bound. Over a ring the bound means that the indicated minors vanish.

## Why arbitrary ramification disappears

Use the finite stratification of parameter space from the [prime-field density argument](../JointPrimeDensities/), with one refinement. At the geometric generic fibre of each stratum partition the reduced schemes into **smooth**, geometrically irreducible, disjoint locally closed pieces. Remove intersections and singular loci at each step and repeat on the lower-dimensional remainder. Characteristic zero ensures termination. The procedure is Galois equivariant.

As in that argument, spread the labels over a finite étale cover and shrink each parameter stratum so that the pieces partition each geometric fibre, are nonempty and geometrically irreducible, and are smooth over the cover. For the last condition remove the constructible image of the nonsmooth locus. The pieces have morphisms into the original equations, even if those equations define a nonreduced scheme. Shrink also to ensure these morphisms and the Galois compatibilities hold as scheme maps, by spreading out the finite presentation data. Descend each labelled piece along the subgroup fixing it, so it lives over its own finite étale label scheme. This descent can also be performed on its closed support and open complement in affine space using invariant ideals. Noetherian induction and spreading over the integers give finitely many families.

For the actual parameters, the map from $\mathbb Z$ lands on the chosen stratum after inverting a nonzero integer of logarithmic size $O(k)$, using the defining inequations there. Hence at a remaining prime the label scheme is finite étale over $\mathbb Z_p$. Let $g$ be Frobenius on its geometric labels. All decomposition actions on these labels are unramified. We may also discard a fixed initial interval of small primes for uniform Lang–Weil.

A point over $K$ belongs geometrically to a unique generic piece. Its label is fixed by the absolute Galois group of $K$, so by $g^f$ since the unramified image is generated topologically by that Frobenius power. This implication applies even to points with poles in their coordinates. A point over the residue field likewise gives a label fixed by $g^f$, this time on the special fibre. These are the same permutation via finite étale specialization.

Conversely a fixed label yields a smooth geometrically irreducible piece over $\mathbb F_{p^f}$. It has a residue point by uniform Lang–Weil for the finite list of families, or immediately in dimension zero. For **any** henselian local ring with this residue field, the parameter map factors through the same stratum since the inverted integer maps to a unit. The label lifts by finite étaleness and the point lifts by smoothness. Indeed locally a smooth map has an étale chart over affine space, so lift the affine coordinates arbitrarily and use the henselian property for the chart. This gives a solution of the original equations. Reduction supplies the converse for local rings. Taking the valuation ring and then its fraction field completes the equivalence.

Now $g^f$ fixes a label precisely when a cycle length divides $f$. Take $M$ bounding all label counts. The first $M$ answers recover every yes-degree by closing the yes-indices under taking multiples. Exceptional primes need not obey this rule.

## Recovering all patterns with Dedekind zeta functions

Take the joint label splitting field with group $G$ of bounded size. Its log absolute discriminant and those of its subfields are $O(k)$ by bounded degree and the ramification estimate in the prime-field argument. A pattern indicator depends only on the conjugacy class of the **cyclic subgroup** generated by Frobenius. Indeed changing a generator of that subgroup preserves all cycle lengths.

Index rows by conjugacy classes of cyclic subgroups $D$ of $G$, and columns by the same list $H$. Form the integer matrix
$$
B_{D,H}=\#(G/H)^D .
$$
It is triangular in increasing order of subgroup size, with positive diagonal. This follows because a fixed coset requires a conjugate inclusion, and equal orders then force conjugacy. Inverting gives every indicator as a rational combination of permutation characters evaluated at Frobenius. Coefficients and denominators are bounded uniformly because only bounded groups occur. Chebotarev gives the density as the group average, so zero excludes every group element. Fix a common denominator $L$ for the averages.

At good primes each character counts degree-one prime ideals in the field fixed by $H$. The [smoothed prime ideal estimate](https://arxiv.org/abs/1312.4465) under ERH therefore gives, for the indicator $A(p)$ of a pattern reconstructed from the first $M$ tests and its density $\delta$,
$$
\frac{2}{X}\sum_{p\le X} A(p)(1-p/X)\log p
=\delta+O((k+\log X)/\sqrt X+k/X).
$$
As in the prime-field argument, prime powers and higher residue degrees cost $O(\sqrt X\log X)$ before normalization, and all exceptional primes together cost $O(k)$. Use any fixed decoding convention for inconsistent tests. Taking $X=Ck^2$ with sufficiently large constant makes the error less than $1/(8L)$. Altering an $\epsilon$ fraction of primes adds $O(\epsilon)$ since $\pi(X)\log X=O(X)$. Allow another $1/(8L)$ for numerical error and round to the nearest multiple of $1/L$. The finite fields can be constructed by exhaustive search for irreducible polynomials and the systems tested by enumeration in polynomial time in $k$, since all degrees and numbers of unknowns are fixed.
