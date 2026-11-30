# A precision gap for arbitrary support with a fixed algebraic coefficient alphabet

Use the setup of [Theorem 2 in Tensors.md](Tensors.md#2-a-polynomial-precision-gap-for-hecke-marked-unitary-transport). At each endpoint jointly distinct diagonal Hecke marks identify the lines. The entries of the marks and tensors are integral with all-embedding bound \(H\) in a number field \(K\subset\mathbb C\) of degree \(D\). Axiom's Ramanujan–Petersson proof provides such a bound for integer polynomial expressions in the Hecke coefficients and Satake roots. [Axiom, technical report pp. 5–7](https://github.com/AxiomMath/RamanujanPetersson/blob/main/TechnicalReport.pdf)

**Theorem.** Keep arbitrary tensor support and impose any subset of mode determinant-one conditions. Suppose the nonzero tensor coordinates at both endpoints use an alphabet of at most \(a\) distinct algebraic integers. For every fixed \(a\), sufficiently small error in the sense of the Hecke-marked unitary comparison forces exact unitary transport. The reciprocal threshold below has logarithm polynomial in the explicit system parameters \(D,N,m,\log H,\log M_0,\log r\), where \(N,r,M_0\) are as before and \(m\) bounds the number of phase equations including determinant rows. The exact phases can be described by products and roots of elements of \(K\).

First require the same label, support and modulus thresholds from Theorem 2, with the same constants \(\eta=(2H)^{1-D}\) and \(\kappa=1+\sqrt2\,\eta^{-1}\max(rH\sqrt{M_0},N)\). The requirements are \(\varepsilon<\eta/2\), \(\kappa\varepsilon<H^{1-D}\) and \(\kappa\varepsilon<(2H^2)^{-(D^2-1)}/(2H)\). The proof there gives matched lines, equal support and equal moduli, a phase matrix \(A\) with at most \(m\) rows and \(N\) columns, and phases \(z\) with
\[
|z^{A_i}-b_i|\le \kappa\varepsilon H^{D-1}.
\]
The \(b_i\) are ratios of nonzero coordinates, or permutation signs for determinant rows, and have unit modulus. There are at most \(a^2+1\) distinct right sides other than \(1\), and each has logarithmic Weil height at most \(2\log H\). The latter follows from the height bound \(\log H\) for the integral coordinates and \(h(y/x)\le h(y)+h(x)\).

## Short binary descriptions for generators of the full relation lattice

Put \(Q=\max(1,m^2)N!r^N\), taking \(r\ge1\). The lattice \(\{w\in\mathbb Z^m:wA=0\}\) has a generating set in which every vector has \(\ell_1\)-norm at most \(Q\). If fewer than \(m\) rows are present, use their actual number in this calculation and retain the stated upper bound. Rank zero gives the standard basis. Otherwise choose a maximal square nonsingular minor \(A_{I,J}\) of size \(\rho\), and put \(\Delta=|\det A_{I,J}|\ge1\). Both \(\Delta\) and the absolute determinants formed by replacing a row by a row of \(A\) are at most \(N!r^N\), by the determinant expansion.

Values of \(w\) outside \(I\) determine those on \(I\) uniquely over \(\mathbb Q\) by \(wA_{*,J}=0\). These equations imply \(wA=0\) since the columns in \(J\) span the column space. By Cramer's rule the determined values have denominator \(\Delta\) and numerators given by linear forms in the free coordinates with coefficients bounded by \(N!r^N\). The projection of the relation lattice onto the free coordinates consequently contains \(\Delta\mathbb Z^{m-\rho}\). Use all representatives of its residue vectors modulo \(\Delta\), chosen coordinatewise in \([0,\Delta-1]\), together with \(\Delta\) times each free-coordinate vector. Their unique integral lifts generate the original lattice. Every free coordinate of a lift has magnitude at most \(\Delta\), and each pivot coordinate has magnitude at most \((m-\rho)N!r^N\). This gives the \(\ell_1\) bound \(Q\). This generating-set argument uses no enumeration in the repair algorithm below.

## Separation by logarithmic forms

Let \(s=a^2+2\), \(B_0=3+2Q\), and
\[
C(s,D)=18(s+1)!s^{s+1}(32D)^{s+2}\log(2sD),\qquad
\tau=\frac2\pi\exp\big(-C(s,D)(\pi+2\log H)^s\log B_0\big).
\]
For any relation generator \(w\), put \(P=\prod_i b_i^{w_i}\). If \(P\ne1\), group equal nontrivial right sides, writing \(P=\prod_j \gamma_j^{e_j}\) with \(\sum_j|e_j|\le Q\). Their principal logarithms are purely imaginary. Choose an integer \(k\) so that
\[
\Lambda=\sum_j e_j\log \gamma_j-2k\log(-1)
\]
has imaginary part in \([-\pi,\pi]\). Then \(\Lambda\ne0\), \(|2k|\le Q+1\), and \(e^\Lambda=P\). After combining any repeated \(-1\) term and dropping zero terms, there are at most \(s\) logarithms, over a number field of degree at most \(D\), and integer coefficients of magnitude at most \(B_0\). The modified heights in Baker–Wüstholz are bounded by \(\max(2\log H,\pi,1)\) and the coefficient height by \(\log B_0\). Thus \(|\Lambda|\) is at least the exponential term in \(\tau\). Since \(|e^{i\theta}-1|\ge2|\theta|/\pi\) on \(|\theta|\le\pi\), we get \(|P-1|\ge\tau\). [Baker–Wüstholz, *Logarithmic forms and group varieties*](https://doi.org/10.1515/crll.1993.442.19) · [Wüstholz's statement of the height bound, p. 6](https://assets.cambridge.org/97805218/07999/excerpt/9780521807999_excerpt.pdf)

On the other hand \(z^{wA}=1\), and multiplication and integer powers of unit-modulus complex numbers give \(|P-1|\le Q\kappa\varepsilon H^{D-1}\). Impose the additional bound \(\varepsilon<\tau/(Q\kappa H^{D-1})\). Then every integral relation generator holds exactly on \(b\), and hence every integral relation holds. The threshold has polynomial logarithmic reciprocal for fixed \(a\), since \(\log Q=O(\log(2m)+N\log(2Nr))\).

## Exact algebraic repair

Use Smith normal form \(UAV=S\) with integer unimodular \(U,V\). Transform the right sides by the row operations, replacing \(b\) by the tuple whose \(i\)-th entry is \(\prod_j b_j^{U_{ij}}\). On a zero row the resulting right side is \(1\), because \(U_i\) then belongs to the integral relation lattice. For each nonzero diagonal \(d_i\) of \(S\), take any \(d_i\)-th root of its transformed right side, and assign \(1\) to all free variables. Every root has unit modulus. Reversing the variable change gives exact phases \(z_i\). More concretely, if \(u\) is the solution in Smith coordinates, then \(z_j=\prod_i u_i^{V_{ji}}\). The resulting monomial maps meet every tensor, mark and determinant condition by construction.

Polynomial bit algorithms for Smith normal form compute the unimodular multipliers with polynomially many bits. Thus products, powers and roots of elements of \(K\) give a polynomial-size symbolic description of the repaired witness, even when a fully expanded coefficient field would be large. [Kannan–Bachem](https://doi.org/10.1137/0208040)

For example all support patterns of three-way arrays with coefficients in a fixed alphabet of bounded size are covered. Repeated slots and mode determinant constraints require arbitrary integer exponents and may destroy total unimodularity. The field of the repaired witness can be larger than \(K\). This is an informal theorem on the precision sufficient for exact repair of the marked unitary orbit test.
