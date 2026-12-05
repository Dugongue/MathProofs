# Quadratically delayed phase information in binary quantum Markov output

## Theorem

For every integer \(D\ge2\) there is an explicit circle of primitive pure-ancilla quantum Markov chains with memory dimension \(D\) and binary physical output. All members have one common rational memory channel and one common faithful rational stationary state. Put \(L_D=(D-1)^2+1\).

1. All members have the same stationary output density matrices at lengths below \(L_D\).
2. One matrix element of the length-\(L_D\) stationary output identifies the parameter \(z^D\), where \(z\) is the unit-modulus phase indexing the chains. Thus two parameters with different \(D\)-th powers are already distinguished at that length.
3. Two parameters with the same \(D\)-th power are related by a memory-unitary conjugation and a common Kraus phase, and have identical outputs at every length. The whole exact parameter quotient is therefore visible first at \(L_D\).
4. The matrices of two inequivalent choices may all have entries in \(\mathbb Q(i)\).
5. The spectra of all output marginals are identical throughout the circle, even after the states themselves start to distinguish the parameter. The joint output probabilities in the labeled basis are also identical at all lengths.

Consequently any worst-case exact stationary reconstruction method for primitive pure-ancilla memories of dimension at most \(D\) needs marginals reaching length at least \(D^2-2D+2\), even with binary outputs and even if the memory channel and its stationary state are given. Together with the portfolio's \(2D^2-1\) reconstruction bound, this gives the exact quadratic order of growth.

## Construction and primitivity

Use the memory basis \(e_0,\ldots,e_{D-1}\), with cyclic indices, and put \(h=D-2\). Fix \(c=3/5\) and \(s=4/5\). Define
\[
 K_0 e_j = 
 \begin{cases}c\,e_{j+1}&j=h,\\ e_{j+1}&j\ne h,\end{cases}
 \qquad
 K_1(z)=z s\, |e_0\rangle\langle e_h| .
\]
The physical isometry is \(v\mapsto K_0v\otimes|0\rangle+K_1(z)v\otimes|1\rangle\), since \(K_0^*K_0+K_1(z)^*K_1(z)=I\). Its memory transfer channel in the Schrödinger picture is independent of \(z\); the phase disappears from \(K_1(z) X K_1(z)^*\). Each term maps diagonal matrices to diagonal matrices. Set
\[
 q=\frac{1}{D-1+c^2},\qquad
 \sigma=\operatorname{diag}(\underbrace{q,\ldots,q}_{D-1\text{ entries}},c^2q).
\]
Every vertex from \(1\) through \(h\) receives the full stationary weight \(q\) of its preceding vertex. Vertex \(D-1\) receives \(c^2q\) from \(h\), and vertex \(0\) receives \(c^2q+s^2q=q\). This also covers \(D=2\), for which the shortcut goes from \(0\) to itself. It proves stationarity, strict positivity, and rationality of \(\sigma\).

Every nonzero word containing a \(1\) is a nonzero multiple of a single matrix unit. For any initial basis index \(x\) and final index \(y\), use the \(0\)-cycle to reach \(h\), make one short cycle from \(h\) back to itself using the shortcut, and later use the \(0\)-cycle to reach \(y\). One may pad at \(h\) with cycles of lengths \(D-1\) and \(D\). Every sufficiently large integer is a nonnegative combination of those lengths: choose the number \(a\in\{0,\ldots,D-2\}\) of \(D\)-cycles to match the required length modulo \(D-1\) and fill a nonnegative remainder with \((D-1)\)-cycles. There are only finitely many pairs \(x,y\), so one common sufficiently large length has a nonzero Kraus word containing \(1\) for every matrix unit \(|e_y\rangle\langle e_x|\). For any nonzero \(X\ge0\), choose \(x\) with \(X_{xx}>0\). The words for that \(x\) and all \(y\) contribute a diagonal positive definite operator to the channel power at the common length. The remaining Kraus terms are positive semidefinite. Thus the channel is primitive.

## Visibility at exactly the claimed length

For a binary word \(w=w_1\cdots w_\ell\), the operator \(K_w(z)=K_{w_\ell}(z)\cdots K_{w_1}(z)\) sends each basis vector either to zero or to a multiple of the basis vector reached by the indicated labeled walk. It has phase factor \(z^{b(w)}\), with \(b(w)\) the number of \(1\)'s in \(w\). The stationary output entry for two words \(w,v\) of length \(\ell\) is
\[
 \rho_\ell(z)_{w,v}
   =\operatorname{Tr}\bigl(K_w(z)\sigma K_v(z)^*\bigr)
   =z^{b(w)-b(v)}\rho_\ell(1)_{w,v}.
\tag{1}
\]
Because \(\sigma\) is diagonal, a nonzero contribution to this trace requires a common starting vertex and a common final vertex for the two walks. All nonzero amplitudes for phase \(1\) are positive real numbers. The ordinary edge advances the cyclic coordinate by \(1\) modulo \(D\) and the shortcut by \(2\). Thus any pair contributing to (1) has \(b(w)\equiv b(v)\pmod D\).

Any consecutive occurrences of label \(1\) in a nonzero word are separated in their positions by at least \(D-1\). After taking \(h\to0\), a path must use at least \(D-2\) ordinary steps to reach \(h\) again before taking the next shortcut. If \(\ell<L_D\), no contributing word can contain \(D\) shortcuts. The congruent shortcut counts therefore coincide. Equation (1) is independent of \(z\) at every such length.

At \(L_D\), the word \(w=(1\,0^{D-2})^{D-1}1\) has \(D\) shortcuts, starts only at \(h\), and ends at \(0\). The word \(v=0^{L_D}\) also sends \(h\) to \(0\), since \(L_D\equiv 2\pmod D\). Their output entry is
\[
 \rho_{L_D}(z)_{w,v}=r_D z^D,\qquad
 r_D=\sigma_{hh}\,\|K_w(1)e_h\|\,\|K_v(1)e_h\|>0 .
\]
This recovers \(z^D\) by one explicitly specified complex entry. Conversely, if \(z'/z=\omega\) with \(\omega^D=1\), the diagonal unitary \(Ue_j=\omega^j e_j\) satisfies \(UK_0U^*=\omega K_0\) and \(UK_1(z)U^*=\omega^2 K_1(z)\). Multiplying both conjugated operators by the common phase \(\omega^{-1}\) gives the tuple for \(z'\). Such a gauge change leaves stationary output unchanged. Algebraic phases suffice, and \(z=1\), \(z'=(3+4i)/5\) are two rational-complex examples. Indeed a root of unity would make \(z'+\overline{z'}=6/5\) an algebraic integer, which is impossible for that rational number.

Equation (1) also gives \(\rho_\ell(z)=\operatorname{diag}(1,z)^{\otimes\ell}\rho_\ell(1)\operatorname{diag}(1,z)^{*\otimes\ell}\). The physical basis is fixed in the reconstruction problem. Its basis-diagonal probabilities and the spectra of the density matrices are phase-independent at every length, even though the matrices are no longer equal at the stated horizon. Tracing out any subset commutes with this product of physical unitaries, so spectral data for nonconsecutive marginals have the same blindness.

## Sources and verification

The support graph is the classical extremal Wielandt graph. The two Kraus support patterns are, after cyclic relabelling, those of Sanz, Pérez-García, Wolf and Cirac's Example 1, for which they derive the matrix-word spanning index. The present claim addresses the first stationary observable of an output phase which is invisible to the memory channel itself. The proof adds normalization, the common stationary law, the exact no-interference argument below the quadratic length, and a detecting entry at that length. Guţă and Kiukas establish primitive identification from the entire stationary output; the portfolio supplies deterministic finite reconstruction with a general \(2D^2-1\)-site marginal. The result here establishes why a uniform subquadratic length cannot suffice. This is a written proof. Publication priority for the finite-length assertion remains provisional. [Sanz–Pérez-García–Wolf–Cirac, Example 1](https://arxiv.org/abs/0909.5347) · [Guţă–Kiukas](https://arxiv.org/abs/1402.3535) · [Finite reconstruction](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/InvariantConjectures/Quantum.md)
