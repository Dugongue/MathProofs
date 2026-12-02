# All optimal partition decompositions of the five-column determinant

Let \(K\) be any field. A partition summand is a product of multilinear forms on complementary nonempty sets of columns. A cut is unordered, and in order five we name it by its smaller side. Every shortest partition decomposition of \(\det_5\) has five summands. Up to a permutation of the columns its cut multiset is one of the following.

| Cut multiset | Form of the decomposition |
|---|---|
| \(\{1\}\) five times | Laplace expansion in a basis of covectors on the first column |
| \(\{1\},\{2\},\{3\},\{4\},\{5\}\) | Laplace expansion on one common covector, with all coefficient changes given below |
| \(\{1\},\{1,2\},\{1,3\},\{1,4\},\{1,5\}\) | One symplectic form on the kernel of the singleton covector, with independent shears of the bilinear factors |

Every multiset in the table occurs over every field. In the last row there exist decompositions with a **rank-five bilinear factor**. These cannot be obtained from a Pfaffian row expansion by column changes, permutations, or inverse rescaling within summands. They are obtained from it by adding a multiple of the singleton covector to a bilinear factor and adjusting the singleton term. This describes the whole mixed family. The mixed-star coefficient description holds in every odd size at least five. In those sizes, a further consequence of even determinant rigidity is that a singleton cut occurs at most once unless all summands use it.

## The exact cut calculation

Use the following integral necessary condition for a cut sequence \(I_1,\ldots,I_r\) on \(n\) columns:
\[
 \prod_{j=1}^r\left(\sum_{i\in I_j}x_i\right)=0
 \quad\text{in}\quad
 R_n=\mathbb Z[x_1,\ldots,x_n]/(e_1,\ldots,e_n).
\]
Here \(e_i\) is the elementary symmetric polynomial of degree \(i\). Over the algebraic closure of the input field, take the variety of ordered independent lines and its map to the complete flag variety by successive spans. Choosing a complement line to each previous span inside the next span exhibits the map as an iterated affine-space bundle. The Chow ring is therefore the integral flag Chow ring above, with \(x_i\) the first Chern class of the dual of line \(i\). A factor on a chosen \(I_j\) defines a section of a line bundle of class \(\sum_{i\in I_j}x_i\). The sections have no common zero since the determinant is nonzero on independent lines. The top Chern class of their direct sum vanishes. This argument uses integral Chow classes in every characteristic. [Integral cut obstruction](https://github.com/Dugongue/MathProofs/blob/b02bc488e1ae0b5316d74496f3c35cbc1a10d9f8/GrochowOpenProblemSolutions2/DETERMINANT-PARTITION-RANK.md) · [Chen–Zhao, flag ring and top Chern class](https://arxiv.org/html/2607.21015v1)

For the exact calculation, let \(h_m\) denote the complete homogeneous polynomial of degree \(m\) on its displayed variables. The ideal \((e_1,\ldots,e_n)\) equals
\[
 (h_i(x_i,\ldots,x_n)\mid 1\le i\le n).
\]
In the elementary-symmetric quotient, the inverse of \(\prod_{j=i}^n(1-x_j t)\) equals \(\prod_{j<i}(1-x_j t)\), whose coefficient of \(t^i\) vanishes. This gives one inclusion. For the reverse, descending induction on \(i\) in the complete-homogeneous quotient shows \(h_j(x_i,\ldots,x_n)=0\) for all \(j\ge i\). The initial case is \(x_n^n=0\). At step \(i\), use the defining relation for \(j=i\) and the recurrence
\[
 h_j(x_i,\ldots,x_n)
 =h_j(x_{i+1},\ldots,x_n)+x_i h_{j-1}(x_i,\ldots,x_n).
\]
Taking \(i=1\), all positive-degree complete homogeneous polynomials vanish, so their inverse generating series gives \(e_j=0\).

The triangular presentation is monic of degree \(i\) in \(x_i\), with remaining coefficients involving only \(x_{i+1},\ldots,x_n\). Successive monic division makes the monomials with exponents \(0\le a_i<i\) a \(\mathbb Z\)-basis. To reduce one monomial, choose its first exponent \(a_i\ge i\), replace \(x_i^i\) by the negative sum of the other terms of \(h_i\), and recur. Each substitute is strictly smaller in lexicographic order among monomials of that total degree. The companion exact script multiplies the cut linear forms in this basis for every multiset of the five singleton and ten pair cuts. Its complete output, before column permutations, is as follows.

| Number of cuts | Multisets tested | Zero normal form |
|---|---:|---:|
| 1 | 15 | 0 |
| 2 | 120 | 0 |
| 3 | 680 | 0 |
| 4 | 3,060 | 0 |
| 5 | 11,628 | 11 |

The last set contains precisely the five repeated-singleton layouts, the one distinct-singleton layout, and the five singleton-and-star layouts listed above. In particular, lengths smaller than five are impossible. The calculation uses Python integers with the displayed recurrence and has no solver or field dependencies. An independent check pairs each cut product against every complementary-degree monomial by alternation in top degree. It returns the same verdict for each multiset. [Exact enumeration](check_det_cuts.py)

## The two slice cases

If all cuts occur at one column, the five covectors there must span the five-dimensional dual space. Otherwise a nonzero vector in their common kernel can be completed to a basis, contradicting the identity. In the resulting dual basis the complementary factors are unique, by evaluating the chosen column on each dual vector. This is exactly a Laplace expansion.

If there is one singleton at every column, the kernels of the five nonzero covectors are hyperplanes. Their sum cannot be the whole space. Otherwise any subcollection of at most four has dimension at least its size, since each member has dimension four, and the full collection also satisfies the condition. The linear independent-transversal criterion gives a choice of a basis from the five kernels, contradicting the identity. This criterion states that independent choices from \(U_1,\ldots,U_m\) exist if every subcollection has sum dimension at least its size. For a proof, if a nonempty proper subcollection attains equality, choose a basis for its span by induction and apply induction to the other subspaces in the quotient by that span. If no proper subcollection attains equality, choose any nonzero representative for one index and quotient by its line. Every subcollection of the remaining subspaces loses at most one dimension and keeps the required inequality. This proves the criterion.

Hence all five kernels are a common hyperplane \(H\). Normalize the covectors to one \(\ell\) with kernel \(H\), using inverse rescaling in each summand. Choose \(w\) with \(\ell(w)=1\), and split \(v_i=h_i+\ell(v_i)w\). Expanding the determinant gives a fixed Laplace expression because terms using two copies of \(w\), or five vectors in \(H\), are zero. Every change of its complementary factors belongs to the following explicit family. For each subset \(S\subseteq[5]\) with \(|S|\ge2\), choose multilinear forms \(a_{i,S}\) on the columns \(h_j\) for \(j\notin S\), for each \(i\in S\), subject to \(\sum_{i\in S}a_{i,S}=0\). Add to the complementary factor at column \(i\) the expression
\[
 \sum_{S\ni i,\ |S|\ge2} a_{i,S}(h_j:j\notin S)
 \prod_{j\in S\setminus\{i\}}\ell(v_j).
\]
These changes cancel after multiplication by the singleton forms. Conversely, expand any change in the complementary factors by the \(H\oplus Kw\) splitting. Components are indexed by \(S\), the set of columns supplying a copy of \(w\) after multiplying by the singleton form. The component for \(|S|=1\) must vanish. Each component for \(|S|\ge2\) must have the zero sum displayed above, and the components are independent. Thus there is no further freedom. This coefficient description is the multilinear version of the slice syzygies in the earlier classification. [Lampert–Moshkovitz, Sections 2.1–2.2](https://arxiv.org/html/2509.06294v1#S2)

## All mixed-star coefficients in odd dimension

Let \(n\ge5\) be odd and suppose the cuts consist of a single singleton at column \(1\) and the \(n-1\) pairs \(\{1,j\}\). Write \(V=K^n\) and
\[
 \det(v_1,\ldots,v_n)
 =\ell(v_1)B(v_2,\ldots,v_n)
  +\sum_{j=2}^n F_j(v_1,v_j)G_j(v_{\widehat1,\widehat j}).
\]
All first factors are nonzero by optimality. For any nonzero \(u\in H=\ker\ell\), the singleton term vanishes at \(v_1=u\). Pass to \(V/Ku\). The images of the kernels of \(F_j(u,-)\) each have dimension at least \(n-2\). If their sum is \(V/Ku\), the independent-transversal criterion gives \(n-1\) independent choices in the quotient and hence a contradiction. Thus all images are one common hyperplane there. This forces each original kernel to be one common hyperplane of \(V\) containing \(u\). In particular \(F_j(u,-)\) is nonzero and \(F_j(u,u)=0\). The maps \(F_j|_{H\times V}\) are injective as maps \(H\to V^*\). For every \(u\ne0\) their values are proportional to \(F_2(u,-)\); their images agree since they have dimension \(n-1\). Comparing on a basis of \(H\) and on pairwise sums of its basis vectors now gives nonzero constants \(\lambda_j\) with \(F_j|_{H\times V}=\lambda_j F_2|_{H\times V}\).

The restriction of \(F_2\) to \(H\times H\) is alternating, by polarizing its zero diagonal. Its rank is at least \(\dim H-1\) since the injective map \(H\to V^*\) loses at most one rank upon taking its image in \(H^*\). An alternating form has even rank, so the rank is \(\dim H=n-1\). Extend \(F_2|_{H\times V}\) to an alternating form \(\Omega\) on \(V\): for \(w\) with \(\ell(w)=1\) retain its assigned values on \(H\times Kw\), negate these on \(Kw\times H\), and take zero on \(Kw\times Kw\). This extension is unique. Then the original factors are exactly of the form
\[
 F_j(u,v)=\lambda_j\Omega(u,v)+\ell(u)\eta_j(v)
\]
for some \(\eta_j\in V^*\), with \(\lambda_2=1\) in the normalization just used.

To construct the complementary factors, put an alternating form \(\widetilde\Omega\) on \(V\oplus Ke\) by retaining \(\Omega\) on \(V\) and setting \(\widetilde\Omega(v,e)=\ell(v)\). It is nondegenerate. A vector \(v+ce\) in its radical first gives \(\ell(v)=0\) from pairing with \(e\), then \(v=0\) from pairing with \(H\), and finally \(c=0\) from pairing with an element of \(\ell\)-value one. The Gram Pfaffian on \(v_1,\ldots,v_n,e\) is \(\operatorname{Pf}(\widetilde\Omega)\det(v_1,\ldots,v_n)\) in the indicated basis. Expand it along position \(1\) and divide by the nonzero \(\operatorname{Pf}(\widetilde\Omega)\). Denote the resulting complementary factors for leading factors \(\ell,\Omega\) by \(B^0,G_2^0,\ldots,G_n^0\), with Pfaffian row-expansion signs included. [Odd Pfaffian construction](https://github.com/Dugongue/MathProofs/blob/b02bc488e1ae0b5316d74496f3c35cbc1a10d9f8/HeadlineResearchProofs/DeterminantOddNonLaplace.md)

The original \(G_j\) must equal \(\lambda_j^{-1}G_j^0\). Indeed, restrict \(v_1\) to \(H\). Over the algebraic closure, for a dense open set of tuples \(v_2,\ldots,v_n\), the \(n-1\) covectors \(\Omega(-,v_j)|_H\) form a basis of \(H^*\). Nonemptiness follows by taking these vectors to be a basis of \(H\). Comparing coefficients of \(v_1\) on this open set determines each \(G_j\) as a polynomial. The equality descends to the input field. Now the original singleton factor is forced to be
\[
 B=B^0-\sum_{j=2}^n \lambda_j^{-1}\eta_j(v_j)G_j^0.
\]
Conversely this identity gives the determinant for every choice of the shears. All summands remain nonzero, since vanishing of any summand would contradict the odd-size partition-rank lower bound. In order five this also follows from the preceding exact calculation.

For example, start with a Pfaffian expansion and put \(\eta_2=\ell\) with all other shears zero and all \(\lambda_j=1\). The alternating form \(\Omega\) has rank \(n-1\) and its radical is a line complementary to \(H\). On \(H\oplus\operatorname{rad}\Omega\), \(\Omega+\ell\otimes\ell\) has nondegenerate blocks of ranks \(n-1\) and one. Its full rank is preserved under independent changes of basis of the two columns. An odd-size alternating form has rank at most \(n-1\), so this gives the claimed different bilinear factor. The formula and argument work also in characteristic two.

## The integral mixed-star coefficient scheme

The fixed mixed-star layout has the same parametrization over any commutative ring. More precisely, let \(V_{\mathbb Z}=\mathbb Z^n\). The affine scheme of all coefficients \((\ell,B,F_j,G_j)\) satisfying the displayed mixed-star identity is isomorphic over \(\mathbb Z\) to
\[
 \{(\ell,\Omega)\in V_{\mathbb Z}^*\oplus\Lambda^2V_{\mathbb Z}^*
          \mid \operatorname{Pf}(\widetilde\Omega)\ \text{invertible}\}
 \ \times(\mathbb G_m)^{n-2}\times \mathbb A^{n(n-1)}.
\]
Here affine spaces represent their linear coefficient coordinates. The last two factors are \(\lambda_3,\ldots,\lambda_n\) and the coordinates of \(\eta_2,\ldots,\eta_n\), with \(\lambda_2=1\). The map to decompositions is given by the formulas above. In particular the scheme is smooth over \(\mathbb Z\).

To check for infinitesimal freedom, work at any geometric point. Fixed inverse term scalings and fixed shears reduce its bilinear factors to \(F_j=\Omega\). These operations are automorphisms of the full coefficient scheme. For instance adding \(\ell\otimes\gamma_j\) to \(F_j\) can always be compensated by subtracting \(\gamma_j(v_j)G_j\) from \(B\). Subtract from the given tangent vector the model tangent obtained by varying \(\ell\) by its assigned first-order value and holding the other parameters fixed. The remaining tangent has \(\dot\ell=0\).

Let \(h_j=\dot F_j\), choose \(u\ne0\) in \(H\), and let \(v_2,\ldots,v_n\) be a basis of \(W=\ker\Omega(u,-)\). Put \(S=\sum_j G_j^0(v_{\widehat1,\widehat j})v_j\). In the Gram Pfaffian identity on \(V\oplus Ke\), substituting \(v_1=e\) makes the Pfaffian zero because the last vector is also \(e\). Expansion along position \(1\) yields \(\ell(S)=0\). For \(v_1\in H\), the determinant covector in position \(1\) is \(\Omega(v_1,S)\). It is a nonzero multiple of \(\Omega(v_1,u)\), since the other vectors form a basis of \(W\) and \(H\) is not contained in \(W\). Nondegeneracy on \(H\) gives \(S=b u\) for some \(b\ne0\).

Write \(u=\sum_j d_j v_j\). The linearized determinant equation at \(v_1=u\) now gives \(\sum_j d_jh_j(u,v_j)=0\), since the unperturbed first factors and the singleton both vanish there. Taking \(v_j=u\) in the basis gives \(h_j(u,u)=0\). For distinct indices \(i,j\) and \(v\in W\setminus Ku\), take \(v_i=v\), \(v_j=u-v\) and complete to a basis of \(W\). Using the diagonal relation gives \((h_i-h_j)(u,v)=0\). It also holds for \(v\in Ku\). Thus each difference \((h_j-h_2)(u,-)\) is proportional to \(\Omega(u,-)\). As in the field argument, the proportions are constant, by comparing a basis of \(H\) and its pairwise sums. Extend \(h_2|_{H\times V}\) to an alternating form \(\dot\Omega\) using its zero diagonal on \(H\). The difference between each \(h_j\) and \(\dot\Omega+\dot\lambda_j\Omega\) vanishes on \(H\times V\), so equals \(\ell\otimes\dot\eta_j\). These are model tangents. After subtracting them, the remaining complementary-factor tangents vanish by the same independent-tuple argument that proved uniqueness of the \(G_j\), followed by cancellation of \(\ell\) in the singleton term.

For descent, the coefficients of \(\ell\) generate the unit ideal on the full coefficient scheme, since they have no common zero at any geometric point. Localize at any one of them and choose coordinates for \(H=\ker\ell\) and \(w\) with \(\ell(w)=1\). Recover a proposed \(\Omega\) regularly in this chart by taking the upper triangular entries of \(F_2|_{H\times H}\) and extending them as an alternating matrix, then using \(F_2|_{H\times Kw}\) for the cross entries. Its restriction to \(H\) is invertible throughout the chart by the geometric classification. Recover proposed \(\lambda_j\) using a fixed diagonal entry of the composite of \(F_j|_{H\times H}\) with the inverse of \(\Omega|_{H\times H}\), interpreted as linear maps from \(H\) to \(H^*\). These diagonal entries are units by the same geometric argument. Recover \(\eta_j=F_j(w,-)-\lambda_j\Omega(w,-)\). The equations equating all factors to the resulting model are closed equations on this chart with only unit denominators. On the model these extraction maps are inverse to the parametrization, giving a closed immersion there.

In a geometric fiber every closed point lies on the model. Its local dimension is at least the model dimension by the closed immersion, and the tangent calculation gives that same dimension as an upper bound for its embedding dimension. Hence the fiber local rings at closed points are regular and the fibers are reduced. Fiberwise the immersion is therefore an isomorphism, and this descends from geometric to ordinary residue fields. To conclude integrally, let \(I\) be the kernel of the chart ring map onto its model ring. The model is flat over \(\mathbb Z\). For each prime \(p\), tensoring the short exact sequence with \(\mathbb F_p\) thus makes \(I/pI\) inject into the full fiber ring, and fiber equality makes this image zero. Nakayama gives \(I=0\) locally over \(p\). It also vanishes over the generic point by rational fiber equality. The charts cover, proving the integral isomorphism.

## Repeated singletons in all odd sizes

Let \(n\ge5\) be odd and let an optimal decomposition of \(\det_n\) have exactly \(r\) singleton cuts at one particular column \(c\), where \(2\le r<n\). Its length is \(n\) by the odd determinant rank theorem. Work over the algebraic closure and let \(H_c\) be the common kernel of these \(r\) covectors. For every \(u\ne0\) in \(H_c\), substitute \(v_c=u\) and restrict all other columns to any chosen complement of \(Ku\). The restricted determinant is a nonzero scalar multiple of the even determinant of size \(n-1\). The chosen \(r\) terms vanish and every remaining cut still has two nonempty sides. The even partition rank is \(n-2\). Therefore \(r\ge3\) is impossible. [Determinant rank by parity](https://github.com/Dugongue/MathProofs/blob/b02bc488e1ae0b5316d74496f3c35cbc1a10d9f8/GrochowOpenProblemSolutions2/DETERMINANT-PARTITION-RANK.md)

Consider \(r=2\), so every specialized decomposition is an optimal even one. Each cut has a two-column side after removing \(c\), and the factor on that side restricts to a nondegenerate alternating form on every complement of \(Ku\) by the even rigidity theorem. Fix one surviving cut and choose one of its two-column sides after deleting \(c\), using arbitrary orientation if both have size two. The same side is valid for every \(u\) and every complement. Before restriction its factor defines a bilinear form \(A(u)\) on \(V\) with entries either constant in \(u\) or homogeneous linear in \(u\), according to which side contained column \(c\). For fixed \(u\), every vector outside \(Ku\) belongs to some complement. Therefore \(A(u)\) is alternating by its zero diagonal on this dense set. It has rank \(n-1\), and its radical line is exactly \(Ku\), since any other radical direction could be included in a complement. [Even rigidity](https://github.com/Dugongue/MathProofs/blob/b02bc488e1ae0b5316d74496f3c35cbc1a10d9f8/HeadlineResearchProofs/DeterminantPfaffianRigidity.md)

A constant form cannot have the varying radical lines of \(H_c\), because \(\dim H_c\ge n-2\). For a linear family use the vector of signed principal deleted Pfaffians of the odd alternating matrix \(A(u)\). The Pfaffian expansion identities show that this vector is in the kernel, and at rank \(n-1\) it is nonzero. For the latter assertion, the radical line has some nonzero coordinate, so the corresponding coordinate hyperplane is a complement and the restricted form there is nondegenerate. The kernel identity follows by the Pfaffian expansion of a skew matrix obtained by adjoining a duplicate row and column, and therefore holds in every characteristic. After choosing coordinates with \(H_c\) a coordinate space, the vector is a polynomial vector of degree \((n-1)/2\) pointwise proportional to \(u\). Writing \(u_i\) for the coordinate linear forms on \(H_c\), this gives \(u_i P_j=u_j P_i\) for its polynomial coordinates. The variables are pairwise coprime and there are at least two. Thus \(P_i=u_i P\) for a common homogeneous \(P\) of degree \((n-3)/2>0\), with coordinates outside \(H_c\) zero. Over the algebraic closure such a homogeneous polynomial vanishes at some nonzero vector in \(H_c\). There the principal Pfaffian vector is zero, a contradiction. This excludes \(r=2\) and proves the assertion.

The full cut and coefficient classification above concerns ordinary partition decompositions of \(\det_5\). In higher odd size the mixed-star and repeated-singleton theorems apply as stated. Other layouts in those sizes are not classified here. The proofs use written arguments and exact finite enumeration.
