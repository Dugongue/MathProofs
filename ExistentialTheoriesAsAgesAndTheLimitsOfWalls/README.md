# Existential theories as ages, and the limits of walls

Status: informal, not independently audited.

## Question

The Desargues package proves, for every infinite field K, that faithful realisability of point–line schemes with every point on exactly 3 lines is equivalent to Th_∃⁰(K). The conjecture under test says that every other kind of existential theory has an analogue: a "very similar" realisation problem that is equivalent to it, with a degree wall. What is the precise form of this conjecture, which parts are universal, and where does it break?

## Answer in one paragraph

Faithful realisability in a geometry G is membership in the **age** of G, its class of finite induced substructures. An age is a conjunctive object. So the correct target is the **conjunctive** existential theory Th_∃^∧(M). For fields, Th_∃^∧(M) coincides with Th_∃, because xy = 0 is a disjunction gadget. For pure sets or (ℤ,+) it does not, and there the conjecture as literally stated fails unless P = NP.

Two degree facts are universal:
- degree ≤ 1 is always decidable (Dickson's lemma);
- a copy gadget always brings the wall down to ≤ 3.

Beyond that, structures with no algebra at all can have walls at 2, 4 or nowhere. So Zilber's trichotomy predicts the *mechanism* of hardness, not the *value* of the wall. At the full first-order level the analogue holds level by level: the Σ_n incidence theory of P²(K) is equivalent to the Σ_n theory of K, and over ℚ it is Σ⁰_n-complete.

## Results

| | Statement | Status |
|---|---|---|
| Prop 1.1–1.2 | Faithful realisability = age membership. Age ≤ Th_∃^∧ ≤ NP^{Age} (one query). Same Turing degree. | proved |
| Prop 1.3 | **Conjunctive barrier.** Th_∃ is NP-hard for every structure with ≥ 2 elements, while realisability only reaches Th_∃^∧. For fields the two agree (selector trick). | proved |
| Thm 2.1 | **Degree one is always decidable**: Age_{≤1}(N) is decidable for every N in a finite relational language (Dickson). So every wall is ≥ 2. | proved |
| Prop 2.2 | **Three suffices with a copy gadget**: a conjunctive equality gadget with endpoints of degree 1 reduces Th_∃^∧ to degree ≤ 3. | proved (classical method) |
| Thm 3.1 | **Wall 2 without algebra.** The disjoint union N_S of the cycles C_n, n ∈ S, is strongly minimal with trivial closure. Its age has degree ≤ 2 and is ≡_m S, hence Σ⁰₁-complete for complete S. | proved (strong minimality via Gaifman locality, sketched) |
| §3 consequence | The converse fails: a geometry with Σ⁰₁-complete bounded-degree realisability need not interpret any infinite group or field, even uniformly over its models. | proved, using the standard fact that trivial strongly minimal theories interpret no infinite group |
| Thm 4.1 | **Locally modular: nothing to locate.** Th_∃^∧(ℤ,+,0,1) and the ℚ-vector-space versions are in P. Th_∃ is NP-complete. | proved |
| Prop 5.1 | **Finite structures.** Faithful realisability is a finite problem. Th_∃^∧(M) is NP-complete for every M with \|M\| ≥ 3, by colouring, independently of the relations. | proved |
| Prop 5.2 | The pure 3-element set has an inequality-occurrence wall in {4, 5}. Brooks gives polynomial time below; our own gadget gives NP-completeness at 5. It equals 4 by Garey–Johnson–Stockmeyer. The wall grows with \|M\|. | proved (value 4 cited) |
| Thm 7.1 | For every field K and n ≥ 1, Th_{Σn}(P²(K)) ≡ Th_{Σn}(K), uniformly. | proved (classical coordinatisation, made quantifier-exact) |
| Cor 7.2 | Σ_n incidence sentences true in P²(ℚ) form a Σ⁰_n-complete set, for every n. | proved (Bhargava–Burungale) |
| Conj 7.3 | Σ₂ faithful analogue: non-extendability of degree-3 scheme pairs ≡ Th_{∃∀}⁰(K). | conjecture; obstacle identified |

## The general law, stated precisely

For a structure M and a geometry G, quantifier-free interpretable in M, define the wall d*(M, G) as the least d with Age_{≤d}(G) ≡ Th_∃^∧(M). Then:

1. Age(G) ≤ Th_∃^∧(M) always.
2. d* ≥ 2 always.
3. d* ≤ 3 whenever the conjunctive theory has a copy gadget in which a value is transported through degree-3 elements. Desargues is how point–line geometry gets such a copy.
4. For algebraic block geometries over infinite fields, d* is given by the rank–excess law of the companion package RankExcessWallLawForBlockGeometries. There it is measured in block size, and d* = r or r + 1. This shows that the wall is a property of G, not of M.

The user's conjecture therefore holds, in this precise form, for field-like structures: every algebraic incidence geometry tested has a wall, and the law predicts where. It fails as stated for:
- (a) structures without a disjunction gadget (target Th_∃ rather than Th_∃^∧);
- (b) finite structures (faithful realisation is the wrong notion; homomorphic realisation is the right one);
- (c) the converse direction (hardness without coordinates, Theorem 3.1).

## Relation to the Desargues Δ = 3 theorem

- The Δ = 3 theorem is the field-like row of the table in §6 of Proof.md.
- Its value 3 is the generic constraint-satisfaction value obtained from a copy gadget (Prop 2.2), realised geometrically by relays and Desargues forcing.
- Its lower layer (Δ ≤ 2 linear) has no general analogue. Degree 2 is exactly where non-algebraic structures can already be Σ⁰₁-complete (Theorem 3.1).

## Prior art

- Ages: Fraïssé.
- Strong minimality and trivial geometries: Zilber; Hrushovski; Pillay (*Geometric Stability Theory*). Gaifman locality.
- Degree-bounded constraint satisfaction: Feder (fanout limitations); Dalmau–Ford.
- Dichotomy: Bulatov; Zhuk.
- Colouring: Brooks; Garey–Johnson–Stockmeyer; Emden-Weinert–Hougardy–Kreuter; Molloy–Reed.
- Groups: Goldmann–Russell (equations over finite groups); Makanin, Razborov (free groups).
- Coordinatisation: Hilbert; von Staudt.
- ℤ Diophantine in ℚ: Bhargava–Burungale (arXiv 2611.16130).

Each of these is cited by name, not by theorem number.

## Open questions

1. Conjecture 7.3 (the Σ₂ faithful analogue) and its higher-level versions.
2. Is there a *coordinate-free* characterisation of structures whose bounded-degree ages are uniformly hard across a class with varying existential theories, as for all infinite fields at once?
3. The exact inequality-occurrence wall of the pure k-set, for all k.
4. Degree 2 for rings: is Diophantine solvability over ℤ, with every variable in at most 2 atoms x + y = z, xy = z, decidable?

## Credits

R. Fraïssé; B. Zilber; E. Hrushovski; A. Pillay; H. Gaifman; T. Feder; V. Dalmau and D. Ford; A. Bulatov; D. Zhuk; R. L. Brooks; M. Garey, D. Johnson, L. Stockmeyer; M. Goldmann and A. Russell; G. Makanin; A. Razborov; D. Hilbert; K. G. C. von Staudt; M. Bhargava and A. Burungale.
