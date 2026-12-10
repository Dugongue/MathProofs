# Decidability truth tables of operations: index

**Status: informal, not independently audited.** This is an overview of four packages written in a single short pass. Several literature inputs were recalled and not reopened; each package marks them. Open cells are listed at the end.

## The question

Take two problems A and B and an operation C that combines them into a problem A C B. Write D for decidable and U for undecidable. Exactly one of six **cells** happens:

| inputs | result D | result U |
|---|---|---|
| both undecidable | UU→D | UU→U |
| exactly one decidable | DU→D | DU→U |
| both decidable | DD→D | DD→U |

For a fixed operation, a row is **forced** (written D or U) if only one outcome ever occurs and **free** (F) if both occur. The **table** of C is the triple (UU, DU, DD) ∈ {D,U,F}³, so there are 27 symmetric tables. The question is which properties of an operation force, forbid or free each cell.

## Packages

| Package | Scope |
|---|---|
| `DecidabilityTruthTablesOfOperations` | the formalism; operations on sets, languages and degrees; the 27 tables; degree spectra |
| `CompositionTheoremsAndTheTableForTheories` | theories, structures, modal logics, groups |
| `DecidabilityTablesForRingOperations` | Hilbert's Tenth Problem under product, tensor, compositum and intersection of rings and fields |
| `IgnitionAndExtinctionNumbers` | n-ary combination; languages, machines, tilings, matrices, presentations; the P / NP-complete shadow |

## Master statement

Each row of the table is controlled by one property of the operation.

**The DD row (can two decidable problems combine undecidably?).**
1. *Computable-operator law.* If A C B is Turing reducible to A ⊕ B, then DD→U is forbidden. Every DD→U therefore hides an unbounded search inside C. The converse fails: downward subword closure is an unbounded search and never produces undecidability.
2. *Composition law.* If C has a Feferman–Vaught style composition theorem, DD→D is forced and the result is no harder than the join. For the family "marked disjoint sum plus a fixed cross relation R", the line is exact: DD→D is forced iff R has finitely many distinct rows; otherwise two decidable structures combine to interpret (ℕ,+,×).
3. *The line depends on the logic.* The Cartesian product is a composition operation for first-order logic (so the first-order theory of finite grids is decidable) and an interface operation for monadic second-order logic (paths × paths is undecidable).
4. *No ceiling.* For interface operations on structures the result of two decidable inputs can have the degree of full second-order arithmetic. Only composition-type operations stay at or below the join.
5. *Function of the problem versus function of the presentation.* For rings, the product is a rule on the sets of solvable systems (an intersection), and DD→D is forced. Intersection of subfields depends on the embedding, and DD→U occurs: two real closed subfields of the algebraic numbers intersect in a field with undecidable Diophantine problem for almost every relative position.

**The DU and UU rows (can undecidability be lost?).**
6. *Recovery law.* If each input reduces to the result (the reduction may depend on the pair), DU→D and UU→D are forbidden. A unit on one side gives recovery for free at class level, so for machine and language classes only the DD row can vary.
7. *Two-out-of-three.* If each of A, B, A C B is computable from the other two, or if A, B ≤ A C B ≤ A ⊕ B, then the number of undecidable members of {A, B, A C B} is never exactly one. The n-ary form: under symmetric difference the index sets whose combination is decidable form a linear subspace of 𝔽₂^k, and every subspace occurs.
8. *Erasure needs failure of recovery, and comes in six mechanisms:* collapse (inconsistent union, empty product), complementarity (K ∪ K̄; the Stone pair Cn{r ∨ p_n} ∩ Cn{¬r ∨ p_n}), saturation (a compositum or closure reaching a closed field), quotient (group pushouts), domination (in a product ring, an undecidable component swallowed by a decidable component below it), and finite-basis collapse (values determined by a finite basis in a well-quasi-order: one-letter Kleene star, subword closures; table (D,D,D)).
9. *Baire transfer.* No continuous operation, in particular no Turing functional, has table (D,U,D).

**Identities of the operation.**
10. Idempotent ⇒ UU→U and DD→D occur. Decidable unit ⇒ DU→U occurs. Decidable absorbing element ⇒ DU→D occurs. A complementary pair ⇒ UU→D occurs. Degree-invariant ⇒ the DD row is forced. For a semilattice operation the position of the decidable elements in the order decides the table: join of degrees is (U,U,D), meet of degrees is (F,D,D), and ∪, ∩ on sets are (F,F,D) because the decidable sets are neither up- nor down-closed.

**Ignition and extinction (n-ary).**
11. An *ignition configuration of size k* is k pieces such that every proper subset combines decidably and the whole combines undecidably; extinction is the dual. Computable combinations never ignite; combinations with recovery never extinguish. Every subset of {2,3,4,…} is the ignition spectrum of some scheme, and Diophantine systems with one shared unknown ignite at every size k. Natural families settle at 2 or 3: intersection of context-free languages 2, 15 × 15 matrix mortality 2, modal products of K or S5 3, two-variable logic with equivalence relations 3, Post correspondence between 3 and 5, (ℤ^ρ, +, cyclic membership, rank ≥ 2) 3.

**Complexity shadow (P / NP-complete in place of D / U).**
12. The computable-operator, recovery, two-out-of-three and identity laws survive with polynomial-time reductions. The union of two finite constraint languages is tractable iff one weak near-unanimity operation preserves both, so (P, P) is free and an NP-complete input forces NP-complete.

## Operations and their tables

Order (UU, DU, DD); D or U = forced, F = free, ? = open.

| Operation (problem) | UU | DU | DD | Reason |
|---|---|---|---|---|
| ∪, ∩, A∖B, concatenation, shuffle, A+B, A·B on sets | F | F | D | computable; absorbing elements and complementary pairs |
| symmetric difference | F | U | D | cancellation |
| Cartesian product of sets | U | F | D | recovery unless a factor is empty |
| join A ⊕ B; join of degrees | U | U | D | two-out-of-three |
| meet of degrees; prefix meet | F | D | D | order law |
| right/left quotient of languages | F | F | F | hidden projection |
| relativised halting; Th(ℕ,+,×,A,B) | U | U | U | jump-type |
| one-letter (A∪B)*; subword closures | D | D | D | finite-basis collapse |
| marked disjoint sum, ordered sum (FO theory) | U | U | D | composition + recovery |
| direct product of relational structures (FO theory) | F | F | D | composition; collapse by empty relations |
| joint expansion on one universe (FO theory) | U | U | F | recovery; (ℕ,+) with (ℕ,×) |
| Cartesian product (MSO theory) | U | U | F | interface for MSO |
| intersection of complete theories | U | U | D | separating sentence |
| intersection of arbitrary theories | F | F | D | Stone complementarity |
| union of theories, disjoint signatures | F | F | F | Th(ℤ,+) ∪ Th(ℤ,·); inconsistency collapse |
| fusion of Kripke-complete modal logics | U | U | D | conservative + transfer |
| product of Kripke-complete modal logics | U | U | F | conservative; K×K×K |
| amalgamated double G *_A G (word problem) | – | – | F | WP ≡ WP(G) ⊕ membership in A |
| union of relator sets (word problem) | F | F | F | all six cells occur |
| product ring R × S, integer coefficients (H10) | F | F | D | intersection of solvable sets; UU→D only by cross-domination, forbidden for connected factors |
| product ring with named idempotents (H10) | U | U | D | exact join |
| tensor product over ℤ (H10) | F | F | ? | K ⊗ ℤ[i] = K(i); ℝ ⊗ ℤ[i] = ℂ |
| compositum of fields (H10) | F | ? | ? | complementary towers compose to an algebraically closed field |
| intersection of subfields (H10) | F | ? | F | complementary towers; two real closures |
| conjunction of Diophantine conditions with a shared unknown | – | – | F | ignites at every size |
| intersection of context-free languages (emptiness, class level) | U | U | F | unit law; two independent tested stores |
| intersection of visibly pushdown languages, one partition | – | – | D | synchronised stores |
| Wang tiling, horizontal ∪ vertical constraints | – | – | F | each direction alone decidable |
| union of matrix generating sets (mortality) | U | U | F | unit law; thresholds by dimension |
| union of finite constraint languages (P / NP-c) | NP-c | NP-c | F | common weak near-unanimity operation |

## Candidate laws that failed

- "Idempotent or semilattice-like operations leave the mixed rows free and never force U." False: join of Turing degrees is idempotent with table (U,U,D).
- "The only forced cells come from computability of the operation and from cancellation." False: meets of degrees force DU→D through the order, finite-basis operations force every row to D, jump operators force every row to U.
- "Closure operations stay at or below the jump of the join." False for operations on structures (second-order arithmetic from two decidable structures).
- "Tensor product is an exact join, so two-out-of-three applies." The tensor product is the join in the lattice of solvable-system sets, not the Turing join: K ⊗ ℤ[i] = K(i) loses undecidability. The correct hypothesis is A, B ≤ A C B ≤ A ⊕ B.
- "For theories, splitting information across disjoint vocabularies erases." False: φ ↦ φ ∨ ψ recovers each theory from the intersection. It is true for sets.
- "{s₀, s₁, equal level} on the binary tree ignites at size 3." False: one successor with equal level is already undecidable for MSO, so it ignites at size 2.

## New results (not found in the literature in this pass; novelty not systematically checked)

- The classification of the 27 tables: all occur for Δ⁰₄-definable operations; exactly seven are known for Turing functionals; (D,U,D) is impossible for continuous operations.
- Finite-basis collapse as a mechanism for the table (D,D,D).
- The cross-relation dichotomy (finitely many rows versus arithmetic) via a four-pattern Ramsey lemma.
- H10(R × S) for connected factors never loses undecidability; cross-domination witnesses over finite fields when factors are disconnected.
- Intersection of two real closed subfields of ℚ̄ has undecidable H10 for almost every relative position.
- The linear-subspace law for symmetric difference; every set of sizes as an ignition spectrum; Diophantine ignition at every size.
- WP(G *_A G) ≡ WP(G) ⊕ MP_G(A).

## Prior art

Feferman–Vaught; Shelah's composition method; Nelson–Oppen; Rabin; Büchi; Presburger; Skolem; Tarski–Mostowski–Robinson; Mikhailova; Gabbay–Shehtman and Hirsch–Hodkinson–Kurucz on modal products; Kracht–Wolter and Fine–Schurz on fusions; Alur–Madhusudan on visibly pushdown languages; Bar-Hillel–Perles–Shamir; Minsky; Berger; Cassaigne–Halava–Harju–Nicolas on mortality; Neary on Post correspondence; Kieroński–Otto and Schwentick–Zeume on two-variable logic; Schaefer, Bulatov and Zhuk on constraint satisfaction; Higman and Haines on subword closures; Davis–Putnam–Robinson–Matiyasevich; Bhargava–Burungale and Koymans–Pagano on Hilbert's Tenth Problem; Jarden on free subgroups of absolute Galois groups. The abstract layer is largely folklore computability theory; the weight is on the unification.

## Open cells

1. Tensor product, DD→U: can two decidable sets of solvable systems have an undecidable join?
2. Compositum of fields, DD→U and DU→D.
3. Is the table (U,D,D) realised by a Turing functional? At which arithmetical level do all 27 tables first appear?
4. A natural family with ignition number exactly k for every k.
5. A converse to the composition law outside the cross-relation family.
6. An erasure that uses none of the six mechanisms.
7. Direct product of groups under the first-order theory: the UU and DU rows.
8. Fibre products, Weil restriction, and adding a box, rank or term were not tabulated.

## Assessment

The picture is coherent: the DD row is governed by whether the operation is a computable (or composition-type) function of the two problems, the U rows by whether the inputs can be recovered from the result, and the exceptions are a short list of erasure mechanisms. The strongest individual results are the cross-relation dichotomy, the connected-factor theorem for product rings, the undecidable intersection of two real closures, and the impossibility of (D,U,D). The weakest points are the literature inputs that were recalled and not reopened, the measure-theoretic independence step in the real-closure result, and the continuous construction for (U,D,D). Nothing here has been audited.
