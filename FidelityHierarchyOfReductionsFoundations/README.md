# The fidelity hierarchy of reductions: foundations

Status: informal, not independently audited.

## Idea
Classical hierarchies rank problems by the complexity of the yes/no question. Bridges that actually solved problems (modularity, Riemann–Hilbert, Lovász's topological method, Brauer–Manin and étale-homotopy obstructions) preserve the *structure of the solution space*. This package ranks *reductions* by how much of the solution space they preserve: a fidelity-n reduction preserves the n-truncation of the solution space, uniformly in the instance. The definitions are given rigorously, the four foundational ambiguities are settled, and the transfer, conservation and separation theorems are proved.

## Definitions (Proof.md §1)
- **Enriched problem** (X, S): decidable instance set X, uniformly c.e.-presented simplicial sets S(x); bare problem "S(x) ≠ ∅"; finite type = finite simplicial sets given by a computable list.
- **Indexing (standard):** τ≤−1 = inhabited or not, τ≤0 = π₀, τ≤1 = fundamental groupoid, τ≤n = n-type (HoTT h-level n+2).
- **Fidelity-n reduction** f: X → Y computable with τ≤n S(x) ≃ τ≤n T(fx), in three strengths: *pointwise*, *effective* (computable zigzag of n-equivalences), *natural* (zigzag of natural transformations over an instance category; homotopy-coherent = strict by rectification).
- **Structure (∞⁺):** S(x) a presheaf on a structure category I; truncation in Fun(I^op, Spaces) (objectwise). Genuine (orbit category) and Borel (BG) structures give different ladders.
- **Tier-n invariant:** a function of the class of τ≤n S(x); **n-spectrum** Spec_n(S).

## Results
| # | Statement | Status |
|---|---|---|
| 1.8 | Forgetting structure commutes with truncation; structured fid-n ⇒ underlying fid-n | PROVED |
| 1.9 | ∞⁺ is a genuine extension: EG vs point are Borel- and underlying-fidelity-∞ equivalent, genuinely different at τ≤−1 | PROVED |
| 1.10 | Arithmetic instance: rational points (genuine) vs étale homotopy fixed points (Borel) differ at τ≤−1 | PROVED MODULO Poonen's counterexample + Harpaz–Schlank identification (cited) |
| 1.11 | Section conjecture = "genuine→Borel is fidelity 0 on hyperbolic curves" | reformulation |
| 2.1 | Transfer (one-way): fid-n ⇒ every tier-n invariant agrees; effective ⇒ algorithms transfer; natural ⇒ family invariants transfer | PROVED |
| 2.2 | Literal converse false (fid −1 reduction that determines counts) | PROVED |
| 2.3 | Correct converse: f determines all tier-n invariants ⟺ recoded fidelity-n (class function h) | PROVED |
| 2.4 | For every n, S → τ≤n S is fid n, no fid-(n+1) reduction exists, tier-(n+1) invariant not transferred | PROVED |
| 3.3 | Conservation: a fid-n universal target realises every finite n-type, so satisfies no nontrivial tier-n constraint | PROVED |
| 4.1 | SAT → 3COL (Karp) is fid −1; no fid-0 reduction SAT → 3COL or SAT → 2COL exists, computable or not (counts ∈ {0}∪6ℕ∪{3^v}, resp. {0}∪{2^c}) | PROVED |
| 4.2 | Colourings up to renaming: groupoid vs orbit set separates fid 0 from fid 1 | PROVED |
| 4.3 | Real quadrics S^{n+1}: strictness at every level | PROVED |
| 4.4 | Joyal species (linear orders vs permutations): effective fid ∞, no natural fid −1 | PROVED |
| 5.1 | Each ≤ⁿ is a preorder with joins (disjoint sum) | PROVED |
| §6 | Exact placement of many-one, parsimonious, Levin, Weihrauch, HoTT truncation, Harpaz–Schlank, section conjecture, derived geometry | comparison |

## Verdict on novelty
The definitions are a renaming: fibrewise HoTT truncation over the instance set, with levels −1 and 0 equal to many-one and parsimonious reducibility. The content lies in the theorems that use the level, the uniformity and the structure together: recoded transfer (2.3), conservation (3.3, the abstract form of Mnëv/Kapovich–Millson/Vakil universality), the natural separations of §4, and the computability results of the companion package FidelityReducibilityArithmeticalComplexityAndBlindness. They are elementary. The hierarchy is useful mainly as a diagnostic: it says in advance which tools can cross a given bridge.

## Prior art
Karp; Simon and Valiant (parsimonious reductions); Levin; Weihrauch reducibility (Brattka, Gherardi, Pauly and others); Voevodsky and the HoTT book (truncation levels); Baez–Dolan (groupoid cardinality); Elmendorf (genuine G-spaces); Dwyer–Kan (rectification); Harpaz–Schlank, Homotopy obstructions to rational points (2013); Poonen, Insufficiency of the Brauer–Manin obstruction applied to étale covers (Annals 2010); Grothendieck (section conjecture); Mnëv, Kapovich–Millson, Vakil (universality); Joyal (species); Lovász (Kneser).

## Open questions
- Resource-bounded version: the polynomial-time degree structure of ≤ⁿ for n ≥ 1 (counting complexity with symmetry).
- Is there a natural *intermediate* bridge class: high fidelity into a non-universal target with constrained spectrum, characterised abstractly?
- A precise ladder for derived (structure-sheaf) truncation and its interaction with the homotopy ladder.

## Credits
Proposal of the ladder (ranking reductions by preserved truncation level) arose from the analysis of the Σ¹₁ compiler of D. Ganz, Hexagon 2612.00734. Proofs here written with AI assistance.
