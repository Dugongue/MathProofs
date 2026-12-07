# Hilbert's tenth problem over fields: general laws

**Status: synthesis of four packages of written proofs, none independently audited.** Results marked "BB" assume Bhargava–Burungale (arXiv 2611.16130): ℤ is Diophantine in ℚ.

Question addressed: is there an intrinsic attribute of a field K that decides whether Hilbert's tenth problem over K is decidable, so that field-by-field proofs can be replaced by general theorems?

H10(K) is the set of polynomial systems with integer coefficients (no parameters) solvable in K. Root(K) is the set of one-variable integer polynomials with a root in K.

Proofs are in the companion packages:
[HilbertTenthResidueCores](../HilbertTenthResidueCores/) (inheritance),
[TameFieldsHilbertTenthTransfer](../TameFieldsHilbertTenthTransfer/) (transfer),
[AlgebraicFieldsHilbertTenthSpectrum](../AlgebraicFieldsHilbertTenthSpectrum/) (degrees, genericity, measure),
[HilbertTenthFieldInvariantsMap](../HilbertTenthFieldInvariantsMap/) (invariants).

## Short answer

No single attribute is a cutoff, and none can be. What exists instead is a small calculus: three mechanisms that move H10 between fields, and three independent coordinates that H10 reads off a field. Every decidability or undecidability result we know for a field is a composition of the three mechanisms applied to a handful of base cases.

## Law 0. Every criterion is relative

There are continuum many countable fields and countably many algorithms, so a criterion can only say "H10(K) is equivalent to explicit data of K". Three independent kinds of data can each carry an arbitrary set:

| Coordinate | Field carrying an arbitrary set S | What stays computable |
|---|---|---|
| algebraic part | ℚ(√p : p ∈ S) | nothing else to see |
| local part (which orderings or p-adic places survive) | a pseudo-real-closed field over ℚ(√p : all p) with two orderings | Root(K) |
| Brauer / transcendental part | function field of a product of conics C_n, n ∈ S | Root(K) |

So Root(K), the obvious "algebraic data", is the right invariant only for algebraic fields, and even there only up to a Turing jump (Law 4).

## Law 1. Transparency (H10 is an invariant of the existential class)

H10 is monotone under inclusion. If k ⊆ K ⊆ L and H10(k) = H10(L), then H10(K) = H10(k). Consequences, all equalities of sets:

- H10(k(V)) = H10(k) whenever V(k) is Zariski dense; in particular k(t_1, …, t_n) for every infinite k.
- If k is large: H10 of k((t)), of every equicharacteristic henselian field with residue field k, of iterated towers of these, of Frac k[[x_1, …, x_n]], and of every intermediate field, equals H10(k).
- Largeness is exactly transparency with parameters: k is large iff k is existentially closed in k((t)) (Pop). Plain transparency is weaker: ℂ(t) is not large, yet H10(ℂ(t)) = H10(ℂ(t)((s))) = H10(ℂ).

This is why ℂ(t), ℝ(t), ℚ_p(t) have decidable plain H10 although they are not large, while with the variable t named ℝ(t) is undecidable (Denef).

## Law 2. Local-global transfer (the decidable side is one theorem)

If K has characteristic 0 and satisfies a local-global principle for rational points relative to its real closures and its rank-one p-adic closures at finitely many primes (pseudo-S-closed: includes algebraically, real and p-adically closed fields, PAC, PRC, PpC, totally S-adic fields), then

  H10(K) ≡_tt LData(K) := (algebraic part K_0) ⊕ (the places of K_0 lying under the local closures of K).

For PAC fields this is H10(K) ≡_tt Root(K), by one functional valid in every characteristic. With Law 1 the theorem extends to everything transparent over such a field. The classical decidable fields are the cases where LData is computable.

## Law 3. Residue inheritance (the undecidable side is inherited)

If L contains a number field F and carries a valuation with residue field F, then H10(F) ≤_T H10(L). The reduction is many-one, by one formula independent of L, when F has no embedded residue in the sense of Anscombe–Fehm (proved for number fields with a real place). For equicharacteristic henselian L the converse reduction holds (Anscombe–Fehm), so H10(L) ≡_T H10(F).

Consequences assuming BB:

- ℚ((t)), ℚ(t)^h, iterated Laurent, Hahn and Puiseux series over ℚ, and every field between ℚ and one of them, have undecidable H10.
- Every finitely generated field ℚ(V) with a smooth rational point has Σ1-complete H10, including function fields of curves with finitely many rational points.
- Finitely generated fields of characteristic 0 reduce to number fields: all of them have undecidable H10 iff all number fields do. Undecidability passes from a number field to its subfields.

Undecidability here does not come from a Diophantine copy of ℤ: ℚ((t)) is large and perfect, so ℤ is not Diophantine in it (Fehm), and H10(ℚ((t))) ≠ H10(ℚ) as sets although they are Turing equivalent.

## Law 4. Envelope and typical behaviour for algebraic fields

For K algebraic over ℚ:

  Root(K) ≤ H10(K) ≤ Root(K)′, and H10(K), Root(K) have the same enumeration degree.

The bottom is typical: H10(K) ≡ Root(K) on a comeager set of subfields of the algebraic closure and for the fixed field of almost every tuple of automorphisms (Haar measure), and every Turing degree is realised there by a PAC field. The exceptional set is meagre and null. Assuming BB it contains ℚ, which sits at the top (computable Root, H10 complete). No single algorithm computes H10 from Root for all algebraic fields (BB), and the canonical one is correct exactly on the PAC fields.

## Law 5. What the proposed cutoffs actually control

| Property of K | What it really controls | Does not imply |
|---|---|---|
| large | transparency with parameters (Law 1); all abelian varieties of infinite rank; no Diophantine proper subfield (perfect K); ℤ not Diophantine | decidability relative to Root (PRC example, unconditional; ℚ((t)), BB) |
| all abelian varieties of infinite rank | nothing further known | largeness (explicit field), absence of Diophantine subfields |
| ℤ not Diophantine | blocks the classical undecidability proof | decidability (ℚ((t)), BB); largeness (ℂ(t)) |
| H10 ≤ Root | — | largeness (ℂ(t)) |
| rank stability A(K)/A(K_0) of finite exponent | gives an infinite Diophantine set inside K_0 | cannot occur in a perfect large field; can occur in F_p((t)) |

The elliptic-curve method that defines ℤ in rings of integers is therefore structurally confined to non-large fields, and largeness is a statement about parameters and geometry, not about decidability.

## The resulting picture

1. H10(K) is read off three coordinates of K: algebraic part, local part, residue cores. Each can be arbitrary independently of the others.
2. Three mechanisms relate fields: transparency (equality), local-global transfer (reduction to finite local data), residue inheritance (hardness from a number field).
3. Base cases: algebraically, real and p-adically closed fields (decidable, Tarski and Ax–Kochen–Ershov); finite fields; ℚ (Σ1-complete, BB).
4. Decidable fields are those all of whose coordinates are computable and that reach a local-global bottom; the known undecidable ones are those with a number field as residue core. Among algebraic fields the first kind is generic in category and in measure.

## Open questions, in order of how much they would settle

1. Number fields other than ℚ. By Law 3 this is the whole finitely generated characteristic-0 problem. Simplest residual field: the function field of x² + y² + 1 = 0 over ℚ, whose H10 is squeezed between two copies of H10(ℚ(i)).
2. Is ℤ Diophantine in some infinite algebraic extension of ℚ? This gives the top of the interval in Law 4 above every degree.
3. Intermediate degrees: an algebraic field with computable Root and H10 strictly between decidable and complete.
4. ℚ^ab: not PAC, not pseudo-S-closed for any S, largeness open. It lies outside all three mechanisms.
5. Plain H10 of F_p(t). Residue inheritance is blocked in positive characteristic because function fields with a rational place have embedded residue.
6. Does H10(K) ≤ Root(K) force ℤ not Diophantine? Do infinite ranks force it?

## Credits

Inputs are credited in the companion packages. The principal ones: S. Anscombe and A. Fehm; A. Fehm; F. Pop; M. Fried and M. Jarden; M. Jarden; P. Dittmann and A. Fehm; K. Eisenträger, R. Miller, C. Springer and L. Westrick; R. Miller; B. Poonen; J. Koenigsmann; S. Petersen; L. Bary-Soroker; A. Prestel; M. Bhargava and A. Burungale.
