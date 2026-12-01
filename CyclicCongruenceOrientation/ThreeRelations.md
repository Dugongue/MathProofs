# Orientation through the intersection complex of three relations

Let \(k=\mathbb F_3\). Use five ordered vertices with distinct split matrix sizes \(s_i\), with \(s_0,s_4\) odd and the three middle sizes even. Take consecutive relative arrow spaces \(U,V,W,X\), all of even dimension. Form the directed path algebra with the indicated matrix factors and impose quadratic relations \(A\subset U\otimes V\), \(B\subset V\otimes W\), \(C\subset W\otimes X\). Write \(L_{ij}\) for the relative path space in corner \(i,j\) and \(L=L_{04}\).

Assume \(\dim A\), \(\dim C\), \(\dim((A\otimes W)\cap(U\otimes B))\), and \(\dim((B\otimes X)\cap(V\otimes C))\) are even. In \(K=U\otimes V\otimes W\otimes X\) set
\[
 R_A=A\otimes W\otimes X,\quad R_B=U\otimes B\otimes X,\quad
 R_C=U\otimes V\otimes C,\qquad L=K/(R_A+R_B+R_C).
\]
Let \(E=R_A\cap R_B\cap R_C\) and
\[
D=\frac{(R_A+R_B)\cap R_C}{(R_A\cap R_C)+(R_B\cap R_C)}.
\]
On the presented algebra class with \(\dim E+\dim D=O(\log L_{\rm in})\), where \(L_{\rm in}\) is input length, determinant-one algebra isomorphism many-one reduces to ordinary TI. The three pairwise intersections and all the relations may grow arbitrarily. If a diagonal inner automorphism has determinant \(-1\), ordinary algebra isomorphism already gives the determinant-one decision, irrespective of dimension bounds.

## The determinant of the quartic corner

Use the intersection complex
\[
0\to E\to\bigoplus_{i<j}(R_i\cap R_j)\to\bigoplus_i R_i
\to K\to L\to0
\]
with the signed inclusion maps and the sum into \(K\). It is exact at the pairs term: a cycle has three signed pair entries equal to a single element contained in all three subspaces. At the singles term, map a cycle \((a,b,c)\) to the class of \(c\) in \(D\). This is surjective, since \(c\in R_C\cap(R_A+R_B)\) can be written as \(-a-b\). Pair boundaries map to zero. Conversely, if \(c=c_A+c_B\) from the two intersections with \(R_C\), the corresponding pair boundaries remove \(c\), leaving a cycle \((a,-a,0)\) from \(R_A\cap R_B\). This proves the asserted homology. All other terms are exact by their definitions.

All the maps are natural for one compatible algebra isomorphism with semisimple factors fixed pointwise. The determinant factors on \(K\), the singles, and the pairs are \(1\) in tensor-product frames. Indeed the two adjacent pair intersections are the stated cubic overlaps tensored with \(X\) and \(U\) respectively. The disjoint one is \(A\otimes C\). Each product has even-dimensional factors, as do the products needed for the singles and \(K\) after grouping factors. Breaking the complex at kernels and images and multiplying the short exact sequence determinant identities yields
\[
\det g_L=\eta\,\det g_E\,\det g_D.
\]
Here \(\eta\) is the computable target/source frame ratio from those exact sequences. To calculate it, choose bases for images and homology, append their lifts to bases of kernels, and multiply the resulting frame determinants in all terms. Inverses of determinant signs over \(k\) equal themselves.

## Normalization and an ordinary TI comparison

Distinct matrix sizes label the split factors in the semisimple quotient. Conjugation by a radical unit aligns chosen semisimple complements and is unipotent. An inner map of a diagonal matrix block then fixes the quotient identification. The determinant sign of the conjugation by diagonal matrices \(G_i\) is the product of the signs \(\det G_i\) raised to
\[
\delta_i=\sum_{j>i}s_j\dim L_{ij}-\sum_{j<i}s_j\dim L_{ji}.
\]
This follows by applying the matrix tensor determinant rule to every rectangular bimodule. If any \(\delta_i\) is odd, a reflection at that vertex supplies a sign correction to every ordinary isomorphism. Otherwise normalization loses no determinant signs. Every remaining corner has even matrix multiplicity \(s_i s_j\) except \(L_{04}\), and the normalized map fixes all diagonal factors pointwise. The absolute determinant-one condition therefore requires a specified value of \(\det g_E\det g_D\), computed using \(\eta\) and the full algebra's frame factors.

Use one typed system containing the algebra multiplication and fixed semisimple frames, the relative generators and all their inclusions via chosen primitive units, and the relation and intersection diagrams. Quotients and homology are imposed by their actual inclusion, difference and quotient maps, so their maps are induced by the same algebra isomorphism. There are a fixed number of spaces and tensors, of order at most three. Adjoin the exterior algebras of \(E,D\), identifying their generator spaces and marking a vector on the tensor product of the two top exterior lines. The target vector includes the required sign. Any map on \(E,D\) extends naturally to their exterior algebras and maps that vector exactly when the sign equation holds. Conversely, the generator inclusions force the induced top-line actions. Their total dimensions are polynomial in input length under the stated bound. Compiling the system gives one ordinary TI comparison. [Chen–Grochow–Qiao–Tang–Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4.Thmtheorem1)

For example, let \(V=V_1\oplus V_2\) and \(W=W_1\oplus W_2\) with all four component dimensions even. Choose arbitrary even-dimensional \(A\subset U\otimes V_1\) and \(C\subset W_1\otimes X\), and take \(B=(V_1\otimes W_2)\oplus(V_2\otimes W_1)\). Each of the four \(V\)-\(W\) blocks receives at most two relation subspaces. It follows that \(E=D=0\). All pairwise intersections can be arbitrarily large and the quotient retains \(U\otimes V_2\otimes W_2\otimes X\), so this result does not bound the quartic corner.
