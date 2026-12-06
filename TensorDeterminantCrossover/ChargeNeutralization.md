# Determinants under shared-label stabilization and transpose cancellation

Work over a finite field \(k=\mathbb F_q\). All proofs here are written mathematics. The determinant statements are unconditional. The algorithmic conclusions concern the stated structural source families. The OpenAI connected-sum manuscript supplied the stabilization question. The proofs below use finite-field module theory and tensor systems.

A tensor, with one mode designated as the label mode, is written \(M:Z\to\operatorname{Hom}(X,Y)\). Transporters satisfy \(M_S(hz)=Q M_T(z)P^{-1}\). The map of the first raw matrix mode is \(P^{-T}\), and that of the second is \(Q\). In particular the ratio of the two raw determinants, second divided by first, equals \(\det P\det Q\). All three determinants being one is independent of these dual conventions. A strict isomorphism has \(h=I_Z\).

## 1. Exact stabilization law

The September 14 coprime matrix-amplification proof established the single-exponent coprime cancellation and the fixed-label determinant fiber. The all-exponent statement below also compares two arbitrary exponents.

For a positive integer \(a\), let \(T^{[a]}\) be the direct sum of \(a\) copies on the two matrix modes, retaining one common moving label space. Ordinary \(T^{[a]}\) and \(S^{[a]}\) have exactly the same admissible label maps as \(T\) and \(S\). Indeed for each \(h\), its pullback on slice tuples preserves the Krull–Schmidt decomposition and multiplies all strict multiplicities by \(a\). Equality after multiplication is equivalent to equality before multiplication.

Write \(D=(k^\times)^2\) in the two matrix determinant coordinates and \(K=\det(\operatorname{Aut}_{\mathrm{strict}}T)\le D\). Then \(K\) is unchanged by every positive stabilization. To see this, let \(E\) be the strict endomorphism algebra. The stabilized algebra is \(M_a(E)\), and the radical quotient changes each factor \(M_b(F)\) to \(M_{ab}(F)\) for a finite extension \(F/k\). On a role, the radical contributes determinant one. The semisimple determinant of a unit in a simple factor is \(\operatorname{Norm}_{F/k}(\det u)\) raised to the multiplicity of the natural simple on the role's radical layers. Stabilization multiplies the layer dimensions and the natural simple dimensions by \(a\), so it preserves each exponent. The norms are onto and quotient units lift. Thus the two-coordinate norm-power image stays exactly \(K\). Equivalently, the kernel comes from \(1+\operatorname{rad}(E)\), whose elements act unipotently. [Ivanyos and Qiao, effective radical and semisimple quotient](https://arxiv.org/html/1708.03495#Thmtheorem18)

Suppose some ordinary transporter has \(\det h=1\). Its two determinants define a coset \(xB\) in \(G=D/K\), where \(B\) is the image in \(G\) of the stabilizers with \(\det h=1\). For each such \(h\), repeating a strict lift raises both determinants to the \(a\)-th power, and its other strict lifts differ by \(K\) after stabilization. Consequently
\[
T^{[a]}\cong_{\mathrm{SL}}S^{[a]}
\quad\Longleftrightarrow\quad
x^a\in B^a
\quad\Longleftrightarrow\quad x\in B\,G[a].
\]
Here \(G[a]\) denotes the elements annihilated by the \(a\)-th power. If there is no admissible label map of determinant one, every special-linear stabilized comparison rejects.

In particular, two coprime positive stabilizations are jointly equivalent to the original special-linear comparison. If both accept, \(xB\in G/B\) has order dividing both exponents, so \(x\in B\). Conversely a special-linear transporter repeats to a special-linear transporter. Taking \(a=q-1\) erases the two matrix constraints exactly and leaves the single label determinant constraint. More generally a multiple of the prime-to-\(\ell\) part of \(q-1\) coprime to \(\ell\) erases exactly the prime-to-\(\ell\) matrix coordinates. Any fixed \(a\), or any \(a\) polynomially bounded in the input length, yields a polynomial-size dense output. The exact formula gives the comparison for every finite field and every \(a\).

A useful basis fact holds independently of this stabilization. Reordering whole strict blocks in the two matrix modes changes the determinant pair by an element of \(K\). For a swap let \(u,v\in\mathbb F_2^2\) be the respective dimension parity vectors. Its signs have vector \((u_1v_1,u_2v_2)\). This vector lies in the span of \(u,v\), by the three cases where one is zero, they are equal, or they are independent. The generators \(u,v\) are the determinants of minus the identity on the corresponding strict summands. Every block permutation is a product of swaps. In characteristic two, the signs are one.

## 2. Canceling transpose pairs for odd-order characters

Fix an odd divisor \(e>1\) of \(q-1\), put \(w=(q-1)/e\), and take the character
\[
\chi(P,Q)=(\det P\det Q)^w\in\mu_e.
\]
Assume \(\chi\) is trivial on the strict stabilizer of the source \(T\). This is checkable at a fixed field. In the matching semisimple factor, add the multiplicities of its natural simple on the two roles' radical layers. The condition is that each sum is divisible by \(e\), by the norm-power formula in Section 1. An ordinary transporter identifies the strict stabilizers, so this condition transfers to the target.

Write \(M^\vee(z)=M(z)^T\) between the dual role spaces. On a forward strict isomorphism its maps are \(P^\vee=Q^{-T}\), \(Q^\vee=P^{-T}\), so \(\chi\) is inverted. The same relations apply to transporters over a moving label \(h\). Pullback on \(Z\) commutes with this transpose operation.

Compute the strict indecomposable types and multiplicities. Form a tuple \(D_T\) by retaining all self-dual types, and for each distinct dual pair retaining the smaller multiplicity of each member. Thus \(D_T\) is strictly isomorphic to \(D_T^\vee\). For every remaining type subtract the largest multiple of \(e\) from its multiplicity to form \(R_T\). Call the blocks subtracted at this step \(E_T\). All these selections depend only on the type multiplicities, and all transports with any admissible label map match the decompositions \(D_T,R_T,E_T\) in the source and target. Choose identical frames on all copies of each type by strict isomorphisms. Fix chosen strict duality maps \(b_T:D_T\to D_T^\vee\) and \(b_S:D_S\to D_S^\vee\).

For any \(D_T\)-to-\(D_S\) transporter \(u\) over \(h\), the map \(b_S^{-1}u^\vee b_T\) is another transporter over \(h\). Their ratio is a strict automorphism of \(D_T\), extending by the identity to the full original tuple. Hence
\[
\chi(u)^2=\chi(b_T)\chi(b_S)^{-1}.
\]
Squaring is a bijection in \(\mu_e\). Thus this entire part contributes one scalar derived from the endpoints, regardless of label transport. Every \(E_T\) multiplicity is divisible by \(e\), so using a common local map on its repeated copies makes its contribution one. Any different choice of strict lifts has the same \(\chi\), since it differs by a strict automorphism of the full tuple. Changes in block order have trivial \(\chi\), either by Section 1 or the odd order of \(\mu_e\).

Let \(j\) be the inverse of \(2\bmod e\). In the original matrix coordinates let \(F^X_T,F^Y_T\) have columns the decomposed frames, and set
\[
c_T=(\det F^X_T\det F^Y_T)^w\chi(b_T)^{-j}
\]
and analogously for \(S\). For every full transporter over \(h\), and any transporter \(r\) of the reduced tuples over that same \(h\), one has the exact calibration
\[
\chi(P,Q)=\frac{c_S}{c_T}\chi(r).
\]
For the assertion about any \(r\), compare it with a blockwise replacement of the full transporter after restricting. Their ratio on \(R_T\) extends by the identity, so it has trivial \(\chi\). This handles repeated types in the reduced tuple without synchronizing their bases with any full transporter.

At a fixed finite field, the strict decomposition and duality maps can be found in deterministic polynomial time. Compute the strict endomorphism algebra by linear equations, take its split semisimple quotient, lift primitive idempotents in successive complementary corners and use their image spaces. Equal types give the blocks from a common matrix factor. To obtain an explicit strict isomorphism between isomorphic tuples, work in the strict endomorphism algebra of their direct sum. The summand idempotents have equal rank in each quotient factor. Lift mutually inverse corner maps and correct their compositions by inverse corner units. This also tests which types are dual. An idempotent lifting itself can be obtained by taking a sufficiently large characteristic power of a lift in the corner, since its idempotence error is nilpotent and commutes with it. [Ivanyos and Qiao, Theorem 18](https://arxiv.org/html/1708.03495#Thmtheorem18)

**Same-field reduction for one ratio.** Suppose the total matrix-mode dimension of \(R_T\) is at most \(C\log L\), with fixed \(C\) and dense input length \(L\). At a fixed finite field, one ordinary TI instance decides whether \(T,S\) admit a transporter with \(\chi=1\).

Include the original tuple and \(R_T\) as two relations in a tensor system, with shared \(Z\) and otherwise independent role spaces. Use the exterior algebra of each reduced matrix role, with its product and inclusion of degree one. Any isomorphism of the resulting algebras acting as the matrix map in degree one must act by the corresponding determinant on the top line, whose inclusion is also specified. A fixed number of one-dimensional multiplication maps combines the two determinants with exponent \(w\). Mark \(c_T^{-1}\) on the resulting line at the source and \(c_S^{-1}\) at the target. The marked-line condition is exactly \(\chi(r)=c_T/c_S\). Thus the original relation guarantees a genuine full transporter, and the calibration guarantees its required ratio. Conversely, a full transporter with this ratio extends by any matching reduced transporter over its label map and the induced exterior maps. Incompatible invariant formats on the target side give a fixed no instance. The exterior algebras have dimension at most \(2^{C\log L}\), and at a fixed field the number of tensor-system relations is constant, so the ordinary same-field compiler is polynomial. If the reduced tuple has zero matrix-mode dimension, the answer is simply ordinary TI together with equality of the two endpoint calibrations. [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4)

As an unbounded example, let \(M\) be the whole alternating matrix pencil on \(k^n\), with \(n\ge3\) odd and divisible by \(e\). Its strict endomorphisms are simultaneous scalar matrices. Indeed the slice \(E_{ij}-E_{ji}\) annihilates \(e_\ell\) for \(\ell\notin\{i,j\}\), so \(Q(E_{ij}-E_{ji})=(E_{ij}-E_{ji})P\) makes \(P\) diagonal. Evaluating the same relation on \(e_i\) gives \(Qe_j=P_{ii}e_j\) for every \(i\ne j\). Since \(n\ge3\), all the diagonal entries coincide. The tuple is therefore strict indecomposable. It is self-dual via negating one matrix role, its reduced tuple is zero, and \(e\mid n\) implies that \(\chi\) kills every strict automorphism. All three dimensions grow and the determinant polynomial in this pair is identically zero. A raw determinant change of nontrivial \(\chi\) on one mode gives an ordinary yes instance rejected by the ratio test.

## 3. A sufficient condition for full special-linear comparison

For determinant coordinates \((d_1,d_2,d_3)\) in the raw modes, apply Section 2 to the first and second modes and to the first and third modes. Require the two strict-triviality hypotheses and the two logarithmic bounds. These tests decide the equations \((d_1/d_2)^w=1\) and \((d_1/d_3)^w=1\) on the ordinary transporter coset. The choice of inverse ratio in Section 2 is immaterial for an equality to one.

As a third observer use the known power-pencil condition on modes two and three. Require their square contraction determinant to be nonzero and equal to \(a_TF_T^e\) as a polynomial over \(k\). The class of \(a_T\) modulo \(e\)-th powers is intrinsic in raw coordinates and its transformed ratio is the class of \(d_2d_3\). In an extension of degree coprime to \(e\) with size larger than twice the degree, sample a nonzero evaluation. Norming that value and inverting the extension degree modulo \(e\) recovers the coefficient class. This takes expected polynomial time with a polynomial extension degree at fixed \(k\). Query ordinary TI first so the source promise transfers to the target before evaluating it. If nonzero evaluations in the base field are available from a deterministic polynomial procedure, direct evaluation gives a deterministic reduction. This uses the earlier power-pencil observation.

Enforce the two ratios on one transporter by using one tensor system with a single full transporter and both reduced tuples. The first reduced tuple shares the first pair's label mode with this full transporter, and the second reduced tuple shares the second pair's label mode. A full transporter whose ratios are both one extends to this joint system, and each joint system transporter obeys both ratios by the two calibration formulas. The power-pencil product is constant on the ordinary coset by the endpoint observation. Once its test passes, the three equations give
\[
d_1^w=d_2^w=d_3^w,\qquad (d_1^w)^2=1.
\]
The order \(e\) is odd, so all three powered determinants equal one. For \(q\) even and \(e=q-1\), this is precisely the full special-linear comparison. The result uses at most two ordinary same-field TI decisions with Las Vegas overhead, or one ordinary query with deterministic endpoint product observation on both inputs. For general \(q\) it tests the stated odd quotient of all three determinants, with the same structural hypotheses.

As a scale check, let \(T\) be the matrix multiplication tensor on square \(t\times t\) matrices with \(q-1\mid t\) over a fixed even field. Every contraction pencil has determinant \(\det(Z)^t\), up to a coordinate constant. In each pair it consists of \(t\) identical copies of the natural matrix-label representation, with strict algebra \(M_t(k)\). The two role determinant exponents are both \(t\), so the source conditions hold and both residual tuples are zero. The example has mode dimensions \(t^2\). The sufficient condition also applies whenever the two residuals are logarithmic and the indicated third pencil is a power, without a matrix multiplication presentation.

The earlier ternary transpose-cancellation proof removes parity-even repeated blocks and uses a single reduced marked subspace to leave two signs. The known normalized power-pencil observation computes a product character. Here the duality square identity handles odd-order ratio characters even when the first and second strict determinant images separately have nontrivial values, while the shared-label auxiliary tuple removes the need to match marked primitive copies. The hybrid result uses two such ratios and one power-pencil product, with a joint transporter enforced explicitly. The corresponding period and extension results in the project concern Frobenius or restriction of scalars, whereas Section 1 uses repeated strict modules over the original field. [Earlier ternary cancellation](https://github.com/Dugongue/MathProofs/blob/35f602069fddca016f0c685c1dfc8ad25d8b7b3e/WideTensorDeterminantCancellation/Results.md) · [Prior period and descent results](https://github.com/Dugongue/MathProofs/blob/35f602069fddca016f0c685c1dfc8ad25d8b7b3e/TISLAtlasClosure/DescentClosure.md)

## 4. Arbitrary character order and a direct full comparison

The transpose pairing extends to any divisor \(e>1\) of \(q-1\) with the same \(\chi\) and the same hypothesis on the full strict stabilizer. For distinct dual types, pair equal multiplicities exactly. Choose matching frames on each pair so that its second tuple is the actual transpose of the first. For each admissible label map, the first representative maps to either member of the corresponding target pair. Choose a local map for it. Its transpose-dual is a local map on the second representative and has inverse \(\chi\). The contributions cancel, including when the label map swaps the two types. Section 1 removes the reordering signs. Frame determinant ratios are again included in the endpoint calibration.

For self-dual types at even \(e\), retain an additional hypothesis on the ones to be removed. A removable self-dual type has first matrix coordinate character \((\det P)^w=1\) on its strict stabilizer. This is invariant under label pullback and follows from explicit multiplicity divisibility in each strict quotient factor. If \(u=(P,Q)\) maps such a self-dual collection over \(h\), compare its first matrix coordinate with that of \(b_S^{-1}u^\vee b_T\). The ratio on the first coordinate has \(w\)-th power one, so
\[
\chi(u)=
\left(\frac{\det (b_T)_X}{\det (b_S)_X}\right)^w .
\]
The same property holds on any direct sum of the removable self-dual types. Indeed multiplicities in their strict quotient factors on the first role satisfy the same divisibility, independently of repeated copies. Keep the other self-dual types in the remainder and reduce their multiplicities modulo \(e\). Thus arbitrary-order characters admit exactly the same polynomial-size ratio test whenever this revised remainder is logarithmic. At odd \(e\), the square identity of Section 2 removes every self-dual type, which gives the smaller remainder available in that case.

Use these ratio tests with \(e=q-1\) at any fixed finite field \(q>2\). If the reduced tuples in the first two orientations have logarithmic total matrix dimension and at least one original mode has logarithmic dimension, adjoin that original mode's exterior algebra, with its top basis vector marked, to the joint tensor system. The two ratios force the three determinants to agree, and the exterior mark makes their common value one. Accordingly there is a deterministic one-instance same-field reduction of full special-linear comparison on this source family. These hypotheses allow two modes to grow without a bound. For \(q=2\), ordinary TI already equals special-linear TI.

An alternative for odd \(q\) uses the power-pencil product of Section 3 and a known source automorphism of determinant triple \((-1,-1,-1)\). The product and joint ratio tests leave determinant triples \((1,1,1)\) and \((-1,-1,-1)\). Composing with the given source automorphism corrects the latter triple. This gives the same full reduction with the stated product-observer runtime, with no logarithmic bound on an original mode.
