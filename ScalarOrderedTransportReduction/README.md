# Worst-case ternary determinant transport reduces to scalar ordered endomorphisms

**Result.** Over the field \(k=\mathbb F_3\), every concise, nonzero tensor pair has a polynomial-time transformation preserving its exact transporter determinant coset and giving both outputs ordered endomorphism algebra \(k\) in a designated label mode. On arbitrary inputs, preliminary linear algebra and at most eight sign tests on concise inputs suffice. Consequently a deterministic polynomial-time ordinary-TI oracle algorithm for strict sign progress on the scalar-ordered class suffices for all raw inputs. The transformation and its proof are unconditional. The strict-progress algorithm on that class is still open.

## Construction

Write the first input as an injective pencil \(S:U\to\operatorname{Hom}(X,Y)\), with zero common kernel and images spanning \(Y\). These three conditions are concision. Set \(R=M_2(k)\), let \(L_a\) be left multiplication on \(R\), and replace the pencil with
\[
  (u,P,a)\longmapsto
  \begin{pmatrix}S(u)&P\\0&L_a\end{pmatrix}
  :X\oplus R\longrightarrow Y\oplus R,
  \quad P\in\operatorname{Hom}_k(R,Y),\quad a\in R.
\]
Use the original bases, matrix units and the corresponding matrix-unit basis for the rectangular space in this displayed order. Apply the same construction to the second input. The dimensions become \((\dim U+4\dim Y+4,\ \dim X+4,\ \dim Y+4)\). The new pencil is injective, its slices have zero common kernel and their images span its output. The free rectangular block is essential to both the intrinsic recovery and the ordered endomorphism calculation.

## Why every comparison descends

Write \(y=\dim Y\). For \(x\in X\), the evaluation image at \((x,0)\) has dimension at most \(y\). For \(z\ne 0\), the evaluation at \((x,z)\) has image exactly \(Y\oplus Rz\), since \(Pz\) is arbitrary in \(Y\) and \(a\) varies independently. Its rank is strictly greater than \(y\). Thus the old input vertex is exactly the rank sublevel set. This argument is used to prove preservation by all transporters and requires no enumeration of points. The old output vertex is the span of evaluations on that old input vertex.

Every transporter therefore has upper triangular vertex maps \(G,H\) with diagonal blocks \(g,g_0\) and \(h,h_0\), where \(g,h\) act on the old spaces. For the label map use the intrinsic filtration
\[
 C\ \subset\ D\ \subset\ U',\qquad
 D=\{\text{slices vanishing on }X\},\quad
 C=\{\text{slices in }D\text{ with image in }Y\}.
\]
Here \(C=\operatorname{Hom}(R,Y)\), \(D/C=R\) in its left regular representation, and \(U'/D=U\). The three induced maps are \(P\mapsto hPg_0^{-1}\), a marker label map \(a_0\), and an original label transporter \(f\). Indeed the transformation law on slices is \(M\mapsto HMG^{-1}\). Restrict to the intrinsic old input to obtain \(S_B(fu)g=hS_A(u)\), and pass to the new vertex quotients on \(D\) to obtain \(a_0(a)g_0(z)=h_0(az)\). These operations allow arbitrary off-diagonal shears in \(G,H\).

All three marker determinants are \(+1\). Put \(p=a_0(1)\), \(q=g_0(1)\). The identities \(h_0(a)=a_0(a)q=p g_0(a)\) imply \(p,q\) are invertible matrices. Then \(\phi(a)=p^{-1}a_0(a)=g_0(a)q^{-1}\) is a unital algebra automorphism by the displayed product law. An automorphism of \(M_2(k)\) is inner: take \(v\ne 0\) in the image of \(\phi(E_{11})\) and use \(\phi(E_{i1})v\) as an adapted basis. Left and right multiplication by any unit on \(M_2(k)\) have square determinant by the column and row descriptions. Hence \(\phi,a_0,g_0,h_0\) all have determinant one over \(k\). This marker calculation also appears in the project's earlier matrix-multiplication direct-summand construction.

The determinant on \(C\) is \((\det h)^4(\det g_0)^{-y}=1\). Multiplying along the two vertex filtrations and the label filtration proves that the three padded determinants are exactly \((\det f,\det g,\det h)\). Product of determinants along these filtrations introduces no offset: the fixed permutations from displayed to filtration order agree for both inputs. Conversely each original transporter extends using identity marker maps and \(P\mapsto hP\) on the cross block. This proves equality of the entire profiles, also for empty transporter sets.

## Why the ordered algebra is scalar

Write \(A,B\) for arbitrary vertex endomorphisms satisfying \(MA=BM\) for every individual padded slice. Testing the pure marker identity slice gives \(A_{21}=B_{12}=0\) and \(A_{22}=B_{22}\). Testing the pure cross slices gives \(B_{21}=0\) and \(B_{11}P=PA_{22}\) for every rectangular \(P\). The rectangular matrix units force \(B_{11}=tI_Y\) and \(A_{22}=tI_R\) for the same \(t\in k\), since \(y>0\). Pure old slices now give \(S(u)(A_{11}-tI_X)=0\) and \(S(u)A_{12}=0\) for every \(u\). Their common kernel is zero. Thus both endomorphisms are \(tI\); every such pair works. In particular the diagonal probe of Part 4 has zero radical on every padded object. The assertion concerns the designated label mode. Mode permutation permits any one designated mode.

## Arbitrary raw inputs and the oracle implication

Compute the label kernel, common input kernel and output image by linear algebra. If any corresponding dimensions disagree, ordinary TI rejects. Otherwise choose adapted bases on each side, compress to the nonzero concise pencil on the two quotient inputs and the output image, and keep the three adapted-basis determinants. Every full transporter induces a core transporter. Conversely any core transporter extends with arbitrary invertible maps on the two discarded kernels and the output complement. The off-diagonal blocks may be taken zero in adapted bases. For each leg multiply its core determinant by the determinant of the discarded map and by the ratio of target to source adapted-basis determinants (using identical block order). A positive-dimensional discarded space allows both signs independently. A zero-dimensional space allows only \(+1\). A zero tensor is handled directly: the profile against another zero tensor of the same format consists of both signs on each positive-dimensional mode and only \(+1\) in dimension zero.

After padding the concise cores, one may use at most eight prescribed-sign tests to recover the entire core profile. A prescribed sign becomes a determinant-one test by twisting that target leg by a matrix of the prescribed determinant. The padded dimensions are positive and conjugation preserves the scalar-ordered promise. Alternatively a promised universal progress procedure on the scalar-ordered class recovers the padded profile directly: start with ordinary TI, the trivial known sign subgroup and the full ambient upper bound. Each strict improvement lowers a nonnegative gap initially at most three. Pull back the resulting exact profile using the preceding rule. An exact nonempty profile immediately gives strict progress for any valid outstanding state, by identifying either an additional realized subgroup sign or an affine upper-bound equation with its pair offset. This proves sufficiency of solving the scalar-ordered class. It yields no polynomial ordinary-TI algorithm for the missing promised operation.

## Testing the prospective last step

For a fixed invertible proposed label \(f\), solve the linear equations \(M_B(fu)g=hM_A(u)\). If an invertible solution exists, the entire solution space is its product with the ordered endomorphism algebra. For a padded source this is one line; testing a generator for invertibility and evaluating the two nonzero scalar multiples therefore settles that \(f\). Lines of singular solutions must still be rejected. This makes each point test polynomial. Enumerating \(f\in\mathrm{GL}(U')\) has exponential cost. An ordinary TI decision supplies existence without specifying the point or its signs.

For an explicit control, start with \(k\times k\to k\) given by multiplication and pad it. The self profile consists exactly of triples with product \(+1\), by the original multiplication equation and profile preservation. Postcompose the padded tensor with one output reflection. Its profile now consists exactly of triples with product \(-1\). It is ordinarily isomorphic to the source. For every anchored relabeling the reflected pencil is ordered-isomorphic to the unreflected one by that same output reflection, so all Part 4 ranks agree. Both ordered radicals vanish. This verifies the pair-offset issue even inside the image of the construction; it imposes no limitation on other ordinary queries.

The full reduction is a written mathematical proof. The finite controls verify the ordered-algebra dimensions before and after padding, the intrinsic rank sublevel set, the marker determinants and the lifted signs in small examples. The Lean file verifies only the rank-threshold implication from the evaluation rank formulas. The unrestricted target remains the ternary case of the special-linear containment question. [Chen–Grochow–Qiao–Tang–Zhang, Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5)
