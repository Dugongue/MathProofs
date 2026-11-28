# Hyperbolic knots with many character branches and thick Dehn fillings

## 1. One cusp is sharp for reduced complete-intersection germs

**Theorem 1.** For each \(m\ge2\) there is a hyperbolic knot \(K_m\subset S^3\) and a character with dense \(\mathrm{SU}_2\) image at which its natural complex \(\mathrm{SL}_2\) character germ is
\[
 \Bigl(\operatorname{Spec}
 \mathbb C[s_1,\ldots,s_m]/(s_i^2-s_1^2\mid 2\le i\le m),0\Bigr)_{\mathrm{an}}
 \times (\mathbb C^{m-1},0).
\]
The curve factor is a reduced complete intersection with \(2^{m-1}\) branches and embedding dimension \(m\). The base meridian has trace \(1\), and the trace map is \(1+s_1^2\) up to an analytic reparametrization of its image. The curve factor cannot occur, even with a smooth factor, at an irreducible character of a closed orientable three-manifold. Thus one cusp is the exact minimum for this family.

**The ramified figure-eight character.** Write \(a\) for the meridional trace and \(b\) for the trace of the product of the standard meridians of the figure-eight knot. At the irreducible point \((a,b)=(1,1)\) the character curve has equation
\[
 b^2-(a^2+1)b+2a^2-1=0.
\]
The abelian factor \(b-a^2+2\) is a unit there. This equation describes the natural scheme locally, since the universal character ring of a two-bridge knot is reduced. Heusener and Porti give the corresponding \(\mathrm{SU}_2\) point with meridian trace \(-1\). Twisting by the sign character changes the trace to \(1\) and preserves the longitude. The discriminant \((a^2-1)(a^2-5)\) has a simple zero at \(a=1\). Completing the square gives the smooth curve germ and proves that \(a-1\) vanishes to order two. The eigenvalues of the meridian are \(e^{\pi i/3},e^{-\pi i/3}\), so it has order six. [Heusener–Porti, figure-eight calculation and unitary point](https://arxiv.org/pdf/2210.13888) · [Lê and Zhang, reducedness for two-bridge knots](https://letu.math.gatech.edu/Papers/AJ_Conjecture4.pdf)

Choose the meridian eigenvalue branch \(M\) with base value \(M_0=e^{\pi i/3}\). The longitude, which commutes with this regular meridian, is diagonal in the same analytic frame. Write \(L\) for its eigenvalue on the chosen eigenline. The longitude equation \(L+L^{-1}=a^4-5a^2+2\) gives \(L=-1\) at the base. Then \(s=\log(-L)\) satisfies
\[
 a^4-5a^2+4=2-2\cosh(s).
\]
The left side has derivative \(-6\) at \(a=1\). Since \(a-1\) vanishes to order two, \(s\) has order one. The implicit function theorem gives \(a-1=\phi(s^2)\) for a holomorphic \(\phi\) with \(\phi(0)=0,\ \phi'(0)\ne0\). Also \(\log(M/M_0)=\psi(s^2)\) for a holomorphic \(\psi\) with \(\psi(0)=0\), since the eigenvalue branch is regular at \(a=1\). [Figure-eight longitude calculation, Côté, §3.1.4](https://escholarship.org/content/qt6z29n3ht/qt6z29n3ht.pdf)

**Connected sums.** Let \(J_m\) be the connected sum of \(m\) figure-eight knots. The group is their iterated amalgam over the meridian. On schemes, its representations are precisely tuples agreeing on that meridian. Diagonalize the common meridian by the chosen eigenvalue branch. Each irreducible factor has a local chart given by its character germ and one diagonal conjugation parameter. To construct it, fix a nonzero off-diagonal entry of a second matrix by the effective diagonal conjugation ratio. Such an entry exists by irreducibility and remains a unit on the chart. The simultaneous residual diagonal conjugation removes one parameter. Thus the character germ of the sum is the fibre product of the \(m\) smooth character curves over the meridional trace, times \(m-1\) smooth bending directions. The fibre product has equations \(s_i^2=s_1^2\), since its trace functions are the same \(\phi(s_i^2)\) with \(\phi\) locally invertible. The diagonalization and gauges give mutually inverse analytic operations even in the presence of nilpotents. [Côté–Manolescu, connected sums and bending](https://arxiv.org/abs/1811.07000)

The nonabelian unitary figure-eight representation gives two order-six meridians \(A,B\) with nonparallel axes in the unit quaternions. Conjugate the second summand by a unitary matrix centralizing \(A\). This rotates the axis of its second meridian \(B'\) around the axis of \(A\). The trace of \(BB'\) varies nontrivially, because the dot product of the two axes is \(u^2+(1-u^2)\cos\theta\) for \(|u|<1\) and the imaginary part of \(B\) is nonzero. Choose a bend with nonintegral rational trace. The product has infinite order by integrality of traces of finite-order matrices. A proper infinite closed subgroup of \(\mathrm{SU}_2\) has a torus as its identity component and lies in its normalizer. Elements outside that torus have order four. The two noncommuting matrices \(A,B\) of order six cannot both be in the torus. Thus the combined representation is dense in \(\mathrm{SU}_2\).

**Hyperbolic knot replacement.** The perfect-kernel version of Kawauchi's knot imitation, recorded in Cochran's proof of Corollary 2.10, gives a degree-one map from a hyperbolic knot exterior in \(S^3\) to the exterior of \(J_m\), relative to the common peripheral framing and with perfect kernel on fundamental groups. Its group map is onto. Both groups are finitely presented, so the kernel is finitely normally generated. In the full representation scheme of the source, let \(I\) be the ideal of the matrices of those generators minus identity. Modulo \(I^2\) the kernel maps into an abelian congruence group. Perfectness gives \(I=I^2\), so its vanishing locus is open and closed by Nakayama's lemma. That locus is exactly the full scheme of representations factoring through the target. Taking invariants preserves this open-and-closed decomposition. The character germ, its peripheral trace and eigenvalue formulas, and the dense image all transfer without additional smooth variables. [Cochran, Corollary 2.10 and its proof](https://msp.org/agt/2004/4-1/agt-v4-n1-p19-s.pdf) · [Kawauchi's hyperbolic imitation](https://ir.library.osaka-u.ac.jp/repo/ouka/all/8213/ojm26_04_02.pdf)

The curve ring is free of rank \(2^{m-1}\) over \(\mathbb C[s_1]\), by its separate monic equations in the other variables. Inverting \(s_1\) exhibits the \(2^{m-1}\) lines \(s_i=\pm s_1\) separately. Torsion-freeness proves reducedness. The equations are a regular sequence, and their zero linear parts give embedding dimension \(m\). The fibre at meridional trace \(1\) has equations \(s_i^2=0\) for all \(i\). This fibre is the critical scheme of \(\sum_i s_i^3\), times the bending space.

**Why zero cusps are impossible.** A reduced local complete intersection with a critical presentation is smooth. Here is a proof that also works formally. In a minimal ambient ring a critical presentation remains a gradient ideal, by solving off the nondegenerate Hessian block and substituting into the potential. An isomorphism of minimal presentations lifts to a change of smooth ambient coordinates with invertible linear part. Write the resulting ideal as \((\partial_1F,\ldots,\partial_nF)\), and relabel \(d\) of these derivatives that generate it minimally. For \(j>d\), write \(\partial_jF=\sum_{i\le d}a_{ji}\partial_iF\). The independent vector fields \(\partial_j-\sum_{i\le d}a_{ji}\partial_i\) annihilate \(F\). Compose their local flows starting from a transverse \(d\)-dimensional coordinate subspace. The parameter map is locally invertible by its derivative at the base point. In these coordinates the potential is independent of the \(n-d\) flow variables. The formal proof uses the same power-series flows. Thus the critical locus splits off \(n-d\) smooth coordinates. For a local complete intersection, \(d\) is the codimension, so the remaining factor is zero-dimensional. Reducedness makes it a point.

The natural character germ of a closed orientable three-manifold at an irreducible \(\mathrm{SL}_2\) character is critical by the Heegaard Lagrangian intersection. The curve in the theorem is singular, reduced and a local complete intersection, also after a smooth product. The preceding argument excludes it and proves that the cusp count is sharp. [Abouzaid–Manolescu, closed critical-locus construction](https://doi.org/10.4171/jems/994) \(\square\)

## 2. Closed hyperbolic rational homology spheres with thick transverse germs

**Theorem 2.** For every odd \(m\ge3\), infinitely many integer Dehn fillings of \(K_m\) are closed orientable hyperbolic rational homology spheres with a dense \(\mathrm{SU}_2\) character whose natural germ is a smooth factor of dimension \(m-1\) times an Artinian complete intersection. The Artinian factor has Hilbert series \((1+t)^{m-1}\), length \(2^{m-1}\), and maximal-ideal nilpotence index \(m\).

**Proof.** The connected-sum longitude is the product of the summand longitudes. On the common eigenline its eigenvalue is \((-1)^m\exp(\sum_i s_i)\), independent of bending. The peripheral identification preserves the formula on the hyperbolic knot. For odd \(m\), integer fillings along \(\mu^p\lambda\) with \(p\equiv3\pmod6\) kill the slope at the base representation, since \(M_0^p=-1\). They keep the same image. For sufficiently large \(|p|\) the fillings are hyperbolic, and their first homology is \(\mathbb Z/|p|\) from the knot abelianization. [Thurston, hyperbolic Dehn filling](https://library.slmath.org/books/gt3m/)

In the diagonal frame the slope relation is exactly the analytic equation
\[
 \sum_{i=1}^m s_i+p\psi(s_1^2)=0.
\]
One eigenvalue near one must equal one and the other is its inverse. Its logarithm gives the displayed equation with the full ideal of the slope relation. Eliminate \(s_m\). The leading forms of the other \(m-1\) equations are
\[
s_i^2-s_1^2\quad(2\le i<m),\qquad
(s_1+\cdots+s_{m-1})^2-s_1^2.
\]
They have only the common zero at the origin. A nonzero solution would give an odd number of signs with \(s_i=\pm s_1\) and \(\sum_i s_i=0\). These quadrics form a homogeneous system of parameters and hence a regular sequence. They generate the associated graded ideal of the full equations: if their leading terms cancel in an expression, use their homogeneous Koszul syzygies and subtract the corresponding syzygies on the full generators to increase the least order of the summands. Repeating exposes the leading term of any given nonzero element of the ideal. The Hilbert series is therefore \((1-t^2)^{m-1}/(1-t)^{m-1}=(1+t)^{m-1}\). In particular degree \(m-1\) is nonzero and higher degrees vanish, giving the stated nilpotence index and length. The bending parameters remain free. \(\square\)

**Scope.** These are informal proofs. The ramification and connected-sum setup have the cited precedents. The conclusions concern full unmarked character germs, the attained cusp count for the reduced complete intersections, and thick transverse schemes in closed hyperbolic fillings.
