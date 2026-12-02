# Circuits of the determinantal matroid across small separators

Over a field \(k\) of characteristic zero, rank-\(r\) determinantal matroid circuits across a fixed common vertex separator are classified by finite-dimensional exterior spaces computed on individual pieces. For a separator with \(a\le r\) row vertices and \(b\le r\) column vertices, the largest exterior space used for gluing has dimension \(\max_j\binom{ab}{j}\). Its coefficient field needs only \((a-1)(b-1)\) independent parameters when \(a,b>0\). A separator with one row and two columns admits an explicit line-and-plane circuit rule over the rational numbers when \(k=\mathbb Q\).

## The partial stresses at a separator

Write \(x_{ij}=v_j(u_i)\) with generic row vectors \(u_i\in k^r\) and column covectors \(v_j\in(k^r)^*\). The matroid of the \(x_{ij}\) is represented by their Jacobian rows \(J_{ij}\) over the field of all generic coordinates. This uses the differential criterion for transcendence degree in characteristic zero. The matroid closure consists of positions with finitely many generic completions. [Király, Theran and Tomioka, Theorem 12](https://jmlr.org/papers/volume16/kiraly15a/kiraly15a.pdf#page=10)

Let \(A,B\) be the shared row and column sets of a collection of pieces. Their other vertices are pairwise disjoint. Let \(S=A\times B\) and place each observed edge of \(S\) in a single boundary set \(D\). Choose \(E_i\) from the other observed edges of piece \(i\). For an edge coefficient vector \(w=(w_{ij})\) on \(E_i\), write the row loads \(R_i=\sum_jw_{ij}v_j\) and column loads \(C_j=\sum_iw_{ij}u_i\). The identity
\[
\sum_i u_i\otimes R_i=\sum_j C_j\otimes v_j
\]
holds term by term in the two sums.

Suppose the loads vanish off \(A,B\). The shared vectors and shared covectors are each linearly independent by the bounds \(a,b\le r\). Project the displayed identity modulo the span of the \(v_j\) on the covector side. Independence of the \(u_i\) forces \(R_i\in\operatorname{span}\{v_j:j\in B\}\) for \(i\in A\). Project on the vector side in the same way to obtain \(C_j\in\operatorname{span}\{u_i:i\in A\}\) for \(j\in B\). Comparing coefficients in the resulting tensor product expresses both loads using the same matrix \(z\in k(\mathrm{coordinates})^{S}\). Thus the boundary load is uniquely \(\sum_{e\in S}z_e J_e\). This also proves independence of the virtual Jacobian rows indexed by \(S\).

Let \(W_i\) be the space of normalized signatures \(s=(x_e z_e)_{e\in S}\) that arise from coefficient vectors on \(E_i\) equilibrated off the separator. Write \(\nu(E_i)=|E_i|-\operatorname{rank}(E_i)\) for ordinary stress dimension. The linear map from partial stresses on piece \(i\) to \(W_i\) is onto with kernel the ordinary stresses. An edge coefficient on \(D\) contributes its normalized coordinate in \(k(\mathrm{coordinates})^D\), extended by zero on \(S\setminus D\). Interior load equations decouple among the pieces. The remaining equations impose only that all normalized contributions sum to zero. Consequently, if \(d_i=\dim W_i\) and \(E=D\cup\bigcup_i E_i\), then
\[
\nu(E)=\sum_i\nu(E_i)+\sum_i d_i+|D|-
   \dim\left(k(\mathrm{coordinates})^D+\sum_i W_i\right).
\]
If \(ab=0\), the signature space is zero and the rank is additive. In every case, a nonempty \(E\) is a circuit exactly when the formula gives \(1\) and gives \(0\) for each single-edge deletion. For a circuit meeting more than one summand, every \(E_i\) is independent. In that case each partial stress is the unique lift of its normalized signature.

The row-intersection approach is related to Kalai, Nevo and Novik’s bipartite Gluing Lemma. Their Lemma 3.10 identifies the intersection of complete-piece spans when both shared part sizes reach their respective dimensions, and when one part is empty and neither part size exceeds its dimension. The displayed formula uses the individual subspaces of the boundary span with missing separator edges and multiple pieces. The biclique-sum theorem of Bernstein, Blekherman and Sinn computes generic completion rank for an observed shared biclique in its stated range. [Kalai, Nevo and Novik, Lemmas 3.9–3.10](https://sites.math.washington.edu/~novik/publications/BalancedRigidity.pdf#page=11) · [Bernstein, Blekherman and Sinn, Theorem 4.8](https://arxiv.org/pdf/1802.09513#page=15)

## The coefficient field for a rectangular separator

Assume \(a,b>0\). Simultaneously applying \(g\in\mathrm{GL}_r\) to vectors and \(g^{-1}\) to covectors preserves every \(x_e\). It preserves the linear relations among Jacobian rows and therefore all coordinates in the signature space. Independently scaling the vertex vectors and covectors by nonzero scalars \(\lambda_i,\mu_j\) scales each entry by \(\lambda_i\mu_j\). After an invertible change in the Jacobian ambient space, the Jacobian rows are multiplied by the same factors. Coefficients on each edge in a relation scale inversely. Thus each normalized signature \(x_ez_e\) is unchanged.

The only boundary data needed after these changes of coordinates are cross ratios of the pairing block. First use the row and column scalings \(\lambda_i=1/x_{i1}\) and \(\mu_j=x_{11}/x_{1j}\) on the boundary, numbering \(A,B\) from \(1\). The resulting block \(Y\) has first row and first column all ones. Its remaining entries are
\[
t_{ij}=\frac{x_{ij}x_{11}}{x_{i1}x_{1j}}\qquad(i,j\ge2).
\]
These are algebraically independent because the generic pairing block has independent entries and the normalization is a birational change of coordinates on the open set where the first row and column entries are nonzero. The pairing block has rank \(\min(a,b)\).

Given any two independent vector and covector configurations with the same pairings, a simultaneous general linear change takes one to the other. To see this, let \(U:k^a\to k^r\) be the injective map formed by the row vectors and let \(V:k^r\to k^b\) be the surjective map formed by the covectors. The product \(VU\) is the transpose of \(Y\). Take the displayed basis of \(\operatorname{im}U\), choose a complement to \(\operatorname{im}U\cap\ker V\) in \(\ker V\), and adjoin lifts under \(V\) of a fixed complement to \(\operatorname{im}(VU)\) in \(k^b\). The result is a basis of the ambient vector space. Using the same complement in the codomain for the second configuration, the map carrying corresponding basis vectors to each other preserves \(U\) and \(V\) in the required sense. The construction uses Gaussian elimination over the boundary field. Thus one may use the standard unit vectors for \(U\), put \(Y\) in the first \(a\) coordinates of the covectors, and add independent coordinates to the last \(b-a\) covectors when \(b>a\).

Carry out this normalization over the generic boundary function field. Each piece’s interior coordinates transform invertibly over that field, preserving algebraic independence of all the interior coordinate blocks. The normalized boundary model is already defined over the smaller field
\[
F=k(t_{ij}: i,j\ge 2).
\]
The local signature spaces in this model are over \(F(X_i)\) with disjoint blocks \(X_i\) of generic interior variables. All ranks computed in the model are preserved by extending scalars back to the original boundary field. In particular a star separator uses the ground field, a \(2\times2\) separator uses one parameter, and every separator with at most three vertices of each color uses at most four parameters.

## Gluing using exterior powers

Calculate each \(W_i\) by local elimination. For each degree \(j\), write a basis of \(\bigwedge^j W_i\) over \(F(X_i)\), express each element in the standard exterior basis on \(S\), and clear its denominators. Let \(P_{i,j}\subseteq\bigwedge^j F^S\) be the \(F\)-span of all coefficient vectors in the resulting polynomials in \(X_i\). In degree zero take \(P_{i,0}=F\). This space is independent of the basis and denominators. An \(F\)-linear functional kills it exactly when its scalar extension kills \(\bigwedge^j W_i\). Equivalently \(P_{i,j}\) is the smallest \(F\)-subspace whose extension contains the local exterior space.

The dimension of the sum of the local signature spaces is at least \(q\) exactly when for some integers \(j_i\) summing to \(q\), a wedge of elements from the spaces \(\bigwedge^{j_i}W_i\) is nonzero. By multilinearity one can check basis wedges. After local denominator clearing, the variables in these factors occupy disjoint blocks \(X_i\). The coefficient indexed by a tuple of monomials from the blocks is exactly the wedge of the corresponding coefficient vectors. Therefore nonvanishing is equivalent to the existence of vectors from \(P_{i,j_i}\) whose wedge is nonzero. The same argument includes the observed coordinate space \(F^D\) by treating it as a constant extra piece.

Compute the maximum nonzero degree starting from \(T_0^{(0)}=F\) and \(T_0^{(j)}=0\) for \(j>0\). On passing piece \(i\), set
\[
T_i^{(q)}=\sum_{p+j=q}\operatorname{span}
   \{a\wedge b:a\in T_{i-1}^{(p)},\, b\in P_{i,j}\}.
\]
The largest \(q\) with \(T_i^{(q)}\ne0\) after the final piece gives the required sum dimension. Combining it with the stress formula gives an exact rank and circuit test from local coefficient spaces and bounded-dimensional gluing operations. Local computations can use polynomial or rational function elimination. The gluing computation avoids rational functions in the combined interiors.

If \(a<r\) and \(b<r\), a missing entry between interiors of different pieces is independent over all the observations. For such an entry, with vector \(u\) in one piece and covector \(v\) in another, take a linear map \(X\) annihilating the boundary vectors and with image in the common kernel of the boundary covectors. Apply the infinitesimal change \(I+\varepsilon X\) to the vectors in the first piece and the inverse change to its covectors. This fixes the boundary and preserves the observed entries. To make the derivative of the missing entry nonzero, take \(X\) as a rank-one map \(w\otimes\phi\), where \(w\) is in the boundary covectors’ kernel and \(\phi\) annihilates the boundary vectors. Genericity permits \(v(w)\ne0\) and \(\phi(u)\ne0\) because both boundary spans are proper. The derivative is \(v(w)\phi(u)\ne0\). Thus for these separators, the rank rule applied to additions within a piece or in the boundary and this independence result for cross entries give the entire observation closure.

## A two-entry separator

For a separator with one row and two columns, or its transpose, view each nonzero \(W_i\) as a line or plane in \(F^2\), where \(F=k\). Call a line constant when its projective direction belongs to \(F\). A line with a single nonzero coordinate is constant. For a line with two nonzero coordinates, constancy is exactly membership of their ratio in \(F\).

Lines from different pieces coincide precisely when both are constant and their projective directions agree. Indeed, on a common affine patch, equality of their ratios in the full fraction field places the common ratio in the intersection \(F(X_i)\cap F(X_j)=F\) for disjoint interior blocks. One can test this last equality by inspecting whether the rational coordinate ratio depends on local variables. Each observed separator entry contributes its coordinate axis as an additional line.

A circuit involving more than one summand can occur only in the following configurations, and each is sufficient with the indicated edge-essentiality test.

- Two equal lines.
- Three pairwise distinct lines.
- One plane and one line.

In each case the relation has nonzero vector contribution from every participating summand. This follows directly from dependence of nonzero vectors in a plane. All remaining configurations either give no relation, contain a smaller relation, or have relation dimension at least two. If a participating piece contributes a line, each of its edges must be essential for that line. Deleting an essential edge kills the signature. If a participating piece contributes a plane, each edge deletion must leave a signature space excluding the other summand’s line. These are exact tests of whether the unique lifted relation has a nonzero coefficient on every selected edge. For a plane whose edge deletion leaves a line, the same constant-direction test applies to the resulting line and its counterpart from the other summand. A zero-signature piece contributes no edges to a mixed circuit.

## A three-piece rank-three circuit

Take three copies of \(K_{4,4}\) sharing exactly one row vertex \(u\) and two columns \(b_1,b_2\), with otherwise disjoint vertices. Delete the two shared entries \(ub_1,ub_2\), keeping the other fourteen edges in each copy. The entire \(K_{4,4}\) is a rank-three determinantal circuit. Its Jacobian rank is \(15\), and the cofactor relation has all sixteen coefficients nonzero at the generic rank-three point. Thus each piece is independent, has a one-dimensional signature, and every one of its fourteen edges is essential.

The cofactor ratio between the two shared entries is, up to sign, the ratio of the \(3\times3\) column-factor minors deleting \(b_1,b_2\), since the same row-factor minor cancels. Take the shared column vectors to be \(e_1,e_2\). Vary two interior columns as \(e_3\) and \(e_1+t e_2+e_3\). Their column dependence has coefficients on \(b_1,b_2\) proportional to \(1,t\). Keep the shared row pairings nonzero. This exhibits a nonconstant normalized signature. The three independent interiors give three pairwise distinct signature lines. The two-entry rule proves that all forty-two edges form a circuit. Any single-edge deletion kills one signature line and leaves the other two distinct.

## Four shared vertices of one color

The same method covers the remaining type of separator of total size four in rank three. Suppose all four shared vertices are rows. Their generic vectors \(u_1,\ldots,u_4\) have a one-dimensional relation space. Fix a nonzero generator \(c=(c_1,\ldots,c_4)\). Any local load supported on these four rows has the form \(R_i=c_iR\) for one covector \(R\). Indeed, apply each coordinate functional on the covector space to \(\sum_i u_i\otimes R_i=0\). Thus a piece contributes a subspace \(W_i\subseteq(k^3)^*\) of possible \(R\), and a total relation requires their sum to be zero. The nullity formula applies with this three-dimensional space and \(D=\varnothing\).

There is a canonical generic frame for the four shared vectors. In the basis \(u_1,u_2,u_3\), write \(u_4\) as a combination with all coefficients nonzero. A diagonal change of basis with independent vertex scalings takes the vectors to \(e_1,e_2,e_3,e_1+e_2+e_3\). As before, these changes are invertible over the boundary field and preserve independence of the interior parameter blocks. The local spaces can now be calculated over \(k(X_i)\), and the exterior calculation uses dimension three over \(k\). The transpose gives the case of four shared columns. Combined with the rectangular formula, the circuit classification therefore applies to every common separator of total size at most four in rank three.

## Line signatures

When each participating summand contributes one signature line, write \(C_i=P_{i,1}\) for the ground-field span of the coefficients of its generator. An observed boundary entry contributes its ordinary coordinate line. A subset \(I\) of these lines is independent exactly when
\[
\dim\Bigl(\sum_{i\in J}C_i\Bigr)\ge |J|\qquad\text{for every }J\subseteq I.
\]
The disjoint variable argument identifies independence with the existence of linearly independent representatives from the \(C_i\). The conditions are necessary by dimension. For sufficiency, induct on the number of spaces. If a nonempty proper subset attains equality, choose representatives for that subset and quotient by its span. The inequalities on unions with that subset imply the corresponding inequalities in the quotient, so choose the remaining representatives there and lift them. If every nonempty proper subset has slack, choose a nonzero representative from the last space and quotient by its line. Each subset of the other spaces loses at most one dimension, so again the inequalities descend. The single-space case is immediate.

Consequently, for independent local edge sets with every edge essential to its line, these summands form a mixed circuit precisely when the inequality holds for every proper subset of summands and the full sum of the \(C_i\) has dimension one less than the number of summands. In a three-dimensional interface, three participating lines give a circuit when their three coefficient spaces span a plane and no pair has the same constant line. Four participating lines give a circuit when every triple satisfies the inequalities.

## Arbitrary separator size

Over the field of boundary factor coordinates, view the interface as the kernel of the conservation map \((R,C)\mapsto\sum_i u_i\otimes R_i-\sum_j C_j\otimes v_j\). Write \(a'=\min(a,r)\) and \(b'=\min(b,r)\). The two summands in the image of this map have dimensions \(ra'\) and \(rb'\), and their intersection has dimension \(a'b'\). The kernel therefore has dimension \(r(a-a')+r(b-b')+a'b'\). Use any basis of the kernel over the boundary field and give every observed boundary entry its own load vector. The same nullity and exterior calculations then apply without size restrictions, using this interface dimension. For a missing entry across two pieces, merge those pieces and use the same local computation on the resulting piece with the extra edge. This gives the generic closure for any separator decomposition.
