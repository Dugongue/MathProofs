# Alternating symmetry, finite étale groups and the persistence of forms

These five research proofs use a common principle from the Universal Engine. Keep track of the full set of comparisons, its kernel and the observable it preserves. Existence of a comparison alone would lose the signs, descent data and multiplicities used here.

## 1. Arithmetic and geometry

[Finite étale realization](geometry.md) constructs, over every field, a smooth hypersurface with trivial canonical bundle whose full automorphism scheme is any prescribed finite étale group. Every birational automorphism is regular. One can prescribe the volume sign, which becomes trivial in characteristic two. Twists realize the entire groupoid of torsors in split projective spaces.

[Persistence of forms](persistence.md) combines this realization with the arithmetic construction of cyclic extensions. For any global field and finite abelian group $B$ of exponent $m$, the entire locally trivial isomorphism fibre of one such hypersurface is $B$. Over each finite extension the restriction is explicitly $B\to B/dB$, where $d$ is the order divided by the exponent of the remaining subgroup in a fixed bicyclic splitting field. The least degree trivializing every class is exactly $m$. The least degree for an individual class detects its divisibility in $B$.

These two notes can be read together independently of the earlier tensor counting claims.

## 2. Symmetry and computation

[Oriented gate chains](circuits.md) proves a lower bound of $(1-o(1))2^n$ gates for determinant under even row symmetries alone in characteristic different from two. It holds on permutation matrices and forces depth $\Omega(\sqrt{n\log n})$ for size $O(2^n)$. A matching leading term holds in the model with unrestricted multiset operations and values. The symmetry is a hypothesis on the circuit itself. Unrestricted determinant complexity is outside the claim.

[Independent signs](chief.md) extends the earlier alternating quotient lifting argument to every alternating chief layer above the size threshold. Each such layer forces an independent binary character of the full automorphism group. In particular if the abelianization has odd order, occurrence of $A_n$ anywhere as a composition factor forces at least $\binom n{\lfloor n/2\rfloor}$ vertices for $n\ge20$.

[Semisymmetric graphs](semisymmetric.md) encodes binary tensor comparisons with a split projection whose kernel is a 2-group of derived length at most four. Every finite group occurs as a quotient by a normal 2-subgroup after the ordinary graph construction, with the derived length bound of four applying to the tensor step only. The graphs are uncolored, have diameter four and may be exponentially large. The signed counting conclusions for equation inputs invoke the earlier tensor subgroup recovery theorem, as detailed in Section 4.

## Review priorities

The circuit proof hinges on the uniform small-index analysis in the middle binomial range. The geometric proof needs the full stabilizer including tangent directions and compatibility with Galois descent. The chief factor proof needs naturality of the extended action on kernel orbits. Each dependency is identified in the corresponding proof. These are proposed results awaiting external verification and priority review.
