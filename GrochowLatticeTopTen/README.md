# Four Grochow crossovers from lattice-proof methods

Four parallel research tracks used the November 30 Anthropic lattice release, pinned at commit 487d55985d80f85f6b749248c513ec43eae38336. Each result below is a written theorem with independent mathematical review in the campaign. The rank ranges are provisional estimates against the Grochow-universe list, which favors advances on named questions, verification and novelty. [Anthropic's exact release](https://github.com/anthropics/formal-math/tree/487d55985d80f85f6b749248c513ec43eae38336/lattices)

| Proposed rank | Result | Portfolio connection |
| --- | --- | --- |
| 2–4 | **Almost-all symplectic tensor isomorphism.** For every finite field, an invariant class of density tending uniformly to one admits deterministic polynomial-time decision against an arbitrary counterpart and Las Vegas witness recovery. The proof handles the alternating operator space in characteristic two. [Proof](Tensor.md) | Combines the classical-group equivalences at item 1 with the average-case program at item 2. Symplectic is a distinct action from the orthogonal and unitary actions named in Problem 1.8 of the first LLQTW version. |
| 3–6 | **Unconditional SZK for complex tensor isomorphism under a component-group promise.** For rational input, bounded nilpotency class, polynomial exponent and a bounded number of Sylow primes suffice. Arbitrary nilpotent component groups over finite fields give exact accepting-degree sets of the form \(d\mid e\). [Proof](Arithmetic.md) | Advances the arithmetic protocol at item 3 and the extension-field relationship at item 8. |
| 5–9 | **Quiver orbit closures inside ordinary three-slice tensor orbit closures.** Over every field the reduction preserves complete orbit intervals, local schemes up to explicit smooth factors, and the minimum number of one-parameter degeneration steps. [Proof](Quivers.md) | Advances the functorial reduction at item 9 and the orbit-closure and degeneration work at items 12 and 21. |
| 8–12 | **Sharp Polynomial Calculus for regular matrix pencils.** The raw tensor equations need worst-case linear degree in each fixed positive characteristic. They have polynomial sparse-size refutations in characteristic zero and in characteristic greater than the side length. A finite-field extension of the argument treats all formats with field equations only on the slice-mixing matrix. [Proof](Pencils.md) | A sharp regular-width-two result on GGPS's degree and sparse-size questions. Its placement at the top-10 cutoff depends on how the more general proof-complexity entry is weighted. |

## Transfers

- Paper 1, §§10 and 35–37. Recover an invariant symplectic sector from primary pieces, then control the dependence of the remaining tensor contractions by conditioning on the cross-pairings.
- Paper 2, Proposition 6.3 and Algorithm 6.4. Separate the accepting extension degree into primary parts, bound each by an affine action, and use complementary orbit tests in the statistical comparison.
- Paper 3, Theorem 5.1 and §§7–10. Recover the matrix blocks from observable polynomial words. A determinant frame then recovers arbitrary motion in the slice space.
- Paper 4, §§3–5. Exhaust all spectral alternatives with a polynomial product and use exact reductions within each alternative. This controls proof degree without field equations for the geometric pencil theorem.

[Verification and scope](Verification.md) · [Lean identities](PencilCore.lean)
