# Rank bounds from a partial compatibility pivot

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Consider a Boolean quadratic system on \(V\) whose solution set projects linearly onto exactly \(A^m\). Auxiliary coordinates are arbitrary. Let \(\mathcal B\) be the span of its polar forms and \(2r\) the ordinary rank of its generic element, over the rational function field in the coefficients.

Eliminate the common radical \(W\) of \(\mathcal B\) by choosing \(V=T\oplus W\), so the equations at \(u+w\) have form \(q(u)+Lw=0\). Let \(C\) be the space of quadratic compatibility functions on \(T\), obtained by applying the annihilator of \(\operatorname{im}L\) to \(q\). Let \(S\) be their simultaneous zero set. All restricted polar pencils below live on subspaces of \(T\).

## The capacity inequality

**Theorem.** Let \(H\le T\) be any subspace, and suppose the radical of some form from the full generic pencil over a rational function field contains \(H\) after scalar extension. Write \(2d\) for the rank of that form. For each coset \(Y\) of \(H\), let \(\delta_Y=|S\cap Y|/|Y|\), and let \(k_Y\) be the dimension of the span of the compatibility functions restricted to \(Y\). Define
\[
 \Lambda=\sum_{Y\mid\delta_Y>0}2^{k_Y}\delta_Y .
\]
Then
\[
 r\ \ge\ m+d-\left\lfloor\log_2\Lambda\right\rfloor .
\]
In particular \(\Lambda<2^{d+1}\) forces \(2r\ge 2m\).

If every compatibility polar vanishes on \(H\times H\), the contribution \(2^{k_Y}\delta_Y\) is one for each nonempty slice. In this case \(\Lambda\) is exactly the number of inhabited cosets of \(H\).

**Proof.** The visible projection of \(\ker L\) stabilizes \(A^m\) by translation and therefore vanishes. A nonzero difference between points of \(A\) belongs to a unique unordered pair, by affine independence of the four points, so no nonzero translation preserves \(A\) or its product. A linear right inverse on \(\operatorname{im}L\), extended to the full equation-value space, therefore gives a quadratic map \(\Phi:T\to\mathbb F_2^{3m}\) whose value on \(S\) is the unique visible value. The coordinate polars of \(\Phi\), as well as the compatibility polars, belong to \(\mathcal B|_T\).

Write \(M\) for the specified rank-\(2d\) form and choose a complement to its radical on which it is nonsingular. Add \(tB\) to \(M\), where \(B\) is an independent generic element of the full pencil and \(t\) is a new indeterminate. A Schur complement of the nonsingular principal block has leading term \(tB|_{\operatorname{rad} M}\), since the other blocks of \(M\) are zero. Any nonzero minor of the latter restriction gives a nonzero lowest-order term in a minor of the Schur complement. Thus the generic rank on \(H\) is at most \(2(r-d)\). Scalar extension does not change the ranks, which are defined by nonzero minors.

Fix a nonempty coset \(Y\) and a visible label \(v\in A^m\). The effective fiber for \(v\) in \(S\cap Y\) is defined by \(k_Y\) compatibility equations and one quadratic equation for each visible block. For a given block, an affine function on the three visible coordinates restricts to the one-point indicator on \(A\), because its four points are affinely independent. Compose that function with \(\Phi\) and prescribe its value to be one. All the resulting \(k_Y+m\) quadratics on \(Y\) have their polars in the full restricted pencil on \(H\).

On an \(h\)-dimensional affine space a quadratic with polar rank \(2e\) has integer sign sum zero or \(\pm2^{h-e}\). To see this, square its mean sign, substitute a translation by \(u\) for one summation variable, and cancel the inner characters away from the radical. On the radical the normalized quadratic is linear and its sign mean is zero unless identically zero. The squared mean in the latter case is \(2^{-2e}\). Averaging the signs of all combinations of the \(k_Y+m\) prescribed equations therefore makes each fiber cardinality divisible by \(2^{h-k_Y-m-r+d}\) when that exponent is nonnegative. For negative exponent this power of two still bounds each nonzero cardinality from below.

Dividing the number \(\delta_Y2^h\) of feasible points in the slice by that lower bound gives an upper bound of \(\delta_Y2^{k_Y}2^{m+r-d}\) on its visible image size. Summing over the slices, the exact image \(A^m\) has cardinality \(2^{2m}\), so \(2^{m+d-r}\le\Lambda\). This proves the inequality. If the compatibility polars vanish on \(H\), their restrictions to a coset are affine. On a feasible coset a basis of the restricted compatibility functions has independent linear parts, since a nontrivial combination with zero linear part would be a nonzero constant. Thus the slice has density \(2^{-k_Y}\), giving the final assertion.

## Pivots from the compatibility pencil

One may take \(H\) to be the common radical of all the compatibility polars and \(2d\) their own ordinary generic rank. In this case let \(N\) count the \(H\)-cosets that meet \(S\). The inequality becomes
\[
 R\ge 2\bigl(m+d-\lfloor\log_2 N\rfloor\bigr).
\]
If only a selected set of compatibility equations is used for the pivot, their common radical can still be taken as \(H\). The remaining compatibility equations are accounted for by the exact factors \(2^{k_Y}\delta_Y\); no affineness of those residual slices is needed.

### Examples from monomial compatibility constraints

Suppose the effective compatibility space is generated by the equations \(x_i x_j=0\) on the edges of a graph \(G\) with no isolated vertices, in some binary affine coordinates of \(T\), with the remaining coordinates free. Then \(N\) is the number of independent sets of \(G\). The compatibility pencil has generic rank \(2\nu(G)\), with \(\nu(G)\) the maximum size of an edge matching. For a principal \(2a\)-minor its Pfaffian is the sum of distinct monomials for perfect matchings of the chosen vertices, since each edge coefficient is an independent variable. A nonzero Pfaffian is thus equivalent to a matching of size \(a\), and alternating pivots show that a maximal-rank alternating matrix has a nonsingular principal minor of that size. This proof also applies in characteristic two.

Consequently every such projected AND presentation has \(R\ge 2m\) if \(\#\operatorname{IS}(G)<2^{\nu(G)+1}\). For a balanced complete bipartite graph on \(t+t\) vertices, the independent sets lie in one side or the other, and there are \(2^{t+1}-1\), with \(\nu(G)=t\). For a union of complete graphs of sizes \(t_i\ge6\), there are \(\prod_i(t_i+1)\) independent sets and \(\nu(G)=\sum_i\lfloor t_i/2\rfloor\). Each \(t_i+1\le2^{\lfloor t_i/2\rfloor}\), so this class also gives the full \(2m\) bound.

These examples can have many independent rank-two compatibility equations and large feasible density compared with \(2^{1-\dim C}\). For the balanced complete bipartite graph the dimension of \(C\) is \(t^2\), but the feasible density is \((2^{t+1}-1)/2^{2t}\). The theorem is a sufficient condition for ordinary rank with arbitrary auxiliary coordinates, and does not settle pencils lacking such a pivot and profile bound.

## A sharp image bound for rank-two restrictions

**Theorem.** Let \(S\) be a common zero set of binary quadratics on an affine space, and let \(\Phi\) be a quadratic map with \(\Phi(S)\subseteq A^m\). Suppose the combined polar pencil of the compatibility equations and the coordinates of \(\Phi\) has ordinary rank at most two. Then \(|\Phi(S)|\le2^{m+1}\). As a consequence, a projected presentation of all of \(A^m\) whose full pencil has rank at most two on a codimension-\(s\) subspace satisfies \(m\le s+1\). In particular, a rank-six presentation of four AND gates cannot admit a codimension-two subspace with restricted rank at most two.

**Proof.** Each nonzero rank-two polar has a two-dimensional covector support. The supports intersect pairwise since the sum of two polar forms with disjoint supports has rank four. These two-planes share a common line, or they all lie in one three-dimensional covector space. To see the dichotomy, take two distinct supports \(P,Q\), write \(L=P\cap Q\), and suppose a third support omits \(L\). The third support is spanned by its distinct intersection lines with \(P,Q\), so it lies in \(P+Q\). Any support outside \(P+Q\) can intersect \(P+Q\) in at most one line. To meet both \(P\) and \(Q\), this line must be \(L\), which would preclude meeting the third support.

In the common-line case the hyperplane annihilated by that line is isotropic for every polar in the pencil. On each of its two cosets all the functions are affine, so the feasible portions and their visible images are affine or empty. An affine set contained in \(A^m\) has at most \(2^m\) points, since its projection to each copy of \(A\) has at most two points. If the entire pencil is zero, the same affine argument applies on the original domain.

In the three-dimensional case let \(H\) be the annihilator of the common three-dimensional support, so \(H\) lies in the common radical of every polar. The derivatives of both the compatibility equations and the output map along \(H\) are consequently linear maps independent of the base point. On each inhabited coset, the feasible set is an affine translate of the kernel of the compatibility derivative, and the image is an affine translate of the same fixed space \(E\), given by the output derivative of that kernel. On a block where \(E\) projects nontrivially, its projection has size two, and every inhabited coset uses the same edge of \(A\). Indeed, a difference of distinct points of \(A\) determines its unordered pair uniquely. Let \(h\) count the other blocks. There are at most eight \(H\)-cosets, and there are at most \(4^h\) possible tuples on those other blocks. Since the active blocks together have at most \(2^{m-h}\) possible tuples and each coset has only one tuple on the other blocks, the image has at most
\[
 2^{m-h}\min(8,4^h)\le 2^{m+1}
\]
points. The last inequality follows by using \(4^h\) when \(h\le1\), and eight when \(h\ge2\).

For the consequence, first eliminate the common radical of the original system as above. A codimension-\(s\) subspace of the original domain projects onto a subspace of effective support of codimension at most \(s\), and the restricted polars descend with the same ranks, since the eliminated directions are in the common radical. Slice the effective feasible set by those cosets and apply the local theorem to each. Its image has size \(4^m\), which is at most \(2^s2^{m+1}\), hence \(m\le s+1\). The local bound is attained for \(m\ge1\) by one full AND block and \(m-1\) affine binary choices in the other blocks.

A further consequence concerns any quadratic image contained in \(A^m\) with combined polar rank at most four. If a compatibility equation has rank two and positive mean sign, its zero set is three cosets of its polar radical, on each of which the combined pencil has rank at most two by the pivot argument. The local theorem bounds their total image by \(3\cdot2^{m+1}\). The remaining compatibility equations on those cosets can be arbitrary.

## Image bound for rank-four restrictions

**Theorem.** Let \(S\) be a common zero set of binary quadratics on an affine space. Let \(\Phi\) be a quadratic map with \(\Phi(S)\subseteq A^m\), and suppose the combined polar pencil of the compatibility equations and the coordinates of \(\Phi\) has ordinary rank at most four. Then \(|\Phi(S)|\le 7\cdot 2^m\). In particular, the ordinary-rank-six case for four AND gates cannot have a hyperplane restriction of generic rank at most four.

**Proof.** If \(S\) is empty the result holds. Otherwise, write \(c\) for the dimension spanned by the compatibility functions. If none of the nonzero functions has positive mean sign, the density of \(S\) is at most \(2^{-c}\), by character orthogonality. Each nonempty visible fiber on the \(n\)-dimensional domain has at least \(2^{n-c-m-2}\) points by the fiber divisor, yielding \(|\Phi(S)|\le 2^{m+2}\). If some positively biased compatibility equation has rank two, the previous rank-two theorem yields \(|\Phi(S)|\le 3\cdot 2^{m+1}\). The remaining case has a positively biased rank-four compatibility equation \(q\). A nonzero rank-zero compatible function has nonpositive mean sign.

Let \(H\) be the polar radical of \(q\). The pivot argument with \(M=B_q\) shows that \(H\) is isotropic for the entire combined pencil. Write the direction space as \(U\oplus H\) with \(\dim U=4\). With \(B\) a generic member of the pencil, put \(X=B_{UH}\colon H\to U^*\). In \(M+tB\), the \(U\) block is invertible and the remaining Schur complement is
\[
 t^2 X^{\mathsf T}(M_{UU}+tB_{UU})^{-1} X .
\]
It must vanish because the total rank is at most four. Hence \(X^{\mathsf T}M_{UU}^{-1}X=0\), and the image of the generic \(X\) is isotropic for the nondegenerate alternating form on \(U^*\) represented by \(M_{UU}^{-1}\). In particular the rectangular pencil of cross blocks \(X\) has ordinary rank at most two.

We claim that the span of all the cross-block images is proper in \(U^*\), or that their common kernel on \(H\) has codimension at most two. The claim holds when \(\dim H\le2\). When the maximum binary cross-block rank is at most one, write nonzero cross blocks as outer products. Any two such blocks must share their image line or their functional line, since otherwise their sum has rank two. Two blocks with independent image lines must have a common functional line, and comparing any other nonzero block with both forces that same functional line. Thus the claim holds in this case. In maximum binary rank two with \(\dim H\ge3\), apply [de Séguins Pazzis, Theorem 3.5](https://arxiv.org/abs/1405.1575). The common-image and common-kernel compressions give the two stated alternatives directly. All the exceptional three-row and three-column cases in that theorem have proper common image in \(U^*\). The remaining compression has all matrices of the form
\[
 X=e\otimes\alpha+f\otimes\ell ,
\]
where \(e\ne0\) and \(\ell\ne0\) are fixed and \(\alpha,f\) vary. If the generic \(\alpha\) vanishes on \(\ker\ell\), the common kernel has codimension at most one. Otherwise the generic image contains \(e\), since some vector in \(\ker\ell\) gives a nonzero multiple of \(e\). Isotropy forces \(f\) to pair to zero with \(e\) in the form on \(U^*\). This identity in the generic coefficients places all cross-block images in the fixed proper hyperplane perpendicular to \(e\). This proves the claim.

In the proper-common-image case, take a nonzero \(u_0\in U\) annihilated by all cross-block images. The subspace \(H+\langle u_0\rangle\) is isotropic for all the polars. Since the sign mean of \(q\) is nonzero, its restriction to each \(H\)-coset is constant. Its zero set on \(U\) has ten points. Precisely six of them have their translate by \(u_0\) also in the zero set: the two terms \((-1)^{q(u)}\) and \((-1)^{q(u+u_0)}\) each sum to four, while \((-1)^{q(u)+q(u+u_0)}\) has sum zero because the derivative of \(q\) in the nonzero direction \(u_0\) is nonconstant. Thus the zero set is partitioned into three lines in direction \(u_0\) and four singletons. Their full preimages in \(U\oplus H\) are seven affine spaces on which the combined pencil vanishes. On each, both the remaining equations and the visible map are affine, so the image has at most \(2^m\) points.

In the common-kernel case, let \(K\le H\) be the common kernel of the cross blocks. It lies in the common radical of all the full polars and has codimension at most six in the original direction space. The positively biased rank-four equation \(q\) descends to the quotient by \(K\), with a \(5/8\) zero fraction. Hence at most 40 cosets of \(K\) are inhabited. The fixed output-direction argument in the rank-two proof gives \(|\Phi(S)|\le 2^{m-h}\min(40,4^h)\), where \(h\) counts the blocks with zero projection of the common output direction. This is at most \(5\cdot 2^m\), using \(4^h\) for \(h\le2\) and 40 for \(h\ge3\). All cases imply the stated bound.

Finally, eliminate the common radical of the original presentation. Restriction to an original hyperplane descends to an effective subspace of codimension at most one with the same restricted rank. The at most two affine cosets give at most \(14\cdot2^4=224\) points altogether, whereas four independent AND gates have 256 tuples. This proves the rank-six exclusion.

More generally, the same argument on a codimension-\(s\) restriction of rank at most four gives \(4^m\le 2^s\cdot7\cdot2^m\), hence \(m\le s+2\). Taking \(s=0\) proves the unrestricted ordinary rank bound of six for three independent AND gates with arbitrary auxiliaries: rank at most four would produce at most 56 of the required 64 tuples. The sharp rank-two image bound and the affine rank-zero argument similarly give the unrestricted ordinary rank bound \(2m\) for \(m=2\) and \(m=1\).
