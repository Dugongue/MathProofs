# Two algorithms for the centroid-ring determinant over F3

Let \(F=\mathbb F_3\). Rings are finite-dimensional commutative unital local \(F\)-algebras specified by their ordered multiplication tables. An isomorphism is always \(F\)-linear and unital. Its sign is its determinant in those ordered bases, viewed as \(+1\) or \(-1\). The odd test asks whether an odd self-isomorphism exists. The relative test asks for the sign of a transporter when the two rings are isomorphic and all self-isomorphisms are even. The algorithms below also decide the existence of either prescribed sign without that promise in their respective domains.

## 1. Field-valued ratios of slices

**Theorem.** Suppose that the rings have residue \(F\) and maximal ideal \(J\) with \(J^3=0\). Put \(V=J/J^2\), \(W=J^2\), and \(U=\mu^*(W^*)\subseteq\operatorname{Sym}^2(V^*)\) for the space of symmetric bilinear forms dual to the multiplication bimap. Select any nonzero \(B_0\in U\). Suppose \(B_0\) is nonsingular and the unital algebra
\[
K=F[B_0^{-1}U]\subseteq\operatorname{End}_F(V)
\]
is a field. These conditions are recognizable in deterministic polynomial time and independent of the choice of nonzero \(B_0\). On this class, exactly the attainable transporter signs are computable in deterministic polynomial time. The same conclusion holds if the bimap has zero common radical and splits into centroid factors of this type and at most one fixed symmetric-square component described below. The dimensions of \(V,W\), the field degree, and the codimension of the scalar slice subspace in its field may all grow.

Here \(B_0^{-1}U\) uses the forms as linear maps \(V\to V^*\). The hypothesis requires \(U\ne 0\). In the excluded square-zero case, ordinary isomorphism depends only on dimension, and both signs are realized whenever the tangent space is nonzero.

### Recovering the coefficient data from raw slices

The radical and its powers can be obtained by linear algebra. For example \(J\) is the kernel of \(x\mapsto x^{3^a}\) once \(3^a\) reaches the algebra dimension, because the map is \(F\)-linear, kills nilpotents, and is invertible on the residue field. Form \(L=B_0^{-1}U\ni 1\), compute the associative algebra it generates by iterated multiplication and linear span, and test whether it is a field. For the field test first require commutativity and no nilpotents, using the same power map. In a reduced finite commutative algebra the kernel of \(x\mapsto x^3-x\) has dimension equal to the number of field factors. Thus being a field is also a linear test once the reduced algebra is found.

Every \(B_1\ne0\) in \(U\) equals \(B_0 t\) with \(t\in L\setminus\{0\}\), so is nonsingular. The new ratios are \(t^{-1}L\). Since this contains \(t^{-1}\), the algebra it generates contains \(t\) as well, and hence all of \(L\). The reverse containment follows from the field property. Thus \(K\) is intrinsic up to the conjugacy induced by a bimap isomorphism.

Every \(t\in L\) is self-adjoint for \(B_0\) by symmetry of \(B_0t\). The elements of \(K\) commute, so every element of \(K\) is self-adjoint for \(B_0\). Now \(V\) is a \(K\)-space. The nondegenerate trace pairing defines a unique \(\beta(x,y)\in K\) by
\[
B_0(kx,y)=\operatorname{Tr}_{K/F}\bigl(k\beta(x,y)\bigr)
\qquad(k\in K).
\]
This definition and self-adjointness make \(\beta\) \(K\)-bilinear and symmetric. It is nonsingular since its radical is in the radical of \(B_0\). Its Gram matrix \(G\) in any \(K\)-basis is computed by solving the trace equations. In these terms
\[
U=\{\operatorname{Tr}_{K/F}(t\beta):t\in L\}.
\]

### All transporters and their signs

An ordinary algebra isomorphism induces a bimap transporter on \(V,W\). Conversely any such transporter lifts after arbitrary linear sections \(V\to J\) and \(V'\to J'\) are chosen. The lifts have the same determinant, since their only possible discrepancy is a shear from \(V\) into \(W\). The determinant on \(F1\) is one in the unit coordinates.

Compare the two field degrees \(f\), the \(K\)-dimension \(m\) of \(V\), and the \(F\)-dimension of \(W\), rejecting a mismatch. Identify both coefficient fields with the same model of \(K\) by deterministic finite-field isomorphism, and consider all \(\tau=\operatorname{Frob}_3^j\) for \(0\le j<f\). [Lenstra's finite-field isomorphism algorithms](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1991b/art.pdf)

The intrinsic field forces the input map to have the semilinear form \(h=P\tau\). There is an output map compatible with \(h\) exactly when
\[
P^T G'P=a\,\tau(G),\qquad a L'=\tau(L)
\tag{1}
\]
for some \(a\in K^\times\). Indeed, the pullback of the distinguished target slice has to be a nonzero member of \(U\). Applying the trace-pairing definition to that equality gives the Gram condition in (1). Pullback of a target slice with coefficient \(t'\) then has coefficient \(\tau^{-1}(at')\), which proves the slice-space condition. The same argument proves sufficiency because \(\mu\) and \(\mu'\) are surjective. In particular the covariant map on the slice coefficients is \(t\mapsto a^{-1}\tau(t)\). Its determinant in bases dual to the chosen output coordinates is the determinant of the output transporter over \(F\), since inverse and determinant agree on \(F^\times\).

For a fixed \(j\), candidate multipliers satisfy the linear equations \(a L'\subseteq\tau(L)\) over \(F\). If their solution space has no nonzero element, reject this \(j\). Otherwise pick a nonzero solution \(a_0\). By equality of slice dimensions the nonzero solutions are precisely \(a_0 E^\times\), where
\[
E=\{e\in K:eL'\subseteq L'\}.
\]
This is a field. It contains \(1\), is closed under addition and multiplication, and each nonzero element acts invertibly on \(L'\), so its inverse belongs to \(E\) too. Compute \(E\) by linear equations. It suffices to try \(a_0\) times a representative of each coset of \((E^\times)^4\), of which there are at most four. These representatives are constructible deterministically at characteristic three. If \(2^s\) is the two-part of \(|E^\times|\), start with \(-1\) and extract \(s-1\) successive square roots to get an element of order \(2^s\). At each step a root exists by cyclicity. To find a root of a known split quadratic, reduce the maps \(x\mapsto\operatorname{Tr}_{E/F}(b_i x)\) modulo the quadratic for the elements \(b_i\) in a basis of \(E\). Some map takes distinct values on the two nonzero opposite roots by the nondegenerate trace pairing. A gcd with its three possible values then finds a linear factor. The first \(|E^\times/(E^\times)^4|\) powers of the resulting element give the representatives.

Put \(q=|K|\), \(d=\det_K G\), and \(d'=\det_K G'\). From the finite-field classification of nonsingular symmetric forms, the Gram condition in (1) is soluble precisely if
\[
z=a^m\tau(d)/d'
\]
is a square in \(K^\times\). The classification follows by diagonalizing and rescaling diagonal entries to \(1\) or a fixed nonsquare. Two nonsquare entries can be replaced by two square entries because every element of \(K\) is a sum of two squares, as follows from the intersection of two translates of the set of squares including zero. When soluble, \((\det_K P)^2=z\). If \(f\) is odd, a reflection in any nonsingular target line switches the ground-field determinant of \(P\), because \(\operatorname{Norm}_{K/F}(-1)=-1\). This realizes both determinant signs. If \(f\) is even, the two square roots have equal norm, namely \(z^{(q-1)/4}\). The determinant of \(h=P\tau\) in expanded \(K\)-bases over \(F\) is then
\[
z^{(q-1)/4}(-1)^{j(f-1)m}.
\]
Here the determinant of the field Frobenius on one copy of \(K\) is \((-1)^{f-1}\), by the normal basis theorem. Multiply by the computed determinant of \(t\mapsto a^{-1}\tau(t)\) and by the quotient of the determinants of the two adapted frames in their raw coordinates. This is the sign in the original multiplication-table bases.

Changing \(a\) by \(e^4\), \(e\in E^\times\), preserves the Gram existence test. When \(f\) is even, any corresponding determinant root can be multiplied by \(e^{2m}\), which has norm \(1\). The output determinant changes by the fourth power of the determinant of multiplication by \(e^{-1}\) on \(L'\), which also equals \(1\). When \(f\) is odd, both signs were already realized. This proves that the at most four multipliers for each \(j\) give every sign that occurs.

### Centroid components and an even-dimensional sign-rigid family

For a symmetric bimap that spans its output and has zero common radical, its centroid is obtained from the linear constraints
\[
\mu(px,y)=\mu(x,py)=q\mu(x,y).
\]
The two projected algebras are commutative, since \(\mu(pp'x,y)=\mu(p'px,y)\) and the bimap has zero common radical, and then the same commutation holds on the spanned output. The primitive idempotents decompose the bimap into canonical unordered factors with cross terms zero. To compute the decomposition, find the reduced quotient by the nilpotence power test above. On that quotient, the Frobenius-fixed subalgebra is a product of copies of \(F\); simultaneous eigenspaces of multiplication by its basis elements identify the product factors. Lift each idempotent uniquely by a sufficiently large Frobenius power of any representative.

The centroid of a field-ratio block is the scalar stabilizer \(E\) of its \(L\). Indeed, the balance condition requires \(p\) self-adjoint for \(B_0\), and the output condition means \(B_0p\in U\). Thus \(p\) is scalar in \(L\) and must preserve \(L\). Conversely every such scalar determines the necessary output map. The fixed extra component allowed in the theorem is the full symmetric-square map \(F^2\times F^2\to\operatorname{Sym}^2(F^2)\). It has scalar centroid, combined dimension five, and all self-transporters even by \(\det(\operatorname{Sym}^2 h)=(\det h)^3\). It is recognizable by the two dimensions and bijectivity of the linearized multiplication map. It cannot also be a field-ratio block, since such a block on a two-dimensional input has \(\dim_F U\le [K:F]\le2\).

Use the polynomial algorithm on all pairs of components to find their ordinary isomorphism classes and attainable signs, using separate fixed frames for the extra component. Match ordinary classes. For any matching, a choice of determinant from each component's sign set is realizable independently. If some source factor has an odd self-map then both total signs occur on every ordinary-isomorphic pair. Otherwise all individual signs are fixed. For any isomorphic repeated factors of odd combined dimension, their transposition using one matching map and its inverse changes the total sign. If no such repeated odd factors exist, every admissible matching has the same total sign: differences of matching are permutations of even-dimensional isomorphism classes, and exchanging two matched even factors contributes one together with mutual inverse signs. Thus either both total signs occur or evaluating an arbitrary matching yields the unique sign. The fixed unit and choice of raw frames supply the final overall determinant.

On a single field-ratio block of even total algebra dimension the odd test always has a positive answer. When \(f\) is odd, use the reflection above. When \(f\) is even, \(\dim_F L\) is odd; take \(a=-1\), \(\tau=1\). It preserves the eligible slice subspace and is a square in \(K\). Since \(q\equiv1\pmod8\), the input norm contribution is \(+1\), while the output determinant is \(-1\).

Here is a sign-rigid family of even-dimensional algebras after adjoining the fixed extra component. Let \(t\ge1\), \(u=5^t\), \(K=\mathbb F_{3^{2u}}\), and \(\eta\in\mathbb F_9\) satisfy \(\eta\ne0\) and \(\eta^3=-\eta\). In \(\mathbb F_{3^u}\) take \(L_0=\ker\Phi_{5^t}(\operatorname{Frob}_3)\), of dimension \(4\cdot 5^{t-1}\) by the normal basis theorem. Define \(L=L_0\oplus\eta L_0\) inside \(K\). Its ratios generate \(K\): the ratios of elements of \(L_0\) generate \(\mathbb F_{3^u}\), since otherwise \(L_0\) would lie in a scalar multiple of a proper subfield of dimension at most \(5^{t-1}\), and \(\eta\) is itself a ratio in \(L\). Take \(V=K^m\) with \(m\) a positive multiple of four and Gram identity, and take the corresponding slice bimap. On this block the field Frobenius preserves \(L\) and acts evenly there, since its two actions on \(L_0\) and \(\eta L_0\) differ by multiplication by \(-1\) on an even-dimensional space. All scalar multipliers preserving \(L\) act evenly there as well: the scalar field \(E\) has degree dividing \(2u\), while \(\dim_F L\) is divisible by four, so \(\dim_E L\) is even. The two ambient input determinant contributions vanish as sign obstructions because \(m\) is a multiple of four. Therefore all automorphisms of this block are even. Its combined graded dimension is even. Adding the fixed extra component and one common unit gives even total algebra dimension and preserves rigidity. Reflection of one raw basis gives an ordinarily isomorphic pair of relative sign \(-1\); a pair with identical raw bases has sign \(+1\). Both radical layers, and \([K:F]-\dim_F L\), grow along this family.

## 2. Polynomial-query theorem for small intrinsic tangent configurations

**Theorem.** Let \(A\) vary over explicit finite local \(F\)-algebras as above, now with arbitrary residue degree and arbitrary radical nilpotence length. Suppose that one can compute in polynomial time a polynomial-size set \(S(A)\subseteq T_A=J_A/J_A^2\) that spans \(T_A\) over \(F\) and is transported as a set by every ring isomorphism. Then deterministic polynomial time with ordinary ternary TI decision queries computes all the attainable raw isomorphism signs. In particular, the theorem applies to rings for which the second-graded multiplication
\[
b:T_A\times T_A\longrightarrow J_A^2/J_A^3
\]
has zero common radical and every primitive centroid block on \(T_A\) has dimension \(O(\log\dim_F A)\). These blocks may be unordered and permuted.

### Marked queries use a fixed number of tensors

Let \(K_A\subset A\) be its canonical coefficient field. It consists of the roots of \(x^{3^f}=x\), where \(f\) is the residue degree. The decomposition \(A=K_A\oplus J_A\) is computable: raising a residue lift to a sufficiently large \(3^{fk}\) yields the unique coefficient-field lift. Define the canonical projection \(\pi_A:A\to T_A\) by subtracting the residue lift and reducing modulo \(J_A^2\). Ordinary isomorphism respects both constructions.

We need queries asking if an ordinary isomorphism has a specified coefficient-field restriction and sends a chosen ordered list of tangent vectors to another list. Use a tensor system with the multiplication tensor on \(A\), its projection \(\pi_A\), and two dictionary maps to \(A\) and \(T_A\) from the same index space \(X\). The first dictionary sends the first \(f\) index basis vectors to a basis of \(K_A\), and vanishes on other indices. The second sends the remaining indices to the ordered tangent tuple and vanishes on the first \(f\). Put in this system a fixed nilpotent shift \(S_X(e_i)=e_{i+1}\) with \(S_X(e_{\dim X})=0\), and its cyclic vector \(e_1\). An isomorphism fixes every index coordinate because it commutes with \(S_X\) and fixes \(e_1\). At the target use the desired coefficient basis images and tangent tuple images. Commuting with the projection is equivalent to the induced action on \(T_A\), since the projection is surjective and canonical. The six roles have order at most three and their number is independent of the tuple length. Thus the standard tensor-system compiler has polynomial growth even for long tuples. [Grochow, Qiao, Tang, and Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4)

### Extracting enough signed maps from ordinary decisions

Fix a basis \(s_1,\dots,s_r\) of \(T_A\) from \(S(A)\). For any prescribed coefficient-field restriction, start by querying the coefficient basis only. When that query is positive, extend any current feasible list of images of \(s_1,\dots,s_i\) by testing all candidate images of \(s_{i+1}\) in \(S(A')\). At least one candidate succeeds, by set invariance and feasibility. The resulting tuple specifies an induced tangent isomorphism. A coefficient-field restriction has at most \(f\) choices, obtained by enumerating the Frobenius powers between common models.

To obtain odd self-isomorphisms, first consider the image \(G_0\) of coefficient-field-fixing automorphisms on \(T_A\). Let \(G_i\) be its subgroup fixing \(s_1,\dots,s_i\). For each \(i<r\), use the marked query to identify the entire orbit of \(s_{i+1}\) under \(G_i\), a subset of \(S(A)\). Extend each successful candidate by the preceding witness procedure with the same fixed prefix. These give representatives of the cosets of \(G_{i+1}\) in \(G_i\). The representatives over all \(i\) generate \(G_0\) by induction down the chain, whose last subgroup is trivial. Search also for one tangent lift for each attained coefficient-field automorphism. Together these suffice to generate the action on tangent space and coefficient field, since two witnesses with the same coefficient-field restriction differ by a coefficient-field-fixing automorphism. All this uses at most \(O((f+r|S(A)|)r|S(A)|+f)\) queries. The pair witness search uses at most \(O(f(r|S(A')|+1))\) queries.

The sign of any lift is computable from its recovered tangent and residue maps. The graded algebra \(\bigoplus_{k\ge0}J_A^k/J_A^{k+1}\) is generated by the coefficient field and degree one. Its higher-layer maps are therefore forced. In each layer compute a basis of products of the previous-layer basis and \(s_i\), with coefficient-field basis multiples available in degree zero, and use the same products of the recovered images. This iterated linear-algebra calculation needs only the selected basis products in each layer. Multiply the graded determinants and apply the endpoint calibration from bases ordered by radical layer to the two raw bases. In particular if an automorphism fixes the tangent and coefficient field then its graded determinants are all one. Thus any odd automorphism must appear as an odd generator from the computed list, and every odd generator has an actual lift. For an ordinarily isomorphic pair one recovered witness gives its sign, with the opposite sign attainable exactly when an odd self-isomorphism exists.

### Intrinsic unordered blocks and higher-degree couplings

The centroid construction from the first theorem applies to the second-graded multiplication \(b\), with range \(J_A^2/J_A^3\). Its primitive idempotents split \(T_A=\bigoplus_\alpha T_\alpha\) intrinsically as an unordered decomposition. In the stated logarithmic-width class, \(S(A)=\bigcup_\alpha(T_\alpha\setminus\{0\})\) is polynomial-time enumerable and spans. Unlike fixing indexed subspaces in advance, this allows each isomorphism to permute the blocks. Products in the original ring can couple them in higher degrees.

For instance, put \(1,x_i,y_i,z_i\) in a basis for \(1\le i\le m\), and prescribe \(x_i^2=y_i\), \(x_i y_i=z_i\), and
\[
x_ix_j=\sum_{k\notin\{i,j\}}c_{ij,k}z_k\quad(i\ne j).
\]
Take symmetric coefficients in \(i,j\), and all remaining products in the radical to be zero. The ring is associative because a triple radical product can be nonzero only on three copies of the same \(x_i\), where it gives \(z_i\). The second-graded tangent blocks are the \(F x_i\). The off-index coefficients cannot be removed by changing the lifts of the tangent vectors while fixing their classes: such changes only add terms in \(\operatorname{span}(z_i,z_j)\) to \(x_ix_j\). Each transporter on tangent space is a permutation of these lines with nonzero scalars \(\lambda_i\). Its graded maps on the second and third layers repeat the permutation and have scalars \(\lambda_i^2\) and \(\lambda_i^3\). Hence over \(F\) the raw determinant in these ordered frames is exactly the index permutation sign. The theorem decides whether either parity occurs for the actual coupled rings, using ordinary TI queries. Taking \(m\) odd makes the total dimension even.

## Scope

These are written proofs. The first result yields a polynomial-time decision without an oracle on its recognizable class. The second uses a polynomial number of adaptive ordinary TI queries on its own recognizable class. Neither establishes a polynomial reduction for unrestricted centroid rings, and the second result does not give a general many-one compiler even on its stated class.
