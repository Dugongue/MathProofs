import Mathlib.Data.Fintype.Card

/-!
# The exact counting cutoff for relative homotopy lifts

Fix a map \(p:E\to B\) of finite simply connected simplicial complexes with simply connected homotopy fibre \(F\), and a source dimension bound \(D\ge2\). Assume \(\pi_i(F)\) is finite through degree \(D\). An instance is a finite simplicial pair \((X,A)\) of total dimension at most \(D\) with base map \(g:X\to B\) and a prescribed lift on \(A\). Count homotopy classes of lifts over \(g\), by homotopies fixed on \(A\). Work in the slice over \(B\), using a fibration replacement of \(p\).

Write \(W=P_D(p)\), \(U=L_B W\) for its fibrewise free-loop fibration, and
\[
V_D=P_{D-1}(U\to B).
\]
Here the stage index truncates the homotopy groups of the fibres, and the loops in \(L_B\) lie in individual fibres. A fibrewise Mal’cev operation is a map \(t:V_D^3{}_B\to V_D\) with identities \(t(x,x,y)\simeq_B y\) and \(t(x,y,y)\simeq_B x\).

**Theorem.** If \(V_D\) admits a fibrewise Mal’cev operation, the exact relative lift count is in FP. Otherwise the count is \(\#P\)-complete under polynomial-time Turing reductions, already for empty markings. The criterion is decidable for each fixed finite map and degree in the indicated range. The classification holds in total dimension exactly \(D\) by adjoining a constant simplex, with a full marking if desired. Its count is one because the fibre is connected. A section of \(p\) is unnecessary.

If the homotopy groups of \(F\) are finite in all degrees, the first degree with a negative criterion is an intrinsic dimension cutoff. In fact \(V_D\simeq_B P_{D-1}(V_{D+1})\). An operation on \(P_D(p)\) gives an operation on \(V_D\) by taking loops pointwise and truncating. An operation on \(V_D\) gives one on \(P_{D-1}(p)\) by constant loops and evaluation. Consequently, if the first integral Mal’cev failure in the lift-decision theorem is at stage \(d\), the first degree assigned to \(\#P\)-completeness here is either \(d\) or \(d+1\). The loop test at \(d\) decides between them, within the finite homotopy range. If \(d=\infty\), every finite-degree slice in that range is in FP. The separation of FP and \(\#P\)-completeness is understood under the usual inequality between the function classes.

## From components to homotopy cardinality

Use the Kan mapping space \(Z=\operatorname{Map}_B^A(X,W)\) with the specified stage marking. Connectivity of \(E\to W\) identifies the required relative classes with \(\pi_0 Z\), using homotopy lifting on the cylinder in dimensions at most \(D+1\). Its components have finite homotopy groups, zero in large degrees, and there are finitely many components. This follows from the finite Postnikov tower. The homotopy cardinality of a component is the alternating product of the orders of its positive homotopy groups, and one sums this over components. For each connected component \(C\) the free-loop evaluation fibration gives \(|LC|_{\mathrm h}=|C|_{\mathrm h}|\Omega C|_{\mathrm h}=1\), using the based path fibration for the last equality. Thus
\[
\#\pi_0 Z=|LZ|_{\mathrm h}
   =|\operatorname{Map}_B^A(X,U)|_{\mathrm h},
\]
where the new marking is the constant loop of the original mark. The equality of the mapping spaces uses the fibrewise cotensor adjunction. All products and equalities are over the prescribed base map. [Faria Martins and Porter, finite homotopy cardinality](https://arxiv.org/abs/2301.02491).

The fibre of \(U\) is connected because \(F\) is simply connected. It is a finite \(D\)-type. Evaluation has a section by constant loops, so its degree-\(D\) homotopy group over each point is \(\pi_D F\). The map \(U\to V_D\) deletes this top group. Over any given marked lower section of \(V_D\), the obstruction to the lift vanishes in degree \(D+1\). The homotopy cardinality of its lift space is
\[
C_D(X,A)=|\pi_D F|^{\sum_{j=0}^{D}(-1)^{D-j}n_j},
\]
where \(n_j\) counts the nondegenerate \(j\)-simplices outside \(A\). This follows from the principal local-coefficient obstruction theory of a Postnikov stage. Differences of lifts have homotopy groups given by relative cohomology in the reversed degrees. The alternating product of orders of cohomology equals that of cochains, which depends only on the sizes of the local coefficient groups. In particular a local action in the top stage does not affect the factor. Homotopy cardinality is multiplicative over this mapping-space fibration, so it remains to compute the homotopy cardinality of marked maps into \(V_D\).

## An exact finite count using a minimal fibration

Choose a minimal Kan fibration model \(V\to B\) for \(V_D\). In a minimal fibration, simplices over the same base simplex with identical boundary and a homotopy over that simplex relative to the boundary are equal. Minimal fibrations are preserved by pullback. A fibre homotopy equivalence between minimal fibrations over the same base is an isomorphism. These are the standard relative minimal fibration theorems. For any \(j\)-simplex of \(X\), the space of lifts on that simplex extending a chosen boundary lift, when nonempty, is equivalent to the \(j\)-fold loop space of the fibre of \(V\) at a point. The base of that simplex is contractible. For \(j=0\) the assertion means the fibre itself. By minimality the number of *strict simplicial extensions* is exactly the number of components of that space, namely \(|\pi_j(V_b)|\) for \(j>0\) and one for \(j=0\). Thus replacing strict counts by homotopy cardinalities at such a cell contributes the factor
\[
\prod_{i=j+1}^{D-1} |\pi_i(V_b)|^{(-1)^{i-j}}.
\]
This is independent of the particular boundary and of which fibre is used. Induct by adjoining all relative simplices ordered by dimension. At each step lift existence for the next simplex is constant on a homotopy component of the map space at the previous step, by the mapping-space fibration. The same induction gives the factor component by component. It follows that
\[
\#\pi_0 Z=C_D(X,A)
 \left(\prod_{0\le j<i<D}|\pi_i(V_b)|^{(-1)^{i-j}n_j}\right)
  \#\{\text{strict marked simplicial maps }X\to V\text{ over }B\}.
\]
All factors are computable positive rationals with polynomial bit length. This argument also proves the formula on disconnected sources. [Goerss and Jardine, *Simplicial Homotopy Theory*, Chapter I, Section 10](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Goerss-Jardine2.pdf).

## The finite template and the homotopy criterion

The fibration \(V\to B\) is degreewise finite over each base simplex. Induct on dimension, starting with one vertex in each fibre. For each fixed boundary, a nonempty set of fillers has size \(|\pi_j(V_b)|\) in degree \(j\). For \(j=D\) there is at most one filler. For \(j>D\) every boundary over a specified base simplex fills uniquely, since the obstruction and difference groups of the fibre vanish. It follows that \(V\) is relatively \(D\)-coskeletal.

Use the sorts \((j,\sigma)\) for \(j\le D\), \(\sigma\in B_j\), with universe the disjoint union of the sets \(V_j(\sigma)\). The relations are the sort predicates and the graphs of all truncated simplicial operators. For the polynomial algorithm add singleton relations for prescribed values. Every lift of \(X\) into the fixed model has one assignment to the variable for each simplex through degree \(D\). The operator constraints and marks express precisely the condition of being a simplicial map. The forward reduction has polynomial size. The marking obtained by composing \(E\to W\to U\to V\) is a fixed map on the finite input target.

An unpinned constraint system over the template has a converse construction. Each typed variable freely generates a truncated simplex over its base simplex. Quotient the disjoint union of these simplices by the operator constraints, closing them under all the operators. The quotient is a truncated simplicial set over \(B\). Extend it to a full simplicial set with no nondegenerate simplices above \(D\). Its strict maps into \(V\) over \(B\) correspond bijectively to assignments. The construction takes polynomial time because the truncated simplex category is fixed and the quotient uses finitely many identifications per generator. Conflicting sorts give count zero directly, and unconstrained variables contribute a known power of the template size. When needed convert the finite simplicial set to a finite simplicial complex via the dimension-preserving weak equivalence of Čadek and collaborators, composing its map to \(B\). This keeps the lift homotopy classes and thus permits a query to the unmarked topological counting problem. The factor in the preceding formula is computed before the conversion. [Čadek et al., Section 3.4](https://arxiv.org/abs/1302.2370).

If the unpinned template is strongly balanced, it is strongly rectangular and has a Mal’cev polymorphism by the counting-CSP theorem. This polymorphism preserves the sorts and commutes with all operators in the truncated simplex category, hence extends uniquely by relative coskeletality. The identities also extend by uniqueness. Thus a negative topological test forces failure of strong balance, and the counting-CSP hardness theorem and the reverse construction give \(\#P\)-hardness on unmarked inputs. [Dyer and Richerby, Lemmas 5 and 29 and Theorem 28](https://arxiv.org/abs/1003.3879).

Conversely, strictify a fibrewise homotopy Mal’cev operation on \(V\). The unit homotopies on the two partial diagonals can be made to agree on their intersection. In fact, on the full diagonal their tracks \(\alpha_y\) and \(\beta_y\) both run from \(t(y,y,y)\) to \(y\). Append the loop \(\alpha_y^{-1}\beta_y\) to the first track, using the surviving coordinate on that partial diagonal. The two diagonal tracks now agree up to homotopy relative to endpoints. Homotopy extension first makes them agree on the intersection and then extends their union to the full triple product. This works in the simplicial slice using monomorphisms and the fibrant target. Hence \(t\) is a strict Mal’cev polymorphism even with the pins.

More importantly, for any pair of simplices \(a,b\) in a sort over \(\sigma\), the map \(x\mapsto t(x,a,b)\) is degreewise invertible on that sort. Indeed, it arises from an endomorphism of the minimal fibration pulled back over \(\Delta^j\) along \(\sigma\). On each fibre it is homotopic to the identity by a path from the point specified by \(b\) to the point specified by \(a\), using the connectedness of the fibre and the strict second identity. It is therefore a fibre homotopy equivalence and an isomorphism of minimal fibrations. This gives the required bijection on degree-\(j\) sections. For two complete solutions of any instance, apply the coordinatewise translation along those solutions. It is a permutation of the finite solution set, since it preserves all constraints and is injective. It sends the first solution to the second and induces a bijection between the corresponding fibres of the projection to any subset of the coordinates. Therefore the number of completions is constant on feasible assignments to a given set of coordinates.

Compute the count by iterating over coordinates. At each step use the polynomial-time Mal’cev CSP decision algorithm to identify the viable values with the previous pins fixed. Choose one viable value to continue and multiply the numbers of viable values along the resulting branch. Equinumerosity of the fibres proves that this counts exactly. The polynomial number of queries and the explicit normalization give FP. Equivalently the translation property gives strong balance even with pins. [Bulatov and Dalmau, *A Simple Algorithm for Mal’tsev Constraints*](https://doi.org/10.1137/050628957).

## Effectivity and the first hard source dimension

The standard simplicial cochain model of \(W=P_D(p)\) gives computable finite tables in each fixed degree. So does the cotensor \(U\), since its \(j\)-simplices are maps on \(\Delta^j\times S^1\) and only finitely many cochain values are involved. A finite initial part of a minimal subfibration is computed by the usual ascending selection. Over each base simplex and chosen boundary select one representative per relative homotopy class of fillers, retaining required degeneracies. Equivalence of fillers is decidable by enumerating one-prism homotopies, since each space of fillers is Kan. This computes the minimal model of \(U\) through degree \(D\) and the relative homotopy test needs the tables only through \(D+1\).

To truncate that model, keep its simplices through degree \(D-1\). In degree \(D\) remember which boundaries over each base simplex have a filler, keeping only a single formal filler for each such boundary. Extend by relative \(D\)-coskeleton. The result is a minimal Kan fibration and models \(V_D\). Horns through dimension \(D\) fill by using the original model. For a horn in dimension \(D+1\), choose actual representatives for the present degree-\(D\) faces; they agree on their intersections because the lower faces have been retained. The original model fills the resulting horn and supplies the missing face. In dimensions above \(D+1\) the \(D\)-skeleton is already present in the horn. The same prism argument shows minimality in degree \(D-1\), and lower degrees inherit minimality. The comparison preserves homotopy groups through degree \(D-1\), and larger groups vanish by construction. This provides the finite table effectively and one can test a Mal’cev operation directly on it. A relative minimal subfibration comes with a retraction. Its restriction to this finite table can also be found by enumeration of retractions commuting with the operators, with termination guaranteed by the relative minimal fibration theorem. No test of strong balance is required.

To see the compatibility of the criteria in consecutive degrees, take fibrewise free loops of \(P_{D+1}(p)\to P_D(p)\). Evaluation at a point on the circle gives the fibration by based loops and has the constant-loop section. Its homotopy sequence shows that the comparison induces isomorphisms on fibre homotopy groups through \(D-1\). The same connectivity calculation allows \(V_D\) to be formed by taking \(P_{D-1}\) directly on the fibrewise free-loop fibration of a fibration replacement of \(p\). This gives the asserted identification \(V_D\simeq_B P_{D-1}(V_{D+1})\), so a failure persists in higher dimensions. The comparison with the decision cutoff follows by applying the constant-loop section and evaluation before taking those truncations.

## One accepting computation per homotopy class

The normalization by a rational factor gives an oracle reduction to counting constraints, but it takes a different argument to put the resulting integer-valued function in \(\#P\) itself. We give a canonical representation of each marked homotopy class in a useful range. The domain and tower are as in the main theorem, with simply connected base and fibre and finite \(\pi_i(F)\) through \(D\).

Write \(Z_i=\operatorname{Map}^A_B(X,P_i(p))\) for the Kan space of lifts with the specified mark projected to stage \(i\). Suppose \(b\) is a chosen strict representative of a component of \(Z_{i-1}\). Test existence of a lift over \(b\) by the relative cellular or normalized simplicial cochain equation for the \(i\)-stage. The coefficient group \(M_i=\pi_i F\) is constant since the base and the lower stages are simply connected. The fibration is principal. If the equation is solvable, solve it deterministically by integer linear algebra and choose a particular lift \(b'\). Strict lifts over \(b\) then form a torsor for cocycles, and their components relative to \(b\) form a torsor for \(H^i(X,A;M_i)\).

The homomorphism
\[
 \partial_i : \pi_1(Z_{i-1},b)\longrightarrow H^i(X,A;M_i)
\]
gives the translation action of lower-stage loops on this torsor. To compute it on a loop, lift the loop cylinder starting at \(b'\) and keeping the mark fixed. The lift exists by the Kan fibration property. In cochains the cylinder calculation is a relative coboundary equation with its given initial and marked boundary. Compare its endpoint to \(b'\) in relative cohomology. Principal translation shows that this difference is independent of the chosen cylinder lift and of the starting point of the torsor, and that concatenation adds the differences. Thus the components of \(Z_i\) projecting to the chosen component of \(Z_{i-1}\) are indexed by the finite quotient
\[
 H^i(X,A;M_i)/\operatorname{im}\partial_i.
\]
This step uses the full lower loop group, including loops whose underlying top cochain is not represented by a single closed cochain in one fixed earlier stage.

### Polynomial construction of lower loop generators

Given a reference marked map \(b_j\) to stage \(j\), project it to reference maps in all earlier stages. Write \(G_j=\pi_1(Z_j,b_j)\) with these understood reference points. The principal mapping-space fibration gives an exact sequence
\[
 H^{j-1}(X,A;M_j)\longrightarrow G_j
 \longrightarrow G_{j-1}\stackrel{\partial_j}{\longrightarrow} H^j(X,A;M_j).
\]
The image of the first term is central in \(G_j\). Indeed the relative abelian space of degree-\(j\) cochains with zero coboundary acts by translation on the principal pullback. The induced map of fundamental groups from the product makes the two factor images commute. Thus \(G_j\) is nilpotent of class at most \(j-1\), since \(G_1=1\).

Obtain generators recursively. Given a generating list of \(G_{j-1}\), evaluate \(\partial_j\) on them by the cylinder calculation above. The kernel of this map into an abelian group is generated by ordered words from the integer lattice of exponent vectors mapping to zero and by the commutator subgroup of \(G_{j-1}\). The lattice and its generators are computable by Smith or Hermite normal form, including the congruences from the finite cohomology group. A bounded-class nilpotent group has its commutator subgroup generated by all simple iterated commutators in the generators of lengths two through the class bound. This follows by the standard commutator identities on successive quotients of the lower central series, then combining those quotients from the deepest one upwards. The list is polynomial in the size of the earlier list because the class bound is fixed. To see the assertion about the whole kernel, take any word in the generators in that kernel, express its exponent vector as a combination of lattice basis vectors, and divide by the corresponding basis words. The remaining element has zero exponent vector in the free abelianization and belongs to the commutator subgroup.

For every kernel generator, solve the relative coboundary equation on its loop cylinder, now with both endpoints prescribed by \(b_j\), to lift it to a loop in \(Z_j\). Add the images of cohomology generators from \(H^{j-1}(X,A;M_j)\). Exactness proves that the resulting list generates \(G_j\). All computations take polynomial time in the input size. Loop multiplication and inversion can be implemented by Kan horn filling on the bounded-dimensional prisms over the source simplices. The principal model fills a horn by a linear cochain extension whose remaining coboundary is prescribed by the fixed lower invariant. The tables and the number of local horn cells per source simplex are fixed. Cochains take values in fixed finite groups, so each loop as a cochain table on the prism has polynomial length. Binary powering evaluates the words provided by the integer kernel computations, and the integer exponents have polynomial bit length. Only a fixed number of stages contribute to the recursion. [Filakovský and Vokřínek, sections 3–5](https://arxiv.org/abs/1312.2337) · [Čadek, Krčál and Vokřínek, section 8](https://arxiv.org/abs/1307.6444).

### Canonical branching

Start at the unique base section in \(Z_1\). At each higher stage, if the lift cochain equation has no solution, reject. Otherwise use deterministic choices for the particular lift, cohomology presentation and its Smith normal forms. Compute the image in the finite quotient from the preceding generator algorithm. Use one fixed binary tuple for each element in the resulting product of cyclic groups, rejecting out-of-range tuples. A valid tuple chooses a unique component of the stage above the current lower component. Use the deterministic lifts of its cohomology coordinates to make it a concrete representative for the next stage.

Every accepting branch through stage \(D\) gives a marked lift component and every component occurs on exactly one branch. This follows inductively from the orbit description. All certificates have polynomial bit length and the verifier is polynomial. Hence the ordinary exact relative count is in \(\#P\). Combined with the finite-template hardness reduction, this establishes completeness rather than merely a lower bound.

## Exact counting cutoffs for twisted cup-power fibrations

Fix a prime \(p\), an integer \(h\ge2\), and \(r\ge3\). Put \(N=r+2h\), let \(B=S^r\times S^N\), and let \(a\) and \(c\) be the respective sphere classes with coefficients in \(\mathbb F_p\). Write \(x\) for the degree-two generator on \(K=K(\mathbb F_p,2)\). Consider the fibration \(Y\to B\) defined by the map
\[
 B\times K\longrightarrow K(\mathbb F_p,N),
 \qquad c+a\smile x^h.
\]
A lift of \(g:X\to B\) consists of a \(K\)-coordinate and a nullhomotopy of the displayed classifying map evaluated on that coordinate. The fibration has no section, since on the \(S^N\) slice the classifying map has nonzero class \(c\) for every \(K\)-coordinate. Its homotopy fibre over a point is \(K(\mathbb F_p,2)\times K(\mathbb F_p,N-1)\).

For fixed \(Y\to B\), count homotopy classes of lifts of \(g\) extending the lift prescribed on a finite subcomplex \(A\). Homotopies are over \(B\) and preserve the prescription. This count lies in \(\#P\) and has the following dimension classification.

| Exponent | Polynomial-time range | First \(\#P\)-complete dimension |
| --- | --- | --- |
| \(p\nmid h\) | Through \(N-2\) | \(N-1\) |
| \(p\mid h\) and \(h\) is not a power of \(p\) | Through \(N-1\) | \(N\) |
| \(h\) is a power of \(p\) | Every dimension for the two-stage fibration | None for the two-stage fibration |

The completeness assertions use polynomial-time Turing counting reductions. Hardness already holds with no prescribed subcomplex. For \(p\nmid h\), deciding whether a lift exists is in polynomial time in the first counting-hard dimension, including with a prescription. For either finite cutoff this gives fixed maps between finite simply connected complexes with that same first counting-hard dimension. Lifting counts over constant base maps are polynomial-time computable in these dimensions. The hardness comes from variation over the base.

### The relative count and its arithmetic

In the normalized cochain model for \(K\), the \(K\)-coordinate is a degree-two cocycle. Extend the prescribed cocycle on \(A\) by solving a finite-field coboundary equation. If that is impossible then the count is zero. Otherwise fix one extension of class \(w\), and let the parameter \(u\) vary in \(H^2(X,A;\mathbb F_p)\). Each such parameter describes one homotopy class of \(K\)-coordinates relative to the prescription. The obstruction for the second stage, with the original nullhomotopy prescription retained, is
\[
 o(u)=o(0)+g^*a\smile
    \sum_{j=1}^{h}\binom{h}{j}w^{h-j}u^j
 \quad\in H^N(X,A;\mathbb F_p).
\]
This identity is relative, even if the absolute image of a relative parameter vanishes. Model addition in the universal pair
\((B\times K\times K,B\times K\times\{0\})\). The difference of the two evaluated classifying maps is zero with its constant trivialization on the subspace. Projection splits restriction, so the relative class is determined by its absolute image there, which is its binomial expansion. Pullback to \((X,A)\) gives the formula. The two obstruction calculations use the same marked nullhomotopy, so it cancels in their difference.

For any parameter with \(o(u)=0\), the vertical classes of lifts over a representative \(K\)-coordinate form a torsor under \(H^{N-1}(X,A;\mathbb F_p)\). The full classes over that component of the lower mapping space are the orbits under its fundamental group \(H^1(X,A;\mathbb F_p)\). This follows by path lifting in the mapping-space fibration. The action is translation by the slant of the evaluated classifying map along a lower-stage loop. On the cylinder closed to \(X\times S^1\), a loop with coordinate \(v\in H^1(X,A;\mathbb F_p)\) is represented by adding \(v\smile t\), with \(t\) the circle generator. The relative difference calculation applies to this loop, with its boundary fixed. Since \((v\smile t)^2=0\), the translation map is
\[
 L_u(v)=h\,g^*a\smile (w+\bar u)^{h-1}\smile v,
\]
where \(\bar u\) is the image of \(u\) in absolute cohomology. Thus the exact count is
\[
 \sum_{o(u)=0}
 p^{\dim H^{N-1}(X,A;\mathbb F_p)-\operatorname{rank}L_u}.
\]
The obstruction test and the rank calculation run in polynomial time using cup products and Gaussian elimination. The fixed classifying map is represented by fixed cochain formulas for the base cocycles and cup powers. To count in \(\#P\), guess the coordinates of \(u\) in a deterministic relative cohomology basis. Reject if its obstruction does not vanish. Otherwise guess a tuple of the indicated dimension over \(\mathbb F_p\). Reject invalid binary encodings. This has one branch per member of the quotient torsor.

If \(\dim X\le N-2\), both the obstruction and the upper group vanish, and the count is computed from the lower affine space. If \(p\mid h\), the loop translation is zero. For \(\dim X\le N-1\) every lower parameter lifts and contributes the same known upper factor. If \(h\) is a power of \(p\), the obstruction difference is \(u\mapsto g^*a\smile u^h\), an \(\mathbb F_p\)-linear map on relative cohomology by Frobenius. Evaluate it on a basis and count solutions to its affine equation. The upper factor is again constant. This proves the polynomial-time conclusions, with arbitrary prescriptions. If the base map is constant, both pulled-back sphere classes are zero, and the same formula is an affine count with zero loop translation. In dimension \(N-1\) the existence test in every case is just the initial degree-two affine equation, since the top obstruction group vanishes.

### Counting hardness in dimension \(N-1\) when \(p\nmid h\)

For an input graph \(G\), start with a wedge of vertex spheres \(S^2_v\). For each edge \(ij\) attach a copy of \(S^1\times\mathbb CP^{h-1}\) along \(\{*\}\times\mathbb CP^1\), mapping that two-sphere to the difference of the two vertex inclusions into the wedge. Use a mapping cylinder for this attachment. Call the resulting complex \(Z\), and take \(X=S^r\times Z\) with base map given by the projection onto \(S^r\) and the constant map to \(S^N\). The dimensions are at most \(2h-1\) for \(Z\) and \(N-1\) for \(X\).

Restriction of \(H^2(Z;\mathbb F_p)\) to the vertex wedge gives an isomorphism. In fact, degree two on each whole block restricts isomorphically to its attaching sphere, while the sphere has degree-one cohomology zero. The cohomology sequence for the homotopy pushout then identifies the degree-two class on a block with \((u_i-u_j)z\), where \(z\) is the projective-space generator and \(u_i,u_j\) are the vertex labels. Degree-one cohomology has one private coordinate for each circle. Degree \(2h-1\) has one coordinate for each block fundamental class. This follows from the same pushout sequence, since the degree \(2h-2\) cohomology of the blocks surjects onto that of the attaching spheres. The only case with a nonzero target in this last assertion is \(h=2\), and there the projective generator gives the surjection.

Since \(r\ge3\), passage to \(S^r\times Z\) does not change degrees one and two. Degree \(N-1\) consists exactly of the top coordinates of the blocks multiplied by the sphere generator. The lower-stage loop on the private circle of \(ij\) maps to the corresponding upper coordinate multiplied by \(h(u_i-u_j)^{h-1}\). This follows by evaluating the product of \(z^{h-1}\), the private circle class, and the sphere class on the block. The rank of the translation map is the number of edges with different endpoint labels. Therefore the count is precisely
\[
 \sum_{u\in\mathbb F_p^{V(G)}} p^{\#\{ij\in E(G):u_i=u_j\}}.
\]
This is the graph partition function of the positive symmetric matrix \(J+(p-1)I\), with \(J\) the \(p\)-by-\(p\) all-ones matrix. Its rank is \(p\), as it has eigenvalue \(p-1\) on the sum-zero space and eigenvalue \(2p-1\) on the constant line. Bulatov and Grohe's dichotomy for nonnegative symmetric matrices gives \(\#P\)-hardness. This includes \(p=2\). Parallel edges can be represented by separate private blocks. A graph loop contributes the known diagonal weight, also obtained by taking the zero attaching map to the vertex wedge.

### Counting hardness in dimension \(N\) when \(p\mid h\) and \(h\) is not a power of \(p\)

Choose positive integers \(b,e\) with \(b+e=h\) and \(\binom{h}{b}\ne0\) in \(\mathbb F_p\). Such a choice exists because a non-pure-power \(h\) has a nonzero base-\(p\) digit for which one can subtract a power of \(p\) and leave a positive remainder. In \((1+T)^h\) over \(\mathbb F_p\), the coefficient of that power is the chosen digit, by factoring into the digit powers of the polynomials \(1+T^{p^s}\).

Use the same vertex spheres. For each edge glue a copy of \(\mathbb CP^b\times\mathbb CP^e\) along the wedge of the two axes \(\mathbb CP^1\), identifying the axes with the endpoint spheres. Let \(X=S^r\times Z\) with the same base map as before. The low-degree pushout sequence again gives one freely chosen degree-two coordinate per vertex. The complex \(Z\) has an even-cell model, since the wedge axes embed in the product with their usual CW structures and the gluing maps are cellular. Degree \(2h\) has one coordinate per edge block. Degree \(N-1\) on \(X\) is zero, because \(r\ge3\) and degree \(2h-1\) in \(Z\) is zero. The value of the obstruction on the top coordinate of edge \(ij\) is
\[
 \binom{h}{b}u_i^b u_j^e.
\]
The formula follows by expanding the restricted degree-two class on the product, since the only top monomial is the product of its two top powers. This obstruction vanishes exactly when one endpoint label is zero. Each allowed labelling contributes one homotopy class because the upper group vanishes.

The output is the independent-set polynomial of \(G\) evaluated at activity \(p-1\). To recover the unweighted independent-set count, replace each vertex by \(t\) nonadjacent twins and replace an edge by all edges between the corresponding twin sets. A nonempty choice among the twins of a selected vertex has total weight \(p^t-1\). A count on the new graph therefore evaluates the original independent-set polynomial at \(p^t-1\). For an \(n\)-vertex graph, the values for \(1\le t\le n+1\) determine the polynomial by rational interpolation and hence its value at one. The graphs and arithmetic have polynomial size. Counting independent sets is \(\#P\)-complete.

### Finite maps and dimension control

All the source blocks and attaching maps are fixed finite CW templates for the selected \(p,h,r\). Use fixed simplicial models for them and for the sphere maps, and use simplicial mapping cylinders for the difference attachments. Their dimensions are bounded by the dimensions claimed above. Simplicial products with the fixed sphere preserve the sum of dimensions, and the number of cells is polynomial in the graph size. The base map is the indicated projection followed by a fixed inclusion.

The two-stage total space \(Y\) has a simply connected finite-type CW model. Use its \((N+2)\)-skeleton \(E\), replace it by a finite simplicial complex up to homotopy, and compose its comparison map with \(Y\to B\). A simplicial representative into the fixed base can be chosen after a fixed subdivision. The comparison over \(B\) induces equal counts in all dimensions through \(N\), including with an actual marking into \(E\). Replace the maps by fibrations and apply the connectivity of \(E\to Y\) first on \((X,A)\) for surjectivity and then on \((X\times I,X\times\partial I\cup A\times I)\) for injectivity. This also makes the fixed maps valid in the usual finite input convention. Extra stages of this finite approximation can affect higher-dimensional counts. For the power-of-\(p\) case the polynomial-time claim in every dimension concerns the two-stage fibration itself.

### The cutoff for an arbitrary single-variable cup polynomial

More generally fix a finite simply connected base \(B\), an obstruction degree \(N\ge4\), and
\[
 \kappa=\sum_{j=0}^{\lfloor N/2\rfloor}a_j\smile x^j,
 \qquad a_j\in H^{N-2j}(B;\mathbb F_p).
\]
There is a sharp classification for every such fixed map.

1. If \(a_h\ne0\) for some \(h\ge2\) with \(p\nmid h\), the first \(\#P\)-complete dimension is \(N-1\).
2. Otherwise, if \(a_h\ne0\) for some \(h\ge2\) that is not a power of \(p\), the first \(\#P\)-complete dimension is \(N\).
3. If every nonconstant exponent with nonzero coefficient is a power of \(p\), counting is polynomial-time in all dimensions of the two-stage fibration.

The relative obstruction and loop translation formulas extend term by term. The derivative of the \(j\)-th term is \(j\,g^*a_j\smile (w+\bar u)^{j-1}\smile v\). Through dimension \(N-2\) the upper groups vanish. If the first condition fails, the derivative is independent of \(u\), since the only surviving variable term of the derivative comes from \(j=1\). This gives a constant contribution per lower class and hence polynomial time through dimension \(N-1\). In the third case all obstruction differences are linear by Frobenius, so Gaussian elimination counts the compatible lower parameters in every dimension. The derivative is again independent of \(u\). The canonical-cocycle and quotient-rank calculation gives \(\#P\) membership in both hard cases.

To obtain the lower bounds in the first two cases, choose an exponent \(h\) as in the relevant condition and put \(r=N-2h\). For \(r>0\) take \(T=B^{(r)}\), so \(a_h|_T\ne0\). A simply connected base has no nonzero degree-one coefficient, so here \(r\ge2\) and \(H^1(T;\mathbb F_p)=0\). For \(r=0\) take one vertex, which also detects \(a_h\). Use \((X,A)=(T\times Z,T\times\{*\})\), with projection to \(T\) followed by its inclusion into \(B\), and prescribe the zero degree-two coordinate on \(A\). Its nullhomotopy exists since \(\dim T=r<N-1\). For this base map the constant term vanishes, and every term with \(j<h\) vanishes by its base coefficient degree. Terms with \(j>h\) vanish on the relevant classes by their degree on \(Z\), since the degree-two classes and their degree-one loop directions come from \(Z\) by the relative Künneth formula. Thus the reductions use precisely the term with exponent \(h\).

In the first hardness reduction every top coordinate of \(Z\) is tensored with \(H^r(T;\mathbb F_p)\). The rank contribution of an edge with distinct labels is still one, since the nonzero vector \(a_h|_T\) spans its translation image. Thus the output differs from the prior partition function by the known factor \(p^{(\dim H^r(T;\mathbb F_p)-1)|E(G)|}\). In the second reduction each obstruction coordinate is multiplied by the same nonzero class, so its zero test is unchanged. Degree \(N-1\) is the tensor product of \(H^{r-1}(T;\mathbb F_p)\) with the top cohomology of \(Z\), giving the known common factor \(p^{\dim H^{r-1}(T;\mathbb F_p)|E(G)|}\) in the independent-set calculation. When \(r=0\) the negative-degree group is zero. The base track and the marking are fixed data pulled back from \(T\). The finite total-space approximation gives the same finite cutoffs as before.

### Comparison with the integral Mal’cev cutoff

For the polynomial family, the relevant integral Mal’cev operation exists at all stages of degree at most \(N-2\), since the only coordinate is then the abelian degree-two coordinate over \(B\). At stage \(N-1\), it exists exactly when every positive exponent with nonzero coefficient is a power of \(p\).

For necessity, if a ternary operation exists, it pulls the degree-two coordinate back to \(x_1-x_2+x_3\) in mod-\(p\) cohomology. Indeed degree two on the triple fibre product agrees with that of \(B\times K^3\), and the two identities force the three coefficients and the base summand. In degree \(N\) the kernel of pullback from \(B\times K^3\) to the triple fibre product is spanned by the transgressions \(\kappa(x_1),\kappa(x_2),\kappa(x_3)\). This follows from the first positive cohomology degree \(N-1\) of the fibre \(K(\mathbb F_p,N-1)^3\). All these transgressions have only pure powers of a single coordinate. If \(a_h\ne0\) and \(h\) is not a power of \(p\), the expansion of \(\kappa(x_1-x_2+x_3)\) has a nonzero mixed term \(\binom{h}{b}a_h x_1^b x_3^{h-b}\), for a \(b\) chosen as above. The powers of \(x\) are nonzero by pulling back along the reduction map \(\mathbb CP^\infty=K(\mathbb Z,2)\to K(\mathbb F_p,2)\). The mixed term lives in a different Künneth summand from every pure term. It survives in the quotient by the transgressions, contradicting that a ternary operation would pull the zero class \(\kappa(x)\) on \(Y\) back to it.

For sufficiency, suppose every positive exponent is a power of \(p\). Alternating addition of the three lower coordinates makes the evaluated \(\kappa\) equal to the alternating sum of its evaluations in cohomology. The cocycle discrepancy is zero on both partial diagonals. Its class vanishes relative to their union as well. To see this, write \(D_{12},D_{23}\) for the partial diagonals in \(B\times K^3\), and let \(D_0\) be the full diagonal. Each partial diagonal retracts onto \(D_0\), so cohomology of their union is the pullback of their cohomologies over that of \(D_0\), by Mayer–Vietoris. Ambient retractions to the partial diagonals send \((x,y,z)\) to \((y,y,z)\) and \((x,y,y)\). Each is the identity on its own diagonal and sends the other partial diagonal onto the full diagonal via its middle coordinate. Combining pullbacks along these two retractions and subtracting the pullback via \((x,y,z)\mapsto(y,y,y)\) gives a lift of every compatible pair. Hence restriction to the union is surjective, so relative cohomology injects into absolute cohomology. Choose a primitive of the discrepancy relative to that union. The upper-stage map is alternating addition of the three nullhomotopy cochains plus the primitive pulled back to the lower coordinates. Its differential is the required evaluated cocycle, and the primitive vanishes on the prescribed partial diagonals. This defines an integral Mal’cev operation.

Thus two maps can have the same first failed integral stage \(N-1\) and different first counting-hard dimensions. For instance in characteristic two take exponents three and six, with corresponding positive twisting degrees chosen so both obstruction degrees equal the same \(N\ge15\). The first map is counting-hard in dimension \(N-1\), and the second in dimension \(N\). The second map has polynomial-time exact counting at the first failed stage itself.

#### References

- Grohe and Thurley, [Counting homomorphisms and partition functions, Theorem 3.2 of Bulatov and Grohe](https://arxiv.org/abs/1104.0185).
- Dyer and Greenhill, [The complexity of counting graph homomorphisms](https://onlinelibrary.wiley.com/doi/abs/10.1002/1098-2418%28200010/12%2917%3A3/4%3C260%3A%3AAID-RSA5%3E3.0.CO%3B2-W).
- Čadek, Krčál and Vokřínek, [Algorithmic solvability of the lifting-extension problem](https://arxiv.org/abs/1307.6444).

The Lean theorem below checks the finite cardinality identity used in the translation argument. The topology and complexity classification are given by the written proof.
-/

theorem count_equal_under_translation {S T : Type*} [Fintype S] [DecidableEq T]
    (q : S → T) (e : S ≃ S) {a b : T}
    (h : ∀ s, q (e s) = b ↔ q s = a) :
    Fintype.card {s : S // q s = a} = Fintype.card {s : S // q s = b} := by
  apply Fintype.card_congr
  refine
    { toFun := fun s => ⟨e s.1, (h s.1).mpr s.2⟩
      invFun := fun s => ⟨e.symm s.1, (h (e.symm s.1)).mp (by simpa using s.2)⟩
      left_inv := ?_
      right_inv := ?_ }
  · intro s
    apply Subtype.ext
    exact e.symm_apply_apply s.1
  · intro s
    apply Subtype.ext
    exact e.apply_symm_apply s.1
