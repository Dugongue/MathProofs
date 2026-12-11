# The hodge.computer sextic programme: audit, map, and two corollaries

**Status: informal, not independently audited.**

This package checks the hodge.computer programme on the generalized Hodge conjecture for smooth sextic fourfolds \(X\subset\mathbb P^5\) invariant under \(\tau(X,Y)=(X,-Y)\). It also checks the hodge.computer Lean statement of the amended generalized Hodge conjecture. It maps what is proved and audits three foundations:
- Diamond's certificate equivalence;
- the strictification theorem;
- the paper equivalence for the Lean statement.

It adds two short corollaries of the hodge.computer generic criterion.

The target is \(H=H^4(X,\mathbb Q)^\tau\), which has Hodge coniveau 1 (Voisin). The conjecture predicts a divisor \(Z\) with \(H\subset\ker(H^4(X)\to H^4(X\setminus Z))\).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Map of the proved locus. The largest fully supported family (quadratic nets) has dimension 127 in \(\mathbb P^{235}\), codimension 108, moduli dimension 110 of 218. The full table and the sector results are in Proof §1. We re-derived the dimension and Hodge counts \((208,866,208)\). | CHECKED (their results) |
| 2 | Diamond's proved case (Waring rank 3) is the Fermat orbit with the block-swap involution. In \(\tau\)-coordinates this is the polarized split \(f(U{+}V)+f(U{-}V)\) with \(f\) Fermat, a member of the order-three family that hodge.computer supports via Bolognesi–Laterveer. | PROVED (coordinate change) |
| 3 | Diamond's equivalence holds for each fixed smooth \(F\): GHC for \(H\) holds iff every odd \(A\) of degree 12 has a \(q=2\) certificate. The checks cover \(q=1\) targets via \(AF\), conjugation, per-target denominators, \(F\nmid D\Leftrightarrow\gcd=1\), and smoothness. The pole bound \(D_{\rm red}^q\) along the support is also correct. | CORRECT, no gap |
| 4 | Strictification \(q\,dF(v)=A\), \(\operatorname{div}v=0\) is correct. The new support is the cone \(\pi^{-1}\pi(Z)\) over a projection from a point off \(X\), of degree \(\le 6qe\). It is lossless for existence. | CORRECT |
| 5 | Generic criterion: a dominating support family carrying one nonzero class supports everything, with \(\sum h^{2,0}\ge208\). The sector alternative is also correct. Specialization from the generic member to every smooth member holds, so "general" and "every" are equivalent forms. | CORRECT (finite enumerations not re-run) |
| 6 | **Single-certificate reduction.** GHC for \(H\) on *every* smooth even sextic is equivalent to the existence of one \(q=1\) certificate for \(A_0=X_0X_1X_2Y_0Y_1Y_2\) at one sextic with algebraically independent coefficients. | PROVED (assembly of their theorems) |
| 7 | **All-or-nothing.** At a sextic with algebraically independent coefficients, any divisor supporting one nonzero invariant primitive class supports all of \(H\). | PROVED (ours, from their criterion) |
| 8 | **Rational singularities cannot support.** At such a sextic, a supporting divisor needs non-rational or non-normal singularities of total size \(\ge208\), measured by \(h^1(R^1\pi_*\mathcal O)+h^0(R^2\pi_*\mathcal O)+h^2(\text{conductor quotient})\). So no certificate exists with denominator \(D^m\) when every component of \(X\cap V(D)\) is normal with rational singularities. | PROVED (ours) |
| 9 | The Lean `GeneralizedHodgeConjecture` / `OrdinaryHodgeConjecture` have the truth values of Grothendieck's amended GHC and of the Hodge conjecture. Checked: Hodge coniveau definition, rational vs complex, \(k=2p,c=p\), empty \(Z\), \(c=0\), \(2c>k\). | CORRECT |
| 10 | Three minor gaps in the Lean paper equivalence: (i) "largest sub-HS" needs Deligne's \(N^c\subset F^c\), which is not stated; (ii) Claim 1.1 (⇒) fails as written for disconnected \(X\) (local equations need not vanish on other components); (iii) the Gysin-twist remark is imprecise. All are repairable, and no truth value changes. | ERRATA (minor) |

No substantive error was found in the parts audited.

## Credits

- **hodge.computer**: the sextics book (families, certificate theory, generic criterion, specialization, strictification, obstructions) and the Lean statement repository with its equivalence proof.
- **R. Diamond**, arXiv:2603.29157: the residue/certificate equivalence (Theorems 2.7, 2.13, Question 3.1) and the Waring-rank-3 case.
- **C. Voisin**: Hodge coniveau 1 of \(H\), and the link to Voisin's conjecture for K3 double planes.
- Bolognesi–Laterveer (algebraic Kuga–Satake for order-three K3), Griffiths, Deligne, Mustaţă–Popa, Kollár–Larsen, Floccari: as cited by hodge.computer.
- Items 6–8 are this package's contribution. Item 6 is only an assembly.

## Open questions

1. Does some family of divisors with irrational singularities along curves (joins, cones over curve products) dominate the even sextics and carry one class? By item 8 its singularities must account for \(\ge208\) holomorphic 2-forms.
2. The one-reflection locus (dimension 161) exceeds every proved family (\(\le127\)). Their sector criterion reduces it to one residual class on one dominating family, with budget \(\ge126\).
3. Is there an a priori bound on \(\deg D\) at the generic point? Item 6 shows the problem is a single unbounded search. Any bound would make it a finite rank computation.
4. Kuga–Satake algebraicity for general K3 double planes would complete the polarized split family (rank-210 piece). This is far beyond the abelian-variety range of currently known Hodge conjecture cases.
