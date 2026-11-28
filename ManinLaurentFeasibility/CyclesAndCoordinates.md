# The role of product cycles and coefficient coordinates

The full-array theorem has a sharp sparsity refinement for scalar multiplication. Product constraints on a forest admit every assignment of observed entry values. Disjoint four-cycles already suffice for both hard branches if the input can compare observations across components. An additive coordinate system on these same truncated Laurent products restores polynomial-time coefficient feasibility.

## Exact reconstruction on a bipartite support

Fix a finite bipartite graph \(G\), a positive integer \(K\), and a commutative ring \(A\). Vertices are row or column factors. At an observed edge \(ij\), prescribe an integer highest exponent \(h_{ij}\) and a normalized jet \(F_{ij}\in 1+sA[s]/(s^{K+1})\). We use \(s=t^{-1}\). A shared-factor assignment requires
\[
h_{ij}=a_i+b_j,\qquad F_{ij}=X_iY_j,qquad
X_i,Y_j\in 1+sA[s]/(s^{K+1}).
\]
Every normalized jet is a unit, since its difference from 1 is nilpotent. Consequently such an assignment exists exactly when, around every cycle, the alternating sum of the heights is zero and the alternating product of the jets is 1. Necessity follows by cancelling each vertex contribution. For sufficiency choose the label \((0,1)\) at a root of each component, propagate a label from the known endpoint across each tree edge, and use the cycle condition on the unique tree path to verify each remaining edge. Thus it suffices to test the fundamental cycles of any spanning forest.

It follows that a forest places no restriction on its edge heights and coefficients. Over the integers, ordinary difference constraints on heights and affine-linear equations on the coefficient coordinates remain in \(\mathrm P\) after imposing shared factors on a forest. This remains true when the coefficient equations compare any orders. For the [general bilinear language](FilteredBilinearFeasibility.md), the same forest assertion holds whenever both leading maps \(B(p,-):V\to I\) and \(B(-,q):U\to I\) are surjective onto the value module. Traverse a rooted forest. After fixing the parent vector, the equation at each coefficient order for the new child vector is its corresponding leading map plus terms already determined at lower orders. Solve recursively by surjectivity. As before, the prescribed heights propagate along the edges. No full-rank hypothesis is needed on the child vectors.

## Both hard branches on disjoint four-cycles

Work over \(\mathbb Z\). All the product components can be single edges and disjoint copies of \(K_{2,2}\). The input can equate observations between edges in different components. Thus the conclusion concerns the product graph and does not bound the incidence graph of all constraints.

For valuation-only hardness, a four-cycle obeys
\[
h_{11}=h_{10}+h_{01}-h_{00}.
\]
Use an isolated edge for each integer wire, and pin the base corner of every gate square to zero. Equality between designated edge heights implements wire sharing using difference constraints. A square then implements addition, with its two nonpivot side heights as inputs and its last height as output. Bound the literal wires between 0 and 1. Use one addition gate for each complementary pair with output 1, and two gates to enforce that the sum of three literals in each clause is at least 1. This reduces 3-SAT. Integer linear feasibility gives the usual NP bound.

For arithmetic hardness use jets through order two and set every height to zero. An isolated edge represents an arbitrary integer wire through its first coefficient. In a square write \(F_{ij}^{(r)}\) for the order-\(r\) coefficient, and set
\[
A_1=F_{10}^{(1)}-F_{00}^{(1)},\qquad
B_1=F_{01}^{(1)}-F_{00}^{(1)},\qquad
C_2=F_{11}^{(2)}-F_{10}^{(2)}-F_{01}^{(2)}+F_{00}^{(2)} .
\]
The bilinear identity gives \(C_2=A_1B_1\). Conversely any two input integers occur by taking the anchor factor on each side equal to 1 and the other factors to be \(1+A_1s\) and \(1+B_1s\). Affine equations at order one equate \(A_1,B_1\) to the respective input wire coefficients. For the output wire, add a private comparison square whose first differences equal the output wire and 1, again using only first-order equations. Its second rectangular difference therefore equals the output wire. An equation at order two equates the two squares' second rectangular differences, satisfying the multiplication gate. This uses only comparisons within each order. Addition and constant gates are linear in the wire coefficients. The resulting equivalence on all wire values compiles arbitrary integer arithmetic circuits. A single parameterized Diophantine equation gives fixed component counts, with only a right-hand side varying, and \(\Sigma^0_1\)-completeness by explicit enumeration of the finite jets. [Matiyasevich](https://www.mathnet.ru/eng/im1910).

Either construction can use cycles of any fixed even length at least four. Take four consecutive edges in the cyclic order as the four square positions and pin the extra edges to height zero and jet one. The alternating sum and product then give exactly the original conditions on the four positions. The spanning-tree construction supplies all the required factor lifts. Hence the product graph can have arbitrarily large prescribed girth in both hardness theorems.

## Additive coordinates on the full coefficient group

The same truncated principal-unit group over \(\mathbb Z\) has an exact integral additive coordinate system. Every element has a unique expansion
\[
F(s)=\prod_{r=1}^K(1-s^r)^{-\gamma_r}\pmod{s^{K+1}},\qquad
\gamma_r\in\mathbb Z .
\]
Induct on \(r\). After removing the earlier factors, take the order-\(r\) coefficient of the residual unit to obtain \(\gamma_r\). This is forced because the initial expansion of the next factor is \(1+\gamma_r s^r\). Integer powers, including negative ones, have integral expansions at every fixed truncation. Existence and uniqueness follow. Multiplication adds the coordinates \((\gamma_r)\) exactly. For fixed \(K\), conversion in either direction takes polynomial bit time, by the truncated binomial formulas.

Suppose now that the coefficient tests are affine-linear equations in these integral coordinates. A factorization on any graph gives \(\gamma_r(F_{ij})=\gamma_r(X_i)+\gamma_r(Y_j)\), so the entire coefficient problem is an integer linear equation system. Smith or Hermite normal form decides it in polynomial bit time. The valuation problem is independent: it is in NP and is NP-hard when arbitrary height differences may be compared, as just proved. With consistent fixed heights the whole problem is in \(\mathrm P\). If no shared factors are required then both parts are in \(\mathrm P\).

These additive coordinates recover every original coefficient at the given depth. The change in computational complexity is caused by which equations are allowed on the recovered data. The complete proof uses only elementary group reconstruction, integer normal forms, and Diophantine representability. Publication priority for the stated combination remains provisional.

For any fixed commutative ring \(A\) finitely generated as an abelian group, the same additive-coordinate conclusion holds if equations are interpreted in the finitely generated abelian group of principal units. To obtain a presentation, take standard free and torsion generators \(a_j\) of the additive group of \(A\), and use the multiplicative generators \(g_{rj}=1+a_js^r\) for \(1\le r\le K\). Successive cancellation of the lowest coefficient generates every unit. If \(a_j\) has order \(m_j\), then \(g_{rj}^{m_j}\) has zero coefficient at level \(r\). Record the higher-level word obtained by successive cancellation as its relation. These relations suffice: strip the lowest-degree exponents of any word, reducing each torsion exponent to its standard residue by the displayed relations. If the word is the identity, the coefficient at this degree is zero, and freeness of the chosen additive presentation forces all the normalized exponents at this level to be zero. Continue to the next degree. This gives a fixed abelian presentation, and Smith normal form gives additive coordinates. At fixed \(A,K\) all conversions use truncated binomial formulas of bounded order and have polynomial bit complexity. Equations as equalities in this group reduce to integer equations and congruences, in polynomial bit time. Arbitrary integer equations on chosen representatives of torsion classes are a separate type of test.
