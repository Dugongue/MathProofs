# A componentwise local test for exact integral tensor catalysis

Take nonzero integer three-tensors $X,Y$ of the same format. A witness at denominator $D>0$ consists of a nonzero tensor $K$ of format $(d_1,d_2,d_3)$ and three square site maps satisfying
$$
 (A\otimes B\otimes C)(X\boxtimes K)=D^3(Y\boxtimes K).
$$
Here $\boxtimes$ groups corresponding sites. All entries belong to the indicated ring. Width means $\max_i d_i$. We use the setting of [Liu and Liu](https://hexagonmath.org/2612.09147v1), who compare local marked series. We give a different compatibility criterion requiring no matching word values. It allows an increase of width. See also [Liu on denominator spectra](https://hexagonmath.org/2612.08714v1).

**Theorem.** From $X,Y$ and a width bound $d$ one can compute a finite list of positive integers $b_i$ and a bound $M$ such that

* an algebraic-integer witness of width at most $d$ exists exactly when some $b_i$ divides $D$,
* in that case an ordinary integer witness exists of width at most $M$, independent of $D$.

Each list entry comes from a single geometric irreducible component of a determinantal locus. At the finitely many relevant places it is enough to make independent local choices on that component. As $d$ increases the resulting sets exhaust the ordinary integral spectrum. There is no computable bound on how far to go even to decide membership of 1 on the binary family of [Barez, Theorem C](https://hexagonmath.org/2612.06915v1), assuming that preprint's theorem.

## 1. Eliminating the catalyst before taking components

For each allowed format take the affine variety $V$ of triples of matrices over $\overline{\mathbb Q}$ for which the equation with $D=1$ has a nonzero catalyst. It is closed, defined by vanishing of all full column minors of the coefficient matrix acting on the unknown entries of $K$. In particular we do not require a unit entry of the catalyst at any prime. Over a number field, a nonzero kernel vector can be made integral by an ordinary integer multiple. The same observation holds locally. At denominator $D$ the variety of triples is $DV$ by scaling all three maps.

Take a geometric irreducible component $Z$ of $V$, defined over a number field $E$. For each finite place $v$ above $p$ define
$$
 t_v=\min\{j\ge0:p^j Z\text{ has a point integral over the valuation ring in }\overline{E_v}\}.
$$
Here $j$ is integral and the components are transported using the chosen place of $E$. Any one algebraic point gives finite upper bounds at all places and zero bounds outside a finite list, enlarging the field of definition to include its coordinates if desired. Extending the field repeats the local tests. At $v$ the integral point condition on $DZ$ is precisely $v_p(D)\ge t_v$ by unit scaling of the ambient coordinates. Consequently the entry for $Z$ is
$$
 b_Z=\prod_p p^{\max_{v\mid p} t_v}.
$$
Indeed [Rumely's local-global theorem, Arithmetic over the ring of all algebraic integers](https://math.uchicago.edu/~shmuel/lg-readings/Rumley.pdf) applied to the geometrically irreducible affine variety $DZ$ gives an algebraic-integer point exactly under these local conditions. Taking a kernel vector as above finishes both implications. Geometric decomposition, finding an algebraic point and testing finitely many local conditions are effective by polynomial ideal algorithms over algebraic numbers and quantifier elimination for algebraically closed valued fields, as in the decision argument of Rumely. Equivalently after obtaining the finite exponent bounds one may test each candidate scaled component directly by Rumely's global decision procedure. Coefficients can be handled in a fixed number field, or by adjoining an integral primitive element variable satisfying its minimal polynomial after clearing coefficient denominators. In the latter test a conjugate solution transports back by an automorphism.

## 2. Simultaneous descent

Choose a witness at each $b_Z$ by enumeration, in a number field $L$. Regard each site space $L^{d_i}$ as rational with lattice $\mathcal O_L^{d_i}$. Each matrix block acts integrally in an integral basis. To lift the catalyst, after scalar extension to a normal closure split each site into summands indexed by embeddings of $L$. Put the conjugate of $K$ on each triple of equal embeddings and zero on all other triples. This nonzero tensor is Galois invariant, hence rational, and the block maps preserve the splitting and act by the corresponding conjugates. Thus the equation holds over the rationals with integral maps. Clear the tensor denominators alone. The width is at most $d[L: \mathbb Q]$. Taking the maximum for the finite list (or 1 for an empty list) and scaling the maps by $D/b_Z$ proves the assertion. An integer witness already qualifies as an algebraic-integer witness, proving exhaustion. A recursive stopping bound for the test at 1 would decide the cited undecidable alternative.

## 3. Convexification with one common catalyst

In fact we can enlarge the list at each finite stage and still give a uniform bound. Let $S$ be the union of the prime supports of the entries. In $\mathbb R^S$ take the convex hull of their exponent vectors plus the nonnegative orthant. **Every** denominator whose restricted exponent vector belongs to this polyhedron has an integer witness. A single nonzero integer catalyst suffices simultaneously for all those denominators, with maps depending on the denominator.

For a nonempty list it suffices to check the finitely many integral points in the box between zero and the coordinatewise maxima that belong to the polyhedron, since clipping to those maxima preserves membership. At each such point let $D$ be the corresponding positive integer supported on $S$. Rational linear feasibility gives nonnegative integers $n_i$ of sum $q>0$ such that $\prod b_i^{n_i}$ divides $D^q$. Tensor the integer witnesses with these multiplicities and scale the maps by the quotient. This gives a conversion of $X^{\boxtimes q}$ to $(D^3Y)^{\boxtimes q}$ returning a catalyst $K$. With $Z'=D^3Y$ use
$$
 K\boxtimes\bigoplus_{i=0}^{q-1}
 X^{\boxtimes(q-1-i)}\boxtimes (Z')^{\boxtimes i}.
$$
On the summand $i=0$ use the conversion to reach output summand $q-1$. For $i>0$ simply permute sites' factors to reach output summand $i-1$. These block maps are integral. Finally tensor together the finitely many resulting catalysts and act identically on the unused ones. Nonzero tensors stay nonzero over the integers. This proves the assertion, with an effective common width. The construction also handles $S$ empty.

Thus the full spectrum is an increasing union of computable regions with simultaneous witnesses. On any fixed finite prime support it eventually stabilizes by Dickson's lemma, since every upward subset of the exponent lattice has finitely many minimal elements. The undecidability above concerns effective stabilization, already for empty support. No bound on the minimum integer width by the original $d$ is asserted.
