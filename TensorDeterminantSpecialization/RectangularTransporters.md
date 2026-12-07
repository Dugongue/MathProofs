# Prescribed determinants for rectangular multiplication sums

Fix a prime \(p\). Over an explicitly represented finite field \(k\) of characteristic \(p\), there is a deterministic polynomial-bit-time algorithm for the following problem. The source is given as a dense tensor and is promised to be an isotope of a finite direct sum of blocks
\[
 T_{a,b,c,E}(X,Y,Z)=\operatorname{Tr}_{E/k}\operatorname{tr}(XYZ),
 \quad X\in\operatorname{Mat}_{a\times b}(E),\
 Y\in\operatorname{Mat}_{b\times c}(E),\
 Z\in\operatorname{Mat}_{c\times a}(E),
\]
where all three sizes are positive and \(E/k\) is finite. The target is an arbitrary dense tensor of the same format. Given \(\delta=(\delta_1,\delta_2,\delta_3)\in(k^\times)^3\), the algorithm either produces a transporter of exactly those determinants or decides none exists. The recognition step can also verify the source promise. Without fixing \(p\), the same construction takes Las Vegas expected polynomial bit time. No balance condition on the rectangular formats is used by this algorithm.

We use the trilinear convention that a transporter \((P,Q,R)\) from \(T\) to \(T'\) satisfies \(T'(PX,QY,RZ)=T(X,Y,Z)\). The standard covariant convention gives the same special-linear predicate, and prescribed determinants are converted by taking the corresponding inverses.

## Recovering the three index algebras

For a trilinear form \(t\) on spaces \(U,V,W\), let the \(UV\) adjoint algebra consist of pairs \((L,M)\in\operatorname{End}(U)\times\operatorname{End}(V)\) satisfying
\[
 t(Lu,v,w)=t(u,Mv,w).
\]
Use product \((L,M)(L',M')=(L'L,MM')\). The other two adjoints are defined cyclically. These algebras, their faithful projected actions in the positive case, and their multiplication tables are computed by linear equations.

For a single displayed block write \(E_{ij}\) for a rectangular matrix unit. The \(UV\) equation is \((LX)Y=X(MY)\), by nondegeneracy of the pairing \(\operatorname{Tr}_{E/k}\operatorname{tr}(AZ)\) between opposite rectangular spaces. This forces \(E\)-linearity of both maps. For example substituting \(\lambda X\) and subtracting \(\lambda\) times the original identity shows \((L(\lambda X)-\lambda LX)Y=0\) for all \(Y\), and matrix units force its first factor to vanish. The other factor is handled by varying \(X\). With \(X=E_{ij}\) and \(Y=E_{st}\), the left side has column support \(t\), and the right side has row support \(i\). Varying \(s,j\) implies that \(L(E_{ij})\) is supported in row \(i\) and \(M(E_{st})\) in column \(t\). At entry \((i,t)\) equality reads \(L(E_{ij})_{i,s}=M(E_{st})_{j,t}\), so the common value depends only on \(j,s\). A single \(D\in M_b(E)\) contains these numbers. Thus \(L(X)=XD\) and \(M(Y)=DY\). Conversely these maps work by associativity. The \(UV\) adjoint algebra is \(M_b(E)\), the \(VW\) algebra is \(M_c(E)\), and the \(WU\) algebra is \(M_a(E)\).

For a direct sum, each projected map of an adjoint pair preserves blocks. Put the original two adjacent arguments in distinct blocks, and put the last argument in either one of those blocks to isolate the putative mixed component. Nondegeneracy in each pair of arguments, checked by matrix units and the trace pairing, forces the mixed component to vanish. Thus each cyclic adjoint is the direct product of the indicated full matrix algebras, acting by right multiplication in its first mode and left multiplication in the next mode. This also proves faithfulness of every projection on the displayed family.

## Normalization and recognition

For a raw input, reject if a projected adjoint action has kernel. Decompose the three adjoint algebras and require them to be semisimple. Compute their centers, primitive central idempotents and explicit matrix presentations of their simple factors. Polynomial time uses finite-algebra algorithms with a univariate finite-field factoring subroutine. Factoring is deterministic polynomial time for a fixed characteristic and Las Vegas expected polynomial time in general. These statements apply also to intermediate extension fields. [Rónyai, Computing the structure of finite algebras](https://www.sciencedirect.com/science/article/pii/S074771710880017X) · [Ivanyos, Kutas and Rónyai, introduction](https://arxiv.org/abs/1508.07755)

In each mode the two adjacent actions commute for all positive inputs, so reject if this fails. Compute the products of their central idempotent projections. In the displayed family, the bipartite incidence of nonzero products is a perfect matching: each summand in a given mode receives one simple algebra at each end. Use the three matchings to assemble triangles of simple factors. Reject if any matching fails or if the three matchings around the cycle do not return each simple factor to itself. The idempotent images split each mode, and a triangle identifies one block in all three modes.

On a positive triangle, the two adjacent centers have exactly the same image as subalgebras of endomorphisms of their common mode. Test equality on all three modes and use equality to identify the centers by their actual matrix action. Check that the identifications compose to the identity around the cycle. A common coefficient field \(E\) is then fixed and the simple factors in cyclic order have shapes \(M_a(E),M_b(E),M_c(E)\). Recover the left and right actions from their matrix presentations. Require the block dimensions over \(E\) to be \(ab,bc,ca\) in cyclic order. In the first mode, the two actions together are a unital representation of
\[
 M_a(E)\otimes_E M_b(E)^{\rm op}\cong M_{ab}(E).
\]
A unital module of dimension \(ab\) over \(E\) for this algebra is the standard simple module, by the matrix units. It is isomorphic to the rectangular bimodule \(\operatorname{Mat}_{a\times b}(E)\). Find a nonzero bimodule homomorphism from that standard module to the mode by linear equations in its coefficients. Any such map is an isomorphism, by simplicity. The same operation works in the other two modes.

Transport the raw tensor to these model coordinates. The central idempotents in the adjoint equations force its coefficients between distinct block labels to vanish. On one block, balancing under diagonal matrix units in the three index algebras forces a coefficient on \(E_{ij},E_{kl},E_{mn}\) to vanish unless \(j=k,\ l=m,\ n=i\). In the nonzero pattern, balancing under a single off-diagonal matrix unit in the middle index moves \(j\) to any other middle index simultaneously in the first two arguments. The two other algebras do the corresponding moves in \(i\) and \(l\). The scalar parts of the three equations move any field coefficient into a single argument. Thus the common coefficient is a single \(k\)-linear functional \(\ell\) on the product of the three entry coefficients, independent of \(i,j,l\). Nondegeneracy of the finite-field trace pairing writes \(\ell(x)=\operatorname{Tr}_{E/k}(\theta x)\) for a unique \(\theta\in E\). This \(\theta\) can be computed by linear equations and the resulting trilinear expression checked on all basis triples. Require \(\theta\ne0\) on each block. Scaling one mode of a block by \(\theta^{-1}\) gives its standard form.

Every positive input passes these tests, including arbitrary ordinary basis changes. Whenever they pass, the returned maps are a verified isomorphism to the recorded sum. Hence they also recognize the family. Two members are ordinarily equivalent exactly when the multisets of \((a,b,c,[E:k])\) agree. Necessity comes from the intrinsic cyclic adjoints and their matchings. For sufficiency, match identical types, choose explicit \(k\)-field isomorphisms between equal-degree centers, and use the matched standard coordinate forms. Finite-field isomorphisms can be computed in deterministic polynomial time, or by selecting roots of suitable minimal polynomials using the same factoring subroutine. This returns one reference transporter in the original bases. [Lenstra, Finding isomorphisms between finite fields](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1991b/art.pdf)

## The determinant image

On one model block all triples of the form
\[
 X\mapsto AXB^{-1},\quad Y\mapsto BYC^{-1},\quad Z\mapsto CZA^{-1}
\]
preserve the form, for \(A\in\operatorname{GL}_a(E), B\in\operatorname{GL}_b(E), C\in\operatorname{GL}_c(E)\). Entrywise common \(k\)-Frobenius on all three spaces also preserves it. On a direct sum one can additionally permute any identical types, in common chosen coefficient-field coordinates.

These generate the full autotopism group. Any autotopism transports each cyclic adjoint algebra to itself, permutes its simple factors compatibly with all support matchings, and induces the same field map at all three nodes of each triangle by the equal center actions. Remove a simultaneous permutation and the now componentwise field maps. The residual index-algebra maps are linear over the centers and inner by Skolem–Noether for full matrix algebras. Choose the three conjugating matrices \(A,B,C\) to remove them by the displayed gauge triple. The remaining action on each mode commutes with both left and right matrix algebras, so is multiplication by some element of \(E^\times\), by the endomorphism ring of the standard simple bimodule. The three resulting scalars have product one, as follows by the nondegeneracy of the trace pairing on a nonzero basis coefficient and all its field multiples. Such scalar triples also come from the displayed gauge triple, by taking \(A=\alpha I,\ B=I,\ C=\beta^{-1}I\) for the two input scalars \(\alpha,\beta\).

Put \(x=N_{E/k}(\det A)\), \(y=N_{E/k}(\det B)\), and \(z=N_{E/k}(\det C)\). The gauge determinants on the three modes are
\[
 (x^b y^{-a},\ y^c z^{-b},\ z^a x^{-c}).
\]
For example, left multiplication by \(A\) acts on \(b\) columns and right multiplication by \(B^{-1}\) on \(a\) rows, then restriction of scalars applies the field norm. The other formulas follow cyclically. Each of \(x,y,z\) independently ranges over all \(k^\times\) by norm and ordinary determinant surjectivity. For a block of center degree \(e\), the entrywise Frobenius has determinant sign triple
\[
 ((-1)^{(e-1)ab},\ (-1)^{(e-1)bc},\ (-1)^{(e-1)ca}),
\]
since Frobenius cycles the normal basis on each entry. A transposition of two identical blocks contributes
\[
 ((-1)^{eab},\ (-1)^{ebc},\ (-1)^{eca}),
\]
by exchanging two corresponding ordered bases on each mode. These are all the sign generators, including the trivial signs in characteristic two. The determinant subgroup is the product of this sign subgroup and the gauge determinant subgroup from all blocks. All formulas are unchanged by conjugation from model coordinates back to the source.

## Joint phase decision and construction

Divide the requested determinant triple by the determinant triple of the reference transporter. The sign subgroup has at most eight elements. Enumerate its elements and store one corresponding product of the supplied Frobenius moves and block swaps. For each sign remove it from the requested correction and test the resulting gauge equations. This is one system of three multiplicative equations in \(3s\) variables in \(k^\times\), with the exponent columns displayed above. Compute an integer Smith normal form for that exponent matrix. Its nonzero diagonal entries are bounded by the largest absolute minors of order at most three, thus by a cubic polynomial in the largest index size. After the monomial coordinate changes, the equations are independent root tests of these degrees, together with zero-row compatibility. Factoring realizes any necessary roots. The inverse monomial coordinate changes and the determinant formula reconstruct the \(x,y,z\) for every block. Standard polynomial-bit-time integer Smith form suffices, and monomial exponents can be evaluated modulo \(q-1\).

To construct matrix multipliers of these norms, one can solve a finite-field norm equation without selecting primitive elements. Write \(q=|k|\), \(e=[E:k]\), and \(h=(q^e-1)/(q-1)\). For an input \(b\in k^\times\), split it by exponent CRT into its primary components for primes \(\ell\mid\gcd(e,q-1)\), found by trial division of \(e\), and the remaining factor of order dividing a divisor \(m\) of \(q-1\) coprime to \(e\). The remaining factor has a norm preimage inside \(k^\times\), by raising it to the inverse of \(e\bmod m\), since the norm on \(k\) is the \(e\)-th power. On the \(\ell\)-primary component, first undo the prime-to-\(\ell\) part of \(h\) by its inverse power modulo the order of the \(\ell\)-Sylow subgroup of \(E^\times\). Then take \(v_\ell(h)\) successive \(\ell\)-th roots in \(E^\times\), using factorization of binomials of degree \(\ell\le e\). The subgroup is cyclic and the norm is onto. If the primary target is nontrivial of order \(\ell^j\), every choice of \(\ell\)-root has order \(\ell^{j+1}\), so arbitrary choices keep all subsequent required roots available. If the target is trivial choose \(1\). Multiplication of the resulting preimages gives the desired norm. Put a preimage in the first diagonal entry of the respective gauge matrix, with the other entries \(1\). Compose the gauge and recorded sign corrections with the reference transporter, and verify the three determinant equations and the tensor equation directly.

The number and dimensions of all intermediate algebras, linear systems and field extensions are polynomially bounded in the dense input size and the bit size of the field representation. This gives exact joint decision and construction on the full stated rectangular source class, including nonsquare formats, repeated factors and nonsplit coefficient fields. The argument is written mathematics. It proves a deterministic polynomial reduction to a fixed ordinary TI YES or NO instance on the source class in fixed characteristic, by running the decision algorithm. The unrestricted reduction is outside its scope.

## A same-field reduction by identity of yes pairs

If the block shapes are supplied, one can certify a source class on which every attainable ordinary transporter can be corrected to every determinant triple, using only the index sizes and \(q\). Let \(g\) be the greatest common divisor of all \(3\times3\) minors of the combined gauge exponent matrix, with \(g=0\) when they all vanish. If \(\gcd(q-1,g)=1\), the Smith description proves that the gauge phase map is onto \((k^\times)^3\). Thus for such a source, every target and every requested determinant triple, ordinary and prescribed-determinant comparison have the same yes pairs. The identity on tensor pairs is a deterministic same-field many-one reduction on this class, also in varying characteristic.

Equivalently, for each prime \(\ell\mid(q-1)\), two block shape triples have nonzero, nonproportional reductions modulo \(\ell\). Indeed, on reduction modulo \(\ell\) the one-block exponent matrix has rank two whenever at least one of \(a,b,c\) is nonzero, by a squared-coordinate minor. Its left kernel is the line spanned by \((c,a,b)\). All-zero shapes contribute no vectors, and the full matrix has row rank three exactly when the nonzero kernel lines from the blocks have zero intersection. The Smith or minor test does not require factoring \(q-1\). For example the two shapes \((1,1,1)\) and \((1,1,2)\) already suffice over every finite field, and adjoining other blocks keeps the conclusion.

For a single split block, sandwiching is the classical ordered isotropy group. The proof above explicitly recovers the blocks from raw input, permits nonsplit coefficient fields, and computes and realizes their full joint determinant coset. As small finite checks, exhaustive stabilizer enumeration for three individual split shapes and two repeated scalar blocks over \(\mathbb F_3\), and for two unequal rectangular blocks over \(\mathbb F_2\), agreed with both the gauge-and-swap phase sets and the stabilizer counts. [Burichenko, The isotropy group of the matrix multiplication tensor](https://arxiv.org/abs/2210.16565)
