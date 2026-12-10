# Non-henselian ample fields with undecidable existential theory

**Status:** informal, not independently audited. Full proofs are in `Proof.md`.

## Question

Ample (large) fields are the fields of Pop's Galois theory: henselian, PAC, real closed and fraction fields of henselian domains. LargeFieldsAndTheSecondKey (36ace44, corrections 4f51b82) conjectured that in an ample field, existential undecidability comes only from two sources:
- residue fields of definable **henselian** valuations;
- root data.

This package tests that conjecture.

## Results

**Theorem 1.** Let p be a prime, A = Z_(p)[[t]] and K = Frac(A). Also consider the algebraic variant K^h = Frac(henselization of (Z_(p)[t], (t))).
1. K is ample (Pop 2010).
2. K carries **no nontrivial henselian valuation**. The proof is a parity argument with the p-adic valuation v_p and the elements 1 + p^{−k}y.
3. The set D = {d : ∃Y, Y² + Y = t d²} satisfies A ⊆ D ⊆ O_v, where v is the non-henselian t-adic valuation, whose residue field is Q.
4. For forms F over Z: F has a nontrivial rational zero ⇔ K ⊨ ⋁_i ∃d, e ∈ D (F(d) = 0 ∧ d_i e = 1).
5. Hence Th_∃(K, t) is undecidable, by Poonen (0712.1782) plus Bhargava–Burungale.

All of this holds equally for K^h.

**Theorem 2.** For L = Frac(Q[[s, t]]), which is ample, Hilbert's tenth problem over Q many-one reduces to Th_∃(L, s, t). So Th_∃(L, s, t) is Σ⁰₁-hard. This is an existential analogue of Fehm's Example 9 (0811.2895), which defines Q in L with a full first-order formula. Whether L is henselian is left open.

**Corollary 3 (correction).** The word "henselian" must be dropped from the conjecture. K^h has no henselian valuation, yet its existential theory with t is undecidable, read off from the residue field of a non-henselian valuation. Status: proved modulo one point, the decidability of the root data of K^h with parameter t. That point amounts to p-integrality of algebraic power series. We expect it to be decidable, but have not proved it.

**Proposition 4 (from Fehm, Corollary 7).** In a perfect ample field, no infinite existentially definable set lies in K_1^n for a proper subfield K_1. So creation must pass through non-injective read-outs such as residue maps.

**Conjecture 5 (corrected boundary).** In an ample field, existential undecidability comes only from:
- residue read-outs, meaning definable subsets of a valuation ring (henselian or not) that map onto a residue field;
- root data.

## Corollary table

| Prior result | How it fits |
|---|---|
| Pop, "Henselian implies large" (Ann. Math. 2010), via Bary-Soroker–Fehm 1106.1310 §2.2 | Ampleness of K, K^h and L |
| Fehm 0811.2895, Example 9: Q definable (first order) in the ample field Frac(Q[[X,Y]]) | Theorem 2 makes it existential, with two parameters |
| Fehm 0811.2895, Corollaries 7 and 8: no existentially definable proper infinite subfields of perfect ample fields | Proposition 4: creation needs quotients |
| Anscombe–Fehm 1501.04522, existential AKE | The henselian residue-characteristic-0 case of Conjecture 5 |
| LargeFieldsAndTheSecondKey (36ace44, 4f51b82), Theorem 2: PAC existential theory = root data | The root-data clause of Conjecture 5 |
| Poonen 0712.1782: points on smooth projective varieties decide points on all varieties | Theorem 1(5) |
| Bhargava–Burungale 2611.16130 (Z Diophantine in Q) | Source of undecidability in Theorems 1 and 2 |

## New results

- The Diophantine problem over Frac(Z_(p)[[t]]) with t is undecidable, although this field is ample and has no henselian valuation.
- The Diophantine problem over Frac(Q[[s, t]]) with s, t is Σ⁰₁-hard.

We found no prior statement of either, after one literature search.

## Open questions

- Is O_v existentially definable in K? Is L = Frac(Q[[s, t]]) henselian?
- Is p-integrality of algebraic power series decidable? This is the root-data caveat.
- Can t be eliminated, giving parameter-free undecidability?

## Credits

Pop; Fehm; Bary-Soroker and Fehm; Anscombe and Fehm; Poonen; Bhargava and Burungale; Jensen and Lenzing; Delon.
