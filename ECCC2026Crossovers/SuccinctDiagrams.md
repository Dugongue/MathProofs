# Exact proof degree for succinct finite-field diagrams

**Theorem.** Let \(\mathbb F\) be an explicitly represented finite field. In the ordinary matrix-inverse Polynomial Calculus encoding of diagram isomorphism, suppose each paired arrow is given by matrices of polynomials and its intertwining equation is imposed coefficientwise. Exact minimal refutation degree, with infinity for satisfiable systems, is computable in deterministic polynomial bit time under either of the following promises for each paired arrow.

- All its entries have bounded individual degree and are computable by any-order read-once oblivious arithmetic branching programs of polynomially bounded width.
- All its entries are computable by polynomial-size depth-three set-multilinear circuits over the same partition into bounded-size blocks.

The width or size bound is supplied or polynomially bounded, and entries are supplied by division-free evaluable circuits. The promise can be membership in the corresponding geometric border. Bounds on individual degree or block size are fixed.

## Proof

For one arrow, flatten both parameterized matrices to \(p(t)\in\mathbb F[t]^L\). Let \(S\subseteq\mathbb F^L\) be the span of all coefficient vectors. The base-field kernel characterization used by Bhattacharjee et al. identifies \(S^\perp\) with the vectors \(v\) for which \(v\cdot p(t)=0\) identically. Indeed, the coefficient at any monomial is its pairing with the corresponding coefficient vector. Any such combination stays in the promised class with at most the sum of the widths (use a block direct sum in each order) or the sum of the top fan-ins. This also holds for the geometric border because addition is regular and carries the product of factor closures into the closure of their sum.

Apply Shpilka's common explicit hitting set to all the scalar combinations with these bounds. The field-size requirement is polynomial when the individual degree or block size is fixed. If \(|\mathbb F|=q\) is too small, choose the least \(b\) with \(q^b\) at least the required threshold and construct \(\mathbb F'/\mathbb F\) of degree \(b\). In this case \(q^b\) is polynomially bounded. Enumerating monic degree-\(b\) polynomials and testing irreducibility by Frobenius and gcd computations is therefore polynomial. The hitting-set construction works in every characteristic.

Evaluate \(p\) on the hitting set over \(\mathbb F'\) and express each evaluated vector as \(b\) coordinate vectors over \(\mathbb F\) using a field basis. Let \(S'\) be their \(\mathbb F\)-span. A vector \(v\in\mathbb F^L\) annihilates \(S'\) exactly when \(v\cdot p\) vanishes on the hitting set, equivalently when it vanishes identically. Thus \(S'=S\). Compute a basis by Gaussian elimination and replace the original arrow with parallel constant arrows given by the basis vectors. Repeat for each arrow.

The intertwining axiom is linear in the paired arrow matrices, so the replacement preserves their literal \(\mathbb F\)-span. Inverse axioms retain their original form. Each arrow axiom can be derived by linear combinations of the new ones at the same degree bound, and conversely. This gives the same satisfiability and exact refutation degree. The portfolio's exact finite-field algorithm applies to the explicitly represented constant-arrow diagram and runs in polynomial bit time.

The coefficient-kernel identity and hitting sets are prior results. The proof-degree statement follows from taking the base-field span, then proving preservation of the degree filtration for the matrix-inverse encoding. This is a written proof with provisional priority.

- [Portfolio rank 6, exact finite-field degree](https://github.com/Dugongue/MathProofs/blob/97cab48ab2ca92c0ba830a5573041cde985fef27/MatrixInverseAxioms/FiniteFieldDegree.md)
- [Bhattacharjee et al., TR26-310, Theorem 3.2](https://eccc.weizmann.ac.il/report/2026/310/download/)
- [Shpilka, TR26-314 revision 1, Theorems 1.1–1.2 and Remark 1.3](https://eccc.weizmann.ac.il/report/2026/314/revision/1/download/)
