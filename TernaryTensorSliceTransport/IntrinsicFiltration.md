# Slice search through an intrinsic filtration

Work over \(\mathbb F_3\) with dense three-tensors. Write a tensor as \(A:W\to \operatorname{Hom}(V,U)\). An ordinary transporter to \(B\) is a triple \((P,Q,h)\) of invertible maps satisfying \(P A(w)=B(hw)Q\). The special-linear test requires all three determinants to be \(+1\). We encode determinants \(\pm1\) as bits in \(\mathbb F_2\). On the slice dual, use \(g=h^{-*}\), which has the same determinant bit as \(h\).

**Theorem.** Suppose a polynomial-time isomorphism-equivariant rule constructs a filtration
\[
0=R_0\subsetneq R_1\subsetneq\cdots\subsetneq R_\ell=S\subseteq W^*
\]
of the active slice dual \(S\), together with a polynomial-size explicit set of vectors \(L_i\subseteq R_i/R_{i-1}\) spanning that quotient for each \(i\). Here equivariance means that every ordinary transporter identifies the respective filtrations and takes each anchor set onto its counterpart. Then deterministic polynomial time with an oracle for ordinary ternary TI computes the exact three-bit determinant profile, constructs a transporter for each attainable profile element, and counts its transporters exactly. All queries are ordinary three-tensor comparisons over \(\mathbb F_3\) on polynomial-size tensors. This applies in particular to the recognizable class defined by the indecomposable-block rule in Section 5.

The algorithm works on arbitrary rectangular slices. It can return a signed transporter directly, including the slice map that attains it. The result is an adaptive oracle reduction, with a polynomial bound on both the number and size of ordinary TI calls.

## 1. Ordinary queries with quotient pins

For each comparison, prescribe any ordered list of matched quotient subspaces \(D_j\subseteq W_A^*,D'_j\subseteq W_B^*\) of equal dimensions. Also prescribe an ordered list of source and target vectors in corresponding quotients. There is a single polynomial-size ordinary TI pair whose YES precisely means some original ordinary transporter has \(g(D_j)=D'_j\) and sends every pinned quotient vector as prescribed.

On either side take \(E=\bigoplus_j W^*/D_j\), and let \(C\) be a label space of dimension the number of quotients with named basis \(e_j\). Encode all quotient maps in one order-three tensor,
\[
\Psi:C\otimes W^*\longrightarrow E,\qquad
\Psi(e_j,w)=\iota_j(w\bmod D_j).
\]
To force the identity on \(C\), add the nilpotent shift \(J(e_j)=e_{j+1}\) (and \(J(e_{\dim C})=0\)) and the pinned vector \(e_1\). A map preserving both fixes the entire basis. Every map preserving \(\Psi\) must send \(D_j\) to \(D'_j\), since that is the kernel of the \(j\)-th evaluation. It acts on each summand of \(E\) by exactly the induced quotient map, since each evaluation is onto that summand. Conversely an original transporter respecting the subspaces uniquely induces these maps of \(E\). To pin an ordered list of vectors, put them in a single linear map from another label space with the same shift and first-vector convention into \(E\). The list can be empty, in which case this map and its marker data are omitted.

Together with the original order-three tensor, these are a constant number of tensors of order at most three. The quotient-label basis can be large without changing the number of tensor components. Choose quotient bases by linear algebra. The [tensor-system compiler, Theorem 4.1 of Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/html/2306.03135v2#S4), gives a polynomial-size ordinary TI instance over the same field. This use of the compiler requires only its decision guarantee. All witness recovery below takes place in the original roles.

## 2. The graded action and its lifts

Use the subspaces \(D_j=R_{j-1}\) as quotient labels and regard \(L_j\) as lying in the corresponding \(W^*/R_{j-1}\). First test the ordinary comparison. If it is negative, the determinant profile is empty. On a positive pair the dimensions and the sizes of the colored anchor sets must match. Select an ordered source basis of each quotient from \(L_j\). Since every transporter takes \(L_j\) onto the corresponding target set, find a feasible image for each source basis vector by trying all the appropriate target vectors and asking the ordinary pin query with all previous images retained. Another YES always exists while the previous query is positive. All these pins determine the associated graded action.

We can extend any feasible prescribed graded action to a concrete active slice map. Take a source basis of \(S\) adapted to its filtration, with lifts of the selected quotient bases, and process it in filtration order. If the current vector \(x\) is in layer \(i\), its image is already fixed modulo \(R'_{i-1}\). Each lower-layer source basis vector has by now been pinned to its actual image. These images form a target basis of \(R'_{i-1}\). Choose each coefficient of the displacement of \(g(x)\) in this basis by trying the three values. To test a prefix of coefficients, put into the oracle one additional pair of quotient labels for the spans of the remaining lower-layer basis tails, and pin \(x\) to the proposed representative modulo that tail. Earlier full-vector pins use quotient by zero. The tail subspaces are matched already by the earlier full pins. Thus the additional query imposes precisely the desired coefficient prefix, and there is again a feasible next value. Once this basis is fully pinned, the active map \(g|_S\) has been recovered.

Extend this active map to any ambient invertible dual map by choosing complementary bases. The matrix tuple \(B(h\cdot)\) depends only on \(g|_S\), since every entry of \(B\) lies in \(S_B\) and \(h^*|_{S_B}\) is the inverse of \(g|_{S_A}\). Hence every such extension of the feasible active map admits the same strict matrix comparison. Use constructive quiver module isomorphism for the parallel arrow tuple to obtain \(P,Q\). See [Chistov, Ivanyos and Karpinski, Theorem 2](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf).

For the source stabilizer, let \(G_{\rm gr}\) be its induced action on the associated graded space, and let \(G_{\rm act}\) be its action on \(S\). To generate \(G_{\rm gr}\), take the same chain fixing an ordered spanning list of graded basis vectors one by one. For each prefix fixed pointwise and each possible next image in the appropriate \(L_i\), ask the pin query. For every positive answer use the preceding search to obtain one source stabilizer lifting that choice. On the associated graded space these maps are transversals of the successive point stabilizers. They generate \(G_{\rm gr}\), since the final pointwise stabilizer fixes a basis of the graded space. The product of the successive feasible-image counts equals \(|G_{\rm gr}|\). All queries use explicit polynomial-size candidate lists.

## 3. The two kernels and all determinants

Let \(\mathcal H\) be the full ordinary source stabilizer. The kernel \(K_0\) of \(\mathcal H\to G_{\rm act}\) consists of the strict two-matrix automorphisms and arbitrary dual maps fixing \(S\) pointwise. These choices are independent. For \(s=\dim S,c=\dim W-s\), the dual maps have the block form
\[
  \begin{pmatrix} I_s & X\\0&D\end{pmatrix},
 \qquad X\in\mathbb F_3^{s\times c},\quad D\in\mathrm{GL}_c(3).
\]
Thus their exact number is \(3^{sc}|\mathrm{GL}_c(3)|\), and the attainable slice bit is arbitrary for \(c>0\) and zero for \(c=0\).

For the strict matrix stabilizer, take the unit group \(E_A^\times\) of the quiver endomorphism algebra, with radical \(J\) and
\[
 E_A/J=\prod_j M_{a_j}(\mathbb F_{3^{b_j}}).
\]
The strict unit count is \(3^{\dim J}\prod_j|\mathrm{GL}_{a_j}(3^{b_j})|\). At each matrix vertex, the determinant on a unit is the product of the field norms of its semisimple block determinants, with exponents the composition multiplicities of the vertex space as \(E_A\)-module. This follows by filtering by radical powers and taking determinants on each semisimple layer. The multiplicity at a vertex is the rank of a lifted primitive idempotent of that block on the vertex space divided by \(b_j\). Indeed an idempotent splits each radical filtration layer, and each simple copy of its block contributes precisely \(b_j\) to the rank. The radical and semisimple primitive idempotents are constructible by the fixed-field algorithms of [Chistov, Ivanyos and Karpinski, Section 4 and Proposition 11](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf). To lift a primitive idempotent, raise any representative \(a\) to a power \(3^r\) at least the radical nilpotence index. Since \(a^2-a\) lies in the radical, this power is idempotent.

For an explicit determinant lift of a generator, place a corner-field element of norm \(-1\) in the corresponding primitive idempotent corner and the identity elsewhere in the semisimple quotient. A norm-\(-1\) element can be found in \(\mathbb F_{3^{b_j}}\) by starting with \(-1\) and successively taking square roots until its order equals the full power of two dividing \(3^{b_j}-1\). All roots needed exist by cyclicity, and a final element of this order has norm \(-1\). To extract an existing root of a polynomial in this field, take the gcd with \(T^{3^{b_j}}-T\) by modular exponentiation. Filter that split factor by the three possible values of each coordinate functional \(\operatorname{Tr}_{\mathbb F_{3^{b_j}}/\mathbb F_3}(c T)\) indexed by a trace-dual basis. Nonempty factors remain testable by gcd at every step, and the full coordinate list specifies a root. The field operations and number of stages are polynomial. Any lift of the resulting semisimple unit is a unit of \(E_A\), since the radical is nilpotent. Its determinant bits are the corresponding column of vertex multiplicities modulo two and zero for the slice. These lifts and an unused-direction reflection if \(c>0\) give explicit generators of the determinant image \(D_0\subseteq\mathbb F_2^3\) of \(K_0\).

Let \(N=\ker(G_{\rm act}\to G_{\rm gr})\). It is a subgroup of the block-unitriangular group of the filtration and therefore a \(3\)-group. The determinant map of \(\mathcal H\) descends to a homomorphism
\[
G_{\rm act}\longrightarrow \mathbb F_2^3/D_0.
\]
Its restriction to \(N\) is trivial by coprime orders. Consequently the full determinant image \(D_{\mathcal H}\) is the span of \(D_0\) and of the determinant bits of lifted graded generators found in Section 2. The lift chosen for a given graded element can affect a determinant only within \(D_0\).

With one ordinary transporter \(\tau\) from Section 2 the complete profile is \(\det(\tau)+D_{\mathcal H}\) in bit notation. For a desired bit vector in that coset, solve a linear system with three rows for a product of the explicit source stabilizer generators whose bit is the correction. Compose with \(\tau\). This constructs an actual transporter of the prescribed determinant triple. In particular it supplies the sought slice map on signed YES instances.

## 4. Exact multiplicities

Compute \(|N|\) by applying the coefficient-prefix query of Section 2 to the source self-comparison. Fix the graded action to identity. Process the active basis in the same filtration order. Pin all already processed basis vectors to themselves and all earlier displacement coefficients of the current vector to zero. For the next coefficient let \(a_t\in\{1,3\}\) be the number of feasible ternary values, obtained by three ordinary queries.

At this step all elements in the current subgroup fix the lower layer pointwise. Hence on the current basis vector \(x\), the displacement \(g(x)-x\) is in the lower layer and adds under composition. The next coefficient is an additive homomorphism on the current subgroup, and imposing zero cuts out its kernel. Thus \(a_t\) is the index at this step. After every coefficient is fixed to zero all active basis vectors are fixed, so the remaining subgroup in \(G_{\rm act}\) is the identity. This proves \(|N|=\prod_t a_t\). Ambient freedom and strict matrix maps do not alter these feasibility tests, which are taken on the image \(G_{\rm act}\).

The total number of ordinary transporters on a positive pair is
\[
 |\mathcal H|=|G_{\rm gr}|\,|N|\,3^{sc}|\mathrm{GL}_c(3)|\,|E_A^\times|.
\]
Every attainable determinant triple occurs exactly \(|\mathcal H|/|D_{\mathcal H}|\) times. This is the size of a fiber of a group homomorphism translated by \(\tau\). The order and count integers have polynomial bit length because all witnesses are triples of finite-field matrices of the original format.

## 5. An explicit input-only filtration

The support \(S\) is the span of all entry linear forms of the pencil. Decompose the parallel-arrow quiver representation of \(A\) into strict indecomposables, namely with slice labels fixed, using constructive Krull–Schmidt decomposition [Chistov, Ivanyos and Karpinski, Theorem 5](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf). For each strict indecomposable, take the subspace \(D\subseteq W^*\) spanned by its own entry linear forms. This subspace is invariant under the two matrix changes of basis, and the collection of these subspaces is intrinsic by uniqueness of the multiset of strict indecomposable types. An ordinary slice transporter reparametrizes the arrows by a linear isomorphism. This is an equivalence of categories preserving indecomposables, and it takes each support \(D\) to \(gD\). Their total sum is \(S\).

Let \(M\) be the explicit dense length and fix \(C>0\), choosing the threshold \(d=\lfloor C\log_3(\max(2,M))\rfloor\). Start with \(R_0=0\). Replace \(R_i\) by
\[
R_{i+1}=R_i+\sum_{\dim((D+R_i)/R_i)\le d}D,
\]
whenever this grows. In the new layer take the union of all nonzero vectors in the qualifying projected subspaces as the anchor set. For fixed \(C\), each projected subspace has at most \(3^d\) points, so the list is polynomial. If the process stops with a residual quotient \(S/R_i\) of dimension at most \(d\), append \(S\) as a final layer and use all its nonzero quotient vectors as anchors. Reject the promise if either condition fails to reach all of \(S\). All tests are polynomial and equivariant, and every successive layer has a polynomial-size spanning anchor set. Zero-rank tensors have no active slice action and use only the kernel formula.

In particular the oracle algorithm covers active slice dimension \(O(\log M)\), even when the other two dimensions are unrestricted. It also covers cases in which no mode has logarithmic dimension. For example, with dual basis \(\{x_1,\dots,x_r,z_1,\dots,z_r\}\), take one strict scalar block supported on each line \(\langle x_i\rangle\), and for each \(j\) a strict block from a one-dimensional source to an \((r+1)\)-dimensional target whose one column has entries \(x_1,\dots,x_r,z_j\). The latter block is indecomposable: its endomorphisms are scalar because that column spans the entire target as the slice varies. All blocks have multiplicity one, the first anchor span has codimension \(r\), and the second round sees each remaining support as a line. The format is \((r^2+2r)\times 2r\times 2r\), so all mode dimensions grow. The individual block widths \(r+1\) exceed logarithmic bounds as \(r\) grows. Arbitrary independent base changes preserve these applicability facts.

The filtration criterion dispenses with a bound on all original block widths or any assumption that short relations among the supports span their full relation space. For a single strict indecomposable supported on all of a large active slice dual, the stated support rule may supply no proper first layer. The general ternary reduction is open; the positive claim here is decision, signed slice search and exact counting with ordinary TI calls under the displayed filtration criterion.
