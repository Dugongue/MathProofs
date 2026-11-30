# Odd automorphisms from a checked cycle chart

All fields below are \(F=\mathbb F_3\). This is a same-field one-query result on a charted class with unbounded radical dimensions. It also yields explicit raw local algebras whose least-order odd automorphism has order linear in the input algebra dimension. The unrestricted odd-automorphism test remains open.

## 1. The algebra and its exact determinant character

Let \(X\) be an even-size vertex set with two simple disjoint edge relations \(F_0,H\). Assume that \(F_0\) is triangle-free and has minimum degree at least two, \(H\) is connected and nonbipartite, and \(F_0\cup H\) is not complete. Write \(V=F^X\) and let \(B\subseteq\operatorname{Sym}(V^*)\) be the span of the following symmetric matrices:

- the individual diagonal coordinate matrices;
- one symmetric off-diagonal matrix \(E_{uv}+E_{vu}\) per edge \(uv\) of \(F_0\);
- the single adjacency matrix \(A(H)\).

Put \(W=B^*\), with multiplication \(b:V\times V\to W\) given by evaluation of the forms in \(B\). Form the commutative unital algebra \(F1\oplus V\oplus W\), with all products among radical elements except \(b(V,V)\) zero. The forms are linearly independent, so \(b(V,V)\) spans \(W\). The diagonal forms force the common radical of \(b\) on \(V\) to be zero. Thus \(J=V\oplus W\) is the radical, \(J^2=W\), \(J^3=0\), and \(\operatorname{Ann}_J(J)=W\). Its dimension is \(2+2|X|+|E(F_0)|\). The chart consists of the vertex and relation data and a specified identification of this table with the input table. It is verifiable by checking an invertible matrix and the multiplication on basis pairs.

An algebra automorphism induces a pair \((g,h)\) on \(J/J^2,J^2\), satisfying \(b(gx,gy)=hb(x,y)\). Conversely every such pair lifts with any added linear map \(V\to W\) in the chosen splitting, and any two lifts differ by such a map. These shears have determinant \(+1\). The equation for \((g,h)\) is equivalent to \(g^tBg=B\); the map on \(W^*\) is pullback of forms. All claims also apply to cross-isomorphisms between two charted algebras.

**Proposition.** The ordinary graded transporters of these algebras are precisely a common permutation isomorphism of the two relations and an independent overall scalar sign on \(V\). In the displayed chart bases their full determinant is the sign of the permutation of the edge set of \(F_0\).

A rank-one symmetric form is a nonzero scalar times \(vv^t\). If its \(A(H)\) coefficient is nonzero, every edge of \(H\) appears in its support. Since \(H\) has no isolated vertices, \(v\) then has full coordinate support, so all off-diagonal entries are nonzero. This contradicts noncompleteness of \(F_0\cup H\). Consequently the rank-one projective points in \(B\) correspond to the coordinate axis points and the two points with support \(\{u,v\}\) for each edge \(uv\) of \(F_0\), in the projective space of the coordinate covectors. The latter description uses triangle-freeness.

A projective line with all its four points in this set is exactly the plane on coordinate covectors of an edge of \(F_0\). To verify this, take two different points generating the line. An axis and a disjoint two-site point give a sum with three nonzero coordinates. Two two-site points on disjoint sets give four nonzero coordinates. Two two-site points sharing just one site have either sum or difference with three nonzero coordinates, since exactly one choice cancels the common coordinate. Points with supports contained in the same pair span a full line precisely for an edge. Two distinct axes likewise give a full line precisely for an edge. Because the minimum degree is at least two, the original axes are exactly the points on at least two full lines. They are therefore preserved by any congruence of the form spaces, giving a monomial \(g\).

A monomial congruence sends the single-edge forms to single-edge forms of matching support. No single-edge form can have nonzero \(A(H)\) coefficient, since \(H\) has more than one edge. Thus the permutation part preserves \(F_0\). The global \(H\)-form then has support disjoint from \(F_0\) and must go to a nonzero scalar multiple of the corresponding \(H\)-form. In particular the permutation also preserves \(H\). If \(g\) uses diagonal signs \(s_u\), all products \(s_us_v\) for edges of \(H\) equal the same scalar. Propagating around an odd cycle forces that scalar to be \(+1\), and connectedness forces all \(s_u\) equal. The converse follows directly by applying the indicated permutation and common sign.

On \(V\) the determinant is the permutation sign on \(X\), since \(|X|\) is even. On the diagonal part of \(W^*=B\) the determinant is the same sign. On the single-edge part it is the sign of the corresponding edge permutation, and on the \(H\)-form it is \(+1\). Taking the dual or the inverse of a map preserves the determinant sign over \(F\). Multiplying the contributions gives the proposition. For cross-isomorphisms in displayed raw bases, multiply by the known source-to-target determinant ratio of the two chart identifications.

## 2. One ordinary TI query for the cycle class

**Theorem.** Suppose additionally that \(F_0\) is a union of even cycles of pairwise distinct lengths. On these verified charts, the odd-self test and even-relative test each reduce deterministically to one polynomial-size ordinary ternary TI query. Ordinary witness recovery is not required for forming the query. The relative test can ask for either sign and has no ordinary-positive promise in this class.

The length canonically aligns each cycle with its unique matching target cycle. Choose an arbitrary order of edges on each chart cycle. Order the cycle blocks by length when forming the chart basis of \(W\), and include any basis-order change in the raw calibration. The sign on all edges is then the product of the local edge-order signs.

Here is a typed tensor-system implementation with orders at most three. Use a split coordinate algebra \(F^X\) as the vertex role, with multiplication \(e_u e_v=0\) for \(u\ne v\) and \(e_u^2=e_u\). Its algebra isomorphisms are exactly permutations of its primitive coordinate idempotents. Add the two adjacency tensors \(\sum_{uv\in E}e_u\otimes e_v\), using both orientations and one tensor per edge relation. These constraints give precisely common isomorphisms of the two relations.

For each named \(k\)-cycle take the \(2k\) cyclic traversals as a finite split coordinate algebra. A traversal is an ordered tuple of all its vertices with adjacent consecutive positions, including wrap-around. Add linear maps from its coordinate role to \(F^X\), one per position, taking a traversal basis vector to the vertex at that position. They force the induced traversal map to be exactly the common vertex map. Add one two-point split coordinate role with states \(0,1\). Map each traversal basis vector to its orientation bit in that role, the sign of the induced edge ordering compared with the chart edge order. Both states occur because rotation by one step is odd on the edges of an even cycle. An isomorphism of the augmented diagram must therefore act on the state by the local edge-permutation sign, and any common graph map extends as required. Both assertions apply to cross-isomorphisms.

Chain the local two-point roles using the tensors \(e_i\otimes e_j\mapsto e_{i+j}\) with addition modulo two. At each intermediate role require split coordinate multiplication as well, which makes every map a flip by a bit. Preservation of the chain tensor says that its output flip is the sum of its input flips. Pin its last bit to the desired raw determinant sign after calibration. For odd-self the calibration is trivial. A cross pair lacking an ordinary isomorphism cannot satisfy the graph constraints, and any graph map of the requested sign gives a lift of the entire diagram.

There are polynomially many roles, coefficients, and named components. To use the fixed-component tensor-system compiler, use the bounded-arity packing from [the ordinary TI aggregation construction](https://github.com/Dugongue/MathProofs/tree/main/TernaryTensorReductionTheorems), together with [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). In brief, a split coordinate tag algebra with an ordered shift fixes tags pointwise. A tag-indexed projector on a direct sum fixes all the named master and private slot summands. Tag-indexed identity links tie the slots to their master maps, and a marked line pads shorter tensors. Putting the padded components on private slots of one order-three tensor then gives a constant number of typed tensors with exactly the original feasibility condition. The input dimension stays polynomial. The theorem concerns supplied, checked charts; no recovery of the chart from an arbitrary raw table is used.

## Repeated lengths with small multiplicities

The chart compiler also handles even cycle lengths with repetitions. It suffices that the number \(m_k\) of cycles of each length \(k\) is \(O(\log M)\), with \(M\) the charted input length. Across equal lengths the cycles may permute.

For each length use one split coordinate algebra on its cycle components, another on its traversals, and a split coordinate algebra with two states \((C,i)\) for each cycle \(C\). Attach the map folding the two states onto their component and the map sending each traversal to its component and edge-order bit. Attach the traversal's successive vertex maps as before. The automorphisms of this data induce the same component permutation \(\pi\) on the component and state roles. On the two states of each cycle the map has the local edge-order flip. Conversely any common vertex map has these extensions.

The folding map has a kernel with one difference vector \(e_{C,0}-e_{C,1}\) per cycle. On this kernel the determinant is \(\operatorname{sgn}(\pi)\) times the product of all local orientation signs. On the component space the determinant is \(\operatorname{sgn}(\pi)\), so the product of those two determinants gives precisely the total of the local orientation signs. Permuting whole equal-sized even edge blocks has positive sign, and the desired edge determinant is thus the product of these contributions across lengths. Both spaces have dimension \(m_k\). Attach their exterior powers and multiply the quotient lines as in the previous typed compiler. The cost is polynomial since \(\sum_k 2^{m_k}\) is polynomial. This proves a single ordinary TI query for either relative sign and for odd self-automorphisms on the enlarged checked-chart class.

## 3. Odd automorphisms of necessarily large order

For any \(a\ge2\), take \(n=3\cdot2^a\), set \(X=\mathbb Z/n\), and let \(F_0=C_n\) have the distance-one edges. For \(H\), include the following edges, taking the starting index \(i\) modulo \(n\):

- \(\{i,i+2\}\) for \(i\bmod3\in\{0,2\}\);
- \(\{i,i+3\}\) for \(i\bmod3=0\);
- \(\{i,i+4\}\) for \(i\bmod3=0\).

These distances are distinct and shorter than \(n/2\). The cycle on residue class zero from the distance-three edges, and the spokes from that class to each other class, make \(H\) connected. The triangle \(0,2,4\) makes it nonbipartite. The union with \(F_0\) omits, for example, \(\{1,3\}\). Thus the construction has even dimension \(2+3n\).

An automorphism of \(F_0\) is a rotation or a reflection. The distance-two start data force any permissible rotation to be a multiple of three. All such rotations preserve \(H\). A reflection \(i\mapsto c-i\) sends a distance-\(d\) start class \(r\) to \(c-d-r\) modulo three. On distance-two data it must fix the missing residue one, forcing \(c\equiv1\bmod3\); on distance-three data it must fix the present residue zero, forcing \(c\equiv0\bmod3\). Hence the common automorphism group is cyclic of order \(2^a\), generated by rotation by three. Its action on the edges of \(F_0\) is three cycles of length \(2^a\), so the generator has determinant \(-1\) on the full algebra. An odd automorphism must project to an odd power of that rotation, hence its order is divisible by \(2^a\). The pure rotation attains that order. Thus the least order of an odd automorphism is exactly \(2^a=(\dim A-2)/9\). In particular restricting the general search to involutions, or any fixed order bound independent of dimension, discards genuine yes-instances.

For a sign-rigid example within the same chart theorem, add one \(H\)-edge of distance five to this construction. The old distances are still individually preserved by any automorphism, since it is a cycle isometry. No nontrivial rotation can fix the unique new edge: the only nontrivial rotation that could fix an unordered pair is the half-turn, and a distance-five edge is not antipodal. Connectivity, nonbipartiteness, and the missing distance-two edge remain. The common permutation group is now trivial, so all algebra automorphisms are even. Taking its raw table and a determinant-\(-1\) change of table coordinates gives an ordinarily isomorphic pair whose relative determinant is necessarily \(-1\).

The height examples are constructive finite-dimensional algebras, and the marked cycle theorem gives a direct single-query solver on both answer types in this regime.


## 4. A raw-input reduction through the centroid

This reduction applies to arbitrary raw local algebras of the indicated type. It gives a separate polynomial algorithm when each centroid component has a small output role. It does not use the supplied graph charts.

The radical \(J\) is the nullspace of \(x\mapsto x^3\): writing \(x=a1+j\) gives \(x^3=a1\), since the algebra is commutative over \(F\) and \(J^3=0\). Set \(V=J/J^2\), \(W=J^2\), and let \(b:V\times V\to W\) be multiplication. All are obtained by linear algebra. If the common radical of \(b\) is nonzero, a reflection on a single line in it, with identity on a complement and on \(W\), gives an odd automorphism. Consequently the ordinary-positive sign-rigid comparison only needs the nondegenerate case. When \(V=W=0\), the scalar algebra has just its identity automorphism.

For a full nondegenerate \(b\), its centroid is the unital algebra of pairs \((s,t)\) determined by the equations
\[
 b(sx,y)=b(x,sy)=t\,b(x,y).
\]
It is commutative. Indeed applying two such pairs in distinct arguments in both orders shows \(t_1t_2 b(x,y)=t_2t_1b(x,y)\). Fullness forces the \(t\)'s to commute, and nondegeneracy then gives commuting \(s\)'s as well. Product closure follows directly from the same identities. All the equations determining the centroid are linear.

Let \(e_i\) be its primitive idempotents. They canonically give a complete direct sum of the two roles, with \(V_i=e_iV\), \(W_i=e_iW\), and \(b_{i}:V_i\times V_i\to W_i\). Orthogonality of the idempotents makes all cross products zero, and each \(b_i\) is full and nondegenerate. One may compute these idempotents directly over \(F\). In any finite-dimensional commutative \(F\)-algebra, the fixed algebra of the linear Frobenius \(x\mapsto x^3\) is isomorphic to a product of copies of \(F\), one per residue field factor. To see surjectivity onto those copies, choose an arbitrary lift of a residue fixed by Frobenius. Its sufficiently high iterates are fixed, since the difference between successive iterates is a sufficiently high Frobenius power of an element of the nilpotent radical. The fixed map is injective on residues since a nilpotent Frobenius-fixed element is zero. Compute the fixed space and its multiplication, then split it into simple lines by simultaneously diagonalizing multiplication by its basis elements with eigenvalues in \(F\). Rescale each line's nonzero vector to its identity idempotent. These are precisely the primitive idempotents of the centroid, because primitive idempotents are unchanged on passage modulo a nilpotent radical.

A bimap isomorphism conjugates centroids and hence permutes components. Each compatible permutation of the components with independent bimap isomorphisms on them glues back to a bimap isomorphism. An odd self-map exists exactly in the following cases:

1. one component has an odd graded self-map on \(V_i\oplus W_i\);
2. two isomorphic components have common odd graded dimension \(\dim V_i+\dim W_i\).

For necessity, if all component self-maps are even, choose reference isomorphisms from one representative to each component of its type. The determinant signs of the constituent cross-maps then multiply to \(+1\), since the endpoint reference signs cancel around every permutation cycle. It follows that the global sign comes solely from permuting equal-size blocks, with exponent equal to their graded total dimension. For sufficiency a local odd map extends by the identity, or a pair of matched odd-size components swaps by an isomorphism and its inverse. The formula also holds with one shared unit, since every algebra automorphism fixes \(1\), and all shear corrections are even.

**Theorem.** Fix \(c>0\) and let \(M\) be the written input length. The raw odd-self test and raw even-relative test are in deterministic polynomial time when every centroid component satisfies
\[
 \dim_F W_i\le c\sqrt{\log_3 M}.
\]
There is no bound on the number of components or the dimensions of their domain roles. The algorithm also determines the two attainable signs on arbitrary pairs in this raw class and constructs witnesses for them. When component odd-self tests are instead available as single ordinary TI queries, the centroid criterion gives a single ordinary TI query for global odd self by positive OR over these component queries and the odd-dimension pair matches.

Here is the strict sign calculation needed in the proof. Given any full nondegenerate \(b_i\), the group fixing its output pointwise is the unitary group of its adjoint algebra \(D\). This algebra consists of the linear maps \(g\) for which there is \(g^*\) with \(b_i(gx,y)=b_i(x,g^*y)\); nondegeneracy makes the adjoint unique and symmetry makes \(*\) an anti-involution. Compute it by linear equations. Let \(N\) be its Jacobson radical, which is \(*\)-stable. The reduction of the unitary group onto that of \(D/N\) is onto, and its kernel is a subgroup of the odd-order group \(1+N\). For surjectivity take any unit lift \(u\) of a unitary residue. Then \(r=u^*u\) is self-adjoint and belongs to \(1+N\). In this odd-order group choose an integer \(a\) with \(2a\equiv1\) modulo the order of \(r\), and replace \(u\) by \(u r^{-a}\). The correction is unitary. To implement this step one can use a power of three at least the nilpotence index of \(N\) as modulus, since it kills all elements of \(1+N\).

Write \(D/N=\prod_\alpha M_{d_\alpha}(K_\alpha)\) and put \(e_\alpha=[K_\alpha:F]\). On the \(N\)-adic filtration of \(V_i\), let \(m_\alpha\) be the total multiplicity of the standard simple module for factor \(\alpha\). A lifted primitive idempotent from that factor has rank \(e_\alpha m_\alpha\), so these integers are computable by rank. The determinant on \(V_i\) of a unit with semisimple image \((u_\alpha)\) is
\[
 \prod_\alpha \operatorname{Norm}_{K_\alpha/F}(\det_{K_\alpha}u_\alpha)^{m_\alpha}.
\]
This follows by using an adapted filtration basis and taking determinants on the simple modules. The following conditions now give the exact strict sign image:

- Two \(*\)-exchanged simple factors contribute a possible minus sign if and only if their multiplicities sum to an odd integer. A unit on one factor is arbitrary, and the other is its \(*\)-inverse. Their determinant norms to \(F\) are therefore the same sign, since the identifying anti-isomorphism changes determinant only by the induced field isomorphism.
- A \(*\)-fixed orthogonal factor contributes a possible minus sign if and only if \(e_\alpha m_\alpha\) is odd. Its determinants over its center are \(+1,-1\), with the latter supplied by an ordinary reflection in a nonisotropic vector.
- A \(*\)-fixed symplectic or unitary factor contributes only plus. Symplectic maps have determinant one over the center. In the unitary case the center determinant has norm one to the fixed subfield, and thus also to \(F\).

All factors operate independently modulo the radical. Finite-algebra algorithms for radical, primitive idempotents and splitting are deterministic polynomial time at fixed characteristic, as in [Chistov, Ivanyos and Karpinski, Section 4](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf). Given primitive idempotents within a simple matrix factor, matrix units are also obtained directly: choose nonzero elements in each corner from a distinguished primitive corner and its reverse, and normalize their product to its identity using that this corner algebra is a field. This realizes an explicit matrix presentation. The type of a fixed involution is determined by its action on the center and by recognition of its adjoint form, using [Ivanyos and Qiao, Proposition 21 and Sections 3.5.4–3.5.5](https://arxiv.org/html/1708.03495). For an odd witness in an exchanged pair choose a center scalar with norm \(-1\) on one primitive corner. Starting at \(-1\), take square roots until reaching maximal two-power order in the center field; such an element has norm \(-1\). In fixed characteristic square roots of split quadratics can be found by repeatedly restricting candidate roots by trace-dual coordinates and taking polynomial gcds. For an orthogonal-factor witness use a reflection, then lift by the unitary correction above.

Now enumerate the possible output maps \(h:W_i\to W'_j\) for each potential component match. There are at most \(3^{(\dim W_i)^2}\) maps after requiring equal dimensions, which is polynomial at the stated bound. For a fixed invertible \(h\), transform the tuple of coefficient matrices of one bimap by \(h\), and use [Ivanyos and Qiao, Theorem 7](https://arxiv.org/html/1708.03495) to decide simultaneous congruence and find one \(g\) when feasible. This procedure is deterministic at fixed characteristic. The full remaining choices in \(g\) are a coset of the strict group, so the strict sign calculation immediately supplies the attainable signs of the product \(\det(g)\det(h)\). This gives the component tests and representatives.

Use the centroid criterion to compute all signs of the source automorphism group. Find any ordinary component matching using pairwise feasibility of the local comparisons and a bipartite matching. Its maps give one cross-witness, and the full cross-sign set is the translate of the source self-sign set. The sign is measured in the raw table bases, including the fixed determinant of the change from those bases to the component splittings and any block order. The symmetry and grading lift give actual algebra witnesses. This proves the raw theorem. In its alternate oracle version, use the previous ordinary tensor-system compiler to express each ordinary bimap component comparison with shared input role, and pack the OR along the displayed centroid criterion. Since primitive idempotents from different centroid components are intrinsically separable, no labels on the original algebra are assumed.



## 5. Exact field-line components with unbounded output dimension

There is a second raw criterion that does not bound the dimension of an individual \(W_i\) over \(F\). Suppose the centroid is reduced and each \(W_i\) is one-dimensional over its corresponding centroid field \(K=F_{3^e}\). Each \(V_i\) is then a \(K\)-vector space of some positive dimension \(d\), and the centroid equations make \(b_i\) a nondegenerate symmetric \(K\)-bilinear form with values in \(K\). Use any \(K\)-basis of \(V_i\) and any choice of generator identifying \(W_i\) with \(K\), and write \(\Delta\in K^\times\) for the determinant of the symmetric form matrix.

**Proposition.** A field-line component has only even graded automorphisms exactly when \(e\) is even, \(d\equiv2\pmod4\), and \(\Delta\) is a nonsquare in \(K\).

A graded automorphism conjugates its centroid, so it consists of two maps \(g=L\sigma\) on \(K^d\) and \(h=\lambda\sigma\) on \(K\), with one \(\sigma=\operatorname{Frob}_3^s\), one \(L\in\operatorname{GL}_d(K)\) and one \(\lambda\in K^\times\). If \(B\) is the chosen form matrix, the necessary and sufficient equation is
\[
 L^t B L=\lambda\,\sigma(B).
\]
By the classification of nonsingular symmetric forms over finite fields of odd characteristic, this is solvable precisely when \(\lambda^d\sigma(\Delta)/\Delta\) is a square in \(K\). Frobenius preserves square class, so the solvability condition is that \(\lambda^d\) be a square. The determinant in the original \(F\)-space is
\[
 (\det_F\sigma)^{d+1}
    \operatorname{Norm}_{K/F}(\det_K L)\operatorname{Norm}_{K/F}(\lambda).
\]
The Frobenius determinant is \((-1)^{e-\gcd(e,s)}\), by using a normal basis. The restriction-of-scalars determinant of each \(K\)-linear part is the norm of its \(K\)-determinant.

If \(e\) is odd then a \(K\)-reflection, with \(\sigma=1,\lambda=1\), has odd determinant over \(F\). Suppose now that \(e\) is even, so \(Q=3^e\equiv1\bmod4\). Writing \(\chi(x)=x^{(Q-1)/2}\), the norm of a square root of a square \(x\) is \(x^{(Q-1)/4}\), independently of the chosen root. This is because the norm of \(-1\) is \(+1\). For \(d\) odd, choose \(\lambda\) a square but not a fourth power, with \(\sigma=1\). It gives negative norm of \(\det L\) and positive norm of \(\lambda\). For \(d\equiv0\bmod4\), choose \(\lambda\) nonsquare with \(\sigma=1\), and the total sign is \(\chi(\lambda)^{d/2+1}=-1\). For \(d\equiv2\bmod4\), the total dependence on \(\lambda\) vanishes. Since \(e\) is even and \(d+1\) is odd, the Frobenius sign is \((-1)^s\). The contribution of the discriminant ratio is
\[
 (\sigma(\Delta)/\Delta)^{(Q-1)/4}
       =\chi(\Delta)^{(3^s-1)/2}
       =\chi(\Delta)^s.
\]
Thus the total sign in this last case is \((-\chi(\Delta))^s\). This is always plus exactly when \(\Delta\) is nonsquare. The square class used here is independent of the choice of output generator whenever \(d\) is even, as changing that generator scales \(\Delta\) by a \(d\)-th power.

This criterion and ordinary cross matching can be implemented in deterministic polynomial time: compute the centroid fields, construct an ordinary field identification for two equal degrees using [Lenstra's finite-field isomorphism algorithm](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1991b/art.pdf), and apply the symmetric form comparison over the resulting fields. For equal even ranks, the discriminant square classes must agree. For equal odd ranks, choosing a suitable nonsquare multiplier changes that class if needed. An isometry after the choice of multiplier is constructed by [Ivanyos and Qiao, Theorem 7](https://arxiv.org/html/1708.03495), whose fixed-characteristic deterministic bound applies to \(K\). The signs and witnesses assemble as in the centroid reduction. Every sign-rigid field-line component has even graded dimension \((d+1)e\), so permuting such components cannot create an odd sign. In particular, in the target class where the raw algebra dimension is even, an algebra with only field-line components must have some odd automorphism. Otherwise its graded dimension would be even and adding the scalar unit would make its algebra dimension odd.

The raw criterion here covers large field extension factors rather than merely uniformly small output dimensions. Neither raw criterion covers every cube-zero algebra.



## A universal linear bound on the needed order

For an arbitrary algebra in the original ternary class, if it has any odd automorphism it has one whose order is a power of two at most \(4\max(1,\dim V,\dim W)\). Thus the scale in the explicit lower examples is linear in the largest radical layer. Let \(g\) be odd of order \(2^a u\), \(u\) odd. The map \(g^u\) is still odd and has order \(2^a\). The kernel of its action on \(V\oplus W\) is a group of shears of \(3\)-power order, so its order is exactly the order of that graded action. An order-\(2^a\) linear map over \(F\) is semisimple. For \(a\ge3\), an eigenvalue of order \(2^a\) requires a field extension of degree \(\operatorname{ord}_{2^a}(3)=2^{a-2}\). Indeed an exponent giving one modulo \(2^a\) must be even, and \(v_2(3^{2u}-1)=3+v_2(u)\) by factoring successive squarings. This yields the displayed bound, and orders two and four already satisfy it.

More precisely, the determinant of an irreducible block with eigenvalue of order \(2^j\) is \(-1\) for \(j=1\) or \(j\ge3\), and \(+1\) for \(j=0,2\). The first three small cases follow from their linear or quadratic minimal polynomials. For \(j\ge3\), the block determinant is the norm of the eigenvalue from degree \(2^{j-2}\). The exponent \((3^{2^{j-2}}-1)/2\) has valuation \(j-1\), so the norm is \(-1\). Hence for a proposed \(2\)-power automorphism its parity can equivalently be read by counting these irreducible graded blocks with multiplicity. The theorem bounds witness orders and does not supply an ordinary TI algorithm to find an automorphism of a given type.
