# PrimeDegreeFieldsAndTheReachOfRankStability

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

Pasten and Vidaux (arXiv 2611.24748) proved that abc over a number field K, together with an elliptic curve over Q of
positive rank that does not grow in K, makes Z Diophantine in K. Their proof uses the Diophantine definition of Z in Q of
Bhargava–Burungale. The repository package MultiquadraticFieldsHilbertTenthUnderAnnouncedAbc extended this in two ways:
- several Weil-restricted abelian varieties A_i over Q, each rank-stable only from a subfield k_i to K, with ⋂ k_i = Q
  (its Theorem 3.1);
- every multiquadratic field, using Zywina's quadratic rank stability.

The announced explicit abc over all number fields (L. Alpöge and coauthor, December 2026, Lean statements without proofs)
supplies the abc input.

This package determines **exactly which number fields that theorem reaches** when the rank input is rank stability in
cyclic extensions of prime degree. That is the input Zywina proves unconditionally for degree 2, and Mazur–Rubin prove
conditionally for every prime degree. The headline is that every number field of prime degree is reached, whatever its
Galois group. The method stops at an explicit group-theoretic boundary.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Weil restriction gives a permutation module.** Let M be a Galois number field with group G, and σ ∈ G of prime order p. Let E be an elliptic curve over F = M^⟨σ⟩ with rank E(F) = rank E(M) = 1, and A = Res_{F/Q} E. Then A(M)⊗Q ≅ Q[G/⟨σ⟩], and rank A(L) = #(⟨σ⟩-orbits on the embeddings of L into M) for every L ⊆ M | PROVED |
| 2 | **Prime-step criterion.** For subfields k ⊊ K ⊆ M: rank A(k) = rank A(K) iff [K:k] = p, σ fixes every embedding of k, and σ fixes no embedding of K. Call such a k a *prime step* of K | PROVED |
| 3 | **Every number field K of prime degree p** (all cubic and quintic fields, all S_p- and A_p-fields of prime degree): Z is Diophantine in K and H10(K) is 1-complete | CONDITIONAL on AbcInequalityFields.lean (`SharpInequalityAllDegrees`, d = [K:Q]), assuming Bhargava–Burungale, and Mazur–Rubin rank stability for the cyclic degree-p extension M/M^⟨σ⟩ (proved by them assuming their 2-primary Shafarevich–Tate hypothesis over M^⟨σ⟩; cited) |
| 4 | Same conclusion, under the same hypotheses, for every K whose prime steps intersect in Q. Examples: composita of prime-degree fields whose Galois closures are linearly disjoint, such as Q(∛2, √−q) for q ≠ 3, or Q(∛2, ⁵√3); Galois fields with abelian group of squarefree exponent (Corollary 5.3 of the multiquadratic package); and every subfield of such a field | CONDITIONAL, same |
| 5 | **Quadratic steps reach exactly the multiquadratic fields.** If every step has p = 2, the fields reached, including subfields of fields reached, are exactly the multiquadratic fields. So the multiquadratic theorem is the full reach of the unconditional (Zywina) input | PROVED |
| 6 | **Galois-subfield obstruction.** Suppose prime steps reach K, directly or through some finite extension K′ ⊇ K. Then every Galois subfield of K is abelian of squarefree exponent | PROVED |
| 7 | **Not reached, even through extensions:** cyclic quartic and cyclic ℓ^n fields (n ≥ 2); Galois S_3-sextics and every field containing one; all quartic fields except biquadratic ones (cyclic, D_4, A_4, S_4); S_n- and A_n-fields of composite degree n ≥ 4 | PROVED (statement about the method) |
| 8 | For these fields the remaining input is one rank-stability statement that is not of cyclic prime-degree type. For cyclic ℓ^n: an E over some F with F ∩ K = Q and 0 < rank E(F) = rank E(FK), where FK/F is cyclic of degree ℓ^n | OPEN; no announced statement concerns ranks |

## Known versus new

KNOWN:
- Pasten–Vidaux's theorem (their curve is over Q only).
- Bhargava–Burungale.
- Zywina's quadratic rank stability.
- Mazur–Rubin's conditional rank stability in cyclic extensions of prime degree.
- Shlapentokh's reduction for rings of integers: rank stability in cyclic prime-degree steps makes Z Diophantine in every
  O_K, via a Sylow-subgroup argument.

NEW here (not found in Pasten–Vidaux, Mazur–Rubin–Shlapentokh, Garcia-Fritz–Pasten, or the earlier packages of this
repository):
- The choice F = M^⟨σ⟩ for a non-Galois prime-degree field. Then F ⊗ K is a field, and M/F is cyclic of degree p.
- The permutation-module computation.
- The exact prime-step criterion.
- The theorem for all prime-degree fields.
- The two exactness results (Results 5 and 6).

The previous package listed cubic and S_n-fields as needing "one rank-stable Weil-restricted abelian variety over Q". For
prime degree, this package reduces that to the cyclic prime-degree input. For composite-degree S_n, A_n, cyclic ℓ^n and
non-biquadratic quartic fields, it proves that no combination of prime-degree inputs suffices.

**Contrast with rings of integers.** For O_K the Sylow trick reaches every number field: intersecting Diophantine
subrings is allowed, and the steps need not be normal. For fields, the Galois-step lemma needs witnesses fixed by the
relevant embeddings. That forces the orbit condition of Result 2, and the Galois S_3-sextic is the first field where the
two settings part ways.

**Reverse direction.** Only the ineffective content of abc over K is used. None of the announced statements concerns ranks,
Selmer groups or Shafarevich–Tate groups, so none of them supplies the rank input, and nothing announced is contradicted.

## Weakest step

- The unaudited or conditional external inputs: Bhargava–Burungale; Pasten–Vidaux Lemma 2.2 (Elkies–Granville); and the
  Mazur–Rubin statement, which is cited and was not re-read.
- Inside the package: the identification A(M)⊗Q ≅ Ind (Result 1), standard Weil-restriction bookkeeping checked once; and
  the double-coset equivalence in Result 2.

## Open questions

1. Unconditional rank stability in cyclic cubic extensions L/F, with the curve over F. This would make Result 3
   unconditional apart from abc and Bhargava–Burungale for all cubic fields.
2. Does necessary condition (N) of Proof §5 suffice? Equivalently: can reaching a larger field K′ ever help a field K that
   has too few prime steps of its own?
3. Prescribed cyclic ℓ^n Diophantine stability. Mazur–Rubin's 2018 Diophantine stability gives infinitely many such
   extensions, but not a prescribed one.
4. Chains: a Pheidas predicate whose (Ph1) holds for elements of a subfield. This remains open, as in the multiquadratic
   package.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (AbcInequalityFields).
H. Pasten and X. Vidaux; M. Bhargava and A. Burungale; D. Zywina; B. Mazur and K. Rubin; A. Shlapentokh;
N. Garcia-Fritz and H. Pasten; P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman; B. Poonen;
N. Elkies; A. Granville; P. Vojta.

Proofs: [Proof.md](Proof.md).
