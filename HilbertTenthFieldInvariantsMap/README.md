# Geometric invariants and Hilbert's tenth problem over fields

Status: written proof, not independently audited.

This package compares seven properties of a field K that are often thought to separate fields with decidable Hilbert's tenth problem (H10) from undecidable ones:

- (a) K is large (ample);
- (b) K is existentially closed in K((t));
- (c) every nonzero abelian variety over K has infinite rank;
- (d) K has no proper infinite existentially definable subfield;
- (e) Z is not Diophantine in K (characteristic 0);
- (f) every infinite existentially definable subset of K avoids every proper subfield in |K| many points;
- (g) H10(K) is Turing reducible to Root(K), the set of integer polynomials with a root in K.

For each implication between them, the package gives a proof, a counterexample, or marks it open. H10 is taken in the plain ring language without parameters. Results that use Bhargava–Burungale (arXiv 2611.16130: Z is Diophantine in Q) are marked "BB".

## Results

| # | Statement | Status |
|---|---|---|
| A | If k is large and existentially closed in K (e.g. K = k(t), k(V) with V having a smooth k-point, any field between k and k((t))), then D ∩ k = φ(k) for every Diophantine D = φ(K) with parameters from k. So, in characteristic 0, Z is not Diophantine in K even with parameters from k, and H10(K) = H10(k). | Proved here (elementary from Pop and Fehm; probably folklore) |
| B | For a large field k and any purely transcendental K = k(T), k is Diophantine in K by an explicit parameter-free formula built from x-coordinates of an elliptic curve. | Known (special case of Koenigsmann 2002, Thm 2); short self-contained proof given |
| C | There is a non-large field over which every nonzero abelian variety has infinite rank. It can be chosen in characteristic 0 with C Diophantine, Z not Diophantine, and H10 decidable. | Existence known (stated without construction by Bary-Soroker–Fehm); explicit construction and extra properties proved here |
| D | If K is perfect and large, K_0 ⊊ K and A is a nonzero abelian variety over K_0, then A(K)/A(K_0) has infinite exponent. This fails for imperfect large fields: p·E(K) ⊆ E(K^p) for a supersingular E over F_p and K = F_p((t)). | Proved here (corollary of Fehm 2010) with sharpness example |
| D′ | If N·A(K) ⊆ A(K_0) with A(K_0) infinite (for example when ranks are stable and the groups finitely generated), then K has an infinite Diophantine subset inside K_0; if K is perfect it is not large. | Proved here (elementary) |
| E | Characteristic 0: (d) ⇒ (e) for K ≠ Q; BB: Z Diophantine ⇔ Q Diophantine; BB: Q satisfies (d), (f) and fails (e). | Proved (elementary) |
| F | C(t), R(t) satisfy (e), (g) and fail (a), (c), (d). | Proved |
| G | BB + Anscombe–Fehm: Q((t)) satisfies (a)–(f) and fails (g). | Conditional |
| H | For K algebraic over Q with Root(K) computably enumerable, H10(K) is computably enumerable. | Proved |
| I | Henselian fields of characteristic 0 and real closed fields: infinite existentially definable sets have nonempty interior. | Known / standard (sketch) |

Known inputs: (a) ⇔ (b) (Pop 1996); (a) ⇒ (c) unless K is algebraic over a finite field (Fehm–Petersen 2010; arXiv 1912.10710); (a) ⇒ (f) ⇒ (d) for perfect K (Fehm 2010, arXiv 0811.2895), strengthened by Kwon (arXiv 2411.03212); Northcott fields can be pseudo-algebraically closed, hence large (Fehm 2018).

## The map in one paragraph

Over perfect fields, largeness forces every geometric bigness property in the list: infinite ranks, no Diophantine subfields, no Diophantine copy of Z, and Diophantine sets that are open in henselian topologies. None of these properties is equivalent to largeness. None of them, alone or together, gives decidability: with BB, Q((t)) has all of them and an undecidable H10. Undecidability is inherited through the residue field rather than produced by a Diophantine copy of Z. In the other direction, plain H10 cannot see a regular transcendental extension of a large field, so C(t) and R(t) have decidable plain H10 although they fail every bigness property. The quantitative obstruction that does separate the two sides is the rank-exponent of Proposition D. Diophantine definitions of Z via elliptic curves need points over a big field to come, up to bounded index, from a smaller field. That never happens in a perfect large field.

## What changes with Bhargava–Burungale

- Q now satisfies (d) and (f) but not (e). Before BB, the expected picture (Mazur's conjectures) had Q satisfying (e).
- The weak form of Mazur's conjecture fails over Q: a variety whose rational points project onto Z has a real closure of its rational points with infinitely many connected components.
- Geometric bigness of Diophantine sets no longer suggests decidability (Q((t)), Proposition G).

## Open questions

1. Is there a non-large algebraic extension of Q over which every abelian variety has infinite rank?
2. Is there a field of characteristic 0 in which Z is Diophantine and H10(K) ≤_T Root(K)? It suffices to find an algebraic K with Root(K) computably enumerable of degree 0′ in which Z is Diophantine.
3. Is there a field with all abelian ranks infinite in which Z is Diophantine?
4. For perfect fields with proper infinite subfields, does subfield avoidance (f) imply largeness?
5. For pseudo-algebraically closed Northcott fields, is the ring of integers first-order undecidable?

## Credits

F. Pop (large fields); A. Fehm (subfields of ample fields; Northcott PAC fields); A. Fehm and S. Petersen (ranks over ample fields); L. Bary-Soroker and A. Fehm (open problems on ample fields); J. Koenigsmann (defining constants); S. Anscombe and A. Fehm (existential AKE); J. Denef; K. J. Becher, N. Daans and P. Dittmann; A. Kwon; A. Shlapentokh; B. Mazur, K. Rubin and A. Shlapentokh; J. Robinson; X. Vidaux and C. Videla; M. Fried, D. Haran and H. Völklein; P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman; M. Bhargava and A. Burungale; N. Garcia-Fritz and H. Pasten. Full statements and proofs are in Proof.md.
