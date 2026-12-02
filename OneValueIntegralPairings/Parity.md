# Exactly when finite parity tests lift to an integral scalar pairing

Let the fixed scalar integral form have positive Smith entries \(d_i\). Assume positive rank, divide the form and its labels by \(d_1\), and write the normalized diagonal as \(D=\operatorname{diag}(s_1,\dots,s_r)\), with \(1=s_1\mid\cdots\mid s_r\). The alphabets below are in these normalized units. Constraints on either side of an edge are single observations. A *universal lift* here means that **every** partial input admitting a solution modulo the stated modulus has an integral solution.

## Positive binary labels

**Theorem.** For the alphabet \(\{0,1\}\), put \(k=\#\{i:2\nmid s_i\}\) and \(n=2^k-1\). Form the nondecreasing list \(h_1,\ldots,h_n\) containing \(2^{j-1}\) with multiplicity \(\binom{k}{j}\) for each \(1\le j\le k\). The form has a universal lift from modulo 2 exactly when
\[
 r\ge n\qquad\text{and}\qquad s_i\mid h_i\quad(1\le i\le n).
\]
If the condition fails, one explicit fully observed \(n\)-square binary matrix admits a mod-2 solution and has no integral realization. If the condition holds, the integral problem is in P for \(k=1\) and NP-complete for \(k\ge2\).

Modulo 2 the problem is precisely prescribing the dot products of vectors of \(\mathbb F_2^k\), because the odd Smith entries all become 1. Index rows and columns by nonempty subsets of \([k]\), using their indicator vectors. The universal table has integer entries
\[
 P_{A,B}=\mathbf1_{\{|A\cap B|\ {\rm odd}\}}.
\]
Every solution of a partial instance modulo 2 gives a choice of a row and column of this table for each nonzero vertex label. A zero vector has zero product with everything. Consequently a single integral factorization \(P=X^TDY\) lifts every partial instance, by assigning the corresponding columns of \(X,Y\) to its vertices and assigning zero to vertices with bit vector zero. Conversely, the table itself is a legitimate instance with a solution modulo 2. Universal lifting is therefore equivalent to the integral factorization of this table.

For nonempty indices define \(Z_{A,S}=\mathbf 1_{S\subseteq A}\). Ordering by subset size makes \(Z\) unipotent lower triangular. Inclusion–exclusion gives
\[
 P=Z\operatorname{diag}\!\left((-2)^{|S|-1}\right)Z^T,
\]
since \(\sum_{j=1}^\ell\binom{\ell}{j}(-2)^{j-1}=(1-(-1)^\ell)/2\). These diagonal entries, made positive and sorted, are the Smith entries \(h_i\).

For completeness, an integer matrix \(M\) with nonzero Smith entries \(h_1\mid\cdots\mid h_m\) factors as \(X^TDY\) with integral rectangular factors exactly when \(m\le r\) and \(s_i\mid h_i\) for all \(i\le m\). Rank gives the first necessity. For each prime \(p\) and integer \(\ell\ge1\), reduce the factorization modulo \(p^\ell\). Its image is a quotient of a subgroup of the image of \(D\). The minimum number of generators of a subgroup of a finite abelian \(p\)-group does not exceed that of the group, by inclusion on \(p\)-torsion and the cyclic decomposition; passing to a quotient also cannot increase this number. For a Smith diagonal this minimum equals the number of nonzero diagonal entries modulo \(p^\ell\). Thus \(\#\{i:v_p(h_i)<\ell\}\le\#\{i:v_p(s_i)<\ell\}\) for every \(\ell\), which implies \(v_p(s_i)\le v_p(h_i)\) termwise. Conversely put \(h_i/s_i\) in the second diagonal factor, use the corresponding coordinate vectors in the first factor, pad with zeros, and conjugate by the integral Smith basis changes for \(M\). Applying this test to \(P\) proves the criterion.

For \(k=1\), mark endpoints of 1-edges active. Reject exactly when a 0-edge joins active vertices. For \(k\ge2\) verification of a mod-2 certificate is polynomial. For hardness reduce graph \(K\)-colorability, \(K=2^k-1\). Add one row for each vertex and one fresh column incident to it with label 1, forcing every row to be a nonzero bit vector. For every oriented graph edge \(i\to j\) use a fresh column with labels 1 on \(i\) and 0 on \(j\). Two nonzero bit vectors admit such a linear functional precisely when they are distinct, because distinct nonzero vectors are linearly independent over \(\mathbb F_2\). Thus the row labels are the \(K\) colors and every coloring extends. A fixed \(K\ge3\) permits the reduction from 3-colorability by adjoining a \((K-3)\)-clique joined to every original vertex. [Garey–Johnson–Stockmeyer](https://doi.org/10.1016/0304-3975(76)90059-1)

For example, \((1,1,2)\) has a universal lift. Row bits \((a,b)\) and column bits \((c,e)\) lift to \((a,b,ab)\) and \((c,e,-ce)\), giving \(ac+be-2abce\). The normalized forms \((1,1)\) and \((1,1,6)\) both fail the universal lift, and the same \(3\times3\) table with Smith entries \((1,1,2)\) witnesses failure. The first form nevertheless has its own NP algorithm for general integer completion. [Rank-two algorithm](https://github.com/Dugongue/MathProofs/blob/4722427d389c0a47de59feb5c253af5d3d6e1a1c/ManinAIFrontiers/completion/BinaryEncodedLabels.md)

## Signed units modulo four

**Theorem.** Suppose \(s_2=2\), and set \(t=\#\{i:s_i\equiv2\bmod4\}\ge1\). For \(\{0,\pm1\}\) the form has a universal lift from modulo 4 exactly when \(r\ge 2^t\) and the first \(2^t\) Smith entries divide termwise the ordered list containing \(2^j\) with multiplicity \(\binom tj\) for \(0\le j\le t\). Under these conditions the integral problem is NP-complete.

Any vertex incident to a sign has odd first coordinate. A prescribed zero between two such active vertices is impossible modulo 2. All inactive vertices can be zero. For an active row, write its first coordinate modulo 4 as \((-1)^a\) and its relevant \(t\) second-coordinate bits as \(b\in\mathbb F_2^t\), meaning the parities in the coordinates of weight 2 modulo 4. Similarly write \(c,e\) for the column. Their product modulo 4 is \((-1)^{a+c+b\cdot e}\). Every integral factorization of the Walsh table \(H_{b,e}=(-1)^{b\cdot e}\) lifts every partial mod-4 solution: use the corresponding row/column multiplied by its own sign \((-1)^a,(-1)^c\). Conversely the fully observed \(H\) itself has a mod-4 solution by the formula, so its integral factorization is necessary. Here one needs no exact product at unconstrained active pairs.

Indexing all subsets, including the empty set, gives \(H=Z\operatorname{diag}((-2)^{|S|})Z^T\), by the binomial theorem. The same factorization test now proves the criterion. Mod-4 certificates give NP membership under universal lifting. For hardness take the edge-column mask with \(+1\) at the tail and \(-1\) at the head of each graph edge (isolated vertices play no role). The \(2^{t+1}\) possible affine functions \(e\mapsto a+b\cdot e\) are the row colors. A column distinguishes the endpoints in the prescribed order exactly when their affine functions differ: choose an \(e\) at which they differ, and use \(c\) to set the tail sign. This gives graph \(2^{t+1}\)-colorability.

In particular the forms \((1,2,2,4)\) and \((1,2,2,12)\) both have computably enumerable complete unrestricted-label problems. The first admits a complete mod-4 test for signed unit labels, while the second has an explicit \(4\times4\) signed mod-4 solution with no integral lift, since \(12\nmid4\). The criterion characterizes universal lifting; failure can coexist with other algorithms for integral feasibility.

These are written mathematical proofs. The accompanying exact checker verifies the two table factorizations for small dimensions and the distinguishing-column reductions. The positive binary table is the \(0,1\) version of inner-product parity, while the signed table is the classical Walsh matrix. Smith factorization, Boolean-lattice inclusion–exclusion and graph coloring are the ingredients used here.

For prior work on Smith forms of Hadamard matrices and the classical Kronecker-product calculation for Sylvester matrices, see [Sin, *The Smith normal form of Hadamard matrices from Paley’s second construction*](https://people.clas.ufl.edu/sin/files/paley-hadamard.pdf).
