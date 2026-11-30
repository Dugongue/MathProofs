# Ten consequences of Grochow’s Question 6.6

The constructions concern the circuit-oracle order on polynomially bounded families. These are informal proofs. The comparisons and lower bounds are nonuniform. The computable coefficients in rank 9 come without an efficient generation bound. The rank reflects the scope of the theorem and its connections to proof complexity, algebraic geometry or invariant theory. [Grochow’s original questions](https://bulletin.eatcs.org/index.php/beatcs/article/download/607/626#page=17)

| Rank | Theorem | Proof |
| --- | --- | --- |
| 1 | Over every finite field, a principal smooth graph hypersurface can have no minimal circuit degree, even among families nonzero at every index. Each member has a strictly smaller degree. This extends the earlier infinite-field answer to all fields. | [Principal finite-field construction](Orders.md#a-principal-smooth-prime-ideal-with-no-minimal-degree-over-a-finite-field) |
| 2 | For any finite ground field, every divisor-downward-closed set of extension degrees occurs as the exact strictness profile of a pair of circuit degrees under scalar extension. In particular, strictness can disappear already in a quadratic extension. | [Field-extension profiles](FieldsAndGeometry.md#all-divisibility-profiles-under-finite-scalar-extension) |
| 3 | Geometric IPS certificate degrees can have no minimal element over every infinite field, for algebraic input systems with polynomially many variables and axioms and degree at most linear in the input parameter. | [Geometric IPS](ProofSystems.md#2-geometric-ips-with-uniformly-polynomial-degree-input) |
| 4 | Ordinary algebraic IPS admits the same absence of minimal degrees over all infinite fields. The same field range holds within Hilbert-like IPS, where the graph roots are simple. | [Ordinary IPS](ProofSystems.md#1-ordinary-ips-with-uniformly-polynomial-degree-input) |
| 5 | Standard-graded geometrically prime ideals of rational projective varieties can have no minimal degree over every field. The finite-field forward reduction uses only ground-field oracle gates. | [Projective construction](FieldsAndGeometry.md#homogeneous-no-minimal-ideals-of-rational-projective-varieties) |
| 6 | Prime ideals of the full invariant ring for simultaneous special-linear left–right action on triples of matrices can have no minimal degree. The construction uses determinant-pencil coefficients. | [Matrix invariants](InvariantIdeals.md#special-linear-leftright-invariant-rings) |
| 7 | Prime ideals of the full permutation-invariant ring on weighted graph edges can have no minimal degree. Row-sum fibers give an affine restriction that preserves a nonzero ideal member and its circuit reduction. | [Graph invariants](InvariantIdeals.md#weighted-graph-invariant-rings) |
| 8 | One smooth prime ideal family contains a full power-set order strictly below every degree in characteristic zero. The sharper statement realizes eventual inclusion of finite masks. | [Lower cones](Orders.md#a-power-set-order-strictly-below-every-degree) |
| 9 | Over every field a smooth affine graph ideal with computable coefficients in zero, one and minus one can simultaneously require exponential circuit size for every nonzero element up to an exponential degree ceiling. It also has no minimal degree among polynomially bounded elements. | [Coefficient and circuit bounds](Independence.md#smooth-prime-ideals-with-exponential-simultaneous-lower-bounds) |
| 10 | A class of Geometric IPS systems has principal prime relation ideals and a unique minimum-degree certificate for each block. Its degree is exactly $D2^L+2^{L-1}$, and disjoint unions take the minimum. | [Exact geometric degree](ProofSystems.md#3-exact-geometric-certificate-degree-and-principal-kernels) |

The same notes give supporting results on formal graph-factor recovery with a univariate multiplier, support-sensitive orders in principal ideals, and degree descent for first syzygies. The order classification of minimal degrees in a graph ideal is included to explain the bounded-coefficient realization. The two IPS no-minimality theorems concern algebraic input systems. The graph and matrix statements concern formal invariant polynomials.

- [Circuit-degree orders](Orders.md)
- [Finite fields and projective geometry](FieldsAndGeometry.md)
- [Proof-system applications](ProofSystems.md)
- [Independent rows and size bounds](Independence.md)
- [Invariant ideals](InvariantIdeals.md)
- [First syzygies](Syzygies.md)
