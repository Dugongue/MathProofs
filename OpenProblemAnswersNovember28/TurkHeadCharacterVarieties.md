# Large character varieties for odd Turk's head knots

**Theorem.** Let \(p,q\geq 3\) be coprime odd integers. The \(\mathrm{SL}_2(\mathbb C)\)-character variety of the Turk's head knot \(Th(p,q)\) has dimension at least two. This gives the affirmative answer to Choi–Porti–Yoon, Conjecture 3.6, in the nontrivial knot range.

In fact the argument applies to the closure \(K\) of any braid \(b\tau b\tau\) on an odd number of strands, where \(\tau\) is their punctured-disk reflection, provided the closure is a knot and its determinant exceeds one. The proof uses their Theorem 3.5 by supplying the required representation. [Choi–Porti–Yoon, Theorem 3.5 and Conjecture 3.6](https://arxiv.org/html/2602.00976v1#S3.SS2)

## A fixed homology character

Let \(D\) be the disk and \(P\) its \(p\) branch points. Write \(f=b\tau\) for the orientation-reversing homeomorphism of the punctured disk. Take \(b\) to fix the outer boundary pointwise, and use a fixed boundary point of \(\tau\) as the basepoint. Let \(S\to D\) be the double cover branched at \(P\). The connected surface \(S\) has one boundary component and genus \((p-1)/2\). Choose the lift \(\tilde f\) fixing one chosen lift of the basepoint. Its square is the lift of the knot braid \(f^2\) fixing the boundary pointwise.

Put \(H=H_1(S;\mathbb Z)\) and \(L=\tilde f_*\). The intersection form on \(H\) is unimodular and symplectic, and \(L\) reverses its sign. Hence \(L^{\mathsf T}\) is conjugate to \(-L^{-1}\) and
\[
 |\det(I+L)|=|\det(I-L)|,
 \qquad
 |\det(I-L^2)|=|\det(I-L)|^2 .
\]

The branched double cover \(\Sigma_2(K)\) has open book with page \(S\) and monodromy \(\tilde f^2\). The mapping torus before filling the binding has first homology \(\operatorname{coker}(I-L^2)\oplus \mathbb Z\), from the mapping-torus homology sequence using the fixed boundary point. The boundary filling kills the suspension generator, and the one boundary curve of \(S\) already vanishes in its first homology. Thus \(\det(K)=|H_1(\Sigma_2(K);\mathbb Z)|=|\det(I-L)|^2\). The determinant is odd for a knot, since \(\Delta_K(-1)\equiv\Delta_K(1)=1\pmod2\). The standard diagram of \(Th(p,q)\) is nonempty and reduced alternating in the stated range, so its determinant is greater than one by the spanning-tree formula for alternating knots. [Branched covers of closed braids, §2.2](https://msp.org/gt/2024/28-9/gt-v28-n9-p07-s.pdf) · [Stanggassinger, §2 and Lemma 3.2](https://arxiv.org/html/2610.16600v3) · [Dasbach–Futer–Kalfagianni–Lin–Stoltzfus](https://arxiv.org/abs/math/0611025)

Choose an odd prime \(\ell\mid\det(I-L)\). The transpose of \(I-L\) is singular over \(\mathbb F_\ell\), so there is a nonzero homomorphism \(\lambda:H\to\mathbb Z/\ell\mathbb Z\) with \(\lambda L=\lambda\).

## A representation of the mapping torus

Let \(F=\pi_1(D\setminus P)\), write \(\epsilon:F\to\mathbb Z\) for total meridian exponent, and set \(F^+=\ker(\epsilon\bmod 2)\). The branched-cover filling gives a surjection \(\eta:F^+\to H\) that kills each meridian square. A meridian \(x\) acts by conjugation as \(-I\) on \(H\). For example, after imposing all meridian-square relations the even subgroup of the free product of \(p\) copies of \(C_2\) has free generators \(x_i x\) for \(i\ne 1\) by Schreier rewriting, and conjugation by \(x=x_1\) sends each generator to its inverse. The chosen lift gives \(\eta f_*=L\eta\).

For a primitive \(\ell\)-th root \(\zeta\), let
\[
 R=\operatorname{diag}(\zeta,\zeta^{-1}),\quad
 J=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\quad
 D_0=\operatorname{diag}(i,-i).
\]
Define a representation of \(F^+\) by \(\rho(h)=(-I)^{\epsilon(h)/2}R^{\lambda\eta(h)}\). It extends to \(F\) by \(\rho(x)=J\), since conjugation by \(J\) inverts \(R\), and \(\rho(x^2)=-I=J^2\). These relations suffice because every element of \(F\) has a unique form in \(F^+\) or \(F^+x\). The representation is irreducible on \(F\). Its even subgroup contains a diagonal element with distinct eigenvalues, and \(J\) swaps those two eigenspaces.

The map \(f_*\) negates total exponent and preserves \(\lambda\eta\) on \(F^+\). Thus \(\rho(f_*(h))=\rho(h)\) for every even word. Write \(f_*(x)=h x^{-1}\), where \(\epsilon(h)=0\), and let \(a=\lambda\eta(h)\). Then \(\rho(f_*(x))=R^aJ^{-1}\). Choose \(2r=a\) in \(\mathbb Z/\ell\mathbb Z\). The matrix \(D_0R^r\) fixes all the even images by conjugation and sends \(J\) to \(R^aJ^{-1}\). Sending the stable letter to this matrix therefore extends \(\rho\) to \(F\rtimes_{f_*}\mathbb Z\), the fundamental group of the half-braid mapping torus.

## The two restrictions

The closure condition makes the permutation of punctures for \(f^2\) a single cycle. Hence the permutation for \(f\) is a single odd cycle. The mapping torus has two boundary Klein bottles, from the outer boundary and the orbit of puncture boundaries. Their fibre-circle generators have odd total exponent. An inner circle is a meridian, and the outer one is the product of all \(p\) meridians up to orientation and conjugacy. Every odd word maps to a traceless determinant-one matrix of the form \(\pm R^cJ\). In particular its inverse is distinct, and the Klein-bottle relation forces the other boundary generator to swap its two eigenlines. Both boundary restrictions are irreducible. The orientable double cover of the mapping torus contains the fibre group \(F\), so the cover restriction is irreducible as well.

Theorem 3.5 now gives \(\dim\mathcal X(K)\ge2\). For the Turk's head knot, its alternating generator word is \(OE\) in the notation of Choi–Porti–Yoon. Their factorization \(b=(OE)^{(q-1)/2}O\) has \(b\tau b\tau=(OE)^q\), so the general argument applies.

## Verification status

Complete informal proof using Choi–Porti–Yoon, Theorem 3.5, for the final dimension estimate. The determinant, lift, and boundary restrictions are explicit. This statement and proof have yet to be formalized in Lean or reviewed externally. The restriction \(p,q\ge3\) excludes the unknot parameters that can enter broader conventions for the braid family.
