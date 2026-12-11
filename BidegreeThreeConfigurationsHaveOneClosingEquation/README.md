# Bidegree-three configurations have one closing equation

Status: informal, not independently audited.

## Question

Point–line configurations with every line of 3 points are as hard to realise as the existential theory of the field when points may lie on up to 7–8 lines (DesarguesForcingAndTheConcurrenceWallAtThree, MinimalCollinearityForcingGadgets). The same holds dually with every point on 3 lines and lines of up to 7 points. What happens when **both** bounds are 3, i.e. every point on ≤ 3 lines and every line with ≤ 3 points? The regular case is the problem of geometric 3-configurations (Pisanski; ∃ℝ compendium CG-Open15). Is it ∃K-complete, or is there a structural obstruction?

## Answer

There is a structural obstruction. The incidence (Levi) graph has maximum degree 3, so every connected component that is not 3-regular is 2-degenerate, and every 3-regular one becomes 2-degenerate after deleting one line. Hence a bidegree-(3,3) configuration is a free ruler construction plus **at most one closing equation per (n₃) component**. Realisations may be faithful (declared incidences exact, undeclared collinearities allowed) or exact (matroid). All results hold for both.

| | Statement | Status |
|---|---|---|
| Lemma 1.1 | A connected graph of max degree ≤ 3 that is not 3-regular is 2-degenerate; a connected 3-regular one minus any vertex is 2-degenerate. | proved |
| Lemma 2.2, Cor 2.3 | For a 2-degenerate Levi graph, the realisation space is an open subscheme of a smooth irreducible rational tower over ℤ of relative dimension 2N − \|I\|. | proved |
| Thm 3.1 | A connected non-regular bidegree-(3,3) scheme is realisable over an infinite field K iff no admissibility condition vanishes identically along the free construction. The answer depends only on char K, and when nonempty the realisation space is smooth, irreducible and rational. | proved |
| Cor 3.2 | Bidegree-(3,3) schemes without (n₃) components: realisability is in **coRP**, uniformly in K, by arithmetic-circuit identity testing. | proved |
| Rem 3.3–3.4 | Forced unwanted incidences occur (Desargues gadget plus one line), so the identity test is necessary. This gives the exact correction of Steinitz' "delete one incidence" claim. | proved |
| Thm 4.1 | For a connected (n₃) configuration C, R(C) is an open subscheme of **one Cartier divisor** V(f), f = det(a, b, c) for the three points of one line, in a smooth rational tower of dimension n + 1. | proved |
| Cor 4.2 | R(C) is a local complete intersection (Cohen–Macaulay, Gorenstein). PGL₃ acts freely. Modulo PGL₃ the dimension is exactly n − 8 at every point, or n − 7 for theorem configurations (f ≡ 0). | proved |
| Cor 4.3 | Over algebraically closed fields, no connected (n₃) configuration with n ≥ 9 is projectively rigid. | proved |
| Lemma 4.4, Thm 4.5 | Components are independent; the realisation space of any bidegree-(3,3) scheme is locally cut out by r equations in a smooth scheme, r = number of (n₃) components. | proved |
| Cor 5.1 | **Murphy's law fails at bidegree (3,3)**, faithful or exact: no singularity that is not lci occurs. It holds at (3, ≤ 7) and (≤ 7, 3) (MurphysLawAtPointDegreeThree). | proved |
| Cor 5.2 | Any ∃K-hardness at bidegree (3,3) must come from connected (n₃) configurations unless NP ⊆ coRP. The general problem reduces to CG-Open15 plus a coRP test. | proved |
| Cor 5.4 | Closing number: for any scheme, R(S) is cut out by ε(σ) equations in a smooth rational tower; Murphy's law needs unbounded ε. | proved |
| §7 | ∃ℝ-hardness of connected (n₃) realisability (Pisanski's question). Reformulated as universality of closing polynomials of free bidegree-(3,3) constructions. | **open** |
| §7 | (4,3) and (3,4); a counting obstruction for the virtual-line method at point-degree 4. | open; obstruction proved |

Checks: Fano has closing polynomial −2 times a unit (characteristic 2 only, rigid); Pappus and Desargues have f ≡ 0 and moduli dimension n − 7 = 2, 3; Möbius–Kantor is rigid at n = 8; Sink's 10₃ computations (expected dimension 2 = n − 8, one exception, reducible cases) fit Cor 4.2.

## Relation to the Desargues Δ = 3 theorem

- Theorem A (3-point lines, point-degree ≤ 8) and Theorem B (point-degree 3, lines ≤ 8; ≤ 7 after MinimalCollinearityForcingGadgets) are universal and satisfy Murphy's law. At bidegree (3,3) both properties fail for every instance without (n₃) components, and Murphy's law fails for all instances.
- The Desargues gadget is itself balanced (all new points on 3 lines, all lines of 3 points). Its targets are the obstruction, and Lemma 1.1 explains why: a balanced gadget with targets of degree 2 is a 2-degenerate construction, so it cannot add equations. It can only produce forced coincidences, which Theorem 3.1 detects by identity testing.
- For the claim that "no four collinear" configurations are ∃K-complete: with lines of ≤ 3 points this needs points on ≥ 4 lines. At point-degree ≤ 3 the non-regular problem is in coRP and the regular one is open.

## Prior art

- E. Steinitz (1894), via Dukes–Iwasaki (arXiv 1801.10326, Thm 2.3 and §3, opened): Levi-graph peeling and realisability of all but one incidence. Grünbaum (*Configurations of Points and Lines*, §2.6, by name) and Dobler–Kobourov–Mondal–Nöllenburg (arXiv 2411.13985, §6, opened) on its failure for strict realisations. Our Theorem 3.1 is the exact faithful/exact criterion.
- Schaefer–Cardinal–Miltzow, ∃ℝ compendium (arXiv 2407.18006, opened): CG-Open15 (Pisanski) and CG34, whose comments note non-triviality at rank and degree 3. Dobler et al. (2411.13985, Table 1) leave rank 3, degree 3 open.
- E. Sink (arXiv 2312.07542, opened): realisation spaces of 10₃ configurations as open subsets of K3 surfaces; B. Sturmfels (construction sequences for 10₃, by name).
- Arithmetic-circuit identity testing in coRP: Schwartz–Zippel; Ibarra–Moran (by name).
- We did not find the hypersurface structure, the coRP dichotomy, or the failure of Murphy's law at bidegree (3,3) stated. The hypersurface statement may be folklore among experts.
- Own packages: DesarguesForcingAndTheConcurrenceWallAtThree, MinimalCollinearityForcingGadgets, MurphysLawAtPointDegreeThree, ConcurrencePointKernelAndTheSixthSlice, LineSchemeRecognitionDichotomy.

## Open questions

1. Universality of closing polynomials: does every integer polynomial occur, up to admissible units, as det(a, b, c) of a polynomial-size free bidegree-(3,3) construction closed into a connected (n₃) configuration? Over ℝ this would give ∃ℝ-completeness of CG-Open15, and over ℚ, Σ⁰₁-completeness.
2. Over algebraically closed fields: is connected (n₃) realisability NP-hard? It is a one-hypersurface problem V(f) ⊄ V(g).
3. The least hard bidegree: (4,3), (3,4), (4,4), (3,5), (3,6) are open.
4. Deterministic identity testing for bidegree-(3,3) construction circuits, i.e. a deterministic polynomial-time algorithm for the non-regular case.

## Credits

E. Steinitz; B. Grünbaum; T. Pisanski; P. J. Dukes and K. Iwasaki; A. Dobler, S. Kobourov, D. Mondal, M. Nöllenburg; M. Schaefer, J. Cardinal, T. Miltzow; E. Sink; B. Sturmfels; G. Desargues; Pappus of Alexandria; G. Fano; A. F. Möbius and S. Kantor; J. T. Schwartz and R. Zippel; O. Ibarra and S. Moran.
