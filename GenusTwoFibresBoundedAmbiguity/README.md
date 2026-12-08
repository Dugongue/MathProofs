# Two-unknown Diophantine families with genus ≥ 2 fibres have bounded ambiguity

Status: **written proof, not independently audited.** It depends on two announced theorems (December 2026, full proofs not yet public), named below.

## Results

| # | Statement | Status |
|---|---|---|
| G1 | If every fibre U(x̄, y₁, y₂) = 0 is irreducible over Q̄ of geometric genus ≥ 2, then every fibre has at most c(U) rational points, with c(U) depending only on deg_y U | PROVED from announced UniformMordellCountSharp |
| G2 | All rational points of all fibres have logarithmic height O(1 + input length) | PROVED from announced MordellPlaneCurves |
| G3 | S_U ∈ UP_{≤c(U)} ⊆ FewP ⊆ SPP ∩ ⊕P | PROVED from announced (G1, G2) + KNOWN (Köbler–Schöning–Torán; Cai–Hemachandra) |
| G4 | If S_U is NP-hard (many-one), then NP = UP_{≤c(U)} | PROVED from announced |
| — | Genus-0 fibres allow NP-completeness (Manders–Adleman, αy² + βz = γ) | KNOWN |
| — | Genus-1 two-unknown families: can they be NP-hard? | OPEN |
| — | Every UP set has a two-unknown representation with genus ≥ 2 fibres? | OPEN |

For one parameter, it suffices that the generic fibre is irreducible of genus ≥ 2; the finitely many exceptional inputs are tabulated.

## Known versus new

- KNOWN: the counting-class inclusions; Manders–Adleman; Caporaso–Harris–Mazur (uniform bounds from Bombieri–Lang). The two announced statements are used as stated.
- Not found in the literature: the complexity consequence G3/G4, i.e. that uniform Mordell turns fixed-shape genus ≥ 2 families into bounded-ambiguity NP sets, so that NP-hardness at fixed shape needs genus ≤ 1 fibres unless NP has constant ambiguity.

## Weakest step

The announced statements themselves. Among the steps proved here, the weakest is the reduction from the generic fibre to all fibres in the one-parameter case.

## Open questions

1. Genus 1: a uniform bound on integral points, or an NP-hard two-unknown genus-1 family.
2. Is UP_{≤c} = UP_{≤c'} for fixed c < c'? (Classical and open; it decides whether the constant c(U) matters.)
3. Extensions to m ≥ 3 unknowns via the essential fibre (Zariski closure of witnesses) instead of the full hypersurface.

## Credits

J. Alpöge (announced statements); L. Caporaso, J. Harris, B. Mazur; K. Manders and L. Adleman; J. Köbler, U. Schöning, J. Torán; J.-Y. Cai, L. Hemachandra; R. Hartshorne.

See [Proof.md](Proof.md).
