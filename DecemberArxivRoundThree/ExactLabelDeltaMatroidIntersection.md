# Deterministic exact-label intersection of linear delta-matroids

December 5, 2026

## Theorems

Write \(\exp_2(t)=2^t\). Define
\[
T(s)=\exp_2\!\left(\exp_2\!\left(O\!\left(\sqrt{\log(s+2)}\,\log\log(s+4)\right)\right)\right)
     =2^{s^{o(1)}}.
\]

**Finite-field identity testing.** Fix a prime \(p\). Over any explicitly presented finite extension \(K/\mathbf F_p\), there is a deterministic black-box hitting set, computable within \(T(s)\) bit time, for nonzero polynomials computed by division-free size-\(s\) circuits whose output has individual degree less than \(p\). The black box must permit evaluation over the polynomially representable extension of \(K\) used by the hitting set. A supplied circuit can be evaluated directly there. The parameter \(s\) includes upper bounds on the number of variables, the circuit encoding length, and the field presentation length. The constant in \(T(s)\) may depend on \(p\). The degree condition is semantic, so intermediate circuit degrees and syntactic structure are unrestricted. This includes all semantically multilinear circuits, even in characteristic two.

**Exact label intersection.** Let two linear delta-matroids on the same \(n\)-element ground set be given by alternating matrices with either specified twists or specified contracted indices. Their coefficient fields may be independently presented finite fields of the same fixed characteristic, or independently presented number fields. Give the elements labels in a finite abelian group \(\Gamma\), presented by an addition table or cyclic factors, and prescribe a target \(\gamma\), or an explicitly listed set of acceptable totals. There is a deterministic algorithm that decides existence of a common feasible set with an acceptable total and finds the lexicographically first one when it exists. Its bit time is \(T(L)\), where \(L\) includes the input size and \(|\Gamma|\). The conclusion holds over every explicitly presented finite field of fixed characteristic and in characteristic zero as stated. It needs neither odd characteristic nor coprimality of \(|\Gamma|\) and the characteristic. The result includes prescribed-label linear matroid parity and prescribed-label common bases of two linear matroids, with witness recovery.

The time bounds use the November 24 degree-component border lower bound for the Hamiltonian-cycle polynomial, and Goel's integer PIT theorem in the number-field case. The reductions and lifting arguments below have written proofs. [OpenAI, *Circuit lower bounds for Hamiltonian cycle and the permanent*, Theorem 1.1](https://github.com/openai/math/blob/main/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026/paper.pdf) · [Goel, *Deterministic Exact Matching in Subexponential Time*, Theorem A and Remark 1](https://arxiv.org/html/2612.04427v1)

## A separable reconstruction for finite-field PIT

Use the Hamiltonian-cycle polynomial \(h=H_\mu\) of order \(\mu\), with one variable for each of the \(\mu^2\) directed edges of a square array. It is multilinear of total degree \(\mu\). The November 24 preprint gives, in each fixed characteristic, a lower bound \(\exp(c(\log\mu)^2/(\log\log\mu)^2)\) on exact circuit size over the algebraic closure, because an exact circuit is an admissible degree-component approximant. Compute each numerical value of \(h\) in \(2^{O(\mu)}\) field operations by fixing vertex 1 as the start, summing weights of paths on vertex subsets with specified last vertex, and finally adding the closing edge.

Let \(f(y_1,\ldots,y_n)\) be the polynomial under test, padding with dummy variables so \(n=s\), and let \(d\le(p-1)n\) bound its total degree. Choose
\[
\mu=\left\lceil 2^{A\sqrt{\log(s+2)}\,\log\log(s+4)}\right\rceil
\]
with a sufficiently large constant \(A\). For all sufficiently large \(s\) depending only on \(p\), its \(\mu^2\) variables fit below \(n\). The lower bound for \(h\) then exceeds \(s^C\) for any prescribed constant \(C\) by taking \(A\) larger.

Choose \(n\) subsets \(S_i\) of a seed of length \(O(\mu^4)\), each of size \(\mu^2\), with pairwise intersection at most \(\log_2 n\). One construction takes graphs of \(n\) different low-degree univariate polynomials over an auxiliary field of size a power of two in \([\mu^2,2\mu^2)\), and restricts their first coordinates to \(\mu^2\) points. Use polynomial degree less than \(\lceil\log_q n\rceil\) for the auxiliary field size \(q\). Distinct graphs intersect in at most that many points. This design is constructible in time polynomial in \(s\).

Over a finite extension of \(K\) large enough to contain a set \(E\) of \(d\mu+1\) distinct elements, enumerate the points
\[
\bigl(h(z|_{S_1}),\ldots,h(z|_{S_n})\bigr),\qquad z\in E^{O(\mu^4)}.
\]
Such an extension is constructive. If the input field is too small, the required extension size can be chosen at most \(|K|(d\mu+1)\), which is polynomial in \(s\) for fixed \(p\). Enumerating candidate monic irreducibles and testing them by the standard Frobenius criterion then takes polynomial bit time. If \(K\) is already large enough, use its given representation directly and enumerate only the required number of grid elements.

Suppose a nonzero \(f\) vanishes at every enumerated point. The composed polynomial has total degree at most \(d\mu\), so the grid bound makes it a formal identity. Introduce the substitutions \(y_i\mapsto h(z|_{S_i})\) one at a time, and take the first substitution at which the polynomial becomes zero. Fix all seed variables outside that substitution's \(S_i\), and all still-free output coordinates except \(y_i\), so that the preceding nonzero polynomial remains nonzero. Such a specialization exists over the algebraic closure by applying the polynomial nonvanishing bound to a nonzero coefficient in the remaining variables.

Call the specialized polynomial \(G(x,y)\), with \(x\) the \(\mu^2\) remaining seed coordinates and \(y=y_i\). It satisfies
\[
G\ne0,\qquad G(x,h(x))=0,\qquad \deg_yG<p.
\]
Each earlier specialized copy of \(h\) is multilinear in at most \(\log_2 n\) variables, so it has a nonuniform sparse circuit of size polynomial in \(s\). Substitution into the original circuit gives a size-\(\operatorname{poly}(s)\) circuit for \(G\). The constants and their values here are for the complexity contradiction, not data the algorithm must find.

Let \(j\) be the multiplicity of \(y-h(x)\) in \(G\) over the rational-function field in \(x\). Then \(1\le j<p\). The Hasse derivative \(F=D_y^{(j-1)}G\) vanishes at \(h\), and its ordinary \(y\)-derivative at \(h\) is nonzero: writing \(G=(y-h)^jQ\) gives \(F_y(x,h(x))=j\,Q(x,h(x))\). The Hasse derivative is computed by extracting the \(u^{j-1}\) coefficient of \(G(x,y+u)\), using truncated arithmetic at each gate. Its circuit size is polynomial in \(s\). In the multilinear case \(j=1\), so \(G\) itself has a simple root.

Choose a point \(a\) in the algebraic closure with \(c=F_y(a,h(a))\ne0\). In \(F(a+t x,y)\), start with the scalar \(h(a)\) and recover the polynomial \(h(a+t x)\) one coefficient of \(t\) at a time. If \(b_{<k}\) is its correct truncation below order \(k\), then the next coefficient is
\[
-c^{-1}[t^k]F(a+t x,b_{<k}).
\]
Indeed replacing \(b_{<k}\) by \(b_{<k}+t^k v\) changes degree \(k\) by \(c v\), with all higher powers of the correction contributing only above degree \(k\). Truncated arithmetic at each circuit gate through order \(\mu\) costs polynomially many arithmetic gates, even if intermediate degrees of untruncated gates are large. After \(\mu\) iterations, set \(t=1\) and translate \(x\mapsto x-a\). This gives a size-\(\operatorname{poly}(s)\) circuit for \(h\), contradicting the chosen lower bound. No extraction of an inseparable root is required because the surviving variable has degree less than \(p\).

There are \((d\mu+1)^{O(\mu^4)}\) grid points and each image costs \(2^{O(\mu)}\operatorname{poly}(s)\) bit operations to compute and test. This gives the stated time. For the bounded set of smaller \(s\), direct grid enumeration can be absorbed into the \(p\)-dependent constant. [Goel, §2, for the design and hybrid over the rationals](https://arxiv.org/html/2612.04427v1#S2) · [Kabanets–Impagliazzo, Corollary 7.4 and Remark 7.5](https://www2.cs.sfu.ca/~kabanets/papers/poly_derand.pdf) · [Andrews, *Algebraic Hardness versus Randomness in Low Characteristic*](https://eccc.weizmann.ac.il/report/2020/081/)


## One group-ring Pfaffian for both delta-matroids

An alternating matrix has \(A^\mathsf T=-A\) and zero diagonal, including in characteristic two. Its principal submatrix on an even set \(I\) is nonsingular precisely when \(\operatorname{Pf}(A[I])\ne0\), since the determinant is the square of the Pfaffian. The Pfaffian of the empty matrix is one, and an odd principal set is never feasible.

Use a contraction representation of the first delta-matroid by an alternating matrix \(A\) on \(V\sqcup T_A\), with \(X\subseteq V\) feasible when \(A[X\cup T_A]\) is nonsingular. The second uses \(B\) on an independent copy of \(V\sqcup T_B\). A twist by \(U\subseteq V\) has a simple contraction representation. For \(i\in U\), replace the visible index \(i\) by a visible leaf, make its old index compulsory, and connect the two by an alternating edge of weight one. If the visible leaf is selected, its one edge is forced and consumes the old index. If the leaf is omitted, the old index must participate in the original matrix. All old untwisted indices are unchanged. For visible selection \(X\), the resulting Pfaffian is therefore \(\pm\operatorname{Pf}(A_{\mathrm{old}}[X\triangle U])\). This works independently for the two twists.

Let \(w_i\in\Gamma\) be the label of element \(i\), and let \([\eta]\) denote the basis element of the commutative group ring corresponding to \(\eta\in\Gamma\). On the disjoint union of the two matrix index sets, build an alternating block matrix \(C\) with diagonal blocks \(A,B\) and the sole cross edges
\[
i_A i_B\text{ of weight }x_i[w_i]\qquad(i\in V).
\]
Every matching in the Pfaffian expansion uses exactly one cross edge at each index outside a subset \(X\). The indices of \(X\), and all compulsory indices, are matched within their respective blocks. For fixed \(X\), permute the forced cross-edge endpoints into consecutive pairs and group the remaining indices by block. The permutation depends only on \(X\), so its sign is the same for every internal matching at that \(X\). Thus
\[
\operatorname{Pf}C
=\sum_{X\subseteq V}
 \epsilon_X\operatorname{Pf}(A[X\cup T_A])\operatorname{Pf}(B[X\cup T_B])
 \left(\prod_{i\notin X}x_i\right)\left[\sum_{i\notin X} w_i\right].
\]
Terms with an odd remaining index set are zero. If the full order of \(C\) is odd, the two contractions require opposite parities of \(|X|\), and no common feasible set exists. Each \(X\) has its own squarefree monomial. Its coefficient in the indicated group coordinate is nonzero precisely when both principal submatrices are nonsingular.

Writing \(w(V)=\sum_{i\in V}w_i\), extract group coordinate \(w(V)-\gamma\) for prescribed target \(\gamma\). For a list of acceptable labels, sum the corresponding complement coordinates; distinct labels still have disjoint sets of monomials. Thus the resulting output is formally nonzero exactly when the desired set exists. This argument uses a free group basis with multiplication \([\eta][\zeta]=[\eta+\zeta]\). It applies in modular characteristic even when the group ring has zero divisors.

Mahajan, Subramanya and Vinay's division-free Pfaffian circuit has polynomial size. The universal integer Pfaffian identity lets the circuit evaluate over the commutative group ring. Implement each addition by \(|\Gamma|\) scalar additions, and each product by coordinate convolution with \(O(|\Gamma|^2)\) scalar operations. The scalar output is semantically multilinear regardless of intermediate degrees. Over a finite field, use the hitting set just proved. [Goel, Proposition 3.1, for division-free group-ring Pfaffians](https://arxiv.org/html/2612.04427v1#S3) · [Koana–Wahlström, *Faster Algorithms on Linear Delta-Matroids*, §§2–3](https://drops.dagstuhl.de/storage/00lipics/lipics-vol327-stacs2025/html/LIPIcs.STACS.2025.62/LIPIcs.STACS.2025.62.html)

Over an explicitly presented number field, first express it as \(\mathbf Q[t]/(f(t))\) with \(f\) monic irreducible. If \(D\) clears the denominators of \(f\), \(\eta=Dt\) satisfies a monic integer polynomial of the same degree. Rewrite the matrix entries in the basis of powers of \(\eta\) and clear their denominators by multiplying each representation matrix by a nonzero integer. This leaves every principal nonsingularity test unchanged. The transformed entries belong to \(\mathbf Z[\eta]\). Its multiplication table in the power basis is integral and has polynomial-size entries by reduction through the monic relation. Coordinate expansion of the Pfaffian circuit over \(\mathbf Z[\eta][\Gamma]\) gives integer circuits of polynomial encoding length. For output coefficient size, each Pfaffian term is a product of at most half the matrix order many original entries or cross-edge labels. Coordinate multiplication increases logarithmic magnitude by at most the sum of the factor logarithmic magnitudes plus the logarithm of a polynomial number of multiplication-table terms and their coefficient bound. Summing at most \(m^{m/2}\) terms for an order-\(m\) matrix adds at most \(O(m\log m)\) bits. Each output coefficient therefore has polynomial bit-length. Apply Goel's integer test to each basis coordinate, regarding the degree and bit bounds as part of the polynomial-size parameter. This also covers \(K=\mathbf Q\).

The two coefficient fields need not be the same. Let \(k\) be \(\mathbf F_p\) or \(\mathbf Q\), and let the representations be over separately presented extensions \(K_1/k\) and \(K_2/k\). Work in \((K_1\otimes_k K_2)[\Gamma]\), putting the first matrix in the first factor and the second in the second. The indexed coefficient is the pure tensor of the two scalar Pfaffians, up to sign. A pure tensor over \(k\) is nonzero exactly when both factors are nonzero, as is immediate by writing it in the tensor-product basis. In finite characteristic, the multiplication table in that basis has polynomial size, and its output coordinates are semantically multilinear circuits over \(\mathbf F_p\). Apply the same hitting set to those coordinates. Over \(\mathbf Q\), apply the integral power-basis conversion separately and tensor the resulting free \(\mathbf Z\)-modules. Products and coefficient bounds remain polynomial in the enlarged, explicitly paid basis size. This algorithm requires no construction of a common field and no decomposition of the tensor product into fields.

To recover a witness, try the preferred bit for each \(i\) in the specified lexicographic order and retain it whenever the corresponding restricted test is positive. To force \(i\in X\), delete the cross edge \(i_Ai_B\). To force \(i\notin X\), remove all other edges incident to its endpoints so that the cross edge must be used. Each step preserves precisely the intended monomials in the expansion. A positive test before the step ensures one of the two choices succeeds. This uses at most \(n+1\) tests and returns the lexicographically first admissible common set.

## Consequences and scope

A linear matroid represented, after choosing a reference basis, by \([I\mid D]\) has a delta-matroid twist representation. Put \(D\) and \(-D^\mathsf T\) into the off-diagonal blocks of an alternating matrix on the basis and nonbasis indices. Twist by the reference basis. A principal set is nonsingular only when it has equally many indices from the two sides, and then precisely when the corresponding square minor of \(D\) is nonsingular. This minor is exactly the basis exchange minor. Hence two linear matroids give the common-base consequence. For matroid parity, use as the second delta-matroid the direct sum of the two-by-two alternating blocks on the prescribed pairs, each with unit off-diagonal entry. Its feasible sets are precisely unions of whole pairs. Assign each pair label to one of its endpoints.

Prescribed cardinality \(k\) is the special case of all labels one in \(\mathbf Z/(n+1)\). Signed integer weights in \([-W,W]\) can use the cyclic group of order \(2nW+1\) for any target in the attainable range. A fixed number of such simultaneous bounded constraints uses the product group, with its order counted in \(L\). In particular, when the group order and field input length are polynomial in \(n\), the overall time is \(2^{n^{o(1)}}\). [Hörsch et al., *Problems on Group-labeled Matroid Bases*](https://arxiv.org/abs/2402.16259) · [Camerini, Galbiati and Maffioli, *Randomized Algorithms over Finite Fields for the Exact Parity Base Problem*](https://www.sciencedirect.com/science/article/pii/S0885064X99905228)

The finite-field PIT theorem concerns a promise on the output individual degrees. The algorithm does not test that promise. This is the property that makes the first vanishing hybrid separable and permits the same hitting set to work in every extension of the fixed characteristic. The quantitative result is distinct from integer PIT with a coefficient-height bound, and from the finite-field coefficient tests that assume a particular structural representation of the circuit or coefficient array. [*Coefficient-space computation and arithmetic tensor complexity*, arXiv:2612.00999, §§12–17](https://arxiv.org/abs/2612.00999)

