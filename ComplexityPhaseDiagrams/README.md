# Complexity phase diagrams

**The idea.** Treat a family of problems as a point in an n-dimensional parameter space, coloured by complexity class (P, NP-complete, #P-hard, c.e.-complete, …). The knobs may restrict the object (matrix type, dimension, fundamental group, …) or may turn the problem itself, so that two "different" problems become two settings of one dial. Known one-parameter dichotomies are then 1-D slices of a larger shape, much as a phase diagram in physics shows phases, boundaries and triple points. The questions are what the shape obeys, when slices determine it, and when a single formula decides the phase.

**Status.** Informal proofs and surveys, for review. Nothing here is refereed or formalized. Many literature facts were cited from memory, because arXiv downloads were rate-limited during writing. They are marked **[mem]** or **(recall)** in the files and should be checked before being relied on.

## Files

| File | Contents |
|---|---|
| [demo.html](demo.html) | Interactive visual demo: six diagrams (immersion, hard-core model, one-weight counting, (2+p)-SAT, the Diophantine staircase, the immanant dial) and the laws. Download and open in a browser. |
| [FrameworkAndLaws.md](FrameworkAndLaws.md) | Definitions; the universal laws (convexity, Lipschitz boundaries, WQO finiteness, realisability, join law, cone propagation); which physics analogies fail |
| [Atlas.md](Atlas.md) | 14 multi-parameter diagrams drawn from known theorems and from [ImmersionCutoffExtensions](../ImmersionCutoffExtensions/README.md); empirical cross-diagram laws |
| [ProblemsAsDials.md](ProblemsAsDials.md) | Algebraic dials: #CSP/Holant signature space, holographic symmetry, spin systems, immanants and the q-permanent |
| [ProjectionAndOrderParameters.md](ProjectionAndOrderParameters.md) | When slices determine the diagram; single-formula criterion; limits; distances between problems |

## Main results

### 1. The universal laws are exactly order theory

**Framework.**
- A parameter poset Θ. Efficiently recognisable restrictions make the phase map monotone: restricting can only make the problem easier.
- Restrictions that cannot be recognised are monotone only in promise semantics.
- Problem dials, such as the parity of a codimension, are not restrictions. They produce separate sheets of the diagram.

**Laws (proved).**
- Phases are order-convex, so there are no hard islands along a restriction chain.
- In R^n with the coordinatewise order, an easy/hard boundary is a 1-Lipschitz graph over the plane orthogonal to the diagonal. It never ends, and it splits the space into exactly two regions.
- So **a complexity boundary cannot end at a critical point** the way the liquid–gas line does. An endpoint is possible only for a continuous quantity, such as an optimal running-time exponent; an explicit example is given.
- **There is no Gibbs phase rule.** Three phases can meet on any closed set.
- **Realisability.** Assuming P ≠ NP and Ladner-type embedding theorems, every order-consistent layout is realised by some family. Dichotomies and finiteness therefore come from the structure of a family, not from complexity theory itself.

### 2. When slices determine the whole diagram

- **Theorem A (proved).** If Θ is well-quasi-ordered and the phase is monotone, the diagram is exactly finitely many minimal hard points plus finitely many slab theorems. Known one-parameter dichotomies are those slab theorems.
  - Without well-quasi-ordering, no finite set of points certifies the diagram.
  - With a computable infinite antichain, the boundary can have any arithmetic complexity.
- **Padding criterion (proved).** Answer-preserving moves give well-quasi-ordering iff their cone contains the positive orthant.
- **Immersion example (proved).** M immerses in R^{m+c} iff M × S^k immerses in R^{m+k+c}, so the immersion diagram is monotone in m. No padding raises b₁ at fixed m, however.
- **Theorem B (proved).** An algebraic boundary of degree d is fixed by at most C(n+d, d) − 1 line slices. For example, three lines fix the Jaeger–Vertigan–Welsh Tutte hyperbola. Generic slices miss features of codimension ≥ 2.
- **Limits.**
  - A finite basis can be non-computable even when each point is decidable; limit-computable is optimal.
  - Families indexed by programs have Σ⁰₃ boundaries.
  - Ladner and Bodirsky–Grohe give infinitely many phases.

### 3. When a single formula exists

- **Single-formula lemma (proved, from Barto–Opršal–Pinsker).** A phase has one formula iff it is the cone above one finitely presented object.
  - For finite CSPs, the easy phase is "has a Siggers polymorphism".
  - The entire NP-hard phase is a single point of the pp-constructibility poset: infinitely many problems collapse to one class.
- **Linear vs quadratic (plausible).**
  - An H-space multiplication is a binary polymorphism with unit laws.
  - In extension and immersion problems, a linear (H-space) rational model gives polynomial time, while a quadratic k-invariant gives Hilbert-tenth-type undecidability.
  - The immersion cutoff (e² = p_{c/2}) and the Čadek et al. extension cutoff at dim X = 2k are instances of the same rule.
  - Credit W. Taylor (1977) for the polymorphism–topology bridge.
- **Not universal.** Approximate counting has an order parameter, tree uniqueness, but it is analytic, not a symmetry.

### 4. Problems as dials

**Exact counting gives algebraic diagrams.** For example, in #CSP[a, b, c] over P² the tractable set is the conic ac = b², the line b = 0, and finitely many points.
- Easy phases are thin walls: symmetry translates of a few exactly solvable base varieties.
- **Galois law (proved).** These diagrams are stable under Galois conjugation.

**Holographic transformations act as an exact GL₂ symmetry.** Fixing which functions are free breaks it to a smaller group:
- Z₂ for #CSP;
- μ₃ ⋊ Z₂ for cubic graphs;
- O₂ for Holant*.

On planar cubic graphs, the extra tractable phase a³ = b³ is the μ₃-orbit of the zero-field Ising line (proved).

**Approximate counting gives analytic diagrams.**
- Easy regions are open, bounded by tree-uniqueness thresholds or Lee–Yang zeros. Here the complexity boundary is a genuine statistical-physics phase transition. This is known: Weitz, Sly, Sly–Sun, Galanis–Štefankovič–Vigoda, Li–Lu–Yin, Peters–Regts and others.
- It breaks Galois symmetry. On max-degree-3 graphs, the hard-core model at λ = 1+√2 has an FPTAS, while its conjugate 1−√2 is #P-hard to approximate.

**Determinant to permanent.**
- The q-permanent has the exact symmetry q ↦ 1/q, whose fixed points ±1 are det and perm. q ↦ −q swaps them (proved).
- **Defect-order law (plausible; three instances).** Moving δ defects away from det costs n^{Θ(δ)}, is W[1]-hard in δ, and is #P-hard once δ is polynomial in n. The instances are:
  - immanants;
  - Per_q mod (q+1)^K;
  - the permanent mod 2^k.

### 5. Distances between problems

- **Ultrametric (proved).** Let d = 2^{−n}, where n is the least arity of a polymorphism identity on which two templates differ. The finite-CSP phase is constant on balls of radius < 2^{−4}.
- **pp-power dimension (plausible).** An asymmetric log-scale metric, unbounded inside the NP-hard point: ρ(K₃, K_n) ≥ log₃ n.
- **Rejected:** reduction length, and the number of failing identities.

### 6. Empirical laws from the atlas

- **Boundary shape depends on the kind of knob (plausible).**
  - Dimension knobs give linear boundaries, with slope equal to the degree of the first nonlinear operation.
  - Encoding-size knobs give trade-off curves.
  - Density knobs give Local Lemma or uniqueness thresholds.
- **Diophantine staircase.** The immersion diagram is a pullback of Hilbert's tenth problem indexed by the number of quadratic equations (b₁ counts the equations). Both have the steps P, NP-hard (one quadratic), open (two quadratics), undecidable.
- **Worst-case diagrams show no true triple points (plausible).** Where three phases would meet, an open problem sits instead. Genuine tricritical points are known in average-case diagrams:
  - (2+p)-SAT at p = 2/5 (Monasson et al. 1999);
  - the stochastic block model between q = 4 and 5 (Decelle–Krzakala–Moore–Zdeborová 2011).
- **Rejected as universal:**
  - "boundaries are linear";
  - "a thin NP band always separates P from undecidable";
  - "open cells are always number theory".

## Open questions

1. Prove the defect-order law as one theorem, with a single W[1]-hardness reduction covering immanants, Per_q and the permanent mod 2^k. Then test it on the hafnian/Pfaffian dial.
2. Find an answer-preserving operation that raises b₁ at fixed dimension for immersion, so that Theorem A certifies the whole immersion diagram.
3. Prove that linear (H-space) rational models give decidable lifting problems over any finite source.
4. Find a natural two-knob family whose optimal exponent jumps along a curve that ends, or prove that none exists.
5. Test the slope law: does the first triple-product obstruction give a slope-3 boundary in the immersion and embedding diagrams?

## Points to check

- The **[mem]** and **(recall)** citations.
- The Atlas entry "tensor rank over Q undecidable". It is conditional on Z being Diophantine in Q.
- The undecidable side of EMBED in codimension > 1, which Skopenkov disputes (arXiv 2008.00492).
