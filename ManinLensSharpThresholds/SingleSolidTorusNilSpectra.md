# One solid torus gives undecidable extension to a Nil circle bundle

Fix a closed principal circle bundle \(Y_e\to T^2\) of nonzero Euler number \(e\) and let \(z\) be a fixed generator of its fibre subgroup. For a solid torus \(P\) marked inside a closed oriented three-manifold \(M\), let \(D_e(M,P)\) be the positive integers \(t\) for which the map \(P\to Y_e\) factoring through its core with class \(z^{et}\) extends to \(M\).

**Theorem.** The spectra \(D_e(M,P)\) containing every nonsquarefree positive integer are exactly
\[
\{t\ge1:t\text{ is nonsquarefree}\}\ \cup\ E ,
\]
with \(E\) a computably enumerable subset of the positive squarefree integers closed under taking squarefree multiples. Every such spectrum occurs on a closed orientable hyperbolic three-manifold \(M\), with one solid torus marking \(P\) whose complement interior is one-cusped hyperbolic. The pair can be chosen effectively from an enumeration index for \(E\). In particular, one fixed such pair has c.e.-complete extension even among the prime parameters. The same problem for arbitrary codimension-zero markings on closed surfaces is decidable. Thus the smooth source dimension cutoff for \(Y_e\) is three.

The boundary map on the single torus \(\partial P\) is constant on the meridian and has class \(z^{et}\) on the longitude. Extension of this boundary map across the cusp exterior is equivalent to extension across \(M\) of the solid torus map. All hardness conclusions concern this actual target and these specified maps.

## Upper restriction on possible spectra

In integral coordinates the group of \(Y_e\) has multiplication
\[
(u,v,w)(u',v',w')=(u+u',v+v',w+w'+euv'),\qquad z=(0,0,1).
\]
The universal cover is contractible. For \(m\ge1\), the assignment \((u,v,w)\mapsto(mu,v,mw)\) is a group endomorphism and sends \(z\) to \(z^m\). It is realized by a self-map of \(Y_e\), by asphericity. Postcomposition and homotopy extension on the marked torus therefore show closure of the positive spectrum under multiples. Effective relative simplicial approximation gives computable enumerability. This proves the upper restriction whenever all nonsquarefree positive integers belong to the spectrum. [Scott, Nil geometry and the circle-bundle lattices](https://www.maths.gla.ac.uk/~mpowell/Scott%20-%20Geometries_of_three-manifolds.pdf)

## Encoding arithmetic in determinants with one prescribed value

Fix \(E\) as in the theorem. Let \(A\) be its union with the nonsquarefree positive integers. This is an upward closed computably enumerable set of positive integers. Choose a Diophantine representation of the signed predicate \(|n|\in A\) over unrestricted integers and compile it into a finite system of addition, multiplication and constant gates with input \(T\). An enumeration index can be used as a fixed extra input to a universal Diophantine representation. Four-square substitutions handle nonnegative quantified variables. [Matiyasevich, Diophantine representation of enumerable predicates](https://www.mathnet.ru/php/archive.phtml?jrnid=im&option_lang=eng&paperid=1910&wshow=paper)

There are two anchor columns \(a,b\in\mathbb Z^2\), and a pair of columns \(L_i,R_i\in\mathbb Z^2\) for each gate coordinate. Use \([C,C']=\det(C,C')\) in this section. Require the homogeneous determinant rows
\[
[a,L_i]=0,\qquad [b,R_i]=0,\qquad [L_i,b]=[a,R_i].
\]
Encode the gate rows using \([L_i,R_j]\) for a product, \([L_i,b]\) for a variable and \([a,b]\) for the unit. For example multiplication \(x_ix_j=x_k\) gives \([L_i,R_j]-[L_k,b]=0\); a constant gate \(x_i=c\) gives \([L_i,b]-c[a,b]=0\). Encode addition and the final zero in the same way by sums or a single evaluation. Add a fresh paired coordinate \(Z\) and impose the extra row
\[
[L_T,R_T]=[a,R_Z].
\]
There is just one prescribed, possibly nonzero determinant:
\[
[L_T,b]=t .
\]

If \(t>0\) is squarefree, the clone identity gives \([a,R_T]=t\), so \(a\ne0\). Since \(L_T\) is proportional to \(a\) and \([L_T,b]\ne0\), the anchors are independent. Write \(a=\alpha a_0\), \(b=\beta b_0\) for primitive vectors and positive contents, and \(\Delta=[a_0,b_0]\ne0\). All left columns are \(l_i a_0\) and all right columns are \(r_i b_0\), with integral \(l_i,r_i\). At the input,
\[
t=\Delta\,l_T\beta=\Delta\,\alpha r_T,\qquad
\Delta\,l_T r_T=\Delta\,\alpha r_Z.
\]
If a prime divided both \(\alpha,\beta\), the two factorizations of the squarefree \(t\) would force that prime to divide none of \(\Delta,l_T,r_T\). The third equation contradicts this. Thus \(\gcd(\alpha,\beta)=1\).

Every clone identity now gives \(\alpha\mid l_i\), \(\beta\mid r_i\) and \(l_i/\alpha=r_i/\beta=x_i\in\mathbb Z\). For these normalized coordinates, all the readings for quadratic, linear and constant terms are multiplied by the common nonzero factor \([a,b]=\Delta\alpha\beta\). The rows give a genuine integral witness at \(x_T=t/[a,b]\). Since \(|x_T|\) is a positive squarefree divisor of \(t\) and \(|x_T|\in A\), upward closure gives \(t\in A\), hence \(t\in E\).

Conversely, for any positive \(t\in A\), choose the standard unit basis vectors for the anchors and set \(L_i=x_i a\), \(R_i=x_i b\) from a witness at \(t\). Set \(x_Z=t^2\). All the rows and the prescribed determinant hold. If \(t\) is nonsquarefree it lies in \(A\) by construction, so no converse restriction at those parameters is needed. The determinant system therefore gives exactly \(A\) among positive \(t\).

## Realizing the determinant rows in one hyperbolic marked pair

Let \(W\) be the free abelian lattice of cohomology coordinates on the column labels. Every row above is an integral alternating form \(\beta_i\) on \(W\): on a pair of coordinate vectors \(u,v\) its basic summands are \(u_jv_k-u_kv_j\). Adjoin row directions \(s_i\) to form \(V=W\oplus\bigoplus_i\mathbb Zs_i\), and define the alternating trilinear form
\[
\Phi=\sum_i\beta_i\wedge s_i^*
\]
on \(V\), extending \(\beta_i\) by zero on the row directions. Sullivan realizes \((V,\Phi)\) by the first integral cohomology and oriented triple cup form of a closed oriented three-manifold \(N\), with \(H_1(N;\mathbb Z)\) free. His construction gives a Heegaard gluing from fixed three-coordinate blocks and is effective in the coefficients. [Sullivan, *On the intersection ring of compact three manifolds*](https://www.math.stonybrook.edu/~dennis/publications/PDF/DS-pub-0019.pdf)

We give the needed hyperbolic replacement argument. In \(N\), choose an excellent knot in the homotopy class of the unknot using Myers's theorem. Its compact exterior \(L\) has finite-volume hyperbolic interior. Let \(\mu\) be the meridian and \(\lambda\) the preferred nullhomologous longitude in \(L\). The longitude exists since the knot is nullhomologous in \(N\), and it is represented by the boundary of a Seifert surface in \(L\). Fill \(L\) along \(\mu+n\lambda\), using \(n\) such that the resulting closed manifold \(M\) is hyperbolic, guaranteed by hyperbolic Dehn filling. The two fillings give the same quotient of \(H_1(L)\), since \(\lambda\) is nullhomologous. There is a degree-one map \(f:M\to N\) restricting to the identity on \(L\). On the collar of the new filling torus, identify the peripheral tori and radially contract the disk factor of the old solid torus down to its core. Continue along a nullhomotopy of that core in \(N\), and take the map constant on the rest of the new filling. A point of the old solid torus off its core and off the two-dimensional nullhomotopy image has one preimage of positive local degree. The induced map on \(H_1\) is the shared quotient map just described, hence an isomorphism. The triple cup form is preserved by naturality and degree one. So \(H^1(M;\mathbb Z)\) is identified with \(V\) with triple cup form \(\Phi\), and \(H_1(M;\mathbb Z)\) is free. [Myers, Theorem 1.1](https://openresearch.okstate.edu/bitstreams/b948a900-c087-4041-a3c5-8ccea8ee57fe/download) · [Thurston, hyperbolic Dehn surgery](https://library.slmath.org/books/gt3m/)

In \(M\) choose based loops \(g_j\) whose homology classes are the basis dual to the column and row coordinates. The free homotopy class of the one commutator \([g_{L_T},g_b]\) has an excellent embedded knot representative by Myers's theorem on the closed source. Let \(P\) be its product tubular neighborhood. Its complement interior is one-cusped hyperbolic and \(P\) is fixed independently of \(t\). Prescribe on \(P\) the map factoring through its core with the class \(z^{et}\).

If there is an extension on \(M\), project to the base torus to get integral characters \(u,v\in H^1(M;\mathbb Z)\). The pullback of the bundle Euler class is \(e\,uv\) and vanishes because the pulled-back bundle has a section. By orientability and Poincaré duality \(H^2(M;\mathbb Z)\cong H_1(M;\mathbb Z)\) is free, so \(uv=0\). For each row direction, \(\langle uv s_i,[M]\rangle=\beta_i(u|_W,v|_W)\); hence every determinant row vanishes. The target commutator law is
\[
[(u_1,v_1,w_1),(u_2,v_2,w_2)]=z^{e(u_1v_2-u_2v_1)} .
\]
The prescribed class of the marked knot therefore gives \(\det(c_{L_T},c_b)=t\). Conjugation from choosing a basepoint path does not affect the central class.

Conversely, choose columns satisfying the rows and the single marked value. Extend the two coordinate vectors to \(V\) by zero in the row directions. Then \(\Phi(u,v,-)\) vanishes on \(W\) by definition and on the row directions by the equations. By duality and the freeness of \(H^2(M;\mathbb Z)\), this gives \(uv=0\). The map to \(T^2\) representing \(u,v\) lifts to \(Y_e\) because its pulled-back principal circle bundle has zero Euler class. Its restriction to the core is in the specified central homotopy class by the commutator law. As \(P\) retracts to its core, the restriction is homotopic to the prescribed map on \(P\). The inclusion \(P\subset M\) is a cofibration, so homotopy extension gives exact agreement. This proves the spectrum statement and, by gluing, its single-boundary-torus version.

For effectivity, in the hyperbolic replacement enumerate polygonal knots in the fixed triangulation of \(N\), van Kampen proofs of nullhomotopy, and test hyperbolicity of their torus exteriors. The guaranteed knot makes the search terminate. Compute \(\lambda\) in integral homology and enumerate fillings until hyperbolicity holds. For the marked knot use the same search with proofs that its free class equals the designated commutator. The polygonal knot exterior and filling tests are the usual decidable three-manifold recognition problems. The maps of the solid torus and its boundary are computed from a fixed piecewise-linear fibre loop by concatenation and subdivision. Choosing \(E\) to be the squarefree numbers with a prime factor whose index lies in a fixed c.e.-complete set proves hardness even at prime parameters. [Aschenbrenner, Friedl and Wilton, three-manifold decision algorithms](https://arxiv.org/abs/1405.6274)

## Decision on marked surfaces

After cutting a closed marked surface along the boundary of its codimension-zero marking, process each exterior component separately using the loops specified on its boundary. Components with no boundary admit the constant map. For a connected exterior with boundary, the surface has a relative presentation with paths from one boundary point to the other boundary circles, handle or crosscap generators, and one relation. That relation is the product of the handle commutators or crosscap squares, followed by the conjugates of the boundary loops in their polygon orientations. The boundary loop at the basepoint uses the trivial connecting path. Choose fixed reference target paths to the basepoints of the other boundary circles. The unknown connector images then contribute arbitrary conjugating group elements, while the remaining boundary words become specified constants. With these transports, extension to the one relative two-cell is precisely a single equation in \(G_e\). A solution gives a map on the relative one-skeleton and fills the polygon. Conversely an extension provides those elements. The construction keeps the boundary maps exactly fixed. Levine's one-equation algorithm applies to \(G_e\), a finitely generated class-two nilpotent group with cyclic commutator subgroup. Below dimension two, paths in the connected target suffice. [Levine, *Equations in virtually class 2 nilpotent groups*](https://arxiv.org/abs/2009.10651)

Earlier project constructions on hyperbolic sources prescribe a genus-two handlebody with two commutator probes, one fixing a determinant to one. The present single probe retains only the input determinant. The extra square row and squarefree divisibility recover integral wire coordinates with no fixed anchor probe. The manifold and arithmetic arguments are written proofs.
