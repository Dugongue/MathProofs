# A polynomial reverse reduction for PL embeddability

Assume the Diophantine definition of \(\mathbb Z\) in \(\mathbb Q\) stated in Bhargava–Burungale, arXiv:2611.16130v2. For every fixed \(k,d\), finite simplicial PL embeddability \(\mathrm{EMBED}_{k\to d}\) polynomial-time many-one reduces to Hilbert's tenth problem over \(\mathbb Q\). The reverse reduction also works uniformly when \(k,d\) are input. It outputs a single quartic or lower-degree integer polynomial in a fixed number of variables. In the dimension range \(d\ge8\) and \(\lceil(2d-1)/3\rceil\le k\le d\), combining this with the established forward reduction gives polynomial-time many-one equivalence under the stated arithmetic assumption. The proof is written mathematics.

## A fixed quartic for the computation

More generally, under that same assumption there is a fixed polynomial
\[
 F(T,Y_1,\dots,Y_m)\in\mathbb Z[T,Y_1,\dots,Y_m],\qquad \deg F\le 4,
\]
such that for every computably enumerable language \(L\), a polynomial-time map \(x\mapsto n_x\in\mathbb N\) satisfies
\[
 x\in L \quad\Longleftrightarrow\quad
 \exists\,y\in\mathbb Q^m\quad F(n_x,y)=0.
\]
The same \(F\) works for all \(L\).

Fix a universal Turing machine. Interpret \(n\) as a binary string with a leading \(1\) used to retain initial zeros and length. The set of integers that encode a valid machine/input pair on which the universal machine accepts is computably enumerable. For each fixed \(L\), take a machine that semidecides \(L\). Writing its fixed identifier followed by a self-delimiting encoding of \(x\), and adding the leading tag, computes \(n_x\) in polynomial time with \(O(|x|+1)\) bits.

Davis–Putnam–Robinson–Matiyasevich gives one fixed polynomial \(P(T,U)\) such that the universal language has a YES answer on \(n\) exactly when \(P(n,U)=0\) has a solution in nonnegative integers \(U\). By Lagrange's four-square theorem replace each coordinate of \(U\) by the sum of four integer squares. Let \(B(Z,V)\) be the fixed integer polynomial whose rational solvability in \(V\) defines integrality of \(Z\), supplied by Bhargava–Burungale. For each square-root variable \(Z\) add the equation \(B(Z,V_Z)=0\) with independent auxiliaries. The resulting fixed system over \(\mathbb Q\), at parameter \(n\), is solvable exactly when the universal machine accepts. The forward direction uses four-square representations and integrality witnesses, and the reverse direction recovers a tuple of nonnegative integers from the rational solution. [Matiyasevich's representation theorem](https://www.mathnet.ru/eng/im1910) · [Bhargava–Burungale](https://arxiv.org/abs/2611.16130v2)

For each fixed polynomial equation introduce an auxiliary variable for every gate of a fixed arithmetic circuit evaluating the left side. A gate equation has the form \(v_i-v_j-v_h=0\), \(v_i-v_jv_h=0\), or an affine equation. Set each final output to zero. Every solution of the original system extends to this quadratic system, and the gate equations force the true values in every solution of the latter. Sum the squares of the gate equations. Over the ordered field \(\mathbb Q\) the sum vanishes exactly when every equation vanishes. This is the fixed quartic \(F(T,Y)\). The number of coefficients and their degrees in \(T\) are fixed, so specializing \(T=n_x\) takes polynomial bit time and leaves coefficients of \(O(|x|+1)\) bits under binary encoding. The construction uses no bound on acceptance time or on the rational witnesses.

## The PL embedding application

PL embeddability is computably enumerable in the finite abstract simplicial input model. Reject malformed encodings before running the semidecision. Realize the input complex \(K\) in a standard simplex with one unit coordinate vector for each vertex. Enumerate all finite abstract complexes \(L\) as candidates for subdivisions of \(K\). For each candidate, use a first-order sentence over the reals to check whether there exist two assignments of coordinates to its vertices with the following properties.

1. The first assignment gives a nondegenerate linear realization of each simplex of \(L\) in some simplex of \(K\). The assigned simplices meet exactly in their prescribed common faces and their union covers the realization of \(K\).
2. The second assignment gives a nondegenerate linear realization in \(\mathbb R^d\), also with exactly the prescribed common faces as pairwise intersections.

These statements are effective real-algebraic formulas. Membership in a simplex is expressed by nonnegative barycentric coordinates with sum one. Nondegeneracy is affine independence. The coverage clause quantifies over points in each input simplex, and the carrier choices are finite. Quantifier elimination decides each test. A YES certifies a PL embedding after subdivision. Conversely, a PL embedding is linear on a finite subdivision, so its source and target coordinate assignments occur in the test for some candidate. Thus the enumeration recognizes exactly the embedding language. Combining this semidecision with the fixed quartic above establishes the reverse direction even for the combined language with variable dimensions.

The forward geometric reduction in the stated range is independent of the Diophantine definability hypothesis. With Bhargava–Burungale, the polynomial equivalence follows for that range. The same reverse direction holds in dimension seven and combines with the [dimension-seven forward proof](DimensionSevenEmbedding.md) for both \((4,7)\) and \((5,7)\). [Forward reduction](https://github.com/Dugongue/MathProofs/blob/9e73e76/RationalDiophantinePLEmbedding/README.md)
