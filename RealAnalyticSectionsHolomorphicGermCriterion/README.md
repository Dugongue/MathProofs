# RealAnalyticSectionsHolomorphicGermCriterion

**Status: written proof, not independently audited.** Cited inputs: Grauert's real-analytic embedding, Whitney approximation, Thom–Mather/Verdier bifurcation sets, a Tougeron-type implicit function theorem, algorithmic resolution of singularities. No priority claimed.

## Question

Hilbert's tenth problem with the constant z over C^ω(C), the real-analytic complex-valued functions on the plane. The package `SmoothSectionsHolomorphicGermCriterion` showed that a C^ω solution forces a horizontal irreducible component W of the solution variety satisfying the holomorphic-germ criterion (HG), and asked whether this is also sufficient.

## Results

| Claim | Status |
|---|---|
| **Lemma 1 (dilatation chart).** A holomorphic section germ of W at an atypical point b, regular for z ≠ b, extends to a holomorphic family H(z, t), t ∈ Δ^d, of sections of W which is an open embedding over the punctured disc | PROVED |
| **Lemma 2.** Gluing these charts to the regular part of W gives a complex manifold E with a holomorphic submersion E → C (no singular fibres) mapping to W | PROVED |
| **Theorem A.** If the regular-part criterion (HG♮) holds for some horizontal irreducible subvariety W, the system has a real-analytic solution | PROVED |
| **Corollary B.** For a generically smooth horizontal component W: C^ω-solvable on W ⇔ (HG) for W | PROVED |
| **Corollary C.** If every horizontal component is generically smooth, C^ω-solvability ⇔ some component satisfies (HG); decidable. For generically smooth systems C^∞ ⇔ C^ω ⇔ (HG) | PROVED |
| **Corollary D.** Arbitrary systems: (HG) for a resolution of some component ⇒ C^ω-solvable ⇒ (HG) for some component; right side decidable, left side decidable by a sketched adaptation | PROVED (left decidability sketched) |
| (HG) for one horizontal component sufficient for every system; decidability of H10 over C^ω(C) in general | OPEN |

## Method

Near an atypical fibre the singular variety is replaced by a polydisc chart obtained by the substitution u′ = h′ + (z − b)^M t, u″ = h″ + (z − b)^{M−e} w and the implicit function theorem (a Tougeron/Néron-type dilatation). The glued space E is a manifold submersing onto C, so the smooth section supplied by the criterion can be approximated by a real-analytic one (Grauert embedding + Whitney approximation + straightening the base map), with no partitions of unity in the real-analytic category.

## Open questions

1. Are there systems solvable in C^ω(C) only by solutions that meet the singular locus of their Zariski closure in a non-liftable way (so that (HG) for components is not sufficient)?
2. Write out decidability of (HG) for resolutions (projective-over-affine total spaces).
3. Decidability of H10 over C^∞(C) in general still rests on a stratified smoothing lemma (see the earlier package).

## Credits

- M. Artin (approximation), H. Grauert (real-analytic embedding), H. Whitney (analytic approximation), M. Hirsch (openness of diffeomorphisms), J.-L. Verdier and R. Hardt (local triviality), J.-C. Tougeron and Bosch–Lütkebohmert–Raynaud (dilatations), O. Villamayor and E. Bierstone–P. Milman (resolution), Gianni–Trager–Zacharias (primary decomposition).
- Earlier packages of this repository: `SmoothSectionsHolomorphicGermCriterion`, `ContinuousComplexFunctionsOneVariable`, `RealAnalyticVersusSmoothOneComplexVariable`.
- A web search (2026-12-07) found no treatment of Hilbert's tenth problem for real-analytic functions of one complex variable; the literature on one complex variable concerns entire and meromorphic functions (Pheidas–Vidaux and others).

See [Proof.md](Proof.md).
