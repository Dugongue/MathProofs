# Exact minimization laws for single cubic polynomials

How much can a circuit save by sharing products, mixing variables and cancelling intermediate results? Three results answer this for explicit families. All sizes refer to exact formal polynomial identities.

* [One extra multiplication per covering vertex](Multiplications.md). For a graph the minimum number of nonscalar multiplications computing the edge cubic is the number of edges plus the minimum vertex cover size. The proof covers arbitrary division-free circuits with unrestricted linear operations. It uses a lower bound for a family of quadrics with a common zero space.
* [One extra determinant row per unsatisfied clause](Determinants.md). The minimum affine determinant size for the clause cubic is an explicit baseline plus the minimum number of clauses that must fail. The formula also gives exact symmetric determinant and algebraic branching program sizes with the stated conventions. Both this and the graph construction give constant approximation gaps.
* [Arithmetic transfer](Arithmetic.md). A homogeneous cubic records the largest common linear zero space of arbitrary quadrics over the given field. Using the indicated external Diophantine theorem gives a fixed rational pencil for which the size decision is undecidable even though every completion passes the test.

These are mathematical manuscripts for independent review. No claim about Boolean circuit minimization or general circuit size counting additions is intended. The arithmetic undecidability deduction is conditional on the cited source.
