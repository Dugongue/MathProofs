# Reading determinant signs with an unknown label map

Over \(k=\mathbb F_3\) write a tensor as \(M:U\to\operatorname{Hom}(X,Y)\). A transporter obeys \(M_B(fu)g=hM_A(u)\). Its signs, in order, are the determinants of \(f,g,h\) in the original input bases. The universal target is strict progress on these signs for every ordinarily isomorphic pair. The results here give deterministic polynomial-time algorithms on explicitly specified classes. Universal coverage is open. [Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5)

**An absolute sign from one raw contraction.** On an odd balanced cube, suppose one formal contraction determinant is a full finite-field norm in unknown label coordinates. From trace derivatives, cubing and a Pfaffian one computes a scalar on each input separately. Its ratio is the product of the three original transporter signs. One ordinary TI decision then determines the whole sign profile against an arbitrary target. The theorem also gives a polynomial oracle algorithm for an étale product in place of a field. [One-mode theorem and formula](OneMode.md) · [Executable raw readout](orientation.py)

**Oracle-free variant.** If two modes satisfy the field-norm hypothesis, coefficient-column relations compute the entire profile deterministically without a TI oracle, in even or odd dimension. A family of balanced prime dimensions has only scalar ordered endomorphisms, zero symmetric and alternating matching spaces in every ordering, and full rank at every nonzero slice in every mode. Reflecting one leg reverses its product sign. [Two-mode reduction](TwoModes.md) · [Trace reconstruction and the unbounded family](Norm.md)

## The measurement

Compute the vector space
\[
 W_T=\{w:X\to Y^*: \langle w(x), M_T(u)y\rangle
              =\langle w(y),M_T(u)x\rangle\quad \forall (u,x,y)\in U\times X\times X\},
\]
where the quantification means \(u\in U\) and \(x,y\in X\). This is a linear system on the entries of \(w\), tested on basis vectors. Form the evaluation \(E_T:W_T\otimes X\to Y^*\) and the linear map
\[
 P_T:U\to W_T^*\otimes\operatorname{SymBil}(X),\qquad
 P_T(u)(w)(x,y)=\langle w(x),M_T(u)y\rangle .
\]
The symmetric bilinear forms are stored by their upper triangular entries. A transporter acts on the entire space of matches by \(s(w)=h^{-T}wg^{-1}\). The defining equation survives because \(f\) ranges over every target label and \(g\) over every target vertex vector. Applying the inverse gives equality of the solution spaces. In particular \(E_B(s\otimes g)=h^{-T}E_A\), and
\(P_B f=(s^{-T}\otimes\operatorname{Sym}^2(g^{-T}))P_A\).
This eliminates the unknown label map from the evaluation equation.

Choose any basis of \(W_T\) and the given raw vertex and label bases throughout, with the same order conventions on both sides. Write \(n=\dim X,\ d=\dim W,\ N=n(n+1)/2\), \(b=\det g,\ t=\det s\). If \(E_A,E_B\) are isomorphisms, put \(e_T=\det E_T\). Then every transporter satisfies
\[
 \det h=(e_A/e_B)t^n b^d .
\]
Signs are their own inverses in \(k\). For even \(n\), this fixes \(\det h\,(\det g)^d\) from the raw pair, with no correspondence or ordinary witness. In particular even \(d\) gives the output determinant itself. The offset is independent of the chosen matching bases when \(n\) is even. The invertibility condition needs no single invertible matching.

If \(P_A,P_B\) are also isomorphisms, put \(p_T=\det P_T\). The **exact profile**, without an ordinary oracle, consists of
\[
 \big((p_A/p_B)t^N b^{d(n+1)},\ b,\ (e_A/e_B)t^n b^d\big)
 \quad\text{for all }b,t\in\{+1,-1\},
\]
for positive \(d,n\) and common dimensions. The determinant of the symmetric-square action is \((\det g)^{n+1}\), by triangularization after base change. Conversely choose any \(g,s\) with the two desired determinants and define \(h\) and \(f\) by the two invertible evaluation equations. Pair against the spanning covectors \(s(w)(gx)\) to recover the original tensor equation. This proves realizability of every entry, including the pair offsets. For a source satisfying both tests, a target failing the corresponding dimension or isomorphism tests is ordinarily inequivalent.

There is also an exact ordinary-TI oracle test for the possible values of \(\det h\,b^d\) when \(n\) is even and the sum of the kernel and cokernel dimensions of \(E\) is \(O(\log L)\), for dense input size \(L\). Choose bases of these spaces and of the image \(I\). Let \(u_T\) be the source-space determinant of kernel basis followed by image lifts, and \(v_T\) the target-space determinant of image basis followed by cokernel lifts. The character is
\[
 \frac{v_B/u_B}{v_A/u_A}
   \frac{\det(\text{cokernel map})}{\det(\text{kernel map})}.
\]
This follows by taking determinants on the two short exact sequences and cancelling the image map. Keep the original tensor. Tie \(W\) to the roots by its injection into \(\operatorname{Hom}(X,Y^*)\) and keep the evaluation, kernel inclusion and cokernel projection. For each small defect space attach its exterior algebra with multiplication, degree-one inclusion, unit and marked top vector in the chosen basis. An extension on this algebra is forced by its generators. Scaling the target top marking prescribes the determinant. Use the positive sign for dimension zero. Trying the at most four pairs of defect signs gives exactly the character values, each for a single genuine root transporter. All added spaces, including exterior algebras, have polynomial dense size. The diagram has fixed signature and bounded tensor order and so compiles into ordinary TI. [Tensor systems, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4.Thmtheorem1)

## A scalar ordered algebra with a readable sign

Let \(X=k^n,\ Y=(X^*)^d\). Labels are tuples of symmetric \(n\)-by-\(n\) matrices, acting by stacking them. For each of the \(d\) slots include independently all diagonal matrix units and all symmetric units \(E_{i,i+1}+E_{i+1,i}\). Take any intermediate label subspace between their span and the full space of tuples. The ordered endomorphisms are scalars. Indeed the identity in each separate slot forces the output map to be block diagonal with the same input map on each block. The diagonal units force that map to be diagonal and the adjacent units force its entries equal.

A matching consists of \(d\) endomorphisms of \(X\), one for each slot. Testing the independent diagonal units forces each endomorphism to be diagonal, and testing adjacent symmetric units forces it to be scalar. Conversely all \(d\) scalars work. Thus \(E\) is an isomorphism on **every intermediate subspace**. For even \(n,d\) the output sign is fixed on every pair in the same ordinary orbit. Reflecting that output reverses the sign and leaves every anchored ordered rank unchanged. For full tuples \(P\) is an isomorphism. Taking \(4\mid n\) and \(2\mid d\) fixes both the label and output signs independently, with both input signs realized. The dimensions are \((dN,n,dn)\); all three can grow. All ordered radicals in the designated label presentation vanish. For \(d>1\), the source and target dimensions of a matching differ. This collective evaluation is distinct from choosing an invertible individual match.

## When evaluation gives no orientation

A reproducible dense \(4\times4\times4\) ternary example has scalar ordered endomorphisms, and zero symmetric and alternating matching spaces in every mode ordering. In that example rank colors on the 40 rational projective label points, refined by incidence with projective lines, distinguish every point. Hence every label stabilizer fixes every projective point and is scalar. Its matrix maps are then scalar by the ordered endomorphism calculation. All three dimensions are even, so every stabilizer sign is positive. This exact example shows why vanishing matching spaces alone cannot imply the existence of an orientation-reversing stabilizer. Visiting all projective points would have exponential cost in growing dimension.

The following two algorithms complement the balanced norm-form result.

- [Spanning sets of low-rank labels](Locus.md). A bounded-degree linear algebra test recovers an entire rational rank locus in polynomial time. When it spans, ordinary TI queries recover the full profile on scalar-ordered tensors. Even cycles give examples of unbounded size having zero matching space in the designated mode.
- [Recovering a field from an incomplete evaluation](Field.md). This gives the full profile on scalar-ordered pencils with minimum nonzero slice rank at least \(n-1\), including pencils with only scalar left and right idealizers. An image from another mode recovers the intrinsic subspace of field multiplications.

The determinant identities, the other algorithms and their running times are written mathematical proofs. The finite code checks raw mixed-basis examples, point extraction and field-coordinate calculations. Independent Lean checks cover the two-way transport of the symmetry condition and the odd-period fixed-point lemma for the Frobenius readout. The full matrix and algorithmic theorems are written proofs. The known reduction to scalar ordered endomorphisms leaves arbitrary scalar tensors as possible inputs. There is no proof that one of these tests supplies strict progress on all of them.
