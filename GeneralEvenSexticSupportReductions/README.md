# General even sextic fourfolds: reductions and obstructions for divisor support

**Status: informal, not independently audited.** The generalized Hodge conjecture for the general smooth even sextic fourfold is still OPEN. This package contains reductions, a deformation-theoretic obstruction formula and kills of several natural routes.

Setting (from the hodge.computer sextics programme): \(X=\{F=0\}\subset\mathbb P^5\) is a smooth sextic invariant under \(\tau(X,Y)=(X,-Y)\). \(H=H^4(X,\mathbb Q)^\tau\) has Hodge coniveau 1 (Voisin). The open question is whether it is supported on a divisor for general even \(F\). Diamond's certificates (arXiv 2603.29157) turn this into algebra.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Support for every smooth even sextic ⟺ support at the generic one ⟺ for some \(d\) the locus \(\Sigma_d\) of sextics with a Diamond certificate of denominator degree \(\le d\) contains a dense open set ⟺ a degree bound \(d\) holds on **any** Zariski-dense set of sextics. \(\Sigma_d\) is constructible. It is not shown to be closed, because degenerate limits occur. | PROVED |
| 2 | Kill: support on the union of the proved families, even with a uniform degree bound and full tangent span, gives nothing. The union lies in a proper closed subset of dimension at most 127 in \(\mathbb P^{235}\). | KILLED |
| 3 | At the Fermat sextic, \(R_6^+R_6^+=R_{12}^+\). Hence no nonzero sub-variation of coniveau \(\ge1\) of the anti-invariant \(H^4\) survives over a dominating base, and a very general even sextic has no anti-invariant Hodge classes. | PROVED |
| 4 | Necessary condition: a support that deforms over a dominating family has its Gysin image inside \(H^4(X_0,\mathbb Q)^\tau\). | PROVED |
| 5 | Any support at any smooth even sextic has \(\sum h^{2,0}\ge208\) (hodge.computer) and \(\sum h^{1,1}\ge867\) (new). | PROVED |
| 6 | Obstruction formula. An immersed threefold \(\varphi:\widetilde E\to X\) in a Calabi–Yau fourfold deforms along \(\xi\) iff \(\langle\theta_\xi\Omega,\varphi_*H^{0,2}(\widetilde E)\rangle=0\). For even sextics: first-order deformability in all even directions ⟺ \(\operatorname{pr}^-\varphi_*H^{0,2}(\widetilde E)=0\). The invariant classes being supported never obstruct. | PROVED (first order) |
| 7 | Single-point criterion: one immersed, semiregular support at one point, with Gysin image in \(H^\tau\) and a nonzero invariant (3,1) class, gives support for every smooth even sextic. | CONDITIONAL (on a Bloch-type semiregularity principle for immersions) |
| 8 | Such a support must be minimal: \(h^{2,0}(\widetilde E)=208\), with Gysin an isomorphism onto \(H^{3,1}(X)^\tau\). This is a Beauville–Donagi-type search target. | PROVED (given its hypotheses) |
| 9 | Certificate-level single-point criterion. Let \(\Psi_d\) be the polynomial system whose solutions are the Diamond certificates with denominator degree \(d\). One certificate at one sextic suffices if \(\Psi_d^{-1}(0)\) is smooth there and every even deformation of \(F\) lifts to first order. A converse holds on the reduced scheme. | PROVED |
| 10 | Uniform versions of the known mechanisms all fail. A general even sextic is not composed through any proper subspace of quadrics (presentation loci 127/175/225 < 235), so the only quotient left is \(X\to X/\tau\) itself. Additive splittings are not additive for supports. Interpolation along lines gives no information. | KILLED |
| 11 | Curve-swept supports need excess dimension \(\ge g+1\) that is stable under all even deformations (virtual dimension \(1-g\)). | PROVED (count; not a no-go) |
| — | Divisor support of \(H\) for the general even sextic | OPEN |

## Credits

- **hodge.computer** (sextics programme): the problem set-up, the proved families and their dimensions, the generic support criterion (Chapter 4, §4.4), certificate/support conversion, and the surface-section dimension counts (§4.6). Items 1–11 use these and are ours unless marked.
- **Diamond** (arXiv 2603.29157): the certificate equivalence.
- **Voisin**: the coniveau of \(H\), the link to Voisin's conjecture for K3 double planes, and specialization arguments.
- **Griffiths**: residues and the infinitesimal period map. **Horikawa**: deformations of holomorphic maps. **Bloch**: semiregularity. **Beauville–Donagi**: the model for item 8.

## Open questions

1. Are the supports constructed on the proved families immersed, and is their Gysin image contained in \(H^4(X_0)^\tau\)? This is the first test of item 7 on known data.
2. Does a semiregularity principle for immersions into Calabi–Yau fourfolds hold to all orders, as needed in item 7?
3. Is there a threefold \(\widetilde E\to X\) with \(h^{2,0}(\widetilde E)=208\) mapping isomorphically onto \(H^{3,1}(X)^\tau\)?
4. For the certificate criterion (item 9): at a certificate from a proved family, does the first-order lifting hold in the normal directions (at least 108 of them)?
5. Is there an infinite sequence of loci with a uniform certificate degree bound whose union is Zariski dense?

See `Proof.md` for the arguments.
