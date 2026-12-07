# SecondSectionsOfNodalEllipticSurfaces

**Status: written proof, not independently audited.**

## Question

Does a Weierstrass elliptic surface π: W → P¹ have a continuous section disjoint from its zero section O? Equivalently: does the family of once-punctured elliptic curves over P¹ have a continuous section? This is the simplest relative-dimension-one family with infinite monodromy (the monodromy surjects onto SL₂(Z)). The question was left open in `SectionsOfCurveFamiliesWithInfiniteMonodromy`.

## Results

| Claim | Status |
|---|---|
| Lemma 1: for every N ≥ 1, y² = x³ − 3x + (t^{3N} − 1)² has 12N nodal fibres and the holomorphic section (0, t^{3N} − 1) disjoint from O | PROVED |
| Lemma 2–3: nodal Weierstrass data of degree N form a connected set, and any two nodal surfaces are diffeomorphic as fibrations by a map carrying zero section to zero section | PROVED (standard isotopy argument, written as a sketch) |
| **Theorem 1: every nodal Weierstrass elliptic surface over P¹ (every degree N) has a C^∞ section disjoint from the zero section** | PROVED |
| Proposition 2: any such section has class O + N·F + v with v ⊥ ⟨O, F⟩, v² = −2N (never homologous to O + kF) | PROVED |
| Corollary 3: for very general surfaces of degree N ≥ 2 (Mordell–Weil trivial) the section is necessarily non-holomorphic | PROVED modulo the cited Mordell–Weil fact |
| Corollary 4: the meridian/point-pushing obstruction vanishes for these punctured families | PROVED |
| Degenerate Weierstrass surfaces (cuspidal fibres, singular total space, e.g. II* rational surfaces) | OPEN |

## Method

- Write down one nodal surface per degree with an integral holomorphic section: take x = 0 and b a perfect square.
- The space of nodal Weierstrass data is the complement of a discriminant hypersurface, hence connected.
- Transport the section along a path of nodal data with a connection tangent to the zero section, as in the deformation invariance of Lefschetz fibrations.

## Open questions

- Weierstrass surfaces with degenerate fibres (types II, III, IV, I_n, I_n*, II*, ...), where the Weierstrass total space is singular.
- Is the vanishing of the meridian obstruction sufficient for continuous sections of nodal algebraic families of higher genus?
- Which classes O + N·F + v with v² = −2N contain sections disjoint from O?

## Credits

K. Kodaira and R. Miranda (Weierstrass models and singular fibres); R. Gompf and A. Stipsicz (Lefschetz fibrations and their deformation invariance); D. Cox (generic Mordell–Weil group); R. İ. Baykur and N. Hamada (point-pushing obstruction). Earlier packages in this series: `SectionsOfCurveFamiliesWithInfiniteMonodromy`, `SectionsWithFiniteMonodromyOverCurves`.

Files: `Proof.md`.
