# Murphy's law at point-degree three

Status: informal, not independently audited. Completeness inherits the degree-4 construction of BoundedDegreeConcurrenceUniversality, which is unaudited.

## Question

Configurations with every point on exactly 3 lines are as hard to realise as the existential theory of the field (DesarguesForcingAndTheConcurrenceWallAtThree). Are their realisation spaces also universal as geometric objects, in the sense of Mnëv, Sturmfels, Lafforgue, Vakil and Lee–Vakil?

## Answer

Algebraically yes; semialgebraically open.

| | Statement | Status |
|---|---|---|
| Thm M | For every finite system F over ℤ there is an explicit line-scheme C_F with **every point on exactly 3 lines** and lines of ≤ 7 points, with these properties. Its faithful realisation scheme is PGL₃ × R₀, and R₀ has a **smooth surjective morphism onto Spec ℤ[x]/(F)**. Over every infinite field, each point of the solution set lies under a Zariski-dense set of realisations. | proved; completeness uses the degree-4 construction |
| Cor M′ | **Murphy's law** holds for faithful realisation spaces (mod PGL₃) of line-schemes with every point on exactly 3 lines, and dually for those with every line of exactly 3 points. | proved from Thm M |
| §3 | The construction is characteristic-free. Lee–Vakil had to treat characteristic 2 separately. | proved |
| §4 | Semialgebraic (Mnëv) stable equivalence is **not** obtained: over ℝ the fibres are open but possibly disconnected. | open |

**How it works.** The realisation scheme is rebuilt as an iterated bundle over the solution scheme of the value program:
- nodes: points on virtual lines with prescribed frame values;
- relays: three free parameters (a point on the target line, a centre, a relay line);
- Desargues gadgets: four free parameters O, P, Q ∈ PX, P′ ∈ OP.

The one undeclared-but-forced incidence of each gadget, Z ∈ R′P′, holds scheme-theoretically: in coordinates det(x, y, z) = b·det(p, q, r)·(αc − βa), with b and det(p, q, r) units. Soundness gives the inverse morphism. So the realisation scheme is open in a smooth tower over the value scheme, and the value scheme is open in Spec ℤ[x]/(F) × A^N.

## New corollary

Every singularity type of a finite-type scheme over ℤ occurs on the realisation space of a configuration in which every point lies on exactly 3 lines. Before this, universality of realisation spaces was known for unbounded point-degree: Mnëv; Lafforgue; Lee–Vakil (arXiv 1202.3934, opened); and, exactly up to PGL₃, MurphysLawAtTheConcurrenceWall, which uses von Staudt programs.

## Prior art

- N. Mnëv (universality, oriented); B. Sturmfels; L. Lafforgue.
- R. Vakil (Murphy's law, math/0411469).
- S. H. Lee and R. Vakil (Mnëv–Sturmfels universality for schemes, arXiv 1202.3934, §1.1–1.4 opened). Their incidence schemes mark every pairwise intersection of lines and specify every point–line pair. Ours police only declared lines, so the two classes differ.
- MurphysLawAtTheConcurrenceWall: exact isomorphism, unbounded degree.

## Open questions

1. Are order types (oriented configurations) with every point on exactly 3 lines Mnëv-universal up to stable equivalence?
2. Can smooth equivalence be upgraded to isomorphism (R₀ ≅ X_F × A^N) at bounded point-degree?
3. Lines of exactly 3 points and points on exactly 3 lines, i.e. (n₃) configurations: which singularities occur?

## Credits

Source: DesarguesForcingAndTheConcurrenceWallAtThree. Input: BoundedDegreeConcurrenceUniversality. Companion: FieldClassificationOfTheConcurrenceWallAtThree (flattening, line size 7, gadget conditions). Cited: G. Desargues, N. Mnëv, B. Sturmfels, L. Lafforgue, R. Vakil, S. H. Lee, J. Richter-Gebert.
