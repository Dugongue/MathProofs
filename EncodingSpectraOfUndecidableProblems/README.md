# Encoding spectra of undecidable problems

**Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.** See "Audit (2026-12-07)" below. Informal proofs, self-checked once. Classical inputs (Myhill's isomorphism theorem, Post's simple-set construction, the Davis–Putnam–Robinson–Matiyasevich theorem over Z) are quoted. The statement about product systems is conditional on the universal system of Z.-W. Sun (arXiv 2609.01594, used through the package ProductThresholdSignSavings); the statement about mapping degree sets uses the realisation theorem of the package SymmetricComputablyEnumerableDegreeSets, with that package's status.

## Question

Undecidable problems can be "hard almost everywhere" or "hard only on a negligible set". Generic-case and coarse computability (Kapovich–Myasnikov–Schupp–Shpilrain; Jockusch–Schupp) make this precise. Does this give a tier that separates the Σ₁-complete problems of the Hilbert's tenth stock (H10 over Z, over rings of integers, over Q assuming Bhargava–Burungale (arXiv 2611.16130), product-system fragments, mapping-degree sets)?

## Answer in one line

Not as a property of the problem: every asymptotic behaviour that any c.e. set has is the behaviour of every one of these problems under some computable bijective encoding, and already inside natural one-parameter subfamilies (constant-term lines for H10(Z), right-hand-side lines for product systems, fixed pairs for degree sets). The generic tier is a property of a parametrised family, not of a problem.

## Results

| # | statement | status |
|---|---|---|
| Lemma 1 | Spreading off a computable density-0 set preserves density, generic computability, the generic bound α and coarse computability | PROVED |
| **Thm 2** | Let P be any creative (1-complete) problem and X any c.e. set. There is a computable bijective encoding (built from a Myhill isomorphism; not a natural encoding) of the instances of P under which P coincides with X outside a computable set of density 0 | PROVED (elementary) |
| Lemma 3 | There is a simple set of density 0 (Post's construction with a density budget); there is a c.e. set that is not coarsely computable (block diagonalisation) | PROVED (elementary; standard style) |
| **Cor 4** | Each of H10(Z), H10(O_K), H10(Q) under BB, H_n for n ≥ 99 (cond. Sun), and degree-set membership has encodings in which it is (a) generically computable, the undecided instances among the first N numbering O(log N), (b) *absolutely generically undecidable*: every partial algorithm that is correct where it halts halts only on a set of density 0, while being coarsely computable, (c) not coarsely computable | PROVED (given the cited completeness results) |
| **Thm 5** | For every c.e. S ⊆ Z_{>0} there is g ∈ Z[q, y_1..y_m] with g(Z^{1+m}) ∩ Z_{>0} = S, namely g = q − (q²+1)P(q,y)² where P defines S ∪ Z_{≤0}. Hence the constant-term line {g − a : a ≥ 1} of H10(Z) realises the asymptotic profile of any c.e. set, including a creative set of type (b) | PROVED (first sentence CLASSICAL: Putnam 1960) |
| Cor 6 | Same for right-hand-side lines of product systems (cond. Sun) and for membership d ∈ D(M,N) at a fixed pair of 8-manifolds | PROVED modulo the cited realisation results |
| **Prop 7** | No c.e. hard cores (corrected: non-c.e. cores do exist, see Proof §4): for every c.e. undecidable problem and every infinite c.e. family of instances there is an infinite computable subfamily on which the answer is constant | PROVED (elementary; classical in substance) |
| Prop 8 | Sparsity is no obstruction: for every infinite computable T ⊆ Z_{>0} there is g whose value problem restricted to T is creative | PROVED (trivial from Thm 5) |

## What is known and what is new

KNOWN: the notions (KMSS 2003; Jockusch–Schupp 2012; Downey–Jockusch–Schupp; Hirschfeldt–Jockusch–McNicholl–Schupp for computability at density r); the halting problem is decidable on density 1 in natural codings (Hamkins–Miasnikov) and strongly generically undecidable in others (Rybalov); H10 is strongly generically undecidable for arithmetic schemes and for Skolem-form systems over Z, but generically decidable for Skolem-form systems over N without zero (Rybalov 2011, 2017); some parametric families are generically decidable and others not (Rybalov 2025). Non-invariance of generic computability under computable permutations is observed by Astor (arXiv 1405.0022), who introduces intrinsic density as a remedy.

NEW (as far as our searches found): Theorem 2 in the "every c.e. profile" form, the explicit polynomial family of Theorem 5 realising every profile on one coefficient line, and the placement of the specific problems listed. No claim of depth: the proofs are short.

## Open questions

1. Intrinsic tiers (Astor): is H10(Z) intrinsically generically undecidable in the sense invariant under computable permutations? Astor's Rice-type theorem suggests yes for every nontrivial index-type problem; a direct statement for Diophantine sets would be worth recording.
2. Natural encodings: the package GenericDecidabilityAtFixedShape shows that H10 in fixed universal shapes ordered by height is generically decidable. Is H10(Z) under the bit-length ordering of all polynomials generically decidable?

## Audit (2026-12-07)

Internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.

Encoding. An encoding here is any computable bijection N → instances. Theorem 2 and Corollary 4 produce CONSTRUCTED encodings (a Myhill isomorphism composed with spreading over the squares); they hold for every creative problem but say nothing about the natural encodings by coefficient lists ordered by bit length or height. What they prove is that generic and coarse behaviour are not invariants of a set under computable bijections. Theorem 5 uses the natural numbering of a coefficient line but a constructed polynomial. Proposition 7 is encoding-invariant.

| Statement | Verdict | Literature |
|---|---|---|
| Lemma 1 (spreading) | VERIFIED | standard |
| Thm 2 (every c.e. profile, constructed encoding) | VERIFIED | FOLKLORE-LIKELY (Astor's remark on non-invariance; not found in this form) |
| Lemma 3(a) simple set of density 0 | VERIFIED | FOLKLORE-LIKELY |
| Lemma 3(b) non-coarsely-computable c.e. set | VERIFIED | FOLKLORE-LIKELY |
| Cor 4 (a)–(c) | VERIFIED given the cited completeness results; constructed encodings only | — |
| Thm 5 | VERIFIED | CLASSICAL (Putnam 1960) |
| Cor 6 | VERIFIED-MODULO-UNREAD [the cited realisation packages] | — |
| Prop 7 | VERIFIED as stated (c.e. families). The README slogan "hard cores do not exist" was too broad: GAP-REPAIRED, non-c.e. cores exist for every undecidable c.e. problem (Proof §4) | CLASSICAL (every infinite c.e. set has an infinite computable subset) |
| Prop 8 | VERIFIED | trivial |

## Credits

G. Kapovich, A. Myasnikov, P. Schupp, V. Shpilrain; C. Jockusch, P. Schupp; R. Downey; D. Hirschfeldt, T. McNicholl; A. Rybalov; J. D. Hamkins, A. Miasnikov; E. Astor; J. Myhill; E. Post; M. Davis, H. Putnam, J. Robinson, Yu. Matiyasevich; Z.-W. Sun; C. Costoya, V. Muñoz, B. Valverde-Morales, A. Viruel (degree-set realisation, through the cited package).

Full proofs: [Proof.md](Proof.md).
