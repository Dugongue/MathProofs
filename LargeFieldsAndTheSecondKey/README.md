# Large fields and the second key

**Status:** informal, not independently audited. Proofs are in `Proof.md`.

## Question

Large fields (Pop) are the fields existentially closed in their Laurent series fields. Examples are PAC fields, henselian fields, real closed fields and Q^tr. Their existential theories are usually decidable. Are large fields exactly the fields where existential undecidability cannot be created, i.e. where the second key of ExistentialTransmissionTheorem (1b04a44) never appears?

## Answer: no as stated; yes after correcting for residue fields and root data

1. **Theorem 1 (large fields can create).** For every field k of characteristic 0, the large field k((t)) pe-interprets k with the parameter t. The valuation ring is {x : 1 + t·x² is a square}. Hence **Q((t)) pe-interprets (Z, +, ×)** (Bhargava–Burungale, 2611.16130), and Th_∃(Q((t)), t) is Σ⁰₁-complete. The same holds for k((t)) with k totally real (2612.08971). With Anscombe–Fehm's existential AKE principle (1501.04522), the existential theory of k((t)) in the valued-field language without t has exactly the degree of that of k.
2. **Theorem 2 (PAC fields only import).** For a PAC field K of characteristic 0 and parameters ā, Th_∃+(K, ā) is Turing-equivalent to the root data {f ∈ Q(ā)[x] irreducible : f has a root in K}. Corollaries:
   - a PAC field creates no undecidability beyond what its root data already contain;
   - with computable root data it is decidable with all parameters;
   - bounded PAC fields (simple theories) interpret no arithmetic at all;
   - a PAC field with algebraic part Q(√p_e : e ∈ H) has a Σ⁰₁-complete existential theory by pure import.
3. **NIP large fields** (real closed, p-adically closed, ACVF) interpret no arithmetic.
4. **Conjecture 4 (corrected boundary).** In a large field, existential undecidability comes only from (a) the residue fields of pe-definable henselian valuations (transmission) and (b) root data (import). It never comes from creation inside the large field itself.

## Corollary table

| Prior result | How it fits |
|---|---|
| Pop: henselian fields are large | Theorem 1 produces large fields with Σ⁰₁-complete existential theories |
| Anscombe–Fehm, existential AKE (1501.04522); F_q((t)) existentially decidable | Corollary 1.2: transmission from the residue field is exact in the valued-field language without t; with t, only the bounds of Corollary 1.2 (corrected 2026-12-10) |
| Bhargava–Burungale (2611.16130, 2612.08971) | Corollary 1.1: Q((t)) and k((t)) with k totally real interpret arithmetic |
| Fried–Jarden (PAC theory controlled by algebraic part); regular PAC extensions exist | Theorem 2 (existential case, proved directly) and Example 2.3 |
| Chatzidakis–Pillay, Hrushovski: bounded PAC fields are simple | Corollary 2.2: no arithmetic in bounded PAC fields, so pseudo-finite fields never create (consistent with Ax) |
| Fried–Haran–Völklein: Th(Q^tr) decidable | test case consistent with Conjecture 4 |
| ExistentialTransmissionTheorem (1b04a44), Theorems 1, 2, 4, 5.4 | Theorem 1 is transmission; Theorem 2 is import; NIP large fields are covered by Theorem 5.4 |
| ConcurrenceWallInTheTiersOfUndecidability (55d3bf3): pseudo-finite soft wall | Theorem 2: in a PAC field every wall is root data, so it is soft |

## New results

- **Q((t)) interprets arithmetic existentially** (with t), so it is a large field with a Σ⁰₁-complete existential theory. This uses Bhargava–Burungale and is new.
- The naive statement "large fields lack the second key" is refuted. The corrected conjecture is formulated with residue fields and root data.
- **The existential theory of a PAC field is exactly its root data**, uniformly in the parameters, with a self-contained proof.

## Open questions

- Does the PAC field of Example 2.3 (unbounded, Σ⁰₁-complete by import) pe-interpret (Z, +, ×)?
- Conjecture 4 for Q^tr-type fields (totally S-adic numbers) and for Pythagorean closures.
- Is the valuation ring of Q((t)) existentially definable without parameters? If so, Th_∃(Q((t))) is Σ⁰₁-hard without parameters.

## Corrections (2026-12-10)

- Theorem 2: the recursion step must take V′ as the union of V_i ∩ V_{i′} over all pairs of distinct geometric components. The earlier text fixed one index j, which depends on the unknown point. The statement of Theorem 2 is unchanged. The step "field of definition embeds in K₀ ⇔ f_j has a root in K" was re-checked and holds (stabiliser criterion plus primitive element, characteristic 0).
- Corollary 1.2: Anscombe–Fehm's exact transmission is for the valued-field language without a constant for t. With t we prove only Th_∃(k) ≤ Th_∃(k((t)), t) ≤_T Th(k), with the middle theory c.e. in Th_∃(k). The Σ⁰₁-completeness for Q((t)) and totally real k((t)) is unaffected.

## Credits

Pop; Anscombe and Fehm (1501.04522); Bhargava–Burungale (2611.16130, 2612.08971); Fried and Jarden; Chatzidakis and Pillay; Hrushovski; Fried, Haran and Völklein; Ax.
