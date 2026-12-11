# The archimedean rank-one Stark conjecture over totally real fields is Π⁰₁

**Summary.** After Dasgupta–Kakde, the rank-one abelian Stark conjecture over a totally real field F is a theorem at finite split places (this is the Brumer–Stark conjecture) and open at real split places. We locate the open archimedean part exactly. (1) It is equivalent to the countable family of ray class instances St(F(𝔫)_v/F, S_𝔫, v), by Tate's functoriality. (2) Each instance, and the whole conjecture over all totally real fields, is a single Π⁰₁ statement. For each instance an algorithm outputs a finite list of explicit units, and the instance holds iff one of them, which also passes a decidable abelianness test, has log-conjugate vector exactly equal to the computable vector (−e ζ′_S(σ,0))_σ. Consequences: a counterexample would be finitely checkable; if the conjecture is independent of ZFC it is true; and it is equivalent to the unsolvability of one explicit Diophantine equation over ℤ, and also of one over ℚ.

## Main results
- **Proposition 1.** St_arch(F) ⟺ St(F(𝔫)_v/F, S_𝔫, v) for all moduli 𝔫 and real places v (n ≥ 2).
- **Theorem D.** For each archimedean instance I there is a computable finite set C(I) of units with St(I) ⟺ ∃ε ∈ C(I): [H(ε^{1/e})/F abelian] ∧ λ(ε) = ℓ(I). Hence St(I) is Π⁰₁ uniformly in I, and St_arch (all totally real F) is one Π⁰₁ sentence.
- **Corollary D1.** If St_arch fails, it fails at a finitely certifiable instance and precision. If it is independent of any sound c.e. extension of PA, it is true.
- **Corollary D2.** St_arch ⟺ P = 0 has no integer solution, for an explicit P (MRDP). Using Bhargava–Burungale (arXiv 2611.16130), also ⟺ Q = 0 has no rational solution, for an explicit Q.

| regime | known before | ours | status |
|---|---|---|---|
| rank one, finite split place, F totally real (Brumer–Stark) | theorem (Dasgupta–Kakde arXiv 2010.00657; DKSW arXiv 2310.16399) | used | theorem |
| rank one, real split place, F = ℚ | theorem (Stark; Tate) | — | theorem |
| rank one, real split place, F ≠ ℚ totally real | open; numerically tested; functoriality in Tate's book | exact reduction to ray class instances; uniform Π⁰₁ classification with an explicit finite candidate list per instance | written proof; conjecture still open |

**Status:** written proof, not independently audited. No new case of the Stark conjecture is proved.

## What is new
The uniform Π⁰₁ classification with an explicit finite candidate list per instance, the injectivity and lattice-minimum argument (via Dobrowolski–Voutier) that makes the list finite and computable, and the resulting Diophantine forms. Experts probably regard the Π⁰₁ status as folklore, since numerical verification of Stark units relies on it implicitly; we did not find it stated. Proposition 1 is Tate's functoriality assembled. Honest score: low; this is a precise statement of where the open problem sits, not progress on it.

## Open questions
1. Does St_arch for F follow from St_arch for a cofinal family of moduli of a special shape (e.g. prime moduli, or moduli prime to a fixed finite set) without norm descent losing the abelian condition?
2. Is there an instance-uniform bound on the precision k needed to refute a false instance, in terms of d_H and the regulator? That would make St_arch, restricted to bounded degree, decidable if false.
3. Is the "rational" (ℚ-coefficient) form of St_arch also Π⁰₁ by a simpler argument, with the integral and abelian refinements then decidable on top of it?

## Credits
J. Tate, *Les conjectures de Stark sur les fonctions L d'Artin en s = 0* (1984); H. Stark, "L-functions at s = 1" I–IV; S. Dasgupta, M. Kakde (arXiv 2010.00657, arXiv 2103.02516); S. Dasgupta, M. Kakde, J. Silliman, J. Wang (arXiv 2310.16399); T. Dokchitser (arXiv math/0207280); E. Dobrowolski (1979) and P. Voutier (1996) on small heights; Matiyasevich, Robinson, Davis, Putnam; A. Bhargava, A. Burungale (arXiv 2611.16130).
