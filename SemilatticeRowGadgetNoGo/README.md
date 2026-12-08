# Semilattices and normal bands admit no bilinear row gadget

**Status:** informal, not independently audited. Written proofs; elementary. Nothing here depends on the bilinear undecidability theorem except as motivation. Nothing here is Lean.

The bilinear undecidability theorem (Manin's Conjecture 7.2, [BilinearDiophantineUndecidability](../BilinearDiophantineUndecidability/PROOF.md)) is transferred to equation problems by *row gadgets*: the criterion (G1)–(G4) recalled in [CliffordSemilatticeBackEnds](../CliffordSemilatticeBackEnds/) §0. This package asks which idempotent semigroups can receive a row gadget, and finds that the answer is governed by an identity, not by decidability.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | There is a computable semilattice (every finitely generated subsemilattice finite) in which solvability of systems of equations with constants is Σ⁰₁-complete. So "locally finite ⇒ equations decidable" is false; it holds for finitely generated semilattices and bands | proved |
| 2 | No normal band (in particular no semilattice, rectangular band, left- or right-zero band), of any cardinality and with any set of permitted constants, admits even a **one-term** row gadget: (G1), (G2), (G3) and the one-term identity T(x,y) = ι(β(λx, ρy)) are jointly inconsistent. Hence no chain or raw row-gadget bridge into such a band exists | proved |
| 3 | (G4) is the unique failing clause: in the free semilattice on a countable set, (G1), (G2), (G3) can all be met | proved |
| 4 | Consequence: the semilattice of Theorem 1 has a bridge in the abstract sense (B1)–(B3) (it is Σ⁰₁-complete) but no row gadget. Row-gadget back ends form a strictly smaller class than bridged back ends | proved (1 + 2) |

---

## 1. A computable, locally finite semilattice with Σ⁰₁-complete equations

Let K be the halting set with a computable enumeration, and for n ∈ K let s(n) be the stage at which n is enumerated.

**Construction.** Elements: c, c′, ⊤, and for each n ∈ N elements d_n, d′_n, and e_{n,s} (s ∈ N). Partial order: c ≤ d_n and c′ ≤ d′_n for all n; e_{n,s} ≤ d_n and e_{n,s} ≤ d′_n iff n ∈ K and s = s(n); everything ≤ ⊤; nothing else.

**Lemma 1.1.** This poset is a join-semilattice with computable join.

*Proof.* Upper-bound sets: ↑c = {c, ⊤} ∪ {d_m}; ↑c′ = {c′, ⊤} ∪ {d′_m}; ↑e_{m,s} = {e_{m,s}, d_m, d′_m, ⊤} if m ∈ K, s = s(m), else {e_{m,s}, ⊤}; ↑d_m = {d_m, ⊤}; ↑d′_m = {d′_m, ⊤}. For two distinct elements the intersection of their upper-bound sets is {⊤}, or {d_m, ⊤} (pairs c with a related e_{m,·} or with d_m; a related e_{m,·} with d_m), or {d′_m, ⊤} (symmetric). Each has a least element. The relation "e_{n,s} ≤ d_n" is decidable (run the enumeration for s steps), so the order and the join are computable. Every semilattice is locally finite (k elements generate at most 2^k − 1). □

**Theorem 1.** The system {x ∨ c = d_n, x ∨ c′ = d′_n} (constants c, c′, d_n, d′_n) is solvable iff n ∈ K.

*Proof.* A solution satisfies x ≤ d_n and x ≤ d′_n. The only element below both is e_{n,s(n)}, present iff n ∈ K (c is not below d′_n, c′ not below d_n, d_n and d′_n are incomparable, and no e_{m,s} with m ≠ n lies below d_n). For x = e_{n,s(n)}: the upper bounds common to x and c are d_n and ⊤, so x ∨ c = d_n; likewise x ∨ c′ = d′_n. □

So equations with constants over a semilattice can be as hard as the halting problem. What is true: over a **finitely generated** band (hence finite: bands are locally finite, Green and Rees 1952) the problem is decidable by exhaustive search, and so by the transfer theorem no bridge of any kind exists into a finitely generated band.

## 2. No row gadget into a normal band

A band is a semigroup satisfying x² = x; it is **normal** if moreover axyb = ayxb. Semilattices (commutative bands), rectangular bands (xyz = xz) and left- and right-zero bands are normal. We use the word problem of the variety: two words are equal in every normal band iff they have the same content (set of letters), the same first letter and the same last letter (Yamada and Kimura, 1958; see also Petrich's monographs on bands).

Setting of the criterion: G is a normal band; expressions are terms in the band operation with constants from G; L, R ⊆ G, maps λ: L → U and ρ: R → V onto subgroups U′, V′ of free abelian groups of finite rank, with β′ = β|_{U′×V′} ≠ 0 (G1, G2); ι: W″ → G injective on a subgroup W″ ⊇ ⟨β(U′,V′)⟩ (G3). Constants in ι(F_{β′}) play no role below.

**Theorem 2.** There is no term T(x, y) (with constants) such that T(x, y) = ι(β(λx, ρy)) for all x ∈ L, y ∈ R.

*Proof.* Suppose T exists.

Step 1 (both variables occur). If x does not occur in T, then T(x, y) is independent of x. Choose v ∈ V′ with β(·, v) ≠ 0 on U′ (possible since β′ ≠ 0) and y with ρy = v. As x ranges over L, λx ranges over U′ and β(λx, v) takes at least two values, so by injectivity of ι the left side takes at least two values. Contradiction. Symmetrically y occurs.

Step 2 (an identity). Let f and l be the first and last letters of T (each is x, y or a constant). With fresh letters x_1, x_2, y_1, y_2 put P = T(x_1, y_1)·T(x_2, y_2). Choose A ∈ {T(x_1, y_2), T(x_2, y_1)} whose first letter equals that of P (take T(x_1, y_2) if f = x, T(x_2, y_1) if f = y, either if f is a constant) and B ∈ {T(x_1, y_2), T(x_2, y_1)} whose last letter equals that of P (T(x_2, y_1) if l = x, T(x_1, y_2) if l = y, either otherwise). Put Q = A·T(x_1, y_2)·T(x_2, y_1)·B. By Step 1, P and Q both have content {x_1, x_2, y_1, y_2} ∪ (constants of T), and they have the same first and last letters. So P = Q holds identically in every normal band.

Step 3 (evaluation). Let u ∈ U′, v ∈ V′ be arbitrary and w = β(u, v). Choose x_1, x_2 ∈ L with λx_1 = u, λx_2 = −u and y_1, y_2 ∈ R with ρy_1 = v, ρy_2 = −v (U′, V′ are subgroups and λ, ρ are onto them). Then T(x_1, y_1) = T(x_2, y_2) = ι(w) and T(x_1, y_2) = T(x_2, y_1) = ι(−w). By idempotence P = ι(w)·ι(w) = ι(w) and Q = ι(−w)⁴ = ι(−w). So ι(w) = ι(−w), and injectivity gives w = 0. As u, v were arbitrary, β′ = 0, contradicting (G2). □

**Corollary 2.1.** No chain row-gadget bridge and no raw row-gadget bridge into a normal band exists: (G4) and its raw version contain the one-term identity (the raw array with a single entry 1).

**Remarks.**
- Only the identity P = Q was used. For semilattices the proof shortens to the "rectangle identity" T(x_1,y_1) ∧ T(x_2,y_2) = T(x_1,y_2) ∧ T(x_2,y_1), and then the sign trick (u, v) ↦ (−u, −v).
- The sign trick is where the abelian-group structure of the Manin input enters: the gadget would have to separate w from −w, while idempotent multiplication cannot separate a "rectangle" of four values from its transpose.
- Nothing is assumed about cardinality, computability or decidability of G. In particular the semilattice of Theorem 1 (undecidable) is covered.

## 3. (G4) is the only failing clause

In the free semilattice G of finite nonempty subsets of a countable set under union, with all constants permitted: take X = Y the identity expression (L = R = G), λ and ρ any surjections G → Z (so U′ = V′ = Z), β the multiplication of Z (nonzero), and ι: Z → G any injection, e.g. into singletons. Then (G1), (G2), (G3) hold, and Theorem 2 says (G4) cannot.

## 4. What this says about semilattice methods for the Manin programme

1. **Idempotent structure is the obstruction, not finiteness.** An idempotent target can be undecidable (Theorem 1), but never by compiling bilinear rows term by term (Theorem 2). Any undecidability of an idempotent target must come from a different mechanism (for instance a hidden order-theoretic encoding as in Theorem 1, or a second operation).
2. **Where gadgets live in Clifford semigroups.** In a Clifford semigroup, a row gadget can only live in the groups, never in the semilattice of idempotents; companion packages show the semilattice merely indexes components ([CliffordSemilatticeBackEnds](../CliffordSemilatticeBackEnds/), commit 654d426) or, through structure maps, supplies the injective read-out that a free group lacks ([CliffordGluingCreatesBilinearHardness](../CliffordGluingCreatesBilinearHardness/), commit 5840f41).
3. **A second operation can revive gadgets.** Adding a join to the meet changes the picture for non-distributive lattices: subspace lattices of projective spaces coordinatise rings through von Staudt's constructions, and the word problem for free modular lattices is undecidable (Freese 1980, five generators; Herrmann 1984, four generators). This is prior art, recorded here only as the boundary of Theorem 2.

## Open questions

1. General (non-normal) bands: does every band fail the one-term gadget? The free band is finite on finitely many generators, but the identity used in Step 2 is specific to normal bands.
2. Distributive lattices: binary lattice polynomials are monotone and are lattice homomorphisms in each argument separately; is a one-term gadget into a distributive lattice impossible?
3. Inverse semigroups with non-central idempotents (bicyclic monoid, E-unitary semigroups): can a gadget use the non-idempotent part in an essential way, and is there a push-down replacing the Clifford push-down?

## Credits and prior art

Green and Rees (1952) for local finiteness of bands; Yamada and Kimura (1958) for the word problem of normal bands; Freese (1980) and Herrmann (1984) for modular lattices. Unification and equation solving over free semilattices with constants (ACI and ACUI unification; Kapur and Narendran 1992, Baader and Narendran) is prior art and not reclaimed. The row-gadget criterion is from [CliffordSemilatticeBackEnds](../CliffordSemilatticeBackEnds/) §0. New here: Theorem 2 and the observation (Theorem 1 with Theorem 2) that row-gadget hardness and undecidability come apart for idempotent targets.
