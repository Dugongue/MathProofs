# One determinant constraint for arbitrarily many projective Lie factors

Work over a fixed finite field. Suppose a comparison system includes ordered copies of the three-space commutator tensor of [the projective traceless Lie algebra](Projective.md). Their sizes may differ from one occurrence to the next and each side may use independent bases. Allow arbitrary additional linear and bilinear maps in the system. In particular the possible actions on a given occurrence may be a very small subgroup, and those on different occurrences need not be independent.

**Claim.** One ordinary TI instance suffices to prescribe any polynomial list of monomials in the individual mode determinants of all these occurrences. This also applies to determinants on filtered spaces when the displayed occurrences act on the consecutive quotients. Coefficients and desired nonzero values may be supplied separately for each monomial.

Use the recovered frames to work in standard coordinates at each occurrence. Use separate copies with identity links before rebasing if a space occurs more than once. Retain the additional maps with the same rebasing and absorb the known frame determinants into the prescriptions. For each occurrence introduce two one-dimensional spaces $S,T$. For mode spaces $X,Y,Z$ include multiplication arrows
$$
 S\times Y\to Z,\qquad T\times X\to Z
$$
using the model identifications. For any allowed comparison
$$
 (F,G,H)=(sP,tP,stP)
$$
these force exactly $s,t$ on the two lines. A further copy of $L$ linked by $S\times L\to X$ now has forced action $P$, a genuine Lie automorphism.

Attach the exterior quotient $C$ of Section 2 of the linked proof by the surjective-on-span map $L\times L\to C$. Its action is the lift of $P$. Take the dual and the third tensor power using evaluation into a pinned line and the canonical product arrows. Attach the two-dimensional space of invariant trilinears of Section 3 by its inclusion in that tensor power. Conjugation fixes both cyclic traces. The lift of negative transpose interchanges them with a minus sign. Consequently the exterior square of this two-dimensional space, forced by one more wedge arrow, carries a scalar $r$ equal to $1$ for inner actions and $-1$ for the other component. In characteristic two both values agree, as required.

For $a=n(n+1)/2-1-\dim(C\cap kI)$ and $d=\dim L$, the required lines therefore carry
$$
 s^d r^a,\qquad t^d r^a,\qquad (st)^d r^a .
$$
Create them and all their prescribed products using multiplication of lines, reducing exponents modulo $q-1$. Marking a nonzero vector and its desired image imposes the required scalar, with a common pinned line as the domain of the marking maps. Its own nonzero multiplication pins that line. For filtrations use inclusions for the successive spaces and projections for the quotients, accounting for the known basis change between the original and adapted bases. Determinants multiply down the diagonal.

Every original comparison satisfying the prescriptions has all the indicated lifts. Conversely the forced actions ensure the prescriptions on the same original comparison. All additional dimensions and numbers of maps are polynomial. To pack the ordered system, take separate slots for spaces and argument and value occurrences, with identity links to the corresponding spaces. Pin the coordinate algebra of slots by a first basis vector and its forward shift, and make it act by slot projections on the direct sum. Bundle links, linear maps and bilinear maps separately by direct sums, with mixed terms zero. This gives a constant number of tensors of bounded order, hence one ordinary TI instance by [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135).

For application to an unaugmented input, the flags and auxiliary commutator tensors must be available and must admit extensions of all original comparisons under consideration. No assumption about the size of their projected automorphism groups is used.
