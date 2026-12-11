# Epimorphisms of class-two nilpotent Lie algebras over Q and of Malcev groups are undecidable; isomorphism is decidable

**Status.** Informal, not independently audited.

## The problem and its literature status

Finitely generated nilpotent groups:
- **Isomorphism** is decidable (Grunewald–Segal 1980).
- **Epimorphism** ("does G map onto H?") is undecidable already for class 2. This is Remeslennikov 1979, by a reduction from Hilbert's tenth problem over Z. We have seen the statement only in secondary sources (Friedl–Löh, arXiv 2010.07537, Introduction; arXiv 2501.05283, Introduction).

Rational analogues: finite-dimensional nilpotent Lie algebras over Q, equivalently radicable torsion-free nilpotent groups of finite rank (Malcev Q-groups), equivalently f.g. torsion-free nilpotent groups up to commensurability.
- **Isomorphism** is decidable. Sarkisyan proved that isomorphism of finite-dimensional Q-algebras is decidable (stated as Corollary 4.4 of arXiv 2512.21182, quoting Sarkisyan's Theorem 8.1).
- **Epimorphism** over Q could not have been shown undecidable without undecidability of Hilbert's tenth problem over Q. That is now available: Bhargava–Burungale (arXiv 2611.16130) prove that Z is Diophantine in Q.

## Theorems

**Theorem A.** For finite-dimensional nilpotent Lie algebras of class ≤ 2 over Q given by structure constants, "does L map onto L′?" is Σ⁰₁-complete. There are fixed n, ρ, h such that the problem remains undecidable with the target fixed to
  L′ = 𝔥_{2ρ+1} ⊕ Q^{2n−2ρ} (Heisenberg ⊕ abelian)
and the source of fixed dimension h. The same problem over F_q, with structure constants as input, is NP-complete. Isomorphism over Q is decidable (Sarkisyan).

**Theorem B.** For Malcev Q-groups of class 2 (radicable torsion-free nilpotent groups of finite rank), the epimorphism problem is Σ⁰₁-complete, even onto one fixed target. The isomorphism problem is decidable.

**Theorem C (virtual epimorphism).** For finitely generated torsion-free nilpotent groups G and H of class ≤ 2, consider the question: are there finite-index subgroups G₀ ≤ G and H₀ ≤ H with G₀ ↠ H₀? It is Σ⁰₁-complete. It stays undecidable with H fixed to H_{2ρ+1}(Z) × Z^{2n−2ρ} and G of fixed Hirsch length. Commensurability ("virtual isomorphism") is decidable.

## Results table

| Statement | Status |
|---|---|
| Epimorphism criterion for class-2 Lie algebras: L ↠ L′ with equal abelianisation dimension ⟺ some g ∈ GL(V) pulls the form space of L′ into that of L | PROVED |
| Onto 𝔥_{2ρ+1} ⊕ abelian ⟺ the form space of L contains a form of rank exactly 2ρ | PROVED |
| Theorem A (Q: Σ⁰₁-complete, fixed target; F_q: NP-complete) | PROVED, using the companion package TensorRestrictionDecidabilityLadder §3 and Bhargava–Burungale |
| Theorem B | PROVED, using the Malcev correspondence (standard, recalled) |
| Theorem C | PROVED, using standard facts on isolators in f.g. nilpotent groups (recalled, Section 4 of Proof.md) |
| Isomorphism / commensurability decidable | PRIOR ART (Sarkisyan; Malcev) |
| Embedding problem (L ↪ L′) over Q | OPEN. With equal centre dimensions it is the one-invertible-mode restriction problem on alternating spaces, which is open in the companion package too. The Heisenberg source 𝔥_3 is trivial |
| Epimorphism over Z for groups | PRIOR ART (Remeslennikov 1979; not reproved) |

## The sharp line

| ring | isomorphism | epimorphism |
|---|---|---|
| Z (f.g. groups) | decidable (Grunewald–Segal) | undecidable (Remeslennikov) |
| Q (Lie algebras / Malcev groups / commensurability classes) | decidable (Sarkisyan) | Σ⁰₁-complete (Theorems A–C) |
| F_q (class 2, structure constants) | TI-complete (Grochow–Qiao), in NP ∩ coAM | NP-complete (Theorem A) |

The obstruction lives entirely in the third tensor mode. The Lie bracket is an alternating tensor V×V → Z. Surjecting onto a smaller centre frees the central mode while the abelianisation mode stays invertible. This is the alternating form of the two-invertible-one-free restriction pattern.

## Open questions

1. Embedding: is "L embeds in L′" decidable for class-2 nilpotent Lie algebras over Q? Is it for f.g. nilpotent groups?
2. Is the epimorphism problem over Q decidable for targets with one-dimensional centre and nondegenerate form? Our targets have a nontrivial abelian factor once ρ < n.
3. Remeslennikov's theorem with a fixed target: is there a fixed f.g. class-2 group H₀ such that "G ↠ H₀" is undecidable over Z? Our Theorem C gives the virtual version.

## Credits

Remeslennikov (epimorphism over Z); Grunewald–Segal (isomorphism over Z); Sarkisyan (isomorphism of Q-algebras); Malcev (rational completions); Bhargava–Burungale (Z Diophantine in Q); Buss–Frandsen–Shallit (MinRank). Theorems A–C over Q, the fixed-target forms and the F_q form are the additions of this note. Priority has not been certified.
