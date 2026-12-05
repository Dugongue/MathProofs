# Exact ordinary rank-two completion over formally real fields

## Parsimonious realization without extra affine variables

**Theorem 1.** From an affine finite-type scheme \(X/\mathbb Q\), presented by arithmetic circuits, one can construct a binary partial matrix with a prescribed \(2\times2\) identity block in polynomial time. Its ordinary rank-at-most-two completion scheme is naturally a principal open \(D(p)\subseteq X\). This inclusion induces a bijection
\[
C_M(K)\simeq X(K)
\]
for every formally real field \(K\). The construction and projection do not depend on a choice of ordering on \(K\). Both maps on field points are explicit. The statement about the principal open holds as schemes, including for nonreduced \(X\).

Treat a rational coefficient as an equation with integer coefficients using its nonzero denominator, and treat integer constants using fixed binary-depth circuits from \(0,1\), additions, and subtraction. Add a variable for each intermediate wire and the circuit equation defining it. Eliminating these variables gives the original coordinate ring over \(\mathbb Q\). Thus it is enough to handle bounded-arity, bounded-degree equations with bounded integer coefficients.

For each wire value \(x\), introduce unit variables \(a,b\) and impose
\[
a+2ab=b^2+a^2+1.
\]
With \(x=b-a\) the identity is exactly \(a=x^2+1\), hence \(b=x^2+x+1\). Conversely these polynomials define \(a,b\) uniquely. Both are strictly positive in every ordered field: for \(b\), use \(4b=(2x+1)^2+3\). This argument uses positivity at field points to establish invertibility there, while the scheme equations only impose invertibility.

Replace every wire in every original equation by \(b-a\), expand, and move its negative monomials to the opposite side. Add \(1\) to both sides. Evaluate each side by multiplication and repeated addition of units, treating each introduced output as a new unit. Identify the final output on both sides. Do the same for the displayed pair equation, which already presents both sides as positive sums. Every monomial and every partial sum is then strictly positive at a point over an ordered field. All operation outputs are uniquely determined by the original wires, and the number of operations for each circuit gate is bounded independently of \(X\). Consequently this gate scheme is \(D(p)\) in \(X\), where \(p\) is the product of the coded wires and all operation outputs. It can be represented by a polynomial-size arithmetic circuit. A formally real field admits an ordering, so all its points lie in \(D(p)\); the construction of the maps uses only field operations.

Here is the matrix realization of the unit gates. With the leading identity prescribed, write the matrix as \(\left(\begin{smallmatrix} I_2&B\\ A&D\end{smallmatrix}\right)\). Its \(3\times3\) minors generate the ideal of \(D-AB\), since those entries are minors using the anchor and the whole matrix factors through two coordinates when \(D=AB\). Thus only row-column pairings in two coordinates need to be prescribed. Any fixed signed axis or vector with both coordinates \(\pm1\) used below can be forced by binary pairings. First pin \((1,1)\); pin one coordinate to \(1\) and pair with \((1,1)\) to obtain \((1,-1)\) and \((-1,1)\). Unit pairing with these vectors and a zero coordinate gives negative axes. This works in either orientation.

For a unit wire \(u\), use row \(R=(u,1)\). Introduce column \(U=(i,0)\) with \(RU=1\); introduce row \(E\) with \(E(1,-1)^{\mathsf T}=0\) and \(EU=1\); introduce column \(V=(0,j)\) with \(EV=1\). These equations force \(i=j=u^{-1}\) and \(E=(u,u)\). Also introduce column \(L=(-1,\ell)\) with \(RL=0\), row \(Q=(0,q)\) with \(QL=1\), column \(W\) with \((1,-1)W=0\) and \(QW=1\), and row \(P=(p_0,0)\) with \(PW=1\). They uniquely force \(\ell=u\), \(q=p_0=u^{-1}\) and \(W=(u,u)^{\mathsf T}\). Pairings with \(U,V\) can now pin either coordinate of a fresh row to \(u\); pairings with \(P,Q\) do the same for a fresh column. All equations use only specified \(0,1\) values. For a product \(uv=w\), pair row \((u,w)\) with column \((v,-1)^{\mathsf T}\) to give zero. For a sum \(u+v=w\), use unit labels \(r,s\), impose \(rw=u,sw=v\), and pair \((r,s)\) with \((1,1)^{\mathsf T}\) to give \(1\). The new labels are exactly \(u/w,v/w\). An equality of labels can share the same label, and the constant \(1\) can be pinned to the anchor. Distinct constraints have fresh rows or columns where needed. Eliminating all auxiliary coordinates works over any commutative \(\mathbb Q\)-algebra because only designated units are inverted. In particular the scheme is precisely \(D(p)\) and each point determines the full completed matrix, including entries that were not observed.

For example, if \(X\) is the Boolean assignment scheme of a Boolean circuit, its coordinate ring before the final acceptance tests is a product of copies of \(\mathbb Q\), one per assignment. The terms inverted by the compiler are nonzero in every surviving copy. The completion scheme is therefore the same finite reduced scheme, with one point per accepting assignment and no extra points over any field extension of \(\mathbb Q\). In particular counting rational completions is parsimoniously \(\#\mathrm P\)-hard even on this class of zero-dimensional finite reduced schemes.

## Exact arithmetic traces and everywhere-local solubility in smooth completion schemes

**Theorem 2.** From any affine finite-type \(X/\mathbb Q\) one can compute a binary partial matrix whose ordinary rank-two completion scheme is smooth and geometrically integral, has a point over \(\mathbb R\) and every \(\mathbb Q_p\), and has its rational points explicitly in bijection with \(X(\mathbb Q)\). The theorem requires a computable construction; the smoothness choice below has no claimed polynomial time bound.

For explicitness use the previously proved rational smoothing construction. Present \(X\) by equations \(f_i=0\) in \(m\) variables. Fix
\[
h(u)=(u^2-13)(u^2-17)(u^2-221).
\]
If every defining equation is identically zero, apply Theorem 1 directly to \(\mathbb A^m\); its origin is a rational point, and the resulting nonempty open is smooth and geometrically integral. Otherwise put
\[
L(x,u)=\left(\sum_i f_i(x)^2+u^2\right)h(u),\qquad
V_c\colon\quad z^3+z=c^2 L(x,u)^2.
\]
Over \(\mathbb Q\), the affine rational points of \(Y^2=z^3+z\) are just \((z,Y)=(0,0)\). If \(z=a/b>0\) in lowest terms, the required square makes \(ab(a^2+b^2)\) a square integer. The three factors are pairwise relatively prime, so \(a,b,a^2+b^2\) are squares, contradicting Fermat's right-triangle descent. If \(z<0\), then \(z^3+z<0\); \(z=0\) forces \(Y=0\). Applied with \(Y=cL\), this yields \(z=0,L=0\). The polynomial \(h\) has no rational root, so the rational solutions are exactly \((x,0,0)\) for \(x\in X(\mathbb Q)\).

The cubic is monic in \(z\) and irreducible over \(\overline{\mathbb Q}(x,u)\). A factorization of a cubic would give a rational function root, hence a rational map to the smooth projective curve \(Y^2=z^3+z\) with nonconstant \(Y=cL\). Restrict to an affine line on which \(L\) is nonconstant and the rational functions are defined generically. The map extends to \(\mathbb P^1\) by properness and cannot be nonconstant by Riemann–Hurwitz. Geometric integrality follows from the irreducible monic polynomial. On a possible singular point, \(3z^2+1=0\) gives \(z^3+z=2z/3\ne0\); therefore \(L\ne0\) and all partials of \(L\) vanish. There are only finitely many values of \(L\) on its critical locus, since in characteristic zero the differential of its restriction to each irreducible component vanishes at the generic point, forcing the value to be constant. Each nonzero critical value and each of the two choices of \(z\) rules out at most two values of \(c\). Enumerating nonzero integers and testing the Jacobian ideal finds a smooth \(V_c\).

Every completion \(K=\mathbb Q_p\) or \(\mathbb R\) contains a root \(r\) of \(h\). For odd \(p\) other than \(13,17\), the product of two nonsquare residue classes is square, so one of \(13,17,221\) is a nonzero square modulo \(p\) and lifts. For \(13\) use \(17\equiv4\); for \(17\) use \(13\equiv8^2\bmod 17\). At \(2\) use \(17\equiv1\bmod8\); at \(\mathbb R\) use a positive radicand. The point \(x=0,u=r,z=0\) of \(V_c(K)\) comes from the formally real field \(\mathbb Q(r)\) embedded in \(K\), since every root of \(h\) is real algebraic. Theorem 1's principal open contains it before and after that embedding. That open is consequently nonempty and remains smooth and geometrically integral. It preserves all rational points, completing the proof.

## Antecedents

Shitov's general matrix-completion reduction is at rank three. The portfolio's prior binary rank-two construction realizes an open of \(X\times\mathbb A^k\); its projection has typically infinite fibres over rational points because it uses freely chosen unit shifts. The exact positive polynomial parametrization here removes those shifts and thus preserves counts and the birational type whenever \(X\) is geometrically integral with a formally real point. Local solubility survives because the smoothing's exhibited local witnesses already come from real algebraic fields. The result uses ordinary rank. Shitov's other universality theorem concerns nonnegative rank. [Shitov, ordinary matrix completion at rank three](https://arxiv.org/abs/1611.01559) · [Shitov, nonnegative-factorization universality](https://arxiv.org/abs/1606.09068) · [Portfolio, prior binary rank-two realization and smoothing](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/RankTwoGeometricUniversality/PROOF.md)

