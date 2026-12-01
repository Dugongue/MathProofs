# Reading the signs of a raw tensor from its product relations

**Theorem.** Let \(T:U\times V\to Z\) be given in arbitrary bases over \(k=\mathbb F_3\), with its products spanning \(Z\) and all dimensions positive. Write \(K\) for the kernel of \(U\otimes V\to Z\). Suppose the following algebra is the full endomorphism algebra preserving some flag on \(U\).

\[
 E=\{A\in\operatorname{End}(U):(A\otimes 1)K\subset K\}.
\]

The flag is unknown and its length is unrestricted. There is a deterministic polynomial-time test of the hypothesis and, whenever it holds, an algorithm computing the complete set of transporter determinant triples from \(T\) to any other raw tensor. No isomorphism oracle is required. Exchanging the two inputs gives the same class.

## Recovering the flag

Compute \(K\) by row reduction and \(E\) by linear equations. Inside \(E\) compute the kernel \(I\) of the form \(\operatorname{Tr}_U(AB)\). It is a two-sided ideal by cyclicity of trace. If \(E\) is a full flag algebra, an adapted basis makes it block triangular. Off-diagonal blocks pair to zero with everything. Matrix units pair nondegenerately across each diagonal matrix block, even in characteristic three when its size is divisible by three. Thus \(I\) is exactly the strictly block triangular part. The chain \(U,IU,I^2U,\ldots,0\), read backwards, recovers every step of the flag, since the adjacent strict rectangular blocks are full.

Outside the promise, stop if the chain stabilizes before zero. Otherwise every member of \(E\) preserves every term. If the successive flag widths are \(a_1,\dots,a_s\), verify that \(\dim E=\sum_i a_i\sum_{k\le i}a_k\). This is the dimension of the full preserving algebra, so inclusion and equality of dimensions certify the promise.

## Why one flag recovers all the relations

Split \(U=\bigoplus_i U_i\) along the recovered flag. Each diagonal block contains all its matrix units. Applying these independently to the first factor of every relation proves

\[
                  K=\bigoplus_i U_i\otimes Q_i
\]

for some subspaces \(Q_i\subseteq V\). Indeed the diagonal units isolate each basis row, and off-diagonal units within the block transfer the same row coefficient to every other row. The maps from later blocks to earlier blocks force \(Q_1\supseteq Q_2\supseteq\cdots\supseteq Q_s\). Hence the right preserving algebra is exactly the full algebra preserving this chain. Apply the trace calculation on the right as well. In adapted bases on the two flags, each pair of successive grade blocks either has every product zero or contributes its full tensor product independently to \(Z\). The retained cells occupy the complement of an initial segment in each row. The proof also shows that changing either compatible flag splitting preserves the pattern in the adapted coordinates.

Evaluate the original tensor on the two adapted bases. Record the two lists of widths and the zero/nonzero block pattern. For an implementation certificate verify that the concatenated products from all retained blocks form a basis of \(Z\). Equality of these data is sufficient for an isomorphism, by transporting the two adapted bases and that product basis. It is necessary because the flags are intrinsic and the kernel is a sum of the indicated flag rectangles. The same argument shows that every pair of flag-preserving automorphisms of the two input spaces lifts. If the target fails recognition it cannot be ordinarily isomorphic to a recognized source.

## The signs

Let \(a_i,b_j\) be the left and right widths. For each left block put \(r_i=\sum_{j:(i,j)\text{ retained}} b_j\), and for each right block put \(c_j=\sum_{i:(i,j)\text{ retained}}a_i\). One reflection on a left block realizes the triple \((-1,1,(-1)^{r_i})\). A right block reflection realizes \((1,-1,(-1)^{c_j})\). These triples generate the exact sign image. Indeed on successive product grades the output maps are tensor products of the two diagonal block maps. Taking the determinant multiplies the left block signs to the powers \(r_i\) and the right block signs to the powers \(c_j\). All unipotent block changes have determinant one on all grades.

For matching data record the determinants of both adapted input bases and of the ordered product basis at each endpoint. Multiply the generated sign group by the coordinatewise ratios of the target and source frame determinants. This is the raw transporter sign set. All constructions use linear systems of polynomial dimensions. In particular no enumeration of flags or permutations of basis vectors occurs.

## A strict orientation bit in arbitrarily long flags

Use \(s\ge3\) blocks on each side. Give block \(s\) width one and all other blocks width two. Keep the products with \(i+j>s\), each in its own independent output coordinates, and set the others to zero. These are precisely the successive rows of a staircase. The distinct row neighborhoods and column neighborhoods force the one-sided algebras to be the full flag algebras. More explicitly, acting on the first factor, a matrix block from \(i\) to \(a\) is allowed exactly when the vanished-column space in row \(i\) is contained in the vanished-column space in row \(a\). This orders the blocks and leaves every allowed block arbitrary.

Every retained row and column has odd total width, since it contains the final width-one block. Thus the product of all three determinant signs is positive on every automorphism. The self profile consists of the four positive-product triples. Reflecting any one raw mode gives all four negative-product triples. All individual signs still occur. Both input widths grow as \(2s-1\), and the reduced kernel has increasingly many distinct row neighborhoods. For \(s\ge3\) it is a proper subspace of its two-factor support, so testing only whether the kernel is one rectangle would miss this family.

For comparison, the nonsingular form \(T(x,y)=x^{\mathsf T}y\) with input width at least two has scalar left and right preserving algebras. In fact preserving its product kernel forces the induced functional to be proportional to the original, hence forces the input endomorphism to be scalar. Its scalar algebra has dimension below every full flag algebra in that width. Other methods decide the form example. It illustrates precisely why inferring a flag for an arbitrary tensor would be invalid.

The proof is written mathematics. The solver and direct enumeration controls are executable. [Raw solver](flag_signs.py) · [Checks](flag_check.py)
