# Cyclic pairings and ordered congruence over F₃

[Quadratic slices](QuadraticSlices.md) extend the reduction below to the same rank-locus class without requiring a cyclic chart. With prescribed quotient maps, they also remove every width bound. [The direct affine proof for one-dimensional quotients](ArbitraryCyclicForm.md) describes the remaining shear action as translation on a single quadratic polynomial.

[Intrinsic quotient factors](SplitQuotients.md) remove the bound on total quotient dimension when each quotient splits into computable small blocks that transporters permute. The proof gives a raw recognition criterion from normalized slice algebras.

## Theorem

Let \(T\colon V_1\times V_2\times V_3\to\mathbb F_3\) be a trilinear form with dense input length \(L\). For a fixed constant \(c\), consider tensors with the following properties.

- There are subspaces \(W_i\subset V_i\) of common dimension \(d>0\) with \(1\le r_i=\dim(V_i/W_i)\le c\log_3 L\). Write \(Q_i=V_i/W_i\). The restriction \(T(W_1,W_2,W_3)\) vanishes. Every nonzero \(q_i\in Q_i\) induces a pairing of rank greater than \(r_j+r_k\) on \(W_j\times W_k\).
- Some triple \(q_i\in Q_i\) induces perfect pairings \(M\) on \(W_1\times W_2\), \(N\) on \(W_2\times W_3\), and \(P\) on \(W_1\times W_3\), using the remaining quotient vector in each case. The cyclic form \(B=PN^{-1}M^{\mathsf T}\) on \(W_1\) has \(B+B^{\mathsf T}\) invertible.

On this class a deterministic polynomial-time Turing reduction to ordinary tensor isomorphism over \(\mathbb F_3\) determines the full set of raw determinant triples of transporters between two tensors. If all \(r_i=O(\sqrt{\log L})\), the same set is computable in deterministic polynomial time without a TI oracle. The theorem allows arbitrarily large primary components and elementary-divisor multiplicities in \(B^{-1}B^{\mathsf T}\). The proof is by hand.

A transporter satisfies \(T'(g_1x,g_2y,g_3z)=T(x,y,z)\). Its raw determinant uses the original input bases.

## Recovering the subspaces and sections

Contraction by \(w_i\in W_i\) vanishes on \(W_j\times W_k\) and has rank at most \(r_j+r_k\). Contraction by a vector outside \(W_i\) has larger rank by hypothesis. Thus \(W_i\) is exactly this rank locus. For a given \(d\), scan a basis in each mode, keeping a span of quotient representatives. Compare the next vector with all current representatives by testing the rank of its difference. If a difference passes the threshold, keep it as a candidate basis vector for \(W_i\). If none passes, enlarge the representative span and abort the candidate if its dimension exceeds \(r_i\). Verify the resulting decomposition, vanishing, and ranks on all nonzero quotient representatives. These verifications imply the rank-locus characterization. Test the admissible \(d\) and some triple of quotient vectors for each candidate by enumeration. The first successful \(d\) is invariant under isomorphism. The chosen triple itself may depend on input coordinates.

Fix such a triple. Choose lifts \(e_i\) for which \(T(e_1,e_2,W_3)\), \(T(e_1,W_2,e_3)\), and \(T(W_1,e_2,e_3)\) vanish. These are affine linear equations in the lift changes \(v_i\in W_i\). The homogeneous equations are
\[
N^{\mathsf T}v_2+P^{\mathsf T}v_1=0,\qquad
Nv_3+M^{\mathsf T}v_1=0,\qquad Pv_3+Mv_2=0.
\]
Elimination gives \((B+B^{\mathsf T})v_1=0\). The coefficient map is square, so the lifts exist and are unique. For each \(i\), choose its cyclic successor \(j\) and let \(k\) be the remaining index. Lift any \(q\in Q_i\) to the unique \(u\) with \(T(u,e_j,W_k)=0\). This gives a linear section because the pairing from \(e_j\) is perfect. It sends \(q_i\) to \(e_i\).

Given a proposed quotient map \(H=(H_1,H_2,H_3)\), use \((H_iq_i)\) for the target chart. A genuine transporter sends \(B\) to the target cyclic form by congruence and preserves the chart tests. It carries the unique sections to the corresponding target sections. Every transporter over \(H\) is therefore block diagonal in the resulting frames.

## A fixed quotient map

Write \(A_i\) for the unknown maps on \(W_i\) and \(A=A_1\). Matrices with primes use the target chart and target bases. The three marked pairings require
\[
 A_2=(M')^{-1}A^{-\mathsf T}M,\qquad
 A_3=(N')^{-1}(M')^{\mathsf T}A M^{-\mathsf T}N,\qquad
 A^{\mathsf T}B'A=B.
\]
The sign of \(\det A\) determines all three signs on \(W_i\). Insert these expressions into the other tensor coefficients.

- On \(W_1,W_3\) the remaining pairings give further congruences. On \(W_1,W_2\) they give intertwiners in \(A^{\mathsf T}\), which become intertwiners \(D'A=AD\) after transposing and naming the source and target matrices. On \(W_2,W_3\) they directly give intertwiners \(D'A=AD\). In the presence of the marked congruence, such an intertwiner is equivalent to \(A^{\mathsf T}B'D'A=BD\).
- A coefficient with one \(W_i\) gives a covector pin on \(A\) in modes 1 and 3. In mode 2 it gives a vector pin \(Av=v'\). The latter is equivalent to \((v')^{\mathsf T}B'A=v^{\mathsf T}B\) using the marked congruence.
- Check the pure quotient coefficients directly using \(H\). The triple-\(W\) coefficients vanish.

All substitutions are reversible. To handle the pins in ordered tuple congruence, adjoin a scalar coordinate. Embed each original bilinear form in the top block and add individual forms \(\operatorname{diag}(B,0)\), \(\operatorname{diag}(0,1)\) and their target versions. Their radicals force the transporter to have the form \(\widehat A=\operatorname{diag}(A,s)\), where \(s\in\{\pm1\}\). For each pin \(A^{\mathsf T}u'=u\), add a symmetric matrix with cross column \(u\), cross row \(u^{\mathsf T}\), and diagonal blocks zero, and likewise for \(u'\). This requires \(sA^{\mathsf T}u'=u\). The matrix \(sA\) satisfies the exact pins and all the original congruences. Conversely, an exactly pinned solution extends with \(s=1\).

Split the forms into symmetric and alternating parts. In characteristic \(3\), ordered tuple isometry supplies a reference padded solution or determines that none exists. The source stabilizer character required for the normalized solution is \(\widehat A\mapsto s^d\det A\). The next section computes its full image. Multiply it by the character of the reference solution and convert to the three raw determinants using the marked pairing equations, the quotient determinants, and the input frame ratios. [Ivanyos–Qiao, Theorem 7 and Corollary 9](https://arxiv.org/html/1708.03495v3)

### Exact determinant image

Let \(F_i\) be the padded forms after the split. The adjoint algebra consists of pairs \((X,Y)\) with \(X^{\mathsf T}F_i=F_iY\) for every \(i\), with opposite multiplication in the second coordinate. Transposing the equations gives the swapping involution. The two individual block forms have zero common left and right radicals. Projection to either component is therefore faithful. The separate radicals show that each component preserves the summands \(W_1\) and the scalar line. The unitary group projects to exactly the tuple stabilizer, since \(Y=X^{-1}\) is equivalent to \(X^{\mathsf T}F_iX=F_i\).

The Jacobson radical \(J\) is invariant under the involution. Every unitary element modulo \(J\) lifts to a unitary element. Take a unit lift \(u\) and put \(r=u^*u\in1+J\). The order \(m\) of \(r\) is odd because \(1+J\) is a finite \(3\)-group. Since \(r=r^*\), multiplying \(u\) on the right by \(r^{(m-1)/2}\) gives a unitary lift. The kernel consists of unipotent elements and has determinant \(1\) on both summands.

On each summand, take the radical filtration. Its determinant is the product of the determinants on the successive semisimple layers. The factor \(\operatorname{Mat}_a(E)\) contributes \(\operatorname{Norm}_{E/\mathbb F_3}(\det_E Z)\) to the multiplicity of its natural module across these layers. Use the multiplicities on \(W_1\) and the scalar line jointly.

- On a pair of exchanged factors, a free general linear matrix realizes either norm sign in one factor. The other factor has inverse norm. Automorphisms of \(E\) preserve its norm to the prime field.
- On a fixed orthogonal factor over \(E\), both signs occur over \(E\) via the identity and a reflection. The norm of \(-1\) is \((-1)^{[E : \mathbb F_3]}\).
- Fixed symplectic factors have determinant \(1\). A fixed unitary factor has determinant of norm \(1\) to the fixed subfield and hence to \(\mathbb F_3\).

Involution orbits are independent in the quotient and their unitary choices lift. This computes the exact joint image and hence the image of \(s^d\det A\). The radical and semisimple decomposition are computable in deterministic polynomial time at fixed characteristic. The simple-factor identity projectors give the multiplicities by their ranks on the layers divided by the simple-module dimensions. On a fixed factor the center action detects second kind. In the first kind the dimension of the fixed subspace distinguishes orthogonal and symplectic type, since the respective dimensions over \(E\) are \(a(a+1)/2\) and \(a(a-1)/2\). [Ivanyos–Qiao, §2.3 and Theorem 18](https://arxiv.org/html/1708.03495v3)

## All quotient maps

When \(r_i=O(\sqrt{\log L})\), there are polynomially many invertible quotient maps and the preceding algorithm works for each. For logarithmic \(r_i\), use ordinary TI to pin prescribed quotient vectors. A typed tensor system contains the original tensor, the quotient projections \(V_i\to Q_i\), and the partial vector images encoded as one map per quotient from a space with fixed basis. Projection compatibility imposes the quotient action of the same transporter on the original spaces. A rigid basis can be imposed by a shift and its first vector, using fixed arities. This is a polynomial-size system with a fixed number of types and tensors of order at most three. The typed-system compiler produces ordinary TI queries over the same field. [Chen–Grochow–Qiao–Tang–Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4.Thmtheorem1)

Find a reference quotient map by choosing the image of one quotient basis vector at a time, with at most \(3^{r_i}\) candidates at each step. An initial negative query certifies that no transporter exists. For a source self-comparison, use the stabilizers of successive prefixes of the concatenated three quotient bases. For every feasible image of the next vector with the prefix fixed, complete one quotient map by the same procedure. This list generates the quotient image: a representative cancels the image of the next vector and puts the remaining action in the next stabilizer. Fixing the complete basis leaves identity quotient action.

For every generator compute one determinant triple of a lift by the fixed-quotient algorithm. Also compute the full determinant image of the kernel at identity quotient map. These generate the determinant image of the source stabilizer, since any quotient word can be canceled by the same word in its chosen lifts. Multiplication by one determinant triple of the reference transporter gives precisely the set of attained triples. In particular this decides whether \((1,1,1)\) is attained.

## A family with four special-linear classes

Let \(d\ge3\) be odd. Take \(V_i=W_i\oplus\mathbb F_3e_i\) with \(W_i=\mathbb F_3^d\). Set \(M=N=P=I_d\), give \(T(e_1,e_2,e_3)\) the value \(1\), and set the triple-\(W\) and the two-anchor restrictions to zero. For every quotient chart the cyclic form is a nonzero scalar multiple of \(I_d\). Its skew part is zero and its asymmetry has a single eigenspace of dimension \(d\).

For a self-transporter with quotient scalars \(s_i\), the normalized sections are the original sections. The triple-anchor coefficient gives \(s_1s_2s_3=1\). The pairing equations give \(A_1=A\), \(A_2=s_3^{-1}A\), and \(A_3=s_3s_1^{-1}A\) with \(A^{\mathsf T}A=I_d\). For odd \(d\) the three ambient determinant signs are all \(s_1\det A\). An orthogonal reflection realizes the negative sign. Therefore the simultaneous determinant image is the diagonal subgroup of \(\{\pm1\}^3\). Each individual determinant projection is surjective, while one ordinary TI orbit splits into four special-linear orbits.

The reduction applies to the stated rank-locus and cyclic-chart hypotheses. The unrestricted reduction over \(\mathbb F_3\) remains open.

## Related results

- [Matrix multiplication](MatrixMultiplication.md) gives a one-query decision with exactly two special-linear classes and full determinant marginals.
- [Square-zero actions](SquareZeroActions.md) read the determinant from the signed covectors of odd block multiplicity, with no block-size bound.
- [Three algebra relations](ThreeRelations.md) read the quartic determinant from the triple overlap and the homology of an intersection complex.
