# Isogeny-orbit predicates on the complex field are decidable under the announced effective Zilber–Pink statement

**Status: written proof, not independently audited; uses statements announced without public proof and conditional literature discharged by them.**

## Question

T. Scanlon (arXiv 2508.17485, *Decidability of some complicated structures definable in C(t)*) proved that (C, +, ·, CM) is stable and decidable, where CM is the set of singular moduli. For a ∈ C, let Isog_a be the set of j-invariants of elliptic curves isogenous to one with j-invariant a. Scanlon proved that (C, +, ·, Isog_a) is stable (his Cor. 5.4, via André–Pink–Zannier as proved by Richard–Yafaev). He left decidability open: it needs the map X ↦ Zariski closure of X(C) ∩ Isog_a^n to be computable for X defined over Q(a)^alg. He notes that transcendental a can be handled, so **algebraic a is the open case**.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1 | For a ∈ Q̄ non-CM, X ⊂ A^n irreducible over Q̄ and V' = X × {a} ⊂ Y(1)^{n+1}: every point (x, a) with x ∈ Isog_a^n has defect 1. If δ(V') ≤ 1, then X is *Isog_a-special*, meaning it is cut out by modular relations Φ_N(x_i, x_j) = 0 and constant coordinates in Isog_a, or X has a constant CM coordinate (and then X ∩ Isog_a^n = ∅) | PROVED (unconditional) |
| **Thm 2** | **For every a ∈ Q̄ the map X ↦ (X(C) ∩ Isog_a^n)^Zar, for X over Q̄, is computable, uniformly in a.** The algorithm recurses over the finitely many optimal subvarieties of X × {a}, which are listed from the integer equations of bounded size given by the announced heights statement | PROVED from the announced ZilberPinkHeights (`PureShimuraBounds.AnyModelBounds` / `OptimalHeights`). Uses Masser–Wüstholz (isogeny test) and Gross–Zagier–Goldfeld (CM test) |
| **Cor 3** | **Th(C, +, ·, Isog_a) is decidable for every algebraic a.** This answers Scanlon's open case | PROVED from Thm 2 + Scanlon's Prop. 5.1, 5.3, Cor. 5.4 and the Casanovas–Ziegler argument of his Thm 4.8 |
| Cor 4 | For any finite set of algebraic a_1, …, a_k, the structure (C, +, ·, CM, Isog_{a_1}, …, Isog_{a_k}) is decidable. Hence so is (C, +, ·, CM, (Isog_a)_{a∈Q̄}) with one predicate per algebraic a | PROVED (sketch: same recursion with V' = X × {(a_1, …, a_k)}; Scanlon's remark after Cor. 5.4 supplies the stability and reduction) |
| Rem 5 | The CM case (a a singular modulus) needs only effective André–Oort. The announced statement removes the Siegel–Tatuzawa exceptional field from Binyamini's bounds, but Scanlon's decidability argument does not need that | KNOWN (Scanlon) |
| Q | Is (C, +, ·, Isog), with the binary isogeny relation, stable or decidable (Scanlon Q. 5.5)? Is Th(C(t)) decidable? | OPEN: the announced Zilber–Pink does not obviously control the induced structure on Isog, which is not small |

## Known versus new

- KNOWN: decidability of (C, CM) (Scanlon, from Pila's André–Oort, Zilber's quantifier elimination, Casanovas–Ziegler, and Binyamini's effective bounds); stability of (C, Isog_a) (Scanlon, from Richard–Yafaev); the case of transcendental a (Scanlon).
- NEW, using the announced statement: the computable closure of Thm 2 for algebraic a, and decidability for algebraic a. A search found no effective André–Pink–Zannier result for isogeny orbits of algebraic points in Y(1)^n. Known effective results cover André–Oort (Binyamini; Bilu–Kühne; Kühne; Bilu–Masser–Zannier) and Large Galois Orbits for curves (Papas).

## Weakest step

The dictionary between the announced projective model θ and the j-coordinates of Y(1)^{n+1}. The announced `AnyModelBounds` applies to any explicit model of the level-M cover with 3 | M. We need one explicit model, for example from level-3 forms, in which a variety cut out by polynomials in the j_i with algebraic coefficients of size b becomes cut out over Z[η] with computable size b'. The datum sl_2(Z)^{n+1} and its special subvarieties were checked against the Lean definitions in the earlier package UniformAndreOortCountsInModularProductsAndSchottkyLocus. The passage to an explicit level-3 model is described, not written out. A second point: Cor 3 replicates Scanlon's Thm 4.8 argument for Isog_a. He states that the computability of Thm 2 is what is needed; we did not find a further gap.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (`ZilberPinkHeights.lean`, `ZilberPinkConjecture.lean`); full proof not yet public. T. Scanlon (arXiv 2508.17485); B. Zilber (model theory of special subvarieties); E. Casanovas and M. Ziegler (stable expansions by predicates); R. Richard and A. Yafaev (André–Pink–Zannier); J. Pila (André–Oort for C^n); G. Binyamini (effective André–Oort); D. Masser and G. Wüstholz (isogeny estimates); B. Gross, D. Zagier and D. Goldfeld (effective class number lower bound); P. Habegger and J. Pila (optimal subvarieties); R. Pink.

Proofs: [Proof.md](Proof.md).
