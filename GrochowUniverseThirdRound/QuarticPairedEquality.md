# Strength equals partition rank for quartics with independent quadratic pairings

Let \(k\) be algebraically closed. Split each of four tensor blocks as \(H_i\oplus L_i\), and put \(H=\bigoplus_i H_i\) and \(L=\bigoplus_i L_i\). Consider a multilinear form of the shape
\[
 F(h,l)=\sum_{\{i,j\}\subseteq[4]}\sum_{\alpha}p_{ij,\alpha}(h_k,h_\ell)\,w_{ij,\alpha}(l_i,l_j),\qquad
 \{k,\ell\}=[4]\setminus\{i,j\},
\]
where every displayed factor is bilinear. Let \(t\) be the total number of pairings \(p\), let \(R=\min(t,\dim L)\) or any smaller known upper bound on \(\operatorname{str}(F)\), and suppose every nontrivial linear combination of the \(p\)'s has polar rank greater than
\[
 2\bigl(R+2R\dim L+(t+2R)^2\bigr).
\]
Let \(W_{ij}\) be the coefficient space spanned by the \(w_{ij,\alpha}\). Then
\[
\boxed{\operatorname{str}(F)=\operatorname{pr}(F)
=\min_{U_i\subseteq L_i}\left(\sum_i\operatorname{codim}_{L_i}U_i+
 \sum_{i<j}\dim W_{ij}|_{U_i\times U_j}\right).}
\]
Thus blockwise linear restrictions suffice to find an optimal homogeneous decomposition in this family. The theorem applies to geometric ranks for ground-field inputs in any characteristic. In particular the high spaces may be arbitrarily large, and the six coefficient spaces and their dimensions may be chosen independently. The earlier four-block strength-versus-border gap belongs to this family, as do quartics built by adding independent long dot products in each complementary pair of blocks. [High-rank quartic strength formula](https://github.com/Dugongue/MathProofs/blob/35c72cc1ae37bc57e07a32836892bd94ada6835d/GrochowUniverseAdvances/FourBlockBorderGap.md)

## Proof

Let \(W=\bigoplus_{i<j}W_{ij}\subset k[L]_2\). The cited quartic formula gives
\[
\operatorname{str}(F)=\min_{U\subseteq L}\bigl(\operatorname{codim}_{L}U+\dim W|_U\bigr).
\]
In the proof of the cited formula, the bound \(R\) is used only to bound the length of a shortest decomposition. For example, the earlier four-block gap uses \(R=4m\) from its singleton expansion, with \(t=6m\) and \(\dim L=8m\). Here \(W\) is invariant under the block torus. The subspace \(U\) supplied by the strength formula may mix blocks. We show that one can choose it blockwise.

Take a minimizing \(U\), and let \(a=\dim W|_U\). Scale \(L_i\) by \(t^i\) for \(t\ne0\), writing the resulting action as \(\lambda(t)\). The restriction dimension stays equal to \(a\) on every \(\lambda(t)U\), by invariance of \(W\). The limit \(U^*\) as \(t\to0\) exists in the Grassmannian by projectivity and has the same dimension. On the Grassmannian the locus where \(\dim W|_{U'}\le a\) is closed, since it is a rank condition on the bundle map from constant \(W\) to the degree-two polynomials on the tautological subspace. Consequently \(\dim W|_{U^*}\le a\). The limit is fixed under \(\lambda\), by replacing the parameter \(t\) with \(ct\) for any \(c\ne0\). The weights on the four blocks are distinct, so its invariant subspace is a direct sum \(U^*=\bigoplus_i U_i\) with \(U_i\subseteq L_i\). For instance, choose \(c\) with the four scalars \(c^i\) distinct and apply the polynomial spectral projectors of \(\lambda(c)\). On the product of these subspaces the pair restrictions have different block degrees, so \(\dim W|_{U^*}=\sum_{i<j}\dim W_{ij}|_{U_i\times U_j}\). This proves that the displayed minimum is exactly the ordinary strength.

On the restricted quartic, choose a basis independently for every \(W_{ij}|_{U_i\times U_j}\). Expanding the restricted coefficients in these bases writes the restriction as the corresponding number of partition products, each on the pair \(\{i,j\}\) and its complement. Extend the restricted factors to the original four blocks by choosing coordinates adapted to the \(U_i\). The difference between \(F\) and the lifted decomposition vanishes on \(\prod_i(H_i\oplus U_i)\). Because it is multilinear, every monomial of the difference contains some coordinate from one of the complementary low spaces. Grouping the monomials by a chosen such coordinate gives at most \(\sum_i\operatorname{codim}U_i\) singleton partition products. Thus partition rank is at most the displayed minimum. Conversely every partition product is an allowed homogeneous strength term. This proves equality and gives the stated decomposition.

This is a written proof. The high polar rank hypothesis is used in the prior quartic strength formula, and the block torus argument uses the independent block degrees of the coefficient spaces.
