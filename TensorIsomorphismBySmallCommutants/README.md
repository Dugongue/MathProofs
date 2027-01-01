# Special-linear tensor isomorphism with a bounded mode or commutant

These are informal proofs for independent review. The unrestricted equality of ordinary and special-linear tensor isomorphism under polynomial-time many-one reductions remains open here. The question is [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135).

**Main result.** Over explicitly represented finite fields, for each fixed $b$ there is a deterministic polynomial-time decision procedure for three-tensor comparison with prescribed determinants when one flattening has rank at most $b$. The field size and characteristic may vary. The time bound is polynomial in the dense input length and $\log q$, with an exponent depending on $b$. No bound on the algebra of the ordered slices is required.

The same conclusion holds with all three ranks unbounded if one pair of modes satisfies a test by linear equations. On the local supports let $A$ be the algebra on one site of operators transferable to the other, and $B$ its commutant. Both $\dim B$ and $\dim\operatorname{Cent}(B)-\dim A$ must be bounded. This handles hidden paired diagonal factors of arbitrary size on the families specified below. A separate complementary-space argument handles a full mode whose dimension is within a constant of the product of the other dimensions.

**Characteristic zero.** For a bounded mode and split semisimple quotient of the ordered-slice endomorphism algebra, the prescribed-triple problem reduces to one ordinary three-tensor comparison over the same field in polynomially many field operations. This is a field-arithmetic bound. We make no general bit-complexity claim for characteristic zero.

## Proofs

1. [Seven parameters for invertible intertwiners](Sections.md) constructs a polynomial family of generic isomorphisms from linear intertwining equations and a determinant lattice from the unit group. It uses no chosen splitting into matrix factors.
2. [Detecting a Frobenius-fixed component](Components.md) gives a fixed-variable linear-algebra procedure and explains why it decides rational nonemptiness for transporter varieties.
3. [Finite fields of arbitrary size](FiniteFields.md) combines these tools. It treats bounded flattening rank, the double centralizer case and examples with all three ranks growing.
4. [Two extensions](Extensions.md) allows a bounded gap in the double centralizer and treats complementary spaces.
5. [Descent in characteristic zero](Descent.md) encodes a rational lifting condition using a finite-dimensional algebra of products of functions.

The connection to diagonal amplification is the freedom to change the first matrix by a paired stabilizer after matching the induced map on its commutant. The paired stabilizer contributes a determinant correction on **two** sites. Keeping both contributions allows arbitrary amplification sizes, even when their prime divisors divide $q-1$.

All statements concern the existence of maps over the specified field. A geometric parameter choice in an auxiliary family need not descend. The finite-field proof descends connected components of the full comparison space. The characteristic-zero proof uses the split quotient to lift a rational point of a smaller coordinate image. Neither proof assumes a procedure returning a tensor isomorphism from an ordinary decision test.
