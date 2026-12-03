# Open problems from the literature, attacked with complexity lenses

**The idea.** Several earlier folders build one toolkit:
- the [Manin extension dichotomy](../ManinBilinearReduction);
- complexity lenses;
- lifting and counting cutoffs;
- the face description of tractable counting problems;
- free-loop cancellation;
- [complexity phase diagrams](../ComplexityPhaseDiagrams/README.md).

Here that toolkit is aimed at open problems posed by other authors. Each item quotes its source, records how its open status was checked, and either gives a proof or says plainly that the problem was already solved, remains open, or was only partly answered.

**Status.** Written proofs, **not independently audited**. Confidence ratings are the authors' own. Checks of open status were shallow to medium: author listings, newest citing papers, and a few searches. A result here may already exist elsewhere. Work stopped at a time limit, so some targets were listed but not attempted.

## Files

| File | Contents |
|---|---|
| [CountingProblems.md](CountingProblems.md) | Counting homomorphisms from link groups, 3-manifold groups and finitely presented groups into finite groups; topological quantum field theory counts |
| [ComputationalTopology.md](ComputationalTopology.md) | Counting homotopy classes into even spheres; exact Z/2-index; status sweep of the computational homotopy literature |
| [IsomorphismProblems.md](IsomorphismProblems.md) | Symmetric Maltsev polymorphisms on coset structures; status sweep of tensor and group isomorphism open questions |
| [DichotomyMetaTheory.md](DichotomyMetaTheory.md) | The non-trivial polymorphism metaproblem; joining phase diagrams in parameter space with the face in coordinate space |

## Main results

| Source problem | Outcome | Rating |
|---|---|---|
| Rowell, Conjecture 3.2(b) (arXiv 0803.1258; restated as open by Kuperberg–Samperton): exact polynomial-time counting of homomorphisms from link groups into solvable groups | **Counterexample**, assuming FP ≠ #P: #P-hard for every nonabelian class-2 nilpotent group, e.g. D8 and Q8, via Milnor's presentation and Bulatov–Grohe | 85% |
| Samperton–Weiß §1.6: complexity of counting surjections ("wide open") | **Closed** for finitely presented groups, right-angled Artin groups and torsion-free C(1/6) groups: FP iff the target is abelian, otherwise #P-hard | 92% |
| Samperton–Weiß: #P-hardness for class-2 targets on 3-manifold groups | **Partial**: yes for compact 3-manifolds with torus boundary (link complements); closed 3-manifolds open | 85% |
| Kuperberg–Samperton: perfect targets on homology spheres | **Partial**: reduces to centreless perfect groups; holds for quasisimple targets | 90% |
| Samperton–Weiß: existence of a nontrivial homomorphism | **Partial**: in P for every solvable target | 95% |
| Vokřínek, Problem D: computing the number of homotopy classes into a simply connected target | **Partial**: for even spheres, computable when dim X ≤ 4n−1; from dim X = 4n on, exactly as hard as deciding rational points on projective varieties | 85% |
| Vokřínek: exact Z/2-index | **Partial**: on an explicit family of free 4m-complexes, at least as hard as rational points on projective varieties; sharp against the known algorithm | 80% |
| Chen–Larose §8: complexity of "has a non-trivial polymorphism" | **Partial**: NP-hard even for binary structures, so recognising the trivial clone is coNP-hard | 85% |
| Bodirsky–Weiß: "abelian Maltsev polymorphism" | **Partial**: the two readings differ (S3 and Q8 separate them). A symmetric Maltsev operation exists on coset structures when the derived subgroup has odd order, and is excluded by a nonabelian Sylow 2-subgroup. Complexity still open | 90% |
| Untwisted finite-homotopy TQFT counts in high dimension | **Sketch**: FP iff every component of the target is an H-space, otherwise #P-hard; assumes the unaudited counting dichotomy for finite homotopy types | 70% |
| Join of phase diagrams and the face | **Written**: on finite-type families, one non-negative linear form in finitely many homomorphism counts decides the phase. On all digraphs, and on all π-finite spaces, no finite set of counts does | 80–90% |

## Already solved elsewhere (found during the status checks)

- **Faben–Jerrum conjecture:** Bulatov–Kazeminia (STOC 2022).
- **The Maltsev metaproblem:** Delić–Syed (arXiv 2611.14379).
- **Conservative Siggers:** Carbonnel (CP 2016).
- **The Barto–Opršal–Pinsker implication question:** Barto–Kompatscher–Olšák–Pham–Pinsker (LICS 2017).
- **Approximate graph colouring:** Fei–Minzer–Wang (arXiv 2610.12378).
- **The Brakensiek–Guruswami conjecture:** arXiv 2611.01095 and 2611.00619.
- **Several computational-homotopy questions:**
  - ROB-SAT on boxes;
  - representatives of the generators of homotopy groups;
  - the metastable entries of the EMBED table.

  Each is resolved by Filakovský–Vokřínek, Filakovský–Franek–Wagner–Zhechev or Čadek–Krčál–Vokřínek.
- **Seven tensor and group isomorphism questions:** already answered in earlier folders of this repository. The individual links are in [IsomorphismProblems.md](IsomorphismProblems.md).

## Open questions highlighted
- Counting homomorphisms from closed 3-manifold groups into D8. This reduces to counting orthogonal triples of an alternating trilinear form over F₂.
- The exact class of the non-trivial polymorphism metaproblem; the "not essentially unary" variant.
- Whether a symmetric Maltsev operation exists exactly when the derived subgroup has odd order (A4 is an uncovered case).
- PCSP(1-in-3, LO_k) for k ≥ 4; whether every tractable PCSP sandwiches a tractable CSP.
- Embeddability of closed manifolds (Manin–Weinberger).
