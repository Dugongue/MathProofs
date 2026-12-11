# Novelty audit of the ghost hierarchy

**Status: informal, not independently audited.**

The ghost hierarchy ranks problems by the existence of ghosts. A ghost is a normalised linear functional on an observer's filtered observables that is non-negative on a sound cone. The hierarchy defines an obstruction rank ρ (least level with no ghost), a realization rank r (least level at which every ghost is a limit of mixtures of witnesses), ghost morphisms, and statements T1–T5. The corrected definitions are in GhostFramesFoundations. This package compares every component with the closest existing theories and gives an exact dictionary for each. It then delivers the verdict the hierarchy must survive: **renaming, unification, or new theory.**

## Verdict

* **ρ, phantoms, "phantom-locked": renaming.** In each row ρ is an existing rank: SoS/Positivstellensatz degree, Sherali–Adams or Lovász–Schrijver level, k-consistency width, Chvátal rank, the descent level, or the induction fragment. A phantom is an integrality-gap instance, a pseudo-expectation, a Duplicator strategy, an adelic point in the Brauer set, a nonstandard model, or an oracle world. T1 is the Positivstellensatz, the completeness theorem, or de Finetti's Dutch-book theorem, according to the row.
* **Realization rank r: renaming, and not a second invariant.** RealizationRankIsObstructionRankOfCuts shows $r=\sup$ of ρ over half-space cuts. In the rows r is already named: theta-rank (Gouveia–Parrilo–Thomas), integer-hull rank (Chvátal; Sherali–Adams; Lovász–Schrijver), Lasserre finite convergence, "no relaxation gap" (occupation measures in control), Vorob'ev/Fine/Abramsky–Brandenburger non-contextuality, Kinderlehrer–Pedregal (gradient Young measures), finitely approximated Keisler measures, Lovász–Szegedy positive homomorphisms equal graphons, "Brauer–Manin is the only obstruction", and the h-principle. The draft's sentence "proof complexity has no counterpart for existence conjectures" is false.
* **Ghost morphisms (D5) and T5: renaming.** A transfer is a unital positive map of ordered unit spaces, i.e. a morphism of Kadison duality. T5 says that refutations pull back along such maps. In CSP and logic the same notion with transport theorems already exists as minion homomorphisms and pp-constructions (Barto–Bulín–Krokhin–Opršal; Ciardo–Živný; Dalmau–Opršal), coKleisli maps of game comonads (Abramsky–Dawar–Wang), and SoS-preserving gadget reductions (Tulsiani).
* **T3, T4: known phenomena.** T3 (random 3-XOR is SoS-hard yet solved by Gaussian elimination) is standard since Grigoriev and Schoenebeck. T4 (polynomial-time reductions need not preserve rank) is the reason proof complexity uses p-simulations rather than reductions. Our own instance of T4, the Σ¹₁ compiler sending everything to local rank ∞, is a correct new application but not a new principle.
* **The single definition across fields: unification, and the unification itself pre-exists.** At least five frameworks already state D2–D3 once for many fields. (1) Ordered unit spaces and their state spaces, with Choquet theory (Kadison, Alfsen). (2) Coherent previsions and desirable gambles (de Finetti, Walley): a cone of gambles accepted by an observer, previsions dominating it, and "avoiding sure loss" as T1. (3) Lasserre's generalized moment problem, covering optimisation, probability, control and PDE. (4) Game comonads, which unify resource-indexed observers in finite model theory with morphisms. (5) The minion framework, which unifies all convex and algebraic relaxations of (P)CSPs with morphisms. What the draft adds is a *table* of rows that are not usually set side by side: descent, PDE weak solutions, barriers, the arithmetical hierarchy and additive combinatorics.
* **New: nothing yet.** No theorem has been found that only this framework can state. The precise boundary is that a genuinely new result would have to be a **cross-row** ghost transfer with bounded level shift: a positive unital map between frames from different fields (descent to SoS, logical to flag, Gowers to sieve) that moves a known rank bound to a place where it was not known. None is known to us. GhostFramesFoundations Theorem 6 shows such transfers always exist trivially at full resolution, so the content must come from limited resolution.

**Overall: unification of known theories, with the obstruction side and the realization side both renamings. It is not a new theory as it stands.** It passes the user's requirement "not a renaming or trivial combination" only if a cross-row transfer theorem is found.

## Dictionary (summary; details and proofs in Proof.md)

| Neighbour | Ghost | Witness / hull $H(C)$ | ρ | r | morphisms | T4–T5 there? |
|---|---|---|---|---|---|---|
| SoS / Lasserre–Parrilo, pseudo-distributions | pseudo-expectation | measures on the variety | SoS refutation degree | Lasserre/theta exactness level | low-degree substitutions, gadget reductions | yes (degree-preserving reductions transport bounds; Gaussian elimination as T3) |
| Sherali–Adams, Lovász–Schrijver, Chvátal | point of the level-t lift | integer hull | refutation level | integer-hull rank | lifts commute with affine maps | yes |
| Extension complexity | — | — | — | — | — | answers open question 4: least cone size for exactness (Yannakakis; FMPTW; Lee–Raghavendra–Steurer 1411.6317) |
| Abramsky–Brandenburger sheaf contextuality | no-signalling empirical model | global sections | "no compatible family" | contextuality (Vorob'ev: r = 0 for all models iff contexts acyclic) | maps of measurement scenarios | contextual fraction measures distance to $H(C)$ |
| Abramsky–Dawar–Wang pebbling comonad; Ó Conghaile cohomological k-consistency | Duplicator strategy, coKleisli map | homomorphism | k-consistency width | — (not convex) | coKleisli composition | yes, resource-indexed |
| Minions / PCSP tests | minion homomorphism from the free structure | solution | level of SA, SoS, BLP+AIP | — | minion homomorphisms, pp-constructions | yes: transport along pp-constructions |
| Descent (Poonen; Skorobogatov) | adelic point in an obstruction set (Boolean frame) | closure of rational points | Hasse, Br, étale-Br level | "Br is the only obstruction" (CT conjecture; Harpaz–Wittenberg) | functoriality of $X(\mathbb A)^{\rm Br}$ | yes |
| Model theory | complete type; Keisler measure | realized types; finitely approximated measures | consistency rank | saturation; fam = generically stable in NIP (Hrushovski–Pillay–Simon) | elementary maps | omitting types = removable phantoms; isolated types = forced realizations |
| Barriers (BGS, Razborov–Rudich, Aaronson–Wigderson) | oracle world, pseudorandom function, algebraic oracle | real world | — | — | — | formalised as provability in weak theories (Arora–Impagliazzo–Vazirani; Impagliazzo–Kabanets–Kolokolova; Razborov; Krajíček) |
| Flag algebras (Razborov) | positive homomorphism | graphons | flag-SoS degree | Lovász–Szegedy: top-level ghosts = graphons; weak Positivstellensatz; Hatami–Norine 1005.2382 Thms 2.4, 2.12 | — | yes |
| Tao structure/randomness | pseudorandom conspiracy | — | — | inverse theorems = completeness of observables | — | note the inversion: Tao's "obstructions" are observables, not ghosts |
| h-principle; convex integration | formal solution; Young measure | holonomic solutions; gradient Young measures | — | h-principle; Kinderlehrer–Pedregal; Morrey's problem is an r-question | — | yes (flexibility/rigidity) |
| Operator systems, nc Choquet (Effros–Winkler; Davidson–Kennedy) | (matrix) state | mixtures of boundary representations | — | nc Choquet–Bishop–de Leeuw; Connes-type approximation | ucp maps | NPA row needs complete positivity |
| de Finetti–Walley coherence | coherent prevision | mixtures of degenerate previsions | Dutch book | — | — | T1 = avoiding sure loss |
| Measure-valued PDE solutions | measure-valued solution | Young measures of weak or strong solutions | — | weak–strong uniqueness (Brenier–De Lellis–Székelyhidi); Székelyhidi–Wiedemann generation by weak Euler solutions | — | — |

## Theorems in this package

| # | Statement | Status |
|---|---|---|
| 1 | The contextuality frame of a measurement scenario has as ghosts exactly the no-signalling empirical models, and $H(C)$ is the set of non-contextual models. So r = 0 for every model of the scenario iff every compatible family has a global section. By Vorob'ev's theorem (recalled) that happens iff the context hypergraph is acyclic. | proved (first part); second part modulo Vorob'ev |
| 2 | In the logical Boolean frame of a countable complete theory, an extreme ghost is realized in every model iff it is isolated, and every non-isolated extreme ghost is a phantom in some countable model. This is the omitting types theorem in ghost language. | proved modulo omitting types theorem |
| 3 | (Cousin-class lemma) If every cone element is non-negative on a larger class $\widetilde C\supseteq C$, then every $\tilde w\in\widetilde C$ gives a ghost at every level. Every barrier in the draft's §5 that is a genuine frame statement (Davenport–Heilbronn, Tao's averaged Navier–Stokes, Enflo/Read operators, oracles) is of this form. | proved |
| 4 | Calibration audit of the draft's §4–§5. Genuine frame statements: Weil RH (Hodge index cone), Green–Tao, bounded gaps (parity), MIP* = RE, Brauer–Manin insufficiency, the P vs NP barriers, and the cousin-class rows. Metaphors with no positive unital map or cone given: Fermat (modularity as a "ghost morphism"), Poincaré (entropy as an "observable"), Onsager (flexibility is a non-uniqueness/h-principle statement, not convex realization). | audit |

## Relation to the ghost hierarchy

**Reduces to known theory** on both ranks and on morphisms. **Repairs:** the calibration table should drop or relabel the metaphor rows, credit the neighbours above, and replace the claim of novelty for r. **Does not refute** the usefulness of the table as a common language. It refutes only the claim that the table is new mathematics.

## Prior art (opened in this run)

Gouveia–Parrilo–Thomas, arXiv 0809.3480 (Def. 1.4, Lemma 1.5, Ex. 1.6, Def. 2.4, Prop. 2.6, Thm 2.8, Cor. 2.9). Hatami–Norine, arXiv 1005.2382 (Thms 2.4, 2.12). Lee–Raghavendra–Steurer, arXiv 1411.6317 (Thms 1.6, 1.8). Ciardo–Živný, arXiv 2207.02277 (minion tests; remark on Dalmau–Opršal reductions). Titles confirmed: Abramsky–Dawar–Wang 1704.05124; *The pebble-relation comonad in finite model theory* 2110.08196; Ó Conghaile 2206.15253; Abramsky–Brandenburger 1102.0264; Hrushovski–Pillay–Simon 1002.4763; Davidson–Kennedy 1905.08436. Results cited without theorem numbers are recalled and were not reopened: Vorob'ev; Fine; Kinderlehrer–Pedregal; Šverák; Lovász–Szegedy; Brenier–De Lellis–Székelyhidi; Székelyhidi–Wiedemann; Arora–Impagliazzo–Vazirani; Impagliazzo–Kabanets–Kolokolova; Walley; Kadison; Effros–Winkler; Tulsiani; Barto–Bulín–Krokhin–Opršal; Poonen; Skorobogatov; Harpaz–Wittenberg; Yannakakis; Fiorini–Massar–Pokutta–Tiwary–de Wolf; Barak–Steurer (pseudo-distributions as beliefs of a bounded observer: the draft's "observer" metaphor is theirs).

## Open questions

1. Find one cross-row ghost transfer with bounded level shift that yields a rank bound not previously known. This is the single test that would move the verdict from "unification" to "new".
2. Do the scalar-state frames need replacing by matrix-convex (operator-system) frames with ucp morphisms in order to treat the NPA and contextuality rows uniformly with tensor products?

## Credits

The dictionary entries credit the authors listed. The audit and Theorems 1–4 are from this package. The cousin-class repair was found independently in the parallel phantom study of the same run.
