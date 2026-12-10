# Ignition and extinction numbers, machine products, and the complexity shadow of decidability tables

Status: **informal, not independently audited.** Full proofs in [Proof.md](Proof.md). Literature claims marked "recalled, not opened" were not reread for this package.

## The question

For an operation C on problems, the decidability truth table records which of the six cells UU→D, UU→U, DU→D, DU→U, DD→D, DD→U occur (D decidable, U undecidable; the left side gives the inputs, the right side the result). A cell is forced if its row has no alternative, forbidden if it never occurs, and free if both outcomes of its row occur. This package covers three things: n-ary combination (when does undecidability first appear, and when does it first disappear, as pieces are added); the tables for operations on languages, machines, tilings, matrix semigroups, presentations and rewriting systems; and the complexity shadow, where P / NP-complete replaces D / U.

## Definitions

A **combination scheme** (𝒫, C) is a class 𝒫 of pieces, each carrying a decision problem prob(P) ⊆ ℕ, and for every finite nonempty set S ⊆ 𝒫 a combined object C(S) with C({P}) = P and a problem prob(C(S)).

* An **ignition configuration of size k** is a set of k pieces such that prob(C(S)) is decidable for every proper nonempty subset S (so each piece is decidable), while prob(C(all k)) is undecidable.
* An **extinction configuration of size k**: prob(C(S)) undecidable for every proper nonempty S, prob(C(all k)) decidable.
* The **ignition spectrum** Ign(C, 𝒫) and the **extinction spectrum** Ext(C, 𝒫) are the sets of sizes that occur. The **diagonal threshold** τ(P) is the least j for which the j-fold combination of copies of P is undecidable.

For k = 2, an ignition configuration is the cell DD→U and an extinction configuration is the cell UU→D.

**Class-level problems.** In the machine world a "problem" is a class of descriptions with a question (emptiness, universality, mortality …). The operation acts on classes: C(𝒞₁, 𝒞₂) = {c(x, y) : x ∈ 𝒞₁, y ∈ 𝒞₂}.

## Part I: ignition and extinction

| # | Statement | Status |
|---|---|---|
| 1 | **Minimality.** If a finite set of decidable pieces combines undecidably, some subset of it is an ignition configuration; dually for extinction. So Ign ≠ ∅ iff DD→U occurs n-arily, and Ext ≠ ∅ iff UU→D occurs n-arily | proved |
| 2 | **Three emptiness laws.** (a) If prob(C(S)) is computed by a Turing functional from the join of the pieces' problems, then Ign = ∅. (b) If every piece's problem is Turing reducible to the combined problem (a monotone combination: expansions, conservative products of logics, joins, class-level operations with a unit), then Ext = ∅. (c) For symmetric difference, Ign = ∅ and Ext = {2, 3, 4, …} | proved |
| 3 | **Linear-subspace law for Δ.** For sets A₁, …, A_k, the index sets S for which Δ_{i∈S} A_i is decidable form, with ∅ added, a linear subspace of 𝔽₂^k, and every subspace occurs. For k = 2: among A, B, A Δ B the number of undecidable sets is never exactly one | proved |
| 4 | **Every spectrum occurs.** For every Σ ⊆ {2, 3, 4, …}: a class of decidable relations with Ign(∃∘∩) = Σ, where ∃∘∩ projects the conjunction; a class of c.e. sets with Ext(∩) = Σ; and one with Ext(∪) = Σ | proved |
| 5 | **Diophantine systems ignite at every size.** For each k ≥ 2 there are integer polynomial equations P₁, …, P_k in a parameter a, a shared unknown w and private unknowns, such that every proper subsystem is solvable for every a ∈ ℕ, and the full system is solvable exactly when a is in the halting set. Disjunction (product of polynomials) has Ign = ∅ and Ext = {2, 3, …} | proved (uses the DPRM theorem) |
| 6 | **Equal level ignites with one successor.** On {0,1}*, the MSO theory of ({0,1}*, s₀, E) is undecidable, where s₀(u) = u0 and E is equal length; it interprets the grid ℕ × ℕ with a set parameter. Each of the reducts with s₀ alone and with E alone has a decidable MSO theory. So {s₀, E} is an ignition configuration of size 2, and the tempting triple {s₀, s₁, E} is not one of size 3 | undecidability proved here; decidability of the reducts quotes Rabin's theorem and the composition method for disjoint sums (recalled, not opened) |
| 7 | **Diagonal thresholds of natural families** (table): modal products of K or of S5 have τ = 3; two-variable logic with equivalence relations has τ = 3; Post correspondence has τ ∈ {3, 4, 5}; for mortality, τ = 2 for 15 × 15 matrices, τ ∈ [2, 6] for 3 × 3, and τ ≥ 3 for 2 × 2 | from opened sources unless marked |

| Combination | Pieces | Size / threshold | Source |
|---|---|---|---|
| Expansion of ℕ by + and by × | (ℕ,+), (ℕ,×) | ignition, size 2 | Presburger; Skolem; Gödel–Church (recalled, not opened) |
| MSO on {0,1}* | s₀ and equal level E | ignition, size 2 | Result 6 |
| Intersection of CFLs, emptiness | CFLs | τ = 2 | Bar-Hillel–Perles–Shamir (recalled, not opened) |
| Synchronous product of one-counter automata, emptiness | counters | τ = 2 | Minsky (recalled, not opened) |
| FO² finite satisfiability with total preorders | preorders | τ = 2 | Schwentick–Zeume, LMCS 8 (2012), Thm 4.2 and main theorem |
| Mortality for 15 × 15 integer matrices, union of generating sets | single matrices | τ = 2 | Cassaigne–Halava–Harju–Nicolas, arXiv 1404.0644 (M₁₅(2) undecidable; M_d(1) decidable, §5.2) |
| Products K × … × K | copies of K | τ = 3 | Hirsch–Hodkinson–Kurucz, JSL 67 (2002), Thm 1; 2-dimensional case decidable (Gabbay–Shehtman, as recalled in that paper) |
| Products S5 × … × S5 | copies of S5 | τ = 3 | same Thm 1 |
| FO² with equivalence relations | equivalence relations | τ = 3 | Kieroński–Otto, Thm 1(i)–(iii) |
| (ℤ^ρ, +, C), C cyclic membership | +, C, rank ≥ 2 | ignition, size 3 | BilinearReadOutIgnitionLaw |
| Post correspondence | pairs of words | τ ∈ {3,4,5} | Neary, STACS 2015, Thm 11, which also recalls that 2 pairs are decidable |
| Mortality, 9 × 9 / 5 × 5 / 3 × 3 | single matrices | τ ∈ [2,3] / [2,4] / [2,6] | arXiv 1404.0644 |
| Mortality, 2 × 2 | single matrices | τ ≥ 3, otherwise open | arXiv 1404.0644 §5.1 |
| Intersection of VPLs over one pushdown alphabet | VPLs | τ = ∞ | Alur–Madhusudan, STOC 2004, Thm 1 |
| Product of blind counter systems | blind counters | τ = ∞ | VASS reachability, Mayr; Kosaraju (recalled, not opened) |
| Diophantine conjunction with a shared unknown | single equations | Ign = {2,3,4,…} | Result 5 |

## Part II: tables for language, machine, tiling, matrix, presentation and rewriting operations

| # | Statement | Status |
|---|---|---|
| 8 | **Unit law (class level).** If the class on one side contains a unit for the operation (∅ for ∪, Σ* for ∩, the one-state machine for products, the empty relator set), then the problem on the other side reduces to the combined problem. Hence DU→U and UU→U are forced, and only the DD row can be free. UU→D at class level needs a class without units (for example collapse: languages over disjoint alphabets intersect to ∅) | proved |
| 9 | **Tested-store law for intersection emptiness.** For one-store automata (stack, or counter with zero test), the emptiness of L₁ ∩ L₂ is decidable when the two store schedules are synchronised (visibly pushdown or visibly one-counter over the same partition of the alphabet; the two stores can be merged into one), and undecidable when the schedules are independent (general CFLs, one-counter languages, or VPLs over *different* partitions). Blind counters (no zero test) stay decidable in any number. DD→U occurs exactly where two independent tested unbounded stores arise, for this list of models | synchronised and different-partition cases proved here from Alur–Madhusudan Thm 1 and Prop 1; CFL, counter and VASS cases recalled, not opened |
| 10 | **Union of relators is fully free.** For group presentations on a shared generating set, all six cells occur. DD→U: the double of F₂ × F₂ along a Mikhailova subgroup splits into two presentations with decidable word problems | proved, using Mikhailova's subgroup and the normal form for amalgams (recalled, not opened) |
| 11 | **Tiling by directions.** Horizontal-only and vertical-only Wang constraints have a decidable tiling problem; imposing both gives Berger's undecidable problem. So DD→U, and τ = 2 counted in directions. Product of subshifts: emptiness of X × Y is "X empty or Y empty", a computable operation, so DD→U is forbidden | proved; Berger recalled, not opened |

Main table (class level; problem in brackets):

| Operation | DD | DU | UU | Witness or law |
|---|---|---|---|---|
| ∪, ∩, ·, * on regular languages [emptiness, universality, equivalence] | D forced | (no U input) | (no U input) | effective closure |
| ∩ of CFLs [emptiness] | **U** free | U forced | U forced | DD→U: Bar-Hillel–Perles–Shamir (recalled); rows U by the unit law |
| ∪ of DCFLs [universality] | **U** free | U forced | U forced | complements are DCFLs, so universality of L₁ ∪ L₂ is emptiness of L̄₁ ∩ L̄₂, undecidable; DCFL equivalence is decidable (Sénizergues, recalled) |
| ∩ of VPLs, same partition [emptiness, universality] | D forced | – | – | Alur–Madhusudan Thm 1, Thm 3 |
| ∩ of VPLs, different partitions [emptiness] | U free | U forced | U forced | Result 9 |
| Synchronous product of one-counter automata [emptiness] | U free | U forced | U forced | two-counter machines (Minsky, recalled) |
| Product of blind counter systems [reachability] | D forced | U forced | U forced | VASS (recalled) |
| Union of generating sets of d × d integer matrices [mortality] | U free for d ≥ 15; open for 3 ≤ d ≤ 14 (2 matrices); D for d = 2 with two matrices | U forced | U forced | arXiv 1404.0644; padding with a zero block |
| Block-diagonal product of linear maps [orbit problem] | D forced | – | – | the product is again a single linear map; orbit problem decidable (Kannan–Lipton, recalled) |
| Union of relators, shared generators [word problem] | D and U | D and U | D and U | Result 10: all six cells |
| Free product [word problem] | D forced | U forced | U forced | normal form (recalled) |
| Disjoint union of term rewriting systems [convertibility] | D forced | U forced | U forced | modularity of the word problem for disjoint signatures (recalled, not opened); conservative, so U rows forced |
| Disjoint union of TRSs [confluence or termination as a property] | confluence modular (Toyama, recalled); termination not modular (Toyama's example, recalled) | | | properties, not decision problems; listed for comparison |
| Wang constraints, horizontal + vertical [tiling] | U free | U forced | U forced | Result 11 |

## Part III: the complexity shadow

| # | Statement | Status |
|---|---|---|
| 12 | **Union of finite constraint languages.** For finite Γ₁, Γ₂ on one finite domain, CSP(Γ₁ ∪ Γ₂) is in P iff some weak near-unanimity operation preserves both Γ₁ and Γ₂, and NP-complete otherwise. Cells: (P,P) free; (P,NP-c) → NP-c forced; (NP-c,NP-c) → NP-c forced; NP-intermediate never occurs | proved from Zhuk, arXiv 1704.01914, Thm 1.4 |
| 13 | **Boolean union table.** Two tractable Boolean constraint languages have a tractable union iff some Schaefer class (0-valid, 1-valid, Horn, dual Horn, bijunctive, affine) contains both. Horn plus constants ∪ dual Horn plus constants is NP-complete | proved from Schaefer's theorem (recalled, not opened) |
| 14 | **Problem-level operations.** For ∪, ∩, Δ, ⊕ on languages: P,P→NP-c is forbidden (these are polynomial-time functionals); NP-c,NP-c→P occurs for ∪ (complementarity), ∩ (collapse) and Δ (A Δ A = ∅), and is forbidden for ⊕; NP-c,P→P is forbidden for Δ (cancellation) and ⊕, and occurs for ∪ and ∩ (absorption); NP-c,NP-c→NP-intermediate occurs for ∪ if P ≠ NP | proved (the last uses Ladner, recalled) |
| 15 | **Survival of the abstract laws.** Computable operator ⇒ no ignition: survives verbatim with "polynomial-time functional". Cancellation (A recoverable from A C B and B) ⇒ DU→D forbidden: survives with polynomial-time recovery. Absorption and complementarity: survive. Monotone ⇒ U rows forced: survives (Result 12). Composition-theorem operations (Feferman–Vaught): only "decidable ↦ decidable" survives; no polynomial or elementary bound is claimed. The box operation turns many U problems into NP-hard ones (Klingler et al., arXiv 2211.13532, Thm 2), giving the three-level picture P / NP-c / Σ⁰₁-c; that intermediate degrees are possible is NoDichotomyForBoundedExistentialProblems | 12–14 proved; the Feferman–Vaught line is open |

## What this means

* Ignition needs search, and extinction needs non-monotonicity. Symmetric difference is the extreme case: its decidability pattern is a vector space.
* Natural ignition numbers are 2 or 3 in every case we could settle, but the abstract spectrum is unconstrained, so a "3" is a fact about a family, not a law.
* In the machine world every interesting cell is DD→U: units force the U rows. The DD→U cell is the appearance of two independent tested stores; synchronisation of the stores (visibly pushdown) or untested stores (VASS) prevent it.
* The complexity shadow keeps the computable, cancellation, absorption and monotone laws word for word. It loses composition theorems, and it gains a third column (NP-intermediate) for problem-level operations but not for unions of finite templates.

## Open questions

1. Is there a natural family, not built for the purpose, with ignition number exactly k for every k?
2. Close τ for Post correspondence (3 or 4 pairs) and for mortality of 3 × 3 matrices (2 to 5 matrices). Is 2 × 2 mortality decidable?
3. Which families of subsets of [k] are decidability patterns under ∪, and under ∃∘∩? (For join they are exactly the down-sets.)
4. Conjecture: the tested-store law extends to all machine classes with one unbounded store and decidable emptiness, with "synchronised" read as "the store heights are a function of the common input".
5. A complexity version of the composition theorem: is there an operation with a Feferman–Vaught decomposition that takes two theories decidable in elementary time to one that is not elementary?

## Credits

The abstract layer (Results 1–4, 8, 14) is folklore computability and complexity theory. The subspace formulation, the spectra, the Diophantine realisation, the equal-level interpretation and the organisation of the machine tables are written out here. Thresholds are from Cassaigne–Halava–Harju–Nicolas, Neary, Hirsch–Hodkinson–Kurucz, Kieroński–Otto and Schwentick–Zeume; visibly pushdown facts are from Alur–Madhusudan; the CSP criterion is from Zhuk (and Bulatov); bounded versions are from Klingler, van der Eyden, Stengele, Reinhart and De las Cuevas.
