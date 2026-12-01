# Average-case special-linear tensor isomorphism

The fixed-field square-tensor question is open in this work. The target is a randomized algorithm with running time polynomial in \(n\), with decision queries for ordinary tensor isomorphism over the same fixed field \(\mathbb F_q\). It should decide \(\mathrm{SL}(n,q)^3\)-equivalence for a \(1-o(1)\) fraction of uniform first inputs \(A\), against every \(n\times n\times n\) target \(B\). The oracle may receive polynomial-size ordinary tensor instances. Over \(\mathbb F_2\), the two groups coincide. The target concerns the reverse direction \(\mathrm{TI}_{\mathrm{SL}}\le_T\mathrm{TI}\).

| Input | Proven result |
| --- | --- |
| Square tensors, varying field | One ordinary TI query plus a central Koszul determinant test. For odd \(n\), \(w=\binom{n}{(n-1)/2}\), and \(\gcd(nw,q-1)=1\), the test works on at least \(1-nw/q\) of uniform sources against every target. It is polynomial in \(n,\log q\) when \(n=O(\log\log q)\). The nonvanishing construction works in every characteristic. |
| Square tensors, fixed field | One ordinary TI query and expected \(q^{n/2}\operatorname{poly}_q(n)\) Las Vegas work on a positive fraction of uniform sources against every target. Positive signed instances yield an explicit transporter. |
| Rectangular tensors, fixed field | A deterministic polynomial-time algorithm without an oracle for \(n\times n\times r\) when \(r=\Theta(\log_q n)\), on a \(1-n^{-\Omega_q(1)}\) fraction of uniform sources against every target. |
| Square tensors with one matched projective slice | Polynomial-time recovery on explicit, checkable source classes. Two alternatives recover an ordinary transporter. Two other tests directly read its determinant product. |

## Proofs

- [Central Koszul nonvanishing and the large-field reduction](Orientation.md)
- [Canonical pointed records and square-root enumeration](Covariants.md)
- [Spectral matching in logarithmic third dimension](SpectralSlices.md)
- [Transporter and determinant recovery from one matched slice](Queries.md)
- [Lean scope and independent review](Verification.md)

## Relation to the square-tensor target

A uniform fixed-field cube has only the ineffective scalar triples as its ordinary stabilizer with probability \(1-q^{-\Omega(n^2)}\). On such a source, any ordinary transporter determines a single determinant class modulo those scalar triples. Testing that class is elementary when a transporter is available. Recovering the class or an ordinary transporter from TI decisions in polynomial time is the remaining step in the fixed-field square setting.

We tried direct queries for the determinant class and matching a slice with a constrained isomorphism query. The one-slice constructions give exact recovery once the matching pair is available. The trace-hull construction supplies a positive density of usable slices and a complete pointed record, which gives square-root enumeration. The characteristic-polynomial fingerprints match slices directly on the logarithmic-width format. The Koszul reduction removes matching entirely on the stated large-field family. Its cost is governed by the size of the exterior power and its field-order conditions.

The trace-hull method builds on the trace invariant for matrix-code conjugacy. Its use here is after normalizing an invertible tensor slice. The sequence of separating invariant sectors and recovering coordinates draws on the earlier lattice and symplectic calculations. The existing average-case complexity results also discuss the open problem of subexponential algorithms for ordinary square 3-tensors without a decision oracle. [Li–Li–Qiao–Tao–Wang, Sections 1.4, 1.5 and 3.2](https://arxiv.org/html/2604.00591v2)
